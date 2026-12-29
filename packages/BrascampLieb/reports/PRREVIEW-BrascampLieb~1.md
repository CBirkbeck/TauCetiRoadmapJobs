# Review of BrascampLieb (pull request #10181 at cd9647c)
**Verdict:** needs changes

**Summary.** Changes are needed because the acceptance tests omit Gaussian optimality for forward–reverse data and repeat two inequalities owned by suppliers. The sampled mathematical statements and the computed examples did not reveal a false inequality. There are no small corrections and three nonblocking format notes. No scope or licence decision is outstanding; some supplementary reading could not be inspected.

## R01 (P2) — The acceptance test omits Gaussian optimality for forward–reverse data.

Proving the file would not establish the sharp forward–reverse inequality promised in §4.2. In TauCetiRoadmap/BrascampLieb/README.md, line 316, the best coefficient is characterized using centered Gaussian tests; Courtade–Liu, Theorem 1.3, supplies precisely this result. But `forwardReverse_finite`, in TauCetiRoadmap/BrascampLieb/Suggested.lean, line 178, only characterizes the existence of some finite coefficient. Neither it nor another declaration tests the sharp Gaussian value.

This is statable at the pins. With the file's existing `BlockDatum`, `Test`, `massProduct`, and `kernel`, the following probe elaborates. Here `gaussianTest f` means `f j x = a j * kernel (A j) x` for positive amplitudes and positive definite matrices, and `dominates T f g` is the pointwise product inequality already written in `forwardReverse_finite`.

```lean
theorem gaussianOptimalityProbe {k m : ℕ} {e : Fin k → ℕ} {d : Fin m → ℕ}
    (T : BlockDatum e d) (C : ℝ≥0)
    (hG : ∀ f g, gaussianTest f → gaussianTest g → dominates T f g →
      massProduct T.c f ≤ C * massProduct T.p g) :
    ∀ f g, positiveMass f → positiveMass g → dominates T f g →
      massProduct T.c f ≤ C * massProduct T.p g := by sorry
```

Add the Gaussian-optimality headline, using these simple predicates or an equivalent supremum formulation. Retain the finiteness characterization.

## R02 (P2) — Two geometric acceptance tests restate supplier-owned inequalities.

The two declarations do not test the comparisons that distinguish Layer 7 from its suppliers. `parallel_volume`, in TauCetiRoadmap/BrascampLieb/Suggested.lean, line 281, is the pinned Brunn–Minkowski inequality specialized to a ball. In TauCeti/MeasureTheory/Measure/Lebesgue/BrunnMinkowski/Basic.lean, line 225, `TauCeti.mul_volume_real_rpow_add_mul_volume_real_rpow_le` gives its real-valued weighted form: take coefficients 1 and r and the second set to be the closed unit ball. Compactness supplies finite volume. The README itself names this supplier in its parallel-volume contract, line 1139.

Likewise `gaussian_enlargement`, line 319, is already owned, for arbitrary sets, by GaussianIsoperimetryAndClusters §8.1, TauCetiRoadmap/GaussianIsoperimetryAndClusters/README.md, line 542. The supplier already allows arbitrary sets and the threshold hypothesis Φ(a) ≤ γ(A), so the compact convex statement introduces no new inequality. Keep §§7.2 and 7.5's comparison and limiting arguments, cite the supplied inequalities, and remove the two sorried restatements from the acceptance test or replace them with the actual comparison statements.

## N01 — Write formulas in the repository's supported notation.

TauCetiRoadmap/BrascampLieb/README.md uses dollar-delimited TeX throughout, starting at line 3. Use Unicode prose and code spans or blocks for formulas.

## N02 — Identify the Lean file as headline target signatures and document its definitions.

In TauCetiRoadmap/BrascampLieb/Suggested.lean, the module docstring at line 17 describes a selection from each section rather than the headline acceptance test; several definitions, including `massProduct` at line 48, have no docstring. Give the module its target-signature description, add mathematical docstrings to the definitions, and mark the layer boundaries.

## N03 — Replace the pull-request label in the supplier bibliography.

In TauCetiRoadmap/BrascampLieb/README.md, line 1106, replace “Mathlib PR 32126” with a timeless description of the singular-value reference.

## Verified sound

The examples below test the indicated statements and their definitions; they are not proofs of the general theorems. Write u = 2Φ(1) − 1 = 0.682689492 and use canonical Euclidean volume.

