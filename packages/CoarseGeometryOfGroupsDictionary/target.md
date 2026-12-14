Verdict: design
Name: CoarseGeometryOfGroupsDictionary
Base: none
Owner: none

## Scope

This is a dictionary roadmap. It defines the notions of large-scale geometry that the cited research papers need to state their main theorems, at the generality those papers use. With each definition it states the few elementary facts and examples (Checks) that show the formal definition is the intended one. It proves no theorem of a paper and states no classification, rigidity or combination theorem.

**What it owns.** The definitions below, each a numbered section with its own *Needs* line, so that a consumer can cite a single section. The numbering is a proposal. The layers are what the definitions need, worked backwards from the two headline notions (hyperbolic groups and relatively hyperbolic groups). They are not the order of the filed list.

- **Layer 1, coarse maps and word metrics.**
  - §1.1 Close maps.
  - §1.2 Coarse Lipschitz maps, quasi-isometric embeddings, coarse inverses and quasi-isometries.
  - §1.3 Quasi-geodesics.
  - §1.4 Word metrics and the quasi-isometry type of a finitely generated group.
  - §1.5 Ends and the number of ends of a finitely generated group.
- **Layer 2, cocompact and geometric actions.**
  - §2.1 Cocompact actions: compact quotient, compact fundamental set, and cobounded isometric actions.
  - §2.2 Metrically proper and geometric actions.
- **Layer 3, Gromov hyperbolic spaces.**
  - §3.1 Gromov hyperbolic spaces (Gromov-product form) and slim triangles in geodesic spaces.
  - §3.2 The Gromov boundary (sequential), the visual boundary of a proper geodesic space, and the Gromov bordification.
- **Layer 4, hyperbolic groups.**
  - §4.1 Hyperbolic groups.
  - §4.2 Quasiconvex subgroups.
  - §4.3 The boundary of a hyperbolic group.
- **Layer 5, convergence actions.**
  - §5.1 Convergence actions.
  - §5.2 Loxodromic elements and conical limit points.
  - §5.3 Parabolic and bounded parabolic points.
  - §5.4 Geometrically finite convergence actions.
- **Layer 6, relative hyperbolicity.**
  - §6.1 Fine graphs.
  - §6.2 Relatively hyperbolic groups (fine-graph form and dynamical form).
- **Layer 7, finite propagation.**
  - §7.1 Propagation of bounded operators on ℓ²(X; H).

Layer 1 needs only metric spaces and Mathlib's word metric. Layer 2 needs only topological and isometric actions. Layer 3 needs Layer 1 (quasi-geodesics in the slim-triangle facts). Layer 4 needs Layers 1 and 3. Layer 5 needs §2.1 (cocompactness of the stabiliser action in §5.3). Layer 6 needs Layers 3–5. Layer 7 is independent of the others, and the design may move it to any position.

**Changes to the filed scope.**

