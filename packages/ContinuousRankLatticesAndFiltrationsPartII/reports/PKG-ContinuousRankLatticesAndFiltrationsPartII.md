# PKG-ContinuousRankLatticesAndFiltrationsPartII

The accepted design (REV-DESIGN~4: accepted, no finding, notes C01, C02 and N01) is expanded into the roadmap folder `packages/ContinuousRankLatticesAndFiltrationsPartII/`.

- `README.md` is the design README with the corrections listed below. It has 10 layers and 30 targets, as accepted.
- `Suggested.lean` states every headline. It has 42 declarations (19 theorems and 23 definitions, structures or abbreviations) and 19 `sorry`.
- `metadata.toml` is `topic = "math.MG"`, the topic of CATZeroSpaces. The metric strand carries most of the roadmap; the base uses math.RA.
- `sources.toml` keeps AAC26 and KL97 unchanged, except one wording fix in AAC26's version note: "the design README" became "the README". Nothing new was fetched.
- `additions.json` is `{"additions": []}`. The plan has no gaps, and nothing is added to a supplier.
- `design/plan.json` is unchanged.

## Headline theorems

| headline (README Summary bullet) | README | status | Lean name |
| --- | --- | --- | --- |
| geodesic points exist and are unique | 1.1(a) | stated | `existsUnique_isGeodesicPoint` (with the predicate `IsGeodesicPoint`) |
| 1-Lipschitz maps keeping d(x, y) keep geodesic points | 1.1(d) | stated | `IsGeodesicPoint.map` |
| homogeneity of the pairing | 4.1(b) | stated | `IsConeStructure.basedPairing_smul_smul` |
| superadditivity for the box sum | 4.2(b) | stated | `IsConeStructure.basedPairing_add_le` |
| translation by x is an isometry of the cancellation set, inverted by x′ | 4.5(b) | stated | `IsConeStructure.boxSum_isometry_of_opposite` |
| a flat set through compatible opposite pairs | 4.6 | stated | `IsConeStructure.exists_isFlatSet_of_compatible` |
| ρ is a pseudometric on admissible families | 6.2(a) | stated | `exists_pseudoMetricSpace_admissibleFamily` |
| rescaled ultralimits of Hadamard spaces are Hadamard, coordinatewise geodesic points | 6.3(a) | stated | `separationQuotient_admissibleFamily_hadamard` |
| coordinatewise cone structure and box sum on the ultralimit | 6.3(b) | stated | `exists_isConeStructure_separationQuotient` |
| Enflo type 2 with constant 1 under the quadrilateral inequality | 5.1 | stated | `sum_dist_sq_compl_le` |
| inductive means approach a minimiser at rate V/(n + 1) | 5.2 | stated | `sum_prod_mul_dist_sq_le` |
| projections onto three sets | 5.3 | stated | `infDist_sq_le_add_of_nearest_mem` |
| 𝔉(L) is a Hadamard space | 7.2(a) | stated | `isCATZeroSpace_squareIntegrableFiltration` |
| the cone theorem: dilations, x ⊞ y = x ∗ y, ⟨x, y⟩ = M(x, y) | 7.2(b) | stated | `exists_isConeStructure_squareIntegrableFiltration` |
| M(z, x) + M(z, y) ≤ M(z, x ∗ y) for all filtrations | 7.3 | stated | `integral_mul_add_integral_mul_le_supConv` |
| opposite exactly when ν is carried by the antidiagonal | 9.1(a) | stated | `supConv_eq_constFiltration_zero_iff` |
| the cancellation set by the join condition at non-atoms | 9.2(a), (b) | stated | `integral_mul_add_integral_mul_eq_zero_iff` |
| the canonical filtration: existence, uniqueness, ‖h‖ ≤ max(B, 0) | 10.3(b), (c) | stated | `existsUnique_canonicalFiltration` |
| ‖h‖ is admissible (converse of 10.3(c)) | 10.3(c) | stated | `degreeIntegral_le_mul_of_canonical` |