| Statement | Instances tried | Left side / defining value | Right side / comparison | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Conventions; empty datum | n = 0, m = 0 | Empty-product integral = 1 | Empty determinant quotient = 1 | Agree | None |
| Conventions; empty family | n = 1, m = 0 | Integral of 1 = ∞ | Singular Gaussian quotient = ∞ | Agree | None |
| §1.1; change_coordinates | Bx = 2x, p = 1 | BL = 1/2 | Jacobian factor = 1/2 | Agree | None |
| §1.1; mass normalization | B = id, p = 1, f = 3·1_[0,2] | Integral = 6 | BL·mass = 1·6 | Agree | None |
| §1.1; deletion of zero weight | B₁ = B₂ = id; p = (1,0) | f₁·f₂⁰ = f₁, including f₂ = 0 | BL = 1 | Agree | None |
| §1.2; quotient_le | Bx = 2x, p = 1, A = 3 | sqrt(3/12) = 1/2 | BL = 1/2 | Agree | None |
| §1.2; singular precision | Projection ℝ² → ℝ, weight 1 | det M = 0; quotient = ∞ | Integral constant along kernel = ∞ | Agree | None |
| §1.2; determinant expansion | U = [1,2], w = (3,5) | det(U diag(w) Uᵀ) = 23 | 1²·3 + 2²·5 = 23 | Agree | None |
| §1.2; homogeneity | B = id, p = 2, scalar A = t | G(t) = sqrt(t/2) | G(1)t^((2−1)/2) = sqrt(t/2) | Agree | None |
| §2.1; constant_lt_top_iff | Identity on ℝ, p = 1 | BL = 1 < ∞ | 1 = 1; dimensions 0 ≤ 0, 1 ≤ 1 | Both directions agree | None |
| §2.1; failed scaling | Identity on ℝ, p = 2; mass-one interval length L | Ratio = L⁻¹, unbounded as L ↓ 0 | Scaling would require 1 = 2 | Excluded | None |
| §2.1; failed subspace test | Two copies of x-projection on ℝ², weights 1,1 | BL = ∞ | On y-axis, 1 ≤ 0 fails | Excluded despite balance | None |
| §2.2; constant_eq_one_of_geometric | Two identities, weights 1/2,1/2 | Gaussian integral = 1 | Product of masses = 1 | Sharp equality | None |
| §2.2; heat-flow contraction | Same datum, v₁ = 1, v₂ = −1 | Squared weighted sum = 0 | Weighted squared norms = 1 | Correct sign | None |
| §2.3; lieb and critical factors | Coordinate projections on ℝ², weights 1,1 | BL = 1 | Gaussian ratio = 1; factor constants 1·1 | Agree | None |
| §2.4; attainment_iff | Maps x,y,x+y; weights 1,1/2,1/2 | A = (t,1,1): G = sqrt(t/(t+1/4)) < 1 | BL = 1, approached as t → ∞ | Finite does not imply attained | None |
| §2.4; critical complement | Same datum, critical y-axis | Weighted image dimension = 1 | No complement lies in both ker y and ker(x+y) | Splitting criterion detects failure | None |
| §3.1; marginal normalization | Bx = 2x, f = 1_[0,1] | B_*f = (1/2)·1_[0,2], mass 1 | Input mass = 1 | Jacobian direction correct | None |
| §3.1; entropy_le | Standard normal, Bx = 2x, p = 1 | h(X) = log(2πe)/2 | −log 2 + h(2X) = h(X) | Equality | None |
| §3.1; entropy duality | Independent standard normals, coordinate projections | h(X,Y) = log(2πe) | h(X)+h(Y) = log(2πe) | Equality | None |
| §3.2; adjoint_le | Bx = 2x, p = θ = 1, s = t = 1/2 | ‖1_[0,1]‖_(1/2) = 1 | BL·‖(1/2)1_[0,2]‖_(1/2) = (1/2)·2 | Equality | None |
| §4.1; barthe | Bx = 2x, p = 1, f = 1_[0,1] | Majorant 1_[0,2] has mass 2 | BL⁻¹·mass f = 2 | Reverse constant correct | None |
| §4.1; transport Jacobian | Diagonal positive Jacobian diag(2,3) | Determinant = 6 | Product of diagonal factors = 6 | Orientation positive | None |
| §4.2; forwardReverse_finite | One identity block, c = p = 1 | Best K = 1 | Balance 1 = 1; subspace ranks equal | Agree | None |
| §4.2; Gaussian optimality | Same datum, f = g = exp(−x²/2) | Mass ratio = 1 | Gaussian ratio = 1 | General sharp comparison missing in Lean | R01 |
| §4.2; transposition | One block Bx = 2x, c = p = 1 | Best coefficient = 1/2 | Transposed block has coefficient 1/2 | Agree | None |
| §4.2; Brownian variational formula | Constant payoff g = a | log E exp(a) = a | sup_v(a − E∫‖v‖²/2) = a at v = 0 | Normalization correct | None |
| §5.1; ajn | Independent normal variances 1,4; output (X+Y)/√2 | Weighted entropy difference = ¼log4 − ½log(5/2) ≈ −0.11157 | Gaussian supremum = 0 | Bound correct | None |
| §5.1; entropy power specialization | Independent normal variances 1,4 | N(X+Y) = 5 | N(X)+N(Y) = 1+4 | Equality | None |
| §5.2; ajn_attainment and equality | Same weighted-sum datum; both variances 1 | Entropy difference = 0 | Sharp value = 0; covariances identical | Equality criterion agrees | None |
| §5.2; wrong equality model | Variances 1,4 above | Difference ≈ −0.11157 | Equality would require 0 | Unequal covariances excluded | None |
| §6.1; inverse_gaussian | One block, Qᵢ = Q = 0, c = 1 | R(h) = 1 | Gaussian infimum = 1 | Agree | None |
| §6.1; indefinite interaction | One block, Q = −1, Qᵢ = 0, c = 1, A = 2 | R(g_A) = sqrt2 | Gaussian infimum = 1 as A → ∞ | Infinite numerators allowed for A ≤ 1 | None |
| §6.2; gaussian_correlation | Independent coordinate slabs [−1,1] | Joint probability = u² ≈ 0.466065 | Product = u² | Equality | None |
| §6.2; dependent and singular law | X = Y standard normal, same slab | Intersection probability = u | Product = u² | Strict inequality | None |
| §6.2; determinant comparison | Σ = [[1,1/2],[1/2,1]], A = I | det(I+Σ) = 15/4 | det(2)·det(2) = 4 | Direction correct | None |
| §6.3; santalo | Two weights 1/2, fᵢ(x)=x²/2 | Partition product = (2π)^(1/4); centers zero | Bound = (2π)^(1/4) | Sharp equality | None |
| §6.3; pointwise constraint | Same tests, x = 1, y = −1 | Interaction = −1/4 | Weighted potentials = 1/4 | Constraint correct | None |
| §7.1; projection_cover | Square [−1,1]², two coordinate projections, s = 1 | Area = 4 | Length product = 2·2 | Equality | None |
| §7.1; reverse section inequality | Diamond with vertices ±e₁, ±e₂ | 2!·area = 4 | Product of section lengths = 2·2 | Equality | None |
| §7.2; parallel_volume | A = [−1,1], r = 1 | 2 + 1·2 = 4 | Length of [−2,2] = 4 | Supplier specialization | R02 |
| §7.2; perimeter limit | Same interval, r ↓ 0 | Derivative of 2+2r = 2 | n·|D|^(1/n)·|A|^(1−1/n) = 2 | Equality | None |
| §7.3; functional Gaussian bound | λ = c = (1/2,1/2), all tests 1 | Gaussian mass product = 1 | exp(n·0)·1 = 1 | Equality | None |
| §7.3; entropy-factor sharpness | n = 1, λ=(1/2,1/2), c=(1/4,3/4), prescribed Aᵢ(t) | Limiting ratio = exp(D(c‖λ)) | exp(D) = (1/2)^(1/4)(3/2)^(3/4) ≈ 1.13975 | Constant agrees | None |
| §7.3; centered_volume | Every Kᵢ = [−1,1], weights sum 1 | Sum of weighted masses = u | Mixture interval mass = u | Equality | None |
| §7.4; barycentric_volume | Every Kᵢ = [0,∞), n = 1 | Corrected mass = exp(1/π)/2 | Same corrected mass on mixture | Nonzero-center equality | None |
| §7.4; slice normalization | A = ℝ, a = 0, N = 2 | Gaussian mass on H₂ = 1 | sqrt(2π)·p₂,₀(0) = 1 | Factor correct | None |
| §7.5; gaussian_enlargement | K = [−1,1], r = 1, a = Φ⁻¹(u) | Φ(a+1) ≈ 0.9299 | γ([−2,2]) ≈ 0.9545 | Supplier inequality | R02 |
| §7.5; weak interpolation limit | Same K, n = 1 | Gaussian Brunn–Minkowski limiting lower bound = u | Enlargement mass ≈ 0.9545 > u | Weaker limit distinguished | None |
| §8.1; regularized | Identity, p = 1, G = Q = 1 | Integral at μ = δ₀ = 1/sqrt2 | max_(0<A≤1) sqrt(A/(1+A)) = 1/sqrt2 | Equality | None |
| §8.1; stationary conditions | Same scalar optimizer A = 1 | S = 1 − 1/2 = 1/2 ≥ 0 | S(G−A) = 0 | Ceiling active | None |
| §8.2; thresholdRank | Identity on ℝ, V = ℝ | Rank at α=1/2 is 1; at α=1 is 0 | Strict singular-value comparison | Boundary convention correct | None |
| §8.2; effective_bound | Identity, n = p = 1, α=1/2 | BL = 1 | Explicit upper bound = 2 | Correct | None |
| §8.3; near_maximizers | Identity, A=1, δ=1/2, N=1 | G=1; quadratic coefficient 1 | (1−δ)BL=1/2; 1/2≤1≤2 | Correct | None |
| §9.1; capacity definition | One scalar Kraus operator K=2 | cap = det(4X)/det X = 4 | Scalar normalization K=1 gives 1 | Scaling correct | None |
| §9.1; rectangular normalization | a=2,b=1; K₁=[1,0], K₂=[0,1] | cap = inf tr(X)/(2 sqrt(det X)) = 1 | Both normalization matrices = identity | Rectangular factor correct | None |
| §9.2; capacity_pos_iff | One identity Kraus matrix | Capacity = 1 > 0 | b dim V = a dim V | Both directions agree | None |
| §9.2; nonattainment | T(X)=diag(x₁₁+x₂₂,x₂₂), X=diag(t,1) | Quotient = 1+1/t > 1 | Capacity = 1, limit as t → ∞ | Approximate scaling needed | None |
| §9.3; capacity_rational | Three Young maps, all weights 2/3 | Capacity = 4/3 | (sqrt3/2)⁻² = 4/3 | Reciprocal square correct | None |
| §9.4; capacity_holder | Scalar K=0,L=t, 0≤t≤1 | Capacity difference = t² | ≤ t^α for every 0<α<1 | Boundary continuous | None |
| §9.4; exponential expansion | Scalar K=2, a=b=1 | Capacity quotient = 4 | Sole slope 1−1=0, coefficient 4 | Correct | None |
| §10.1; nonlinear_local | b(x)=x−x³ at 0; r=1/10 | Local best constant = 100/97 | Linear BL=1; local constant →1 | Loss is necessary | None |
| §10.2; nonlinear_adjoint | Same map; s=1/2, θ=1 | Marginal Jacobian ≤100/97 on ball | Adjoint loss tends to 1 | Compatible with forward bound | None |
| §11.1; parallel_planes | Two perpendicular line tubes, one per family | Intersection area = 4r² | C r² with C=4 | Exact | None |
| §11.1; family multiplicities | N₁,N₂ identical copies of those tubes | Integral = 4r²N₁N₂ | C r²N₁N₂, C=4 | Powers correct | None |
| §11.2; perturbed_planes | Two lines meeting at π/6 | Intersection area = 8r² | 4r²/abs(sin(π/6)) = 8r² | Transversality dependence necessary | None |
| §11.2; direction metric | Lines at angles 0 and θ | Projection distance = abs(sin θ) | At θ=π/2 distance = 1 | Metric correct | None |
| §11.2; localized weight | Equal exponents 1/q, q=2, BL=2 | Weight BL^(−q) = 1/4 | Outer 1/q power = 1/2 | Agrees with Zhang (8.5)–(8.6) | None |
| §12.1; rank_one | v₁=v₂=e₁,v₃=e₂; p=(1/2,1/2,1) | p = half of each basis indicator | Basis indicators (1,0,1),(0,1,1) | Feasible | None |
| §12.1; negative control | Same vectors, p=(1,1,0) | On e₂, dimension 1 | Weighted image dimension 0 | Outside basis polytope | None |
| §12.2; young_sharp | k=1, p=q=r=2/3 | Gaussian integral = sqrt3/2 | Product formula = sqrt3/2 | Sharp | None |
| §12.2; endpoint and dimension zero | p=1,q=r=1/2; separately k=0 | Endpoint constant 1; point-space integral 1 | Formula gives 1 in both cases | No 0⁰ defect | None |

