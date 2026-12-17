# DESIGN-ContinuousRankLatticesAndFiltrationsPartII

The design is in `design/README.md` and `design/plan.json`. It has 10 layers, 30 targets, 97 tests and 0 gaps. The plan validator returns no findings, and the dependency check shows no UPWARD or CYCLE line (see Mechanical checks).

## Coverage

The roadmap is a Part II of ContinuousRankLatticesAndFiltrations and has two strands.

- **The metric strand, Layers 1–6.** It concerns CAT(0) spaces and Hadamard spaces with no lattice hypothesis:
  - Layer 1: geodesic points and the dense criterion;
  - Layer 2: projections, barycentres and fixed points;
  - Layer 3: squared Busemann limits;
  - Layer 4: metric cone structures, with the norm, pairing and box sum, projections onto scaling-stable sets, flat sets, opposite pairs and cancellation sets, and the flat set through compatible opposite pairs;
  - Layer 5: the cube inequality, inductive means and projections onto three sets;
  - Layer 6: finite L² products, rescaling, and rescaled ultralimits along any ultrafilter.
- **The filtration strand, Layers 7–10.** It works in the space 𝔉(L) of L² filtrations of the base:
  - Layer 7: the cone theorem and superadditivity of the mixed moment;
  - Layer 8: functional calculus and maps of lattices;
  - Layer 9: opposite filtrations and their cancellation sets;
  - Layer 10: slope maximisers and the canonical filtration.

Every filed statement, §§15–22 (T15–T22 of the triage brief), is planned. The README carries the filed → here table. In short:

| Filed | Design |
| --- | --- |
| §15(a), (b), (c), (d) | 1.2, 1.1, 2.1, 3.1 |
| §15(e) | 2.2 (barycentres), 2.3 (fixed points) |
| §16 | 4.1 (definitions, (a), (d)), 4.2–4.3 ((b)), 4.4 ((c)) |
| §17 | 7.1–7.2 ((a), (b)), 7.3 ((c)) |
| §18 | base 4.4 (first clause of (a)), 8.1 (rest of (a)), 8.2 ((b)) |
| §19 | 9.1 ((a)); 9.2 with 4.5 ((b)); 9.3 with 4.6 ((c)) |
| §20 | 10.1 ((a)), 10.2–10.3 ((b)), 10.4 ((c)) |
| §21 | 6.1 ((a)), 6.2–6.3 ((b)), 6.3 ((c)) |
| §22 | 5.1, 5.2, 5.3 |

No targets were merged into this one. No later layer uses Layers 5 and 6; they are filed final targets. Layers 7–10 use Layers 1, 2 and 4.

### The binding generality decisions G1–G9 of the triage brief

| Decision | Where | How |
| --- | --- | --- |
| G1 completeness only where used | Conventions; 1.1, 3.1, Layer 4 | CAT(0) is Tau Ceti's class with no completeness. "Hadamard" is assumed only for projections (2.1, 2.3, 4.3, 5.3), barycentres (2.2), circumcentres (2.3), the dense criterion (1.2) and ultralimits (6.3). |
| G2 Busemann | 3.1(a) | b_γ = c·β, where β is `TauCeti.busemann` of the unit-speed ray; b_γ = 0 for c = 0. No second Busemann function is defined. |
| G3 translation decreases | 4.3(b) | Route: x ⊞ t·v = (1 + t)·p_τ(x, v) with τ = t/(1 + t), then Busemann convexity on subsegments. Checked in ℝ: (1 + t)((1 − τ)x + τv) = x + tv. Checked on the tripod: t = 1/2 gives 1/2 on leg 1 both ways. |
| G4 uniqueness, converse | 10.3 | Uniqueness, deg(⊤) = m(h), necessity of the bound, and ‖h‖ the least B. 10.2 keeps "bounded above"; 10.3 derives it from the bound at y = 1_S. |
| G5 cube inequality | 5.1 | Stated on pseudometric spaces with the quadrilateral inequality (CATZeroSpaces 1.3). |
| G6 two inequalities | 5.2, 5.3 | 5.2 is stated for a finite weighted family. 5.3 is stated for any C with proj_A(B) ⊆ C; the filed family form is a Check. |
| G7 ultralimit completeness | 6.2(b) | Every ultrafilter on every index set, with a hypothesis the brief left implicit: **every factor complete** (catch below). |
| G8 order | base 4.4 | The first clause of filed §18(a) is base 4.4, owned by the parent design and cited, not restated. |
| G9 cancellation sets | 9.2 | The three routes: D ≤ 0 with the join criterion, the layer-cake equivalence, and the closed sublattice Z(D). |

