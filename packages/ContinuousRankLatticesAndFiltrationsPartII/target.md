Verdict: part-ii
Name: ContinuousRankLatticesAndFiltrationsPartII
Base: ContinuousRankLatticesAndFiltrations
Owner: none

# Continuous rank lattices and their filtrations, Part II: Hadamard spaces, cones over them, and the CAT(0) cone of L² filtrations

Filed as board issue #36760. The base is ContinuousRankLatticesAndFiltrations, the board target #36759. Its triage is submitted with verdict `design`; its design has not started. The base brief (`packages/ContinuousRankLatticesAndFiltrations/target.md`, "Not in this roadmap") assigns everything below to this Part II.

Nothing on main, in the open roadmap pull requests, on the board or in the pinned libraries owns these objects; the report gives the searches. This roadmap starts where the base stops: the base owns continuous rank lattices, finite-mass systems and L² filtrations with their distance, moments and convolution, and this Part II adds their metric geometry. No other open target or design plans the same theory, so there is no merge.

## Numbering used in this brief

- **Targets.** T15–T22 are the filed §§15–22, with the filed parts (a), (b), ….
- **The base.** It is cited as "base T1–T14". These are the base brief's numbers, which equal the filed base §§1–14. The base design will publish a table from filed to design numbers (base brief, "Numbering"). This design must translate the base citations below through that table:
  - T1(b), (c);
  - T6(a), (g);
  - T9, T10;
  - T11(a);
  - T12(a)–(f);
  - T13(a);
  - T14(a), (c).
- **Status words.** The filed status words are written "status T1/T2/T3" here, so that they are not mistaken for target numbers.

## Scope

The roadmap has two strands.

- **Hadamard spaces and metric cones (T15, T16, T21, T22).** These hold for metric spaces with no lattice in sight:
  - a dense criterion for being a Hadamard space;
  - the characterisation of geodesic points by the strong convexity inequality, and its consequence for 1-Lipschitz maps;
  - equivariance of projections, and their convergence along monotone families of convex sets;
  - Busemann limits in squared form;
  - finite barycentres, fixed points near an orbit, and the orbit barycentre as a projection;
  - CAT(0) spaces with a compatible action of the nonnegative reals (called a "cone structure" here), with their pairing, box sum and flat sets;
  - rescaled ultralimits;
  - the cube inequality (Enflo type 2), averaged inductive means, and a projection inequality for three sets.
- **The cone of L² filtrations (T17–T20).** For every continuous rank lattice L, the L² filtrations of the base form a Hadamard space with a cone structure. In it the box sum is the convolution and the pairing is the mixed moment. Also in this strand:
  - functional calculus and maps of lattices;
  - opposite filtrations;
  - the canonical (Harder–Narasimhan type) filtration of a supermodular degree.

The classical cases are Checks, not separate targets:
- the measure algebra of a probability space, where the cone is L² of the probability space;
- the subspace lattice of a finite-dimensional space with normalised dimension, where filtrations are weighted flags and the cone is the vector building of the general linear group.

**Imported, not restated.** Several filed clauses are already owned elsewhere. The design states only what is new and cites the rest.

- *Tau Ceti.*
  - the CAT(0) class `TauCeti.IsCATZeroSpace`, which includes being geodesic;
  - the strong convexity inequality at geodesic points, `TauCeti.IsGeodesicSegment.dist_sq_le`;
  - Reshetnyak's inequality, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`;
  - Busemann convexity, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`;
  - uniqueness of quadratic barycentres, `TauCeti.subsingleton_frechetBarycenters_two`;
  - Busemann functions of isometric rays: `TauCeti.busemann`, `TauCeti.lipschitzWith_busemann` and `TauCeti.tendsto_busemannApprox` (TauCeti/Topology/MetricSpace/Busemann.lean).
- *CATZeroSpaces (main).*
  - 1.1: the midpoint characterisation, including "complete with CN points implies CAT(0)";
  - 1.3: the quadrilateral inequality;
  - 2.1: Busemann convexity;
  - 3.1: geodesically convex sets;
  - 3.2: minimisers of midpoint strongly convex functions;
  - 3.3: projections, Pythagoras, and the remark after them that projections are 1-Lipschitz;
  - 3.4: barycentres and the finite Lipschitz bound;
  - 4.1–4.2: circumcentres and the fixed point theorem;
  - 6.1: binary L² products, and the remark there that convex subsets are CAT(0);
  - 6.2: normed spaces.
- *Base.* T9 already states that dilation, truncation and discretisation are of the form φ∘x. The filed T18(a) repeats this, and the design cites T9 instead.

**Not in this roadmap.**
- *Base T5(d).* Ultraproducts of continuous rank lattices and finite-mass systems belong to the base. T21 owns rescaled ultralimits of pointed metric spaces. If the base design builds a general metric ultraproduct carrier, T21 imports it, because supply runs from the base to this Part II.
- *Later roadmaps of the same family,* as filed. They own shift lattices and places, the realisation of matrix rank functionals, base change, partition paths and Gaussian models.

**Boundaries with neighbours.** None of these is a second owner.
- *LengthSpacesAndPointedLimitsDictionary* (#6314) owns:
  - the Euclidean cone C(Z) over a metric space (3.1);
  - rescaled spaces (2.1);
  - asymptotic cones as proper pointed Gromov–Hausdorff limits (2.4).

  T16 is about an abstract cone structure on a given CAT(0) space, and T21 about ultralimits with no properness. Both are other objects. LengthSpaces 2.1 may carry the rescaled metric of T21(a), and 3.1 gives a Check: ℝⁿ = C(S^(n−1)) with its dilations is a cone structure.
- *ArithmeticTensorPricesPartII* V1/V2 (board design #36550) concern Busemann-convex price pseudometrics on finite sets. They share only CATZeroSpaces as a supplier.
- *Harder–Narasimhan filtrations in finite length.* These are references and Checks for T20, not inputs:
  - SlopesOfHermitianVectorBundles §§3.1–3.3 (a sub-roadmap of RiemannHypothesisForDirichletLFunctions, on main);
  - ArakelovGeometryAndAbelianHeights 1B (open pull request #3027);
  - DiophantineApproximationAndTranscendence §2.5 (main);
  - Tau Ceti `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean), the version with ℕ-valued rank.