Every headline is statable at the pins, so none is marked not statable. The 1.1(d) statement takes Y CAT(0), as the README's 1.1(d) does. It is false for a non-CAT(0) target (adversarial table, row 2).

## Corrections to the accepted design

1. **C01 (review note).** Two source lines now say which part the source has.
   - 2.1 now reads "…which have (a) for isometries between Hadamard spaces, and (b) and (c) for directed families; the form of (a) for an arbitrary metric target follows by the route above."
   - 10.4 now reads "…which have the existence of h with its first two properties, the bound ‖h‖ ≤ abs(B) and deg(⊤) = m(h); uniqueness and the bound max(B, 0) follow from 10.3."
2. **C02 (review note).** Removed the paragraph "The numbering §§15–22" and its table from the Conventions. Removed the Scope clause "which is the first clause of §18(a) in the numbering §§15–22".
3. **N01 (review note).** 2.1(b) and (c) now say that they hold verbatim for families indexed by a directed set, with nets in place of sequences. The routes use no countability.
4. **5.2 generalised.** The design stated 5.2 on a Hadamard space with b the barycentre of 2.2. It now holds on any CAT(0) metric space, with b any minimiser of G(y) = Σ_j w_j·d(y, z_j)², and no completeness is needed.
   - G is midpoint 1-strongly convex by the CN inequality. CATZeroSpaces 3.2 (`IsMinOn.add_mul_dist_sq_le`) gives the variance inequality for such a minimiser on a geodesic space, without completeness. Nothing else in the route uses completeness.
   - In a Hadamard space, b exists and is the barycentre. The group-orbit form stays on Hadamard spaces, because it needs 2.3(c).
   - The source line says the form without completeness follows by the route.
5. **5.3 generalised.** B is now any nonempty set, with d(y, B) its infimum distance; the design had B closed, convex and nonempty with d(y, proj_B(y)).
   - The route applies the lemma at every v ∈ B and takes the infimum.
   - The design's form is the case of B closed and convex, which the README states.
   - New Check: a two-point B, with equality 10 = 1 + 9 at y = (3, 1).
   - The source line now mentions the form for a nonempty B.
6. **10.3(c) converse weakened.** The bound ID_deg(y) ≤ ‖h‖·‖y‖ needs only three things:
   - deg ≤ ⟨1_·, h⟩ on P;
   - deg(⊤) = m(h);
   - deg(⊥) = 0.

   P may be any subset. The second property of (b) is not needed, and neither is any property of deg beyond deg(⊥) = 0. The comparison in the route uses only these. The README's (c) and route say so, and the Lean statement takes exactly these hypotheses.
7. **Summary restructured.**
   - The overview is four headline bullets with their real hypotheses and a one-line neighbours sentence: 500 words counted by whitespace split, from about 730.
   - It has no section numbers and no Lean names.
   - The layer guide stays under `## How to read the build`.
   - The design's own headline wording, which recorded the F01 repair, is kept in substance: coordinatewise geodesic points and cone structures, with base points at the cone points.
8. **Downstream consumers corrected.** The design said the later roadmaps of the source family "will state their objects as points of the cone of Layer 7". That is not what their designs do. The README now says so:
   - LatticeSystemsWithRealScalingAndPlaces proves its own cone theorem for shift lattices, with the L² filtrations as an instance, and does not cite this roadmap.
   - RealisationOfMatrixRankFunctionals builds on the base alone.
   - The other topics of the source family are listed as possible users of Layer 7 and 10.3.
9. **Scope.** Under "Stated elsewhere and used here", Tau Ceti now covers:
   - Reshetnyak's inequality and Busemann convexity, now at the pin as `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` and `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`;
   - quadratic Fréchet barycentres.

   "Not in this roadmap" now names the Tau Ceti law of large numbers for empirical Fréchet barycentres (`TauCeti/MeasureTheory/Measure/FrechetMean/Empirical.lean`).