### Triage items left for the design

- **Base citations.** Translated through the base design's numbering table:

  | Brief | Base design |
  | --- | --- |
  | T1(b)–(c) | 1.3(b), (c) |
  | T6(a), (g) | 12.1 |
  | T9 | 3.1–3.4 |
  | T10 | 4.2, 4.3 |
  | T11(a) | 5.1 |
  | T12(a) | 5.3 |
  | T12(b) | 6.2 |
  | T12(c) | 6.4 |
  | T12(f) | 4.4 |
  | T13(a)–(b) | 7.1–7.2 |
  | T14(a) | 8.1 |
  | T14(c) | 8.3 |
  | T5(d) | 11.4 |
  | §4(c) | 10.3 |

  Also cited: 1.4(b), for the measure algebra in the Checks of 7.2.
- **Status T2 files.** All were read:
  - for 4.5–4.6 and 9.2–9.3: BoxMatrixIdentityEq, ValueEqZero, ExistsTopComapBound, TopComapBoundConstData, ProdMkLeftHn and ShiftConst;
  - for 10.1–10.4: MaxBound, FilterEqLim, PolynomialMvPolynomial and IioBotMem.

  Every status T2 part now has a complete route:
  - filed §19(b), the identities: 4.5(b), in every CAT(0) cone;
  - filed §19(c), closure under ⊞: 4.6, with 9.3 as its lattice form;
  - filed §20(b), existence: 10.2 (a.e. differentiability of f with ε-maximisers) and 10.3 (comparison of integrals and sums);
  - filed §18: 8.1–8.2.
- **Name.** The source's "radial action" is called a *cone structure*. The source name also clashes with the action variable of IntegrableSystems.

## Changes to the triage brief and to filed statements

Catches, each checked at the pins or by a counterexample:

1. **A Tau Ceti name that does not exist.** The brief lists `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Reshetnyak's inequality) in pinned Tau Ceti. It is not there: no declaration of that name exists in TauCeti/Topology/MetricSpace/CATZero.lean or anywhere under TauCeti/. The only similar name, `TauCeti.MetricMeasureSpace.CurvatureDimensionInfinity.exists_dist_sq_add_dist_sq_le`, is a curvature-dimension statement and does not apply. Reshetnyak's inequality is a planned target of CATZeroSpaces 1.3, and 4.1, 5.1 and 5.3 cite it there.
2. **A Mathlib lemma at the wrong generality.** `PiLp.dist_eq_of_L2` needs seminormed groups. For products of metric spaces, 6.1 uses `PiLp.dist_eq_sum`: Mathlib/Analysis/Normed/Lp/PiLp.lean, section Dist, hypothesis `0 < p.toReal`.
3. **Completeness of ultralimits (G7) needs complete factors.** Take a principal ultrafilter at i₀ with s_(i₀) = 1 and X_(i₀) = ℚ. Then X_𝒰 is isometric to ℚ, which is not complete. The brief's route takes coordinate limits, so it uses factor completeness implicitly. AAC26 assumes it: MU/CAT0Ultralimits/CompleteSpace.lean, AAC26 line 45, has `[∀ i, CompleteSpace (X i)]`. 6.2(b) states the hypothesis, and its Checks carry the counterexample.
4. **Suppliers the brief listed that the design does not need:**
   - CATZeroSpaces 6.2;
   - `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`;
   - `TauCeti.subsingleton_frechetBarycenters_two`, a uniqueness statement for measures. Finite barycentres exist and are unique by CATZeroSpaces 3.2.
   - `WithLp.prod_dist_eq_add`, since binary products come from CATZeroSpaces 6.1.
5. **The optional supplier LengthSpacesAndPointedLimitsDictionary is not used.** It is only in an open pull request, not on main. 6.1(b) states rescaling on the same set, with distance c·d. Scope names it as a neighbour.
6. **ArakelovGeometryAndAbelianHeights "1B" is dropped from the comparisons.** The id exists only in an open revision, not on main. The comparisons kept are SlopesOfHermitianVectorBundles §§3.1–3.3 (nested under RiemannHypothesisForDirichletLFunctions on main) and DiophantineApproximationAndTranscendence §2.5. Both exist on main.

Generalisations beyond the filed text:

- 2.1(a): projections commute with isometric embeddings into any metric space, CAT(0) or not. Check: an arc in a circle.
- 3.1(a), (b) are stated on pseudometric spaces, and (c) on CAT(0) spaces with no completeness.
- 4.5(b), (c) and 4.6 prove the filed §19(b) identities and the §19(c) closure in every CAT(0) cone. 9.2–9.3 then apply them to 𝔉(L).
- 5.1 is stated on pseudometric spaces with the quadrilateral inequality. Ultrametric spaces are included.
- 6.2–6.3 hold for any ultrafilter on any index set and any scales. KL97 treats nonprincipal ultrafilters on ℕ.
- 7.3 proves superadditivity of the mixed moment for all L² filtrations. Base 8.3 is finite-step only.
- 10.1 gives the exact maximiser interval [⨆_(b>a) x_b, x_a].

## Adversarial pass

There is one row per target. In K², normalised dimension is used: lines have rank 1/2 and the total rank is 1. "Holds" means the statement survived as written in the README.

| Target | Instances tried | Values computed | Result or change |
| --- | --- | --- | --- |
| 1.1 | ℝⁿ; x = y; endpoints t = 0, 1; projection of ℝ² onto an axis; tripod with one leg collapsed | ℝⁿ identity ‖z − p‖² = (1 − t)‖z − x‖² + t‖z − y‖² − t(1 − t)‖x − y‖²; uniqueness: (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = 0; the projection sends the midpoint (1, 0) to 1; tripod: d(f x, f y) = 1 ≠ 2, f(p_(1/4)) = o, but p_(1/4)(o, y) is at 1/4 | holds; (d) needs distance preservation, not isometry |
| 1.2 | ℚ² ⊆ ℝ²; X = ℚ²; dyadic points of the circle of length 4 | Apollonius identity in ℚ²; ℚ² has CN points but is not geodesic; circle, antipodes 0 and 2 with z = m + 2: 4 ≤ ((2 − a)² + a²)/2 − 1 ≤ 1 fails | holds; completeness and the CN condition are both needed |
| 2.1 | half-planes v ≥ n; discs of radius 1 + 1/n; segments [−n, n] × {0}; arc of length 1 in the circle of length 4 | d(0, proj) = n, unbounded; (1 + 1/n, 0) → (1, 0); (min(n, 5), 0) → (5, 0); the arc's nearest point is the image of proj | holds; (a) generalised to any metric target |
| 2.2 | ℝⁿ; w = (1, 0, …, 0); tripod ends with weights 1/3 | Σ w_i x_i; b = x_1; G(o) = 1; at distance s on a leg, ((1 − s)² + 2(1 + s)²)/3 = 1 + (2s + 3s²)/3 | holds; the tripod Check's arithmetic was corrected in this pass (it read 1 + (2s + s²)/3); the conclusion G > 1 is unchanged |
| 2.3 | reflection of ℝ with y = 3; rotation by π/2; ℤ-translations; nonconvex {3, −3} | orbit {3, −3}, barycentre 0 = proj_Fix(3); with r = 6 the fixed point 0 is within 3 of x; four unit vectors have barycentre 0; ℤ has no fixed point; 0 ∉ {3, −3} | holds; the bound r and convexity are needed |
| 3.1 | ℝ at speed 1 and 2; ℝ²; tripod; sign convention | f_t(n) = (2nt − n²)/(2t) → n; speed 2 gives 2n; plane: b = a, (a − 1)² + e² = a² + e² + 1 − 2a; tripod: b = −s on other legs and +s on γ's leg, (s + 1)² = s² + 1 + 2s; b_γ(γ(s)) = cs | holds; (c) route re-derived: (1 − 1/t)·d(n, γ(0))² + c² − 2f_t(n) |
| 4.1 | inner product spaces; half-line; sup-norm plane; a·x = x; a·x = a²x | inner product; xy; sup norm with x = (1, 0), y = (1, 1): ⟨x, y⟩ = 1/2, ⟨x/2, y⟩ = 1/8 ≠ 1/4; abs(a² − b²) ≠ abs(a − b) | holds; homogeneity needs CAT(0). The first sup-norm attempt, (1, 1) and (1, −1), did not fail and was replaced |
| 4.2 | inner product spaces; half-line; tripod cone with x, y at 1 and 2 on different legs, z at 1 on the third leg | x ⊞ y at 1 on y's leg; ⟨x, y⟩ = (1 + 4 − 9)/2 = −2; ‖x ⊞ y‖² = 1 = 1 + 4 − 4; d(x, x ⊞ y) = 2 = ‖y‖; superadditivity reads −3 ≤ −1 | holds; strict in the tripod |
| 4.3 | closed convex cone in ℝⁿ; tripod with x, y at 1 on legs 1 and 2, v at 1 on leg 3; half-line with z = 3 | ℝⁿ: distance constant; tripod: 2(1 − t) for t ≤ 1, then 0; half-line: ⟨z, p⟩ = 9 = ‖p‖² | holds; G3 route used |
| 4.4 | ℝⁿ; two legs of the tripod; three legs | two legs ≅ ℝ; three legs: x ⊞ y = 0 but ⟨z, x⟩ + ⟨z, y⟩ = −2 ≠ 0 | holds |
| 4.5 | ℝⁿ; half-line; tripod | ℝⁿ: opposite −x, E = X; half-line: only 0 has an opposite; tripod: the point at 1 on leg 1 has opposites on legs 2 and 3; E = legs 1 ∪ 2; g = −2s on leg 3 | generalised: filed §19(b) identities proved in every CAT(0) cone; composition (c) added for 4.6 |
| 4.6 | ℝⁿ; tripod pairs on legs 1–2 and 1–3 | incompatible, since y′ ∉ E(x, x′); a single pair gives K = legs 1 ∪ 2 ≅ ℝ | generalised: filed §19(c) closure proved in every CAT(0) cone |
| 5.1 | flat square in ℝ; ℓ¹ plane; three-point ultrametric | 8 = 8; ℓ¹: 16 > 8, and the quadrilateral inequality fails (4 + 4 > 4); ultrametric: 2 ≤ 8 | holds (G5); the quadrilateral inequality is needed |
| 5.2 | running averages in ℝ; reflection of ℝ; n = 0 | z = (0, 1), weights 1/2: b = 1/2, V = 1/4; at n = 1 the means are 0, 1/2, 1/2, 1 with mean square 1/8 = V/2; reflection: means 3, 0, 0, −3, mean square 9/2 = d(y, p)²/2 | holds (G6); equality in ℝ |
| 5.3 | coordinate axes of ℝ² with C = {0}; u ∈ A; filed family form | both sides a² + e²; d(u, proj_A v) ≤ d(u, v); K(S) ∩ K(T) = K(S ∩ T) unused | holds (G6); equality for the axes |
| 6.1 | `PiLp 2` of copies of ℝ; empty and one-point index; ℓ¹ product; rescaled ℝ | Euclidean ℝⁿ; a point; the ℓ¹ product fails (CATZeroSpaces 6.1 Checks); x ↦ cx | holds; `PiLp.dist_eq_sum` replaces the brief's normed-only lemma |
| 6.2 | principal ultrafilter with X = ℚ; asymptotic cone of ℝ (s_i = 1/i); zero scales; base 11.4 | X_𝒰 ≅ ℚ, not complete; [x] ↦ 𝒰-lim x_i/i is an isometry onto ℝ; zero scales give one point; base 11.4 is the case s_i = 1, o_i = ⊥ | corrected: (b) assumes complete factors |
| 6.3 | constant ℝⁿ with s_i = 1/i; principal ultrapower of the tripod cone | ℝⁿ with ⊞ = +; the tripod cone returns, with its box sum | holds; extends KL97 (κ = 0) to every ultrafilter and every scale |
| 7.1 | two lines ℓ₁, ℓ₂ and z = 1_(ℓ₃); measure algebra | x ∗ y = const_1, m = const_(1/2); d(x, m)² = 1/4 = d(x, y)²/4; CN at z: 1/4 ≤ 3/4, gap 1/2 = m(z); measure algebra: parallelogram identity | holds; CN gap = M(z, x ∗ y) − M(z, x) − M(z, y) |
| 7.2 | measure algebra of a probability space; two lines; weighted flags in Kⁿ; total rank 0 | L² ≅ 𝔉(L); ‖1_ℓ‖² = 1/2, ⟨1_(ℓ₁), 1_(ℓ₂)⟩ = 0, d² = 1; 1_(ℓ₁) ⊞ 1_(ℓ₂) = const_1 of norm² 1; ⟨1_(ℓ₃), const_1⟩ = 1/2 ≠ 0 + 0; flags: d² = (1/n)Σ(λ_i − λ′_i)²; total rank 0 gives one point | holds; the cone of K² is not a Hilbert space |
| 7.3 | two lines; measure algebra; X(ω) = ω, Y(ω) = ω² on [0, 1] | 0 + 0 < 1/2; E[ZX] + E[ZY] = E[Z(X + Y)]; Z = X: 1/3 + 1/4 = 7/12 = M(z, x ∗ y) | holds for all filtrations; base 8.3 is finite-step only |
| 8.1 | measure algebra; const_0 and const_δ; uniform X with δ = 1/n; φ(s) = 2s; x = 1_ℓ in K² | φ∘x is φ(X); d = δ·val(⊤)^(1/2), sharp; 1/(3n²) ≤ 1/n²; constant 2, exact; flat sector metric ((Δu)² + (Δv)²)/2 | holds; the first clause of filed §18(a) is base 4.4 |
| 8.2 | three-point algebra into three lines of a plane; doubling map K² → K⁴; GL(V) | d² = 2/3 ↦ 0; pairing 1/3 ↦ 2/3 (f does not preserve ⊓); doubling: d² = 2 ↦ 4 = C·2 | holds; the constant C is sharp |
| 9.1 | measure algebra; x = 1_ℓ, x′ = shift_(−1)(1_(ℓ′)); ℓ′ = ℓ | ν(Q(1, 0)) = 0, ν(Q(1, −1)) = ν(Q(0, 0)) = 1/2, ν(Q(0, −1)) = 1, so ν = (δ_(1,−1) + δ_(0,0))/2; ℓ′ = ℓ gives ν(Q(1, 0)) = 1/2, not opposite; μ_x({0}) = 1/2 = val(x_0 ⊓ x′_0) | holds; opposites are not unique |
| 9.2 | the pair of 9.1 with a third line ℓ″; measure algebra | D(ℓ) = D(ℓ′) = 0, D(ℓ″) = 0 + (0 − 1/2) = −1/2, so Z(D) = {0, ℓ, ℓ′, K²}; the join condition fails for ℓ″; D ≡ 0 in a measure algebra; 1_(ℓ′) ∗ x = const_1 and const_1 ∗ x′ = 1_(ℓ′) | holds (G9) |
| 9.3 | one pair in K²; two incompatible pairs | const_(±1) are opposite with E = 𝔉(L); 1_(ℓ′) ∈ K; ⟨1_ℓ, 1_ℓ ⊞ 1_(ℓ′)⟩ = 1/2 = 1/2 + 0; D(ℓ″) = −1/2 breaks compatibility | holds |
| 10.1 | x = 1_ℓ at a = 1/2 and a = 1 | values at 0, ℓ, ℓ′, K²: 0, 1/4, −1/4, 0 at a = 1/2; at a = 1 the maximisers are 0 and ℓ, the interval [x_(1+), x_1] | generalised: exact interval [⨆_(b>a) x_b, x_a] |
| 10.2 | deg = 0; chain [0, 1] with deg(u) = u on [0, 1) and deg(1) = 0; deg = c·val | f(a) = max(0, −a·val(⊤)); supremum 1 not attained, so closedness is needed; kink at a = c, where every S maximises | holds |
| 10.3 | deg = 0; deg = c·val; rank-two example deg(ℓ₀) = 1, other lines −1; deg(u) = u^(1/2) on the chain [0, 1] | h = const_c with ‖h‖ = abs(c)·val(⊤)^(1/2); rank two: F_a = 0, 1 − a/2, −1 − a/2, −a, so h_a = K² (a ≤ −2), ℓ₀ (−2 < a ≤ 2), 0 (a > 2); m(h) = 0 = deg(K²); ⟨1_(ℓ₀), h⟩ = 1, ⟨1_ℓ, h⟩ = −1; ‖h‖ = 2; jumps ±2 = rank(⊤) × the HN slopes ±1 of `TauCeti.RankDegree`; u^(1/2): h_a = 1/(4a²) for a ≥ 1/2, and ∫ a·val(h_a) da = ∫ da/(4a) diverges | holds; uniqueness, converse and least B added (G4); the bound is needed |
| 10.4 | −∞ off the chain {0, ℓ₀, K²}; deg(u) = u on [0, 1/2), −∞ on [1/2, 1), deg(1) = 0 | P = {0, ℓ₀, K²} gives the h of 10.3; F_0 has supremum 1/2, not attained | holds; upper semicontinuity is needed |

The four review questions applied to every target:

- **Definitions determine their object.**
  - Geodesic points, projections, barycentres, circumcentres, ultralimit distances and the canonical filtration are all existence-and-uniqueness statements.
  - A cone structure is data: 0 and `MulAction ℝ≥0 X`, with the three axioms. The non-examples in the 4.1 Checks show each axiom bites.
- **Vacuity.** Each hypothesis has a Check that removes it and gets a counterexample:
  - completeness: 1.2, 6.2;
  - the CN condition: 1.2;
  - the bound r: 2.3;
  - convexity: 2.3;
  - the quadrilateral inequality: 5.1;
  - closedness: 10.2;
  - the integral bound: 10.3;
  - upper semicontinuity: 10.4;
  - distance preservation: 1.1.
- **Imported lemmas.** Every pinned name was read at the pin (Exact supplier contracts), and `roadmaps resolve` finds none missing.
- **Duplication by object.** See Ownership checks.

## Suppliers

- **Mathlib and Tau Ceti at the pins.**
  - Tau Ceti: `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.instIsCATZeroSpace`, `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace`, `TauCeti.busemann`, `TauCeti.busemannApprox`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann`, `TauCeti.ConvexAlongGeodesics` and `TauCeti.convexAlongGeodesics_dist_sq`. For Checks only: `TauCeti.FiniteMeasuredSets` and `TauCeti.RankDegree.DegreeMaxAttained.existsUnique_isHNSeries`.
  - Mathlib: the names in the README's From Mathlib list, each read in its file at the pin.