- Source sample: all 15 requested targets checked; locators and versions are recorded below, with five additional prose comparisons.
- Signature audit: all 77 declarations checked against their elaborated types; no needed section binder was lost.
- Padding probe: all 33 theorem bodies tried with single-tactic simp, rfl and infer_instance; all remained admitted; supplier specializations were checked by reading the pinned declarations.
- Elaboration: the unchanged Suggested.lean succeeds with 33 sorry warnings only; the Gaussian-optimality probe also elaborates, with its own sorry.
- Automatic checks: targeted build passed; dependency, section and supplier-gap checks had no substantive failures; the two TeX checks and pull-request wording give N01/N03.
- Cross-roadmap audit: all 25 distinct supplier sections in Needs clauses exist on main and provide the stated inputs; auxiliary ownership references are recorded below.
- Change audit: new folder, no outside changes, core = true; description matches the addition; no pre-existing roadmap units or fingerprints changed.
- Filed text: none found.

Dependency check output: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`.

Section check output: `sections: 0 finding(s) against 220fc772176d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Headline coverage: §§2.1–2.4 finiteness, Lieb and attainment; §§3.1–3.2 entropy and adjoints; §4.1 reverse BL; §4.2 forward–reverse finiteness and Gaussian optimality; §§5.1–5.2 AJN and attainment; §§6.1–6.3 inverse BL, correlation and Santaló; §§7.3–7.4 centered and barycentric Gaussian volume; §§8.1–8.3 regularization and uniform bounds; §§9.1–9.4 capacity, rank criteria, rational reduction and continuity; §§10.1–10.2 nonlinear bounds; §§11.1–11.2 Kakeya; §§12.1–12.2 rank-one feasibility and sharp Young. The corresponding declarations are present except for the sharp forward–reverse comparison identified in R01. The module names no unstatable headline.