10. **Supplier contracts.**
    - From Mathlib: added `Metric.infDist` (5.3) and `Sublattice` (10.3).
    - From Tau Ceti: added the two library forms of CATZeroSpaces 1.3 and 2.1, and `TauCeti.IsFrechetBarycenter`, `TauCeti.isFrechetBarycenter_sum_smul_dirac_iff` and `TauCeti.subsingleton_frechetBarycenters_two` (2.2).
    - The CATZeroSpaces 3.2 entry now also covers 5.2, and says that the variance inequality needs no completeness.
11. **2.2.** Added a sentence saying that b_w(x) is Tau Ceti's quadratic Fréchet barycentre of Σ_i w_i·δ_(x_i), and that its uniqueness is `TauCeti.subsingleton_frechetBarycenters_two`. Nothing is restated.
12. **9.2.** Added that μ_x({a}) = 0 is val(x_a) = val(⨆_(c>a) x_c), by base 1.3(b) and 4.2. The Lean statement uses this form.
13. **"Lean:" sentences.** One is at each section with a Lean declaration: 1.1, 4.1, 4.2, 4.4, 4.5, 4.6, 5.1, 5.2, 5.3, 6.2, 6.3, 7.2, 7.3, 9.1, 9.2, 10.2 and 10.3. The Conventions now have a bullet "Formal statements", which lists the encodings and every restated definition.

## What the README could not support

Nothing in the README was dropped, and every headline is in the Lean file. The Lean file encodes some notions differently, and the README says so at each section:

- Geodesic points and box sums are predicates (`IsGeodesicPoint`, `IsBoxSum`), so nothing is chosen.
- A cone structure is a map ℝ≥0 → X → X with the monoid-action laws among its fields (`IsConeStructure`), not a `MulAction` instance. This lets one type carry several cone structures. The README notes that a `MulAction` gives one.
- The rescaled ultralimit is the separation quotient of the structure `AdmissibleFamily`, for a pseudometric binder tied to the 𝒰-limit by a hypothesis. Its existence is the separate theorem `exists_pseudoMetricSpace_admissibleFamily`.
  - 6.3 is stated for complete factors, as in the README.
  - 6.2(b) on its own, completeness for countably incomplete ultrafilters with incomplete factors, is not a headline and is not in the Lean file.
- The space 𝔉(L) carries a metric binder tied to `filtrationDist` by a hypothesis, as in the base package.
- The pairing of 10.3 is `filtrationPairing`, written through distances to const_0, so the statement needs no chosen joint rank measure.
- Non-headline targets are not in the Lean file: 1.2, Layers 2 and 3, 4.3, 4.4(a)–(c), 6.1, 7.1, Layer 8, 9.3, 10.1, 10.2 apart from its closedness predicate, and 10.4. They are stated in the README with routes and Checks.

## Notions moved down from later roadmaps

None. The plan has no gaps.

In the other direction, the design of LatticeSystemsWithRealScalingAndPlaces (on its DESIGN branch; it is not in the merge order) moved this roadmap's 3.1 down into its own 12.1, "Squared Busemann limits of constant-speed rays". It did so because this roadmap is not earlier than it in its brief's merge order. See the duplication section.

## Duplication

Nothing in the README restates a library or roadmap statement. Three things checked at the pins are now cited rather than restated:

- Reshetnyak's inequality is in Tau Ceti as `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, which is CATZeroSpaces 1.3. The design memory had it as absent; it is now cited at 4.1.
- Busemann convexity is `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`, which is CATZeroSpaces 2.1, cited at 4.2.
- Finite weighted Fréchet barycentres and their uniqueness are in Tau Ceti, cited at 2.2.

The Lean file restates definitions on purpose, because it cannot import a roadmap:

- The definitions of the base package: `IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`, `relRank`, `IsSquareIntegrableFiltration`, `SquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv` and `degreeIntegral`. A mechanical comparison with the base package's `Suggested.lean` (branch `chris-x24/FIX-PKG-ContinuousRankLatticesAndFiltrations_r2`) found every body identical after normalising whitespace and docstrings.
- `IsGeodesicallyConvexSet`, which restates the body of CATZeroSpaces 3.1.
- `constFiltration`, `oneStepFiltration` and `filtrationDilation`. These are the base README's const_c, 1_S and dilation (3.2, 3.3), which the base Lean file does not declare.

