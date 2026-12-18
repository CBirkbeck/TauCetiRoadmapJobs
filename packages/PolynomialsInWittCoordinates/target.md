Verdict: design
Name: PolynomialsInWittCoordinates
Base: none
Owner: none

# Polynomials in Witt coordinates: weighted coordinate rings of products of truncated Witt groups, translation and its coefficient operators, invariant derivations and their p-th powers, the Artin–Hasse exponential and its residue sequences, group-like families with their factorisation and lifts, and duality data

Filed as board issue #37130, in two layers of five sections (§§1–5). PolynomialsInWittCoordinatesPartII (board issue #37131, filed §§6–11) continues it: elimination into ideals of derivatives and a zero estimate on integer boxes.

**Why `design`.** The target is a new body of algebra. It is not a continuation of any roadmap on main or in an open pull request, so it is not a Part II. It is the base of its own family. The objects are:

- the ring R(dep) of polynomials in the coordinates of a product of truncated Witt groups ∏_l W_dep(l), graded by real weights and by digit degrees;
- the coefficient operators D_I of the comultiplication, translations τ_y and vanishing subspaces V_y(ω, θ);
- the invariant derivations ∇_β and the identity ∇_(l,j)^p = ∇_(l,j+1);
- the Frobenius image Φ, twists between depths, and ideals of derivatives J_c(Q);
- truncated Artin–Hasse products and their residue ("exponential") sequences, and point elements e_c(z);
- group-like families, the factorisation of group-like polynomials into truncated Artin–Hasse factors, and lifts;
- duality data that present (P_<N)* as a quotient of R(dep) for N ≤ p, with point elements acting as translations.

**Not planned elsewhere.** No roadmap on main, at an open pull-request head or in a board package plans these objects (searches in the report). The nearest material is all supplier or comparison material, and the brief imports it by name (G1):

- Tau Ceti's coordinate Hopf algebra of W_n, over every commutative ring;
- Tau Ceti's Hopf translations, invariant derivations and group-like elements;
- Tau Ceti's multivariate Hasse derivatives (the case of depth 1);
- Artin–Hasse integrality, PadicDifferentialEquationsAndRigidCohomology §RD.1.63.

**Not a merge.** Thirteen open targets cite this one. None plans its objects again; each cites filed sections by number:

- PolynomialsInWittCoordinatesPartII (#37131);
- RankDimensionComparisonAndPrimeVanishing and its Parts II and III (#37238–#37240);
- EffectiveAbcInequalities (#37249);
- PrimeVanishingOverNumberFields and its Part II (#37351, #37352);
- EffectiveRothRidoutAndSubspaceTheorems and its Part II (#37355, #37356);
- EffectiveMordellAndSiegelForPlaneCurves (#37422).

They are consumers. PolynomialsInWittCoordinatesPartII is a separately filed continuation with its own triage.

## Numbering used in this brief

W1–W5 are the filed §§1–5. The consumers cite the filed numbers, down to the letter: §1(c), §1(g), §2(b), §2(e), §4, §4(e), §5. So inside each W-section the design keeps the filed lettering (a), (b), …. If it renumbers, it records a filed→design table in its report and in the README's Conventions. New statements added by this triage carry primed letters, for instance W3(a′). The filed letters are then left unchanged.

G1–G8 are the decisions of this triage (below). The design must follow them or argue against them in its report.

## Scope

This roadmap owns:

- R(dep) = K[X_β : β ∈ Γ(dep)] over a commutative ring K, with:
  - the weights p^(j+1−dep(l)), ω-weights w_ω, reversed weights w′_ω, height ht, digit degrees d and reversed digit degrees d^rev;
  - the subspaces span{X^a : a ∈ C} and P_<N;
  - evaluation at points z = (z_l) with z_l ∈ W(S), and the integer points ⟨y⟩ (y ∈ ℤ^ι);
- the comultiplication Δ(P) = P(X ⊕ Y) as the Hopf structure of ∏_l W_dep(l), the coefficient operators D_I, the translations τ_y and the vanishing subspaces V_y(ω, θ), with the isobaric, expansion, digit-degree, Leibniz, composition and product laws (W1);
- the invariant derivations ∇_β and their p-th powers, the Frobenius image Φ, twists tw between depths, and the ideals of derivatives J_c(Q) (W2);
- the Artin–Hasse exponential on p-typical Witt vectors as a homomorphism over every ℤ_(p)-algebra (G3), and the truncated products χ_n;
- exponential sequences: the defining predicate, existence from the Artin–Hasse residues, and non-uniqueness;
- point elements e_c(z) (W3);
- group-like families and group-like polynomials, their digit-degree grading, the factorisation into truncated Artin–Hasse factors, and lifts (W4);
- annihilators Ann_N and duality data, with the existence theorem and its form with lifts (W5).

It does not own:

- Witt vectors, truncated Witt vectors, ghost components, Frobenius, Verschiebung, Teichmüller vectors, Witt structure polynomials (Mathlib);
- the coordinate Hopf algebra of W_n, its Frobenius endomorphisms and finite Witt groups (Tau Ceti `TauCeti.WittGroup`);
- Hopf translations, invariant derivations and group-like elements of a bialgebra (Tau Ceti, Mathlib);
- multivariate Hasse derivatives and the weighted index (Tau Ceti; DiophantineApproximationAndTranscendence §1.2);
- big Witt vectors and their power-series comparison (Tau Ceti; QWittVectors §§1.4a, 1.5, 1.10);
- integrality of the Artin–Hasse series (PadicDifferentialEquationsAndRigidCohomology §RD.1.63).

It also does not own:

- elimination and the zero estimate on integer boxes, which belong to PolynomialsInWittCoordinatesPartII;
- atoms and words in them, cell geometries, comparison data and the prime vanishing criterion, which belong to RankDimensionComparisonAndPrimeVanishing and its parts.

It states no published theorem of arithmetic.

## Decisions of this triage

**G1. Carriers: the Hopf algebra of ∏_l W_dep(l) is Tau Ceti's; do not define a second one.** The filed text treats FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.4 as "comparison only, over a perfect field". That is out of date. Its carrier is in pinned Tau Ceti over every commutative ring:

- `TauCeti.WittGroup.comul`, `TauCeti.WittGroup.coordinateHopfAlgebra` and `TauCeti.WittGroup.pointsMulEquiv` (one variable of depth n, X_i ↦ S_i(X ⊗ 1, 1 ⊗ X));
- `TruncatedWittVector.algHomEquiv`: algebra maps out of K[X_0, …, X_(n−1)] are the same as truncated Witt vectors. This is evaluation at points and the first clause of W1(b).

The design builds R(dep) and Δ as the coordinate Hopf algebra of the finite product ∏_l W_dep(l). It uses the tensor product over ι of these Hopf algebras (Tau Ceti `TauCeti.Bialgebra.TensorProduct.includeLeft` and `includeRight` in Algebra/Bialgebra/TensorProduct.lean, and `TauCeti.AffineGroup.Product.pointsMulEquiv` in Algebra/AlgebraicGroup/Product.lean), or proves in one lemma that its Δ is that comultiplication. The other objects are then identified with existing Tau Ceti and Mathlib declarations; they are not redefined:

- D_I is (id ⊗ coefficient of Y^I) ∘ Δ.
- τ_y, for a point y over K, is `TauCeti.HopfAlgebra.rightTranslationAlgHom` at the K-point of y. Its convolution formula x ↦ Σ x₍₁₎ y(x₍₂₎) is P ↦ P(X ⊕ y) = P(y ⊕ X).
- ∇_β is `TauCeti.Bialgebra.leftInvariantDerivation` of the tangent vector "∂/∂X_β at 0". Its invariance is `TauCeti.Bialgebra.comul_leftInvariantDerivation`.
- A group-like polynomial over A is an `IsGroupLikeElem` (Mathlib) of the base change of R(dep) to A.
- The second clause of W4(c), ∇_β(T) = T_(ε_β)·T, is `TauCeti.Bialgebra.leftInvariantDerivation_apply_of_isGroupLikeElem`.
- The Frobenius twist of W2 is built from `TauCeti.WittGroup.iterateFrobenius` (X_i ↦ X_i^(p^m)) and the coordinate inclusion for truncation.

**G2. Isobaric law in library form.** State W1(a) on Mathlib's Witt structure polynomials. Give the variable (s, i) the weight p^i. If Φ ∈ ℤ[X_s : s ∈ σ] is homogeneous of degree m, then `wittStructureInt Φ n` is weighted homogeneous (`MvPolynomial.IsWeightedHomogeneous`) of weight m·p^n.

The filed bounds follow: weights in [p^n, deg Φ·p^n] when Φ has no constant term, and at most deg Φ·p^n in general. So does the shape of the addition polynomials S_n. The route is the filed one, through ghost components.

**G3. The Artin–Hasse exponential is a target in its general form.** For every ℤ_(p)-algebra A, ξ ↦ AH(ξ, t) = ∏_(k≥0) E_p(ξ_k t^(p^k)) is a homomorphism from (W(A), ⊕) to the constant-one units of A[[t]], natural in A. This is W3(a′).

The filed §3(a) is its reduction modulo p and t^(p^n): the residues c_m of the coefficients of E_p form an exponential sequence. The coefficients b_m are rational and lie in ℤ_p (§RD.1.63), so they lie in ℤ_(p).

The filed route is a proof of W3(a′) before reduction, using logarithmic derivatives, ghost components and uniqueness over a torsion-free universal ring; it can be kept. A second route the design may weigh:

- AH(ξ, t) is the image, under the power-series comparison (QWittVectors §1.4a, Tau Ceti `TauCeti.BigWitt.truncatedPowerSeriesEquiv`), of the big Witt vector whose prime-to-p decomposition (QWittVectors §1.10) is (ξ, 0, 0, …).
- Its ghost components are w_m(ξ) at p^m and 0 elsewhere.

Tau Ceti's logarithmic-derivative lemma for Euler products, `TauCeti.BigWitt.X_pow_dvd_X_mul_derivative_prodOneSubCMulXPow_add_mul`, is the same uniqueness argument the filed route uses in its step 3.

**G4. Hypotheses at their natural generality.** The filed routes support the following weakenings:

- W2(c): A any commutative ring with p·1 = 0. The filed text has an algebra over a field of characteristic p.
- W2(d): K any commutative ring. Filed: a field.
- W2(e): every commutative ring. In the last clause, any ring with p·1 = 0. Filed: a field.
- W2(f): K any commutative ring with p·1 = 0. Filed: a field of characteristic p.
- W4(c): A any commutative algebra over a commutative ring K.
- W4(d): A any commutative ring with p·1 = 0, with the spans A_w taken over 𝔽_p, which also gives the K-spans for any field K of characteristic p over which A is an algebra. Filed: a K-algebra for a field K of characteristic p.

W4(b) needs K infinite, since a family is group-like on K-points only. W4(e) keeps the source's infinite field.

**G5. The duality theorem over every field of characteristic p.** The filed route of §5 says the infinite field enters only through W4(b) in step 1. For the family D_I on P_<N, commutativity and the group-like identity T(X ⊕ Y) = T(X)T(Y) are the composition law W1(f), coefficient by coefficient. So W5(a) and W5(b) are targets over every field of characteristic p. The source's form (AH/ExistsDep.lean), for infinite fields, is a corollary. W5(c), the form with lifts, keeps the infinite field of W4(e).

**G6. W4(e) needs an outline.** The filed text gives the existence of lifts status T3, with no route. RankDimensionComparisonAndPrimeVanishingPartII and Part III use it, through the last clause of W5. The design must outline the source's construction to status T2, and say where the difficulty lies, clause by clause. The filed text already names clauses (2) and (3). The construction has two steps:

1. Apply W4(b) and W4(d) to t on the variables Γ(dep), with depths j(β) + 1.
2. Form a second group-like polynomial in R(dep) from the factors of indices s₀ + k (k ≤ j(β)), factor it, and send X_β to the factor of index dep(l(β)) − 1 − j(β).

The design names the source file for each step.

**G7. Names.** Several filed words already carry other meanings in the tree. The Lean names and the README should avoid them:

- "Exponential sequence" names 0 → ℤ → 𝒪 → 𝒪^× → 0 in some 60 places on main. Prefer "Artin–Hasse residue sequence" or "multiplicative truncation sequence".
- "Witt lift" means a lift of a ring or scheme over W(k) in some 30 places. ⟨y⟩ is the Witt vector of an integer; call it "integer point" or "Witt vector of y".
- "Lift" for the tuple (s₀, t, e, ϱ, ν) is better "lift datum".
- "Frobenius image" has about 30 unrelated uses. Φ also clashes with the Φ of Mathlib's Witt structure polynomials.

None of the source's machine-made identifiers may be reused (Sources).

**G8. Depth-1 comparisons are Checks against Tau Ceti.** In depth 1:

- D_I is Tau Ceti `MvPolynomial.hasseDeriv I`.
- W1(c) is `MvPolynomial.eval_add_eq_finsum_hasseDeriv`, and the Leibniz rule of W1(f) is `MvPolynomial.hasseDeriv_mul`.
- P ∈ V_⟨y⟩(1, θ) exactly when the weighted index (`MvPolynomial.weightedIndex`, weights 1) of P at the image of y in K exceeds θ.

These are stated as Checks with these names (DiophantineApproximationAndTranscendence §1.2 already cites them).

## Final targets

Throughout:

- p is a prime, ι a finite set, and dep : ι → ℕ.
- Γ(dep) = {(l, j) : l ∈ ι, j < dep(l)}; for β = (l, j), l(β) = l and j(β) = j.
- K is a commutative ring unless a target says otherwise.
- Exponent vectors are a : Γ(dep) → ℕ, ε_β is a unit vector, and the order on vectors is componentwise.
- Notation is that of the Scope; ω : ι → ℝ is a weight vector, 1 the constant vector, 1_T the indicator of T ⊆ ι.
- span{X^a : a ∈ C} is Mathlib's `MvPolynomial.restrictSupport` of C.
- "ω-weight ≤ γ" (or <, ≥, >) means: for all monomials. Homogeneous means all monomials have one weight; 0 is homogeneous of every weight.
- P_<N = span{X^a : w_1(a) < N}.
- Points over a K-algebra S are families z = (z_l) with z_l ∈ W(S), added with ⊕ variable by variable. P(z) is evaluation, X_(l,j) ↦ (z_l)_j. For y ∈ ℤ^ι, ⟨y⟩_l is the image of y_l in W(K).
- The generic point X has coordinates (X_(l,0), …, X_(l,dep(l)−1), 0, …). Y is a second generic point.
- Δ(P) = P(X ⊕ Y), D_I(P) = [Y^I]Δ(P) and τ_y(P) = P(y ⊕ X).
- V_y(ω, θ) = {P : τ_y(P) has ω-weight > θ}.
- The Frobenius twist of z by i : ι → ℕ is l ↦ F^(i_l)(z_l).

Statuses are the filed ones (T1: route complete here; T2: outlined; T3: no route here), except where G6 changes them.

Locator abbreviations, all under projects/11-abc-roth-subspace-class-groups/src/ of AAC26: APM = P/AbcPolynomialMethod, WCP = APM/WittCoordinatePolynomials, WGR = APM/WittGroupRepresentations, AH = APM/ArtinHasseExponentials, DIE = APM/DerivativeIdealElimination.

### W1. Weighted Witt-coordinate rings, translation and its coefficient operators (filed §1; G1, G2, G8)

Over any commutative ring K:

- **(a) Isobaric law** (G2). Give the coordinate i of a Witt vector the weight p^i.
  - If Φ ∈ ℤ[X_s] is homogeneous of degree m, the n-th Witt structure polynomial of Φ is weighted homogeneous of weight m·p^n.
  - For Φ without constant term, every monomial has weight in [p^n, deg Φ·p^n]; for every Φ, the weight is at most deg Φ·p^n.
  - In particular S_n(ξ, η) = ξ_n + η_n + (monomials containing both a ξ_i and an η_k with i, k < n), and S_n(ξ, 0) = ξ_n.
- **(b)** P(z) depends only on the truncation of each z_l to length dep(l). Also:
  - D_0 = id and τ_0 = id;
  - τ_(y⊕y′) = τ_y ∘ τ_(y′) and D_I ∘ τ_y = τ_y ∘ D_I;
  - Δ(D_I P) is Δ(P) with D_I applied to its coefficients.
- **(c) Expansion.** τ_y(P) = Σ_a (D_a P)(y)·X^a. Hence P ∈ V_y(ω, θ) if and only if (D_I P)(y) = 0 for every I with w_ω(I) ≤ θ. The constant term of D_I P is the coefficient of X^I in P.
- **(d) Digit-degree law.** Every monomial a of D_I(X^b) has d(a) + d(I) = d(b). Hence:
  - D_I lowers ω-weight bounds and homogeneous ω-weights by w_ω(I);
  - D_I maps V_y(ω, γ) into V_y(ω, γ − w_ω(I));
  - D_I vanishes on P_<N when w_1(I) ≥ N.
- **(e)** Every monomial a of τ_y(P) has d(a) ≤ d(b) for some monomial b of P, with equality in each variable l with y_l = 0. Hence for ω ≥ 0 translation does not raise ω-weight, and τ_y is a bijection of P_<N onto itself with inverse τ_(−y).
- **(f) Leibniz and composition.**
  - D_I(PQ) = Σ_(I′+I″=I) D_(I′)P·D_(I″)Q.
  - D_I ∘ D_J = Σ_L n_L·D_L, where n_L ∈ ℤ is the coefficient of X^I Y^J in (X ⊕ Y)^L, and n_L = 0 unless d(L) = d(I) + d(J).
  - Hence (D_I)^k lies in the span of the D_J with d(J) = k·d(I).
- **(g) Products, ideals and congruent points.**
  - Weight bounds add under products: for ≤, for <, ≥ and > with one strict bound, and for homogeneous polynomials.
  - V_y(ω, θ)·V_y(ω, θ′) ⊆ V_y(ω, θ + θ′); for ω ≥ 0, V_y(ω, θ) is an ideal.
  - V_y(ω, θ) = V_y′(ω, θ) when y_l and y′_l have the same truncation to length dep(l) at every l with ω_l ≠ 0.
  - If p·1 = 0 in K and z_l ≡ z′_l modulo p^(dep(l)) for all l, then τ_⟨z⟩ = τ_⟨z′⟩.
- **Checks.**
  - Depth 1 (G8).
  - Depth 2, p = 2, one variable: S_1 = ξ_1 + η_1 + ξ_0η_0; ⟨1⟩, ⟨2⟩, ⟨3⟩ have coordinates (1, 0), (0, 1), (1, 1); τ_⟨1⟩(X_1) = X_0 + X_1, with constant term X_1(⟨1⟩) = 0.
  - ω = −1 makes V_⟨0⟩(ω, −1/2) = K, which is not an ideal.
  - With no variables, R(dep) = K.

Status T1. Locators: WCP/DepRestrictSupport.lean (definitions); WGR/AffineHeight.lean (reversed weights, height); WCP/PderivEqZero.lean; WCP/MvPolynomialIffAeval.lean.

### W2. Invariant derivations, the Frobenius image, twists and ideals of derivatives (filed §2; G1, G4)

∇_β = D_(ε_β). Φ : K[x_l : l ∈ ι] → R(dep) is the K-algebra map with x_l ↦ X_(l,0)^(p^(dep(l)−1)), or x_l ↦ 0 if dep(l) = 0. For dep′ ≤ dep, tw : R(dep′) → R(dep) is evaluation at the Frobenius twist, by dep − dep′, of the generic point of R(dep). J_c(Q) is the ideal generated by the D_I(Q) with w_1(I) ≤ c.

- **(a)** ∇_β is a K-derivation, the left-invariant derivation of "∂/∂X_β at 0" (G1).
  - ∇_β(X_β) = 1.
  - ∇_β(X_u) = 0 for u in another variable or of lower index.
  - For higher u in the variable l(β), ∇_β(X_u) is a polynomial in the coordinates of l(β) of index < j(u).
  - At the top coordinate, ∇_β = ∂/∂X_β.
- **(b)** If p·1 = 0 in K: ∇_(l,j)^p = ∇_(l,j+1) for j + 1 < dep(l), and ∇_(l,dep(l)−1)^p = 0; hence ∇_(l,0)^(p^j) = ∇_(l,j). The source proves the version for D_(s·ε) for every s over infinite fields (AH/Submodule.lean). Only s = 1 is a target; the design may add the general s.
- **(c)** (G4) Let A be a commutative ring with p·1 = 0 and P ∈ A[X_β] with ∇_(l,0)P = 0. Then ∂P/∂X_(l,j) = 0 and every exponent of X_(l,j) occurring in P is divisible by p, for all j < dep(l).
- **(d)** (G4) Over any commutative ring:
  - R ∈ J_c(Q) implies D_I R ∈ J_(c+w_1(I))(Q) and J_(c′)(R) ⊆ J_(c+c′)(Q);
  - ∇_β^k Q ∈ J_(k·w_1(ε_β))(Q).
- **(e)** (G4) For dep ≥ 1: f homogeneous of degree δ gives Φ(f) homogeneous of weight δ. For y ∈ ℤ^ι, Φ(f)(⟨y⟩) = f((y_l^(p^(dep(l)−1)))_l), read in K. If p·1 = 0 in K, this is f(y).
- **(f)** (G4) If p·1 = 0 in K and dep′ ≤ dep:
  - tw(X_(l,j)) = X_(l,j)^(p^(dep(l)−dep′(l)));
  - tw preserves the weight of monomials, and tw ∘ Φ_(dep′) = Φ_dep when dep′ ≥ 1;
  - D_I ∘ tw = tw ∘ D_J when I is J with its exponents in the variable l multiplied by p^(dep(l)−dep′(l)), and D_I ∘ tw = 0 when I has no such form;
  - hence R ∈ J_c(Q) implies tw R ∈ J_c(tw Q).
- **Checks.** One variable of depth 2: ∇_0 = ∂_0 + X_0∂_1 for p = 2 and ∇_0 = ∂_0 − X_0²∂_1 for p = 3, and in both cases ∇_0^p = ∂_1. Φ(x) = X_0^p has weight 1.

Status T1. Locators:

- WCP/PderivEqZero.lean;
- AH/Conj.lean, AH/Submodule.lean;
- DIE/PderivEqZero.lean, DIE/IdealDep.lean, DIE/Comp.lean, DIE/GrpOver.lean;
- APM/ExplicitBoundsAssembly/HradNotLt.lean (the value of Φ at integer points).

### W3. The Artin–Hasse exponential, its residue sequences and point elements (filed §3; G3, G7)

E_p(X) = exp(Σ_(j≥0) X^(p^j)/p^j) has coefficients b_m with b_0 = 1 and m·b_m = Σ_(i<m) b_i·[m − i is a power of p]. For c : ℕ → ℕ, a commutative ring S, ξ ∈ W(S) and ν ∈ S, put χ_n(ξ, ν) = ∏_(k<n) Σ_(i<p^n) c_i·(ξ_k ν^(p^k))^i.

c is an exponential sequence (G7: rename) if:

- c_0 = c_1 = 1;
- χ_n(ξ ⊕ η, ν) = χ_n(ξ, ν)·χ_n(η, ν) for every commutative ring S with p·1 = 0, every n, every ν with ν^(p^n) = 0 and all ξ, η ∈ W(S).

The point element is e_c(z) = ∏_(β∈Γ(dep)) χ_(dep(l(β)))(z_(l(β)), X_β) ∈ R(dep), for z ∈ ℤ^ι read in W(R(dep)). Its constant term is 1.

- **(a′)** (G3) The b_m lie in ℤ_(p), and for every ℤ_(p)-algebra A the Artin–Hasse exponential ξ ↦ ∏_(k≥0) E_p(ξ_k t^(p^k)) is a homomorphism from (W(A), ⊕) to the constant-one units of A[[t]], natural in A.
- **(a)** The residues c_m ∈ {0, …, p − 1} of the b_m form an exponential sequence. Hence exponential sequences exist for every p.
- **(b)** The predicate does not determine c. The residues of the coefficients of E_p(X)·E_p(X^p) form another exponential sequence, which differs from (a) at index p. W4 and W5 are stated for an arbitrary exponential sequence.
- **Checks.**
  - n = 1: c_i ≡ 1/i! for i < p.
  - p = 2: b = 1, 1, 1, 2/3, 2/3, 7/15, …; c = 1, 1, 1, 0, 0, 1, …; and χ_2 is checked by hand modulo ν⁴.
  - The sequence of (b) begins 1, 1, 0, 1 for p = 2.
  - In depth 1, e_c(z) = ∏_l Σ_(i<p) (z_l X_l)^i/i!.

Status T1. Locators: AH/WittVectorRangeCoeffToZModData.lean, AH/RangeCoeff.lean, AH/Isomorphic.lean, AH/DecreasingBy.lean (the source proves the integrality itself), AH/DepExpand.lean (point elements). (a′) and (b) are this roadmap's own; the source has neither.

### W4. Group-like families, factorisation and lifts (filed §4; G1, G4, G6)

Let K be a field and E a K-algebra (associative). Let t = (t_I) be a finitely supported family in E indexed by exponent vectors of Γ(dep).

- val_t(y) = Σ_I X^I(y)·t_I, for points y over K.
- t is group-like if t_0 = 1 and val_t(y ⊕ y′) = val_t(y)·val_t(y′) for all points y, y′ over K.
- Span_t(P) is the K-span of the t_I with P(d(I)), for a predicate P on ℕ^ι.
- A group-like polynomial over a commutative ring A is T ∈ A[X_β] with T(0) = 1 and T(X ⊕ Y) = T(X)·T(Y) (G1: `IsGroupLikeElem`).
- A_w is the span of the coefficients T_I with d(I) = w.

Lift data. Let dep⁺ be the depth j(β) + 1 on the index set Γ(dep); d_β(I) is the digit degree in β of an exponent vector I of Γ(dep⁺). Take s₀ ∈ ℕ, a family e(z) ∈ R(dep) (z ∈ ℤ^ι), a finitely supported t in E indexed by Γ(dep⁺)-exponent vectors, a K-algebra map ϱ : R(dep) → E, and ν_β ∈ E. Put Sp(s) = Span_t(d_β = p^(s₀)·s_β for all β). The tuple (s₀, t, e, ϱ, ν) is a lift datum when:

1. ν_β ∈ Sp(ε_β) for every β.
2. For every exponent vector a and every ordering of Γ(dep), ϱ(X^a) − ∏_β ν_β^(a_β) (product in that order) lies in the sum of the Sp(s) over the s with w′_(1_{l})(s) = w′_(1_{l})(a) for every l and ht(a) < ht(s).
3. For every z ∈ ℤ^ι there is J ∈ Span_t(d_β ≤ 2p^(s₀+j(β)) for all β) with ϱ(e(z)) − val_t(⟨z∘l⟩)·J ∈ Span_t(Σ_β d_β/p^(s₀+j(β)) ≥ p). Here (z∘l)_β = z_(l(β)).
4. For every β there are J ∈ Span_t(d_β ≤ 2p^(s₀+j(β)) and d_β′ = 0 for β′ ≠ β) and f ∈ K[X] with f(0) = 1 and val_t(⟨p^(j(β))·ε_β⟩)·J = f(ν_β^(p^(j(β)))).

Targets:

- **(a)** For every field K and real N, t_I = D_I on P_<N is a finitely supported group-like family in End_K(P_<N), and val_t(y) = τ_y on P_<N.
- **(b)** If K is infinite and t is group-like, then:
  - the t_I commute;
  - T = Σ_I t_I X^I is a group-like polynomial over the subalgebra they generate;
  - T(y) = val_t(y).
- **(c)** (G4) For T group-like over a commutative K-algebra A: T_I·T_J ∈ A_(d(I)+d(J)), so A_w·A_w′ ⊆ A_(w+w′), and ∇_β(T) = T_(ε_β)·T (G1).
- **(d) Factorisation** (G4). Let c be an exponential sequence, A a commutative ring with p·1 = 0, T group-like over A, and M ∈ ℕ with T_I = 0 whenever d_l(I) ≥ p^M for some l. Then there are ν_(l,i) ∈ A (i < M) such that:
  - ν_(l,i) ∈ A_(p^i ε_l) and ν_(l,i)^(p^(dep(l))) = 0;
  - T = ∏_l ∏_(i<M) χ_(dep(l))(F^i X_l, ν_(l,i)), where F^i X_l has coordinates X_(l,j)^(p^i).
- **(e) Lifts.** Let c be an exponential sequence, K an infinite field of characteristic p, E a K-algebra, s₀ ∈ ℕ, and t group-like in E, indexed by Γ(dep⁺)-exponent vectors, with t_I = 0 whenever d_β(I) ≥ p^(s₀+j(β)+1) for some β. Then there are ϱ and ν with (s₀, t, e_c, ϱ, ν) a lift datum.
- **Checks.**
  - Depth 1 with M = 1: T = ∏_l Σ_(i<p) (X_l ν_l)^i/i!, and for t = D_I on P_<N with N ≤ p, ν_l = ∂/∂X_l.
  - Lifts in one variable of depth 1 with s₀ = 0: ν_β = t_1, ϱ(X_β) = t_1 and J = 1.
  - In depth 0 everywhere, every family e gives a lift datum.

Status: T1 for (a)–(d). The routes of (b) and (d) are this roadmap's own: they replace the source's lemmas by W2(b), W2(c) and (c). (e) is filed T3; G6 requires a T2 outline.

Locators:

- (a): WGR/AffineHeight.lean, WGR/ExistsLift.lean;
- (b), (c): AH/Submodule.lean;
- (d): AH/DepExpand.lean;
- (e): AH/ExistsLift.lean, AH/EvalEqZero.lean, AH/DepShift.lean, AH/Shift.lean, AH/InrGt.lean, AH/AffineHeightCondition.lean;
- the lift-datum definition: WGR/AffineHeight.lean.

### W5. Annihilators and duality data (filed §5; G5)

Let K be a field. For a subspace 𝒩 of R(dep), Ann_N(𝒩) ⊆ (P_<N)* is the annihilator of 𝒩 ∩ P_<N (Mathlib `Submodule.dualAnnihilator`).

A duality datum is a family of K-linear maps π_N : R(dep) → (P_<N)* (N real), together with polynomials e(z) of constant term 1 (z ∈ ℤ^ι), such that for every real N ≤ p:

1. π_N is surjective.
2. ker π_N = span{X^a : w′_1(a) ≥ N}.
3. For all z, T ⊆ ι and θ: π_N(e(z)·span{X^a : w′_(1_T)(a) ≤ θ}) = Ann_N(V_⟨z⟩(1_T, θ)).
4. For every ω ≥ 0 and γ: π_N(span{X^a : w′_ω(a) ≥ γ}) = Ann_N(span{X^b : w_ω(b) < γ}).

Targets, for c an exponential sequence:

- **(a)** (G5) Let K be any field of characteristic p and N ≤ p. There is a K-linear π : R(dep) → (P_<N)* such that:
  - π(span{X^a : P(d^rev(a))}) = Ann_N(span{X^b : not P(d(b))}) for every predicate P on ℕ^ι;
  - π(𝔅) = Ann_N(𝔐) implies π(e_c(z)·𝔅) = Ann_N(τ_⟨z⟩^(−1)(𝔐)), for all z ∈ ℤ^ι and all subspaces 𝔅, 𝔐.
- **(b)** (G5) Over every field of characteristic p there is π with (π, e_c) a duality datum. With W3(a), duality data exist over every field of characteristic p.
- **(c)** (with W4(e); K infinite of characteristic p) There are π and e with (π, e) a duality datum such that the following holds. For every K-algebra E, every s₀ and every t as in W4(e), there are ϱ and ν with (s₀, t, e, ϱ, ν) a lift datum.
- **Checks.**
  - Depth 1 and N ≤ p: π(X^a)(Q) = (∂^a Q)(0) = a!·Q_a. The kernel is right exactly because N ≤ p; for N > p it is larger.
  - π(e_c(z)·X^a)(Q) = (∂^a Q)(z).
  - Depth 2, p = 2, N = 2, one variable:
    - six monomials have weight < 2, and six have reversed weight < 2;
    - ν_(l,0) = ∇_0 and ν_(l,1) = D_(2ε_0) + ∇_0²;
    - g(e_c(z)) = τ_⟨z⟩ for z = 0, 1, 2, 3.
  - N ≤ 0: P_<N = 0 and every clause holds.

Status: T1 for (a) and (b). The route is the source's five steps with g : X_(l,j) ↦ ν_(l,dep(l)−1−j), resting on W4(a), W4(d) and W1(f) (G5). (c) has the status of W4(e).

Locators: WGR/AffineHeight.lean (the duality datum); WCP/DepRestrictSupport.lean, WCP/EvalEqZero.lean; AH/EndDep.lean, AH/Gen.lean, AH/DepRestrictSupportEqSpan.lean, AH/ExistsDep.lean (the source's (b), over infinite fields); AH/LiftIdentity.lean ((c)).

## Suppliers

All are on main or in the pinned libraries. The roadmap depends on no open target or design.

- **Mathlib**, at the pin:
  - `WittVector` with `coeff`, `ghostComponent`, `wittStructureInt`, `wittAdd`, `map`, `frobenius`, `coeff_frobenius_charP`, `verschiebung`, `teichmuller` and `coeff_p_pow_eq_zero`; `WittVector.truncate`; `TruncatedWittVector`;
  - `MvPolynomial` with `aeval`, `restrictSupport`, `pderiv`, `expand` and `IsWeightedHomogeneous`; `Finsupp.weight`;
  - `Module.Dual` and `Submodule.dualAnnihilator`;
  - `PadicInt` and `PadicInt.toZMod`; `PowerSeries`; `ZMod.wilsons_lemma`;
  - `IsGroupLikeElem`, `Bialgebra` and `HopfAlgebra`.
- **Tau Ceti**, at the pin (G1, G3, G8):
  - TauCeti/Algebra/AlgebraicGroup/WittGroup (Basic, Frobenius): `TauCeti.WittGroup.comul`, `coordinateHopfAlgebra`, `pointsMulEquiv` and `iterateFrobenius`;
  - TauCeti/RingTheory/WittVector/Truncated/MvPolynomial.lean: `TruncatedWittVector.algHomEquiv`;
  - TauCeti/Algebra/Bialgebra/TensorProduct.lean and TauCeti/Algebra/AlgebraicGroup/Product.lean: `TauCeti.Bialgebra.TensorProduct.includeLeft`, `includeRight` and `TauCeti.AffineGroup.Product.pointsMulEquiv`;
  - TauCeti/Algebra/Bialgebra/GroupLike (base change of group-like elements), for the group-like polynomials of W4;
  - TauCeti/Algebra/AlgebraicGroup/Hopf/Translation.lean: `TauCeti.HopfAlgebra.rightTranslationAlgHom`;
  - TauCeti/Algebra/AlgebraicGroup/Tangent/InvariantDerivation.lean and GroupLike.lean: `TauCeti.Bialgebra.leftInvariantDerivation`, `comul_leftInvariantDerivation` and `leftInvariantDerivation_apply_of_isGroupLikeElem`;
  - Hasse derivatives (Checks only): `MvPolynomial.hasseDeriv`, `MvPolynomial.eval_add_eq_finsum_hasseDeriv`, `MvPolynomial.hasseDeriv_mul` and `MvPolynomial.weightedIndex`;
  - for W3(a′): `TauCeti.BigWitt.truncatedPowerSeriesEquiv` and `TauCeti.BigWittVector.wittVectorEquiv`.
- **PadicDifferentialEquationsAndRigidCohomology** (main) §RD.1.63, Artin–Hasse integrality. This is the one roadmap input (W3).
- **QWittVectors** (main) §§1.4a, 1.5, 1.10, big Witt vectors and the prime-to-p decomposition. It is an optional route for W3(a′) (G3).
- Comparison only (Checks):
  - DiophantineApproximationAndTranscendence (main) §1.2 (G8);
  - FiniteFlatGroupsAndIntegralPadicHodgeTheory (main) §R07.2.4, whose W_n is the Tau Ceti carrier of G1;
  - ReductiveGroups (main) §9C, whose distribution algebras are built for split reductive groups over ℤ and not for Witt groups. The D_I are the convolution action of the distributions of ∏ W_dep(l); a remark may say so.

## Consumers

- **PolynomialsInWittCoordinatesPartII** (#37131): W1, W2 throughout. It needs in particular W1(a), W2(a), W2(b), W2(e) and W2(f).
- **RankDimensionComparisonAndPrimeVanishing** (#37238): W1 and W1(g), group-like families (W4), lift data (W4) and duality data (W5).
- **RankDimensionComparisonAndPrimeVanishingPartII** (#37239): W1, W4(e) and W5.
- **RankDimensionComparisonAndPrimeVanishingPartIII** (#37240): W1, W2, W4(e) and W5 with its last clause, through Part II.
- **EffectiveAbcInequalities** (#37249): W1(a)–(d), W1(f), W1(g) and W2(e).
- **PrimeVanishingOverNumberFields** and its Part II (#37351, #37352): W1, W1(g), W2 and W2(e).
- **EffectiveRothRidoutAndSubspaceTheorems** (#37355): W1, W1(d) and W2(e). Its Part II (#37356) uses only PolynomialsInWittCoordinatesPartII.
- **EffectiveMordellAndSiegelForPlaneCurves** (#37422): W1 and W2, in depth 2, including Φ.
- On main, DiophantineApproximationAndTranscendence §1.2 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.4 may cite W1 as the general case of their Hasse derivatives and Witt-group translations. No change to them is required.

## Sources

- **AAC26**: the readable edition of the Alpöge–Anonymous–Claude Lean proofs. GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, project 11-abc-roth-subspace-class-groups, under src/P/AbcPolynomialMethod/. Licence class `author-page`, Apache-2.0. Same key and work as in every roadmap of the family.
  - All 29 files named in the filed text exist at that commit and were read through the sources service. DIE/GrpOver.lean was read from the GitHub blob page after the raw file was refused as "not a document". None contains `sorry` or an axiom.
  - The per-target file lists are in the Locators lines above. The manifest gives a folder-level locator.
  - It is a machine-written development, unrefereed and not a pinned library. It is cited for definitions and routes, and nothing is copied. None of its identifiers is reused (G7).
  - The filed text also says projects 10 and 13 of the edition hold the same files. This brief cites project 11 only.
- **Mathlib** and **Tau Ceti**, at the pins, for the carriers in Suppliers.
- No book or paper is cited. W3(a′) and the generalisations of G4 and G5 are proved by the routes above, so no external text is needed. Nothing is requested: no `needs-references.toml` is written.

## Risks

- **W4(e) has no route.** The lift datum's existence rests on about 800 lines of the source (AH/DepShift, Shift, InrGt, AffineHeightCondition, EvalEqZero). The design must outline it (G6). If the outline cannot be written, W4(e) and W5(c) stay T3, and consumers must be told that their duality-with-lifts input is a statement without a route here.
- **Carrier alignment (G1).** Tau Ceti's W_n Hopf algebra is indexed by `Fin n` in one variable. R(dep) needs a finite family over ι with varying depths. So either:
  - an iterated tensor product over a finite type, or
  - one polynomial ring on Σ l, Fin (dep l) with a comultiplication proved equal to the tensor product.

  Mathlib's `restrictSupport`, `Finsupp.weight` and weighted homogeneity are on `MvPolynomial`. The design must choose a single carrier and pay for the identification once.
- **p-th powers of derivations.** W2(b) uses that the p-th power of a derivation is a derivation when p·1 = 0. The design should check whether the pin has it (Leibniz with binomial coefficients) or plan it as a small lemma.
- **Duality over finite fields (G5).** The filed text argues that the infinite field is not needed. If a hidden use appears, W5(a), W5(b) fall back to the source's infinite-field form. That form already serves every consumer, since they work over an algebraic closure of 𝔽_p.
- **Names (G7).** Exponential sequence, Witt lift, lift and Frobenius image clash with established uses on main.
- **Source quality.** AAC26 is machine-written. The definitions used in W1, W4 and W5 were checked against the files (report). The statements are restated in the roadmap's own words.
- **No unreadable source.** Every cited text was read legally, so nothing blocks the design on sources.
