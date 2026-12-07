Verdict: design
Name: ConeComplexesAndSubdivisions
Base: none
Owner: none

# Cone complexes with integral structure, projective and regular subdivisions, and the Knudsen–Mumford–Waterman theorem for complexes

**Why a new roadmap.** Nothing on main, in the open roadmap pull requests or on the board plans
cone complexes with integral structure: cones glued along faces, each with its own lattice and no
ambient lattice. The same holds for their subdivisions, for projectivity of a subdivision relative
to the complex it subdivides, for the multiplicity of a simplicial cone, for star subdivisions at
arbitrary lattice points, for normal fans, for lattice polytopal complexes, and for the forms of
the Knudsen–Mumford–Waterman (KMW) theorem for complexes. The pinned Tau Ceti has fans in one
lattice (`TauCeti.Toric.Fan`), `Fan.IsSubdivision`, and star subdivisions of regular fans along a
cone (`Fan.starSubdivisionAlong`), and nothing more general.

- *Not a duplicate.* The closest owners each have one special case, and each is cited below, not
  re-planned:
  - UnimodularTriangulationsAndKnudsenMumfordWaterman (open pull request #4526) has one lattice
    polytope in `ℝ^d`. Its "Scope and ownership" lists as *not treated* the compatible version for
    conical polyhedral complexes (KKMS, Chapter III), the effective bound of HPPS Theorem 4.5, and
    flag triangulations, which are what this target adds.
  - ScatteringDiagrams §1.1 has polyhedral complexes inside one vector space.
  - WeilConjectures §6.3 has a regular projective subdivision of a complete fan.
  - HeightsRationalPointsAndObstructions §3.15 and ShimuraCompactifications §§0.13–0.15 have
    equivariant and arithmetic refinements of fans.
- *Not a Part II.* The one roadmap this continues, UnimodularTriangulationsAndKnudsenMumfordWaterman,
  is an open pull request, not on main. Its subject is one polytope. This target's subject is
  complexes of cones, of which the KMW theorem for complexes is one layer out of seven.
- *Not a merge.* The six open targets of this family (#26494 LocalUniformization, #26495
  ToricWeakFactorization, #26496 WeightedBlowUps, #26516 ToroidalEmbeddings, #26535
  ToroidalSemistableReduction, #26543 WeakFactorizationOfBirationalMaps) and #26497
  NormalizedLinksAndModelFunctions cite this target by layer and letter as their supplier. Their
  "Not in scope" paragraphs leave cone complexes, subdivisions, projectivity and the KMW theorem
  for complexes to it. None of them plans these objects, and this target was filed first (#26493).

The name is the suggested one. No roadmap, pull request or package uses it.

## Scope

### Owned here

1. **Cones with integral structure.** A cone `(σ, N_σ)` is a toric cone spanning `N_σ ⊗ ℝ`, with
   its dual monoid. The section also covers morphisms and face morphisms.
2. **Cone complexes.** These are cone complexes in the sense of KKMS, in the form of CCUW
   Definition 2.1, and generalized cone complexes (ACP §2.6). The section covers supports,
   morphisms and face maps, star, closed star and link, and the complex of a `TauCeti.Toric.Fan`.
3. **Lattice data on a complex.** Lattice alterations and the alterations they induce along a
   morphism. Positive integral linear functions `ℓ` and the lattices `N^(c) = {n : c ∣ ℓ(n)}`.
4. **Subdivisions.** Composition, the coarsest common refinement, the subdivision induced along a
   morphism, and simplicial and regular complexes.
5. **Multiplicity and star subdivisions.** The multiplicity of a simplicial cone in its own
   lattice, box points and the index formula. Star subdivision of a cone complex at any lattice
   point outside the zero cones, which generalises `Fan.starSubdivisionAlong` rather than
   duplicating it. Barycentric subdivision.
6. **Projectivity.** Conewise linear functions, convexity over a complex, the subdivision of a
   convex function, projective subdivisions and how projectivity behaves under the operations
   above (permanence), and the relative Chow lemma.
7. **Normal fans.** Normal fans of full-dimensional rational polyhedra with their support
   functions, and the polytope of a strictly convex function on a complete fan.
8. **Simplicial and regular subdivisions.** Simplicial and regular subdivisions of every finite
   cone complex, projective over it, by star subdivisions.
9. **Lattice polytopal complexes.** Lattice polytopes with their own affine lattices, lattice
   polytopal complexes and their dilations. Lattice subdivisions with arbitrary cells, regular
   subdivisions with arbitrary cells, and strong pulling.
10. **HPPS beyond the one-polytope roadmap.** The index-reduction statements of HPPS at the
    generality of the source (Lemma 4.16, Corollary 4.18, Theorem 4.19). Also the two items
    UnimodularTriangulationsAndKnudsenMumfordWaterman leaves out for one polytope: flagness
    (Theorem 4.11 (4), Corollary 4.12) and the effective bound (Theorem 4.5).
11. **KMW for complexes.** The theorem for lattice polytopal complexes and for cone complexes over
    the half-line.

### Boundaries: imported by section, never restated

- **UnimodularTriangulationsAndKnudsenMumfordWaterman (#4526).** Imported: its Conventions
  (`IsLatticePolytope`, `latticeIndex`, `IsLatticeTriangulation`, `IsUnimodular`,
  `IsRegularTriangulation`, `IsNondegenerateBoxPoint`, `canonicalCells`, `canonicalFaces`) and
  §§1.1, 2.2, 2.3, 3.1, 3.2, 4.1, 4.2, 4.4. That roadmap works in `ℝ^d` with `ℤ^d`. This roadmap
  keeps the pair `(P, A_P)`, because the cells of a complex have no common ambient lattice. It
  builds the transport along an affine lattice isomorphism `A_P ≅ ℤ^d`; the route of §4.4 there
  already uses such a transport for its reduction to full dimension.
- **ScatteringDiagrams §1.1.** Imported: rational polyhedra (`RationalAffinePolyhedron`,
  `IsPolyhedralFace`), `FinitePolyhedralComplex` in one space with `commonRefinement`,
  homogenization, rational Minkowski–Weyl, and `toFan`/`ofFan`. Uses here:
  - inside each cone, these are the carriers for the fans `Φ_σ` of a subdivision and for their
    common refinements;
  - the comparison of Layer 0 with fans goes through `ofFan`, not through a third conversion.
- **WeilConjectures §6.3.** Owns the regular projective subdivision of a complete fan, with a
  function strictly convex on the whole space. It is not restated here. The nonprojective
  complete regular fan of §6.4 is a Check.
- **HeightsRationalPointsAndObstructions §3.15 and ShimuraCompactifications §§0.13–0.15.**
  - §3.15 owns `galoisStableSmoothProjectiveFan_exists` and "the finite equivariant regular
    subdivision construction" by decreasing multiplicities.
  - §§0.13–0.15 own arithmetic cone systems with their common and smooth projective refinements.
  - Both use the same local steps as this roadmap: multiplicity, star subdivision at a box point,
    and the drop of multiplicity. They state them with a group action and in one lattice.
  - The design must name these sections at the local lemmas and record that its statements, for a
    cone in its own lattice and without a group, are the trivial-group case of their steps.
    Neither section is re-planned.
- **Siblings and other neighbours.**
  - ToricWeakFactorization (#26495): cobordisms of fans, π-desingularization, weak factorization
    of regular fans and complexes, and the functoriality of Abramovich–Temkin Lemma 3.5.1.
  - ToroidalEmbeddings (#26516): the complexes of toroidal embeddings and the dictionary between
    subdivisions and modifications.
  - ToroidalSemistableReduction (#26535): semistable reduction of schemes. It names, and does not
    target, the combinatorial semistable reduction over a base of dimension at least two
    (Abramovich–Karu Conjecture 8.4; Karu Conjecture 1.5; Adiprasito–Liu–Temkin Theorems 2.7 and
    3.3). That statement is therefore not a target here either.
  - WeightedBlowUps (#26496): Rees algebras and weighted blow-ups.
  - IntegralClosureOfIdealsAndReductionsPartII §6.4: the Newton polyhedron of a monomial ideal and
    its lattice points.
  - GroebnerGeometry: Ehrhart theory and initial ideals.
- **Toric geometry outside the combinatorics.** Toric schemes, invariant divisors and ampleness
  belong to the library, AnalyticToricGeometryPartII, WeilConjectures §6.2 and
  ShimuraCompactifications §0.16. MixedHodgeModulesAndIrregularHodgeTheory names a gap
  "toric-normal-fan" against AnalyticToricGeometryPartII. This roadmap supplies its combinatorial
  half (the normal fan, a regular complete refinement, and `P` cut out by the rays of every
  refinement). The divisor half stays with AnalyticToricGeometryPartII.
- **Named only, not targets until published or independently checked.**
  - Abramovich–Rojas: Theorem 0.10, Corollary 0.11, Lemma 2.1 and Corollary 2.2.
  - Adiprasito–Liu–Temkin: Theorem 3.5 read for complexes, with Remark 3.4.
  - Liu: Theorem 1.2.
  - The questions of HPPS §1.5.3.

### Conventions this roadmap fixes for the family

The filing leaves four conventions of the family open: cone complex against generalized cone
complex, multiplicity, star subdivision, and convex against superadditive functions. This roadmap
is the first supplier of the family, so its design decides them. The recommendation is to take
them as filed:

- a cone complex in the sense of KKMS and CCUW Definition 2.1, with generalized cone complexes
  separate;
- Danilov's multiplicity;
- star subdivision at any lattice point outside the zero cones;
- convex functions (the lower-hull convention of HPPS and of Abramovich–Temkin §3.2 (1)).

Explicit sign comparisons are needed with:

- Lan's superadditive `pol` in ShimuraCompactifications §0.15;
- the convex convention of HeightsRationalPointsAndObstructions §3.15;
- the strict lower faces of UnimodularTriangulationsAndKnudsenMumfordWaterman, Conventions;
- Danilov §6.9 (superadditive).

### Corrections to the filing

1. *Stale supplier name.* "ReesValuationsAndNormalizedBlowUps Layer 4 (k)" no longer exists. That
   target was triaged as IntegralClosureOfIdealsAndReductionsPartII, and the Newton polyhedron of a
   monomial ideal is its §6.4. That design is under review on the board.
2. *Karu's numbering.* The published text (Discrete Comput. Geom. 23 (2000)) numbers the
   semistability definition 1.4 and the combinatorial conjecture 1.5. The arXiv version numbers
   them 1.3 and 1.4. Cite the published numbering, as ToroidalSemistableReduction does.
3. *Layer order.* The filing's Layer 1 (g) uses projectivity, which is Layer 2. Its Layer 2 (e)
   uses strong pulling, which is Layer 4 (f). The design orders its layers by dependency.
4. *KKMS locators.* These pages and items are verified as Abramovich–Rojas cites them (§0.2, the
   proof of Theorem 0.6, §2): p. 69 Definition 5, p. 70 Definition 6, p. 86 Definition 2, p. 91
   condition (∗), Corollary 1.12, and Chapter III Theorem 4.1, p. 161, as interpreted in
   Chapter II §3.
   - "Chapter I §2, Theorem 11" (filed "from memory") and "Lemma 1, p. 33" (as cited by
     Abramovich–Karu) cannot be checked here.
   - The book is uncertified, so these are attributions only.

### Generality (the general statements are the targets)

- **(a) KMW for cone complexes.** The filing states it for Karu's complexes (any two cones meet
  in one common face, exactly one zero cone) and marks the general case "to be established by
  checking the original". The target is the general statement (T10), for every finite cone
  complex of Layer 0 (b) with a positive integral linear function. The reduction stays inside
  this roadmap:
  - In the barycentric subdivision `B(Σ)`, cones are spanned by the barycentres of chains of
    faces, so two cones meet in the cone of their common subchain: one common face.
  - `B(Σ)` is projective over `Σ` (Abramovich–Temkin Lemma 3.4.1 (1)), and projective
    subdivisions compose (T4).
  - Several zero cones need no extra argument: the polytopal-complex form (T9) is for arbitrary
    finite complexes, connected or not, so one `c` serves all components.
  - Karu's form is the step of this argument, not the target.
- **(b) Normal fans.** The filing has the normal fan of a full-dimensional polytope, and separately
  names the normal fan `Σ_𝔞` of the unbounded Newton polyhedron as "to be established". The target
  is the normal fan of every nonempty full-dimensional rational polyhedron `P`:
  - its support is the dual of the recession cone, and it is complete exactly when `P` is bounded;
  - `−h_P` is strictly convex for it over that support.
  
  `Σ_𝔞` is then an instance: the recession cone is the orthant and `h_{P_𝔞}` is the order
  function of `𝔞`. Its identification with the subdivision of `−ord_𝔞` is a case of T6.
  Full-dimensionality remains a hypothesis, since without it the normal cones contain a line and
  are not cones of a `Fan`.
- **(c) Regular and simplicial subdivisions.** The filing marks for checking against the book
  that every finite cone complex has a subdivision that is projective over `Σ`, keeps every
  regular cone, is obtained by star subdivisions at lattice points, and is regular. The target is
  that statement itself (T7), proved by Danilov's argument (§§8.1–8.2) run conewise:
  - box points of a face are box points of every cone containing it;
  - in a cone complex a face occurs at most once in each cone;
  - so a star subdivision at a box point is well defined on the complex, and touches only cones
    that contain a non-regular face.
  
  Projectivity comes from the star-subdivision function of T4 and composition. The same holds for
  the simplicial subdivision with the same rays.
- **(d) Star subdivisions of cone complexes.** These are definitions with short lemmas, and are
  final targets (T3), not marks.

## Final targets

Each target is to be stated in `Suggested.lean` with only simple definitions. A cone complex is
data: a structure with no `sorry`. Locators are given in the source's own numbering. Printed
pages are given where the source has them.

### T1. Cone complexes and the complex of a fan

**Hypotheses.** `Σ` is a finite cone complex in the sense of CCUW Definition 2.1: cones with
integral structure and face morphisms, containing the identities, closed under composition,
every face the image of exactly one of them, and at most one between two cones. The empty
complex is allowed.

**Statements.**

1. Every cone maps injectively to the support `|Σ|`.
2. `|Σ|` is the disjoint union of the relative interiors of the cones (ACP Proposition 2.2.2).
3. Each connected component has exactly one zero cone.
4. The two descriptions of morphisms agree: by cones, with no factoring through a proper face, or
   as continuous maps of supports that factor conewise (CCUW Remark 2.2; ACP §2.2).
5. Every generalized cone complex has a reduced presentation, and its space is the disjoint union
   of the quotients of the relative interiors by the groups of self-maps (ACP Proposition 2.6.2).
6. A `TauCeti.Toric.Fan` `Φ` gives a complex with cones `(σ, N ∩ span σ)`. A `FanHom` gives a
   morphism with target cones `FanHom.leastCone`. A nonempty fan has one zero cone, and in it any
   two cones meet in one face. `σ` is generated by a basis of `N ∩ span σ` exactly when
   `IsRegularCone`.

**Checks.**

- Two quadrants glued along both boundary rays are a cone complex and not the complex of a fan.
- The empty fan gives the empty complex.

**Locators.** ACP §§2.1–2.2, 2.6; CCUW §2.1, Definition 2.1, Remark 2.2; KKMS Chapter II §1,
Definitions 5–6 (attribution).

### T2. Subdivisions, lattice alterations and induced structures

**Statements.**

1. A subdivision of `Σ` gives each cone `σ` a fan `Φ_σ` in `N_σ` with
   `Fan.IsSubdivision Φ_σ (Fan.ofCone σ)`, compatibly on faces. Subdivisions compose.
2. Two subdivisions have a coarsest common refinement, formed conewise with ScatteringDiagrams'
   `commonRefinement`.
3. A subdivision is the same as a cone complex with a morphism to `Σ` that is bijective on
   supports and on lattice points.
4. The subdivisions of the complex of a fan `Ψ` are the complexes of the fans `Φ` with
   `Fan.IsSubdivision Φ Ψ`.
5. For `f : Σ_X → Σ_B` and a subdivision of `Σ_B`, the cones `σ ∩ f_σ⁻¹(τ′)` form the coarsest
   subdivision of `Σ_X` with a morphism to it (Abramovich–Karu Definition 8.3 (1)).
6. A lattice alteration of `Σ_B` induces the lattices `N_σ ∩ f_σ⁻¹(N′_τ)` on `Σ_X`. This is the
   least change of lattices of `Σ_X` admitting a morphism to it, i.e. the largest sublattices
   (Abramovich–Karu Definitions 8.2, 8.3 (2)).
7. For a positive integral linear function `ℓ`, the lattices `N^(c)` are the alteration induced
   by `cℤ ⊆ ℤ`.

**Check.** A zero cone and a ray have only the identity subdivision.

### T3. Multiplicity, box points and star subdivisions

**Hypotheses.** `σ` is simplicial in its own lattice `N_σ`, with primitive ray generators `v_i`.

**Statements.**

1. `mult(σ) = [N_σ : ⊕ ℤ v_i]` is the number of box points: the points of `N_σ` in
   `ZSpan.fundamentalDomain` of the `v_i`, via `ZSpan.quotientEquiv`.
2. `mult(σ) = 1` exactly when `σ` is regular, and `mult(τ)` divides `mult(σ)` for a face `τ`.
3. A nonzero box point lies in the relative interior of exactly one face, and is a box point of
   that face with all coefficients in `(0, 1)`.
4. *Index formula.* For `x = Σ a_i v_i` in `N_σ` with `a_j > 0`, the subgroup generated by `x` and
   the `v_i` with `i ≠ j` has index `a_j · mult(σ)`.
5. Hence at a nonzero box point every new cone inside `σ` through `x` has smaller multiplicity.
6. *Star subdivision of a cone complex.* At a lattice point `x` outside the zero cones it is a
   subdivision. Its rays are those of `Σ` and `ℝ_{≥0}x`, and it is simplicial if `Σ` is. It is
   the identity on a simplicial complex when `x` spans a ray.
7. *Comparisons with the library.* At the barycentre of a nonzero cone of a regular fan, the star
   subdivision is the complex of `Fan.starSubdivisionAlong`. For simplicial complexes whose cones
   are determined by their rays, the ray sets are the faces of Tau Ceti's `stellarSubdivision`.

**Check.** In `ℤ²` the cone spanned by `(1,0)` and `(1,2)` has multiplicity 2, with box point
`(1,1)`. The star subdivision at `(1,1)` gives two regular cones.

**Locators.** Danilov §§8.1–8.2 (printed pp. 123–124); Karu §1.2; HPPS §4.3;
Abramovich–Matsuki–Rashid Definition 2.1.

### T4. Conewise linear functions and projective subdivisions

**Definitions.**

- `PL(Σ)` and its rational and integral parts.
- `ψ` is *convex over* `Σ` when it is `ConvexOn` on every cone of `Σ`.
- `ψ` is *strictly convex* for `Σ′` over `Σ` when, in each cone of `Σ`, distinct top-dimensional
  cones of `Σ′` carry distinct linear functions.

**Statements.**

1. For rational `ψ`, convex over `Σ`, the loci where `ψ` agrees with one of its linear pieces form
   a subdivision `Σ_ψ`. It is the coarsest on which `ψ` is conewise linear, and `ψ` is strictly
   convex for it (Abramovich–Rojas §0.2 and Remark 0.9; Abramovich–Temkin §3.2 (1)).
2. *Permanence of projectivity.*
   - The identity is projective.
   - A composite is projective, with function `ψ + εψ′` (KKMS Corollary 1.12, as cited by
     Abramovich–Rojas §2: attribution).
   - Restriction to a subcomplex or a closed star preserves projectivity.
   - The subdivision induced along a morphism is projective, with function `ψ ∘ f`
     (Abramovich–Karu, the remark after Definition 8.3 and the proof of Proposition 4.4).
   - A star subdivision at any lattice point outside the zero cones is projective. The function is
     `−max{t ≥ 0 : z − t x ∈ σ}` on the cones containing `x`, and `0` on the others.
3. *Relative Chow lemma.* Every subdivision is refined by one projective over `Σ`
   (Abramovich–Karu Lemma 4.3).

### T5. Barycentric subdivision

**Hypotheses.** `Σ` is a cone complex or a generalized cone complex.

**Statements.**

1. `B(Σ)` is obtained by barycentric star subdivisions in decreasing dimension.
2. `B(Σ)` is a simplicial cone complex, projective over `Σ`. Any two of its cones meet in one
   common face.
3. For regular `Σ`, `B(Σ)` is obtained by regular star subdivisions.
4. For regular `Σ` with one zero cone, `B(Σ)` is isomorphic with its lattices to the complex of a
   regular fan, via `b(σ) ↦ e_σ`.
5. For any `Σ` with one zero cone, the same map identifies supports, piecewise linearly.

**Locators.** Abramovich–Temkin §3.2 (6) and Lemma 3.4.1 (1), (2) with its proof (same numbering
in print); ACP §2.5; Abramovich–Matsuki–Rashid Lemma 8.7.

**Design prerequisite.** For generalized cone complexes this target depends on the definitions of
subdivisions and functions on a presentation. Abramovich–Temkin use these without stating them.
The design must fix the definitions first, or restrict T5 to cone complexes.

### T6. Normal fans and support functions

**Hypotheses.** `P ⊆ M ⊗ ℝ` is a nonempty full-dimensional rational polyhedron (ScatteringDiagrams
§1.1).

**Statements.**

1. The cones `σ_F` are those of a `TauCeti.Toric.Fan` `Σ_P`. Here `F` runs over the nonempty
   faces, and `σ_F` is the negative of the normal cone of `P` at a relative interior point of `F`
   (ConvexAnalysisAndDuality, Conventions; VariationalMethods §2.1).
2. The support of `Σ_P` is the dual of the recession cone of `P`, and `Σ_P` is complete exactly
   when `P` is bounded.
3. `F ↦ σ_F` reverses inclusion, is bijective, and `dim σ_F = rank M − dim F`.
4. `h_P(x) = min_{u ∈ P} ⟨u, x⟩` equals `−supportFunction(P, −x)` (ConvexAnalysisAndDuality
   §2.1). It is linear on the cones of `Σ_P`, integral when the vertices are lattice points, and
   `−h_P` is strictly convex for `Σ_P`.
5. *Converse.* For a complete fan and an integral `ψ` with `−ψ` strictly convex, the set
   `{u : ⟨u, ·⟩ ≥ ψ}` is a full-dimensional polytope. Its vertices are the linear pieces of `ψ`,
   its normal fan is `Σ`, and its `h` is `ψ`.
6. For every fan subdividing `Σ_P`, `P = {u : ⟨u, v_ρ⟩ ≥ h_P(v_ρ) for all rays ρ}`.

**Instance.** The Newton polyhedron `P_𝔞` of a nonzero monomial ideal
(IntegralClosureOfIdealsAndReductionsPartII §6.4). `Σ_{P_𝔞}` subdivides the fan of faces of the
orthant and equals the subdivision `Σ_{−ord_𝔞}` of T4 (1). Abramovich–Quek §2.1.1 records the
dimension-reversing correspondence between cones and faces over a field of characteristic zero.

**Locators.** Danilov §5.8 (printed p. 115), §§6.3–6.4, 6.7, 6.9 (printed pp. 116–119); Fulton
§3.4 (attribution).

### T7. Simplicial and regular projective subdivisions

**Hypotheses.** `Σ` is a finite cone complex.

**Statements.**

1. Star subdivisions at the primitive generators of all rays, in any order, give a simplicial
   subdivision with the same rays. It is projective over `Σ` and keeps every simplicial cone
   (Cox–Little–Schenck §11.1: attribution).
2. Finitely many star subdivisions at lattice points give a regular subdivision that is projective
   over `Σ` and contains every regular cone of `Σ`. Danilov §8.2 proves this for fans, and
   Danilov's Remark 8.3 states the projectivity and the regular cones without proof; KKMS
   Chapter I §2 is an attribution.
3. *Instances.*
   - For the complex of a `Fan` `Ψ`: a regular `Φ` with `Fan.IsSubdivision Φ Ψ`.
   - For a full-dimensional lattice polytope `P`: a complete regular fan subdividing `Σ_P`, with
     an integral function strictly convex for it. With T6 (6), this is the combinatorial half of
     MixedHodgeModulesAndIrregularHodgeTheory's gap "toric-normal-fan".

**Checks.**

- The cone spanned by `(1,0)` and `(1,2)` needs one star subdivision.
- The complete regular nonprojective fan of WeilConjectures §6.4 must be subdivided by the
  absolute form, which WeilConjectures §6.3 owns.

### T8. Lattice polytopal complexes, dilations and index reduction in full generality

**Definitions.**

- A lattice polytope `(P, A_P)` is full-dimensional in its own affine lattice. A face is
  `(F, A_P ∩ aff F)`.
- The cone over `P` is a cone with integral structure with a positive integral linear function.
- Lattice polytopal complexes follow Adiprasito–Liu–Temkin §3. A finite set of lattice polytopes
  in one lattice, closed under faces and intersections, is one.
- The dilation `cX`.
- Lattice subdivisions, triangulations, full and unimodular triangulations (HPPS §1.1).

**Statements.**

1. The index of a lattice simplex is the multiplicity of the cone over it. It is also `(dim S)!`
   times the volume normalised by `ZLattice.covolume`.
2. *Transport.* Under an affine lattice isomorphism `A_P ≅ ℤ^d`, these notions match
   UnimodularTriangulationsAndKnudsenMumfordWaterman, Conventions.
3. Regular subdivisions with arbitrary cells (HPPS §1.1, (1.1)–(1.2)).
4. *Strong pulling.* Strong pulling preserves regularity, and pulling all lattice points gives a
   full triangulation refining `S` (HPPS §2.1.1, Lemma 2.1).
5. *Box-point refinement at the generality of the source* (HPPS Lemma 4.16, Corollary 4.18):
   - the triangulation `T` need not be regular, and the lattice is arbitrary;
   - the refinement is canonical on `c·∂Star(F)`;
   - weights extend from the boundary of the star.
6. *Index reduction with the explicit factor* (HPPS Theorem 4.19). For a triangulation `T` of `P`
   with maximal index `V > 1` attained by `N` simplices, and `c` a multiple of `(d+1)!`, `c^N T`
   has a regular refinement with all indices below `V`.
7. *Flagness* (HPPS Theorem 4.11 (4), Corollary 4.12). The canonical refinement of a dilation
   preserves flagness.
8. *Effective KMW* (HPPS Theorem 4.5). This is a secondary target placed after T9. It may move to
   a later Part II of UnimodularTriangulationsAndKnudsenMumfordWaterman if that roadmap merges and
   claims it.

**Locators.** Adiprasito–Liu–Temkin §3 (definitions); HPPS §§1.1, 2.1.1, 4.3.

### T9. KMW for lattice polytopal complexes

**Hypotheses.** `X` is any finite lattice polytopal complex, connected or not.

**Statement.** There is one `c ≥ 1` such that `cX` has a projective unimodular triangulation:
- every `cP` is triangulated by simplices of index 1 for its own affine lattice;
- the triangulations agree on common faces;
- they are the domains of linearity of one function that is convex on every cell and rational on
  the lattices.

**Locators.** KKMS Chapter III, Theorem 4.1, p. 161 (uncertified), in the form applied by
Adiprasito–Liu–Temkin in the proof of Theorem 3.3, Step 1. The one-polytope case is
UnimodularTriangulationsAndKnudsenMumfordWaterman §4.4, whose heights are real; that they can be
taken integral is shown here.

### T10. KMW for cone complexes: semistable form over the half-line

**Hypotheses.** `Σ` is any finite cone complex (T1) and `ℓ` a positive integral linear function,
that is, a morphism to `(ℝ_{≥0}, ℤ)` vanishing exactly on the zero cones.

**Statement.** There are a subdivision `Σ′`, projective over `Σ` by one function convex on every
cone and rational on the lattices, and `c ≥ 1`, such that `ℓ : (Σ′, N^(c)) → (ℝ_{≥0}, cℤ)` is
semistable in the sense of Karu Definition 1.4:
- `Σ′` is regular for `N^(c)`;
- `ℓ` maps the lattice of every nonzero cone onto `cℤ`.

Equivalently, every cone of `Σ′` is generated by a basis of `N^(c)` consisting of vectors with
`ℓ = c`.

**Locators.** Karu §1.1, Definition 1.4, Conjecture 1.5 and the paragraph after it (printed
pp. 112–113), which attributes this case of a one-dimensional base to KKMS Chapter III;
Abramovich–Rojas, proof of Theorem 0.6 (KKMS Chapter III, Theorem 4.1, as interpreted in
Chapter II §3).

**Route.** Reduce to Karu's complexes via `B(Σ)` (T5, T4), then pass to the polytopal form (T9)
by slicing at a common level of `ℓ`. The design writes out this reduction.

**Check.** The quadrant with `ℓ(a, b) = a + 2b`: both conditions are needed.

## Suppliers

**On main** (read at the pins of `lake-manifest.json`; every name below was found there):

- *Tau Ceti* (`TauCeti/Geometry/Toric/Algebraic/`):
  - carriers: `IsIntegralLattice`, `IsToricCone`, `coneSublattice`, `ToricRay`,
    `primitiveGenerator`, `IsRegularCone`, `IsLatticeRational`;
  - fans and subdivisions: `Fan`, `Fan.ofCone`, `Fan.IsComplete`, `Fan.IsRegular`,
    `Fan.IsSubdivision`, `FanHom`, `FanHom.leastCone`;
  - star subdivisions: `Fan.starSubdivision`, `Fan.starSubdivisionAlong` with
    `isRegular_starSubdivisionAlong` and `starSubdivisionAlong_isSubdivision`;
  - lattice lemmas: `hasUniqueDiv_quotient_coneSublattice`, `IsToricCone.hull_primitiveGenerator`,
    `regularDualSemigroupEquiv`.
- *Tau Ceti, other directories:*
  - `TauCeti/Geometry/Convex/Cone/`: `PointedCone.FG.finite_face`, `PointedCone.faceOrderIsoSet`,
    `exists_forall_dual_pos_iff`;
  - simplicial complexes: `Geometry.SimplicialComplex.IsSubdivision`,
    `PreAbstractSimplicialComplex.stellarSubdivision`, `edgewiseSubdivision` and its realization.
- *Mathlib:* `PointedCone`, `PointedCone.IsFaceOf`, `PointedCone.IsSimplicial`,
  `PointedCone.DualFG`, `ZSpan.fundamentalDomain`, `ZSpan.quotientEquiv`,
  `AddSubgroup.index_eq_natAbs_det`, `ZLattice.covolume`,
  `ZLattice.covolume_div_covolume_eq_relIndex`, `ConvexOn`, `PreAbstractSimplicialComplex`,
  `Geometry.SimplicialComplex`.
- *Roadmaps on main:*
  - ScatteringDiagrams §1.1;
  - ConvexAnalysisAndDuality §§1.3–1.4, §2.1 (`supportFunction`), Conventions (`normalCone`);
  - VariationalMethods §2.1;
  - TensorProductCombinatorics §1.3;
  - GroebnerGeometry §§2.3, 2.5, 2.7;
  - AffineMorseLefschetz §5.6 (pulling triangulation of a special class, cited only);
  - AnalyticToricGeometry (Completed) Layer 0.

**Not yet merged.** These must precede this roadmap in the merge order:

- UnimodularTriangulationsAndKnudsenMumfordWaterman, open pull request #4526 (awaiting review):
  Conventions, §§1.1, 2.2, 2.3, 3.1, 3.2, 4.1, 4.2, 4.4.
- IntegralClosureOfIdealsAndReductionsPartII (board design #26517, submitted): §6.4. Its base
  IntegralClosureOfIdealsAndReductions is an open pull request.

**Cited as owners, not restated:** WeilConjectures §§6.3–6.4; HeightsRationalPointsAndObstructions
§3.15; ShimuraCompactifications §§0.13–0.16; AnalyticToricGeometryPartII §§0.1–0.3.

## Consumers

**Board targets of this family:** each of these must come after this roadmap in the merge order.

- ToricWeakFactorization (#26495): Layers 0–3 by letter.
- ToroidalEmbeddings (#26516): 0 (a)–(d); 1 (a), (b), (c), (e), (g); 2 (c), (d), (f); 3 (c).
- ToroidalSemistableReduction (#26535): 0 (b), (c), (e), (f), (g); 1 (a), (c), (e), (g);
  2 (d), (e); 3 (c); 5 (a), (b); 6 (e), (f).
- WeightedBlowUps (#26496): 1 (e), (f); 2 (c).
- NormalizedLinksAndModelFunctions (#26497): 0 (a), (b).
- WeakFactorizationOfBirationalMaps (#26543): through ToricWeakFactorization and
  ToroidalEmbeddings.
- LocalUniformization (#26494): 3 (c), named.

The design will renumber, so these consumers must be told the new numbering.

**On main, through open gaps:**

- MixedHodgeModulesAndIrregularHodgeTheory: gap "toric-normal-fan", combinatorial half (T6, T7).
- KloostermanMomentsAndPotentialAutomorphy: the normal fan `Σ_P` used in its gap
  "toric-polytope-projective-embedding" (T6).
- Possibly WeilConjectures §6.3, HeightsRationalPointsAndObstructions §3.15 and
  ShimuraCompactifications §0.15, for the local lemmas of T3.

**Open roadmap pull request:** LogCalabiYauPairs (#4246). Its §3.1 defines the cone complex
`Σ(D)` of a normal crossing pair as a coend, and §3.3 defines "subdivision maps". `Σ(D)` is a
generalized cone complex in the sense of T1, and a comparison belongs to whichever of the two
merges second.

## Sources

All texts were read through the sources service; the manifest is `sources.toml` in this package.

| key | work | locators used | access | status |
|---|---|---|---|---|
| kkms1973 | Kempf–Knudsen–Mumford–Saint-Donat, *Toroidal Embeddings I*, LNM 339, 1973 | Ch. II §1 Defs 5–6 (pp. 69–70), p. 86 Def 2, p. 91 (∗), Cor 1.12, Ch. II §3, Ch. III Thm 4.1 (p. 161) | paywalled; D. Mumford's list of his papers gives no copy | uncertified |
| danilov1978 | Danilov, *The geometry of toric varieties*, Russian Math. Surveys 33:2 (1978) | §§5.8, 6.3–6.4, 6.7, 6.9 (6.9.1, 6.9.2), 8.1–8.3 | operator-local (Russian original open on Math-Net.Ru) | certified |
| hpps2021 | Haase–Paffenholz–Piechnik–Santos, *Existence of unimodular triangulations — positive results*, Mem. AMS 1321 (2021) | §§1.1, 1.5.3, 2.1.1, 4.3; Lemmas 2.1, 4.16; Cor 4.12, 4.18; Thms 4.5, 4.11, 4.19; Ex 4.13 | arXiv 1405.1687v3 | certified |
| abramovich-karu2000 | Abramovich–Karu, *Weak semistable reduction in characteristic 0*, Invent. Math. 139 (2000) | §1.3; Lemma 4.3; proof of Prop 4.4; Defs 8.1–8.3 | arXiv alg-geom/9707012v1 | certified |
| karu2000 | Karu, *Semistable reduction in characteristic zero for families of surfaces and threefolds*, DCG 23 (2000) | §1.1, Def 1.4, Conj 1.5 and the paragraph after (pp. 112–113); §1.2 | author page (published text) | certified |
| acp2015 | Abramovich–Caporaso–Payne, *The tropicalization of the moduli space of curves*, Ann. Sci. ÉNS 48 (2015) | §§2.1–2.2, Rem 2.2.1, Prop 2.2.2, §§2.5–2.6, Prop 2.6.2 | Numdam (published) | certified |
| ccuw2020 | Cavalieri–Chan–Ulirsch–Wise, *A moduli stack of tropical curves*, Forum Math. Sigma 8 (2020) | §2.1, Def 2.1, Rem 2.2 | arXiv 1704.03806v3 | certified |
| abramovich-temkin2019 | Abramovich–Temkin, *Functorial factorization of birational maps for qe schemes in characteristic 0*, ANT 13 (2019) | §3.2 (1), (2), (6); §3.3; Lemma 3.4.1; Lemma 3.5.1 (named) | arXiv 1606.08414v1 (numbering equal to print) | certified |
| amr1999 | Abramovich–Matsuki–Rashid, *A note on the factorization theorem of toric birational maps…*, Tohoku Math. J. 51 (1999) | Def 2.1; Lemma 8.7 | J-STAGE (published) | certified |
| abramovich-rojas1998 | Abramovich–Rojas, *Extending triangulations and semistable reduction*, preprint 1998 | §0.2, Rems 0.7–0.9, Thm 0.10, Cor 0.11, §1, Lemma 2.1, Cor 2.2 | arXiv math/9804058v1 | certified |
| alt2019 | Adiprasito–Liu–Temkin, *Semistable reduction in characteristic 0*, preprint 2019 | §2.1.1, Def 2.3, Ex 2.6, §3 (definitions), Rem 3.4, Thm 3.5, proof of Thm 3.3 Step 1 | arXiv 1810.03131v2 | certified |
| liu2021 | Liu, *Unimodular triangulations of sufficiently large dilations*, preprint 2021 | Thm 1.2 (named) | arXiv 2112.04654v1 | certified |
| abramovich-quek2024 | Abramovich–Quek, *Logarithmic resolution via multi-weighted blow-ups*, Épijournal Géom. Algébrique 8 (2024) | §2.1.1 | operator-local (journal text) | certified |
| fulton1993 | Fulton, *Introduction to Toric Varieties*, 1993 | §§2.6, 3.4 | paywalled; attribution only | uncertified |
| cls2011 | Cox–Little–Schenck, *Toric Varieties*, 2011 | §11.1 (filed from memory) | paywalled; attribution only | uncertified |

Nothing is requested in `needs-references.toml`. The uncertified works are cited only for
statements this roadmap proves itself or for attributions of statements recorded in certified
sources.

## Risks

1. **Unmerged suppliers.**
   - Layers on lattice triangulations import UnimodularTriangulationsAndKnudsenMumfordWaterman
     (#4526) by section, and T6 imports IntegralClosureOfIdealsAndReductionsPartII §6.4. Both are
     unmerged, and section numbers may move.
   - The design must not start Layers 4–6 against a stale head. If #4526 is rejected, its
     one-polytope theory must be re-homed before this roadmap can cite it.
2. **KKMS is uncertified.**
   - The two KMW forms (T9, T10) rest on statements recorded in certified sources: Karu's
     published §1.1, Adiprasito–Liu–Temkin's proof of Theorem 3.3 (a preprint), and
     Abramovich–Rojas (a preprint). Their proofs must be assembled from HPPS and
     UnimodularTriangulationsAndKnudsenMumfordWaterman.
   - The hard part is the projective bookkeeping across cells: weights chosen compatibly on common
     faces. Adiprasito–Liu–Temkin Remark 3.4 says such justifications are omitted there.
   - HPPS Lemma 4.16 (3) and Corollary 4.18 (3) supply that bookkeeping for one triangulation.
     For a complex it must be written out.
   - Feasibility evidence: the outside Resolution Lean project, cited in the Scope of #4526, proves
     a KMW theorem for complexes of rational cones with one strictly concave integral function.
3. **Marks the design must settle or drop.** None of these is an open research question, but each
   is real work:
   - the characterization of cone complexes among generalized ones;
   - subdivisions and conewise functions on generalized cone complexes;
   - the morphism description of subdivisions;
   - the projectivity of star subdivisions at arbitrary points;
   - the comparison of strong pulling with star subdivisions;
   - the identification of the canonical triangulation with Tau Ceti's `edgewiseSubdivision`;
   - the integrality of the heights in T9;
   - the reduction for T10.
   
   The generalized-cone-complex part of T1 and T5 is the least supported: Abramovich–Temkin use
   the definitions without stating them. If it does not settle, restrict T5 to cone complexes and
   leave generalized complexes to ToricWeakFactorization, which needs them for Lemma 3.5.1.
4. **Family conventions.**
   - This roadmap fixes four conventions for at least seven later roadmaps.
   - The sign convention conflicts with Lan's superadditive `pol` (ShimuraCompactifications §0.15)
     and with Danilov §6.9. Comparison lemmas are needed, not silent choices.
5. **Overlap with main.**
   - HeightsRationalPointsAndObstructions §3.15 already plans "multiplicity decrease" for its
     equivariant subdivision. WeilConjectures §6.3 plans the regular projective subdivision of a
     complete fan.
   - Stating the general non-equivariant facts here without citing those sections at the exact
     lemmas would be a second plan of the same steps.
6. **Several carriers for complexes.**
   - The carriers are: ScatteringDiagrams' `FinitePolyhedralComplex` (one ambient space),
     TropicalAndBerkovichArithmetic's Γ-rational complexes, LogCalabiYauPairs' coend `Σ(D)`
     (#4246), and the cone complexes of this roadmap.
   - The design must route every comparison through ScatteringDiagrams' `ofFan` and through T1,
     and not add another carrier.
   - A cone complex is data in `Suggested.lean`, so its Lean structure must be simple enough to
     state there without `sorry`.
7. **Size.**
   - The filing has seven layers and about sixty items. The design should keep only what T1–T10
     need, with Checks, and leave the "named only" preprint results out of the layers.
   - The effective bound (T8 (8)) and flagness (T8 (7)) are not needed by T9–T10, and are the first
     items to defer if the design is too large.