- **CATZeroSpaces (on main):** §§1.1, 1.3, 2.1, 3.1, 3.2, 3.3, 3.4, 4.1, 4.2 and 6.1.
- **ContinuousRankLatticesAndFiltrations (the parent design):**
  - Sections cited: 1.3(b), (c); 1.4(b); 3.1–3.4; 4.2–4.4; 5.1; 5.3; 6.2; 6.4; 7.1; 7.2; 8.1; 8.3; 10.3; 11.4; 12.1.
  - It is not yet on main or in the merge order. As a Part II, this roadmap names its parent as a supplier, as ArithmeticTensorPricesPartII does with its parent. The merge order must place the parent before this roadmap. plan.json says so in the parent's supplier entry.
- **Open pull requests:** none is cited. No open-pull-request supplier is named, so there is nothing for the dependency label to wait on beyond the parent.

## Notions moved down

None. No notion is needed from a roadmap later in the merge order.

## Proposed Part IIs

None. The filed statement places the CAT(0) material of Layers 1–6 in this roadmap, and the design states it with no lattice hypothesis. The Downstream consumers section records that a continuation of CATZeroSpaces could cite 2.1–2.3, 3.1, and Layers 4, 5 and 6 by name. CATZeroSpaces lists the boundary at infinity and laws of large numbers as outside its scope. None of the sections here restates a CATZeroSpaces section; Scope lists what is imported.

