Verdict: design
Name: ArithmeticTensorPrices
Base: none
Owner: none

## Scope

The roadmap joins the arithmetic of number fields that Tau Ceti already has with the geometry of placed tensors that SpectralPointsOfPlacedTensors plans. It rests on no existence hypothesis. It has four strands, each named by its mathematics:

1. **Geometry of numbers for two errors** (filed §§1–5). Inhomogeneous transference for arbitrary additive subgroups of a Euclidean space, the rank of a matrix under one small and one highly divisible error, places and heights in the normalisation n_v = [K_v : ℚ_p]/[K : ℚ], separation of a far point from small algebraic-integer points of a subspace, and a covering lemma for adelic balls with an explicit threshold.
2. **Two errors for tensors** (filed §§6–9). Tables with a row exponent and a column exponent, the two-error comparison ⪯₂ of dyadic tensors and modular prices, the two-error crossing rule as a predicate with its four lemmas, and block discounts of wire systems.
3. **Prices over valued fields** (filed §§10–12). Flexible prices for an absolute value, local prices at a width on an arbitrary set of sites, and geometric prices in ℝ². Their laws, and the values forced on simple tensors, labels, wires, matrices and diagonal tensors through elementary divisors over the valuation ring.
4. **Product-formula predicates over a number field** (filed §§13–15). The archimedean obstruction, the height inequality, samples and the product formula, all as predicates. They are proved only for tensors with all legs at one site, matrices at two sites and diagonal tensors. There is also a count of the places without a close sample.

No geometric price and no sample is constructed. No statement asserts the product formula for any tensor, and no predicate of strand 4 is asserted beyond the cases proved.

**Not a merge, not a duplicate, not a Part II.** The other open targets and designs on the board stand to this target as follows:

- DESIGN-SpectralPointsOfPlacedTensors (#36036) is a supplier. Its design (round 2, Scope and ownership) says that prices over valued and number fields belong to this target and its Part II.
- TARGET-ArithmeticTensorPricesPartII (#35957) is a consumer. It continues this target and cites its sections by number and title.
- TriangulatedGenerationAndDecompositionsDictionary and DonaldsonThomasTheoryDictionary share nothing with it.

No roadmap on main, no open roadmap pull request and no board package plans flexible, local or geometric prices, the two-error comparison, block discounts, mesh separation or transference for non-discrete subgroups (see the report). The target is not a Part II. SpectralPointsOfPlacedTensors is not merged. Its own continuation (limits, field transfer, CAT(0) extensions) is a different, unfiled roadmap. This target adds a new direction, the arithmetic one, with new objects.

**Owned here.** The statements of T1–T15 below, and the definitions they introduce:
- the dual group Γ* of an arbitrary subgroup;
- P-closeness with Gaussian-integer and small errors;
- the height of a dyadic rational;
- the soft maximum soft_w;
- arch and h₂ of a tensor over a number field;
- tables and their totals;
- ⪯₂ and modular prices;
- square terms of height C, and the two-error crossing rule;
- block discounts;
- flexible prices, block families, widths, local prices and geometric prices;
- the archimedean obstruction, the height inequality, samples and the product formula at an embedding.

**Cited, not restated.** Each entry gives the owner and what is taken from it.

- SpectralPointsOfPlacedTensors (design numbering of round 2; the filing uses its target numbering):
  - grouping, labels Δ_S(q) and wires E_ab(q): 1.1–1.2;
  - placed tensors: 1.3;
  - the restriction calculus and multiplexing: 1.4–1.5;
  - prices on a finite party set: 4.1–4.4 (filed "§4");
  - price systems: 5.1–5.3 (filed "§5");
  - wire systems and the upper price, with (R3) in 6.2 and (R10) in 6.4: 6.1–6.4 (filed "§7");
  - W of a finite point set: 8.1 (filed "(U7)");
  - the crossing tensor, square terms and the exact resolution: 9.1;
  - the four-point criterion: 9.2 (filed "§12").
- AsymptoticSpectra:
  - Strassen preorders: 1.1;
  - coordinate tensors, restriction and tensor rank: 3.1;
  - `flatRank`, and matrix rank as the only spectral point on two parties: 3.2.
- GlobalNumberFields (completed): the product formula and normalised absolute values (Layer 0), and density of K in the finite adeles (Layer 6).
- GlobalFields 3.3: the adelic Minkowski lemma and strong approximation in explicit form.
- SubspaceTheorem: absolute values above a place (0.1), the local extension formula (0.2), and the fundamental inequality (0.4).
- DiophantineApproximationAndTranscendence 2.5: the absolute Euclidean height `TauCeti.absoluteHeight2` and the degree-normalised `normAbs`. Note that Σ_v n_v·log₂|x|_v is Σ_v log₂ normAbs_v(x).
- GeometryOfNumbersAndQuadraticArithmetic:
  - dual lattices and their covolumes: 0.3;
  - the covering radius of a subgroup: 4.4.2;
  - the bound μ(L)·λ₁(L*) ≤ n: 4.4.14.
- SuccessiveMinima 0.1: Hadamard's inequality.
- EigenvalueAndSingularValueInequalities 2.3: the compression bound for determinants of minors.
- QuasiMonteCarloSparseGridsAndTractability 4.4: singular values of tensor products. It treats real Hilbert spaces; for complex matrices see Risks.
- The pinned libraries:
  - Tau Ceti `Matrix.exists_smith_normal_form_of_preValuationRing` and `ValuationSubring.exists_eq_mul_diagonal_mul`: the existence half of elementary divisors over a valuation ring. The filing says no roadmap states it, and the library already has it.
  - Tau Ceti `Matrix.isLeast_rankApproximation_frobenius_sq` (Eckart–Young–Mirsky): the Frobenius distance to matrices of bounded rank. It replaces the filing's "consequence of SpectralSteepestDescent §2.1".
  - Mathlib `NumberField.mixedEmbedding.exists_ne_zero_mem_ideal_lt` with `minkowskiBound` and `convexBodyLT_volume`: T3(c) with a strict box. The closed box follows by a limit.
  - Mathlib `MeasureTheory.exists_pair_mem_lattice_not_disjoint_vadd` (Blichfeldt).
  - Tau Ceti `AddSubgroup.dense_iff_forall_dual_eq_zero` and `AddSubgroup.exists_dual_ne_zero_of_isClosed`: the qualitative form of T1.
  - Mathlib `LinearMap.BilinForm.dualSubmodule`: Γ* for any subgroup Γ.
  - Mathlib `differentIdeal`, `FractionalIdeal.dual` and `Submodule.traceDual`.
  - Mathlib `AbsoluteValue`, `AbsoluteValue.trivial` and `IsNonarchimedean`.

**Not suppliers, although the filing lists them.** No section of this target uses these, so they stay out of the supplier contract:
- Minkowski's second theorem (SuccessiveMinima 2.1 and Layer 3; RiemannHypothesisForDirichletLFunctions/AdelicHeightsAndSuccessiveMinima 3.1);
- Mahler's criterion (ProbabilisticAndMetricNumberTheory §4.9b);
- SpectralSteepestDescent §2.1.

**Out of scope.** Everything in the filing's "Not in this roadmap" list belongs to ArithmeticTensorPricesPartII (#35957):
- triangle grids;
- the multiplicity obstruction;
- transitivity and duality of ⪯₂;
- the crossing rule against modular prices on four sites;
- block discounts on more than two points;
- tree decompositions;
- convexity and translation invariance of geometric prices;
- implications among the predicates;
- residue prices;
- field change;
- dual-test prices;
- point counts of adelic balls.

Also out of scope:
- every existence claim of the source collection (ACT Theorem A.1 as a whole, ACT Lemma A.6, the conditional theorems of ATG Sections 6–16);
- the later manuscript "Simultaneous adelic comparison and arithmetic tensor geometry" (December 14, 2026 edition), whose Theorem 1.3 claims a simultaneous comparison for every integral tensor.

### Corrections the design must apply

1. **Generality of strand 4: prices of the trivial absolute value on any set of sites.** The filing states T13–T15 for geometric prices, which live on ℝ² with W the first intrinsic volume and are homogeneous. The predicates and their proofs use none of this. Define the archimedean obstruction and the height inequality for a flexible price for the trivial absolute value of K on any set of sites X. Define samples of a local price H at width W on X as local prices P for u on the same (X, W) with P ≤ H on u-integral tensors.

   The proved cases then hold for every local price for the trivial absolute value at every width W:
   - (a) one site;
   - (b) matrices at two sites a ≠ b, with bound (1/2)·log₂ r. For W({a, b}) > 0 the rate argument of the filing applies. For W({a, b}) = 0 the cheaper Z is 0, and the bound is h₂(M) ≥ (1/2)·log₂ r.
   - (c) diagonal tensors on a finite S containing two sites a, b with W(S) = W({a, b}). In ℝ² this says exactly that S lies on the segment [a, b], which is the filed collinear case.

   T14(b) holds for diagonal tensors on any S and any W ≥ 0. At width 0 the arithmetic–geometric mean step becomes max ≥ mean.

   Geometric prices stay as the special case, with the extra law T11(e), so ArithmeticTensorPricesPartII's citations remain valid. The reason is not only generality. The proved cases then have instances that exist: on two sites at distance g, g·log₂ rank is a local price for the trivial absolute value. Geometric prices are not known to exist (see Risks).
2. **T11(e) in general form.** For a local price for the trivial absolute value on a pseudometric space (X, d) at a width W with W({a, b}) = d(a, b), the prices on finite S ⊆ X form a price system on X (SpectralPointsOfPlacedTensors 5.1) with shared-bit price W. The geometric case is X = ℝ² with W = V₁.
3. **T12(a).** Pin the Tau Ceti diagonalisation above. Prove here only three things: rectangular matrices (by padding), the ordering of the v(d_i), and the perturbation clause (at most rank Z of the d_i exceed ε).
4. **T7.** That log₂ of the flattening rank across A is a modular price is a theorem (ATG Lemma 5.2, last clause), not a Check. State it as T7(c). The height bound's necessity, through the rank-one matrix of T2(e), stays a Check.
5. **Checks that are experiments.** Several filed Checks are random-sample counts: 3,000 instances in §2, and 45,000 matrices and 3,000 tensors in §14. These are not acceptance tests. Replace each by a computed instance (the filed worked examples are fine) or drop it.
6. **Numbering.** ArithmeticTensorPricesPartII cites §§1–4 and 6–15 of this target by filed number and title. The design must keep a filed-to-design correspondence table, in plan.json or the README, as SpectralPointsOfPlacedTensors did. It must also translate the filing's SpectralPointsOfPlacedTensors citations to that design's numbering, as listed above.

## Final targets

T1–T15 are the filed sections §1–§15. "Proved here" means that the filed route is a complete outline from the cited owners. The design must check each route and constant.

**T1. Inhomogeneous transference for subgroups** (filed §1; proved here). Let E be a real inner product space of dimension n ≥ 1, Γ ⊆ E any additive subgroup, Γ* = {y : ⟨y, z⟩ ∈ ℤ for all z ∈ Γ}, x ∈ E and H > 0.
- (a) Suppose ⟨y, x⟩ lies within 1/8 of ℤ for every y ∈ Γ* with ‖y‖ ≤ H. Then some z ∈ Γ has ‖x − z‖ ≤ n²/H.
- (b) The same holds in ℝ^ι with sup norms on both sides and constant |ι|².
- (c) Ellipsoid form, for a linear surjection A : U → F from a Euclidean space U onto a real space F of dimension m ≥ 1, and a subgroup Γ ⊆ F. Suppose f(x) is within 1/8 of ℤ for every linear form f on F that is integral on Γ with ‖f ∘ A‖ ≤ H. Then x − z = A(u) for some z ∈ Γ and some u with ‖u‖ ≤ m²/H.
- (d) Gaussian form, for a complex ι × κ matrix X, a vector y ∈ ℂ^ι, B, ε > 0 and C ≥ 4|ι|². Suppose Σ_i p_i·y_i = 0 for every p ∈ ℤ[i]^ι with ε|p_i| ≤ C for all i and B·|Σ_i p_i·X_ij| ≤ C for all j. Then some z ∈ ℂ^κ with all |z_j| ≤ B has every y_i − (Xz)_i within ε of ℤ[i].

Neither discreteness nor spanning of Γ is assumed. Check: letting H → ∞ in (a), x lies in the closure of Γ when ⟨y, x⟩ ∈ ℤ for every y ∈ Γ*. When Γ* = 0 this is the "if" direction of Tau Ceti's `AddSubgroup.dense_iff_forall_dual_eq_zero`.

**T2. Rank under a small and a divisible error** (filed §2; ATG Theorem 2.1 is (c) for p = 2). Let p ≥ 2, N ≥ 1, b ≥ 0 and q ≥ 1 be integers. Write I_N = Z + G + E with Z ∈ p^(−b)·M_N(ℤ), G ∈ p^q·M_N(ℤ) and E real. Let R be the rank of Z, or of any matrix containing Z as a submatrix.
- (a) If ε₁ = Σ_(i,j) |E_ij| < 1, then R ≥ (qN − ε₁·log_p e)/(q + b).
- (b) If ‖E‖_F² ≤ ε²N with 0 ≤ ε < 1, then R ≥ (1 − ε²)N·(q − log_p(1 + ε/√(1 − ε²)))/(q + b).
- (c) The same bound holds for the flattening ranks across every cut of a product Y of labels written as Z + G + E entrywise with ‖E‖_F ≤ ε‖Y‖_F. Here N is the flattening rank of Y.
- (d) Sharpness: the block-diagonal example with m × m blocks (p^(q(i − j))).
- (e) The exponent b is needed: the rank-one matrix (p^(c(i − j))).

**T3. Places in the normalisation n_v** (filed §3). Let K be a number field.
- (a) Σ_v n_v·log₂|x|_v = 0 on K^×. h₂(T) = arch(T) + Σ over finite v of n_v·log₂ max_x |T_x|_v is log₂ of `TauCeti.absoluteHeight2` of the entries, and it is ≥ 0. arch(T) ≥ 0 for integral T.
- (b) These sums are unchanged under finite extension. So an algebraic number bounded by 2^(b_v) at every place, with Σ n_v·b_v < 0, is 0.
- (c) Suppose Σ_v n_v·R_v ≥ log₂((2/π)^(r₂)·|d_K|^(1/2))/[K : ℚ], with 2^(R_v) a value of |·|_v at finite v and R_v = 0 for almost all v. Then some a ∈ K^× has |a|_v ≤ 2^(R_v) for all v.
- (d) Strong approximation with integrality outside a finite set of finite places.
- (e) The ideal 𝔟_A = {c ∈ O_K : cA ⊆ O_K} of a finite tuple A satisfies log₂ N(𝔟_A) = [K : ℚ]·Σ over finite v of n_v·log₂ max(1, max_(a ∈ A) |a|_v), and N(𝔟_A) ∈ 𝔟_A.

Status: (a), (b) and (d) are the owners' results read in this normalisation. (c) is Mathlib's `exists_ne_zero_mem_ideal_lt` read through places, plus a limit. (e) is proved here. ATG Section 16.2 locates the forms.

**T4. Mesh separation** (filed §4; proved here; a dual form of the trace argument of ATG Section 16). Let I be finite and nonempty, S ⊆ T ⊆ ℂ^I complex subspaces, Y ∈ ℝ^I, D and Q positive integers, and H > 0, B ≥ 0 with |I|·H·B < D. Suppose no z ∈ S ∩ ℤ^I and d ∈ T ∩ ℤ^I satisfy |Y_i − z_i/D − Q·d_i| ≤ |I|²/H for all i. Then there are:
- g ∈ ℝ^I with all |g_i| ≤ QH and g·Y ≠ 0;
- f ∈ ℤ^I agreeing with g on T ∩ ℤ^I, such that f·x = 0 for every vector x of algebraic integers with all conjugates in S and of absolute value at most B.

For T = ℂ^I and Y ∈ ℤ^I, f = g.

**T5. Covering by adelic balls** (filed §5; ATG Lemma 16.3, there with Banaszczyk's constant). Let K have degree r. Take balls B_v = {y : |y − c_v|_v ≤ 2^(ρ_v)}, with radii in the value group at finite v and B_v = O_(K_v) for almost all finite v. If Σ_v n_v·ρ_v ≥ log₂(r·|d_K|^(1/r)), some element of K lies in every B_v. The route uses GeometryOfNumbersAndQuadraticArithmetic 4.4.14, the different ideal and trace duality. Check: for K = ℚ the statement says that an interval of half-length m meets every class modulo m.

**T6. Tables with two exponents** (filed §6; proved here).
- (a) Tables are closed under tensor products, with exponents adding and totals multiplying, and hence under k-th powers.
- (b) Trimming: if |R| ≤ 2^b, the total is P-close to the sum of the entries with a_i ≤ P + b and d_j ≤ P.
- (c) Affine bounds UP(z_ij) ≤ c + α·a_i + β·d_j pass to k-th powers, by (R3) of SpectralPointsOfPlacedTensors 6.2.

**T7. The two-error comparison and modular prices** (filed §7; ATG Definition 5.1 and Lemma 5.2).
- (a) X ⪯₂ Y: for every ε > 0 and every integer c ≥ 1 there is C such that, for all large n, X^⊗n is (cn)-close to a sum of at most 2^(εn) restrictions of Y^⊗n by dyadic matrices of height at most Cn.
- (b) A modular price on J (|J| ≥ 2) is a price on J over ℚ (SpectralPointsOfPlacedTensors 4.1) that is monotone for ⪯₂ on nonzero 0/1 tensors.
- (c) For every nonempty proper A ⊂ J, log₂ of the flattening rank across A is a modular price (correction 4).

**T8. The two-error crossing rule** (filed §8; proved here). The rule is a predicate on the crossing tensors X_w of SpectralPointsOfPlacedTensors 9.1: for all A ≥ 0 and D ≥ 1 there is C such that, for all large w, X_w is (Aw)-close to a sum of at most 2^⌊w/D⌋ terms of height C and load at most w. Four lemmas:
- (a) with unbounded heights, one term suffices;
- (b) X_w is one square term of doubled load;
- (c) exact rational resolutions with heights 2^(C₀w) imply the rule with C = 3C₀ + A;
- (d) load slack (1 + δ)w may be removed.

Check: the case D = 1 is the exact resolution of SpectralPointsOfPlacedTensors 9.1.

**T9. Block discounts** (filed §9; proved here; (b) is the block form of the matrix case of ATG Theorem 2.1).
- The definition: a fixed alphabet Λ with |Λ| ≤ 2^(η|H|), priced letters with π_λ ≥ UP(z_λ), and for every k a set of words below (cost(W) − δ)·k|H| whose sum is (pk|H|)-close to the power of the wire system tensor.
- (a) Trivial discounts exist for δ ≤ 0.
- (b) On two sites at distance ℓ > 0 there is none for δ > 0, p > log₂ N_W and η < δ/ℓ.
- (c) The table criterion.

**T10. Flexible, local and geometric prices** (filed §10; ACT Section A1 and Theorem A.1(1)–(2) for the definitions).
- (a) A flexible price for a nonarchimedean absolute value v on a field K, on a set of sites X, is a function into ℝ ∪ {−∞}. It is −∞ exactly at 0, additive under ⊗, satisfies F(cT) = log₂ v(c) + F(T), and does not increase under restriction by matrices over O_v.
- (b) A width on X is a function W on finite subsets, ≥ 0 and 0 on singletons. A local price at width W has the exact direct-sum law soft_(W(S)) on block families on S.
- (c) A geometric price over K is a local price for the trivial absolute value on ℝ² at W = V₁ (SpectralPointsOfPlacedTensors 8.1) that is positively homogeneous under dilation.

Check: log₂ max_x v(T_x) is a local price at width 0, and at no width that is positive on some pair.

**T11. Laws** (filed §11; ACT Theorem A.1(1)–(2) and the values after it).
- (a) Simple tensors and one-site tensors take the value given by their largest entries.
- (b) The sum bound by soft_(W(S)).
- (c) F(Δ_S(q)) = W(S)·log₂ q and F(E_ab(q)) = W({a, b})·log₂ q.
- (d) Moving a leg of dimension q from a to b raises F by at most W({a, b})·log₂ q.
- (e) A local price for the trivial absolute value satisfies 0 ≤ F(T) ≤ W(S)·log₂ R(T) for every nonzero T with legs at sites of S, R(T) being the tensor rank. Where W of pairs is a pseudometric, it restricts to a price system with shared-bit price W (correction 2). For geometric prices this is the price system on ℝ² with Euclidean wire pseudometric.

**T12. Forced values** (filed §12).
- (a) Elementary divisors of a matrix over K with respect to O_v (Tau Ceti for existence), and the perturbation clause.
- (b) For a local price at width W, a matrix at two sites has F(M) = soft_g(log₂ v(d₁), …, log₂ v(d_r)) with g = W({a, b}). A diagonal tensor on S has F = soft_(W(S)) of the log₂ v(c_j).
- (c) For the trivial absolute value these are g·log₂ rank M and W(S)·log₂ q.

Checks: for v = |·|₃^0.7, diag(1, 3) at distance 1 has value log₂(1 + 3^(−0.7)) ≈ 0.549. The value log₂(1 + p^(−mt)) of diag(1, p^m) at |·|_p^t is ACT's example after Theorem A.1.

**T13. The archimedean obstruction and the height inequality** (filed §13, in the generality of correction 1; proved here). Both are predicates on a flexible price H for the trivial absolute value of a number field K. Both hold at all rates, for every local price for the trivial absolute value at every width, on:
- nonzero integral tensors with all legs at one site;
- nonzero integral matrices of rank r at two sites a ≠ b. The height inequality holds in the form Σ_(v ∈ s) n_v·a_v + arch(T) ≥ (1/2)·log₂ r.
- diagonal tensors with q nonzero integral c_j on S with W(S) = W({a, b}) for two sites a, b ∈ S, with (1/2)·log₂ q.

Check: M = ((5, 2), (2, 1)), whose tensor powers have one exponentially small singular value, still satisfies (b). ACT Lemma A.6 states an estimate of the same kind for the functional it claims; it is not used.

**T14. Samples and the product formula** (filed §14, in the generality of correction 1; proved here). Definitions:
- a sample of H at (ι, t, v), for an embedding ι : K → A and t > 0;
- the product formula at ι.

Results:
- (a) The raw cost H(T) + t·log₂ max_x |T_x|_v is a flexible price for |·|_v^t, at most H on integral tensors, and not a sample.
- (b) For every choice of samples, the sum in the product formula is ≥ 0 for one-site tensors.
- (b), continued: the sum is ≥ (t/2)·log₂ r for integral matrices of rank r at two sites.
- (b), continued: the sum is ≥ (t/2)·log₂ q for diagonal tensors with q nonzero integral c_j on any finite S with at least two sites.

Check: I_r attains the bound. ACT Theorem A.1(3) is the averaged form for the functionals it claims; it is not used.

**T15. Places without a close sample** (filed §15; proved here; the formal library has the finiteness without a count). Let T be nonzero and integral, and suppose that for every finite set s of finite places there are samples making the product-formula sum ≥ 0. Then at most [K : ℚ]·t·arch(T)/ε finite places have no sample P with P(ιT) ≥ H(ιT) − ε. Check: K = ℚ, T = 30 and t = ε = 1 give the places 3 and 5, and the count bound is log₂ 30 ≈ 4.91.

## Suppliers

Everything below is on main, except SpectralPointsOfPlacedTensors, which is a submitted design on the board (#36036) and must precede this roadmap in the merge order. Neither is in `merge-order/ORDER.txt` yet.

- SpectralPointsOfPlacedTensors: 1.1–1.5, 4.1–4.4, 5.1–5.3, 6.1–6.4, 8.1, 9.1–9.2.
- AsymptoticSpectra: 1.1, 3.1, 3.2.
- GlobalNumberFields (completed): Layer 0, Layer 6.
- GlobalFields: 3.3.
- SubspaceTheorem: 0.1, 0.2, 0.4.
- DiophantineApproximationAndTranscendence: 2.5.
- GeometryOfNumbersAndQuadraticArithmetic: 0.3, 4.4 (4.4.2, 4.4.14).
- SuccessiveMinima: 0.1.
- EigenvalueAndSingularValueInequalities: 2.3.
- QuasiMonteCarloSparseGridsAndTractability: 4.4.
- Mathlib and Tau Ceti: as listed under Scope. The carriers are:
  - `TauCeti.CoordTensor` and `TauCeti.CoordTensor.tensorRank`;
  - Mathlib `NumberField.InfinitePlace` and `NumberField.FinitePlace`, with SubspaceTheorem 0.1's `AbsoluteValue.LiesOver` for places above a place;
  - `TauCeti.absoluteHeight2`;
  - `ValuationSubring` and `PreValuationRing`;
  - `WithBot ℝ` or `EReal` for values in ℝ ∪ {−∞}. The formal library uses `WithBot ℝ`.

## Consumers

- **ArithmeticTensorPricesPartII** (open target #35957). It cites §§1–4, 6–11 and 13–15 by number and title, uses geometric prices on ℝ², and takes the natural-rate form of T13.
- Roadmaps that could cite results here:
  - GeometryOfNumbersAndQuadraticArithmetic 4.4: T1 for subgroups, and T5;
  - DiophantineApproximationAndTranscendence 0.4: T1 as a quantitative Kronecker theorem; and Layer 3: T4;
  - GlobalFields 3.3: T3(c) and T5 with explicit constants;
  - AsymptoticSpectra 1.2 and 3.2: T7;
  - SubspaceTheorem 0.4: the matrix cases of T13–T14 are Liouville's inequality for a minor.
- The unfiled continuation of SpectralPointsOfPlacedTensors may use T10–T12.

## Sources

Recorded in `packages/ArithmeticTensorPrices/sources.toml`:

- **ATG.** OpenAI, *Arithmetic tensor geometry*, December 11, 2026 edition. Repository openai/math, Apache-2.0; author-page, certified; unrefereed. Locators:
  - Theorem 2.1 (p. 6) for T2(c);
  - Definition 5.1 and Lemma 5.2 (p. 12) for T7;
  - the example after Theorem 6.1 (p. 19) for T2(e);
  - Section 16.2 and Lemma 16.3 (pp. 78–79) for T3 and T5;
  - the trace argument of Section 16 for T4.
- **ACT.** OpenAI, *Adelic comparison for tensors and Hodge filtrations*, December 11, 2026 edition. Same repository; author-page, certified; unrefereed. Locators:
  - Section A1 (pp. 5–6) for T10;
  - Theorem A.1 (1)–(3) and the values after it (pp. 6–7) for T10–T12 and T14;
  - Lemma A.6 (p. 12), as context for T13.
- **OAI26lib.** The formal library of the same repository: folders lean/OAI/NumberTheory/Transcendence/Arith, …/Tensor/Robust, …/Tensor/Dual, …/Tensor/Diagonal, lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price and lean/OAI/NumberTheory/ABC/Cost. It is machine-written and consulted for definitions and routes only. The fetched file, Price/Defs.lean, confirms that the library's prices are defined on an arbitrary site type with an arbitrary width, as T10 is.
- **Ban93.** Banaszczyk, Math. Ann. 296 (1993), equation (2.2), p. 632. Uncertified (paywalled), background only.
- **Weil1974.** Weil, *Basic Number Theory*, Chapter IV, §2. Uncertified (paywalled), background only.
- **Cassels1967.** Cassels, "Global fields" (Cassels–Fröhlich), §§13–15. Uncertified (paywalled), background only.
- **T1.** No classical source for the quantitative statement was located (see Risks). Nothing is requested: the route is complete. The design either cites a source it finds or marks T1 "proved here".
- **T12(a).** The existence of elementary divisors over a valuation ring needs no source: the library has it.

No text is missing, and `needs-references.toml` was not written.

## Risks

- **Geometric prices may not exist.** By T11(e), a geometric price over K gives, on the corners of a unit square, a spectral point over K whose wire pseudometric is a multiple of the Euclidean one. By SpectralPointsOfPlacedTensors 9.2 (its Check "A Euclidean obstruction"), this rules out cheap resolutions of the crossing tensor over K, an open question. Only ACT Theorem A.1, unrefereed and excluded, claims a construction. So every statement quantified over geometric prices may be vacuous. Correction 1 moves the results of strand 4 to a class with known members. The acceptance test (`Suggested.lean`) should state at least one headline on such members, for instance T13(b) or T14(b) for local prices of the trivial absolute value, and T7(c). It must not consist only of statements about geometric prices.
- **The supplier is not merged.** SpectralPointsOfPlacedTensors is a design in review. Renumbering there changes the citations above. The design job should read the then-current README and plan.json and use its consumer record.
- **Unrefereed sources.** Every statement here is elementary with a full route, but the constants come from unrefereed work and the design must check them. The constants are: 1/8 and n² in T1; T2(b); the threshold of T5; C = 3C₀ + A in T8(c); the bound for p > log₂ N_W in T9(b). The parts checked during triage are T2(a)/(b) and the T2 worked example, T3(c) against Mathlib's Minkowski bound, the Checks of T4, T6, T12 and T15, T8(c), and T14(b) at every width.
- **Small foundations without an owner**, to be proved locally:
  - singular values of the Kronecker product of complex matrices (QuasiMonteCarloSparseGridsAndTractability 4.4 treats real Hilbert spaces; the singular value decomposition gives it directly);
  - the law-of-large-numbers count of products of singular values in T13 (Chebyshev, with Mathlib's variance bounds, suffices).

  Neither is far above the library.
- **Two normalisations of absolute values.** The filing's n_v·log₂|·|_v is GlobalNumberFields' normalised absolute value raised to the power 1/[K : ℚ], which is DiophantineApproximationAndTranscendence 2.5's `normAbs`. The design must fix one adapter and not define a third.