Downstream use: sharp forward–reverse inequality, 5 clauses: finite block spaces and positive weights → §4.2/BlockDatum; pointwise domination → §4.2; positive finite input masses → §1.1/positiveMass; finiteness criterion → §4.2/forwardReverse_finite; Gaussian determination of the coefficient → §4.2 item 2, Lean omission R01.

Downstream use: nonlinear local BL, 5 clauses: surjective derivative datum → §1.1/Datum; C² maps at the base point → §10.1/tangentData; finite derivative constant → §2.1; radius chosen before test functions → §10.1/nonlinear_local; uniform Gaussian precision estimates used in the route → §8.3/near_maximizers.

Downstream use: common-barycenter Gaussian Brunn–Minkowski, 5 clauses: positive-dimensional Gaussian measure → §7.3/gamma; positive weights summing to one → §§7.3–7.4; measurable positive-mass sets and convex sum → §7.4/barycentric_volume; barycenters and weighted Minkowski sum → center/mixSet; exponential correction and its cancellation for a common barycenter → §7.4/correctedVolume.

| Sampled target | Text and exact locator inspected | Hypotheses / normalization |
| --- | --- | --- |
| 1.1 | BCCT, arXiv:math/0505065v5, Definition 1.1, pp. 1–2; Lemma 3.3, p. 15 | Positive masses; invertible coordinate maps; determinant direction matches |
| 1.2 | BCCT v5, equations (3)–(6), p. 4 | Positive precision matrices; π normalization; singular extension checked by kernel integration |
| 2.2 | BCCT v5, Proposition 2.8, pp. 12–13 | Coisometries and weighted resolution of identity |
| 2.4 | BCCT v5, Theorem 7.13, pp. 41–42 | Strictly positive weights; all nine attainment criteria |
| 5.2 | Aras–Courtade–Zhang, arXiv:2206.11809v1, Theorem 11, p. 5; Theorem 16 and Example 18, p. 8 | Finite entropy and second moments; independent/dependent splitting and equal covariance |
| 6.1 | Milman, arXiv:2501.11018v2, Theorems 1.1–1.2, pp. 1–3 | Arbitrary interaction signature, nonnegative reference forms, even log-concave tests |
| 6.2 | Milman v2, Theorem 1.4, p. 4; Lemma 1.5, p. 5; equivalences following Theorem 1.4 | Positive-definite pair covariance; singular-law extension by approximation |
| 7.3 | Milman–Nakamura–Tsuji, arXiv:2602.07981, Theorem 1.10, p. 8; Ammari, arXiv:2611.22749v1, Theorem 3.21 and Corollary 3.22, p. 26 | Centering is Gaussian; positive probability weights; separate Gaussian reference reduction |
| 7.4 | Ammari v1, Theorem 1.5, p. 6; Lemma 4.1, p. 30 | Borel positive-mass sets; convex weighted sum; normalized conditional barycenters |
| 7.5 | GaussianIsoperimetryAndClusters §§1.1–1.2, 8.1–8.2, 9.5; Barchiesi–Julin, arXiv:1608.07990v3, Theorem 1, p. 2 | Compact convex specialization; r>0; closed enlargement follows from the open-ball estimate |
| 8.1 | Bez–Nakamura, arXiv:2110.02841v2, Theorem 2.3, p. 13 | Positive weights, nonnegative localization, positive target ceilings |
| 8.3 | Bennett–Bez–Buschenhenke–Cowling–Flock, arXiv:1811.11052v2, Corollary 1.4, p. 3; Theorem 1.5, p. 4 | Fixed weights; uniform neighborhood and polynomial precision bounds |
| 11.1 | Zhang, arXiv:1510.09132v2, Proposition 1.8, p. 5 | Finite linear datum; parallel affine planes |
| 11.2 | Zhang v2, Theorem 1.10, p. 6, equations (8.5)–(8.6); Zorin-Kranich, arXiv:1807.09604v4, Theorem 1.3, p. 3 | Nearby directions; inverse q-th power before outer 1/q power; real exponents |
| 12.1 | Barthe, arXiv:math/9705210v1, Proposition 3, p. 10; BCCT v5, Theorem 5.5, p. 32 | Basis-indicator convex hull; linear dependence excludes repeated-direction bases |