## Gaps

None. Every route ends in a pinned declaration, a section of CATZeroSpaces on main, a section of the parent design, or an earlier target.

## Ownership checks

The brief gives the 40 open roadmap pull requests by name only, with no file paths. Ownership against them was checked through the tools, which read their heads, not their checkouts. The tools used were `roadmaps grep` (open heads, then main), `roadmaps overlaps` and `roadmaps resolve`.

- **`roadmaps resolve` on the README:** no cross-roadmap citation and no Lean name found nowhere (main at aefaf2a, 387 open heads).
- **`roadmaps overlaps CATZeroSpaces`:**
  - No id the README cites is dropped by an open pull request, and none is defined only by an open revision.
  - The only other open pull request changing CATZeroSpaces is the meta pull request that marks core roadmaps, with no change to the cited sections.
  - The closest roadmaps by vocabulary are InjectiveMetricSpacesAndTightSpans, OperatorMonotoneFunctionsAndMatrixMeans, OptimalTransport and ManifoldOptimization. None owns an object here (below).
- **`roadmaps overlaps LengthSpacesAndPointedLimitsDictionary`:** no dropped ids and no shared additions.
- **Searches by object** (README text, open heads and main):

  | Object | Search | Where it is found | Verdict |
  | --- | --- | --- | --- |
  | Busemann limits | "busemann" | CATZeroSpaces 2.1 (Busemann *convexity*, cited); FirstPassagePercolationShapeTheorem and KPZUniversalityClassDictionary (Busemann functions of percolation and of the directed landscape); IsotropicConvexBodies (Busemann–Petty) | different objects; 3.1 rests on `TauCeti.busemann` |
  | Ultralimits of metric spaces | "ultralimit", "ultraproduct of metric" | only C*-algebra ultrapowers (CStarClassification, CategoricalOperatorAlgebras) | no owner; 6.2 owns it |
  | Hadamard spaces, CAT(0) | "Hadamard space", "CAT(0)", "IsCATZeroSpace" | CATZeroSpaces (cited); OptimalTransport §12.2 (Fréchet barycentres of measures: existence on proper spaces, uniqueness via Tau Ceti); PolyhedralAndCubicalComplexesDictionary (cube complexes); HigherTeichmullerTheoryDictionary and CoarseGeometryOfGroupsDictionary (consumers of CATZeroSpaces); ReductiveGroupsPartII (buildings); ContinuumRandomTrees, KernelsAndSpectralMethods (remarks) | no overlap: 2.2 concerns finite barycentres in convex sets and along embeddings, not measures |
  | Cube inequality, inductive means | "enflo", "cube inequality", "inductive mean" | only Enflo's counterexample to the approximation property (BanachSpaceTheory, BooleanFunctionAnalysis) | no owner; 5.1–5.2 own them |
  | Canonical filtration | "Harder–Narasimhan filtration", "canonical filtration", "slope maximi", "RankDegree", lattice HN | category-specific HN filtrations: SlopesOfHermitianVectorBundles, ArakelovGeometryAndAbelianHeights, VectorBundlesAndIsocrystals, PadicDifferentialEquationsAndRigidCohomology; BridgelandStability cites `TauCeti.RankDegree` | no owner of the lattice form; comparisons only |
  | Metric cones | "metric cone", "cone structure", "radial action", "Euclidean cone" | the cone of Riemannian metrics (PositiveScalarCurvature, DiffeomorphismGroupsOfThreeManifolds); symmetric cones (EuclideanJordanAlgebras); the radial action I_r (IntegrableSystems); Euclidean cones over metric spaces (LengthSpacesAndPointedLimitsDictionary, open) | different objects; Scope says why |

