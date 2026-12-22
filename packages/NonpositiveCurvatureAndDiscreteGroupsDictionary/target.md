Verdict: design
Name: NonpositiveCurvatureAndDiscreteGroupsDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap, as filed (board issue #41465; the whole filed text is
`packages/NonpositiveCurvatureAndDiscreteGroupsDictionary/filed.md`). It states definitions in the
generality that the research papers need. With each definition it states a few checks: computed
values, degenerate cases, agreement with a familiar notion, non-examples. It states nothing else.
Theorems that a definition needs before it makes sense are cited remarks with a locator, and are
not planned. Examples are the existence of a geodesic line between two ideal points of a proper
CAT(−1) space, the independence of a Busemann cocycle from the ray, and Tits's theorem that the
apartments of a building are Coxeter complexes.

The filed text has 28 definitions in three layers. Two of them are already planned elsewhere and
are cited, not restated (see "Already planned" below). Three supporting notions that no roadmap
and neither library states get sections of their own: the Jordan projection, the space of geodesic
lines with Hopf coordinates, and the Coxeter complex. That gives 29 sections. The filed three
layers become seven, each named by its mathematics. Within a layer the order is the order of
construction.

- **Layer 1: Busemann cocycles, asymptotic boundaries and convex hulls.**
  - The Busemann cocycle of a complete CAT(0) space, and its horospheres.
  - The asymptotic boundary of a subset of a space with a given bordification.
  - The closed convex hull of a set of ideal points in a proper CAT(−1) space.
- **Layer 2: growth and conformal measures of discrete groups of isometries.**
  - The Poincaré series and the critical exponent of a metrically proper isometric action.
  - The convex core.
  - The rank of a parabolic fixed point in a rank-one symmetric space.
  - Conformal densities and Patterson–Sullivan densities.
  - The space of geodesic lines of a proper CAT(−1) space, its geodesic flow and Hopf coordinates
    (supporting).
  - The product measure of two conformal densities, and the Bowen–Margulis–Sullivan measure.
- **Layer 3: Jordan projection, proximality and asymptotic cones in reductive groups.**
  - The Jordan projection (supporting).
  - Proximal, i-proximal and θ-proximal elements, subgroups and representations.
  - Benoist's limit cone.
  - Quint's growth indicator function.
- **Layer 4: random subgroups and conjugate limits.**
  - Invariant random subgroups.
  - The invariant random subgroup of a closed subgroup of finite covolume.
  - Stationary random subgroups, and discrete ones.
  - Conjugate limits.
  - Confined subgroups.
- **Layer 5: chamber complexes and Coxeter complexes.**
  - Chamber complexes and galleries.
  - Thin, thick and q-thick chamber complexes.
  - Type functions and type-preserving maps.
  - The Coxeter complex Σ(W, S) (supporting).
  - Euclidean Coxeter complexes.
- **Layer 6: buildings.**
  - Buildings of type (W, S), the Weyl distance, spherical and affine buildings.
  - Residues.
  - Strongly transitive actions.
  - The Davis realization.
- **Layer 7: Euclidean buildings as metric spaces.**
  - Euclidean buildings in the sense of Kleiner–Leeb, with apartments and half-apartments.
  - Weyl sectors and subsectors.

Dependencies across layers: Layer 2 uses Layer 1 (the cocycle, the hull). 3.4 cites 2.1 for its
rank-one check. 6.1 uses 5.1–5.5. 7.1 uses 5.5. Layers 3, 4 and 5–7 are otherwise independent of
each other, so the design can be written and reviewed layer by layer.

### Already planned (cited, not restated)

The filed census says that no roadmap states these definitions. Two of the 28 are in fact planned,
and others have narrower or neighbouring forms:

1. **CAT(κ) space.** CATZeroSpacesPartII §3.1 (open pull request #7160) defines `IsCATSpace κ X`:
   `D_κ`-geodesic, with the comparison inequality on triangles of perimeter less than `2D_κ`. It
   proves agreement with CATZeroSpaces for κ = 0, monotonicity in κ, and examples (§§3.3–3.4).
   This is the filed definition, and its Check 1 is §3.1's agreement. The filed entry is dropped
   and cited. The filed checks are passed on in the report as data for that roadmap; all three are
   true:
   - the octant triangle of S² (π/2 > (√3/2)(π/2));
   - trees are CAT(κ) for every κ;
   - rescaling sends CAT(κ) to CAT(κ/λ²).
2. **Asymptotic geodesic rays.** CoarseGeometryOfGroupsDictionary §3.2 (main) owns:
   - geodesic rays, and asymptoty (finite Hausdorff distance);
   - the equivalence with boundedness of `d(ρ₁ t, ρ₂ t)`;
   - that asymptoty is an equivalence relation;
   - the visual boundary as a set of classes.

   CATZeroSpacesPartII §12.1 proves the existence and uniqueness of the asymptotic ray from each
   base point in a complete CAT(0) space (BH II.8.2). The filed entry is dropped and cited; its
   three checks are true and are passed on in the report.
3. **The visual boundary with the cone topology.** CATZeroSpacesPartII §12.2 owns it, and §12.3
   compares it with the Gromov bordification of CoarseGeometryOfGroupsDictionary §3.2. 1.2 below
   keeps only the general notion of the asymptotic boundary of a subset, which no roadmap states.
4. **Convex hull of ideal points.** HigherTeichmullerTheoryDictionary §5.2 (open pull request
   #6376, position 516 of the merge order) owns `Hull(A)`, for A ⊆ ∂X in a proper CAT(0) Gromov
   hyperbolic space. It is the smallest geodesically convex set containing every geodesic line
   with both ends in A; it is not closed. Narrower closed forms exist:
   - GeometricallyFiniteKleinianGroups §3.1 (open pull request #7236): `CH(A)` in ℍ³, the
     closure of `Hull(A)`;
   - Tau Ceti `UpperHalfPlane.idealConvexHull`, in ℍ²;
   - FuchsianOrbifoldsPartII §0.2, the Nielsen region.

   1.3 defines the closed hull in proper CAT(−1) spaces as the closure of `Hull(A)`. It is not a
   second definition of the hull.
5. **Limit sets.** HigherTeichmullerTheoryDictionary §5.1 owns the limit set of an isometric action
   on a proper geodesic Gromov hyperbolic space. CoarseGeometryOfGroupsDictionary §5.1 owns it for
   convergence actions. FuchsianOrbifoldsPartII §0.1 is the Fuchsian case. They are cited, not
   restated.
6. **Parabolic points.** CoarseGeometryOfGroupsDictionary §5.3 (main) owns parabolic and bounded
   parabolic points of convergence actions. The filed "Parabolic limit point (planned in
   CoarseGeometryOfGroups …)" is this section.
7. **The Cartan projection.** HigherTeichmullerTheoryDictionary §3.2 owns `μ(g) = d_𝔞(o, g·o)`,
   through RealSemisimpleLieGroups §5.5's vector-valued distance, with `μ(g⁻¹) = ι(μ(g))` and the
   singular-value form for `GL_d`.
8. **The Chabauty space.**
   - RandomClosedSetsAndBooleanModels §1.1 (main) owns the Fell topology on closed sets.
   - LatticesInLieGroups §2.2 (open pull request #7217) owns `chabauty G` on Mathlib's
     `ClosedSubgroup G`, with compactness, the Hausdorff property and continuity of conjugation.
     GeometricConvergenceOfHyperbolicManifolds §§1.1–1.2 (open pull request #7235) cites it.
   - Layer 4 cites them and does not redefine `Sub(G)`.
9. **Lattices and finite covolume.**
   - Tau Ceti `Subgroup.IsLattice` (`MeasureTheory/Group/Lattice.lean`).
   - ProbabilisticAndMetricNumberTheory §4.9a (main): the invariant probability on G/Γ.
   - LatticesInLieGroups §1.1: `HasFiniteCovolume`.
10. **Narrower forms of Layer 2 in ℍ³.** GeometricallyFiniteKleinianGroups (open pull request
    #7236) states, for Kleinian groups only:
    - §11.1: Poincaré series and critical exponent;
    - §11.2: conformal densities;
    - §3.2: the convex core;
    - ranks of parabolic points as the ranks of free abelian groups.

    Layer 2 states the general forms and says so in an agreement remark in each section, as the
    filed rule "where an existing section defines a narrower form, this roadmap states the general
    one and says so" asks.
11. **Buildings of reductive groups (instances only).**
    - ReductiveGroupsPartII RG2.1.4 (*affine-chamber-structure*: walls, alcoves, facets, the
      échelonnage) and RG2.2.1 (*building*, *building-apartment-axioms*, *building-metric*):
      the Bruhat–Tits building.
    - RG2.2.4: the tree.
    - ArithmeticKTheory §3.2: `titsBuilding K V`, the nerve of the poset of nonzero proper
      subspaces.
    - DistanceRegularGraphsCodesAndPolygons (Conventions; Layer 8): `IsGeneralizedPolygon`,
      `IsThick`.
    - RightAngledArtinGroupsAndSpecialCubeComplexes §0.8 (open pull request #7239): the cubical
      Davis complex of a right-angled Coxeter group.

    None of them states abstract chamber complexes, Coxeter complexes or buildings, so Layers 5–7
    are new and these are instances in checks.

### Corrections to the filed Needs lines

A design that copies the filed Needs lines would cite sections that do not contain what is cited.
These Needs entries are wrong:

- "Busemann function (CATZeroSpaces)": CATZeroSpaces has only Busemann *convexity* (§2.1). Its
  "Scope and ownership" excludes the boundary at infinity, CAT(κ) for κ ≠ 0, and buildings. The
  Busemann cocycle is owned by no roadmap. 1.1 states it, on Tau Ceti's `TauCeti.busemann`
  (`Topology/MetricSpace/Busemann.lean`).
- "AdelicAlgebraicGroups §3.4 (lattices in locally compact groups)": §3.4 is adelic reduction
  and Siegel sets. Lattices are the item-9 owners above.
- "Jordan projection planned after RealSemisimpleLieGroups §2.4": no roadmap, open pull request
  or library has a Jordan projection. RealSemisimpleLieGroups #6774 adds only §5.8, quaternionic
  hyperbolic space. 3.1 states it.
- "Gromov hyperbolic space … (CoarseGeometryOfGroups, proposed)": CoarseGeometryOfGroupsDictionary
  is on main. Its §§3.1–3.3 and 5.1–5.4 are the sections meant.
- "PolyhedralAndCubicalComplexes (proposed: complexes of simplices)": Layers 5–6 need abstract
  simplicial complexes, which Mathlib has (`AbstractSimplicialComplex`), with Tau Ceti's `IsPure`
  and `orderComplex`. They do not need PolyhedralAndCubicalComplexesDictionary §3.1's metric
  complexes of simplices.
- "Simplicial isomorphisms (Mathlib, Tau Ceti)": neither library has a bundled simplicial map of
  abstract simplicial complexes. Tau Ceti's `OrderedSimplicialComplexCat.Hom` is for ordered
  complexes. 5.1 states simplicial maps and isomorphisms as vertex maps sending faces to faces,
  with Mathlib's `PreAbstractSimplicialComplex.map` as the image.

### Boundaries

As filed, the following are left out:

- the theorems of Patterson–Sullivan, Benoist, Quint, Stuck–Zimmer and Fraczyk–Gelander;
- the shadow lemma and the Hopf–Tsuji–Sullivan dichotomy;
- the structure, rigidity and classification theorems for buildings;
- hyperbolic groups, limit sets and geometric finiteness (CoarseGeometryOfGroupsDictionary,
  HigherTeichmullerTheoryDictionary);
- Anosov representations (HigherTeichmullerTheoryDictionary);
- lattices (above);
- CAT(0) spaces (CATZeroSpaces, CATZeroSpacesPartII);
- Bruhat–Tits buildings (ReductiveGroupsPartII).

The existence results that some definitions are usually stated with are cited remarks only:
Patterson's construction of a density of dimension δ_Γ, Kleiner–Leeb's metric on a Euclidean
building, Davis's CAT(0) metric, and the BN-pair of a strongly transitive action.

## Final targets

Section numbers are proposals for the design. Every section has its own *Needs* line and its
checks. Each filed check was verified during triage. A check that is false or imprecise as filed
is corrected below, and the correction is a check of its own. No filed check is empty.

**Generality decisions** (each a final target beside the filed form, which stays a target as
filed):

1. **Critical exponent (2.1).** Stated for a group Γ acting by isometries on a pseudometric space
   X, metrically properly in the sense of CoarseGeometryOfGroupsDictionary §2.2, so that every
   ball contains finitely many orbit points γo counted with γ. The value is in [0, ∞].
   - The filed setting is a special case: proper X, properly discontinuous action, a rank-one
     symmetric space in the applications.
   - The limsup-of-counts formula and base-point independence are API.
   - GeometricallyFiniteKleinianGroups §11.1 is the ℍ³ case.
2. **Conformal densities (2.4).** Stated on a proper CAT(−1) space X (CATZeroSpacesPartII §3.1 with
   κ = −1, Mathlib `ProperSpace`), with ∂X its visual boundary with the cone topology
   (CATZeroSpacesPartII §12.2). This is Roblin's setting (Rob03, Ch. 1).
   - The measures are finite, nonzero and Borel.
   - The zero family would otherwise be a conformal density of every dimension, and would make
     filed Check 2 false.
   - A Patterson–Sullivan density is a Γ-invariant conformal density of dimension δ_Γ supported on
     the limit set. The filed text puts Patterson's weak-limit construction into the definition;
     it is a theorem (Sul79 §1, Theorem 1; recalled in Kha26 §2.3) and a cited remark here.
3. **Product measures (2.6).** Khalil's (2.2) builds a measure on T¹ℍ_K^d from any two conformal
   densities μ, ν of dimensions s₁, s₂, not only from the Patterson–Sullivan density. 2.6 defines
   `m_{μ,ν}` on the space of geodesic lines of a proper CAT(−1) space (2.5, Hopf coordinates). The
   Bowen–Margulis–Sullivan measure is `m_{μ,μ}` for a Patterson–Sullivan density μ, and the filed
   formula is this case.
   - "Finite for geometrically finite Γ" is stated in Kha26 §2.3 for rank-one symmetric spaces. It
     is not claimed here for pinched Hadamard manifolds, where it can fail.
   - Finiteness is therefore a hypothesis of the normalization, and the geometrically finite
     statement is a cited remark for symmetric spaces.
4. **Busemann cocycle (1.1).** Stated on complete CAT(0) spaces, on the visual boundary of
   CoarseGeometryOfGroupsDictionary §3.2. Independence from the ray is a cited theorem (BH99 Part
   II, Ch. 8, the Busemann functions of asymptotic rays; via CATZeroSpacesPartII §12.1).
   - Sign convention: Tau Ceti's `TauCeti.busemann γ x` is `lim (t − d(γ t, x))`, the negative of
     the usual `b_γ(x) = lim (d(x, γ t) − t)`.
   - So `β_ξ(x, y) = busemann γ y − busemann γ x`. The design states this witness in Conventions.
5. **Asymptotic boundary (1.2).** For any topological space X with a bordification X̄ (a space
   containing X as an open dense subspace), `∂_∞S = cl_X̄(S) ∖ X`. "S has asymptotic boundary Γ"
   means equality, which excludes other ideal accumulation points. Instances:
   - the Gromov bordification of a proper geodesic hyperbolic space (CoarseGeometryOfGroupsDictionary
     §3.2);
   - the cone topology of a proper CAT(0) space (CATZeroSpacesPartII §12.2);
   - the half-space model of ℍ^{n+1}, through GromovHyperbolicGroups §4.5
     (`∂ℍⁿ⁺¹ ≃ₜ OnePoint (EuclideanSpace ℝ (Fin n))`, open pull request #7168).

   Tau Ceti's `UpperHalfPlane.idealBoundary` is the n = 1 case. The use for currents and varifolds
   (support first) is a remark naming the owners of supports, not a definition.
6. **Closed convex hull (1.3).** For a proper CAT(−1) space and a closed set Λ of ideal points
   with at least two points, `CH(Λ)` is the closure of HigherTeichmullerTheoryDictionary §5.2's
   `Hull(Λ)`. The filed characterizations are API with citations:
   - smallest closed convex set whose ideal closure contains Λ;
   - closed convex hull of the union of the lines;
   - in ℍ^{n+1}, the intersection of the closed half-spaces.
7. **Convex core (2.2).** For any discrete group of isometries of a proper CAT(−1) space with
   |Λ_Γ| ≥ 2: the image of `CH(Λ_Γ)` in Γ\X.
   - Khalil's §2.1 phrasing ("smallest convex subset containing the image of Hull") agrees with it
     for symmetric spaces.
   - Its narrower forms are GeometricallyFiniteKleinianGroups §3.2 (ℍ³) and FuchsianOrbifoldsPartII
     §0.2 (ℍ²).
8. **Rank of a parabolic fixed point (2.3).** The filed setting is kept: a rank-one Riemannian
   symmetric space of noncompact type (RealSemisimpleLieGroups §5.5, real rank one), with metric
   normalized to maximal sectional curvature −1.
   - `k_p = 2δ_{Γ_p}` is defined for any metrically proper isometric action with a parabolic
     point. The normalization is what makes it a rank (filed Check 4).
   - Khalil's convention (Kha26, §3, after (3.1)) is part of the definition: k_max = k_min = δ_Γ
     when Γ has no parabolic points.
9. **Proximality (3.2).** Over any local field K, or more generally over K complete for an
   absolute value with its unique extension to an algebraic closure. Three forms:
   - i-proximal;
   - θ-proximal for θ ⊆ {1, …, d − 1}, which is i-proximal for every i ∈ θ. Tsouvalas uses
     {1, q − 1}-proximal matrices (Tso26, proof of Theorem 1.2 and Appendix A).
   - For G as in HigherTeichmullerTheoryDictionary's Conventions: Θ-proximal when α(λ(g)) > 0 for
     every α ∈ Θ.

   The equivalence with an attracting fixed point is a cited remark: on P(V) (Qui02 §II.1.1) and on
   the flag variety of type θ (Qui02 §II.2.6). Quint states it over local fields. The indexing
   caveat of HigherTeichmullerTheoryDictionary is kept: GGKW's P_Θ is RealSemisimpleLieGroups'
   Q_{Π∖Θ}. Quint's spectral-radius form, λ₁(f) = lim ‖fⁿ‖^{1/n} (Qui02 §II.1.1), gives a definition
   by norms. With exterior powers it needs no algebraic closure:
   |λ₁ ⋯ λ_i| = λ₁(Λ^i g).
10. **Jordan projection (3.1).** λ(g) ∈ 𝔞̄⁺ is the unique element with the hyperbolic part g_h of
    the real Jordan decomposition g = g_e g_h g_u conjugate to exp λ(g). Existence and uniqueness
    come from RealSemisimpleLieGroups §2.4 (`existsUnique_ad_mem_closedChamber`). For `GL_d(K)`
    it is the vector of logarithms of the moduli of eigenvalues in non-increasing order. The
    Jordan decomposition and the Jordan projection over local fields are cited from Qui02 §II.2.4.
    That λ(g) = lim μ(gⁿ)/n is a cited remark (spectral radius formula, Qui02 §II.1.1).
11. **Limit cone (3.3).** For any subset of G, in particular a discrete subgroup, with G in
    HigherTeichmullerTheoryDictionary's class. The asymptotic-cone definition is LWW26's (§1, before
    Theorem 1.4).
    - Benoist's original definition is the closed cone spanned by λ(Γ), for Zariski dense Γ (Qui02
      §II.2.7). It agrees with the asymptotic cone of μ(Γ). This is Benoist's theorem (Qui02,
      Théorème II.2.6, citing Benoist's GAFA 1997 paper), a cited remark, not the definition.
12. **Growth indicator (3.4).** For any norm on 𝔞 (LWW26 §2.2; Qui02). Independence of the norm,
    positive homogeneity and upper semicontinuity are API or cited.
    - Rank one: for infinite Γ, ψ_Γ(u) = δ_Γ‖u‖ on 𝔞⁺, with δ_Γ the critical exponent of 2.1 for
      the Killing-norm metric of RealSemisimpleLieGroups §5.5. This added check ties 3.4 to 2.1.
13. **Invariant random subgroups (4.1).** For any locally compact group: a conjugation-invariant
    Borel probability measure on `Sub(G)` (Gel18 Def. 2.1).
    - "Discrete" needs the discrete subgroups to form a Borel set. In a first-countable G they are
      the countable union of the closed sets {H : H ∩ U_n = {1}} (LatticesInLieGroups §2.2), and
      they are open in a Lie group (FG23 §2.3, after [G18, Lemma 1.1]). So "discrete IRS" is
      stated for second-countable G.
14. **The IRS of a subgroup (4.2).** For a closed subgroup Λ of finite covolume, not only a lattice
    (Gel18 §2.1(2); LatticesInLieGroups §1.1).
    - For Λ ≤ H ≤ G with H closed, ν_Λ is a law on Sub(H) ⊆ Sub(G).
    - The filed clause "invariant whenever the ambient conjugation preserves it" is replaced by a
      statement: ν_Λ is H-invariant, and it is G-invariant when H is normal and G = H·Z_G(H), for
      example a direct factor (FG23 Theorem 1.9's ν_Γ for a semisimple factor H ⊲ G).
15. **Stationary random subgroups (4.3).** For any locally compact G and any Borel probability
    measure μ on G. FG23 takes μ bi-K-invariant (§3) and GL23 takes it generating a cocompact
    group; those are hypotheses of their theorems, not of the definition.
16. **Conjugate limits and confined subgroups (4.4, 4.5).** For closed subgroups of any locally
    compact G.
    - FG23 §1.2 states confinement for discrete subgroups of connected centre-free semisimple Lie
      groups, with a compact C ⊆ G and (Λ^g ∩ C) ∖ {1} ≠ ∅.
    - The dictionary's form: {1} is not a conjugate limit, equivalently some compact C ⊆ G ∖ {1}
      meets every conjugate. Triage checked this equivalence: the neighbourhoods of {1} in the
      Chabauty topology are generated by {H : H ∩ K = ∅} for compact K ∌ 1.
    - It agrees with FG23's form in groups with no small subgroups, so in Lie groups (an API item).
17. **Buildings (6.1).** The general, possibly thin, building (AB08 Ch. 4; Dav08 §18.1 in its
    W-distance form), not the filed "thick chamber complex with thin apartments":
    - a simplicial complex Δ with an apartment system 𝒜;
    - each apartment isomorphic to Σ(W, S) for one Coxeter system (W, S);
    - (B1) any two simplices lie in an apartment;
    - (B2) two apartments sharing a chamber are isomorphic fixing their intersection.

    Thick buildings are those that are thick in 5.2. The filed thin-chamber-complex axioms (EK24
    Def. 5.2) agree with these by Tits's theorem (AB08 Thm. 4.131, as EK24 §5.1 cites it), a cited
    remark. The W-distance (chamber system) form of Dav08 §18.1, with residues as T-connected
    components, is the equivalent form that 6.2 and 6.4 read most directly; its equivalence is a
    cited remark (AB08 Ch. 5). Reasons for allowing thin buildings:
    - the filed Davis realization applies the building notions to the Coxeter complex itself,
      which is thin;
    - OP25's Main Theorem is for Coxeter groups;
    - so a thick-only definition would leave the filed 6.4 inconsistent. The filed Check 4
      becomes "a single Coxeter complex with 𝒜 = {Σ} is a thin building, not a thick one".

    EK24's "spherical/affine/hyperbolic = finite/locally finite/otherwise" is not the standard
    meaning. 6.1 uses the type, as Dav08 §18.1 does: W finite; W the Coxeter group of a discrete
    Euclidean Coxeter complex (5.5).
18. **Euclidean Coxeter complexes (5.5).** Kleiner–Leeb's definition (KL97 §4.1.1): W_aff a group
    of affine isometries *generated by reflections*, with finite rotational part. The filed
    "W_aff = T ⋊ W with T any W-invariant group of translations" is broader and wrong for the
    dictionary's purpose. For example, W = S₃ on the plane of type A₂ with T the coweight lattice
    gives the extended affine Weyl group, which is not generated by reflections. The semidirect
    decomposition at a special point is API where it holds (the discrete case). The affine Weyl
    groups of Tau Ceti's `RootSystem/Weyl/Affine` are the discrete instances.
19. **Chamber complexes (5.1).** Mathlib's `AbstractSimplicialComplex` has no empty face. A
    0-dimensional complex therefore has no panels, and its vertices would never be adjacent,
    unlike the convention of AB08, which allows the empty simplex. 5.1 states d ≥ 1, or adds the
    empty face as a convention, and says which (a check).

**Layer 1 (BH99 Part II, Chs. 8–9; Rob03 §1A; Bis25 pp. 6, 24, 28; CATZeroSpacesPartII §§12.1–12.3).**

- **1.1 The Busemann cocycle and horospheres.**
  - Definition: for X complete CAT(0), x, y ∈ X and ξ in the visual boundary (CoarseGeometryOfGroupsDictionary
    §3.2), β_ξ(x, y) = lim (d(x, c(t)) − d(y, c(t))) for a ray c in ξ.
  - Horospheres and horoballs are the level and sublevel sets of y ↦ β_ξ(x, y).
  - API: existence of the limit; independence of c (cited, BH99 Part II, Ch. 8); the cocycle identity;
    equivariance; |β| ≤ d.
  - Filed Checks 1–3, all true.
    - ℝⁿ: ⟨y − x, v⟩.
    - Upper half-plane: log(Im y/Im x), with horizontal horospheres.
    - The identities.
  - Added: the sign witness against `TauCeti.busemann` (decision 4).
- **1.2 The asymptotic boundary of a subset** (decision 5).
  - Filed Checks 1–3, all true: the vertical totally geodesic ℍⁿ; the horoball {y ≥ 1} and
    bounded sets; the vertical rays.
  - Added: for a set S whose boundary contains two points of ℝⁿ, S being a geodesic, the boundary
    is the two endpoints.
- **1.3 The closed convex hull of a set of ideal points** (decision 6).
  - Filed Checks 1–3, all true: two points give a geodesic; a round circle gives the totally
    geodesic plane, the whole sphere gives ℍ³; three points give the ideal triangle; monotonicity.

**Layer 2 (Kha26 §§2.1–2.3, 3.1; Rob03 §§1A–1C; Sul79 §§1, 4; GeometricallyFiniteKleinianGroups for
agreement).**

- **2.1 Poincaré series and critical exponent** (decision 1).
  - Filed Check 1, true: finite groups; ℤ on ℝ; cyclic loxodromic on ℍ².
  - Filed Check 2, true: F₂ on the 4-regular tree has 4·3^{n−1} elements at distance n, so
    δ = log 3.
  - Filed Check 3, corrected. The displayed inequality d(o′, γo′) ≤ d(o, γo) + 2d(o, o′) gives
    the *lower* bound P(s, o′) ≥ e^{−2s·d(o,o′)} P(s, o). The filed upper bound
    P(s, o′) ≤ e^{2s·d(o,o′)} P(s, o) needs the inequality with o and o′ exchanged. The check
    states the two-sided bound for s ≥ 0, from both inequalities.
- **2.2 Convex core** (decision 7).
  - Filed Checks 1–4, all true. The Nielsen core of FuchsianOrbifoldsPartII §0.2 needs Γ
    non-elementary, as stated there.
- **2.3 Rank of a parabolic fixed point** (decision 8).
  - Filed Check 1, true: d ≈ 2 log|γ| on a horosphere of curvature −1, so δ = k/2; the cusp of
    PSL₂(ℤ) has rank 1.
  - Filed Check 2, true. With −4 ≤ K ≤ −1, a Heisenberg lattice of H²_ℂ has
    #{d ≤ R} ≍ e^{2R} (homogeneous dimension 4), δ = 2, k_p = 4. This is consistent with lattices
    of H^n_ℂ having δ = 2n and full cusps δ_Γ/2 = n.
    - Carriers: BallQuotientsAndComplexHyperbolicLattices §1.5 (the boundary and the Heisenberg
      group) and Tau Ceti `MeasureTheory/Group/Heisenberg`.
  - Filed Check 3, true.
  - Filed Check 4, true: rescaling by c divides δ by c.
- **2.4 Conformal densities and Patterson–Sullivan densities** (decision 2).
  - Filed Check 1, true: the visual measures of ℍⁿ have dimension n − 1, and the Poisson kernel
    ratio is e^{(n−1)β_ξ(x,y)}.
  - Filed Check 2, true with nonzero measures.
  - Filed Check 3, true.
  - Added check: a density is determined by its value at one point, dν_y = e^{sβ_ξ(o,y)} dν_o(ξ).
    - So for the trivial group every nonzero finite measure ν_o on ∂X extends to a conformal
      density of every dimension s.
    - Γ-invariance is then the single condition γ_*ν_o = e^{sβ_ξ(o,γo)}ν_o.
- **2.5 Geodesic lines, the geodesic flow and Hopf coordinates** (supporting; Rob03 §1C, printed
  pp. 11–14).
  - G X is the space of geodesic lines ℝ → X with the compact-open topology, and the flow is the
    shift of parameter.
  - The Hopf map c ↦ (c(+∞), c(−∞), β_{c(+∞)}(o, c(0))) goes to ∂²X × ℝ, where ∂²X is the set of
    pairs of distinct points.
  - Its bijectivity is cited: existence and uniqueness of a line between distinct ideal points
    of a proper CAT(−1) space.
  - For a Riemannian manifold, G X is identified with the unit tangent bundle of
    HyperbolicDynamicsAndThermodynamicFormalism §9.3 by c ↦ c′(0) (a check on ℍ²).
- **2.6 Product measures and the Bowen–Margulis–Sullivan measure** (decision 3).
  - Filed Check 1, true: independence of o.
  - Filed Check 2, true: flow invariance and the flip.
  - Added remark: for Γ cocompact, so that Γ\ℍⁿ is a closed hyperbolic manifold, the normalized
    BMS measure is the Bowen–Margulis measure of HyperbolicDynamicsAndThermodynamicFormalism §10.4,
    the measure of maximal entropy. This is a cited remark (Kha26 §2.3: the BMS measure is the
    unique measure of maximal entropy), not a check.

**Layer 3 (Tso26 §2; LWW26 §§1, 2.2; Qui02 §§II.1.1, II.2.4, II.2.6–II.2.7, IV.2;
HigherTeichmullerTheoryDictionary §3.2).**

- **3.1 Jordan projection** (decision 10).
  - Checks:
    - diag(2, 1, 1/2) has λ = (log 2, 0, −log 2);
    - a rotation has λ = 0;
    - the unipotent u = [[1, 1], [0, 1]] has λ = 0 while μ(uⁿ) grows like 2 log n (the gap check
      of HigherTeichmullerTheoryDictionary §3.2);
    - λ(g⁻¹) = ι(λ(g));
    - λ(hgh⁻¹) = λ(g).
- **3.2 Proximal elements** (decision 9).
  - Filed Checks 1–3, all true: diag(2, 1, 1/2); diag(2, 2, 1/4); rotations; Λ² eigenvalues
    4, 1/2, 1/2; the SL_d Jordan-projection form; attraction of ℝe₁ under diag(2, 1)ⁿ.
- **3.3 Limit cone** (decision 11).
  - Filed Checks 1–3, all true.
    - Every infinite discrete Γ ⊂ SL₂(ℝ) has unbounded μ, since K exp(B_R) K is compact.
    - For ⟨diag(e, 1, e⁻¹)⟩, μ(γⁿ) = |n|(1, 0, −1).
    - ι-invariance, from μ(γ⁻¹) = ι(μ(γ)).
- **3.4 Growth indicator function** (decision 12).
  - Filed Checks 1–2, true. Check 2's cone exists because L_Γ is a closed cone and finitely many
    μ(γ) lie in each ball.
  - Added: the rank-one formula ψ_Γ = δ_Γ‖·‖ on 𝔞⁺, and independence of the norm.

**Layer 4 (FG23 §§1.2–1.4, 2.3, Theorem 1.9; Gel18 §§1–2; AGV14 Def. 2; GL23 §1).**

- **4.1 Invariant random subgroups** (decision 13).
  - Filed Checks 1–3, all true: Dirac masses at normal subgroups; abelian G; Sub(ℝ) ≅ [0, ∞]
    (also LatticesInLieGroups §2.2's check); finite groups.
- **4.2 The IRS of a closed subgroup of finite covolume** (decision 14).
  - Filed Checks 1–3, all true. Check 3 holds because the invariant probability on H/Γ is unique
    (ProbabilisticAndMetricNumberTheory §4.9a `lattice_invariant_probability_unique`), and
    x ↦ xg carries H/gΓg⁻¹ to H/Γ.
- **4.3 Stationary random subgroups** (decision 15).
  - Filed Checks 1–3, all true. Check 3: ν ↦ μ∗ν is weak-* continuous because conjugation is
    jointly continuous on the compact Sub(G).
- **4.4 Conjugate limits.**
  - Filed Check 1, corrected. In the affine group of ℝ, every conjugate of ℤ is aℤ (a > 0), and
    each is itself a conjugate limit. The closure of the class is {aℤ : a > 0} ∪ {ℝ, {1}}. The
    *new* limits are the translation group ℝ (a → 0) and {1} (a → ∞). The check says so.
  - Filed Checks 2–3, true.
- **4.5 Confined subgroups** (decision 16).
  - Filed Checks 1–3, all true.
  - Added: the equivalence of the two forms, proved from the Chabauty neighbourhoods of {1}.

**Layer 5 (EK24 §5.1; AB08 Chs. 3–4; Dav08 §7.2; KL97 §4.1.1; ReductiveGroupsPartII, ArithmeticKTheory and DistanceRegularGraphsCodesAndPolygons for instances).**

- **5.1 Chamber complexes and galleries** (decision 19).
  - Filed Checks 1–3, all true.
- **5.2 Thickness.** Thin, thick, uniformly (q+1)-thick (EK24's "q-thick"), and of finite
  thickness.
  - Filed Checks 1–4, all true. The Heawood check agrees with DistanceRegularGraphsCodesAndPolygons'
    `IsThick`, through the 1-dimensional complex of a graph.
- **5.3 Type functions** (EK24 Def. 5.8).
  - Filed Checks 1–3, all true. Check 3: ω(det Λ) mod 2 is well defined on homothety classes,
    because homothety by ϖ adds 2. Adjacent lattices differ by 1. The tree is RG2.2.4's.
- **5.4 The Coxeter complex Σ(W, S)** (supporting; S finite).
  - Simplices are the standard cosets wW_J with J ⊊ S, ordered by reverse inclusion, on Mathlib's
    `CoxeterSystem` and Tau Ceti's `CoxeterSystem.parabolic`. The vertex set is
    ⊔_s W/W_{S∖{s}}.
  - Checks:
    - W = ℤ/2: two points;
    - infinite dihedral: the line triangulated at ℤ;
    - S₃: the hexagon;
    - it is a thin chamber complex with the type function given by s.
- **5.5 Euclidean Coxeter complexes** (decision 18).
  - Filed Checks 1–3, all true for the KL definition: infinite dihedral with walls ½ℤ; T = ℝ,
    non-discrete; type Ã₂ with 6 Weyl chambers.
  - Added non-example: the extended affine Weyl group P^∨ ⋊ S₃.

**Layer 6 (AB08 Chs. 4–6, 12; EK24 Defs. 5.2, 5.13; OP25 §1 Main Corollary and §4; Dav08 Chs. 7,
18).**

- **6.1 Buildings of type (W, S)** (decision 17).
  - Weyl distance δ(C, D) ∈ W, well defined (cited, AB08).
  - Spherical, affine, of finite thickness.
  - Filed Checks 1–3, all true: the (q+1)-regular tree; the Heawood graph with its 6-cycles; the
    flag complex of 𝔽_q³ with q + 1 chambers per panel.
    - The latter is ArithmeticKTheory §3.2's `titsBuilding` read as a simplicial complex (Tau
      Ceti `orderComplex` of the poset).
  - Filed Check 4, reworded (decision 17).
- **6.2 Residues.** J-residues through δ, with the simplicial description by simplices of cotype
  J, spherical residues and panels.
  - Filed Checks 1–3, all true.
- **6.3 Strongly transitive actions** (EK24 Def. 5.13).
  - Filed Checks 1–3, all true. Check 1's GL₃(𝔽_q) action is type-preserving and acts through
    the monomial matrices, as S₃ on the six chambers of a frame.
  - The BN-pair is a cited remark, on Tau Ceti's `TitsSystem`.
- **6.4 Davis realization** (S finite).
  - The order complex (Tau Ceti `orderComplex`) of the poset of spherical residues.
  - Filed Checks 1–3, all true: the barycentric subdivision of the tree; the segment of two edges
    for ℤ/2, and cones for spherical buildings; the free Coxeter group on three involutions.
  - Added: for W right-angled, the realization is a subdivision of the cubical Davis complex of
    RightAngledArtinGroupsAndSpecialCubeComplexes §0.8. OP25 uses Moussong's cellulation (Dav08
    Prop. 7.3.4). Both are cited remarks.

**Layer 7 (KL97 §4.1; Sta24 §1).**

- **7.1 Euclidean buildings, apartments and half-apartments.** Kleiner–Leeb's definition (KL97
  §4.1.2), over a Euclidean Coxeter complex (5.5), possibly non-discrete. X is a Hadamard space
  (complete, and CAT(0) by CATZeroSpaces) with:
  - Δ_mod-directions of segments, 1-Lipschitz for the Alexandrov angle (EB1; CATZeroSpacesPartII
    §2.1);
  - angle rigidity (EB2);
  - an atlas of charts E → X closed under precomposition with W_aff;
  - plenty of apartments: every segment, ray and geodesic lies in one (EB3);
  - compatibility of charts (EB4).

  The filed "any two points lie in the image of one chart" is the consequence of EB3 for segments,
  not the axiom. Half-apartments, walls and thickness (each wall bounds at least three
  half-apartments) are KL97's.
  - Filed Checks 1–3, all true: ℝ with W_aff = {±x + t}; the tree with walls ℤ, with charts sending
    ℤ to vertices; products.
  - Added: the Bruhat–Tits building of ReductiveGroupsPartII RG2.2.1 is an instance. This is a
    cited remark with the four axioms of *building-apartment-axioms*, not proved here.
- **7.2 Weyl sectors and subsectors.** The filed notion, f(y + Δ) for a closed model chamber Δ and
  any y, is the translate of a model Weyl chamber at an arbitrary point. In KL97 §4.1.1 this is a
  *Weyl chamber*, a Weyl cone whose boundary at infinity is a chamber.
  - KL97 uses "Weyl sector with tip p" for something else: a Weyl polyhedron of (E, W_aff(p)),
    where W_aff(p) is generated by the reflections in the walls through p.
  - The two agree at special points p, where W_aff(p) maps onto W. In particular they agree
    everywhere when the translation subgroup is all of E, as in filed Check 2 of 5.5. A merely
    dense one does not suffice: walls at ℤ + √2ℤ in ℝ miss π.
  - 7.2 states the filed notion under the filed name and records KL97's terminology in a check, so
    that a consumer reading KL97 or Sta24 does not confuse them. A subsector is a sector with the
    same chamber at infinity contained in the given one, which is KL97's subsector.
  - Filed Checks 1–3, all true: rays in a tree; quadrants for A₁ × A₁; the Ã₂ cone of angle π/3,
    with y′ + Δ ⊆ y + Δ iff y′ − y ∈ Δ.
  - Added: in the infinite dihedral complex (walls ½ℤ), at y = 1/4 the filed sector [1/4, ∞) is
    not a KL97 Weyl sector with tip 1/4. No wall passes through 1/4, so W_aff(1/4) is trivial and
    the KL97 sectors with that tip are all of ℝ.

## Suppliers

**On main.**

- CoarseGeometryOfGroupsDictionary:
  - §2.2 (metrically proper actions);
  - §§3.1–3.3 (Gromov hyperbolicity, Gromov bordification, visual boundary as a set, rays and
    asymptoty);
  - §5.1 (limit sets of convergence actions);
  - §5.3 (parabolic points).
- CATZeroSpaces §2.1 (Busemann convexity), §3.1 (geodesically convex sets), §6.1 (convex subsets).
- RealSemisimpleLieGroups:
  - §§2.3–2.4 (restricted Weyl group; hyperbolic elements, `existsUnique_ad_mem_closedChamber`);
  - §4.4 (parabolic subgroups and G/P);
  - §§5.3, 5.5 (curvature, rank one ⇔ negative curvature, vector-valued distance);
  - §5.6 (discrete subgroups acting on G/K);
  - §5.7 (complex hyperbolic space).
- GeometricTopology §7.1 (ℍⁿ, `TauCeti.UpperHalfSpace`).
- FuchsianOrbifoldsPartII §§0.1–0.2 (Fuchsian limit set, Nielsen core).
- BallQuotientsAndComplexHyperbolicLattices §1.5 (boundary and Heisenberg group).
- HyperbolicDynamicsAndThermodynamicFormalism §9.3 (geodesic flows), §10.4 (Bowen–Margulis measure
  of a basic set; comparison only).
- RandomClosedSetsAndBooleanModels §1.1 (`fellTopology`).
- ProbabilisticAndMetricNumberTheory §4.9a (invariant probability on G/Γ).
- ReductiveGroupsPartII RG2.1.4, RG2.2.1, RG2.2.4 (instances).
- ArithmeticKTheory §3.2 (instance).
- DistanceRegularGraphsCodesAndPolygons (Conventions, Layer 8; instance and agreement).
- ReflectionInvariantTheory §3.1 (chambers of finite real reflection groups).
- RepresentationTheory/RootSystems and RepresentationTheory/LieHighestWeight (affine Weyl groups,
  instances).

**Open pull request, in the merge order.**

- HigherTeichmullerTheoryDictionary (#6376, position 516):
  - §3.2 (Cartan projection);
  - §5.1 (limit sets);
  - §5.2 (`Hull(A)`).

  This roadmap goes after it.

**Open pull requests not in the merge order** (outside authors; each must merge, or be added to
the merge order, before this roadmap).

- CATZeroSpacesPartII (#7160):
  - §2.1 (the Alexandrov angle, for KL97's axiom EB1 in 7.1);
  - §3.1 (CAT(κ), so CAT(−1));
  - §3.5 (CAT(κ < 0) ⇒ Gromov hyperbolic);
  - §6.5 (Riemannian manifolds of curvature ≤ κ, which makes the normalized rank-one symmetric
    spaces CAT(−1));
  - §§12.1–12.3 (rays from a base point, cone topology, comparison).
- GromovHyperbolicGroups (#7168) §2.4 (ℍⁿ hyperbolic) and §4.5 (∂ℍⁿ⁺¹ ≃ₜ OnePoint ℝⁿ).
- LatticesInLieGroups (#7217) §1.1 (finite covolume) and §2.2 (`chabauty G`).

None of the three cites this roadmap, so there is no cycle. Their own suppliers (CoarseGeometry,
PolyhedralAndCubicalComplexes and LengthSpaces dictionaries, positions 511–515) are earlier in the
order.

**Agreement remarks only (not suppliers).**

- GeometricallyFiniteKleinianGroups #7236 (§§3.1, 3.2, 11.1, 11.2).
- RightAngledArtinGroupsAndSpecialCubeComplexes #7239 (§0.8).
- GeometricConvergenceOfHyperbolicManifolds #7235 (§§1.1–1.2).

**Libraries.**

- Mathlib:
  - `IsIsometricSMul`, `ProperSpace`, `Summable`, `Filter.limsup`;
  - `ClosedSubgroup`, `MeasureTheory.ProbabilityMeasure`, `Measure.map`;
  - `AbstractSimplicialComplex`, `PreAbstractSimplicialComplex.map`;
  - `CoxeterSystem`, `CoxeterMatrix`;
  - `LinearMap.singularValues`, `spectralNorm`, `Module.End` eigenvalues, `exteriorPower`;
  - `AffineIsometryEquiv`, `EuclideanGeometry.reflection`, `OnePoint`.
- Tau Ceti:
  - `TauCeti.busemann`, `TauCeti.IsCATZeroSpace`;
  - `UpperHalfPlane.idealBoundary`, `UpperHalfPlane.idealConvexHull`, `TauCeti.UpperHalfSpace`;
  - `Subgroup.IsLattice`;
  - `PreAbstractSimplicialComplex.IsPure`, `orderComplex`;
  - `CoxeterSystem.parabolic`, `TitsSystem`;
  - `RootSystem/Weyl/Affine` (affine Weyl groups);
  - `MeasureTheory/Group/Heisenberg`.

## Consumers

- Later roadmaps on the theorems left out:
  - Patterson–Sullivan theory in rank one and higher rank, and exponential mixing (Kha26);
  - Quint's and Benoist's theorems, and temperedness (LWW26);
  - Stuck–Zimmer, stationary random subgroups and infinite injectivity radius (FG23, GL23);
  - high-dimensional expanders from buildings (EK24);
  - rank rigidity (Sta24);
  - biautomaticity (OP25);
  - minimal surfaces in ℍ³ with given asymptotic boundary (Bis25).
- GeometricallyFiniteKleinianGroups: its §§11.1–11.2 are the ℍ³ cases of 2.1 and 2.4.
- HomogeneousDynamicsOnHyperbolicManifolds: BMS measures in infinite volume, which it leaves out.
- LatticesInLieGroups and GeometricConvergenceOfHyperbolicManifolds: IRS and confined subgroups
  beside their Chabauty spaces.
- ReductiveGroupsPartII and ArithmeticKTheory: their buildings as instances of 6.1 and 7.1.
- RightAngledArtinGroupsAndSpecialCubeComplexes: Davis realizations.
- HigherTeichmullerTheoryDictionary's successors: limit cones and proximality of Anosov
  representations.

## Sources

All are recorded in `packages/NonpositiveCurvatureAndDiscreteGroupsDictionary/sources.toml`. The
arXiv versions read are named in each entry's version note. The design checks published numbering
before citing a published version, or cites the arXiv version read.

**The census papers (all open-repository, certified).**

- **Kha26** Khalil, JAMS 39 (2026), arXiv:2305.00527v3:
  - §2.1 (limit set, hull, convex core, parabolic points);
  - §2.3 ((2.1) critical exponent, Busemann function, conformal density, (2.2) the measure
    m_{μ,ν} and BMS);
  - §3, (3.1) and the sentence after it (k_max = k_min = δ without cusps);
  - §3.1 (rank of a parabolic point as twice the critical exponent of its stabilizer).
- **FG23** Fraczyk–Gelander, Ann. of Math. 197 (2023), arXiv:2101.00640v3:
  - §1.2 (confined subgroups, conjugate limits);
  - §§1.3–1.4 (stationary measures on Sub_d(G));
  - Theorem 1.9 and the sentence after it (ν_Γ);
  - §2.3 (Sub(G), Sub_d(G), discrete stationary random subgroups).
- **EK24** Evra–Kaufman, JAMS 37 (2024), arXiv:1510.00839v3, §5.1: Definitions 5.1 (chamber
  complex, thin, q-thick), 5.2 (building), 5.8 (type function), 5.13 (strongly transitive), and
  Example 5.4.
- **Sta24** Stadler, Invent. Math. 235 (2024), arXiv:2212.07092v1, §1 (Main Theorem: Euclidean
  buildings; Kleiner–Leeb's Flat Sector Lemma). It cites KL97 for the definitions.
- **LWW26** Lutsko–Weich–Wolf, Duke Math. J. 175 (2026), arXiv:2402.02530v3:
  - §1 (the Benoist limit cone, before Theorem 1.4);
  - §2.2 (the growth indicator function, its properties and the limit cone as {ψ_Γ > −∞}).
- **Bis25** Bishop, Ann. of Math. 202 (2025), the author's copy of the published version (OCR of an
  image-only scan; printed pages read from the page heads):
  - p. 6 (the hull CH(Γ) of a curve in ℝ² ⊂ ∂ℍ³ and surfaces with asymptotic boundary Γ);
  - p. 24 (the hyperbolic convex hull in ℍ^{n+1});
  - p. 28, Definitions 18–19 (asymptotic boundaries of minimal surfaces).
- **OP25** Osajda–Przytycki, Invent. Math. 242 (2025), arXiv:2206.07804v2:
  - §1 (Main Corollary: Davis realisation of a building);
  - §4 (the Davis complex via Dav08 Prop. 7.3.4).
- **Tso26** Tsouvalas, Duke Math. J. 175 (2026), arXiv:2402.09339v4, §2 (i-proximal elements,
  subgroups and representations).
- **JW24** Ji–Wu, Invent. Math. 237 (2024), arXiv:1812.02295v3, §1 (visibility manifolds and
  geometric boundaries). Cited for the owned notions of rays and boundaries.
- **LR24** Lafont–Ruffoni, Invent. Math. 236 (2024), arXiv:2206.03620v4, §1 (locally CAT(−1)
  hyperbolization). Cited for the owned CAT(κ) notion.

**Definitional sources.**

- **Gel18** Gelander, *A lecture on invariant random subgroups*, arXiv:1503.08402v2:
  - §1 (the Chabauty topology);
  - Definition 2.1 (IRS);
  - §2.1(1)–(2) (normal subgroups; finite-covolume subgroups).
- **AGV14** Abért–Glasner–Virág, Duke Math. J. 163 (2014), arXiv:1201.3399v1, Definition 2 (IRS of
  a countable group).
- **GL23** Gekhtman–Levit, arXiv:2303.04237v4, §1 (µ-stationary random subgroups of Is(X)).
- **KL97** Kleiner–Leeb, Publ. Math. IHÉS 86 (1997), Numdam, printed pp. 149–151:
  - §4.1.1 (Euclidean Coxeter complexes: generated by reflections, finite rotational part; walls,
    half-apartments, Weyl sectors, subsectors and Weyl chambers);
  - §4.1.2 (axioms EB1–EB4, apartments, thickness).
- **Rob03** Roblin, Mém. SMF 95 (2003), Numdam, Chapter 1 (printed page = PDF page − 6):
  - §1A (proper CAT(−1) spaces, boundary, Busemann cocycle);
  - §1B (critical exponent, conformal densities, printed p. 9);
  - §1C (geodesic flow, Hopf coordinates, the Bowen–Margulis–Sullivan measure, printed pp. 11–14).
- **Sul79** Sullivan, Publ. Math. IHÉS 50 (1979), Numdam:
  - §1 (conformal densities, Theorem 1);
  - §4 (the associated invariant measure for the geodesic flow).
- **Qui02** Quint, Comment. Math. Helv. 77 (2002), author's page:
  - §II.1.1 (spectral radius; proximal ⇔ attracting fixed point);
  - §II.2.4 (Jordan decomposition);
  - §II.2.6 (θ-proximal ⇔ attracting fixed point in the flag variety);
  - §II.2.7 with Théorème II.2.6 (the limit cone and Benoist's theorem);
  - §§III.2–III.3 and §IV.2 (the growth indicator; {ψ_Γ > −∞} is the limit cone).
- **Dav08** Davis, *The Geometry and Topology of Coxeter Groups* (2008), the author's 2007
  manuscript (printed page = PDF page − 16):
  - §7.2 (Σ as the realization of the poset of spherical cosets);
  - Proposition 7.3.4 (the cell structure);
  - §18.1 (chamber systems, residues, buildings of type (W, S), spherical and Euclidean);
  - §18.2 (Geom(Φ), the realization of the poset of spherical residues).
- **BH99** Bridson–Haefliger, *Metric Spaces of Non-Positive Curvature*: uncertified (paywalled).
  Cited by chapter only (Part II, Chs. 8–9), for the independence of the Busemann cocycle from the
  ray and for lines between ideal points.
- **AB08** Abramenko–Brown, *Buildings*: uncertified (paywalled). Cited by chapter (Chs. 3–6, 12).
  Theorem 4.131 is cited as EK24 §5.1 cites it.

Not recorded:
- Benoist's GAFA 1997 paper is cited only through Qui02 Théorème II.2.6.
- Corlette–Iozzi (Trans. AMS 1999) was tried for the complex hyperbolic critical exponents. The
  AMS host refused the fetch (HTTP 403). It is not needed: 2.3's Check 2 rests on
  BallQuotientsAndComplexHyperbolicLattices §1.5 and Kha26 §3.1. So it is not requested.

## Risks

- **Open-pull-request suppliers outside the merge order.** CATZeroSpacesPartII, GromovHyperbolicGroups
  and LatticesInLieGroups are open pull requests by an outside author, not in the board's merge
  order. Layer 1, 2.2–2.6, 4.1 and 4.2 cite them.
  - If one is closed unmerged before the design, the design states that notion itself in a
    section of its own, by the "No gaps" rule, with an agreement remark. These are: CAT(−1) from
    CATZeroSpacesPartII §3.1; the cone topology from §12.2; `Sub(G)` on RandomClosedSetsAndBooleanModels
    §1.1 from LatticesInLieGroups §2.2.
  - The report names them for the maintainers as suppliers that must precede this roadmap.
- **Second planning of narrower forms.** GeometricallyFiniteKleinianGroups #7236 states the ℍ³
  forms of 2.1, 2.2 and 2.4. The general forms here are the owners in the generality the papers
  need. That roadmap should cite them once both have merged; this triage does not edit it.
- **Carriers far above the library.**
  - Neither library has the visual boundary of a CAT(0) space, CAT(κ) for κ ≠ 0, the space of
    geodesic lines, the real Jordan decomposition in a Lie group, or the Chabauty topology.
  - Layers 1–2 and 3.1 may be README-only beyond what can be stated on rays, `ProperSpace` and
    `Summable`.
  - Layers 4–6 have carriers (`ClosedSubgroup`, `ProbabilityMeasure`, `AbstractSimplicialComplex`,
    `CoxeterSystem`, `orderComplex`). Suggested.lean can state their definitions with the
    Fell/Chabauty topology as a simple local definition, as LatticesInLieGroups' Suggested.lean
    does.
- **Simplicial maps.** No bundled simplicial isomorphism of abstract simplicial complexes exists.
  5.1 must define one (a vertex bijection carrying faces onto faces) before 6.1's axiom (B2).
- **Sources behind paywalls.** BH99 and AB08 are recorded uncertified, with chapter locators.
  Every definition they support also has an open source: Rob03 and KL97 on Numdam, Dav08 on the
  author's page, EK24, and the census papers. So no target depends on a text that cannot be read,
  and nothing is requested.
- **OCR text.** Bis25 is read from an OCR of an image-only scan. Its symbols (Γ, ℍ³) are garbled in
  the extraction, so the design checks any formula it takes from it on the rendered page.
- **Scope breadth.** Three unrelated areas share one dictionary: negative curvature, reductive
  groups and random subgroups, and buildings. Splitting into "discrete groups in negative curvature
  and reductive groups" (Layers 1–4) and "buildings" (Layers 5–7) is a fallback if one README
  becomes too long.