Additional wording comparisons: §3.2 against Bennett–Tao Theorem 1.11; §6.3 against Courtade–Wang Corollary 6; §8.2 against Bénard–He Theorem 1.1; §9.4 against Bez–Gauvan–Tsuji Theorem 3.4; §10.1 and its Lean docstring against Bennett–Bez–Buschenhenke–Cowling–Flock Theorem 1.1.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | OptimalTransport §5.5 | main, line 1333 | Yes | Quadratic optimal transport |
| 4.1 | OptimalTransport §6.10 | main, line 1849 | Yes | Regularity on uniformly convex smooth domains with positive Hölder densities |
| 4.2 | StochasticCalculus §1.3 | main, line 732 | Yes | Filtered Brownian laws |
| 4.2 | StochasticCalculus §1.4 | main, line 759 | Yes | Independent copies and linear transformations |
| 4.2 | SemimartingaleIntegration §9.2 | main, line 4443 | Yes | Continuous finite-dimensional Itô; append time as a coordinate |
| 5.1 | DifferentialEntropyAndEntropyPower §1.2 | main, line 126 | Yes | Affine entropy change |
| 5.1 | DifferentialEntropyAndEntropyPower §1.3 | main, line 157 | Yes | Gaussian comparison and maximum |
| 5.1 | DifferentialEntropyAndEntropyPower §2.1 | main, line 243 | Yes | Smoothed Fisher information |
| 5.1 | DifferentialEntropyAndEntropyPower §2.2 | main, line 287 | Yes | de Bruijn identity |
| 5.1 | DifferentialEntropyAndEntropyPower §2.3 | main, line 327 | Yes | Small- and large-time limits |
| 5.1 | DifferentialEntropyAndEntropyPower §4.1 | main, line 459 | Yes | Weighted entropy form |
| 5.1 | DifferentialEntropyAndEntropyPower §4.2 | main, line 488 | Yes | Extended-real entropy power inequality remains supplied |
| 5.2 | DifferentialEntropyAndEntropyPower §3.2 | main, line 404 | Yes | Weighted Fisher information for smoothed sums |
| 6.3 | OptimalTransport §0.4 | main, line 338 | Yes | Gluing couplings |
| 6.3 | OptimalTransport §0.5 | main, line 365 | Yes | Finite multimarginal couplings |
| 6.3 | OptimalTransport §3.4 | main, line 898 | Yes | W₂ convergence criterion |
| 7.3 | MeansMajorizationAndDiscreteInequalities §4.4 | main, line 623 | Yes | Increasing-convex characterization of weak majorization |
| 7.5 | GaussianIsoperimetryAndClusters §1.1 | main, line 52 | Yes | Gaussian profile |
| 7.5 | GaussianIsoperimetryAndClusters §1.2 | main, line 69 | Yes | Gaussian tails; matching lower estimates derived by direct integration |
| 7.5 | GaussianIsoperimetryAndClusters §8.1 | main, line 540 | Yes | Enlargement; duplication R02 |
| 7.5 | GaussianIsoperimetryAndClusters §8.2 | main, line 552 | Yes | Lower Minkowski content |
| 7.5 | GaussianIsoperimetryAndClusters §9.5 | main, line 660 | Yes | Convex-set Ehrhard interpolation |
| 9.1 | CStarAlgebras §4.3 | main, line 912 | Yes | Complex Kraus representation; real compatibility is a local target |
| 11.2 | TopologicalCombinatorics §4.1 | main, line 574 | Yes | Borsuk–Ulam bisection |
| 11.2 | GeometricMeasureTheory §2.3 | main, line 356 | Yes | Rectifiable area formula with multiplicity |
| Supplier contracts, 2.2 | ScoreBasedDiffusion §1.2 | main, line 120 | Yes | Native path derivative specializes to heat flow with s=√(2t) |
| Supplier contracts, 3.1 | DifferentialEntropyAndEntropyPower §§1.1, 1.3 | main, lines 91, 157 | Yes | Native entropy and Gaussian value |
| Supplier contracts, 4.1 | Isoperimetry Layer 1 | main, line 134 | Yes | Prékopa–Leindler and Brunn–Minkowski are library results |
| Supplier contracts, 4.2 | ConvexAnalysisAndDuality §5.1 | main, line 874 | Yes | Finite-dimensional convex duality under continuity qualification |
| Supplier contracts, 7.2 | Isoperimetry, parallel-volume account | main, lines 206, 282 | Yes | Native derivative at zero; compactness and interior hypotheses match |
| Supplier contracts, 8.2 and 11.2 | Varifolds §1.1 | main, line 155 | Yes | Grassmannian, compactness and projection metric |
| Supplier contracts, 9.3 | OptimalTransport §13.8 | main, line 4007 | Yes | Matrix scaling with support hypotheses |
| Supplier contracts, 12.1 | MatroidOptimization §4.3 | main, line 607 | Yes | Base-polytope support function |

