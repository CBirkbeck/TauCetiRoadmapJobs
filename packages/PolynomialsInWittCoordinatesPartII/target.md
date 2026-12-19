Verdict: part-ii
Name: PolynomialsInWittCoordinatesPartII
Base: PolynomialsInWittCoordinates
Owner: none

# Polynomials in Witt coordinates, Part II: elimination into ideals of derivatives and the zero estimate on integer boxes

Filed as board issue #37131, with sections §§6–11. They continue the numbering of the base, which was filed as #37130 with §§1–5.

**Why `part-ii`.** The base is PolynomialsInWittCoordinates. Its design (DESIGN-PolynomialsInWittCoordinates) is submitted on board pull request #39107 and is not yet a roadmap pull request. In its Layers 1–2 (sections 1.1–2.6) the base builds:

- the rings R(dep), with weights and digit degrees;
- the coefficient operators D_I, the translations τ_y and the vanishing subspaces V_y(ω, θ);
- the invariant derivations ∇_β, with ∇_(l,j)^p = ∇_(l,j+1) and the polynomials killed by ∇_(l,0);
- the ideals of derivatives J_c(Q), the weight-one embedding Φ and the Frobenius twists between depths.

Its README says, under "Not here", that elimination into ideals of derivatives and the zero estimate on integer boxes belong to PolynomialsInWittCoordinatesPartII. This target uses exactly those objects, adds no new carrier, and continues in the same direction. It adds two things:

- **Elimination.** From a nonzero homogeneous Q in Witt coordinates it produces a nonzero form h in ordinary variables, of bounded degree, with Φ(h) ∈ J_c(Q). There is a qualitative form (§6) and an explicit form (§10(b)). They rest on lemmas about orders along prime ideals (§7), inputs from commutative algebra (§8), three weighted elimination steps (§9) and a weighted radical step (§10(a)).
- **The zero estimate on integer boxes (§11).**

**Not planned elsewhere.** No roadmap plans elimination into J_c(Q), or a zero estimate for polynomials in Witt coordinates. This holds for main, for the heads of the open roadmap pull requests and for the board packages; the searches are in the report. No roadmap outside the board cites PolynomialsInWittCoordinates. The nearest material is general commutative algebra or one-variable and depth-1 counting. It is supplier or comparison material, and this brief imports it by name (G5, G8):

- Noether normalisation: Mathlib, SchemeAndStackFoundations §0.7a, and the graded form of IntegralClosureOfIdealsAndReductionsPartII §8.3;
- reductions of ideals: IntegralClosureOfIdealsAndReductions;
- Gröbner normal forms: Tau Ceti, and GroebnerGeometry §§1.1–1.2;
- resultants, transcendence degree, Lucas's theorem and root counts: Mathlib;
- Hasse derivatives: Tau Ceti, and DiophantineApproximationAndTranscendence §1.2.

**Not a merge.** Two candidates were checked and neither overlaps.