1. **Order and duplicates.** The filed list puts "Gromov hyperbolic space" last ("Layer 6: Further definitions"), although the filed "Hyperbolic group", "Quasiconvex subgroup" and "Gromov boundary" entries need it. It puts "Quasi-isometry" fourth, although the filed hyperbolic-group, quasiconvexity and ends entries use it (for independence of the generating set and for the quasi-isometrically-embedded formulation). The filed text also defines the Gromov boundary twice: once in its Layer 2 by geodesic rays, once in its Layer 6 by sequences. The design orders by dependency as above. It merges the two boundary entries into §3.2 (one definition for metric spaces, the visual one for proper geodesic spaces, and their comparison) and §4.3 (groups).
2. **No metric realisation of Cayley graphs.** The filed hyperbolic-group entry asks for "a Cayley length space". No roadmap, pull request, board package or pinned library builds the metric realisation of an infinite graph with unit edges. TropicalAndBerkovichArithmetic §3.1 builds compact metric graphs only. PolyhedralAndCubicalComplexesDictionary (board target #34082, undesigned) will own one-dimensional cube complexes. The general definition does not need a realisation. Every finitely generated group carries Mathlib's word metric (`Group.Generators.wordLength`, `Group.Generators.normedGroup`). The distance in the Cayley graph `SimpleGraph.mulCayley S` restricted to vertices is this word metric. Hyperbolicity (DK18 Definition 11.24) is a property of any metric space. So §4.1 defines hyperbolicity of `G` by Gromov hyperbolicity of `(G, d_S)`. Slim triangles are stated for vertex geodesics of the Cayley graph, i.e. Mathlib walks of length equal to `SimpleGraph.dist`. The comparison with the realised Cayley graph (DK18 Definition 11.120 uses "one of its Cayley graphs is hyperbolic") is then a remark. If the design nevertheless wants the realisation, the "No gaps" rule makes it a section of its own before §4.1, generalising TropicalAndBerkovichArithmetic §3.1. It must then be coordinated with #34082 (see Risks).
3. **Geometric actions at the general generality.** The filed entry asks for a compact fundamental set and local proper discontinuity. That is the right definition on proper metric spaces, but it is wrong on non-proper ones, where compact sets are too small. §2.2 defines a geometric action as DK18 Definition 5.68 does: isometric, metrically proper (for every bounded `B`, finitely many `g` with `gB ∩ B ≠ ∅`) and cobounded (§2.1). It records as elementary facts that on a proper metric space this is equivalent to:
   - Mathlib's `ProperlyDiscontinuousSMul` together with a compact fundamental set;
   - the filed local formulation (every point has a neighbourhood meeting only finitely many of its translates) together with cocompactness.
4. **Equivalences that are theorems are remarks, not targets.** Several filed entries ask the design to "record the equivalent" formulation. Where the equivalence is a research theorem or a substantial textbook theorem, the dictionary states both predicates and cites the equivalence by locator, as a remark. It does not make the equivalence a target. The cases are:
   - collapsing subsequences against properness on triples (Bow99 Proposition 1.1);
   - "infinite stabiliser acting properly on `Y ∖ {p}`" against "infinite, fixes `p`, no loxodromic" for parabolic points (Bow12 §6, attributing the comparison to Tukia);
   - the fine-graph and dynamical definitions of relative hyperbolicity (Bow12 Theorem 7.10; Yaman, as used in BV25 Definition 6.7);
   - slim triangles against the Gromov-product condition in geodesic spaces;
   - independence of the generating set for hyperbolicity, ends and the boundary (quasi-isometry invariance);
   - the visual against the sequential boundary for proper geodesic hyperbolic spaces;
   - the identification of `∂π₁(Σ)` with `∂ℍ²` for a closed hyperbolic surface `Σ`. This one rests on the Švarc–Milnor lemma, which the filed scope excludes, and on boundary extension of quasi-isometries (DK18 §11.13).

   The elementary comparisons are targets:
   - bi-Lipschitz equivalence of word metrics (DK18 Exercise 7.83);
   - quotient-compactness against a compact fundamental set on locally compact spaces (DK18 Exercise 5.39 and Lemma 5.40);
   - cobounded against cocompact on proper spaces;
   - change of base point in the Gromov product (it costs a factor 2 in δ);
   - Cayley-graph distance against word length.
5. **Ends from Mathlib.** The filed entry defines ends of a locally finite graph by rays. Mathlib already defines the ends of any graph, `SimpleGraph.end`, as compatible choices of components of complements of finite vertex sets. §1.5 cites it and defines `e(G)` as the cardinality, in `ℕ∞`, of the ends of `mulCayley S` for a finite symmetric generating set `S`. The ray description for connected locally finite graphs is a cited remark. This follows the rule "one place per notion".
6. **Boundary of a surface group.** The filed check on cyclic order is kept for `∂ℍ²` = the unit circle (Tau Ceti `PoincareDisc`, Mathlib `UpperHalfPlane`): orientation-preserving isometries preserve the cyclic order. The statement that `∂π₁(Σ)` carries the transported order is a remark (change 4).

All filed Checks were re-derived and are correct as stated. The one numerical claim, that `ℍ²` has slim constant `log(1 + √2)`, is checked as follows. In the ideal triangle with vertices `−1, 1, ∞`, the point `1 + 2i` is at distance `arsinh 1 = log(1 + √2)` from both other sides. Two Checks are restricted as described in changes 2 and 6.

**Already owned elsewhere, cited and not redefined.**

- **Mathlib.**
  - Gromov product: `Metric.gromovProduct` (`Mathlib/Topology/MetricSpace/GromovProduct.lean`).
  - Word length and word metric of a generating family: `Group.Generators`, `Group.Generators.wordLength`, `Group.Generators.IsGeodesic`, `Group.Generators.groupNorm`, `Group.Generators.normedGroup` (`Mathlib/Geometry/Group/WordMetric.lean`).
  - Cayley graphs: `SimpleGraph.mulCayley`.
  - Graph distance: `SimpleGraph.dist`.
  - Ends of a graph: `SimpleGraph.ComponentCompl`, `SimpleGraph.end` (`Mathlib/Combinatorics/SimpleGraph/Ends/Defs.lean`).
  - Actions: `ProperlyDiscontinuousSMul`, `ProperSMul`, `IsIsometricSMul`.
  - Function spaces and convergence: `lp` with its `InnerProductSpace` instance on `lp _ 2`, `OnePoint`, `TendstoLocallyUniformlyOn`, `Metric.hausdorffDist`.
  - CW complexes (`Topology.CWComplex`).
  - The hyperbolic metric on `UpperHalfPlane`.
- **Tau Ceti.**
  - `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment`, `TauCeti.IsLengthSpace` (`TauCeti/Topology/MetricSpace/Length.lean`).
  - `TauCeti.connected_mulCayley_iff` (GraphSymmetryAndCayleyGraphs §3.1).
  - Serre graphs, `G`-trees and Bass–Serre trees, and the path metric of a Serre graph (FreeGroupsAndLimitGroups §§2.1, 4.6, 4.7, 9.2).
  - The coned-off Cayley graph `TauCeti.Group.conedOffCayleyGraph` (Farb), a comparison object for §6.2.
  - `TauCeti.Group.IsFinitelyPresentedRel`.
  - The metric space `PoincareDisc`.
  - `TauCeti.UpperHalfSpace.hyperbolicMetric` (GeometricTopology §7.1).
  - The Fuchsian limit set `limitSet` (`TauCeti/Analysis/Complex/Fuchsian/LimitSet.lean`).
- **Roadmaps.**
  - Real trees and the 0-hyperbolic four-point condition: ContinuumRandomTrees §§1.1, 1.3.
  - Trees and their group actions, elliptic and hyperbolic elements: FreeGroupsAndLimitGroups §§2.1, 4.6–4.7.
  - Rank-one symmetric spaces: RealSemisimpleLieGroups §§5.1, 5.7. That roadmap explicitly leaves out the visual boundary, which is therefore unowned and stated in §3.2 here.
  - `ℍⁿ`: GeometricTopology §7.1.
  - Hyperbolic-plane isometries and proper discontinuity of Fuchsian groups: FuchsianOrbifolds §§0.2–0.3.
  - The four-point condition with constant δ, `IsFourPointHyperbolic`: InjectiveMetricSpacesAndTightSpans, Conventions and §4.5 (open pull request #3911). §3.1 identifies DK18's Gromov-product δ-hyperbolicity with it at constant 2δ. §3.1 does not define it again.

**Narrower forms elsewhere.** For each of these, this roadmap states the general notion and says so.

- OperatorAlgebraDynamics D2.BoundedSequenceTranslation: bandwidth on `ℓ²(ℤ, ℂ)`. This is §7.1 with `X = ℤ` and `H = ℂ`.
- BallQuotientsAndComplexHyperbolicLattices §5.1 (cocompact lattices, `G/Γ` compact), §5.2 (proper discontinuity on the ball) and §6.1 (cusp points of lattices in `PU(1, n)`). These are §2.1, §2.2 and §5.3 in a special case.
- FuchsianOrbifoldsPartII §0.1 (limit set and nonelementarity of Fuchsian groups). This is the limit set of §5.1 for `PSL₂(ℝ)` acting on `ℝ ∪ {∞}`.
- TropicalAndBerkovichArithmetic §3.1: compact metric graphs.
- Inline uses on main, which this roadmap does not change and which compare with §§1.2, 3.2 and 5.1:
  - GeometricTopology §7.2: quasi-isometries of `ℍⁿ` and the Morse lemma, in the proof of Mostow rigidity;
  - TeichmullerGeometry §5.2: equivariant quasi-isometries of universal covers;
  - ArithmeticFuchsianGroups (Bader–Furman route): the convergence action of `PGL₂(K)` on `ℙ¹(K)`.

**Left out.**

- The Švarc–Milnor lemma, quasi-isometric rigidity, combination theorems and all classifications.
- Stallings' ends theorem.
- Growth.
- Coarse (co)homology, Roe algebras and their K-theory.
- The Morse lemma and the quasi-isometry invariance of hyperbolicity. They are only cited in remarks.
- Boundary extension of quasi-isometries.
- The equivalences listed in change 4.
- Acylindrical hyperbolicity and contracting elements. They are used by Choi25, but the census does not count them.
- Anosov representations and convex cocompactness, which belong to HigherTeichmullerTheoryDictionary (#34081).
- The CAT(0) metric theory (CATZeroSpaces).
- Cayley graphs themselves (Mathlib, GraphSymmetryAndCayleyGraphs).
- Cube complexes (PolyhedralAndCubicalComplexesDictionary, #34082).

## Final targets

All are definitions with their elementary facts and Checks. Locators are to the versions read, recorded in `sources.toml`.

**§1.1 Close maps.** Maps `f, g : S → Y` from a set to a pseudometric space are *`C`-close* when `dist (f s) (g s) ≤ C` for all `s`, and *close* when this holds for some `C`.
- Facts:
  - Closeness is an equivalence relation.
  - It is preserved by precomposition with any map.
  - It is preserved by postcomposition with an `(L, A)`-coarse Lipschitz map, with constant `LC + A`.
- Locator: DK18 §8.1, the distance between maps used in Definition 8.9.
- Checks:
  - `x ↦ x` and `x ↦ x + sin x` on `ℝ` are close; `x ↦ x` and `x ↦ 2x` are not.
  - A map with bounded image is close to every constant map.
  - The `LC` bound for `L`-Lipschitz postcomposition.

**§1.2 Quasi-isometries.** For pseudometric spaces `X` and `Y`, `L ≥ 1` and `C ≥ 0`:
- `f` is *`(L, C)`-coarse Lipschitz* when `d(fx, fx′) ≤ L·d(x, x′) + C`.
- `f` is an *`(L, C)`-quasi-isometric embedding* when moreover `L⁻¹·d(x, x′) − C ≤ d(fx, fx′)`.
- `f` is a *quasi-isometry* when it is a quasi-isometric embedding with `C`-dense image, equivalently when it has a coarse Lipschitz coarse inverse.
- Fact: the two forms of quasi-isometry are equivalent, with explicit constants. This is elementary.
- Locator: DK18 Definitions 8.5, 8.9 and 8.10, and Exercise 8.11.
- Checks:
  - `ℤ ↪ ℝ` is a `(1, 1/2)`-quasi-isometry with coarse inverse `⌊·⌋`.
  - `t ↦ t²` on `[0, ∞)` is not coarse Lipschitz, since `d(f t, f (t+1)) = 2t + 1`.
  - Composites of quasi-isometries are quasi-isometries.

**§1.3 Quasi-geodesics.**
- An `(L, C)`-quasi-geodesic segment, ray or line is an `(L, C)`-quasi-isometric embedding of a segment, a half-line or `ℝ`.
- The discrete version is a quasi-isometric embedding of an interval of `ℤ`.
- Locator: DK18 §8.1, the paragraph after Lemma 8.8.
- Checks:
  - Isometric embeddings of intervals (`TauCeti.IsGeodesicSegment`) are `(1, 0)`-quasi-geodesics.
  - `n ↦ (n, 0)` into `ℤ²` with the `ℓ¹` word metric is a `(1, 0)` discrete quasi-geodesic.

**§1.4 Word metrics.**
- For a group `G` with a finite generating family `P : Group.Generators G ι` (`Finite ι`), the word metric is `d_P(g, h) = P.wordLength (g⁻¹ * h)` (Mathlib).
- Fact: two finite generating families give bi-Lipschitz equivalent word metrics, so the identity is a quasi-isometry (DK18 Exercise 7.83).
- Fact: for a symmetric generating set `S ∌ 1`, `SimpleGraph.dist` in `mulCayley S` equals the word length for the family `S`. This fills the TODO in Mathlib's `WordMetric.lean`.
- Definition: finitely generated groups `G` and `H` are *quasi-isometric* when `(G, d_P)` and `(H, d_Q)` are, for some (hence any) finite generating families.
- Locator: DK18 §7.9 (the word metric as the restriction of the Cayley-graph metric) and Convention 7.84.
- Checks:
  - On `ℤ`, `|n|/3 ≤ |n|_{2,3} ≤ 2|n|`.
  - In `BS(1, 2) = ⟨a, t | t a t⁻¹ = a²⟩`, `a^{2^k} = t^k a t^{−k}` has length at most `2k + 1`, so `ℤ ≅ ⟨a⟩ ↪ BS(1, 2)` is not a quasi-isometric embedding.
  - A finite group is quasi-isometric to the trivial group.

**§1.5 Ends of a finitely generated group.**
- Definition: `e(G) := ENat.card ((mulCayley S).end)` for a finite symmetric generating set `S ∌ 1`. `G` is *one-ended* when `e(G) = 1`.
- Remark: independence of `S` is quasi-isometry invariance of ends (DK18 §9.1), cited.
- Remark: the ray description is cited.
- Locator: DK18 Definitions 9.3 and 9.8 (ends of a space and their number).
- Checks:
  - Finite groups have `0` ends.
  - `ℤ` with `{±1}` has `2` ends.
  - `ℤ²` with the standard generators has `1` end, because the complement of every large enough box has a single infinite component.

**§2.1 Cocompact actions.** For a group acting by homeomorphisms on a topological space `X`:
- the action is *quotient-cocompact* when `X/G` (quotient topology) is compact;
- the action is *cocompact* when `G · K = X` for some compact `K`.
- For an isometric action on a pseudometric space, it is *cobounded* when `G · B = X` for some bounded `B`.
- Facts:
  - cocompact implies quotient-cocompact;
  - the converse holds for locally compact `X` (DK18 Exercise 5.39 and Lemma 5.40);
  - cobounded and cocompact agree on proper metric spaces (DK18 §5.6).
- For cellular actions on CW complexes (Mathlib `Topology.CWComplex`), finitely many orbits of cells is recorded only under hypotheses that make the quotient a CW complex.
- Locator: DK18 §5.6.
- Checks:
  - `ℤ` on `ℝ` by translations, with `K = [0, 1]` and quotient a circle.
  - A trivial action is quotient-cocompact iff `X` is compact.
  - `ℤ` on the simplicial line has one vertex orbit and one edge orbit.

**§2.2 Geometric actions.** For a group acting by isometries on a pseudometric space `X` (Mathlib `IsIsometricSMul`):
- the action is *metrically proper* when `{g | g • B ∩ B ≠ ∅}` is finite for every bounded `B`;
- the action is *geometric* when it is metrically proper and cobounded.
- Facts: on a proper metric space, geometric is equivalent to each of the following. Finite stabilisers are allowed.
  - Mathlib's `ProperlyDiscontinuousSMul` together with cocompactness;
  - the local formulation together with cocompactness.
- Locator: DK18 Definition 5.68 and Exercise 5.41.
- Checks:
  - `ℤⁿ` on `ℝⁿ` by translations.
  - A finite group acting on a point is geometric.
  - An infinite group acting trivially on a point is cocompact and not geometric.
  - `G` acting on `(G, d_P)` by left multiplication is geometric.

**§3.1 Gromov hyperbolic spaces.**
- Definition: a pseudometric space is *δ-hyperbolic* when `(x|z)_w ≥ min((x|y)_w, (y|z)_w) − δ` for all `x, y, z, w`, with Mathlib's `Metric.gromovProduct`. It is *Gromov hyperbolic* when it is δ-hyperbolic for some `δ ≥ 0`.
- Fact: this is InjectiveMetricSpacesAndTightSpans' `IsFourPointHyperbolic (2δ)`.
- Fact: the condition at one base point gives it at all base points with `2δ`.
- Definition: a geodesic triangle in a geodesic space (Tau Ceti `IsGeodesicSpace`) is *δ-slim* when each side lies in the closed δ-neighbourhood of the union of the other two. The space is *Rips δ-hyperbolic* when all geodesic triangles are δ-slim.
- Remark: the comparison of the two notions in geodesic spaces is cited (DK18 §11.3).
- Locator: DK18 Definitions 11.1, 11.2 and 11.24.
- Checks:
  - Real trees are 0-hyperbolic (ContinuumRandomTrees §1.3).
  - `ℝ²` is not Gromov hyperbolic: for the corners of a square of side `n`, the diagonal sum `2√2n` exceeds the side sum `2n` by `(2√2 − 2)n`, which is unbounded.
  - `ℍ²` has δ-slim triangles with `δ = log(1 + √2)`.
  - A bounded space is `(diam X)`-hyperbolic.

**§3.2 Boundaries.**
- *Sequential Gromov boundary.* For a Gromov hyperbolic space `X`:
  - a sequence *converges at infinity* when `(x_i|x_j)_w → ∞`;
  - two such sequences are *equivalent* when `(x_i|y_i)_w → ∞`;
  - `∂X` is the set of classes.
  - Facts: the relation is an equivalence relation, using hyperbolicity, and is independent of `w`.
  - The Gromov bordification `X ∪ ∂X` carries its standard topology (DK18 §11.12).
- *Visual boundary.* For a proper geodesic space: geodesic rays (isometric embeddings of `[0, ∞)`) modulo finite Hausdorff distance (`Metric.hausdorffDist`).
- Remark: the comparison of the two boundaries for proper geodesic hyperbolic spaces is cited.
- Locator: DK18 Definition 11.97, §11.11 and §11.12.
- Checks:
  - `∂ℝ` has two points.
  - A bounded space has empty boundary.
  - The boundary of the Cayley tree of `F(a, b)` is the set of infinite reduced words, with cylinder sets as a basis.
  - In `PoincareDisc`, rays from `0` identify the visual boundary with the unit circle, and orientation-preserving isometries preserve its cyclic order.
  - The boundary of a regular tree of finite degree is its set of ends (Mathlib `SimpleGraph.end`).

**§4.1 Hyperbolic groups.**
- Definition: a finitely generated group is *hyperbolic* when `(G, d_P)` is Gromov hyperbolic for some finite generating family `P`. No torsion-freeness is assumed.
- Fact: equivalently, for every finite symmetric generating set the geodesic triangles of `mulCayley S`, read as vertex walks of length `SimpleGraph.dist`, are uniformly slim.
- Remark: independence of the generating family is cited (DK18 §11.14).
- Remark: the comparison with the realised Cayley graph is cited.
- Locator: DK18 Definition 11.120; LIP24 §1 and Tso26 §2.1 for the "some Cayley graph" convention.
- Checks:
  - `F₂` is 0-hyperbolic with its free basis.
  - A finite group is hyperbolic, with δ its diameter.
  - `ℤ²` with its standard generators is not hyperbolic.

**§4.2 Quasiconvex subgroups.**
- Definition: a subgroup `H` of a group with finite generating family `P` is *`K`-quasiconvex* when every vertex of every geodesic word path (Mathlib `Group.Generators.IsGeodesic`) between points of `H` lies within `K` of `H`.
- Definition: `H` is *quasiconvex* if it is `K`-quasiconvex for some `K`. In a hyperbolic group this does not depend on `P`; that fact is cited.
- Remark: the comparison with "finitely generated and quasi-isometrically embedded" is cited (DK18 Remark 11.128).
- Locator: DK18 §11.6 and Remark 11.128.
- Checks:
  - `⟨a⟩ ≤ F(a, b)` is 0-quasiconvex for vertex paths.
  - The normal closure of `a` in `F(a, b)` is not quasiconvex: the vertex `bⁿ` on the geodesic word `bⁿ a b⁻ⁿ` is at distance at least `n` from it, by `b`-exponent sum.

**§4.3 The boundary of a hyperbolic group.**
- Definition: `∂G := ∂(G, d_P)` (§3.2).
- Remark: the canonical homeomorphism under change of generating family is cited (DK18 §§11.13, 11.15).
- Locator: DK18 §11.15.
- Checks:
  - `∂ℤ` has two points.
  - `∂F₂` is the space of infinite reduced words.
  - `∂` of a finite group is empty.

**§5.1 Convergence actions.**
- Definition: a group acting by homeomorphisms on a compact metrisable space `Y` is a *convergence action* when the induced action on ordered triples of distinct points is properly discontinuous, i.e. compact sets have finite transporters (Mathlib `ProperlyDiscontinuousSMul` on the subtype of injective `Fin 3 → Y`).
- The collapsing-sequence form (`γ_n` converging to `b` locally uniformly on `Y ∖ {a}`, Mathlib `TendstoLocallyUniformlyOn`) is a second predicate. Its equivalence with the first is cited.
- Definition: the *limit set*, needed by §5.4's remark, is the set of accumulation points of an orbit.
- Locator: Bow99 §1 and Proposition 1.1; Bow12 §6; BV25 Definition 6.7; DK18 Definition 11.131.
- Checks:
  - Finite group actions are convergence actions.
  - An infinite group acting trivially on a three-point space is not one.
  - `ℤ` acting by `x ↦ x + n` on `OnePoint ℝ` is one.

**§5.2 Loxodromic elements and conical limit points.**
- Definition: `γ` is *loxodromic* when it has infinite order and exactly two fixed points, attracting and repelling.
- Definition: `p ∈ Y` is *conical* when there are a sequence `γ_n` and points `a ≠ b` with `γ_n p → a` and `γ_n y → b` for all `y ≠ p`. This is Bowditch's form; the locally uniform version on `Y ∖ {p}` is a stated equivalent for convergence actions.
- Locator: Bow12 §6; BV25 Definition 6.7.
- Checks:
  - For `x ↦ 2ⁿx` on `OnePoint ℝ`, `0` and `∞` are conical (`n → +∞`, respectively `n → −∞`), and `x ↦ 2x` is loxodromic.
  - A finite group has no conical points.

**§5.3 Parabolic and bounded parabolic points.**
- Two predicates are stated, and their equivalence for convergence actions is cited:
  - BV25's: `Stab(p)` is infinite and acts properly discontinuously on `Y ∖ {p}`;
  - Bowditch's: `Stab(p)` is infinite and contains no loxodromic.
- Definition: `p` is *bounded parabolic* when it is parabolic and `Stab(p)` acts cocompactly on `Y ∖ {p}` (§2.1).
- Locator: Bow12 §6 and Proposition 6.1; BV25 Definition 6.7.
- Checks:
  - For integer translations on `OnePoint ℝ`, `∞` is bounded parabolic with fundamental set `[0, 1]`.
  - For horizontal integer translations on `OnePoint ℝ²`, `∞` is parabolic but not bounded, since the quotient is `S¹ × ℝ`.
  - For `x ↦ 2ⁿx`, `0` has infinite stabiliser but is not parabolic.
  - A conical point is not parabolic: this is Bow12 Proposition 6.1, cited, and the Check uses only the example.

**§5.4 Geometrically finite convergence actions.**
- Definition: a convergence action on a compact metrisable `Y` with at least three points is *geometrically finite* when every point is conical or bounded parabolic.
- Finite generation of the maximal parabolic subgroups is a separate predicate.
- Locator: Bow12 §6 (definition after Proposition 6.1); BV25 Definition 6.7.
- Checks:
  - `F₂` on `∂F₂` is geometrically finite with no parabolic points.
  - Integer translations on `OnePoint ℝ` are not geometrically finite.

**§6.1 Fine graphs.**
- Definition: a graph is *fine* when each edge lies in only finitely many circuits of each length `n`. Circuits are Mathlib `SimpleGraph.Walk.IsCycle`.
- Facts: subgraphs of fine graphs are fine, and locally finite graphs are fine (Bow12 Lemma 2.2).
- Locator: Bow12 §2.
- Checks:
  - Trees are fine.
  - The complete graph on infinitely many vertices is not fine.
  - Cayley graphs of finitely generated groups are fine, being locally finite.

**§6.2 Relatively hyperbolic groups.** For a group `G` and a family `𝒫` of subgroups, two predicates are stated. Their equivalence is cited (Bow12 Theorem 7.10; Yaman as in BV25 Definition 6.7).
- *Graph form* (Bow12 Definition 2): `G` acts on a connected, fine, Gromov hyperbolic graph (vertex set with `SimpleGraph.dist`) such that:
  - there are finitely many edge orbits;
  - edge stabilisers are finite;
  - `𝒫` represents the conjugacy classes of infinite vertex stabilisers.
  - The finite generation of members of `𝒫` is a separate predicate.
- *Dynamical form* (Bow12 Definition 1, BV25 Definition 6.7): a geometrically finite convergence action on a compact metrisable space with at least three points, whose maximal parabolic subgroups are the conjugates of members of `𝒫`, with the same separate finite-generation predicate.
- Locator: Bow12 Definitions 1 and 2 (§1); DK18 Definition 11.221 for the metric form, which is a remark.
- Checks:
  - The Cayley tree of `F₂` gives `(F₂, ∅)`.
  - The Bass–Serre tree of `ℤ² ∗ ℤ` (FreeGroupsAndLimitGroups §4.7) gives the peripheral family `{ℤ², ℤ}`, with trivial edge stabilisers.
  - Replacing members of `𝒫` by conjugates does not change the graph-form predicate.

**§7.1 Finite propagation.**
- Setting: `X` a set with a metric, `H` a Hilbert space, `ℓ²(X; H)` = Mathlib `lp (fun _ : X => H) 2`, and `1_A` the projection given by multiplication by an indicator.
- Definition: a bounded operator `T` has *propagation at most `R`* when `1_B T 1_A = 0` whenever `d(A, B) > R`, equivalently `1_{y} T 1_{x} = 0` whenever `d(x, y) > R`.
- Definition: `prop T ∈ [0, ∞]` is the infimum of such `R`. A family has *finite range* when one `R` serves for all its members.
- Facts: `prop(TS) ≤ prop T + prop S`, `prop(T + S) ≤ max`, and `prop(T*) = prop T`.
- The uniformly locally finite (bounded geometry) hypothesis of the papers is a separate predicate (SpW13 Definition 1.2).
- Locator: SpW13 Definitions 1.3 and 2.1.
- Checks:
  - On `ℓ²(ℤ)`, multiplication operators have propagation `0` and `Sᵏ` has propagation `|k|`. This agrees with OperatorAlgebraDynamics D2.BoundedSequenceTranslation's bandwidth.
  - A rank-one projection onto a vector with all coordinates nonzero has infinite propagation.

`Suggested.lean` can state, against the pinned libraries:
- the definitions of §§1.1–1.4, 2.1–2.2, 3.1, 4.1–4.2, 5.1–5.4 and 7.1, with their short Checks as `sorry` statements;
- §1.5 on Mathlib's `SimpleGraph.end`.

§3.2's bordification topology, §4.3 and §6 need more carrier work. The design decides whether they are Lean targets or README targets only.

## Suppliers

All are on main or in the pinned libraries, except one open pull request.

- **Mathlib** (pinned): the declarations listed under "Already owned elsewhere". Note that `Group.Generators.normedGroup` is a `def`, not an instance (see Risks).
- **Tau Ceti** (pinned): geodesic and length spaces, Cayley-graph connectivity, Serre graphs and `G`-trees, `conedOffCayleyGraph`, `PoincareDisc`, `UpperHalfSpace.hyperbolicMetric`, Fuchsian `limitSet`.
- **GraphSymmetryAndCayleyGraphs §3.1**: Cayley graphs and their connectivity.
- **FreeGroupsAndLimitGroups**:
  - §2.1: Serre graphs and trees;
  - §4.6: `G`-trees, elliptic and hyperbolic elements;
  - §4.7: Bass–Serre trees;
  - §9.2: `Λ`-trees.
  These supply the tree Checks of §§3.1, 3.2, 4.1, 6.2.
- **ContinuumRandomTrees §§1.1, 1.3**: real trees and the four-point condition (δ = 0).
- **InjectiveMetricSpacesAndTightSpans, Conventions and §4.5** (open pull request #3911): `IsFourPointHyperbolic`.
- **GeometricTopology §7.1**: `ℍⁿ` and its isometries, for the visual-boundary examples.
- **FuchsianOrbifolds §§0.2–0.3**: isometries of `ℍ` and proper discontinuity, for §2.2 and §5 Checks.
- **RealSemisimpleLieGroups §§5.1, 5.7**: rank-one symmetric spaces (examples of §3).
- **OperatorAlgebraDynamics D2.BoundedSequenceTranslation**: the `ℤ` case of §7.1.
- **BallQuotientsAndComplexHyperbolicLattices §§5.1, 5.2, 6.1**: narrower forms (comparison only).
- **AlgebraicTopology Layer 4** or Mathlib `Topology.CWComplex`: cellular actions in §2.1.

No board design is a supplier. Merge order: after its suppliers. No entry of `merge-order/ORDER.txt` is needed before it; it can be appended at the end. If #3911 is not on main when the design runs, see Risks.

## Consumers

- **HigherTeichmullerTheoryDictionary** (board target #34081). Its Anosov representations are defined for word-hyperbolic groups with boundary maps on `∂Γ`. Its matrix convention uses word length. Its convex cocompactness uses cocompact actions. It would cite §§1.4, 2.1, 4.1, 4.3. It must follow this roadmap in the merge order.
- **PolyhedralAndCubicalComplexesDictionary** (board target #34082) may cite §2.2 for geometric actions on cube complexes. It is not a supplier here (see Risks for the metric-graph coordination).
- Later research roadmaps on the cited papers: one-relator hierarchies (Lin25), cubulation of strict hyperbolization (LR24), robust quasi-isometric embeddings (Tso26), strong convergence for RAAGs (MT26), lamplighter quasi-isometries (GT24), finiteness properties of subgroups of hyperbolic groups (LIP24), biautomaticity of Coxeter groups (OP25), higher-rank CAT(0) rigidity (Sta24), counting in mapping class groups (Choi25), Θ-positivity (GLW26), torsion invariants (OS24), divisible convex sets (BV25).

## Sources

Every work below is recorded in `sources.toml` and was read from a legal copy.

| Key | Work | Read from (licence) | Locators used |
|---|---|---|---|
| DK18 | Druţu–Kapovich, *Geometric Group Theory*, AMS Colloquium 63 (2018) | author page (author-page) | Lemma 5.40, Exercises 5.39 and 5.41, Definition 5.68 (§5.6); §7.9, Exercise 7.83, Convention 7.84; Definitions 8.5, 8.9, 8.10, Exercise 8.11 (§8.1); Definitions 9.3, 9.8 (§9.1); Definitions 11.1, 11.2, 11.24, 11.97, 11.120, 11.131, 11.221, Remark 11.128 (§§11.1, 11.3, 11.6, 11.12, 11.14–11.15, 11.26) |
| Bow12 | Bowditch, *Relatively hyperbolic groups*, IJAC 22 (2012) | author page (author-page) | Definitions 1 and 2 (§1); §2, Lemma 2.2; §6, Proposition 6.1 and the definition of geometrical finiteness; Theorem 7.10 |
| Bow99 | Bowditch, *Convergence groups and configuration spaces* (1999) | author page (author-page) | §1, Proposition 1.1 |
| SpW13 | Špakula–Willett, *On rigidity of Roe algebras*, Adv. Math. 249 (2013) | arXiv:1110.1532 (open-repository) | Definitions 1.2, 1.3, 2.1 |
| BV25 | Blayac–Viaggi, Publ. IHÉS 141 (2025) | arXiv:2302.07177 (open-repository) | Definition 6.7, Remark 6.8 |
| Lin25 | Linton, Duke 174 (2025) | arXiv:2202.11324 (open-repository) | §1 |
| LR24 | Lafont–Ruffoni, Invent. 236 (2024) | arXiv:2206.03620 (open-repository) | Theorems 1.1, 1.2 |
| Tso26 | Tsouvalas, Duke 175 (2026) | arXiv:2402.09339 (open-repository) | §2.1, Theorem 1.2 |
| MT26 | Magee–Thomas, Duke 175 (2026) | arXiv:2308.00863 (open-repository) | Corollary 1.2 |
| GT24 | Genevois–Tessera, Invent. 238 (2024) | arXiv:2105.04878 (open-repository) | Theorem 1.4, Corollary 1.5 |
| LIP24 | Llosa Isenrich–Py, Invent. 235 (2024) | arXiv:2204.05788 (open-repository) | Theorem 1, Corollary 3 |
| OP25 | Osajda–Przytycki, Invent. 242 (2025) | arXiv:2206.07804 (open-repository) | Main Theorem, Main Corollary |
| Sta24 | Stadler, Invent. 235 (2024) | arXiv:2212.07092 (open-repository) | §1, Main Theorem |
| Choi25 | Choi, Invent. 242 (2025) | arXiv:2408.00603 (open-repository) | Theorems A, B |
| GLW26 | Guichard–Labourie–Wienhard, Forum Math. Pi 14 (2026) | arXiv:2106.14584 (open-repository) | Theorem A, Corollary B |
| OS24 | Okun–Schreve, Duke 173 (2024) | arXiv:2108.08892 (open-repository) | Theorem 1.1 |

The papers were read in their arXiv versions, and DK18 and the two Bowditch papers in the authors' own files. The design must cite the numbering of those versions (`version_note` in `sources.toml`). Bridson–Haefliger, Ghys–de la Harpe and Roe's coarse-geometry lectures have no legal free copy. DK18, Bow12 and SpW13 cover every definition, so none of them is needed and nothing is requested.

## Risks

- **#3911 not merged.** §3.1 cites InjectiveMetricSpacesAndTightSpans' `IsFourPointHyperbolic` (open pull request #3911, an outside contribution, not in `merge-order/ORDER.txt`). If it is not on main when this roadmap is designed, one of two things must happen, and the design must not define the four-point condition in two places:
  - this roadmap states the Gromov-product predicate itself, and #3911's review is told to cite §3.1;
  - or the design waits for #3911.
- **Metric graphs.** Change 2 avoids the realisation of infinite graphs. If a reviewer insists on "Cayley length spaces", the realisation becomes a new section here, generalising TropicalAndBerkovichArithmetic §3.1. PolyhedralAndCubicalComplexesDictionary (#34082, which LengthSpacesAndPointedLimitsDictionary already depends on) would then have to cite it for one-dimensional complexes rather than define it again. That fixes the direction CoarseGeometry → Polyhedral, and Polyhedral must not become a supplier here.
- **Lean carriers.** Mathlib's word metric is `Group.Generators.normedGroup`, a `def`. A `Suggested.lean` cannot use it as an instance without `letI` in a signature, which the gate rejects. The design should state the Layer 3 predicates for an explicit distance function `d : X → X → ℝ`, or put the word metric on a type synonym. The spaces of distinct triples (§5.1) and `ℓ²(X; H)` projections (§7.1) are expressible, but `OnePoint ℝ²` examples and quotient compactness in §5.3 need care.
- **Remark-only equivalences.** Reviewers may ask for the equivalences of change 4 as targets. They are research or substantial textbook theorems (Bowditch, Yaman, Tukia, quasi-isometry invariance via the Morse lemma). A dictionary that proves them would leave its contract, so they stay cited remarks.
- **Version numbering.** All locators are to the versions read (arXiv versions; DK18 and the Bowditch papers as posted by their authors). Published numbering was not compared.