Cross-roadmap overlaps found, outside this package and not removable here:

- LatticeSystemsWithRealScalingAndPlaces design 12.1 restates 3.1 here: squared Busemann limits of constant-speed rays, (d) included.
- Its 2.4 Check "Consequence" derives that the L² filtrations form a Hadamard space, which is 7.2(a) here.

Both follow from its brief's merge order, where this roadmap was not earlier. Whichever of the two merges second should cite the other's statement. Neither package is in a content pull request yet: this one is at merge-order line 497, and LatticeSystemsWithRealScalingAndPlaces is not in `ORDER.txt`.

## Adversarial pass

The values were computed by scripts in the job's scratch directory (`adv/adv.py`, `adv/adv5.py`, `adv/adv7.py`), with exact rationals except where a decimal is shown. The filtration rows evaluate the Lean bodies of `filtrationDist`, `supConv`, `degreeIntegral` and `filtrationPairing` on the subspace lattice of K², with val = dim/2 and lines ℓ1, ℓ2, ℓ3 (ℓ0 = ℓ1 in row 18). The integrals are exact, using midpoint sums on 1/16 and 1/8 grids for piecewise-constant and piecewise-linear integrands. "Tripod" is three half-lines glued at o, and leg k@r is the point at distance r on leg k.

| # | statement | instances tried | computed values | outcome |
| --- | --- | --- | --- | --- |
| 1 | `IsGeodesicPoint`, `existsUnique_isGeodesicPoint` (1.1(a)) | ℝ, x = 0, y = 4, t = 1/4; tripod, x = leg0@1, y = leg1@2, t = 1/2; tripod, x = leg0@1, y = o, t = 2; sup-norm plane, x = (0, 0), y = (2, 0), t = 1/2 | ℝ: p = 1, and the inequality is the identity (z − 1)² = (z − 1)². Tripod t = 1/2: p = leg1@1/2 satisfies it at all 51 grid points z. Tripod t = 2: none of 39 grid candidates satisfies it; p = leg1@1 fails at z = leg2@1/4 with 25/16 > 9/16. Sup-norm: none of 169 grid points satisfies it; p = (1, 0) fails at z = (−1, −3) with 9 > 8 | holds; t ∈ [0, 1] and CAT(0) are both needed |
| 2 | `IsGeodesicPoint.map` (1.1(d)) | f(s) = (s, 0) from ℝ to Euclidean ℝ²; f = abs on ℝ with x = −1, y = 1; f(s) = (s, 0) into the sup-norm plane, x = 0, y = 2 | Euclidean: f(1) = (1, 0) is the midpoint. abs: d(f x, f y) = 0 ≠ 2, so the hypothesis fails, and f(p) = 0 is not the geodesic point 1 of (1, 1). Sup-norm: f(p) = (1, 0) fails at z = (−1, −3), 9 > 8 | holds; `hxy` and `[IsCATZeroSpace Y]` are needed |
| 3 | `IsConeStructure`, `basedPairing`, `IsConeStructure.basedPairing_smul_smul` (4.1(b)) | Euclidean x = (1, 2), y = (3, −1), a = 2, b = 1/2; tripod cone x = leg0@1, y = leg1@2, a = 3; sup-norm plane x = (1, 0), y = (1, 1); filtration cone x = 1_ℓ1 | Euclidean: ⟨x, y⟩ = 1 and ⟨2x, y/2⟩ = 1. Tripod: ⟨x, y⟩ = −2 and ⟨3x, y⟩ = −6. Sup-norm: ⟨x, y⟩ = 1/2 but ⟨x/2, y⟩ = 1/8 ≠ 1/4. Filtrations: ⟨2·x, 3·x⟩ = 3 = 6·⟨x, x⟩ | holds; CAT(0) is needed |
| 4 | `IsBoxSum`, `IsConeStructure.basedPairing_add_le` (4.2(b)) | tripod x = leg0@1, y = leg1@2, z = leg2@1; filtrations x = 1_ℓ1, y = 1_ℓ2, z = 1_ℓ3 | Tripod: x ⊞ y = leg1@1, and −3 ≤ −1 (strict). Filtrations: 0 ≤ 1/2 | holds, strict in both |
| 5 | `cancellationSet`, `IsConeStructure.boxSum_isometry_of_opposite` (4.5(b)) | tripod x = leg0@1, x′ = leg1@1, with z = leg1@1/2, w = leg0@2; then x′ = leg2@1 with z = leg1@1 ∉ E | x ⊞ x′ = o. g = ⟨·, x⟩ + ⟨·, x′⟩ is −1 at leg2@1/2 and 0 at leg0@3 and leg1@5. With z, w: s = leg0@1/2, u = leg0@3, d(s, u) = 5/2 = d(z, w), g(s) = 0, and s ⊞ x′ = leg1@1/2 = z. With z ∉ E: g(z) = −2, s = o, s ⊞ x′ = leg2@1 at distance 2 from z | holds; `hz` is needed for the third clause |
| 6 | `IsFlatSet`, `IsConeStructure.exists_isFlatSet_of_compatible` (4.6) | tripod, one pair (legs 0 and 1); the whole tripod; pairs on legs 0/1 and 0/2 | One pair: K = legs 0 ∪ 1, isometric to ℝ. Whole tripod: x ⊞ y = o, ⟨z, x ⊞ y⟩ = 0 but ⟨z, x⟩ + ⟨z, y⟩ = −2, so it is not flat. Two pairs: g_(x,x′)(y′) = −2 ≠ 0, so `hcompat` fails | holds; compatibility is needed |
| 7 | `sum_dist_sq_compl_le` (5.1) | q = 0; q = 1 on ℝ with values 0, 3; q = 2 on ℝ with x_s = s₁ + s₂; q = 3 in Euclidean ℝ³ with x_s = s; q = 2 in a three-point ultrametric; q = 2 in the ℓ¹ plane | 0 ≤ 0; 18 = 18; 8 = 8; 24 = 24 (23.999… in floating point); 2 ≤ 8. ℓ¹: 16 > 8, and ℓ¹ fails `hquad` on the unit square, diagonals 8 > sides 4 | holds; `hquad` is needed |
| 8 | `sum_prod_mul_dist_sq_le` (5.2) | ℝ, z = (0, 1), w = (1/2, 1/2), b = 1/2, n = 1, 2, 3; tripod ends, uniform weights, b = o, n = 1, 2, 3; ℝ with b = 0, not a minimiser | ℝ: 1/8, 1/12, 1/16 = V/(n + 1) with V = 1/4 (equality). Tripod: G(o) = 1 < G(leg0@1/4) = 59/48; means 1/3, 17/81, 7/54 against 1/2, 1/3, 1/4 (strict). b = 0: V = 1/2, n = 1 gives 3/8 > 1/4 | holds without completeness; `hb` is needed |
| 9 | `IsGeodesicallyConvexSet`, `infDist_sq_le_add_of_nearest_mem` (5.3) | ℝ² axes, y = (3, 4); B = {(0, 1), (0, −1)}, y = (3, 1); A = {(−1, 0), (1, 0)} (not convex), B = {(0.1, 0)}, C = {(1, 0)}, y = (−1, 0) | Axes: 25 ≤ 16 + 9 (equality). Two-point B: 10 ≤ 1 + 9 (equality). Nonconvex A: 4 > 0 + 1.21 | holds with B only nonempty; convexity of A is needed |
| 10 | `AdmissibleFamily`, `exists_pseudoMetricSpace_admissibleFamily` (6.2(a)) | principal 𝒰 at i₀ with s_(i₀) = 1; X_i = ℝ, s_i = 1/i, 𝒰 nonprincipal on ℕ, with x_i = i, y_i = 2i, and with x_i = i²; s_i = 0 | Principal: ρ = d(x_(i₀), y_(i₀)). abs(s_i)·d(x_i, y_i) = 1 for all i, so ρ = 1. x_i = i² is not admissible: abs(s_i)·d(x_i, 0) = i is unbounded. s_i = 0: ρ = 0 | holds; the admissibility bound is needed for finiteness |
| 11 | `separationQuotient_admissibleFamily_hadamard` (6.3(a)) | X_i = ℝ, s_i = 1/i, with x_i = 0, y_i = 2i, p_i = i; principal 𝒰 with the tripod | The classes map to 0, 2 and 1 under [x] ↦ 𝒰-lim x_i/i, and 1 is the midpoint. Principal: the quotient is the tripod | holds |
| 12 | `exists_isConeStructure_separationQuotient` (6.3(b)) | X_i = ℝ, o_i = 0, s_i = 1/i, x_i = i; base points o_i = i | 2·[x] = [(2i)], which maps to 2, and [x] ⊞ [y] = [(x_i + y_i)]. With o_i = i, `hc` fails (the cone point of ℝ is 0), and x_i ⊞ x_i = 2i lies at distance i from o_i, unbounded | holds; cone points at the base points are needed |
| 13 | `constFiltration`, `filtrationDilation`, `isCATZeroSpace_squareIntegrableFiltration` (7.2(a)) | 𝔉(K²) with x = 1_ℓ1, y = 1_ℓ2, z = 1_ℓ3, m = const_(1/2) | d(x, y)² = 1. The CN inequality at z reads 1/4 ≤ 3/4. t·const_c = const_(tc) | holds |
| 14 | `exists_isConeStructure_squareIntegrableFiltration` (7.2(b)) | as row 13, with a = 2, b = 3 | ‖2·x‖² = 2. d(2·x, 3·x)² = 1/2 = (3 − 2)²·‖x‖². d(2·x, 2·y)² = 4 = 4·d(x, y)². d(0·x, const_0) = 0. x ∗ y is ⊤ for a ≤ 1 and ⊥ after, so it is const_1, with d(x ∗ y, const_1) = 0. ⟨x, y⟩ = 0 | holds |
| 15 | `integral_mul_add_integral_mul_le_supConv` (7.3) | z = 1_ℓ3 with x = 1_ℓ1, y = 1_ℓ2; Lebesgue measure algebra with X(ω) = ω, Y(ω) = ω² | 0 + 0 ≤ 1/2 (strict). 1/3 + 1/4 = 7/12 = E[ω(ω + ω²)] (equality, and not finite-step) | holds |
| 16 | `supConv_eq_constFiltration_zero_iff` (9.1(a)) | x = 1_ℓ1 with x′ = shift_(−1)(1_ℓ2), and with x′ = shift_(−1)(1_ℓ1) | First pair: x ∗ x′ is ⊤ for a ≤ 0 and ⊥ after, which is const_0, and ν = (δ_(1,−1) + δ_(0,0))/2 lies on s + t = 0. Second pair: x ∗ x′ is ℓ1 on (−1, 1], not const_0, and ν = (δ_(1,0) + δ_(0,−1))/2 has s + t = ±1 | both directions agree |
| 17 | `integral_mul_add_integral_mul_eq_zero_iff` (9.2) | opposite pair of row 16 with z = 1_ℓ3 and z = 1_ℓ2; non-opposite pair x′ = shift_(−1)(1_ℓ1) with z = const_0 | z = 1_ℓ3: the sum is −1/2, and the condition fails at b = a = 1/2: (ℓ3 ⊓ ℓ1) ⊔ (ℓ3 ⊓ ℓ2) = 0 ≠ ℓ3. z = 1_ℓ2: the sum is 0, and the condition holds at every non-atom. Non-opposite: the sum is 0, but the condition at b = 0, a = 1/2 gives ℓ1 ≠ ⊤ | holds; `hopp` is needed |
| 18 | `IsClosedDegree`, `oneStepFiltration`, `filtrationPairing`, `existsUnique_canonicalFiltration` (10.3) | rank-two example: deg = 0, 1, −1, −1, 0 at 0, ℓ0, ℓ2, ℓ3, K², with h = ⊤ (a ≤ −2), ℓ0 (−2 < a ≤ 2), ⊥; P = {0, K²}; chain [0, 1] with deg(u) = u^(1/2) | ⟨1_S, h⟩ = 0, 1, −1, −1, 0, equal to deg(S) at each S. m(h) = 0 = deg(K²). ‖h‖² = 4. ID_deg(h) = 4 = ‖h‖². With P = {0, K²}: ID_deg(const_c) = 0 for c = −1 and 2, so B = 0 and h = const_0. Chain: h_a = 1/(4a²) for a ≥ 1/2, and ∫ a·val(h_a) da = ∫ da/(4a) diverges | holds; `hB` and the clause h_a ∈ P are needed |
| 19 | `degreeIntegral_le_mul_of_canonical` (10.3(c)) | h of row 18 with y = 1_ℓ0 and y = h; deg = −val with h″ = const_0 and y = const_(−1) | 1 ≤ 2·(1/2)^(1/2) ≈ 1.414, and 4 ≤ 4. For deg = −val, h″ satisfies `h₁`: ⟨1_S, h″⟩ − deg(S) is 1/2 at a line and 1 at ⊤. But m(h″) = 0 ≠ deg(⊤) = −1, and ID_deg(const_(−1)) = 1 > 0 = ‖h″‖·‖y‖ | holds; `h₃` is needed |
| 20 | restated base definitions (Layer 7 of the Lean file) | mechanical comparison with the base package's `Suggested.lean` | 10 of 10 bodies identical after normalising whitespace and docstrings | identical |