- *The base design.* It is the one open design on the same objects. It excludes this material explicitly, so merging would make the base plan Part II's theory.
- *Open targets.* Six open targets cite this one by section, as consumers (Consumers). None plans its statements again.
- *A different "zero estimate".* EffectiveMordellAndSiegelForPlaneCurves (#37422) §3 is a "zero estimate in Witt length 2". It is a nonvanishing statement for normal forms of plane curves, not a box estimate, and it does not cite this target.
- *A different Witt criterion.* The "criterion for small height in Witt coordinates" of HeightBoundsForVarietiesWithGoodReduction (#38397) §2 is a different statement.

## Numbering used in this brief

§6–§11 are the filed sections, with the filed letters. The consumers cite §6, §10(b), §11, §11(c) and the Notation (R(r, n)). The design keeps these numbers, as the base design does (base Conventions, "Lettered statements"):

- Layer k is filed §k.
- Each filed letter stands in the heading of the section that proves it, for example "### 10.2 (b) Explicit elimination".
- The one statement this triage adds carries the next free letter, §10(c) (G3). No filed letter moves.

Base sections are cited by the base design's ids. The filed text's "PolynomialsInWittCoordinates §n(x)" maps as follows:

- §1(a) → 1.1, §1(b) → 1.4, §1(c) → 1.5, §1(d) → 1.6, §1(e) → 1.7, §1(f) → 1.8, §1(g) → 1.9;
- §2(a)–(f) → 2.1–2.6;
- base change of R(dep) along a field extension is the last clause of 1.3.

G1–G8 are the decisions of this triage (below). The design follows them or argues against them in its report.

## Scope

This roadmap owns:

- **The notions of the Notation.**
  - R(r, n): R(dep) for r variables, all of depth n, with its index-0 coordinates (l, 0).
  - Lower-closed sets S of coordinates and the subrings K[S]; "an ideal meets K[S]".
  - "F vanishes along an ideal q to order > θ": D_I(F) ∈ q for every I with w_1(I) ≤ θ.
  - Integer weights: p^j for the coordinate (l, j) of R(r, m + 1), which is p^m times its weight.
  - Integer weight functions w : σ → ℕ on sets of variables.
- **Layer 6 (§6).** The qualitative elimination theorem, with its bound Λ(s, N₁).
- **Layer 7 (§7).** Nine lemmas (a)–(i):
  - supports and extreme weights;
  - the expansion τ_S off a lower-closed set;
  - coefficients in one variable;
  - multiplicity transfer;
  - the factor statement along a prime ideal;
  - an invariant derivation that does not kill an irreducible polynomial;
  - extraction of a form from a polynomial in the index-0 coordinates;
  - descent from an algebraic closure;
  - graded membership in J_c(Q).
- **Layer 8 (§8).** The commutative-algebra inputs (a)–(h), in the form the elimination needs:
  - a transcendence count;
  - graded normalisation with K-linear choices;
  - division by a weighted-monic system, with and without weights on the coefficients;
  - a resultant step;
  - existence of weighted-monic systems;
  - the eliminant;
  - few generators up to powers.

  Their routes come from suppliers wherever these have them (G5).
- **Layer 9 (§9).** The power statement, the one-coordinate drop and the bounded eliminant.
- **Layer 10 (§10).** The radical with weights (a); the explicit elimination theorem for one depth (b), with κ(r, m, N); and its form for mixed depths (c, G3).
- **Layer 11 (§11).** The zero estimate on integer boxes, with B(d, n, M): the one-variable base (a), the box form (b) and the general form (c).

It does not own, and imports:

- **From the base:** 1.1–2.6, that is R(dep), weights, D_I, τ_y, V_y, ∇_β, J_c, Φ and tw, together with their laws.
- **From Mathlib:**
  - ideals, prime ideals avoiding a multiplicative set, unique factorisation in polynomial rings, perfect and algebraically closed fields;
  - transcendence degree;
  - Noether normalisation;
  - resultants;
  - Lucas's theorem;
  - roots with multiplicity;
  - the combinatorial Nullstellensatz;
  - `MonomialOrder.div`.
- **From Tau Ceti:** Gröbner normal forms and Hasse derivatives.
- **From roadmaps on main:** linear Noether normalisation (SchemeAndStackFoundations §0.7a) and graded Noether normalisation (IntegralClosureOfIdealsAndReductionsPartII §8.3).

Not here:

- Atoms, words in atoms, Witt cell geometries, graded lifts, comparison data, vanishing rule systems and the prime vanishing criterion. They belong to RankDimensionComparisonAndPrimeVanishing and its Parts II–III (#37238–#37240).
- The auxiliary polynomials of the published statements and their encodings. They belong to the application roadmaps (#37249, #37355 and others).
- No published theorem of arithmetic is stated here.

## Decisions of this triage

**G1. §6 holds over every field of characteristic p.** The development (DIE/GrpOver.lean) states §6 over infinite fields, because its identity ∇_u^p = ∂/∂X_y is proved only over infinite fields. The filed route instead takes this identity from the base: 2.2 holds over every ring with p·1 = 0, and 2.1 identifies the top-coordinate derivation with ∂/∂X_y. With that change, no step of the route uses that K is infinite:

- the Wronskian-type determinant of Step A over the fraction field of the polynomials free of X_y;
- Step B, through 2.3 and 2.6;
- the induction of Step C, through 2.4 and 2.6.

So the target is §6 for every field K of characteristic p. The design may state it for every integral domain of characteristic p if the route is unchanged. The infinite-field statement is the development's special case and becomes a remark.

**G2. The weakest field hypotheses in the internal lemmas.** The development assumes K algebraically closed. The routes need less:

- *§7(f).* The route needs only that K is perfect: by 2.3, a polynomial killed by every ∇_(l,0) has all exponents divisible by p, so over a perfect field it is a p-th power. State it for perfect fields of characteristic p.
- *§9(b), §9(c) and §10(a).* These use §7(f), §8(f) and §8(h) (for the latter, K infinite) and perfectness (in §10(a), the inverse of Frobenius). State them for infinite perfect fields of characteristic p.

Algebraically closed fields are the special case the development uses. In the route of §10(b), "let K first be algebraically closed" may stay as written, or become "infinite and perfect". The descent §7(h) is still needed to reach finite and imperfect fields.

**G3. Add §10(c), explicit elimination for mixed depths.** §10(b) needs one depth m + 1 for every variable, while §6 allows any depths ≥ 1. The one-depth form already gives the mixed form, through the twist of base 2.6, as follows.

- Let ι be finite with #ι = r, and let 1 ≤ dep(l) ≤ m + 1 for every l.
- The twist tw : R(dep) → R(m + 1) (constant depth) sends X_(l,j) ↦ X_(l,j)^(p^(m+1−dep(l))).
- tw is injective, preserves 1-weights, and satisfies tw∘Φ_dep = Φ_(m+1) (base 2.6).
- J_c(tw Q) is the ideal generated by tw(J_c(Q)). Indeed, D_I∘tw is tw∘D_J or 0 (base 2.6), and w_1(I) = w_1(J).
- R(m + 1) is a free module over tw(R(dep)). A basis is the monomials whose exponent at each (l, j) with j < dep(l) is below p^(m+1−dep(l)), with arbitrary exponents at the coordinates j ≥ dep(l).
- By freeness, J_c(tw Q) ∩ tw(R(dep)) = tw(J_c(Q)).
- Apply §10(b) to tw(Q). This gives h with tw(Φ_dep(h)) = Φ_(m+1)(h) ∈ J_c(tw Q), hence Φ_dep(h) ∈ J_c(Q), with the same κ(r, m, N) and budget 2rm + 1 + r.

The route is this triage's own, not the development's. With it, §10(c) and §6 cover the same inputs, with two different bounds:

- §10(c): κ(r, m, N), of size (rm)!·(N + 1)^(rm);
- §6: Λ(s, N₁), doubly exponential in s = Σ(dep(l) − 1) ≤ rm.

**G4. §11(b) and §11(c) hold over every field of characteristic p.** The development states them over algebraically closed fields. Both hypotheses and conclusions are stable under base change to an algebraic closure K̄, and R_K(dep) → R_K̄(dep) is injective (base 1.3, base change). The reasons are these:

- the integer points ⟨y⟩ are defined over the prime field;
- τ_⟨y⟩ commutes with base change;
- weights are read on monomials.

So the targets are stated for every field of characteristic p, and their routes begin by passing to K̄. §11(a) is already stated for every field of characteristic p.

**G5. Routes for §8 from suppliers; outline the rest.** The filed text gives §8(a)–(h) the status T3: statements only, with the development's proofs. Most of them are standard commutative algebra that the pins or roadmaps on main already plan. By "What another roadmap plans is imported", the design writes routes from those:

| Statement | Route the design writes |
|---|---|
| (a) transcendence count | Mathlib `MvPolynomial.trdeg_of_isDomain` (with L[σ][t] ≅ L[σ ⊔ {t}]) and `AlgebraicIndependent.cardinalMk_le_trdeg` |
| (c) division by a weighted-monic system | existence: Mathlib `MonomialOrder.div`, for a monomial order refining the u-weight, under which the leading monomial of each G_v is Z_v^(a_v) with coefficient 1; uniqueness: these leading monomials are pairwise coprime, so the G_v form a Gröbner basis, and the standard monomials (all β_v < a_v) are a basis of the quotient (Tau Ceti `MonomialOrder.IsGroebnerBasis.basisQuotient`; GroebnerGeometry §§1.1–1.2) |
| (d) the same with weights on the coefficients | the division of (c), with the weight bound carried through each reduction step |
| (e) resultant step | Mathlib `Polynomial.resultant`, `Polynomial.exists_mul_add_mul_eq_C_resultant` and `Polynomial.resultant_ne_zero` (over the fraction field of K[S ∖ {y}], where F and G are coprime because F is irreducible and does not divide G) |
| (g) the eliminant | the development's deduction from (c), (d), (f) and §7(a): the determinant of multiplication by t·Θ(f₀) on the free quotient, as the filed text describes |
| (h) few generators up to powers | IntegralClosureOfIdealsAndReductionsPartII §8.3: over an infinite field, a standard graded algebra is finite over a polynomial ring in degree-one elements; apply it to the K-subalgebra of K[σ][t] generated by t·U, with U the K-span of a finite generating set of J; by (a) there are at most #σ + 1 such elements, and finiteness gives J^(s+j) ⊆ (g_0, …, g_(#σ))^j |

The conclusion of (h) is that (g_0, …, g_(#σ)) is a reduction of J in the sense of IntegralClosureOfIdealsAndReductions (Conventions); the design states it that way.

Two statements remain without a route:

- **(b)** Graded normalisation with K-linear choices in V under the constraint π(V′) = π(V).
- **(f)** Existence of weighted-monic systems, which the development derives from (a) and (b).

The design outlines them. For (b), the starting point is the linear Noether normalisation of SchemeAndStackFoundations §0.7a: over an infinite K the coefficients of a generic choice may be taken in K, and the constraint on π is a further nonempty open condition on that choice. If an outline cannot be written, (b) and (f) stay statements whose proofs are the development's (DIE/FiniteDimensionalIffFg.lean, DIE/HnormHcomapEq.lean). The design then says which targets rest on them: §8(g), §9, §10 and §11, but not §6 or §7.

**G6. Names.**

- *Φ.* Use the base's names: Φ is the *weight-one embedding* (base 2.5, Conventions "Names"), and ⟨y⟩ is an *integer point*. The filed "Frobenius image" and "Witt lift" are not used. "Frobenius image" means the image under Frobenius elsewhere on main, for example in PCurvature §2.0 and GeometricSatakeAndFusion §4.9.
- *The elimination theorems.* Call them the qualitative and the explicit *elimination into ideals of derivatives*, never "the elimination theorem", which is GroebnerGeometry §1.7.
- *The zero estimate.* Say "zero estimate on integer boxes" in full. "Zero estimate" alone names the transcendence zero estimates of DiophantineApproximationAndTranscendence §3.3 and the statement of #37422 §3.
- *Twists.* tw is the base's Frobenius twist between depths.

**G7. Lean carriers and headlines.** Everything is stated on the base's single `MvPolynomial` carrier on Γ(dep) (base design 1.2–1.3):

- R(r, n) is R(dep) with ι = `Fin r` and dep constant n.
- K[S] is Mathlib `MvPolynomial.supported K S`, for S a lower-closed `Set` of coordinates.
- Integer weights are `Finsupp.weight` with ℕ-valued weights.
- J^ρ is the Mathlib ideal power.
- Λ, κ and B are ℕ-valued functions.

Suggested.lean states five headlines, each with `sorry`, against the base's definitions of D_I, J_c, Φ, V_y and weights:

- §6;
- §10(b);
- §10(c);
- §11(b);
- §11(c).

§7(i) may be added as the form the consumers use. The base's definitions live in the base's Suggested.lean, which is not yet at a roadmap pull-request head; see Risks.

**G8. Checks against the library.**

- *§11 in depth 1.* With n = 1, B(d, 1, M) = 2dM + 1. Then:
  - §11(b) is a multiplicity form of the combinatorial Nullstellensatz on the grid {0, …, 2dM + 1}^d;
  - for θ < 1 (multiplicity 1) it follows from Mathlib `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset`, as the degree in each variable is at most Mθ < 2dM + 2;
  - in one variable it is the root count with multiplicity of CharacterSumsOverFiniteFields §4.1 and Mathlib `Polynomial.card_roots'`, over any field.
- *§7(g).* In the index-0 coordinates D_I is Tau Ceti `MvPolynomial.hasseDeriv` (base 1.5, Checks). The digit criterion for binomial coefficients modulo p is Mathlib's Lucas theorem (`Choose.choose_modEq_choose_mod_mul_choose_div`).
- *§9(b).* The prime ideal is Mathlib `Ideal.exists_le_prime_disjoint`.

## Final targets

Throughout:

- p is a prime; ι is a finite set and dep : ι → ℕ.
- The base's notation is used unchanged: R(dep), Γ(dep), w_ω, the 1-weight w_1, the digit degree d, D_I, τ_y, ⟨y⟩, V_y(ω, θ), ∇_β, J_c(Q), Φ = Φ_dep and tw.
- "Weight" is the 1-weight. "Homogeneous of weight γ" means that every monomial has weight γ.
- R(r, n), K[S], lower-closed sets, integer weights and "vanishes along q to order > θ" are as in the Scope. In R(r, m + 1) the coordinate (l, j) has weight p^(j−m).
- A form of degree δ is a homogeneous h ∈ K[x_l : l ∈ ι] of degree δ.

Statuses are the filed ones, T1 (route complete here) or T3 (no route here), changed only by G5. Locators are files of AAC26 under projects/11-abc-roth-subspace-class-groups/src/, with APM = P/AbcPolynomialMethod, AH = APM/ArtinHasseExponentials and DIE = APM/DerivativeIdealElimination. A locator `File.lean:n` is a line of that file at commit 91ea0fd.

### §6. The qualitative elimination into ideals of derivatives (G1)

Set Λ(s, N₁) = N_s, where N_0 = N₁ and N_(i+1) = N_i(N_i + 1). Let:

- p > Λ(s, N₁) and K a field of characteristic p;
- dep with dep(l) ≥ 1 for every l and Σ_l (dep(l) − 1) ≤ s;
- Q ∈ R(dep) nonzero and homogeneous of weight γ ≤ N₁, with γ real.

Then there are δ ≤ Λ(s, N₁) and a nonzero form h of degree δ with Φ(h) ∈ J_(2s)(Q).

- **Route.** The filed one: induction on s, for all N₁ at once. The case where all depths are 1 takes h = Q read in the x_l. Otherwise, for a variable l with dep(l) ≥ 2:
  - Step A removes the top coordinate y = (l, dep(l) − 1) by the determinant of the coefficients of ∇_u^i Q (u = (l, dep(l) − 2), i ≤ d < p). It is nonzero because the ∂^i Q = ∇_u^(pi) Q are independent, and it lies in J_1(Q). Inputs: base 2.1, 2.2, 2.4, 1.6.
  - Step B applies the largest nonvanishing power of ∇_(l,0). The result is killed by ∇_(l,0), so by 2.3 it is a twist from dep lowered by 1 at l (2.6).
  - Step C concludes by induction, with tw∘Φ_dep′ = Φ_dep and the transport of J_c (2.6, 2.4).
- **Checks.**
  - If γ ≤ 2s, then h = 1 works, since D_a Q is the nonzero constant Q_a for a monomial X^a of Q (base 1.5, 1.6).
  - One variable of depth 2, Q = X_1³, p > Λ(1, 3) = 12: X_1 ∈ J_2(Q) and X_0^(3p−3) ∈ J_2(Q), so h = x³, Φ(h) = X_0^(3p) and δ = 3.
  - Over an infinite field this is the development's statement.
- **Status T1.** Locators: DIE/GrpOver.lean:63–154, where the development states only that some bound exists and its proof gives Λ; DIE/IdealDep.lean:16–64; DIE/PderivEqZero.lean:90–121; DIE/NumberFieldEqOne.lean:120; AH/SaturationNatDegreeSmulLe.lean:101–208.

### §7. Orders along prime ideals and other lemmas (K a field)

- **(a) Supports and extreme weights.**
  - For S lower-closed, D_I maps K[S] into K[S].
  - In a polynomial ring over K, a divisor of a nonzero element of K[S] lies in K[S].
  - Over a domain, for real weights, the least weight and the greatest weight of a monomial of FG are the sums of those of F and G.
- **(b) Expansion off S.** For S lower-closed in R(r, n) there is a K-algebra map τ_S : R(r, n) → R(r, n)[Z_v : v ∉ S], τ_S(Q) = Q(X ⊕ Z_S), with these properties:
  - τ_S(X_v) = X_v on S;
  - off S, every monomial of τ_S(X_v) − Z_v has Z-weight below the integer weight of Z_v;
  - the integer-weight bound y of Q bounds w(b) + w(β) for every monomial X^b of the coefficient of Z^β;
  - that coefficient is D_β(Q).
- **(c) Coefficients in one variable.** Let b be an exponent vector of R(d, n) not involving l. Then c_b : Q ↦ Σ_I Q_(b+I) X^I satisfies c_b(τ_⟨zε_l⟩Q) = τ_⟨z⟩(c_b Q) for every z ∈ ℤ.
- **(d) Multiplicity transfer.** If J_(c+δ)(Q) ⊆ q and P ∈ J_c(Q)^ρ with ρ ≥ 1, then P vanishes along q to order > ρδ.
- **(e) Factor statement.** Let q be prime, and let P ≠ 0 have weight ≤ pθ and vanish along q to order > θ. Then P has an irreducible factor G that vanishes along q to order > w_1(a)/p for every monomial X^a of G.
- **(f)** (G2) Let K be perfect of characteristic p and G ∈ R(r, n) irreducible. Then ∇_(l,0)(G) ≠ 0 for some l.
- **(g)** Let K have characteristic p, and let G ≠ 0 in R(r, m + 1) involve only index-0 coordinates and be homogeneous of weight γ. Then there are I with w_1(I) ≤ r and a nonzero form h of degree δ ≤ γ with Φ(h) = D_I(G).
- **(h) Descent.** If a nonzero form over an algebraic closure K̄ of degree δ has Φ(h) ∈ J_c(Q) over K̄, then so does some nonzero form over K of degree δ.
- **(i) Graded membership.** Let Q be homogeneous of weight γ and R ∈ J_c(Q) homogeneous of weight δ. Then R is a K-linear combination of products A·D_I(Q) with w_1(I) ≤ c and A of weight ≤ δ.
- **Routes.** The filed ones, from base 1.1, 1.5, 1.6, 1.8, 2.3, 2.4 and Mathlib unique factorisation and Lucas (G8).
  - (h) is this roadmap's own: the forms of degree δ with Φ(h) ∈ J_c(Q) are the kernel of a K-linear map, and kernels commute with field extension. The development has (h) only as the passage of §10(b) to all fields.
  - (g) uses the digitwise order.
- **Checks.** The filed ones:
  - (g) with G = X_0^(p+1) gives h = x;
  - (e) with P = X²(X + 1), p = 2 and θ ∈ [3/2, 2).
- **Status T1.** Locators: DIE/FactorialConditionMonicCondition.lean:9–94 (statements, with lower-closed sets at :9, "meets K[S]" at :12 and the order along q at :15) and DIE/ArithmeticCondition.lean:89; DIE/SupportedSubalgebra.lean:26, DIE/LeftNeZeroOfMulRightNeZeroOfMul.lean:7 and DIE/WeightBoundFinsuppIdentity.lean:58 ((a)); DIE/CoeffCMapDomainZero.lean:70 ((b)); DIE/AddMonoidAlgebraCoeffLinearEquiv.lean:118 ((c)); DIE/BaseExistsEqAddOfLe.lean:28 ((d)); DIE/OutPrime.lean:24 ((e)); DIE/PushNot.lean:22 ((f)); DIE/DepMapRangeApply.lean:151 ((g)); DIE/AlgebraicClosureCharP.lean:99 ((h)); DIE/GrpOver.lean:156 with DIE/Comp.lean:109 ((i)).

### §8. Inputs from commutative algebra (σ, φ finite sets of variables, K a field; G5)

- **(a) Transcendence count.** For every field L, no #σ + 2 elements of L[σ][t] are algebraically independent over L.
- **(b) Graded normalisation.** Let:
  - K be infinite and L ⊇ K a field;
  - A be a nonzero L-algebra with no t + 1 elements algebraically independent over L;
  - V a finite-dimensional K-subspace of A;
  - π : A → Y a K-linear map with dim π(V) ≤ t.

  Then there are V′ ⊆ V with dim V′ ≤ t and π(V′) = π(V), and s ∈ ℕ, such that (LV)^(s+1) ⊆ (LV′)(LV)^s + Σ_(j≤s) (LV)^j.
- **(c) Division by a weighted-monic system.** Let B be a commutative ring, and a_v·u_v = g > 0. Suppose every monomial of G_v − Z_v^(a_v) has u-weight < g. Then every F ∈ B[Z_φ] has exactly one R with all β_v < a_v and F − R ∈ (G_v).
- **(d)** The same over B = K[σ][t], with weights on the coefficients: a bound y on F gives some remainder R with the same bound.
- **(e) Resultant step.** Let F ∈ K[σ] be irreducible, F, G ∈ K[S] and F ∤ G. Then for every y the ideal (F, G) contains a nonzero element of K[S ∖ {y}].
- **(f) Weighted-monic systems exist** (K infinite; the setting is the filed one: Θ, U, g > γ, a_v·w(v) = g, and the ideal generated by U meets K[σ ∖ φ]). Then there are f₀, h_v ∈ U and M ∈ K[σ][t] whose leading coefficient in t is a nonzero element of K[σ ∖ φ], with M in the ideal generated by t·Θ(f₀) and the Z_v^(a_v) + t·Θ(h_v).
- **(g) The eliminant.** In the setting of (f), let δ < g, and let J contain the coefficients of Z^β in Θ(Q) for Q ∈ U and w(β) ≤ δ. Then J^(n_δ) contains a nonzero element of K[σ ∖ φ] of w-weight ≤ γ·Π_v a_v, where n_δ = #{β : w(β) ≤ δ}.
- **(h) Few generators up to powers.** Let K be infinite and J an ideal of K[σ]. Then some g_0, …, g_(#σ) ∈ J generate a reduction of J: there is s with J^(s+j) ⊆ (g)^j for every j.
- **Checks.** The filed ones:
  - (c) in one variable is division by a monic polynomial;
  - (e) with F = X_y − X_v and G = X_y;
  - (h) and (a) with σ = ∅;
  - (g) with φ = ∅.
- **Status.** By G5:
  - (a), (c), (d), (e) and (h): T1 from suppliers;
  - (g): T1 given (f);
  - (b) and (f): to be outlined, otherwise T3.
- **Locators.** DIE/ArithmeticCondition.lean:7–100 (statements, with the weight conditions at :7 and :10); DIE/CardinalMkLeTrdegMvPolynomial.lean:7 ((a)); DIE/FiniteDimensionalIffFg.lean:288 ((b)); DIE/MvPolynomialMvPolynomial.lean:216 ((c)); DIE/AsSumSumMembership.lean:125 ((d)); DIE/IdealSubsetSpan.lean:54 ((e)); DIE/HnormHcomapEq.lean:351 with DIE/SubmodulePolynomial.lean:59 and DIE/MvPolynomialPolynomial2.lean:195 ((f)); DIE/MvPolynomialPolynomial.lean:185 ((g)); DIE/VarArithmeticHouse.lean:58 ((h)).

### §9. Three weighted elimination steps (R(r, m + 1), S lower-closed, k the number of coordinates off S)

- **(a) Power statement.** Let K be infinite, Q of weight ≤ γ, c real, and γ, δ, μ ∈ ℕ with 0 < δ ≤ γ and γ + 1 ≤ μδ. If J_c(Q) meets K[S], then there are ρ ≥ 1 and P ≠ 0 in K[S] with P ∈ J_(c+δ)(Q)^ρ and weight(P) ≤ γ·k!·μ^k·ρ.
- **(b) One-coordinate drop** (G2: K infinite and perfect of characteristic p). Let y be a coordinate of index ≥ 1, let k!·μ^(k+1) ≤ p, and suppose J_c(Q) meets K[S]. Then J_(c+2δ)(Q) meets K[S ∖ {y}].
- **(c) Bounded eliminant** (G2). Let Q ≠ 0 have weight ≤ γ, with 0 < δ ≤ γ, γ + 1 ≤ μδ and (rm)!·μ^(rm) ≤ p. Then there are ρ ≥ 1 and P ≠ 0 in the index-0 coordinates with P ∈ J_((2rm+1)δ)(Q)^ρ and weight(P) ≤ γ·(rm)!·μ^(rm)·ρ.
- **Routes.** The filed ones:
  - (a): §8(g) with Θ = τ_S, g = (γ + 1)p^m and a_v = (γ + 1)p^(m−j(v)); then a lattice-point count in a simplex.
  - (b): a prime q containing J_(c+2δ)(Q) and avoiding K[S ∖ {y}] ∖ {0}; then (a), §7(d), §7(e), §7(f), and §8(e) applied to G and ∇_(l,0)G.
  - (c): remove the rm coordinates of index ≥ 1, highest index first, then apply (a).
- **Checks.** m = 0 gives P = Q and ρ = 1. In (a), S = all coordinates gives a generator D_IQ.
- **Status T1** given §8. Locators: DIE/HshiftHcoeff.lean:40–147 ((a)); DIE/DvdTwo.lean:37–116 ((b)); DIE/HdropHstart.lean:43–101 ((c)); statements in DIE/FactorialConditionMonicCondition.lean:28, :52 and :58.

### §10. The radical with weights and the explicit elimination into ideals of derivatives

- **(a) Radical with weights** (G2: K infinite and perfect of characteristic p). Let w : σ → ℕ, S ⊆ σ and J an ideal of K[σ]. Let ρ ≥ 1, c ∈ ℕ, and P ≠ 0 in K[S] ∩ J^ρ of w-weight ≤ cρ. Then J contains a nonzero G ∈ K[S] of w-weight ≤ (#σ + 2)·c.
- **(b) Explicit elimination, one depth.** Set κ(r, m, N) = (r(m + 1) + 2)·N·(rm)!·(N + 1)^(rm). Let:
  - K be a field of characteristic p;
  - r, m, N ∈ ℕ with N ≥ 1 and p > κ(r, m, N);
  - Q ∈ R(r, m + 1) nonzero and homogeneous of weight γ ≤ N, with γ real.

  Then there are δ ≤ κ(r, m, N) and a nonzero form h ∈ K[x_1, …, x_r] of degree δ with Φ(h) ∈ J_(2rm+1+r)(Q).
- **(c) Explicit elimination, mixed depths** (G3, new). The same conclusion holds, with the same κ(r, m, N) and budget 2rm + 1 + r, for every finite ι with #ι = r, every dep with 1 ≤ dep(l) ≤ m + 1, and every nonzero Q ∈ R(dep) homogeneous of weight γ ≤ N.
- **Routes.**
  - (a), the filed one:
    - §8(h) gives generators g and an s;
    - take ℓ = p^(s+ρ) and i = ⌊(#σ + 2)ℓ/ρ⌋, so P^i ∈ (g_0^ℓ, …, g_(#σ)^ℓ);
    - apply the inverse ℓ-th power of K to the coefficients;
    - extract one residue class of exponents modulo ℓ.
  - (b), the filed one:
    - first for K infinite and perfect: §9(c) with γ = N, δ = 1 and μ = N + 1; then (a) with integer weights; take a homogeneous component (J_c(Q) is generated by homogeneous elements, base 1.6); then §7(g) and base 2.4;
    - then any K, through §7(h).
  - (c): G3.
- **Checks.**
  - m = 0: h = Q and κ = (r + 2)N.
  - r = 0: κ = 2N.
  - The content is in γ > 2rm + 1 + r.
  - (a) with J = (X), P = X², ρ = 2 and c = 1 gives G = X.
  - (c) with constant dep = m + 1 is (b).
- **Status T1** given §8. Locators: DIE/Slice.lean:141–225 ((a)); DIE/FactorialCondition.lean:5 and :34–39, DIE/Elim.lean:32–40 and DIE/EvalGtLow.lean:26–102 ((b)); statement of (a) in DIE/ArithmeticCondition.lean:83. (c) has no locator: it is this roadmap's.

### §11. The zero estimate on integer boxes (G4)

Set B(d, n, M) = (n ∸ 1)!·(2ndM + 1)^n.

- **(a) Base.** Let K have characteristic p, B < p and θ ≥ 0. Let P ∈ R(1, m + 1) be a polynomial in the index-0 coordinate only, of weight ≤ Bθ, with P ∈ V_⟨i⟩(1, θ) for i = 0, …, B. Then P = 0.
- **(b) Box form.** Let p > B(d, n, M), K a field of characteristic p and θ > 0. Let Q ∈ R(d, n) have weight ≤ Mθ, with Q ∈ V_⟨ω⟩(1, θ) for every ω ∈ {0, …, B(d, n, M)}^d. Then Q = 0.
- **(c) General form.** Let p > B(d, n, M), K a field of characteristic p, and:
  - dep ≤ n, and Ξ_l ∈ ℤ[y_1, …, y_d] of total degree ≤ e₀;
  - T ⊆ ι, and reals N, θ > 0 and θ′ with e₀N ≤ Mθ;
  - Q ∈ R(dep) of weight ≤ N;
  - Q ∈ V_⟨Ξ(ω)⟩(1_T, θ′ + θ) at every box point ω.

  Then Q ∈ V_⟨Ξ(z)⟩(1_T, θ′) for every z ∈ ℤ^d. The box side equals the bound on p, the orders are strict, and θ′ is any real.
- **Routes.** For (b) and (c), first pass to an algebraic closure (G4).
  - (a): τ_⟨i⟩ is X_0 ↦ X_0 + i, so P has B + 1 distinct roots, each of multiplicity > p^mθ.
  - (b): one variable first. Apply §9(c) to Q^i for large i, with μ = 2(m + 1)M + 1; then §7(d) at each box point and (a). Then d variables, one at a time, with §7(c) and B(d, n, M) = B(1, n, dM).
  - (c): reduce to (b) by the map ψ : R(dep) → R(d, n), X_(l,j) ↦ the j-th coordinate of F^(n−dep(l))(Ξ_l(v)). Its three properties are derived from base 1.1: it multiplies weights by at most e₀; it maps V_⟨Ξ(ω)⟩(1, θ) into V_⟨ω⟩(1, θ); and (ψP)(⟨z⟩) = P(⟨Ξ(z)⟩). Their derivation from base 1.1 is this roadmap's own.
- **Checks.**
  - The filed depth-1 count: B(1, 1, M) = 2M + 1, and M + 1 points already suffice.
  - d = 0 and n = 0.
  - p ≤ 3 forces ndM = 0.
  - The depth-1 comparison with the combinatorial Nullstellensatz (G8).
- **Status T1** given §8, through §9. Locators: DIE/FactorialCondition.lean:7 and :20–32 (statements); DIE/Elim.lean:38; DIE/ElimInrPolynomial.lean:34, with its statement in DIE/FactorialConditionMonicCondition.lean:70 ((a)); DIE/LeRflCastNonneg.lean:46 and DIE/WittVectorSupport.lean:43 ((b)); DIE/HGGHspan.lean:9 and APM/NumberFieldAtomBounds/DepWittVector.lean:92–186 ((c)).

## Suppliers

The base:

- **PolynomialsInWittCoordinates** (board design #39107, DESIGN-PolynomialsInWittCoordinates; triage #37130). It is the one roadmap supplier that is not on main. Sections used:
  - 1.1 (weighted homogeneity of Witt structure polynomials; S_n(ξ, 0) = ξ_n);
  - 1.3 (base change);
  - 1.4–1.9 (D_I, τ_y, V_y, expansion, digit-degree law, translation, Leibniz and composition, products and ideals);
  - 2.1 (∇_β, top coordinate), 2.2 (p-th powers over rings with p·1 = 0), 2.3 (the kernel of ∇_(l,0)), 2.4 (J_c), 2.5 (Φ) and 2.6 (twists).

Roadmaps on main:

- **IntegralClosureOfIdealsAndReductionsPartII** §8.3, graded Noether normalisation, for §8(h) (G5). IntegralClosureOfIdealsAndReductions (Conventions) supplies the word "reduction".
- **SchemeAndStackFoundations** §0.7a, linear Noether normalisation over an infinite field, as the model for the outline of §8(b) (G5).
- **GroebnerGeometry** §§1.1–1.2, remainders and the standard-monomial basis (Tau Ceti), for §8(c) (G5).

Mathlib, at the pin:

- `Ideal.exists_le_prime_disjoint`, `UniqueFactorizationMonoid` for `MvPolynomial`, `PerfectRing` and `iterateFrobeniusEquiv`, `IsAlgClosed` and `AlgebraicClosure`;
- `AlgebraicIndependent.cardinalMk_le_trdeg` and `MvPolynomial.trdeg_of_isDomain`;
- `Polynomial.resultant`, `Polynomial.exists_mul_add_mul_eq_C_resultant` and `Polynomial.resultant_ne_zero`;
- `MonomialOrder.div` (Mathlib/RingTheory/MvPolynomial/Groebner.lean);
- `Choose.choose_modEq_choose_mod_mul_choose_div` (Lucas);
- `Polynomial.roots` and `Polynomial.card_roots'`;
- `MvPolynomial.supported`, `Finsupp.weight`, `Matrix.det` and `FractionRing`.

Tau Ceti, at the pin:

- `MonomialOrder.IsGroebnerBasis` with `basisQuotient` and `existsUnique_isRemainder`, for §8(c);
- `MvPolynomial.hasseDeriv`, in Checks.

Comparison only:

- DiophantineApproximationAndTranscendence §1.2 (§7(g));
- CharacterSumsOverFiniteFields §4.1 (§11);
- IntegralClosureOfIdealsAndReductions §2.2 (§8(h), local rings);
- Mathlib `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` (§11).

The merge order places IntegralClosureOfIdealsAndReductionsPartII (position 443) and the other suppliers on main before this roadmap. This roadmap follows its base.

## Consumers

The open targets that cite this one, by section:

- **RankDimensionComparisonAndPrimeVanishingPartIII** (#37240): §11, in particular §11(c), as "the zero estimate on the grid" in its route to the prime vanishing criterion (its table row 3a).
- **EffectiveAbcInequalities** (#37249): §10(b) with r = 2, giving κ(2, m, N) = (2m + 4)·N·(2m)!·(N + 1)^(2m) and budget 4m + 3; and the Notation R(r, n). Through §10(b) it also uses §7(i).
- **PrimeVanishingOverNumberFields** (#37351): §11, an input of its §1(d). **PrimeVanishingOverNumberFieldsPartII** (#37352) uses it through that roadmap.
- **EffectiveRothRidoutAndSubspaceTheorems** (#37355): §10(b) with r = 2 (its §5, step (A6)); and §6 with s = 2(n − 1), whose bound Λ(2(n − 1), N) < (N + 1)^(2^(2(n−1))) it uses. **EffectiveRothRidoutAndSubspaceTheoremsPartII** (#37356) uses it through that roadmap.
- The family roadmap planned for atoms and the prime vanishing criterion (RankDimensionComparisonAndPrimeVanishing and its Parts) uses §§10–11.

G1, G2 and G4 weaken hypotheses and G3 adds a statement, so no consumer's citation breaks. Two consumer-facing points:

- The consumers write "Frobenius image Φ" and "Witt lift ⟨y⟩". The base and this roadmap say "weight-one embedding" and "integer point" (G6). The objects are the same.
- The consumers' notation R(r, n) is kept.

## Sources

- **AAC26**: the readable edition of the Alpöge–Anonymous–Claude Lean proofs. It is the GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, project 11-abc-roth-subspace-class-groups, files under src/P/AbcPolynomialMethod/.
  - Licence class `author-page`; Apache-2.0. NOTICE names Levent Alpöge (original release) and Andrew V. Sutherland (readable edition).
  - It is the same key and work as in the base and every roadmap of the family.
  - All 40 files named in the filed text exist at that commit and were read through the sources service. DIE/FiniteDimensionalIffFg.lean (refused as raw) and DIE/GrpOver.lean were read from their GitHub blob pages. None contains `sorry` or an axiom.
  - Every line locator above was checked to land on the declaration it names (report).
  - It is a machine-written development, unrefereed and not a pinned library. It is cited for statements and routes, and nothing is copied. None of its identifiers is used as a mathematical name.
  - The manifest gives a folder-level locator.
- **Mathlib and Tau Ceti**, at the pins; and the roadmaps on main named in Suppliers.
- No book or paper is cited:
  - the standard facts (transcendence degree, Noether normalisation, resultants, Lucas's theorem, root counts) are in the pins or in roadmaps on main;
  - G1–G4 are proved by the routes above.

Nothing is requested, and no `needs-references.toml` is written.

## Risks

- **The base is not yet a roadmap.** PolynomialsInWittCoordinates is a submitted board design (#39107), still under review. So:
  - its section ids (1.1–2.6) can still change in review, and the design of this Part II must re-read them at the base's latest head;
  - the Lean definitions of D_I, J_c, Φ, V_y and the weights are the base's, and Suggested.lean here imports the base's Suggested.lean. The package step of this roadmap needs the base at a roadmap pull-request head, and its merge-order position must follow the base.
- **§8(b) and §8(f) have no route.** Normalisation with K-linear choices under the constraint π(V′) = π(V), and the existence of weighted-monic systems, are the hard commutative algebra of the chain (G5). If the design cannot outline them, they stay statements resting on the development. Then §8(g), §9, §10 and §11, and through them the consumers #37240, #37249, #37351 and #37355, rest on two statements without a route here. §6 and §7 do not.
- **§10(c) is new (G3).** Its route uses the freeness of R(m + 1) over the twisted image of R(dep). This is elementary, but no source states it. If the design finds a gap, §10(c) can be dropped without affecting any consumer.
- **Weights and bounds in Lean.**
  - Weights are real (p^(j−m)), while the bounds Λ, κ and B and the integer weights are natural numbers. The statements mix ℝ, ℕ, floors and ceilings: §9(a) and §11(b) use ⌈iMθ⌉ and ⌊iθ/(2m + 2)⌋.
  - The carrier for lower-closed sets and for the off-S variables Z_v in §7(b) needs care.
- **Names (G6).** "Zero estimate", "elimination theorem", "Frobenius image" and "Witt lift" collide with established uses on main and in the filed consumers.
- **Source quality.** AAC26 is machine-written. Its statements in DIE/ArithmeticCondition.lean and DIE/FactorialConditionMonicCondition.lean were compared with the filed statements (report) and agree. The generalisations G1–G4 are this triage's.
- **No unreadable source.** Every cited text was read legally, so nothing blocks the design on sources.