**Generality decisions (binding on the design).**
- **G1 (completeness only where used).** Completeness is assumed only where projections, barycentres, circumcentres or limits are taken, which is the convention of CATZeroSpaces.
  - T15(b), the Lipschitz and existence parts of T15(d), the fixed-set clause of T15(e) and all of T16 except its projection clause hold in every CAT(0) metric space.
  - The concavity and inequality of T15(d) need CAT(0). The existence, Lipschitz, normalisation and reparametrisation clauses hold in every pseudometric space.
- **G2 (T15(d) on Tau Ceti's Busemann function).** For c > 0, b_γ = c·β, where β is `TauCeti.busemann` of the unit-speed ray s ↦ γ(s/c). For c = 0, b_γ = 0. The design defines no second Busemann function.
- **G3 (T16(b), last clause: status T2 → T1).** The filed text does not outline why t ↦ d(x ⊞ t·v, y ⊞ t·v) decreases. A complete route:
  - x ⊞ t·v = (1 + t)·p_τ(x, v) with τ = t/(1 + t), by the formula for p_t in (b) and homogeneity of ⊞.
  - For σ ≤ τ < 1, CATZeroSpaces 2.1 applied to the subsegments from p_σ(x, v) and p_σ(y, v) to v gives d(p_τ(x, v), p_τ(y, v)) ≤ ((1 − τ)/(1 − σ))·d(p_σ(x, v), p_σ(y, v)).
  - Multiply by 1 + t = 1/(1 − τ).
- **G4 (T20: uniqueness and the converse).** The filed (b) and (c) state existence only. The design adds:
  - deg(⊤) = m(h) in (b), by the argument the filed text gives for (c), with the closedness hypothesis in place of upper semicontinuity.
  - Uniqueness of h. For two solutions h, h′, the layer-cake identity of base T14(a) and deg ≤ ⟨1_·, h⟩ on P with equality at ⊤ give ‖h′‖² = ID_deg(h′) ≤ ⟨h′, h⟩. Symmetrically ‖h‖² ≤ ⟨h, h′⟩. So d(h, h′) = 0.
  - The converse. If h exists, then ID_deg(y) ≤ ⟨y, h⟩ ≤ ‖y‖·‖h‖ for every finite-step y with values in P. So the hypothesis is necessary, and ‖h‖ is the least admissible B.
  - The hypothesis "deg bounded above on P" of (b) is dropped: the filed text derives it from the integral bound at y = 1_S.
- **G5 (T22(a)).** The cube inequality holds in every pseudometric space satisfying the quadrilateral inequality of CATZeroSpaces 1.3. This includes every CAT(0) space, with no completeness, and the ultrametric spaces of CATZeroSpaces 1.3, Checks.
- **G6 (T22(b), (c)).**
  - (b) is stated for any finite family of points with probability weights and its barycentre; the filed group-orbit form is a corollary through T15(e).
  - (c) is stated for closed convex nonempty A, B and any set C with proj_A(B) ⊆ C: d(y, C)² ≤ d(y, A)² + d(y, B)². In the filed family form, A = K(S), B = K(T) and C = K(S ∩ T). The hypothesis K(S) ∩ K(T) = K(S ∩ T) and the indexing by finite subsets are not used, as the filed route notes.
- **G7 (T21(b): status T2 → T1).** Completeness of a rescaled ultralimit holds for every ultrafilter on every index set. Route for a Cauchy sequence [u^n] with d([u^n], [u^(n+1)]) ≤ 2^(−n):
  - let B_n be the 𝒰-large sets where the coordinates obey the same bound up to step n;
  - put n(i) = sup{n : i ∈ B_n} ∈ ℕ ∪ {∞};
  - take u at step n(i) in coordinate i, or the coordinate limit when n(i) = ∞.

  This is the argument of AAC26, MU/CAT0Ultralimits/CompleteSpace.lean, read in triage. It needs no countable incompleteness, unlike base T5(d).
- **G8 (order).** The first clause of T18(a) needs only base T9–T10:
  - ν_(φ∘x, ψ∘y) is the image of ν_(x,y) under (s, t) ↦ (φ(s), ψ(t)), by the upper-set formula of base T10 and uniqueness.

  T17's route uses it, for dilations (M(z, a·w) = a·M(z, w)). The design places it before T17.
- **G9 (T19(b), first equivalences: status T2 → T1).** Write D(S) = ⟨1_S, x⟩ + ⟨1_S, x′⟩ for opposite x, x′. Three facts give a complete route:
  - D ≤ 0, with D(S) = 0 exactly when S = (S ⊓ x_a) ⊔ (S ⊓ x′_(−a)) at every a with μ_x({a}) = 0. Compare the measure σ with tails val(S ⊓ x_a) with the reflection of the one with tails val(S ⊓ x′_(−a)): by modularity and x_a ⊓ x′_(−a) = ⊥ at non-atoms, the first lies below the second in the stochastic order, with equal tails exactly under the join condition.
  - ⟨z, x⟩ + ⟨z, x′⟩ = 0 exactly when D vanishes on the values of z. This follows from the layer-cake formula of base T14(a), D(⊤) = 0, and continuity of D in rank distance (the Hölder bound of base T14(a)).
  - The zero set of D is a sublattice closed in rank distance, because D is supermodular (base T14(a)), nonpositive and zero at ⊥.

  The identities (z ⊞ x) ⊞ x′ = z and d(z ⊞ x, w ⊞ x) = d(z, w) stay status T2.

**Dependency order.**
- The Hadamard strand (T15, T16, T21, T22) uses only CATZeroSpaces, Tau Ceti and Mathlib. It can be designed before the base design exists.
- T17–T20 need the base.
- Within the second strand: T17 needs T15(a)–(b), T16 and the first clause of T18(a) (G8); T18 needs T15(b) and T17; T19 needs T16–T17; T20 needs T17–T18.
- T21 needs T15(b) and T16. T22(b) needs T15(e). T22(c) needs only CATZeroSpaces 1.3 and 3.3.
- The layers are named by their mathematics. None follows the source's folders.
- T21 and T22 are not used by T17–T20. They are filed final targets, and a continuation of CATZeroSpaces would be their natural second home. So they are stated with no lattice hypothesis, and other roadmaps can cite them by name.

**Naming.** The source's identifiers are machine-made and are not used. "Radial action" also clashes with the action variable I_r of IntegrableSystems. The design names the structure from its mathematics, for example "metric cone structure".

## Final targets

Throughout, X is a metric space. CAT(0) means `TauCeti.IsCATZeroSpace`: geodesic, with the CN inequality at every metric midpoint. A Hadamard space is a complete CAT(0) metric space. The CN, or midpoint, inequality of m for x, y is d(z, m)² ≤ (d(z, x)² + d(z, y)²)/2 − d(x, y)²/4 for every z. Locators are files of AAC26 under projects/11-abc-roth-subspace-class-groups/src/, abbreviated SS = P/Framework/SubmoduleSystems and MU = P/MetricUltralimits; they locate material and do not replace the statements.

### Hadamard spaces and metric cones

**T15. Five facts on Hadamard spaces** (filed §15; status T1).
- **(a) Dense criterion.**
  - *Statement.* Let X be complete and D ⊆ X dense. Suppose any x, y ∈ D have some m ∈ X satisfying the CN inequality for every z ∈ D. Then X is a Hadamard space.
  - *Route.* The inequality extends to every z by continuity. CN points of approximants are Cauchy. The limit is a CN point, and CATZeroSpaces 1.1 (ii) ⇒ (i) concludes.
- **(b) Geodesic points.** In a CAT(0) metric space (G1), for x, y and t ∈ [0, 1]:
  - there is exactly one point p_t(x, y) with d(z, p)² ≤ (1 − t)·d(z, x)² + t·d(z, y)² − t(1 − t)·d(x, y)² for every z;
  - p_t(x, y) is the time-t point of every geodesic segment from x to y, and d(p_s, p_t) = abs(s − t)·d(x, y);
  - p_t(x, y) is also the only p with d(x, p) ≤ t·d(x, y) and d(p, y) ≤ (1 − t)·d(x, y);
  - consequently, a 1-Lipschitz map between CAT(0) metric spaces that preserves d(x, y) sends p_t(x, y) to p_t(f(x), f(y)).

  Existence is the time-t point of a geodesic segment, since the class is geodesic; no dyadic construction is needed. Uniqueness is the filed computation at z = the other point. The Busemann bound and the quadrilateral inequality, quoted in the filed (b), are imported.
- **(c) Projections.** X is Hadamard and K, K_n are closed, convex and nonempty. That proj_K is 1-Lipschitz is CATZeroSpaces 3.3 (remark) and is imported. New here:
  - f(proj_K(x)) = proj_(f(K))(f(x)) for every distance-preserving f into a Hadamard space;
  - for K_n decreasing, the intersection K is nonempty exactly when d(x, proj_(K_n)(x)) is bounded, and then proj_(K_n)(x) → proj_K(x);
  - for K_n increasing, the closure of the union is closed and convex, and the projections converge to the projection onto it.
- **(d) Busemann limits** (G1, G2). Let γ : [0, ∞) → X with d(γ(s), γ(t)) = c·abs(s − t), c ≥ 0.
  - The limit b_γ(n) of (d(γ(0), γ(t))² − d(n, γ(t))²)/(2t) as t → ∞ exists, and equals c times Tau Ceti's Busemann function of the unit-speed ray (0 if c = 0).
  - b_γ is c-Lipschitz and b_γ(γ(0)) = 0. The reparametrisation t ↦ γ(ξt), ξ > 0, has limit ξ·b_γ.
  - In a CAT(0) space, b_γ is geodesically concave, and d(n, γ(1))² ≤ d(n, γ(0))² + c² − 2b_γ(n).

  Check: on ℝ with γ(t) = t, b_γ(n) = n.
- **(e) Barycentres and fixed points.** X is Hadamard, x_1, …, x_k are points and w_1, …, w_k ≥ 0 are weights with sum 1. The barycentre b_w(x) is the minimiser of Σ_i w_i·d(·, x_i)². Imported:
  - existence, the variance inequality d(z, b)² + Σ_i w_i·d(b, x_i)² ≤ Σ_i w_i·d(z, x_i)², and d(b_w(x), b_w(y)) ≤ Σ_i w_i·d(x_i, y_i) (CATZeroSpaces 3.2, 3.4);
  - uniqueness (Tau Ceti).

  New here:
  - b_w(x) lies in every closed convex set containing the x_i;
  - b_w(f(x)) = f(b_w(x)) for distance-preserving f into a Hadamard space.

  For a group G acting by isometries (Mathlib `IsIsometricSMul`):
  - the fixed set is closed and convex, in any CAT(0) metric space;
  - if d(g·x, x) ≤ r for all g, there is a fixed point within r of x, in every closed convex nonempty set containing the orbit (the circumcentre of the orbit, by CATZeroSpaces 4.1–4.2);
  - for G finite, the uniform barycentre of the orbit of y is the projection of y onto the fixed set.

Needs: CATZeroSpaces 1.1, 1.3, 2.1, 3.1–3.4, 4.1, 4.2; Tau Ceti as above. Locators: SS/CAT0Geometry/IsCompleteCAT0.lean, IsClosedConvexNonempty.lean, LeOfSqLeSqInterLeft.lean, PriorityNormedAddCommGroup.lean, TendstoLimUnderEqGe2.lean, UnivEqProj.lean, UnivEqProj2.lean, ClosureGtProj.lean, HstTendstoCoeAtTop.lean, LeOfTendstoOfTendstoConstMul.lean; SS/FiniteMassSystems/ShiftIsCompl.lean.

**T16. Metric cones** (filed §16; status T1 throughout, by G3).

A cone structure on X is a point 0 together with an action (a, x) ↦ a·x of the multiplicative monoid of nonnegative reals, such that:
- 0·x = 0;
- d(a·x, a·y) = a·d(x, y);
- d(a·x, b·x) = abs(a − b)·d(x, 0).

Write ‖x‖ = d(x, 0) and ⟨x, y⟩ = (‖x‖² + ‖y‖² − d(x, y)²)/2. On a CAT(0) space put x ⊞ y = 2·p_(1/2)(x, y). A flat set is a set K that contains 0, is closed under scaling and ⊞, and satisfies ⟨z, x ⊞ y⟩ = ⟨z, x⟩ + ⟨z, y⟩ on K. Let X be a CAT(0) metric space with a cone structure (G1).
- **(a)** ⟨a·x, b·y⟩ = ab·⟨x, y⟩; abs(⟨x, y⟩) ≤ ‖x‖·‖y‖; ⟨z, ·⟩ is geodesically concave and ‖z‖-Lipschitz.
- **(b)** The rules of ⊞:
  - p_t(x, y) = ((1 − t)·x) ⊞ (t·y);
  - ⊞ is commutative, x ⊞ 0 = x, a·(x ⊞ y) = a·x ⊞ a·y and a·x ⊞ b·x = (a + b)·x;
  - ‖x ⊞ y‖² = ‖x‖² + ‖y‖² + 2⟨x, y⟩ and d(x, x ⊞ y) = ‖y‖;
  - ⟨z, x⟩ + ⟨z, y⟩ ≤ ⟨z, x ⊞ y⟩;
  - d(x ⊞ y, x′ ⊞ y′) ≤ d(x, x′) + d(y, y′);
  - w = x ⊞ y as soon as ‖w‖ ≤ ‖x ⊞ y‖ and ‖x ⊞ y‖² ≤ ⟨w, x⟩ + ⟨w, y⟩;
  - for a complete convex nonempty K stable under scaling, ⟨z, proj_K z⟩ = ‖proj_K z‖² and ⟨z, u⟩ ≤ ⟨proj_K z, u⟩ for u ∈ K;
  - t ↦ d(x ⊞ t·v, y ⊞ t·v) is decreasing (route G3).
- **(c)** ⊞ is associative on every flat set.
- **(d)** For γ(t) = t·x, the Busemann limit of T15(d) is n ↦ ⟨x, n⟩.

Checks:
- in a real inner product space with the usual scaling, ⊞ is +, the pairing is the inner product, and every subset closed under the operations is flat;
- optionally, ℝⁿ as the Euclidean cone over the round sphere (LengthSpacesAndPointedLimitsDictionary 3.1).

Needs: T15; CATZeroSpaces 1.3, 2.1, 3.3. Locators: SS/CAT0Geometry/RadialMetricAction.lean (definitions), TendstoLimUnderEqGe2.lean, PriorityNormedAddCommGroup.lean, PowEqMatrix.lean, BoxMatrixIdentityEq.lean, ProdMkLeftHn.lean.

**T21. Ultralimits** (filed §21; status T1 after G7, filed T2).

For pointed metric spaces (X_i, o_i), i in any index set, reals s_i and any ultrafilter 𝒰, the rescaled ultralimit consists of:
- the families with abs(s_i)·d(x_i, o_i) bounded on a 𝒰-large set;
- modulo the 𝒰-limit of abs(s_i)·d(x_i, y_i).

- **(a)** Four classes of Hadamard spaces.
  - Imported: complete real inner product spaces (Tau Ceti `TauCeti.instIsCATZeroSpace`), and closed convex subsets of Hadamard spaces (CATZeroSpaces 6.1, remark).
  - New: finite L² products, `PiLp 2` over a finite index (CATZeroSpaces 6.1 has the binary product).
  - New: a Hadamard space with its distance multiplied by c > 0. This may use the rescaled carrier of LengthSpacesAndPointedLimitsDictionary 2.1.
- **(b)** A rescaled ultralimit of Hadamard spaces is a Hadamard space, and its geodesic points are taken coordinatewise.
  - Route: CN points pass to the limit coordinatewise. Completeness is G7. CATZeroSpaces 1.1 concludes.
- **(c)** For Hadamard spaces with cone structures and o_i = 0_i, the ultralimit carries the coordinatewise cone structure:
  - ‖[(x_i)]‖ = 𝒰-lim abs(s_i)·‖x_i‖;
  - ⟨[(x_i)], [(y_i)]⟩ = 𝒰-lim s_i²·⟨x_i, y_i⟩;
  - [(x_i)] ⊞ [(y_i)] = [(x_i ⊞ y_i)].

Classical counterpart: KL97 §2.4.2, with Lemma 2.4.2 (completeness) and Lemma 2.4.4 (ultralimits of CAT(κ) spaces), p. 132. It treats nonprincipal ultrafilters on ℕ only. Needs: T15(b), T16; CATZeroSpaces 1.1, 6.1, 6.2; Mathlib `Ultrafilter`, `SeparationQuotient`, `Metric.complete_of_convergent_controlled_sequences`, `PiLp.dist_eq_of_L2`. Locators: MU/CAT0Ultralimits/SeparationQuotientMetricSpace.lean, CompleteSpace.lean, MetricSpaceDist.lean, MkCongr2.lean; MU/UltraproductsAndIdempotents/SeparationQuotientZeroSmul.lean.

**T22. Three inequalities** (filed §22; status T1; G5, G6).
- **(a) The cube inequality.** Let X be a pseudometric space with the quadrilateral inequality, for instance any CAT(0) space. For s ↦ x_s on {0, 1}^q:

  Σ_s d(x_s, x_(s̄))² ≤ Σ_s Σ_(i ≤ q) d(x_s, x_(s ⊕ e_i))².

  Route: induction on q, as filed. This is Enflo type 2 with constant 1.
- **(b) Inductive means.** X is Hadamard, z_1, …, z_N are points, w is a probability vector and b the barycentre (T15(e)). Let V = Σ_j w_j·d(z_j, b)². The inductive mean of a sequence is defined by m_0 = its first term and m_(k+1) = p_(1/(k+2))(m_k, next term). The w-weighted average over (j_0, …, j_n) of d(m_n, b)², for the inductive mean of z_(j_0), …, z_(j_n), is at most V/(n + 1).
  - Route: the filed recursion a_(k+1) ≤ ((k + 1)/(k + 2))²·a_k + V/(k + 2)², from T15(b) and the variance inequality at b.
  - The filed form takes z = the orbit of y under a finite group, with uniform weights; then b is the projection p of y onto the fixed set (T15(e)) and V = d(y, p)².
- **(c) Projections onto three sets.** X is Hadamard, A and B are closed convex nonempty, and C is any set with proj_A(B) ⊆ C. Then d(y, C)² ≤ d(y, proj_A y)² + d(y, proj_B y)².
  - Route: d(u, proj_A v)² ≤ d(u, proj_A u)² + d(u, v)², by CATZeroSpaces 1.3 and 3.3, at u = y and v = proj_B y.

Classical counterparts: roundness 2 of CAT(0) spaces, and Sturm's law of large numbers for inductive means; comparison only. Locators: SS/CAT0Geometry/DistLePow.lean.

### The cone of L² filtrations

Let L be a continuous rank lattice and 𝔉(L) the set of its L² filtrations with the distance d of base T11. The base supplies all of these:
- the joint rank measure ν_(x,y) and the rank measure μ_x (T10);
- the moments m and M (T10, T11(a));
- the convolution ∗ (T13);
- ID_deg (T14);
- const_c, 1_S, the shift and the dilation (T9).

**T17. The cone theorem** (filed §17; status T1).
- **(a)** (𝔉(L), d) is a Hadamard space.
- **(b)** The zero const_0 and the dilation of base T9 form a cone structure on it, and:
  - x ⊞ y = x ∗ y;
  - ⟨x, y⟩ = M(x, y) = ∫ st dν_(x,y);
  - ‖x‖² = ∫ a² dμ_x.
- **(c)** M(z, x) + M(z, y) ≤ M(z, x ∗ y) for all x, y, z ∈ 𝔉(L). This extends base T14(c) beyond finite-step x, y.

Route as filed:
- For finite-step x, y, the CN inequality of (1/2)·(x ∗ y) at z reduces, by base T11(a), T13(a) and G8, to base T14(c).
- Density and completeness (base T12) and T15(a) give (a).
- The midpoint characterisation of T15(b) gives x ⊞ y = x ∗ y for all x, y.
- (c) follows from T16(b).

Checks:
- In the measure algebra of a probability space (the Tau Ceti carrier `TauCeti.FiniteMeasuredSets` of the base), X ↦ ({X ≥ a})_a is an isometric bijection from L² onto 𝔉(L). It carries + to ∗, scaling by a ≥ 0 to dilation, and E[XY] to the pairing.
- For subspaces of a finite-dimensional space with normalised dimension, 𝔉(L) is the space of weighted flags, and d is the metric of the vector building (comparison).

Needs: base T9–T14; T15–T16; the first clause of T18(a). Locators: SS/L2Filtrations/DistIdentity.lean, TopComapBoundConstData.lean, IsClosedMembership.lean, MixedMoment.lean.

**T18. Functional calculus and maps of lattices** (filed §18; filed status T2). The routes the filed text writes look complete from the base and T15–T17. The design may set status T1 after checking each step.

- **(a) Functional calculus.** Let φ, ψ be increasing with linear growth.
  - ν_(φ∘x, ψ∘y) is the image of ν_(x,y) under (s, t) ↦ (φ(s), ψ(t)) (G8).
  - d(φ∘x, ψ∘x)² = ∫ (φ − ψ)² dμ_x.
  - x ↦ φ∘x is K-Lipschitz when φ is.
  - (φ∘x) ⊞ (ψ∘x) = (φ + ψ)∘x, by the criterion of T16(b).
  - The discretisation with mesh δ is within δ·val(⊤)^(1/2) of x.
  - Truncations at A tend to x as A → ∞.
  - x ≤ shift_δ(y) and y ≤ shift_δ(x) imply d(x, y) ≤ δ·val(⊤)^(1/2).
- **(b) Maps of lattices.** Let f : L → L′ be monotone between continuous rank lattices, with val(f(a)) = val(a) and f(⊤) = ⊤.
  - x ↦ f∘x preserves norms, 0 and scaling, does not decrease pairings, and is 1-Lipschitz.
  - It preserves x ⊞ y whenever it preserves d(x, y) (T15(b)).
  - If f also preserves ⊓, it is an isometry preserving joint rank measures and ⊞. Its image is the set of filtrations with all values in f(L).
  - A rank-preserving morphism of finite-mass systems (base T6(a)) induces such an isometry on 𝔉(Sub(1)). A group acting by rank-preserving morphisms (base T6(g)) acts on 𝔉(Sub(1)) by isometries that fix 0 and commute with scaling and ⊞; T15(e) then applies to it.
  - If instead f is monotone with f(⊤) = ⊤, f(⊥) = ⊥ and val-increments at most C times those of the source, then x ↦ f∘x is C^(1/2)-Lipschitz.

Needs: base T6, T9–T12, T14; T15–T17. Locators: SS/L2Filtrations/MixedMoment.lean, IsClosedMembership.lean; SS/FiniteMassSystems/ShiftIsCompl.lean, ComapSubmodule2.lean; SS/CAT0Geometry/DistBound.lean.

**T19. Opposite filtrations** (filed §19). x, x′ ∈ 𝔉(L) are opposite if x ⊞ x′ = 0.
- **(a)** (status T1)
  - x and x′ are opposite exactly when s + t = 0 for ν_(x,x′)-almost every (s, t).
  - Then μ_(x′) is the reflection of μ_x, and val(x_a ⊓ x′_(−b)) = μ_x([a, b]).
  - x_a and x′_(−a) are complements when μ_x({a}) = 0, and x_a and ⨆_(b > −a) x′_b are always complements.
  - Conversely, complements for a dense set of a imply opposite.
- **(b)** For opposite x, x′ and every z:
  - ⟨z, x⟩ + ⟨z, x′⟩ ≤ 0 (status T1).
  - Equality holds exactly when D vanishes on the values of z, exactly when every value S of z satisfies S = (S ⊓ x_a) ⊔ (S ⊓ x′_(−a)) at every non-atom a of μ_x (status T1 by G9).
  - The zero set of D is a sublattice closed in rank distance (status T1 by G9).
  - The z with equality form a closed convex set stable under scaling and ⊞ (status T1).
  - On that set, (z ⊞ x) ⊞ x′ = z and d(z ⊞ x, w ⊞ x) = d(z, w) (status T2).
- **(c)** (status T2) A family of opposite pairs (x_j, x′_j), each of whose pairings cancel on the values of every x_k and x′_k, lies in a flat set (T16) on which all these pairings cancel. The filed text locates the difficulty in closure under ⊞.

Check: in the measure algebra, the opposite of X is −X, and {X ≥ a} and {−X ≥ −a} are complements exactly when P(X = a) = 0. Needs: base T10, T13, T14(a); T16–T17. Locators: SS/CAT0Geometry/ValueEqZero.lean, ShiftConst.lean, BoxMatrixIdentityEq.lean; SS/FiniteMassSystems/ShiftIsCompl.lean, ExistsTopComapBound.lean; SS/L2Filtrations/TopComapBoundConstData.lean.

**T20. Slope maximisers and the canonical filtration** (filed §20; (a) status T1, (b)–(c) status T2; G4).
- **(a)** For x ∈ 𝔉(L), a ∈ ℝ and S ∈ L, ⟨1_S, x⟩ − a·val(S) ≤ ⟨1_(x_a), x⟩ − a·val(x_a). Equality forces S ≤ x_a.
- **(b)** Hypotheses:
  - P ⊆ L is a sublattice containing ⊥ and ⊤;
  - deg : L → ℝ has deg(⊥) = 0 and is supermodular on P;
  - deg is closed: if S_n ∈ P tend to T in rank distance with lim inf deg(S_n) ≥ c, then T ∈ P and deg(T) ≥ c;
  - ID_deg(y) ≤ B·‖y‖ for every finite-step y with values in P.

  Conclusion: there is exactly one h ∈ 𝔉(L) such that:
  - deg(S) ≤ ⟨1_S, h⟩ for S ∈ P;
  - every value h_a lies in P with deg(h_a) = ⟨1_(h_a), h⟩;
  - deg(⊤) = m(h).

  Moreover ‖h‖ ≤ abs(B), and ‖h‖ is the least nonnegative B for which the hypothesis holds (when val(⊤) > 0, every admissible B is nonnegative: take y = const_1 and y = const_(−1)). Conversely, the existence of such an h implies the hypothesis with B = ‖h‖.
- **(c)** Hypotheses:
  - deg : L → [−∞, ∞) has deg(⊥) = 0 and deg(⊤) > −∞;
  - deg is supermodular on all of L and upper semicontinuous for rank distance;
  - the bound of (b) holds for finite-step y with values of finite degree.

  Conclusion: the unique h of (b), for P = {deg > −∞}, satisfies deg(S) ≤ ⟨1_S, h⟩ for all S ∈ L, deg(h_a) = ⟨1_(h_a), h⟩ (finite) for all a, ‖h‖ ≤ abs(B), and deg(⊤) = m(h).

Routes:
- the filed five steps for existence, with the difficulty in step 2 (maximisers without compactness) and in the two integral formulas of step 4;
- G4 for uniqueness, deg(⊤) = m(h) and the converse.

Checks:
- deg = 0, P = L, B = 0 gives h = 0.
- On the subspace lattice of a finite-dimensional space with normalised dimension and a supermodular deg, the values of h are the members of the Harder–Narasimhan series of Tau Ceti `TauCeti.RankDegree.DegreeMaxAttained.existsUnique_isHNSeries`. Its jump levels are the slopes, rescaled by the normalisation of val.
- For Hermitian bundles over a number field, compare SlopesOfHermitianVectorBundles 3.1–3.3.

Needs: base T1, T9, T10, T12, T14; T17–T18. Locators: SS/FiniteMassSystems/ShiftIsCompl.lean; SS/CAT0Geometry/MaxBound.lean, FilterEqLim.lean, PolynomialMvPolynomial.lean; P/CellFunctionalCalculus/SlopeMaximisers/IioBotMem.lean (the existence theorem, with the closedness hypothesis in ε-form).

## Suppliers

- **ContinuousRankLatticesAndFiltrations** (board target #36759; it precedes this roadmap in the merge order once designed): base T1(b)–(c), T6(a), T6(g), T9, T10, T11(a), T12(a)–(f), T13(a), T14(a), T14(c).
- **CATZeroSpaces** (main): 1.1, 1.3, 2.1, 3.1, 3.2, 3.3 with its remark, 3.4, 4.1, 4.2, 6.1 with its remark, 6.2.
- **Tau Ceti** (pinned):
  - `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, `TauCeti.instIsCATZeroSpace` (TauCeti/Topology/MetricSpace/CATZero.lean);
  - `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean);
  - `TauCeti.busemann`, `TauCeti.lipschitzWith_busemann`, `TauCeti.tendsto_busemannApprox` (TauCeti/Topology/MetricSpace/Busemann.lean);
  - `TauCeti.subsingleton_frechetBarycenters_two` (TauCeti/MeasureTheory/Measure/FrechetMean/CATZero.lean);
  - for Checks: `TauCeti.FiniteMeasuredSets` and `TauCeti.RankDegree`.
- **Mathlib** (pinned): `Ultrafilter`, `SeparationQuotient`, `Metric.complete_of_convergent_controlled_sequences`, `IsIsometricSMul`, `PiLp`, `PiLp.dist_eq_of_L2`, `WithLp.prod_dist_eq_add`, image measures and the Lebesgue integral. Each name was checked in the pinned Mathlib.
- **Optional:** LengthSpacesAndPointedLimitsDictionary (open pull request #6314, at position 485 of the merge order): 2.1, for the scaled metric of T21(a), and 3.1, for a Check of T16. The design may avoid both.

## Consumers

- **The later roadmaps of the source family** that the filed text names and that are not filed yet. They will state their objects as points of this cone:
  - lattice systems with a real shift, and places;
  - the realisation of matrix rank functionals by submodule systems;
  - entropy profiles and Gaussian models;
  - arithmetic Gaussian geometries and their Arakelov degrees;
  - heights of filtered binary forms;
  - the comparison of ranks with dimensions of polynomial spaces.
- **A continuation of CATZeroSpaces**, which lists the boundary at infinity and laws of large numbers among the topics it does not treat. It could cite T15(c)–(e), T16, T21 and T22.
- **Comparisons:** SlopesOfHermitianVectorBundles §§3.1–3.3, ArakelovGeometryAndAbelianHeights 1B and DiophantineApproximationAndTranscendence §2.5. These are finite-dimensional forms of T20; they precede this roadmap and do not consume it.

## Sources

| Key | Work | Locators | Licence, status | Used for |
| --- | --- | --- | --- | --- |
| AAC26 | Readable edition of the Alpöge–Anonymous–Claude Lean proofs (L. Alpöge; edition A. V. Sutherland), repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd | the 33 files named per target above, plus MU/CAT0Ultralimits/CompleteSpace.lean (G7) | Apache-2.0, author-page (the edition author's own repository), certified | definitions; routes of the status T2 parts (T18, T19(b) identities, T19(c), T20(b)–(c)) |
| KL97 | B. Kleiner and B. Leeb, *Rigidity of quasi-isometries for symmetric spaces and Euclidean buildings*, Publ. Math. IHÉS 86 (1997), 115–197 | §2.4.2; Lemma 2.4.2, Lemma 2.4.4 (p. 132) | open-repository (Numdam), certified | classical counterpart of T21(b) |

- Both entries are recorded in the package's `sources.toml`, and no text is missing. All 33 AAC26 paths named in the filed text exist at commit 91ea0fd. Ten of them, and CompleteSpace.lean, were fetched through the sources service. The brief relies on five: RadialMetricAction.lean (the definitions of T16), CompleteSpace.lean (G7), MaxBound.lean and IioBotMem.lean (the statements of T20(a)–(b)), and DistLePow.lean (T22).
- AAC26 is unrefereed machine-written Lean. Its own CAT(0) class bundles completeness and a chosen midpoint, so the design restates on Tau Ceti's class.
- The comparison literature the filed text names is carried by the References of CATZeroSpaces and of SlopesOfHermitianVectorBundles. No statement or route here depends on it, so this brief does not cite it and requests no copy. It comprises:
  - Bridson–Haefliger;
  - Sturm 2003 (the service found no legal copy: ams.org refuses);
  - Stuhler 1976;
  - Grayson 1984.

## Risks

- **The base is not designed yet.** T17–T20 need the base's carriers: the L² filtrations, the joint rank measure (stated as ∃!), the distance, the convolution, and ID_deg. They also need its numbering table. The design of this Part II can lay out the Hadamard strand at once, but its second strand waits for the base design.
- **Status T2 parts.** The largest are:
  - T19(c): closure of the candidate flat set under ⊞;
  - the two identities of T19(b);
  - existence in T20(b): maximisers without compactness, and the integral comparison of step 4.

  The design must read the AAC26 files named there and either outline them or keep exact locators.
- **The acceptance test.** No base declaration is in the pinned libraries. So `Suggested.lean` must restate the simple definitions it needs: the L² filtration predicate, d as an explicit integral, and the pairing through d. The cone theorem must be stated as the existence of a complete CAT(0) metric structure whose distance is d, as CATZeroSpaces 6.3 does for the positive definite cone. Joint rank measures and ultralimits may not be sorry'd data. The Hadamard strand states easily on `TauCeti.IsCATZeroSpace`.
- **A second carrier for ultraproducts.** If the base design builds a general metric ultraproduct for T5(d), T21 must import it. If both designs build one, the second is a design defect.
- **Imported clauses restated by mistake.** Several filed clauses repeat CATZeroSpaces remarks and statements, Tau Ceti theorems and base T9 (see Scope). A design that restates them plans existing work twice.
- **Machine-written source.** AAC26 is unrefereed, and its identifiers are machine-made: none may be used as a mathematical name.
- No foundation far above the library is needed. Everything is metric geometry on CAT(0) spaces, ultrafilters, and the measure theory on ℝ and ℝ² that the base already uses.