## Elaboration

Command: `lake env lean` on the absolute path of `Suggested.lean`, run from the content checkout at its pins. Disk free was 37,939,003,392 bytes, above the 20×10⁹ threshold. Output: exactly 19 messages, all `warning: declaration uses \`sorry\``, at lines 77, 83, 127, 134, 143, 153, 167, 181, 202, 222, 231, 248, 349, 359, 373, 385, 396, 431 and 451. There were no other messages.

Imports are narrowed from `Mathlib` to the seven modules the file uses. Five came from `#min_imports`; `Mathlib.Order.Sublattice` and `Mathlib.Topology.MetricSpace.HausdorffDistance` were added for `Sublattice` and `Metric.infDist`. The file imports no other package or roadmap.

## `#check` comparison

A scratch copy of `Suggested.lean` with `#check @name` for all 42 declarations elaborated with the same 19 `sorry` warnings and no error. Every printed signature was compared with the README statement it serves:

- the binders are explicit, and no section variable leaked;
- `IsGeodesicPoint.map` carries `[IsCATZeroSpace Y]`;
- the cone and filtration statements carry their metric binders and tie hypotheses as described above.

Nothing changed as a result.

## Depcheck

```
depcheck: 38 roadmaps, 145 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The design README gives the same line.

## Gate on a scratch copy

`gate <scratch>/gatewt ContinuousRankLatticesAndFiltrationsPartII`, run with the order and content of the brief:

```
gate ContinuousRankLatticesAndFiltrationsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