- **Board packages:** the parent ContinuousRankLatticesAndFiltrations is the only package with these objects. Its 11.4 builds lattice ultraproducts, whose metric is an instance of 6.2 (6.2, Checks). The parent design builds no general metric ultraproduct, so there is no second carrier.

## Sources

- **AAC26.** Readable edition of the Alpöge–Anonymous–Claude Lean proofs at commit 91ea0fd. Author-page, certified.
  - The README cites 34 files as locators. All 34 were read at that commit through the sources service:
    - CAT0Geometry/RadialMetricAction.lean through the package manifest;
    - the 33 others through scratch manifests, one per file. The scratch manifests are not part of the package, which keeps one key.
  - `cited_for` now lists the design numbers 1.1–10.4. The version note no longer refers to the brief's numbering.
- **KL97.** Kleiner–Leeb, Numdam, certified. Cited for 6.3 as a classical counterpart only.
- **Sources that could not be read:** none. No `needs-references.toml` was written.
- **Comparison literature.** As in the triage brief, the literature carried by CATZeroSpaces and SlopesOfHermitianVectorBundles is not cited: Bridson–Haefliger, Sturm 2003, Stuhler 1976 and Grayson 1984. No statement or route depends on it.
- **Witnesses in AAC26.** Its identifiers are machine-made and none is reused. Each line below is a locator for the report only.

  | File | Witness | Used in |
  | --- | --- | --- |
  | SS/CAT0Geometry/RadialMetricAction.lean | AAC26 line 17 (the cone structure class), line 20 (the axiom d(a·x, b·x) = abs(a − b)·d(x, 0)), lines 24–27 (norm, pairing, box sum) | 4.1–4.2 |
  | SS/CAT0Geometry/IsClosedConvexNonempty.lean | AAC26 line 21 (existence of geodesic points), line 32 (closed convex nonempty sets) | 1.1, 2.2 |
  | SS/CAT0Geometry/PriorityNormedAddCommGroup.lean | AAC26 line 28 (1-Lipschitz maps preserving d(x, y)), line 41 (the CN inequality at the midpoint) | 1.1(d), 1.2 |
  | SS/CAT0Geometry/IsCompleteCAT0.lean | AAC26 line 17 (its CAT(0) class extends completeness) | Conventions: why Tau Ceti's class is used |
  | SS/CAT0Geometry/UnivEqProj.lean | AAC26 line 38 (projections and isometric embeddings) | 2.1(a), 2.2 |
  | SS/CAT0Geometry/UnivEqProj2.lean | AAC26 line 65 (fixed point near an orbit), line 79 (orbit barycentre as projection) | 2.3 |
  | SS/CAT0Geometry/HstTendstoCoeAtTop.lean | AAC26 line 18 (f_t(n) = (d(γ(0), γ(t))² − d(n, γ(t))²)/(2t)) | 3.1 |
  | SS/CAT0Geometry/BoxMatrixIdentityEq.lean | AAC26 line 23 (superadditivity of the pairing), line 28 (norm of x ⊞ y), line 42 (d(x, x ⊞ y) = ‖y‖) | 4.2 |
  | SS/CAT0Geometry/ProdMkLeftHn.lean | AAC26 lines 19 and 28 (opposite pairs and the converse) | 4.5(a) |
  | SS/CAT0Geometry/DistLePow.lean | AAC26 line 30 (cube inequality), line 33 (inductive means on group orbits), lines 37 and 42 (three sets) | 5.1–5.3 |
  | MU/CAT0Ultralimits/SeparationQuotientMetricSpace.lean | AAC26 lines 18 and 24 (admissible families, the 𝒰-limit distance) | 6.2(a) |
  | MU/CAT0Ultralimits/CompleteSpace.lean | AAC26 line 45 (completeness, with complete factors) | 6.2(b) |
  | MU/CAT0Ultralimits/MkCongr2.lean | AAC26 line 31 (geodesic points of the ultralimit) | 6.3(a) |
  | SS/L2Filtrations/IsClosedMembership.lean | AAC26 line 23 (box sum = convolution), line 31 (pairing = mixed moment) | 7.2 |
  | SS/CAT0Geometry/ValueEqZero.lean | AAC26 line 21 (opposite iff ν on the antidiagonal), line 67 (complements at non-atoms) | 9.1 |
  | SS/CAT0Geometry/ShiftConst.lean | AAC26 line 20 (cancellation iff the pairings cancel on the values) | 9.2 |
  | P/CellFunctionalCalculus/SlopeMaximisers/IioBotMem.lean | AAC26 line 29 (f(a) as a supremum), line 117 (maximisers where f is differentiable) | 10.1–10.2 |
  | SS/CAT0Geometry/PolynomialMvPolynomial.lean | AAC26 lines 24–26 (degrees with values in [−∞, ∞)), line 144 (lower semicontinuity of the comparison function) | 10.4 |

## Mechanical checks

**Dependency check** (the brief's gate command, after all edits), exit 0:

```
candidate: ContinuousRankLatticesAndFiltrationsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorPrices (the intake inserts it when its design is accepted)
depcheck: 38 roadmaps, 134 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. "Not in the merge order" is expected at the design stage.

**Plan validator** (`validate_plan` and `design_summary`): no findings.

```
design of ContinuousRankLatticesAndFiltrationsPartII: 10 layers, 30 targets, 97 tests, 0 gaps
```

**Full gate on a scratch copy.** The copy has the README, a placeholder `Suggested.lean` that is only `import Mathlib`, and a metadata.toml modelled on CATZeroSpaces. Every check passes except `git`, which fails only because the scratch copy is not a git repository:

```
gate ContinuousRankLatticesAndFiltrationsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

**Hand checks of the README:**

- no `$`, `\(`, `_{` or `^{`;
- no "line N", no process words, no pull-request numbers, no "optional" and no "deferred";
- every backticked token is a Mathlib or Tau Ceti name or file path, read at the pin;
- no fenced block.