Pinned declarations opened include: Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean:114 (`OrthonormalBasis.measurePreserving_repr`); Mathlib/Analysis/InnerProductSpace/SingularValues.lean:174 (`LinearMap.card_support_singularValues`); TauCeti/Probability/ScoreBasedDiffusion/FokkerPlanck.lean:305; TauCeti/MeasureTheory/Function/Coarea/Integral.lean:146; TauCeti/InformationTheory/DifferentialEntropy/Gaussian.lean:179; TauCeti/Analysis/Convex/FenchelRockafellar.lean:201; TauCeti/MeasureTheory/OptimalTransport/MultiMarginal/Finite/Duality.lean:780; TauCeti/Analysis/BoundedVariation/ParallelVolume.lean:364; TauCeti/Analysis/CStarAlgebra/Kraus.lean:119,160; TauCeti/Combinatorics/Optimization/BasePolytope.lean:155; TauCeti/MeasureTheory/Measure/Lebesgue/BrunnMinkowski/Basic.lean:211,225; TauCeti/LinearAlgebra/Matrix/Determinant/Rectangular.lean:52,100. In particular, the coarea theorem requires differentiability and surjective derivative on the measurable domain; the roadmap's linear surjections satisfy both.

Overlap check: read AndersonWeakDisorder (#7759), IsotropicConvexBodies (main and #6810), MarkovDiffusionOperators (main and #6810), SelbergClassZeros (#7253), DifferentialEntropyAndEntropyPower (main and #6810), and AdvancedTauberianTheory (main). The shared differential entropy, heat-flow and EPI objects belong to DifferentialEntropyAndEntropyPower or its pinned realizations; the inverse-Hessian variance inequality belongs to MarkovDiffusionOperators and is explicitly excluded here. The other closest scopes share no owned target. Also read GaussianIsoperimetryAndClusters and Isoperimetry: the duplicated acceptance tests are R02. Additional object searches found no other owner for operator capacity or the centered/barycentric Gaussian volume inequalities. ConstructiveQuantumFieldTheory (#7674), README line 670, uses a Gaussian upper bound on even moments by pairing sums, not the convex-set correlation theorem here. No dropped supplier id, conflicting open revision, second copy, or upward supplier was found.

Prior-formalization claims were checked at their linked files: Yihan's GeometricBrascampLieb/MeasurableInequality.lean states the measurable geometric inequality; Numina's BrascampLieb/Code/MainTheorems.lean states a localized regularized Gaussian upper bound. At formal-papers commit 829bf655c57354b315b04986a4be2a6d4e7388a4, the six linked theorem ranges have the described exponents, transversality and scale loss. The roadmap's declarations do not reproduce those theorem names and binder lists.

Scope evidence: the targets are analysis, probability and convex geometry. Euclidean spaces, lower integration, matrices and Gaussian laws are already native at the pins; no remote foundational leap is required. The cited code owners are hanyi162013-Yihan, project-numina and google-deepmind, not pzorin. The Zorin-Kranich paper is refereed; even if pzorin is its author, this does not constitute unrefereed personal mathematics.

Publication evidence was read from publisher pages, the papers' front matter, arXiv journal references, and author publication records: BCCT, GAFA 17 (2008); Barthe, Inventiones Mathematicae 134 (1998); Carlen–Cordero-Erausquin, GAFA 19 (2009); Courtade–Liu, Journal of Geometric Analysis 31 (2021); Anantharam–Jog–Nair, IEEE Transactions on Information Theory 68 (2022); Bennett–Tao, [Proceedings of the London Mathematical Society 129 (2024), e12633](https://doi.org/10.1112/plms.12633); Milman, Probability Theory and Related Fields 196 (2026); Bez–Nakamura, Analysis & PDE 18 (2025); Bennett–Bez–Buschenhenke–Cowling–Flock, Duke Mathematical Journal 169 (2020); Garg–Gurvits–Oliveira–Wigderson, GAFA 28 (2018); Zhang, Analysis & PDE 11 (2018); Zorin-Kranich, Collectanea Mathematica 71 (2020). The recent Aras–Courtade–Zhang, Courtade–Wang, Milman–Nakamura–Tsuji, Ammari, Bénard–He and Bez–Gauvan–Tsuji results were checked as arXiv preprints on the established notions in those refereed works, not described as published journal results.

## Not verifiable

- Supplementary reading only: Borell's Diffusion equations and geometric inequalities and The Ehrhard inequality resolve to paywalled publications; no full-text verification was made.
- Supplementary reading only: McCann's monotone-map paper, Villani's Topics, Gardner's survey, Figalli–Maggi–Pratelli, Boué–Dupuis, Latała, and Mumford–Fogarty–Kirwan yielded no readable legal text through the source service; their results are not needed to certify the seeded locators.
- Supplementary reading only: Alesker–Dar–Milman and Barthe–Huet encountered bibliographic-service rate limits; Borell's Minkowski sums and Brownian exit times resolved to a host the service did not classify.
- The external Lean projects were read at their declarations, not rebuilt against this repository's pins.

Automatic checks set aside as false positives: the declaration-name check flags GeometricBrascampLieb.Datum.lintegral_prod_le, but README line 1056 explicitly attributes it to Yihan's external library, where the declaration exists.

## Source issues

- **Misprint** in BCCT, arXiv:math/0505065v5, at Theorem 7.13 proof, printed page 42: the source labels the final implication (h) ⇒ (b), repeating the earlier implication; it should be (i) ⇒ (b), using the simple indecomposable factors; affects nothing.

- **Misprint** in Bennett–Tao, arXiv:2306.16558v2, at Example 1.3, printed page 2: the source uses signed determinants in the continuous sharp constant; it should be absolute determinants, as B = −id gives constant 1, not −1; affects nothing.
- **Error** in Bennett–Tao, arXiv:2306.16558v2, at Example 1.3, printed page 2: the source infers equal dimensions from weights summing to one alone; it should additionally assume equal dimensions, or finite BL, since a projection ℝ² → ℝ with weight one is a counterexample; affects nothing; corrected in print at Example 1.3, Proceedings of the London Mathematical Society 129 (2024), e12633.
- **Misprint** in Bennett–Tao, arXiv:2306.16558v2, at Remark 1.8, printed page 4: the source omits composition with the inverse map in the invertible pushforward formula; it should include f composed with B⁻¹, for example (1/2)·1_[0,2] when Bx=2x and f=1_[0,1]; affects nothing; corrected in print at Remark 1.8, Proceedings of the London Mathematical Society 129 (2024), e12633, for the inverse-map composition.

Source independence: 20 target/prose passages compared with 15 sources; no distinctive prose copying found. BCCT has the largest share, 6 of 32 in-layer linked source citations. Its ten-section arrangement was compared with the twelve roadmap layers: independent. Roadmap Layer 2 combines BCCT §§2–7, while entropy, inverse, Gaussian interpolation, capacity and Kakeya branches draw on other works; the internal Needs lines justify the foundational order.

Research link: the nonlinear BL and endpoint Kakeya targets support harmonic-analysis estimates, as Bennett–Bez–Buschenhenke–Cowling–Flock (2020), Theorem 1.1 and §2, and Zhang (2018) describe. AJN (2022) connects the entropy branches to information inequalities. These links are present in the README and the cited papers.

Scope: mainstream mathematics — analysis and convex probability; BCCT, GAFA 17 (2008), Barthe, Inventiones 134 (1998), AJN, IEEE TIT 68 (2022), and Zhang, Analysis & PDE 11 (2018), verified through publication records. Recent arXiv extensions use these refereed notions; the fuller venue inventory is above.

## For the human reviewers

- none.