The only failure is `git=1`, which comes from the scratch copy not being a git repository.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`, `TauCeti.ConvexAlongGeodesics` | yes | yes | at the pin, `TauCeti/Topology/MetricSpace/CATZero.lean`, `CATZero/Geodesic.lean`, `Length.lean` and `Analysis/GradientFlow/GeodesicConvex.lean` |
| 1.2, 6.3 | CATZeroSpaces 1.1 (CN points for all pairs on a complete space) | yes | yes | main |
| 4.1, 5.1, 5.3 | CATZeroSpaces 1.3 (Reshetnyak's and the quadrilateral inequality); Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` | yes | yes | the Tau Ceti form is new at the pin; it is cited, not restated |
| 2.1, 4.2, 4.3, 6.3 | CATZeroSpaces 2.1 (Busemann convexity); Tau Ceti `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` | yes | yes | the Tau Ceti form is new at the pin |
| 2.1, 5.3, Conventions | CATZeroSpaces 3.1 (geodesically convex sets) | yes | yes | the Lean file restates the body as `IsGeodesicallyConvexSet` |
| 2.2, 5.2 | CATZeroSpaces 3.2 (`IsMinOn.add_mul_dist_sq_le`, existence of minimisers) | yes | yes | the variance inequality needs no completeness; this makes 5.2 hold on CAT(0) metric spaces |
| 2.1–2.3, 4.3, 5.3 | CATZeroSpaces 3.3 (nearest points, Pythagoras, the 1-Lipschitz remark) | yes | yes | |
| 2.2 | CATZeroSpaces 3.4 (`sum_mul_dist_le_of_isMinOn`); Tau Ceti `TauCeti.IsFrechetBarycenter`, `TauCeti.isFrechetBarycenter_sum_smul_dirac_iff`, `TauCeti.subsingleton_frechetBarycenters_two` | yes | yes | the Tau Ceti names are new citations |
| 2.3 | CATZeroSpaces 4.1, 4.2 (circumcentres, fixed point theorem) | yes | yes | |
| 6.1 | CATZeroSpaces 6.1 (binary L² products, convex subsets) | yes | yes | |
| 6.1(b) | LengthSpacesAndPointedLimitsDictionary 2.1 (rescaled spaces, completeness) | yes | yes | open pull request #6314, merge-order line 487, earlier than this roadmap's line 497 |
| 3.1 | Tau Ceti `TauCeti.busemann`, `TauCeti.busemannApprox`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann`, `TauCeti.convexAlongGeodesics_dist_sq` | yes | yes | |
| 6.2, 5.3, 10.3 and others | Mathlib names in the contracts, including `Metric.infDist` and `Sublattice` | yes | yes | at the pin |
| Layers 6–10 | base 1.3, 1.4(b), 3.1–3.4, 4.2–4.4, 5.1, 5.3, 6.2, 6.4, 7.1, 7.2, 8.1, 8.3, 10.3, 11.4, 12.1 | yes | yes | the base package is accepted (REV-PKG~2); text at branch `chris-x24/FIX-PKG-ContinuousRankLatticesAndFiltrations_r2`. Its section list for this roadmap is the same set |
| 7.2 Checks | Tau Ceti `TauCeti.FiniteMeasuredSets` | yes | yes | |
| 10.3 Checks | Tau Ceti `TauCeti.RankDegree.DegreeMaxAttained.existsUnique_isHNSeries` | yes | yes | |

Suppliers that are not on main:

- LengthSpacesAndPointedLimitsDictionary, open pull request #6314. 2.1 was confirmed at its head.
- The base ContinuousRankLatticesAndFiltrations, a board package at merge-order line 6, not yet in a content pull request.

None of the names on the brief's list of suppliers never to cite is cited.

## Untrusted text

None suspicious. The text read in this job includes:

- the AAC26 files, which are Lean code and comments with no instructions;
- Tau Ceti modules at the pin;
- the CATZeroSpaces README;
- the base package text;
- LatticeSystemsWithRealScalingAndPlaces's design README.

## For the human reviewers

This question is carried over from REV-DESIGN~4 and its predecessors. The base's Scope assigns "ultralimits of filtrations" to this roadmap. This roadmap states the ultralimit of the cones 𝔉(L_i) as a Hadamard cone (6.3(b) with 7.2), and that the metric of the base's ultraproduct lattice (base 11.4) is an instance of 6.2. It does not compare the ultralimit of the 𝔉(L_i) with 𝔉 of the base's ultraproduct lattice. Whether that comparison belongs here is a scope decision, and nothing in this package depends on it.
