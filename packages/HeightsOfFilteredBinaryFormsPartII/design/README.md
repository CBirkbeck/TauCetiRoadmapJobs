# Roadmap: heights of filtered binary forms, part II

**Summary.** Let 𝔄 be an arithmetic Gaussian geometry over ℚ, of mass 1, on a coordinate alphabet, and deg an Arakelov degree on 𝔄. HeightsOfFilteredBinaryForms attaches to *integral data* E — k distinct points of P¹(ℚ), given by integer matrices m_v of determinant 1 with entries at most H, and at each point a filtration z_v of Sub(1) with finitely many step-generated values and integer steps within R_v — its sections S(e), its specialisations spec_p at the points p off the points of E, and its saturated filtration h_E with fibres h_E(p). This Part II measures these objects at integer points p ∈ ℤ² and under reduction modulo the primes P, through the filtration height D and its changed forms D_ν, and assembles the results, with three estimates of ArakelovDegreesOnArithmeticGaussianGeometriesPartII, into ten estimates at one constant. Write ΣR = Σ_v R_v and ht p = log max(abs p₁, abs p₂).

The headline theorems:

- *Good reduction of sections.* There are e_P ≥ 0 with Σ_(P∈s) e_P·log P ≤ 2ΣR·(Σ_v D(z_v) + 90·(ΣR)²·log(2HΣR)) for every finite set s of primes, such that at every prime P where E has reduced data E′, ‖h_(E′)(p′)‖² = ‖h_E(p)‖² + 2e_P for all nonzero p and p′, and d(red_P∘spec_p(E), spec_(p̄)(E′))² ≤ 4ΣR·e_P for every p ∈ ℤ² whose reduction is off the points of E′.
- *Heights at coprime points.* If p ∈ ℤ² has coprime coordinates and is off the points of E, then D(spec_p) ≤ Σ_v D(z_v) + (ΣR)²·ht p + 920·(ΣR)²·log(2HΣR). More precisely, for every change of integral structure ν away from the primes of the values u_v(p) of the points at p, ht p·r(spec_p)² − Σ_v D_ν(z_v) is at most Σ_v m(u_v(p); spec_p, z_v) − D_ν(spec_p), up to an explicit error and terms that measure how far log abs(u_v(p)) falls below ht p; here m(u; y, z) is a local pairing at the primes dividing u, and r(y) is the standard deviation of the rank measure of y.
- *Fibres at coprime points.* For every p with coprime coordinates, h_E(p) has D(h_E(p)) ≤ Λ, and there are reduction errors err_P ≥ 0 with Σ_(P∈s) err_P·log P ≤ Λ and d(red_P∘h_E(p), h_(E′)(p̄))² ≤ 4ΣR·err_P, where Λ = 1856·(ΣR + 1)²·(Σ_v D(z_v) + (ΣR + 1)²·(log(2H(ΣR + 1)) + ht p)).
- *The ten estimates.* On every alphabet in which each size that occurs occurs at infinitely many coordinates, and for every 𝔄 there whose invariant filtrations are constant — in particular for every 𝔄 on the mixed alphabet — every Arakelov degree satisfies the ten estimates at every C ≥ 1856, in particular at C = 2000.

How it sits in Tau Ceti. HeightsOfFilteredBinaryForms gives the data, their sections, hull families and saturated filtration, and the bounds for sections with the constant 90. ArakelovDegreesOnArithmeticGaussianGeometriesPartII gives the calculus of degree defects, filtration heights, changes of integral structure and the three estimates that join the seven proved here. ArithmeticGaussianGeometriesPartII gives the residue data at the primes and the places with their scalar conditions, and LatticeSystemsWithRealScalingAndPlaces the local heights and the pairing b at a place. ContinuousRankLatticesAndFiltrations gives the filtrations, their moments and their distance.

## How to read the build

The layers below are in build order.

- Layer 1 proves three lemmas without arithmetic: a distance bound for bounded filtrations, a lower bound for local heights from a containment, and rules for congruences, rates and chains in closed systems.
- Layer 2 proves one-prime lemmas for every saturated realisation: scaled levels of a dilated filtration lie in a scaled place point, an image bound at a point, and a comparison of jets at one prime.
- Layer 3 is the calculus of reduction errors: step-generated subspaces controlled in degree and in distance after reduction, and the operations that keep this control.
- Layer 4 treats the values u_v(p) of the points at integer points, the local pairing m(u; y, z), and multiplication by the linear form of a coprime point.
- Layers 5–9 prove the five estimates at integer points: good reduction of sections (Layer 5), heights at coprime points (Layer 6), fibres at coprime points (Layer 7), the place function at a prime (Layer 8), and the inequality at 0, 1, ∞ and a/c (Layer 9).
- Layer 10 defines the ten estimates at a constant C and proves them at every C ≥ 1856.

## Conventions

- **The setting.** 𝔄 is an arithmetic Gaussian geometry (ArithmeticGaussianGeometriesPartII §5.1) on a coordinate alphabet (EntropyProfilesAndGaussianModels §1.1), with Gaussian geometry (M, F, ·) over ℚ of mass 1, module W and lattices Sub(ι) = Sub_M(ι). deg is an Arakelov degree on 𝔄 (ArakelovDegreesOnArithmeticGaussianGeometries §2.1). The notation is that of ArakelovDegreesOnArithmeticGaussianGeometriesPartII (Conventions, §§2.1, 3.1–3.3):
  - step-generated subspaces, fsg filtrations, the integral and rational degree defects δ and δ_ℚ, λ(m) = m·log(2m) with λ(0) = 0, ht p for p ∈ ℤ² with ht 0 = 0, and the matrix m_p of multiplication by p₂X − p₁ on the polynomials of degree less than e;
  - the filtration height D(y) = −∫ deg(y_a) da of an fsg filtration y;
  - changes of integral structure ν, with support supp ν, points n_ℓ ∈ X_ℓ of index 0, deg_ν and D_ν; the trivial change gives deg and D;
  - at each prime ℓ: the closed system T_ℓ over ℤ with unit lattice o_ℓ and relative size rel_ℓ, satisfying the scalar condition at ℓ (A5); the saturated realisation r_ℓ; the space X_ℓ, the point map ev_ℓ and the pairing b^ℓ; the image defects ldef_ℓ and gdef; and h_ℓ(S, n) = h(r_ℓ(S), n), the local height of LatticeSystemsWithRealScalingAndPlaces §13.1 of the pure subspace r_ℓ(S);
  - at each prime P: the residue data (N_P, red_P) over F̄_P, an infinite field, and the reduced filtrations red_P∘y (ArithmeticGaussianGeometriesPartII §4.1).
- **Filtrations.** y_a is the value at a, m(y) the first moment, ⟨y, z⟩ = M(y, z) the pairing and ‖y‖ = ⟨y, y⟩^(1/2) the norm, d the distance and y ⊞ z = y ∗ z the box sum (ContinuousRankLatticesAndFiltrations §§4.3, 5.1 and 7.1, ContinuousRankLatticesAndFiltrationsPartII §7.2). const_c, 1_S, shift_c, the dilation ξ·y, trunc_A and disc_(δ,θ) are those of ContinuousRankLatticesAndFiltrations §§3.2 and 3.3. The centred filtration is y° = shift_(−m(y))(y), and r(y) = ‖y°‖, so r(y)² = ‖y‖² − m(y)² at mass 1. For R ∈ ℕ, y has *integer steps within R* if y_a = y_⌈a⌉ for every a, y_(−R) = ⊤ and y_(R+1) = ⊥ (ArakelovDegreesOnArithmeticGaussianGeometriesPartII, Conventions); then abs(m(y)) ≤ R·val(⊤) and, at total rank 1, r(y) ≤ R. Witness: for a line S of K² with normalised dimension, 1_S has integer steps within 1, m(1_S) = 1/2, ‖1_S‖² = 1/2 and r(1_S)² = 1/2 − 1/4 = 1/4.
- **Data.** Integral data E at k points (HeightsOfFilteredBinaryForms §8.1) consist of integer matrices m_v of determinant 1 with pairwise non-proportional first rows, fsg filtrations z_v and radii R_v ∈ ℕ within which z_v has integer steps; H is the largest absolute value of an entry of the m_v (H = 0 for k = 0), and ΣR = Σ_v R_v. Their sections S(e), the stacked jet map co_e and Λ_E, the increments ρ_e = rank S(e) − rank S(e − 1), the level index n(a) and the specialisation spec_p, the generated sections G(e, e′), the hull families H_e and the saturated filtration h_E with its fibres h_E(p) are those of HeightsOfFilteredBinaryForms §§4.1, 4.4, 4.5, 5.1 and 5.4, over ℚ. Reduced data E′ at a prime P and δ_P(e) are those of HeightsOfFilteredBinaryForms §§8.1 and 8.2, and the same objects for E′ are taken over F̄_P in N_P. A point p ∈ ℤ² is read in ℚ², and its reduction p̄ in F̄_P².
- **Values at integer points.** For p ∈ ℤ², u_v(p) = m_(v,00)·p₁ + m_(v,01)·p₂ ∈ ℤ is the value at p of the linear form of the first row of m_v. A nonzero p is off the points of E exactly when no u_v(p) vanishes, and π_v(p) = max(ht p − log abs(u_v(p)), 0) for such p. Witness: the point 1 is given by the first row (1, −1); at p = (2, 3), u(p) = −1 and π(p) = log 3.
- **Logarithms and valuations.** log 0 = 0 (Mathlib `Real.log_zero`), so 0·log 0 = 0. v_ℓ is the ℓ-adic valuation of Mathlib `padicValInt`, with v_ℓ(0) = 0 (`padicValInt.zero`).
- **Error terms.** Err₅(C; k, R, H) = C·k³·R²·log(2H) + C·(kR)²·log(2kR). For integral data E and p ∈ ℤ², Λ₇(C; E, p) = C·(ΣR + 1)²·(Σ_v D(z_v) + (ΣR + 1)²·(log(2H·(ΣR + 1)) + ht p)).
- **The quantity a.** For fsg y, z, natural numbers R′, R and a rational x ≠ 0, a(y, z; R′, R, x) is the quantity of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §8.1 (*Quantities*), built from the row towers S₀(z, R) and t_R(x) of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.7(c). Only its definition is used here.
- **Clauses.** A *clause at C* is a statement that depends on a real constant C. The clauses 4–9 are numbered as the estimates (4)–(9) of Layer 10.
- **Names.** "Good reduction of sections" is a statement about the sections of integral data, not good reduction of a variety. "The inequality at 0, 1, ∞, a/c" is not the four-point condition of hyperbolic or tree metrics. The local pairing m(u; y, z) of 4.2 is not the first moment m(y). The place function at a prime of Layer 8 is a statement about the pairing b^ℓ, not a place of a number field.
- **Routes.** Every route below is complete from Mathlib, the cited sections of the other roadmaps and earlier sections, except 9.2, whose route is outlined and names the step that carries the difficulty. The cited statements whose routes are outlined in their own roadmaps are LatticeSystemsWithRealScalingAndPlaces §§13.3(a), (b) and 13.5; they enter through ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.2–3.4 and 4.1, through HeightsOfFilteredBinaryForms Layer 8, and through 6.2 and 8.3, which use LatticeSystemsWithRealScalingAndPlaces §13.5 directly.
- **Generality.** Layer 1 holds for every continuous rank lattice and every closed system, Layer 2 for every saturated realisation one prime at a time, and Layers 3–9 for every arithmetic Gaussian geometry on every coordinate alphabet and every Arakelov degree. The estimate (3) of Layer 10 needs the hypotheses of ArakelovDegreesOnArithmeticGaussianGeometriesPartII Layer 7: an alphabet on which every size that occurs occurs at infinitely many coordinates, and a geometry whose 𝒢-invariant filtrations are constant. No statement is restricted to good primes.
- **Sources.** AAC26 locates statements and routes. In its folder projects/11-abc-roth-subspace-class-groups/src/P/: MDD, FH and BSF are MapDegreeDefects, FiltrationHeights and BoundedStepFiltrations in Framework/ArakelovDegreeBounds; LDP = LocalDegreesAtPrimes/PrimeWeightedDegrees; BFI = GaussianGeometryEstimates/BoundedFiltrationIntegrals; PHM = Framework/PointHyperplaneModels. None of its machine-made identifiers is used, and the statements here are self-contained.

## Layer 1: Distances of step filtrations and rules in closed systems

This layer uses no arithmetic. Each section is stated at the generality of its own subject, and each says where it belongs.

### 1.1 The distance of bounded filtrations

Let L be a continuous rank lattice (ContinuousRankLatticesAndFiltrations §1.1), R ≥ 0, and x, y L² filtrations of L *bounded by R*: x_a = y_a = ⊤ for a ≤ −R and x_a = y_a = ⊥ for a > R. Prove:

- (a) The joint rank measure ν_(x,y) is carried by [−R, R]², and d(x, y)² ≤ 2R·∫ rd(x_a, y_a) da.
- (b) ∫ rel(x_a, y_a) da − ∫ rel(y_a, x_a) da = m(x) − m(y). Consequently, if m(x) = m(y), then d(x, y)² ≤ 4R·∫ rel(y_a, x_a) da.
- (c) If R ∈ ℕ and x, y have integer steps within R, then ∫ rd(x_a, y_a) da = Σ_(−R<i≤R) rd(x_i, y_i) and ∫ rel(y_a, x_a) da = Σ_(−R<i≤R) rel(y_i, x_i).

Route:

- (a) The rank measure of x is carried by [−R, R], since val(x_a) is val(⊤) for a ≤ −R and 0 for a > R; so is that of y, and the marginals of ν_(x,y) are the two rank measures (ContinuousRankLatticesAndFiltrations §4.3). On the support, abs(s − t) ≤ 2R, so d(x, y)² = ∫ (s − t)² dν_(x,y) ≤ 2R·∫ abs(s − t) dν_(x,y) = 2R·∫ rd(x_a, y_a) da (ContinuousRankLatticesAndFiltrations §§5.1(b) and 5.2).
- (b) ContinuousRankLatticesAndFiltrations §5.1(a) at r = 0, for (x, y) and for (y, x), gives ∫ rel(x_a, y_a) da = ∫ max(s − t, 0) dν_(x,y) and ∫ rel(y_a, x_a) da = ∫ max(t − s, 0) dν_(x,y); their difference is ∫ (s − t) dν_(x,y) = m(x) − m(y). If the moments agree, the two integrals are equal, so ∫ rd(x_a, y_a) da = 2·∫ rel(y_a, x_a) da, and (a) applies.
- (c) The integrands are constant on each (i − 1, i] and vanish for a ≤ −R and a > R.

*Needs:* ContinuousRankLatticesAndFiltrations §§3.1, 3.2, 4.3, 5.1 and 5.2.

**Checks.**

- *The constant 2R is attained.* In the subspaces of K² with normalised dimension, let x be ⊤ on (−∞, −R], a line ℓ₁ on (−R, R] and ⊥ after, and y the same with a second line ℓ₂. Then ν_(x,y) = (δ_(R,−R) + δ_(−R,R))/2, so d(x, y)² = 4R², while ∫ rd(x_a, y_a) da = 2R·rd(ℓ₁, ℓ₂) = 2R and ∫ rel(y_a, x_a) da = 2R·(1/2) = R. Both bounds read 4R² ≤ 4R².
- *Equal moments are needed in (b).* For x = const_1 and y = const_0, both bounded by 1 at total rank 1, d(x, y)² = 1 while rel(y_a, x_a) = 0 for every a, since y_a ⊆ x_a. The bound of (a) reads 1 ≤ 2·1·∫ rd(x_a, y_a) da = 2.

(AAC26, PHM/ModelAxioms/DistLeMeasure.lean, which has (a) and (b) for filtrations bounded by R.) This section belongs with ContinuousRankLatticesAndFiltrations Layer 5, which does not state it; it is stated here in a section of its own.

### 1.2 Local heights from a containment

Let T be a closed system over a commutative ring (LatticeSystemsWithRealScalingAndPlaces §4.1), S a pure subspace in ι coordinates, n a lattice in one coordinate and φ ≥ 0. Prove:

    φ·lr(S) − rel(S, scale_φ(n^ι)) ≤ h(S, n),

where h is the local height of LatticeSystemsWithRealScalingAndPlaces §13.1. In particular, if a closed Y ⊆ S lies in scale_φ(n^ι), then φ·lr(S) − rel(S, Y) ≤ h(S, n).

Route: the bracket B_φ(S, n) = φ·lr(S) − rel(scale_(−φ)(S), n^ι) increases to h(S, n) (LatticeSystemsWithRealScalingAndPlaces §13.1(a)), so it is at most h(S, n). scale_φ is an order automorphism of the closed subspaces that preserves rel, commutes with powers and maps n^ι to (scale_φ n)^ι (LatticeSystemsWithRealScalingAndPlaces §4.4(a)–(c)), so rel(scale_(−φ)(S), n^ι) = rel(S, scale_φ(n^ι)). The second claim holds because rel decreases in its second argument (ContinuousRankLatticesAndFiltrations §10.1).

*Needs:* LatticeSystemsWithRealScalingAndPlaces §§4.1, 4.4 and 13.1; ContinuousRankLatticesAndFiltrations §10.1; and LatticeSystemsWithRealScalingAndPlaces §13.2 in a Check.

**Checks.**

- *Shifted unit lattices.* In one coordinate, S = o and n = shift_c(o) with c ≥ 0 have h(o, n) = c (LatticeSystemsWithRealScalingAndPlaces §13.2, Checks). The left side is φ − rel(o, scale_(φ−c)(o)) = φ − max(φ − c, 0) = min(φ, c), which is at most c, with equality for φ ≥ c.
- *The direction of the scaling.* With scale_(−φ)(n^ι) in place of scale_φ(n^ι), the claim would fail at S = n = o and φ = 1: the left side would be 1 − rel(o, shift_1(o)) = 1, while h(o, o) = 0.

(AAC26, BSF/PadicValIntLog.lean and FH/PadicValIntBound.lean, for the realisations of an arithmetic Gaussian geometry.) This section belongs with LatticeSystemsWithRealScalingAndPlaces Layer 13, which does not state it; it is stated here in a section of its own.

### 1.3 Congruences, rates and chains in closed systems

Let T be a closed system over a commutative ring, ι, κ finite, and integers act on T through ℤ → R. Prove, for closed subspaces in the coordinates indicated:

- (a) *Congruences.* Suppose T satisfies a v-scalar condition (LatticeSystemsWithRealScalingAndPlaces §4.2). If t, t′ are integer κ × ι matrices, c ≠ 0 an integer dividing every entry of t − t′, and Y ⊆ o^ι, then tY ⊆ t′Y + scale_(v(c))(o^κ).
- (b) *The rate identity.* If I is pure in ι coordinates, Y ⊆ I and q ≥ 0, then rel(I, Y + scale_q(I)) + rel(Y, scale_q(o^ι)) = q·lr(I). In particular both terms are finite.
- (c) *Comparison.* If I, I′ are pure in ι coordinates with lr(I) = lr(I′), Y ⊆ I, Y′ ⊆ I′, q ≥ 0 and Y + scale_q(o^ι) = Y′ + scale_q(o^ι), then rel(I, Y + scale_q(I)) = rel(I′, Y′ + scale_q(I′)).
- (d) *Iteration.* If I, Y are closed in ι coordinates, q ≥ 0 and n ∈ ℕ, then rel(I, Y + scale_(nq)(I)) ≤ n·rel(I, Y + scale_q(I)).
- (e) *Chains.* If H_0 ⊆ H_1 ⊆ ⋯ are pure in ι coordinates, Z is closed with H_0 ⊆ Z, q ≥ 0, and scale_q(H_(i+1)) ⊆ H_i + Z for every i, then rel(H_n, Z) + q·lr(H_0) ≤ q·lr(H_n) for every n.

Route:

- (a) Write t = t′ + c·s with s an integer matrix. For y ∈ Y, s·y lies in o^κ, since o is a submodule of W (LatticeSystemsWithRealScalingAndPlaces §3.1, (L1)), and c·o^κ = scale_(v(c))(o^κ) by the scalar condition.
- (b) Purity gives I ∩ scale_q(o^ι) = scale_q(I), so Y ∩ scale_q(o^ι) = Y ∩ scale_q(I), and rel(Y, scale_q(o^ι)) = rel(Y, scale_q(I)) = rel(Y + scale_q(I), scale_q(I)) (ContinuousRankLatticesAndFiltrations §10.1, axioms (ii) and (iv)). Axiom (iii) along scale_q(I) ⊆ Y + scale_q(I) ⊆ I, and rel(I, scale_q(I)) = q·lr(I) for pure I (LatticeSystemsWithRealScalingAndPlaces §5.3(b)), give the identity.
- (c) By (b), each side is q·lr minus rel(Y, scale_q(o^ι)) = rel(Y + scale_q(o^ι), scale_q(o^ι)), respectively the same for Y′, and these agree.
- (d) Induction on n. By the triangle inequality for rel, rel(I, Y + scale_((n+1)q)(I)) is at most rel(I, Y + scale_(nq)(I)) + rel(Y + scale_(nq)(I), Y + scale_((n+1)q)(I)). The second term equals rel(scale_(nq)(I), Y + scale_((n+1)q)(I)), which is at most rel(scale_(nq)(I), scale_(nq)(Y) + scale_((n+1)q)(I)) because scale_(nq)(Y) ⊆ Y, and this is rel(I, Y + scale_q(I)) because scale_(nq) preserves rel and commutes with sums (LatticeSystemsWithRealScalingAndPlaces §4.4(a)–(c), ContinuousRankLatticesAndFiltrations §10.1).
- (e) Induction on n; for n = 0, rel(H_0, Z) = 0. For the step, rel(H_(n+1), Z) ≤ rel(H_(n+1), H_n + Z) + rel(H_n, Z). The hypothesis gives H_n + scale_q(H_(n+1)) ⊆ H_n + Z, so the first term is at most rel(H_(n+1), H_n + scale_q(H_(n+1))) = q·lr(H_(n+1)) − rel(H_n, scale_q(o^ι)) by (b), and rel(H_n, scale_q(o^ι)) = q·lr(H_n) by purity (LatticeSystemsWithRealScalingAndPlaces §5.3(b)).

*Needs:* LatticeSystemsWithRealScalingAndPlaces §§3.1, 4.1, 4.2, 4.4 and 5.3; ContinuousRankLatticesAndFiltrations §10.1.

**Checks.**

- *(a) at a scalar.* Under the scalar condition at 2, t = (2), t′ = (0) and c = 2 give 2·o = scale_1(o) ⊆ scale_(v₂(2))(o) = scale_1(o), an equality.
- *(b) at the unit lattice.* For I = o in one coordinate and Y = 0, (b) reads rel(o, scale_q(o)) + 0 = q.
- *(d) at shifted unit lattices.* For I = o and Y = scale_a(o) with a ≥ 0, Y + scale_(nq)(o) = scale_(min(a, nq))(o), and (d) reads min(a, nq) ≤ n·min(a, q), with equality for n = 1 and for a ≤ q.
- *(e) at one step.* For the chain 0 ⊆ o ⊆ o ⊆ ⋯ and Z = scale_q(o), (e) reads rel(o, scale_q(o)) + 0 ≤ q, an equality.

(AAC26, FH/RelLeENNReal.lean for (a)–(e), stated for the closed systems of an arithmetic Gaussian geometry.) This section belongs with LatticeSystemsWithRealScalingAndPlaces Layers 4 and 5, which do not state it; it is stated here in a section of its own.

### Examples

Two filtrations at two lines of K², where the distance bound is an equality; shifted unit lattices in one coordinate, where the containment bound is min(φ, c) ≤ c and the iteration bound is min(a, nq) ≤ n·min(a, q).

### Dependencies

1.1 uses ContinuousRankLatticesAndFiltrations §§3.1, 3.2, 4.3, 5.1 and 5.2. 1.2 uses LatticeSystemsWithRealScalingAndPlaces §§4.1, 4.4 and 13.1 and ContinuousRankLatticesAndFiltrations §10.1, and LatticeSystemsWithRealScalingAndPlaces §13.2 in a Check. 1.3 uses LatticeSystemsWithRealScalingAndPlaces §§3.1, 4.1, 4.2, 4.4 and 5.3 and ContinuousRankLatticesAndFiltrations §10.1.

## Layer 2: One-prime lemmas for saturated realisations

Throughout, A is a commutative ring, M a system of mass 1 over a commutative A-algebra, read over A (ArithmeticGaussianGeometriesPartII §1.1), T a closed system over A, and r a saturated realisation of M in T (ArithmeticGaussianGeometries §2.1), with image defect ldef_r(t, S) = rel_T(r(tS), t·r(S)) (ArithmeticGaussianGeometriesPartII, Layer 3) and h_r(S, n) = h(r(S), n). On one coordinate r is a realisation of the continuous rank lattice Sub_M(1) of total rank 1, and (T, r, X, Λ) is the place it gives (LatticeSystemsWithRealScalingAndPlaces §§11.1 and 12.2(a)), with point map ev. ℓ is a prime and v_ℓ the ℓ-adic valuation. These statements are made one prime at a time, so that they apply wherever such a realisation occurs: at every prime of an arithmetic Gaussian geometry, and at the places of a number field.

### 2.1 Scaled levels of a dilated filtration

Suppose T satisfies the scalar condition at ℓ (LatticeSystemsWithRealScalingAndPlaces §4.2). Let z be a finite-step L² filtration of Sub_M(1), u ≠ 0 an integer and ω = v_ℓ(u). Prove, for real R and β and for j ∈ ℕ:

- (a) scale_(ωβ)(r(z_(R−β))) ⊆ scale_(Rω)(Λ(ω·z)) = scale_((R − m(z))·ω)(ev(ω·z)).
- (b) u^j·r(z_(R−j)) = scale_(jω)(r(z_(R−j))), and so u^j·r(z_(R−j)) ⊆ scale_((R − m(z))·ω)(ev(ω·z)).

Route:

- (a) For ω = 0, ω·z = const_0, Λ(const_0) = o (LatticeSystemsWithRealScalingAndPlaces §12.2(b)) and r(z_(R−β)) ⊆ o by (R1). For ω > 0, ω·z is finite-step with (ω·z)_(ω(R−β)) = z_(R−β) (ContinuousRankLatticesAndFiltrations §3.3), so scale_(−ω(R−β))(r(z_(R−β))) ⊆ Λ(ω·z), which is the least upper bound of the scale_(−γ)(r((ω·z)_γ)) (LatticeSystemsWithRealScalingAndPlaces §12.2). Apply the order automorphism scale_(Rω) and the flow law (LatticeSystemsWithRealScalingAndPlaces §4.4(a)). Finally ev(ω·z) = scale_(m(ω·z))(Λ(ω·z)) with m(ω·z) = ω·m(z) (LatticeSystemsWithRealScalingAndPlaces §12.2(b), ContinuousRankLatticesAndFiltrations §4.4).
- (b) v_ℓ(u^j) = j·ω (Mathlib `padicValInt.mul`), and the scalar condition gives q·C = scale_(v_ℓ(q))(C) for closed C; then (a) with β = j.

*Needs:* ArithmeticGaussianGeometriesPartII §1.1; ArithmeticGaussianGeometries §2.1; LatticeSystemsWithRealScalingAndPlaces §§4.2, 4.4, 11.1 and 12.2; ContinuousRankLatticesAndFiltrations §§3.3 and 4.4; Mathlib `padicValInt.mul`.

**Checks.**

- *Constant filtrations.* For z = const_c, (ω·z)° = const_0 and ev(ω·z) = o. The level z_(R−β) is ⊤ exactly when β ≥ R − c, and then (a) reads scale_(ωβ)(o) ⊆ scale_((R−c)·ω)(o), true exactly because ωβ ≥ (R − c)·ω; at the other levels r(⊥) = 0. So the shift (R − m(z))·ω in (a) cannot be replaced by a larger one: at β = R − c the containment would fail.
- *ω = 0.* For u = ±1, or ℓ not dividing u, (b) reads r(z_(R−j)) ⊆ o.

(AAC26, BSF/PadicValIntLog.lean and FH/PadicValIntBound.lean, for the realisations of an arithmetic Gaussian geometry.)

### 2.2 The image bound at a point

Let t be a κ × ι matrix over A, S ∈ Sub_M(ι), n a lattice in one coordinate of T and ϑ ≥ 0, and suppose t·r(S) ⊆ scale_ϑ(n^κ). Prove:

    ϑ·rank(tS) − h_r(tS, n) ≤ ldef_r(t, S)   in (−∞, ∞].

Route: r(tS) is pure with lr(r(tS)) = rank(tS) (R1), and it contains t·r(S) (R4). If ldef_r(t, S) = ∞ there is nothing to prove. Otherwise rel(r(tS), scale_ϑ(n^κ)) ≤ rel(r(tS), t·r(S)) = ldef_r(t, S), since rel decreases in its second argument (ContinuousRankLatticesAndFiltrations §10.1). Then 1.2 with S = r(tS) and φ = ϑ gives ϑ·rank(tS) − rel(r(tS), scale_ϑ(n^κ)) ≤ h_r(tS, n).

*Needs:* 1.2; ArithmeticGaussianGeometries §2.1; ArithmeticGaussianGeometriesPartII §1.1; ContinuousRankLatticesAndFiltrations §10.1; and ArithmeticGaussianGeometriesPartII §3.2 in a Check.

**Checks.**

- *A scalar.* Under the scalar condition at ℓ, take t = (ℓ), S = W, n = o and ϑ = 1: t·r(W) = ℓ·o = scale_1(o). The claim reads 1 − h(o, o) = 1 ≤ ldef_r((ℓ), W) = 1 (ArithmeticGaussianGeometriesPartII §3.2, Checks), an equality.
- *ϑ = 0.* The claim reads −h_r(tS, n) ≤ ldef_r(t, S) whenever t·r(S) ⊆ n^κ; for n = o and t = 1 it is −h(r(S), o) = 0 ≤ 0.

(AAC26, BSF/PadicValIntLog.lean, for the evaluation maps of an arithmetic Gaussian geometry.) This section belongs with ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.2, which states the one-prime forms of local heights along saturated realisations and does not state this bound; it is stated here in a section of its own.

### 2.3 The jet comparison at one prime

Suppose A = ℤ and T satisfies the scalar condition at ℓ. For e, n ∈ ℕ and u ∈ ℤ write ev_u for the integer row (u^i)_(i<e), the evaluation at (u, 1) of the forms of Form_e of HeightsOfFilteredBinaryForms (Conventions), so that ev_0 = (1, 0, …, 0) is the evaluation at the point 0; trunc for the n × e matrix that keeps the first n coordinates (and sets the others to 0 when n > e); and σ for the n × n matrix of multiplication by X on n-jets, (c_0, …, c_(n−1)) ↦ (0, c_0, …, c_(n−2)). Let u ≠ 0, ω = v_ℓ(u), and:

- Γ ∈ Sub_M(e) with rank(ev_u Γ) = rank(ev_0 Γ);
- H ∈ Sub_M(n) with trunc·Γ ⊆ H and σ·H ⊆ H;
- U_0 ⊆ U_1 ⊆ ⋯ in Sub_M(1) with U_i = W for i ≥ n;
- 𝔫 closed in one coordinate of T with scale_(iω)(r(U_i)) ⊆ 𝔫 for 0 ≤ i ≤ n.

Prove:

    rel(r(ev_u Γ), 𝔫) + ω·rank(H ∩ ∏_(j<n) U_j) ≤ n·ldef_r(ev_0, Γ) + ω·rank H   in [0, ∞].

Route, writing ev_u also for the row (u^i)_(i<n) on W^n:

- *Truncation.* The row ev_u on W^e minus ev_u·trunc has entries 0 or u^i with i ≥ n, all divisible by u^n, and r(Γ) ⊆ o^e. So 1.3(a) with c = u^n, v_ℓ(u^n) = nω, gives ev_u·r(Γ) ⊆ ev_u·trunc·r(Γ) + scale_(nω)(o), and trunc·r(Γ) ⊆ r(trunc·Γ) ⊆ r(H) by (R4).
- *Evaluation at u against evaluation at 0.* Put I = r(ev_u Γ) and I′ = r(ev_0 Γ), pure with equal local ranks by (R1) and the rank hypothesis, and Y = ev_u·r(Γ) ⊆ I, Y′ = ev_0·r(Γ) ⊆ I′ (R4). The entries of ev_u − ev_0 are divisible by u, so 1.3(a) in both directions gives Y + scale_ω(o) = Y′ + scale_ω(o). Then 1.3(d) and 1.3(c) give rel(I, Y + scale_(nω)(I)) ≤ n·rel(I′, Y′ + scale_ω(I′)) ≤ n·rel(I′, Y′) = n·ldef_r(ev_0, Γ).
- *The jets.* Put F_i = H ∩ ∏_(j<n) U_(j+i), increasing in i with F_n = H, and H_i = r(F_i), pure with lr(H_i) = rank F_i. Let Z = o^n ∩ ev_u⁻¹(𝔫), closed by LatticeSystemsWithRealScalingAndPlaces §4.1, (C1). Then:
  - H_0 ⊆ Z: r(∏_j U_j) = ∏_j r(U_j) (ArithmeticGaussianGeometriesPartII §3.1(a)), and ev_u sends a vector with coordinates c_j ∈ r(U_j) to Σ_j u^j·c_j ∈ Σ_j scale_(jω)(r(U_j)) ⊆ 𝔫, by the scalar condition;
  - scale_ω(H_(i+1)) = u·H_(i+1) ⊆ σ·H_(i+1) + (u·1 − σ)·H_(i+1). The first term lies in r(σ·F_(i+1)) ⊆ H_i by (R4), because σ·H ⊆ H and σ maps ∏_j U_(j+i+1) into ∏_j U_(j+i). The second term lies in o^n, since o is a submodule, and the row ev_u·(u·1 − σ) is (0, …, 0, u^n), so 1.3(a) with c = u^n maps it into scale_(nω)(o) = scale_(nω)(r(U_n)) ⊆ 𝔫 (ArithmeticGaussianGeometries §2.1(d)); so it lies in Z.
  1.3(e) then gives rel(r(H), Z) ≤ ω·(rank H − rank F_0), and rel(ev_u·r(H), 𝔫) = rel(r(H), ev_u⁻¹(𝔫)) ≤ rel(r(H), Z) (ContinuousRankLatticesAndFiltrations §10.1, axiom (iv) and monotonicity).
- *Assembly.* By the triangle inequality, rel(I, 𝔫) ≤ rel(I, Y + scale_(nω)(I)) + rel(Y + scale_(nω)(I), 𝔫). By the truncation step, Y + scale_(nω)(I) ⊆ ev_u·r(H) + scale_(nω)(o), and since scale_(nω)(o) ⊆ 𝔫, rel(ev_u·r(H) + scale_(nω)(o), 𝔫) = rel(ev_u·r(H), 𝔫). Add the two bounds.

*Needs:* 1.3; ArithmeticGaussianGeometries §2.1; ArithmeticGaussianGeometriesPartII §§1.1 and 3.1; LatticeSystemsWithRealScalingAndPlaces §§4.1 and 4.2; ContinuousRankLatticesAndFiltrations §10.1; Mathlib `padicValInt.mul`.

**Checks.**

- *ω = 0.* The hypothesis on 𝔫 at i = n gives o = r(W) ⊆ 𝔫, so the left side is 0 + 0 and the claim reads 0 ≤ n·ldef_r(ev_0, Γ).
- *One coordinate.* Take e = n = 1, Γ = W, H = W (σ = 0 on W^1), U_0 ⊆ U_1 = W and 𝔫 = r(U_0) + scale_ω(o). Here ev_u = ev_0 = (1) and ldef_r((1), W) = 0. By 1.3(b), rel(o, r(U_0) + scale_ω(o)) = ω − ω·rank U_0, so the claim reads ω − ω·rank U_0 + ω·rank U_0 ≤ ω, an equality.

(AAC26, FH/Shift.lean for the truncation, evaluation and jet steps, FH/RelLeENNReal.lean for the rules of 1.3, FH/PadicValIntBound.lean for the assembly, for the realisations of an arithmetic Gaussian geometry.)

### Examples

Constant filtrations, whose dilated place points are o and whose scaled levels show that the shift (R − m(z))·ω is exact; the scalar ℓ, whose image bound is an equality; jets in one coordinate, where the jet comparison is an equality.

### Dependencies

2.1 uses ArithmeticGaussianGeometriesPartII §1.1, ArithmeticGaussianGeometries §2.1, LatticeSystemsWithRealScalingAndPlaces §§4.2, 4.4, 11.1 and 12.2, ContinuousRankLatticesAndFiltrations §§3.3 and 4.4 and Mathlib. 2.2 uses 1.2, ArithmeticGaussianGeometries §2.1, ArithmeticGaussianGeometriesPartII §1.1 and ContinuousRankLatticesAndFiltrations §10.1, and ArithmeticGaussianGeometriesPartII §3.2 in a Check. 2.3 uses 1.3, ArithmeticGaussianGeometries §2.1, ArithmeticGaussianGeometriesPartII §§1.1 and 3.1, LatticeSystemsWithRealScalingAndPlaces §§4.1 and 4.2, ContinuousRankLatticesAndFiltrations §10.1 and Mathlib.

## Layer 3: Reduction errors

Throughout Layers 3–10, 𝔄 and deg are as in the Conventions. This layer controls a step-generated subspace at once in degree and, after reduction, in distance to a prescribed subspace at each prime.

### 3.1 Controlled subspaces

Let 𝒫 be a set of primes and X = (X_P)_(P∈𝒫) a family with X_P ∈ Sub_(N_P)(ι). For a real β and a function ε from the primes to [0, ∞), a step-generated S ∈ Sub(ι) is *β-controlled with errors ε against X* if:

- Σ_(P∈s) ε_P·log P − deg S ≤ β for every finite set s of primes;
- rd(red_P(S), X_P) ≤ 2·ε_P for every P ∈ 𝒫, the rank distance taken in N_P.

Prove, for S β-controlled with errors ε against X:

- (a) −deg S ≤ β, Σ_(P∈s) ε_P·log P ≤ β for every finite s, and S is β′-controlled with the same errors for every β′ ≥ β.
- (b) *Powers.* For a finite J, S^J ∈ Sub(ι × J) is (card J·β)-controlled with errors card J·ε against (X_P^J)_P.
- (c) *Free summands.* For a finite κ, W^κ ⊕ S is β-controlled with errors ε against (W^κ ⊕ X_P)_P.
- (d) *Images and kernels.* Let t be an integer κ × ι matrix with every abs(t_ki) ≤ N for a real N ≥ 1, and c(t) = card κ·log N + 2λ(card ι + card κ). Then tS and S ∩ ker t are (β + c(t))-controlled with errors ε_P + ldef_P(t, S), against (t̄·X_P)_P and (X_P ∩ ker t̄)_P respectively.
- (e) *Preimages.* Let t be an integer ι × κ matrix with every abs(t_ik) ≤ N for a real N ≥ 1, E = [t | −1] and K = (W^κ ⊕ S) ∩ ker E. Then t⁻¹S ∈ Sub(κ) is β′-controlled with errors ε_P + ldef_P(E, W^κ ⊕ S) + ldef_P([1 | 0], K) against (t̄⁻¹X_P)_P, where β′ = β + card ι·log N + 2λ(card κ + 2·card ι) + 2λ(2·card κ + card ι).

Route:

- (a) deg S ≤ 0 by (D2), and s may be empty.
- (b) deg(S^J) = card J·deg S (ArakelovDegreesOnArithmeticGaussianGeometries §2.2(b)); red_P(S^J) = red_P(S)^J (ArithmeticGaussianGeometriesPartII §4.1(b)); and rd(A^J, B^J) = card J·rd(A, B), since A^J ∩ B^J = (A ∩ B)^J and rank is additive on products (ContinuousRankLatticesAndFiltrations §10.2).
- (c) deg(W^κ ⊕ S) = deg S by (D3) and deg W^κ = 0 (ArakelovDegreesOnArithmeticGaussianGeometries §2.2(a)); red_P(W^κ ⊕ S) = W^κ ⊕ red_P(S) by (N4) and ArithmeticGaussianGeometriesPartII §4.1(a); rd(W^κ ⊕ A, W^κ ⊕ B) = rd(A, B).
- (d) *Degrees.* tS and S ∩ ker t are step-generated (ArakelovDegreesOnArithmeticGaussianGeometries, Conventions). The image inequality for the trivial change (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.4(a)) and the bound for arbitrary matrices (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.3(a)) give deg S − deg(S ∩ ker t) − deg(tS) + Σ_(P∈s) log P·ldef_P(t, S) ≤ δ(S, t) ≤ rank(tS)·log N + 2λ(card ι + card κ) ≤ c(t), as rank(tS) ≤ card κ at mass 1. Drop deg(S ∩ ker t) ≤ 0, respectively deg(tS) ≤ 0, and add the bound for S. *Distances.* ldef_P(t, S) is finite by (D1), and ArithmeticGaussianGeometriesPartII §4.1(d) with X = X_P gives rd(red_P(tS), t̄·X_P) + rd(red_P(S ∩ ker t), X_P ∩ ker t̄) ≤ rd(red_P(S), X_P) + 2·ldef_P(t, S).
- (e) (c), then the kernel part of (d) for E, an ι × (κ ⊔ ι) matrix with entries at most N, then the image part of (d) for [1 | 0], with entries at most 1. [1 | 0] maps K onto t⁻¹S, and it maps (W^κ ⊕ X_P) ∩ ker[t̄ | −1] onto t̄⁻¹X_P.

*Needs:* ArakelovDegreesOnArithmeticGaussianGeometries §§2.1 and 2.2 and its Conventions; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.3 and 3.4; ArithmeticGaussianGeometriesPartII §§4.1 and 5.1; ContinuousRankLatticesAndFiltrations §10.2; and ArithmeticGaussianGeometriesPartII §5.3 in a Check.

**Checks.**

- *The whole space.* W^ι is 0-controlled with errors 0 against (W^ι)_P at every set of primes: deg W^ι = 0 and red_P(W^ι) = W^ι.
- *A scalar.* For an integer q ≠ 0, (d) with t = (q), N = abs(q) and S = W makes qW = W (log abs(q) + 2λ(2))-controlled with errors v_P(q), since ldef_P((q), W) = v_P(q) (ArithmeticGaussianGeometriesPartII §5.3(a)), against q̄·W, which is 0 when P divides q. Both conditions can be checked directly: rd(W, 0) = 1 ≤ 2·v_P(q), and Σ_P v_P(q)·log P − deg W = log abs(q).

(AAC26, FH/ComapSubmodule.lean, which has (a)–(e) with the same constants.) This section belongs with ArakelovDegreesOnArithmeticGaussianGeometriesPartII Layer 4, on preimages and their rank jumps under reduction, which does not state it; it is stated here in a section of its own.

### Examples

The whole space, controlled with no error; the scalar q, whose image is controlled with the errors v_P(q) and the constant log abs(q) + 2λ(2).

### Dependencies

3.1 uses ArakelovDegreesOnArithmeticGaussianGeometries §§2.1 and 2.2 and its Conventions, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.3 and 3.4, ArithmeticGaussianGeometriesPartII §§4.1 and 5.1 and ContinuousRankLatticesAndFiltrations §10.2, and ArithmeticGaussianGeometriesPartII §5.3 in a Check.

## Layer 4: Values of forms at integer points

Throughout, E is integral data at k points (Conventions), p ∈ ℤ², and P ranges over the primes.

### 4.1 The values of the points at an integer point

Prove:

- (a) A nonzero p is off the points of E exactly when no u_v(p) vanishes. At a prime P where E has reduced data E′, p̄ is off the points of E′ exactly when p̄ ≠ 0 and P divides no u_v(p); then p is off the points of E. If p₁ and p₂ are coprime (Mathlib `IsCoprime`), then p̄ ≠ 0 at every prime.
- (b) abs(u_v(p)) ≤ 2H·max(abs(p₁), abs(p₂)). So log abs(u_v(p)) ≤ ht p + log(2H) when u_v(p) ≠ 0, and 0 ≤ π_v(p) ≤ ht p when p is off the points.
- (c) *Shared divisors.* If p₁, p₂ are coprime and v ≠ w, every integer dividing u_v(p) and u_w(p) divides the minor Δ_vw = m_(v,00)·m_(w,01) − m_(v,01)·m_(w,00), which is nonzero, with abs(Δ_vw) ≤ 2H².
- (d) *Allocation of primes.* If p₁, p₂ are coprime, p is off the points and k ≥ 1, there are pairwise disjoint finite sets 𝔓_v (v < k) of primes, 𝔓_v consisting of primes dividing u_v(p), such that Σ_(ℓ∉𝔓_v) v_ℓ(u_v(p))·log ℓ ≤ 2k·log(2H) for every v. Equivalently, L_v = Σ_(ℓ∈𝔓_v) v_ℓ(u_v(p))·log ℓ ≥ log abs(u_v(p)) − 2k·log(2H).

Route:

- (a) The linear form of the first row of m_v vanishes at p exactly when u_v(p) = 0, and its reduction is the linear form of the first row of m̄_v, whose value at p̄ is u_v(p) mod P. Coprime coordinates are not both divisible by P.
- (b) Each entry has absolute value at most H. For p off the points, u_v(p) is a nonzero integer, so log abs(u_v(p)) ≥ 0.
- (c) With α·p₁ + β·p₂ = 1, the identity Δ_vw = u_v(p)·(α·m_(w,01) − β·m_(w,00)) + u_w(p)·(β·m_(v,00) − α·m_(v,01)) holds. Δ_vw ≠ 0 because the first rows are not proportional (HeightsOfFilteredBinaryForms §8.1).
- (d) Give each prime ℓ dividing some u_v(p) to one index of largest v_ℓ(u_v(p)), the least such index. If ℓ divides u_v(p) and is given to w ≠ v, then ℓ^(v_ℓ(u_v(p))) divides both values, hence Δ_vw by (c), so v_ℓ(u_v(p)) ≤ v_ℓ(Δ_vw). Summing over ℓ and w ≠ v gives at most Σ_(w≠v) log abs(Δ_vw) ≤ (k − 1)·log(2H²) ≤ 2k·log(2H). The equivalent form uses Σ_ℓ v_ℓ(u)·log ℓ = log abs(u) for u ≠ 0 (Mathlib `Real.log_nat_eq_sum_factorization`).

*Needs:* HeightsOfFilteredBinaryForms §8.1; Mathlib `IsCoprime`, `padicValInt`, `Real.log_nat_eq_sum_factorization`.

**Checks.**

- *Coprime values.* For the points 0 and 1, with first rows (1, 0) and (1, −1), Δ = −1, so u_0(p) = p₁ and u_1(p) = p₁ − p₂ are coprime at every coprime p, and (d) holds with 𝔓_v the set of all primes of u_v(p).
- *A shared prime.* For the points 0 and 2, with first rows (1, 0) and (1, −2), Δ = −2. At p = (2, 3), u_0(p) = 2 and u_1(p) = −4 share the prime 2, which goes to the second index since v₂(4) = 2 > 1. Then Σ_(ℓ∉𝔓_0) v_ℓ(2)·log ℓ = log 2 = log abs(Δ), and the bound of (d), 2·2·log 4, holds.

(AAC26, MDD/MDvdMul.lean for (c) and (d), MDD/ScalarColumnImage.lean for u_v.)

### 4.2 The local pairing

For an integer u and L² filtrations y, z of Sub(1) define the *local pairing*

    m(u; y, z) = Σ_ℓ log ℓ·b^ℓ_y(ev_ℓ(v_ℓ(u)·z)),

the sum over all primes ℓ. Prove:

- (a) Every term with ℓ not dividing u vanishes, so the sum is finite for u ≠ 0. m(0; y, z) = m(1; y, z) = m(−1; y, z) = 0 and m(−u; y, z) = m(u; y, z).
- (b) For u ≠ 0, each term is at most v_ℓ(u)·log ℓ·r(z)·r(y) in absolute value, and abs(m(u; y, z)) ≤ log abs(u)·r(z)·r(y).
- (c) For u ≠ 0, m(u; z, z) = log abs(u)·r(z)². For every real c, m(u; y, const_c) = 0 and m(u; y, shift_c(z)) = m(u; y, z).

Route:

- (a) v_ℓ(u) = 0 when ℓ does not divide u (Mathlib `padicValInt.eq_zero_of_not_dvd`) and v_ℓ(0) = 0 (`padicValInt.zero`). Then the point is ev_ℓ(const_0) = o_ℓ, and b^ℓ_y(o_ℓ) = 0 (LatticeSystemsWithRealScalingAndPlaces §§12.2(b) and 12.3(a)).
- (b) b^ℓ_y is r(y)-Lipschitz and vanishes at o_ℓ (LatticeSystemsWithRealScalingAndPlaces §12.3(a), (b)), and d(ev_ℓ(ω·z), o_ℓ) = r(ω·z) = ω·r(z) (LatticeSystemsWithRealScalingAndPlaces §12.2(b), with (ω·z)° = ω·z°, ContinuousRankLatticesAndFiltrations §§3.3 and 4.4). Sum with Σ_ℓ v_ℓ(u)·log ℓ = log abs(u).
- (c) For ξ ≥ 0, b_z(ev(ξ·z)) = ξ·r(z)²: LatticeSystemsWithRealScalingAndPlaces §12.3(d) with the pair (z, ξ·z) gives ξ·r(z)² = M(z°, ξ·z°) ≤ b_z(ev(ξ·z)), and §12.3(e) at n = ev(ξ·z), with d(ev(ξ·z), ev z) = abs(1 − ξ)·r(z) and d(ev(ξ·z), o) = ξ·r(z) (LatticeSystemsWithRealScalingAndPlaces §12.2(d)), gives (1 − ξ)²·r(z)² ≤ ξ²·r(z)² + r(z)² − 2·b_z(ev(ξ·z)). For constants, (ω·const_c)° = const_0; for shifts, (ω·shift_c(z))° = ω·z°.

*Needs:* LatticeSystemsWithRealScalingAndPlaces §§12.2 and 12.3; ArithmeticGaussianGeometriesPartII §5.1; ContinuousRankLatticesAndFiltrations §§3.3 and 4.4; Mathlib `padicValInt`, `padicValInt.zero`, `padicValInt.eq_zero_of_not_dvd`, `Real.log_nat_eq_sum_factorization`.

**Checks.**

- *Two primes.* m(12; y, z) = log 2·b²_y(ev₂(2·z)) + log 3·b³_y(ev₃(z)), and (b) bounds it by (2·log 2 + log 3)·r(z)·r(y) = log 12·r(z)·r(y).
- *One filtration.* For y = z, (b) is an equality by (c): m(u; z, z) = log abs(u)·r(z)².
- *Units.* m(±1; y, z) = 0 = log 1·r(z)·r(y).

(AAC26, MDD/ScalarColumnImage.lean for the definition, BSF/PadicValIntLog.lean for (b).)

### 4.3 Multiplication by the linear form of a coprime point

Let p₁, p₂ be coprime and e ∈ ℕ. The matrix m_p of ArakelovDegreesOnArithmeticGaussianGeometriesPartII (Conventions) is the matrix of multiplication by l_p = p₂X − p₁Y from Form_e to Form_(e+1) in the coordinates of HeightsOfFilteredBinaryForms (Conventions). Prove that m_p has an integer left inverse, and consequently, for step-generated S ∈ Sub({0, …, e − 1}), every prime ℓ, every n ∈ X_ℓ and every change ν:

- (a) ldef_ℓ(m_p, S) = 0, gdef(m_p, S) = 0 and h_ℓ(m_p S, n) = h_ℓ(S, n);
- (b) deg_ν(m_p S) = deg_ν(S) − δ(S, m_p) ≤ deg_ν(S) − rank S·ht p + 2λ(2e + 1).

Route:

- *Left inverse.* The route of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.6 gives integer matrices s, s′ with s·m_p = p₂^e·1 and s′·m_p = (−p₁)^e·1. Since p₂^e and (−p₁)^e are coprime (Mathlib `IsCoprime.pow`), α·p₂^e + β·(−p₁)^e = 1 for integers α, β, and (α·s + β·s′)·m_p = 1. For e = 0 the matrix is empty.
- (a) r_ℓ(m_p S) = m_p·r_ℓ(S) and ldef_ℓ(m_p, S) = 0 (ArithmeticGaussianGeometriesPartII §§3.1(b) and 3.2(a)), and the local height of a pure subspace is unchanged by a matrix with a left inverse (LatticeSystemsWithRealScalingAndPlaces §13.3(c)).
- (b) S ∩ ker m_p = 0, so δ(S, m_p) = deg S − deg(m_p S) by (a) and deg 0 = 0. With (a) at the primes of supp ν this gives deg_ν(m_p S) = deg_ν(S) − δ(S, m_p). The lower bound δ(S, m_p) ≥ rank S·ht p − 2λ(2e + 1) is ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.6.

*Needs:* ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.1, 2.6 and 3.3 and its Conventions; ArithmeticGaussianGeometriesPartII §§3.1, 3.2 and 5.1; LatticeSystemsWithRealScalingAndPlaces §13.3; HeightsOfFilteredBinaryForms Conventions; Mathlib `IsCoprime.pow`; and ArithmeticGaussianGeometriesPartII §5.3 in a Check.

**Checks.**

- *The point 0.* For p = (0, 1), m_p is multiplication by X, with left inverse the deletion of the first coordinate, and ht p = 0. (b) reads deg_ν(X·S) ≤ deg_ν(S) + 2λ(2e + 1).
- *Coprimality is needed in (a).* For p = (2, 0), m_p is −2 times the inclusion of the first e coordinates, and ldef_2(m_p, W^e) = v₂(2)·e = e ≠ 0 (ArithmeticGaussianGeometriesPartII §5.3(a)).

(AAC26, BSF/ToTowerConstantsImpl.lean and BSF/RBound.lean, at coprime points.)

### Examples

The points 0 and 1, whose values at a coprime point are coprime; the points 0 and 2, which share the prime 2 at (2, 3); the local pairing of a filtration with itself, log abs(u)·r(z)²; multiplication by X, with ht = 0.

### Dependencies

4.1 uses HeightsOfFilteredBinaryForms §8.1 and Mathlib. 4.2 uses LatticeSystemsWithRealScalingAndPlaces §§12.2 and 12.3, ArithmeticGaussianGeometriesPartII §5.1, ContinuousRankLatticesAndFiltrations §§3.3 and 4.4 and Mathlib. 4.3 uses HeightsOfFilteredBinaryForms Conventions, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.1, 2.6 and 3.3 and its Conventions, ArithmeticGaussianGeometriesPartII §§3.1, 3.2 and 5.1, LatticeSystemsWithRealScalingAndPlaces §13.3 and Mathlib, and ArithmeticGaussianGeometriesPartII §5.3 in a Check.

## Layer 5: Good reduction of sections

Throughout, E is integral data at k points, and E′ denotes reduced data of E at a prime P when they exist. Both ℚ and F̄_P are infinite, so Layers 4 and 5 of HeightsOfFilteredBinaryForms apply to E and to E′.

### 5.1 The rank jumps of the sections

At a prime P where E has reduced data E′ put e_P = Σ_(1≤j≤2ΣR) (rank E′.S(j) − rank E.S(j)), the first ranks taken in N_P; at the other primes put e_P = 0. Prove:

- (a) 0 ≤ e_P ≤ Σ_(1≤j≤2ΣR) δ_P(j).
- (b) ‖h_(E′)(p′)‖² = ‖h_E(p)‖² + 2·e_P for all nonzero p ∈ ℚ² and p′ ∈ F̄_P².
- (c) For every finite set s of primes,

      Σ_(P∈s) e_P·log P ≤ Σ_(1≤j≤2ΣR) (Σ_v D(z_v) + 2ΣR·(j − 1)·log(2H) + 3λ(j + 4ΣR)),

  and Σ_(P∈s) e_P·log P ≤ 2ΣR·(Σ_v D(z_v) + 90·(ΣR)²·log(2HΣR)).

Route:

- (a) HeightsOfFilteredBinaryForms §8.4(D), term by term.
- (b) HeightsOfFilteredBinaryForms §5.4(d) for E and for E′, both of mass 1 (ArithmeticGaussianGeometriesPartII §5.1), with the same radii and the same first moments m(red_P∘z_v) = m(z_v) (ArithmeticGaussianGeometriesPartII §4.1(e)). Subtract the two identities.
- (c) For ΣR = 0 both sides vanish. Otherwise k ≥ 1, and (a) with HeightsOfFilteredBinaryForms §8.2(b), for each 1 ≤ j ≤ 2ΣR, gives the first bound; HeightsOfFilteredBinaryForms §8.3(B) gives the second, each of the 2ΣR values of j contributing at most Σ_v D(z_v) + 90·(ΣR)²·log(2HΣR).

*Needs:* HeightsOfFilteredBinaryForms §§5.4, 8.1, 8.2, 8.3 and 8.4; ArithmeticGaussianGeometriesPartII §§4.1 and 5.1.

**Checks.**

- *No radius.* For ΣR = 0, e_P = 0 and every z_v = const_0; (b) reads 0 = 0.
- *One point.* For k = 1 the local coefficients identify E.S(j) with ∏_(i<j) z_(R−i) and E′.S(j) with ∏_(i<j) (red_P∘z)_(R−i), of equal ranks by (N1); so e_P = 0 and (b) reads ‖red_P∘z‖ = ‖z‖.
- *Colliding points.* The points 0 and P, with first rows (1, 0) and (1, −P), have no reduced data at P, so e_P = 0 there and only (c) speaks about P.

(AAC26, FH/EHp.lean for the rank jumps and (b), LDP/HpSumLeSum2.lean for the constant 90.)

### 5.2 Specialisations under reduction

Let P be a prime where E has reduced data E′, and p ∈ ℤ² with p̄ off the points of E′. Prove: d(red_P∘spec_p(E), spec_(p̄)(E′))² ≤ 4ΣR·e_P.

Route:

- p is off the points of E (4.1(a)). x = red_P∘spec_p(E) and y = spec_(p̄)(E′) have integer steps within ΣR (HeightsOfFilteredBinaryForms §4.4(d), ArithmeticGaussianGeometriesPartII §4.1(e)) and equal first moments Σ_v m(z_v) (HeightsOfFilteredBinaryForms §§5.4(a) and 5.4(d)). So 1.1(b), (c) give d(x, y)² ≤ 4ΣR·Σ_(−ΣR<i≤ΣR) rel(y_i, x_i).
- The level at i = ΣR − j + 1 is y_i = ev_(p̄)(E′.S(j)) and x_i = red_P(ev_p(E.S(j))), for 1 ≤ j ≤ 2ΣR. The reduction of the integer row ev_p is ev_(p̄), so ev_(p̄)·red_P(E.S(j)) ⊆ x_i by (N5), and ⊆ y_i by HeightsOfFilteredBinaryForms §8.4(C).
- By rank–nullity, (N1) and HeightsOfFilteredBinaryForms §4.4(a) over F̄_P, rank ev_(p̄)(red_P(E.S(j))) ≥ rank E.S(j) − rank(E′.S(j) ∩ ker ev_(p̄)) = rank E.S(j) − rank E′.S(j − 1), while rank y_i = rank E′.S(j) − rank E′.S(j − 1). So rel(y_i, x_i) ≤ rank y_i − rank ev_(p̄)(red_P(E.S(j))) ≤ rank E′.S(j) − rank E.S(j), and the sum over j is e_P.

*Needs:* 1.1, 4.1, 5.1; HeightsOfFilteredBinaryForms §§4.4, 5.4, 8.1 and 8.4; ArithmeticGaussianGeometriesPartII §4.1; ContinuousRankLatticesAndFiltrations §10.2.

**Checks.**

- *A full reduced configuration.* If k = P + 1 and E has reduced data at P, the reduced points are all of P¹(F_P), so no p̄ ≠ 0 with coordinates in F_P is off the points of E′, and 5.2 says nothing at P.
- *One point.* For k = 1, spec_p(E) = z and spec_(p̄)(E′) = red_P∘z (HeightsOfFilteredBinaryForms §4.4, Checks), at distance 0 = 4R·e_P.

(AAC26, FH/EHp.lean for the levels, PHM/ModelAxioms/DistLeMeasure.lean for the distance.)

### 5.3 Clause 6

*Clause 6 at C* states: for every k and all integral data E at k points there is e from the primes to ℝ with e_P ≥ 0, Σ_(P∈s) e_P·log P ≤ 2ΣR·(Σ_v D(z_v) + C·(ΣR)²·log(2HΣR)) for every finite set s of primes, and, at every prime P where E has reduced data E′, the identity of 5.1(b) and the bound of 5.2 for every p ∈ ℤ² with p̄ off the points of E′.

Prove: clause 6 holds at every C ≥ 90.

Route: e of 5.1; 5.1(a)–(c) and 5.2. For C ≥ 90 the bound of 5.1(c) is at most the bound of the clause, since (ΣR)²·log(2HΣR) ≥ 0 (H ≥ 1 when ΣR ≥ 1, and log 0 = 0).

*Needs:* 5.1, 5.2.

**Checks.**

- *ΣR = 0.* e = 0, and both bounds of the clause read 0 ≤ 0.

(AAC26, MDD/ScalarColumnImage.lean for the clause, LDP/HpSumLeSum2.lean for the threshold 90.)

### Examples

One point, where the rank jumps vanish and reduction preserves the norm; two points meeting modulo P, which have no reduced data there.

### Dependencies

5.1 uses HeightsOfFilteredBinaryForms §§5.4, 8.1, 8.2, 8.3 and 8.4 and ArithmeticGaussianGeometriesPartII §§4.1 and 5.1. 5.2 uses 1.1, 4.1 and 5.1, HeightsOfFilteredBinaryForms §§4.4, 5.4, 8.1 and 8.4, ArithmeticGaussianGeometriesPartII §4.1 and ContinuousRankLatticesAndFiltrations §10.2. 5.3 uses 5.1 and 5.2.

## Layer 6: Heights at coprime points

Throughout, E is integral data at k points and p ∈ ℤ² has coprime coordinates and is off the points of E. Put y = spec_p, an fsg filtration with integer steps within ΣR (HeightsOfFilteredBinaryForms §§4.4(d) and 8.1(c)), and Y_j = ev_p(S(j + 1)) = y_(ΣR−j) for j ∈ ℕ, where ev_p is the integer row on Form_(j+1) with entries p₁^i·p₂^(j−i). Let ν be a change of integral structure and 𝔓_v (v < k) pairwise disjoint finite sets of primes, disjoint from supp ν. For ℓ ∈ 𝔓_v put ω_(v,ℓ) = v_ℓ(u_v(p)) and n_(v,ℓ) = ev_ℓ(ω_(v,ℓ)·z_v), a point of X_ℓ of index 0 (LatticeSystemsWithRealScalingAndPlaces §12.2(b)), and L_v = Σ_(ℓ∈𝔓_v) ω_(v,ℓ)·log ℓ.

### 6.1 The degree step at a coprime point

Prove, for every j ∈ ℕ:

    deg_ν(S(j+1)) − deg_ν(S(j)) + rank S(j)·ht p − δ(S(j+1), ev_p) − 2λ(2j + 1)
      + Σ_v Σ_(ℓ∈𝔓_v) log ℓ·((R_v − m(z_v))·ω_(v,ℓ)·rank Y_j − h_ℓ(Y_j, n_(v,ℓ))) ≤ deg_ν(Y_j).

Route:

- *The image inequality.* ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.4(a) for t = ev_p, S = S(j + 1) and s = ⋃_v 𝔓_v gives deg_ν(S(j+1)) − deg_ν(S(j+1) ∩ ker ev_p) − deg_ν(Y_j) + Σ_(ℓ∈s) log ℓ·ldef_ℓ(ev_p, S(j+1)) ≤ δ(S(j+1), ev_p).
- *The kernel.* By 4.3(b), deg_ν(m_p·S(j)) ≤ deg_ν(S(j)) − rank S(j)·ht p + 2λ(2j + 1), and S(j+1) ∩ ker ev_p = l_p·S(j) = m_p·S(j) (HeightsOfFilteredBinaryForms §4.4(a)).
- *The local terms.* Let ℓ ∈ 𝔓_v and ω = ω_(v,ℓ). S(j+1) lies in the image under Φ_v, the matrix of c ↦ Σ_(i≤j) c_i·λ_v^i·λ′_v^(j−i), of the product ∏_(i≤j) (z_v)_(R_v−i) (HeightsOfFilteredBinaryForms §§1.2 and 4.1). Φ_v is an integer matrix with an integer inverse, since m_v has determinant 1 (Mathlib `Matrix.adjugate_fin_two`), so r_ℓ(S(j+1)) ⊆ Φ_v·∏_i r_ℓ((z_v)_(R_v−i)) (ArithmeticGaussianGeometriesPartII §3.1(a), (b)). The row ev_p·Φ_v has entries u_v(p)^i·u′^(j−i), with u′ the value at p of the second row of m_v. Closed subspaces are stable under integer scalars, by the scalar condition and LatticeSystemsWithRealScalingAndPlaces §4.1, (C2). So by 2.1(b) every term u_v(p)^i·u′^(j−i)·c_i with c_i ∈ r_ℓ((z_v)_(R_v−i)) lies in scale_ϑ(n_(v,ℓ)) with ϑ = (R_v − m(z_v))·ω ≥ 0. Hence ev_p·r_ℓ(S(j+1)) ⊆ scale_ϑ(n_(v,ℓ)), and 2.2 gives (R_v − m(z_v))·ω·rank Y_j − h_ℓ(Y_j, n_(v,ℓ)) ≤ ldef_ℓ(ev_p, S(j+1)).
- *Assembly.* The 𝔓_v are disjoint, so Σ_(ℓ∈s) splits as Σ_v Σ_(ℓ∈𝔓_v). Add the three steps.

*Needs:* 2.1, 2.2, 4.3; HeightsOfFilteredBinaryForms §§1.2, 4.1, 4.4 and 8.1; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.4; ArithmeticGaussianGeometriesPartII §§3.1 and 5.1; LatticeSystemsWithRealScalingAndPlaces §§4.1 and 12.2; Mathlib `Matrix.adjugate_fin_two`.

**Checks.**

- *No primes.* With every 𝔓_v empty and the trivial change, 6.1 is the image inequality with the kernel bound: deg(S(j+1)) − deg(S(j)) + rank S(j)·ht p − δ(S(j+1), ev_p) − 2λ(2j + 1) ≤ deg(Y_j).
- *Degree 0.* For j = 0, S(0) = 0, ev_p is the identity of W^1, Y_0 = S(1) and δ(S(1), (1)) = 0. The claim reduces to −2λ(1) + Σ_v Σ_ℓ log ℓ·(…) ≤ 0, and each bracket is at most ldef_ℓ((1), S(1)) = 0 by 2.2.

(AAC26, BSF/RangeEqLog.lean for the step, BSF/PadicValIntLog.lean for the local terms, BSF/ToTowerConstantsImpl.lean for the kernel.)

### 6.2 The first form

Prove:

    deg_ν(S(2ΣR)) + ht p·(‖y‖² − (ΣR)²) + (ΣR + m(y))·Σ_v (R_v − m(z_v))·L_v − ε_a
      ≤ Σ_v Σ_(ℓ∈𝔓_v) log ℓ·b^ℓ_y(n_(v,ℓ)) − D_ν(y),

where ε_a = Σ_(j<2ΣR) (2λ(2j + 1) + 2λ(j + 2)) ≤ 8ΣR·λ(4ΣR + 1) ≤ 160·(ΣR)²·log(2ΣR). In particular the inequality holds with 200·(ΣR)²·log(2ΣR) in place of ε_a.

Route: sum 6.1 over j < 2ΣR, with δ(S(j+1), ev_p) ≤ j·ht p·rank Y_j + 2λ(j + 2) by ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.3(a), with N = max(abs p₁, abs p₂)^j ≥ 1. The sums are:

- Σ_j (deg_ν(S(j+1)) − deg_ν(S(j))) = deg_ν(S(2ΣR)), as S(0) = 0 and deg_ν(0) = 0 (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3(b));
- Σ_j deg_ν(Y_j) = −D_ν(y) (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3(d));
- rank S(j) = Σ_(i<j) rank Y_i (HeightsOfFilteredBinaryForms §5.4(a), (c)), so Σ_j (rank S(j) − j·rank Y_j) = Σ_(−ΣR<a≤ΣR) (2a − 1)·rank y_a, which is ‖y‖² − (ΣR)²: the rank measure of y has mass rank y_a − rank y_(a+1) at each integer a of [−ΣR, ΣR], and summation by parts gives Σ_a a²·(rank y_a − rank y_(a+1)) = (ΣR)² + Σ_(−ΣR<a≤ΣR) (2a − 1)·rank y_a;
- Σ_j rank Y_j = Σ_(−ΣR<a≤ΣR) rank y_a = ΣR + m(y);
- Σ_j h_ℓ(Y_j, n) = b^ℓ_y(n) for n of index 0 (LatticeSystemsWithRealScalingAndPlaces §13.5 for the place at ℓ, whose realisation is r_ℓ on one coordinate by (A7); y is finite-step, and h_ℓ(y_β, n) is constant on each (i − 1, i] and vanishes where y_β is W or 0);
- the errors: 2λ(2j + 1) + 2λ(j + 2) ≤ 4λ(4ΣR + 1) for j < 2ΣR, and for ΣR ≥ 1, 4ΣR + 1 ≤ 5ΣR and log(8ΣR + 2) ≤ 4·log(2ΣR) give 8ΣR·λ(4ΣR + 1) ≤ 160·(ΣR)²·log(2ΣR).

*Needs:* 6.1; HeightsOfFilteredBinaryForms §§4.4 and 5.4; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.3 and 3.3; ArithmeticGaussianGeometriesPartII §5.1; LatticeSystemsWithRealScalingAndPlaces §§12.2 and 13.5; and in a Check HeightsOfFilteredBinaryForms §4.1, ArakelovDegreesOnArithmeticGaussianGeometries §§2.2 and 2.3 and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1.

**Checks.**

- *No radius.* For ΣR = 0, y = const_0, S(0) = 0 and ε_a = 0; both sides are 0.
- *One point at 0.* For k = 1 with m_0 = 1, the trivial change and 𝔓_0 empty, y = z, and S(2R) is the product ∏_(i<2R) z_(R−i) (HeightsOfFilteredBinaryForms §4.1, Checks), so deg(S(2R)) = −D(z) (ArakelovDegreesOnArithmeticGaussianGeometries §2.2(b), ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1(f)). The claim reads ht p·(‖z‖² − R²) ≤ ε_a, true since ‖z‖² ≤ R². For another matrix of determinant 1 the sections are a unimodular image of this product, whose degree may differ: deg is not invariant under unimodular matrices (ArakelovDegreesOnArithmeticGaussianGeometries §2.3).
- *The error at ΣR = 1.* ε_a = 2λ(1) + 2λ(2) + 4λ(3) = 10·log 2 + 12·log 6 ≈ 28.4, below 8·λ(5) = 40·log 10 ≈ 92.1 and 160·log 2 ≈ 110.9.

(AAC26, FH/PrimesIsCoprimeCondition.lean for the statement, BSF/RangeEqLog.lean for the sum, BSF/ToTowerConstantsImpl.lean for the constant 200.) The source proves the form with 200; the exact error ε_a and the constant 160 are this roadmap's, by the same route.

### 6.3 The second form

Suppose moreover that the first row of m_(v₀) is ±(1, 0), so that P_(v₀) is the point 0 and u_(v₀)(p) = ±p₁, and that abs(p₁) < abs(p₂). Put x = p₂/p₁ and R = R_(v₀). Prove that 6.2 holds with these two changes:

- the third term on the left is (ΣR + m(y))·(Σ_v (R_v − m(z_v))·L_v + (R − m(z_(v₀)))·log abs(x));
- a(y, z_(v₀); ΣR, R, x) is added on the right.

Route: replace, in the sum of 6.2, the bound for δ(S(j+1), ev_p) by the comparison below, for j < 2ΣR. Let S₀ = S₀(z_(v₀), R) and t = t_R(x) be the row tower of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.7(c).

- *Comparison.* p₁ ≠ 0, ht p = log abs(p₂) and abs(p₁/p₂) < 1. Let g be the (2R + 1) × (j + 1) rational matrix with g_(2R−c, c) = 1 for c ≤ 2R, g_(0, c) = (p₁/p₂)^(c−2R) for c > 2R, and 0 elsewhere; its entries are at most 1. Then t·g = (x^(R−c))_c, and ev_p = q·(t·g) with q = p₂^j·(p₁/p₂)^R, whose logarithm is log abs(q) = j·ht p − R·log abs(x). At a point with first row ±(1, 0) the local conditions are those at the identity matrix (HeightsOfFilteredBinaryForms §1.2(c)), so S(j+1) ⊆ ∏_(c≤j) (z_(v₀))_(R−c), and g·S(j+1) ⊆ S₀, the coordinate 0 of S₀ being z_(v₀)'s value W at −R. ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.4(b) with N = 1, S′ = S(j+1), t′ = q⁻¹·ev_p = t·g and S = S₀ ∩ t⁻¹(Y_j), where tS = Y_j, and the scaling law of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.1(b) give

      δ(S(j+1), ev_p) ≤ (j·ht p − R·log abs(x))·rank Y_j + δ_ℚ(S₀ ∩ t⁻¹(Y_j), t) + 2λ(2R + j + 2).

- *Summation.* By the definition of a (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §8.1) and Σ_j rank Y_j = ΣR + m(y), Σ_(j<2ΣR) (δ_ℚ(S₀ ∩ t⁻¹(Y_j), t) − rank Y_j·R·log abs(x)) = a(y, z_(v₀); ΣR, R, x) − (ΣR + m(y))·(R − m(z_(v₀)))·log abs(x).
- *Errors.* 2λ(2j + 1) + 2λ(2R + j + 2) ≤ 4λ(4ΣR + 1) for j < 2ΣR, as in 6.2.

*Needs:* 6.1, 6.2; HeightsOfFilteredBinaryForms §1.2; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.1, 2.4, 2.7 and 8.1.

**Checks.**

- *Radius 0 at the point 0.* If R = 0, then z_(v₀) = const_0, S₀ = W in one coordinate and t = (1); a(y, z_(v₀); ΣR, 0, x) = Σ_i δ_ℚ(t⁻¹(y_i), (1)) = 0, and the extra term on the left is (ΣR + m(y))·0·log abs(x) = 0, so the second form is the first.
- *The matrix g.* For j = 2, R = 1 and p = (1, 2): x = 2, t = (1/2, 1, 2), g has rows (0, 0, 1), (0, 1, 0), (1, 0, 0), t·g = (2, 1, 1/2), and q = 2²·(1/2) = 2, so q·t·g = (4, 2, 1) = (p₁^c·p₂^(2−c))_c.

(AAC26, BSF/ToTowerConstantsImpl.lean for the comparison with the constant 3λ, BSF/RangeEqLog.lean for the summation, FH/PrimesIsCoprimeCondition.lean for the statement.) The comparison with 2λ, through ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.4(b), is this roadmap's.

### 6.4 Clause 4

*Clause 4 at C* states: for every k, all integral data E at k points and every p ∈ ℤ² with coprime coordinates off the points of E,

    D(spec_p) ≤ Σ_v D(z_v) + (ΣR)²·ht p + C·(ΣR)²·log(2HΣR).

Prove: clause 4 holds at every C ≥ 920.

Route: for ΣR = 0 both sides vanish. Otherwise 6.2 with the trivial change and every 𝔓_v empty gives D(y) ≤ −deg(S(2ΣR)) − ht p·‖y‖² + ht p·(ΣR)² + 160·(ΣR)²·log(2ΣR), and −ht p·‖y‖² ≤ 0. HeightsOfFilteredBinaryForms §8.3(A) at e = 2ΣR gives −deg(S(2ΣR)) ≤ Σ_v D(z_v) + 360·(ΣR)²·log(4HΣR), and log(4HΣR) ≤ 2·log(2HΣR) since 2HΣR ≥ 2. So the clause holds at C = 720 + 160 = 880, and at every larger C, since (ΣR)²·log(2HΣR) ≥ 0.

*Needs:* 6.2; HeightsOfFilteredBinaryForms §8.3.

**Checks.**

- *One point.* The clause reads D(z) ≤ D(z) + R²·ht p + C·R²·log(2HR).
- *The constant.* 8·90 + 160 = 880 ≤ 920 = 8·90 + 200.

(AAC26, MDD/ScalarColumnImage.lean for the clause, LDP/ArithmeticDataShare2.lean for the threshold 920.)

### 6.5 Clause 5

*Clause 5 at C* states: for every k, all integral data E at k points, every R ∈ ℕ within which every z_v has integer steps, every p ∈ ℤ² with coprime coordinates off the points of E, and every change ν such that no prime of supp ν divides any u_v(p), with y = spec_p and Err = Err₅(C; k, R, H):

- (5a) ht p·r(y)² − Σ_v D_ν(z_v) − Err − 4kR²·Σ_v π_v(p) ≤ Σ_v m(u_v(p); y, z_v) − D_ν(y);
- (5b) m(u_v(p); y, z_v) ≤ ht p·r(z_v)·r(y) + Err for every v;
- (5c) for every v₀ such that the first row of m_(v₀) is ±(1, 0) and abs(p₁) < abs(p₂), the inequality (5a) with π_(v₀)(p) omitted from the sum and a(y, z_(v₀); kR, R, p₂/p₁) added on the right.

Prove: clause 5 holds at every C ≥ 570.

Route: for k = 0, Err = 0, y = const_0 and every term vanishes. Let k ≥ 1, so H ≥ 1, and let E^R be E with every radius replaced by R: integral data with the same points, filtrations and H, the same specialisation y (HeightsOfFilteredBinaryForms §5.5(b)) and ΣR = kR. Put c_v = (kR + m(y))·(R − m(z_v)), which lies in [0, 4kR²], with Σ_v c_v = k²R² − m(y)², since m(y) = Σ_v m(z_v) (HeightsOfFilteredBinaryForms §5.4(d)).

- (5a) Take the 𝔓_v of 4.1(d); they consist of primes of the u_v(p), so they avoid supp ν. Apply 6.2 to E^R. HeightsOfFilteredBinaryForms §8.3(A) for E^R at e = 2kR gives deg_ν(S^R(2kR)) ≥ −Σ_v D_ν(z_v) − 360k²R²·(log(2H) + log(2kR)). By 4.1(d) and the definition of π_v, L_v ≥ ht p − π_v(p) − 2k·log(2H), so Σ_v c_v·L_v ≥ (k²R² − m(y)²)·ht p − 4kR²·Σ_v π_v(p) − 2k³R²·log(2H), and ht p·(‖y‖² − k²R²) + (k²R² − m(y)²)·ht p = ht p·r(y)². On the right, m(u_v(p); y, z_v) differs from Σ_(ℓ∈𝔓_v) log ℓ·b^ℓ_y(n_(v,ℓ)) by the terms at the primes of u_v(p) outside 𝔓_v, at most 2k·log(2H)·r(z_v)·r(y) ≤ 2k²R²·log(2H) in all by 4.2(b), since r(z_v) ≤ R and r(y) ≤ kR. The error is at most 364k³R²·log(2H) + 520·(kR)²·log(2kR) ≤ Err₅(520; k, R, H).
- (5b) 4.2(b) and 4.1(b): m(u_v(p); y, z_v) ≤ (ht p + log(2H))·r(z_v)·r(y) ≤ ht p·r(z_v)·r(y) + kR²·log(2H), and kR²·log(2H) ≤ Err₅(1; k, R, H).
- (5c) The same with 6.3 in place of 6.2, for E^R. The extra term on the left is c_(v₀)·log abs(p₂/p₁) = c_(v₀)·π_(v₀)(p), since u_(v₀)(p) = ±p₁ and ht p = log abs(p₂); it cancels the term −c_(v₀)·π_(v₀)(p) of the bound for Σ_v c_v·L_v.

So clause 5 holds at every C ≥ 520, in particular at every C ≥ 570, the terms of Err₅ being nonnegative.

*Needs:* 4.1, 4.2, 6.2, 6.3; HeightsOfFilteredBinaryForms §§5.4, 5.5 and 8.3; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §1.2.

**Checks.**

- *One point.* For k = 1, y = z and m(u; z, z) = log abs(u)·r(z)² (4.2(c)). (5a) reads (ht p − log abs(u))·r(z)² ≤ Err + 4R²·π(p), true since ht p − log abs(u) ≤ π(p) and r(z)² ≤ R².
- *Units.* If every u_v(p) = ±1, every m(u_v(p); ·, ·) = 0 and (5b) reads 0 ≤ ht p·r(z_v)·r(y) + Err.
- *The constants.* 4·90 + 160 = 520 ≤ 570 = 4·90 + 200 + 10.

(AAC26, MDD/ScalarColumnImage.lean for the clause, FH/PrimesIsCoprimeCondition.lean for the route, LDP/ArithmeticDataShare2.lean for the threshold 570.)

### Examples

One point, where the first form compares ‖z‖² with R² and clause 5 reduces to (ht p − log abs(u))·r(z)² ≤ Err + 4R²·π; the row tower of the point 0 at p = (1, 2), where ev_p = 2·t·g.

### Dependencies

6.1 uses 2.1, 2.2 and 4.3, HeightsOfFilteredBinaryForms §§1.2, 4.1, 4.4 and 8.1, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.4, ArithmeticGaussianGeometriesPartII §§3.1 and 5.1, LatticeSystemsWithRealScalingAndPlaces §§4.1 and 12.2 and Mathlib. 6.2 uses 6.1, HeightsOfFilteredBinaryForms §§4.4 and 5.4, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.3 and 3.3, ArithmeticGaussianGeometriesPartII §5.1 and LatticeSystemsWithRealScalingAndPlaces §§12.2 and 13.5, and in a Check HeightsOfFilteredBinaryForms §4.1, ArakelovDegreesOnArithmeticGaussianGeometries §§2.2 and 2.3 and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1. 6.3 uses 6.1 and 6.2, HeightsOfFilteredBinaryForms §1.2 and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.1, 2.4, 2.7 and 8.1. 6.4 uses 6.2 and HeightsOfFilteredBinaryForms §8.3. 6.5 uses 4.1, 4.2, 6.2 and 6.3, HeightsOfFilteredBinaryForms §§5.4, 5.5 and 8.3 and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §1.2.

## Layer 7: Fibres at coprime points

### 7.1 The levels of a fibre as images of sections

Let K be an infinite field, M a finite-mass system over K and E data at k points over K (HeightsOfFilteredBinaryForms §4.1), with V = ∏_v λ_v^(2R_v). For j < 2ΣR let Ψ_j : Form_(j+1)^(2ΣR+1) → Form_(j+1+2ΣR) be the matrix (f_μ)_(μ≤2ΣR) ↦ Σ_μ X^μ·Y^(2ΣR−μ)·f_μ, and V· : Form_(j+1) → Form_(j+1+2ΣR) multiplication by V. Prove, for every nonzero p ∈ K² and j < 2ΣR:

- (a) h_E(p)_(ΣR−j) = ev_p(V⁻¹(Ψ_j(S(j+1)^(2ΣR+1)))), the preimage taken under V·.
- (b) For integral data E over ℚ, Ψ_j has entries 0 and 1, V· has integer entries of absolute value at most (2H)^(2ΣR), and ev_p for p ∈ ℤ² has integer entries of absolute value at most max(abs p₁, abs p₂)^j. At a prime P with reduced data E′, the reductions of Ψ_j, V· and ev_p are the matrices of (a) for E′ and p̄.

Route:

- (a) h_E(p)_(ΣR−j) = fibre_p(H_(j+1)) = ev_p(H_(j+1)(j+1)) (HeightsOfFilteredBinaryForms §§5.3(c) and 5.4(b)). Since j + 1 ≤ 2ΣR + 1, H_(j+1)(j+1) = {f : V·f ∈ G(j+1, j+1+2ΣR)} (HeightsOfFilteredBinaryForms §5.1), and G(j+1, j+1+2ΣR) = Ψ_j(S(j+1)^(2ΣR+1)), the sum of the μ·S(j+1) over the monomials μ of degree 2ΣR (HeightsOfFilteredBinaryForms §4.5).
- (b) Each λ_v = m_(v,00)X + m_(v,01)Y has coefficients at most H, so each coefficient of V is at most Π_v (2H)^(2R_v) = (2H)^(2ΣR) in absolute value. The reduced points have first rows m̄_v, so the reduction of V is the form V of E′, and the reductions of Ψ_j and ev_p are the same constructions over F̄_P.

*Needs:* HeightsOfFilteredBinaryForms §§4.1, 4.5, 5.1, 5.3, 5.4 and 8.1.

**Checks.**

- *One point.* For k = 1 at the point 0 with radius R, V = X^(2R), and h_E(p)_(R−j) = z_(R−j) for every nonzero p (HeightsOfFilteredBinaryForms §5.4, Checks).
- *No radius.* For ΣR = 0 there is no j < 2ΣR, and h_E(p) = const_0.

(AAC26, FH/MatrixMatrix.lean.)

### 7.2 Clause 7

*Clause 7 at C* states: for every k, all integral data E at k points and every p ∈ ℤ² with coprime coordinates, the points of E included, y = h_E(p) is fsg, D(y) ≤ Λ₇(C; E, p), and there is err from the primes to ℝ with err_P ≥ 0, Σ_(P∈s) err_P·log P ≤ Λ₇(C; E, p) for every finite set s of primes, and d(red_P∘y, h_(E′)(p̄))² ≤ 4ΣR·err_P at every prime P where E has reduced data E′.

Prove: clause 7 holds at every C ≥ 1856.

Route: y is fsg (HeightsOfFilteredBinaryForms §8.1(c)). For ΣR = 0, y = const_0 and err = 0 serve. Let ΣR ≥ 1, so k ≥ 1 and H ≥ 1, and let 𝒫 be the set of primes where E has reduced data. Fix j < 2ΣR.

- *Start.* S(j+1) is β₀-controlled with errors δ_P(j+1) against (E′.S(j+1))_(P∈𝒫), with β₀ = 2·(Σ_v D(z_v) + 90·(ΣR)²·log(2HΣR)): both claims of HeightsOfFilteredBinaryForms §8.3(B) at e = j + 1, and rd(red_P(S(j+1)), E′.S(j+1)) = rank E′.S(j+1) − rank S(j+1) ≤ δ_P(j+1) by HeightsOfFilteredBinaryForms §8.4 and (N1).
- *Operations.* 3.1(b) for the power with 2ΣR + 1 factors, 3.1(d) for the image under Ψ_j (N = 1), 3.1(e) for the preimage under V· (N = (2H)^(2ΣR)) and 3.1(d) for the image under ev_p (N = max(abs p₁, abs p₂)^j ≥ 1). By 7.1, for E and for E′ at p̄ ≠ 0 (4.1(a)), Y_j = y_(ΣR−j) is β_j-controlled with some errors ε^(j) against (h_(E′)(p̄)_(ΣR−j))_(P∈𝒫).
- *The constant.* With R = ΣR and L = log(2H(R + 1)), β_j is at most (2R + 1)·β₀ + 104·(R + 1)²·L + 2(R + 1)·ht p. The four λ-terms of the operations are 2λ of arguments at most 4(R + 1)², each at most 24·(R + 1)²·L since λ(n) ≤ 12m²·log(2Hm) for n ≤ 4m²; the logarithmic term of the preimage is (j + 1 + 2R)·2R·log(2H) ≤ 8·(R + 1)²·L; that of the last image is j·ht p.
- *Assembly.* D(y) = −Σ_(j<2ΣR) deg(Y_j) ≤ 2ΣR·max_j β_j by 3.1(a) and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1(f). Put err_P = 2·Σ_(j<2ΣR) ε^(j)_P ≥ 0; then Σ_(P∈s) err_P·log P ≤ 4ΣR·max_j β_j by 3.1(a). Both y and h_(E′)(p̄) have integer steps within ΣR (HeightsOfFilteredBinaryForms §5.4(b), ArithmeticGaussianGeometriesPartII §4.1(e)), so 1.1(a), (c) give d(red_P∘y, h_(E′)(p̄))² ≤ 2ΣR·Σ_j rd(red_P(Y_j), h_(E′)(p̄)_(ΣR−j)) ≤ 2ΣR·err_P ≤ 4ΣR·err_P.
- *The count.* 4R·max_j β_j ≤ (R + 1)²·(16·Σ_v D(z_v) + (R + 1)²·((16·90 + 416)·L + 8·ht p)), which is at most Λ₇(C; E, p) for C ≥ 1856, as Σ_v D(z_v), L and ht p are nonnegative.

*Needs:* 1.1, 3.1, 4.1, 7.1; HeightsOfFilteredBinaryForms §§5.4, 8.1, 8.3 and 8.4; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1; ArithmeticGaussianGeometriesPartII §§4.1 and 5.1.

**Checks.**

- *One point.* For k = 1, y = z at every p ≠ 0 and h_(E′)(p̄) = red_P∘z, at distance 0; D(z) ≤ Λ₇(C; E, p) for C ≥ 1, as D(z) ≤ (R + 1)²·D(z).
- *The constant.* 16·90 + 416 = 1856; the bound for λ at n = 4m² and m = H = 1 reads 4·log 8 ≈ 8.3 ≤ 12·log 2 ≈ 8.3, with log 8 = 3·log 2 an equality.

(AAC26, FH/ComapSubmodule.lean, FH/ExistsLogCard.lean and FH/ErrBound.lean for the route, FH/MatrixMatrix.lean for the matrices, LDP/ArithmeticFinRange2.lean for the threshold 1856.)

### Examples

One point, where every level of the fibre is a level of z and the reduction error vanishes.

### Dependencies

7.1 uses HeightsOfFilteredBinaryForms §§4.1, 4.5, 5.1, 5.3, 5.4 and 8.1. 7.2 uses 1.1, 3.1, 4.1 and 7.1, HeightsOfFilteredBinaryForms §§5.4, 8.1, 8.3 and 8.4, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1 and ArithmeticGaussianGeometriesPartII §§4.1 and 5.1.

## Layer 8: The place function at a prime

Throughout, E is integral data at k points such that the point (0, 1), the point 0 of P¹, is off the points of E, and c₀ = (1, 0, …, 0) is the evaluation at (0, 1) on Form_e, which reads the coefficient f_0. For an integer u ≠ 0 with (u, 1) off the points, ev_u = (u^i)_(i<e) is the evaluation at (u, 1). Since both points are off the points, rank c₀·S(e) = rank ev_u·S(e) = ρ_e (HeightsOfFilteredBinaryForms §4.4(a)). For a saturated family 𝔟 and z′ with integer steps within R′, j_1(𝔟; z′, R′) is the jet pairing at the identity matrix of HeightsOfFilteredBinaryForms §6.2, and J_1(h_E; z′, R′) the jet pairing of h_E at the identity matrix in its integer-step form (HeightsOfFilteredBinaryForms §6.4(a)).

### 8.1 The defects of evaluation at the point 0

Put τ₀(ℓ) = Σ_(1≤e≤2ΣR) ldef_ℓ(c₀, S(e)) for every prime ℓ. Prove: τ₀(ℓ) ≥ 0, and for every finite set s of primes

    Σ_(ℓ∈s) τ₀(ℓ)·log ℓ ≤ −deg(S(2ΣR)) + 8ΣR·λ(4ΣR) ≤ Σ_v D(z_v) + 186·(ΣR)²·log(2HΣR).

Route:

- *One degree.* For e ∈ ℕ: δ(S(e+1), c₀) ≤ 2λ(e + 2) (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.3(a) with N = 1); S(e+1) ∩ ker c₀ = X·S(e) (HeightsOfFilteredBinaryForms §4.4(a) at (0, 1), where l_(0,1) = X); deg(X·S(e)) ≤ deg(S(e)) + 2λ(2e + 1) (4.3(b) at p = (0, 1), with ht p = 0); and deg(c₀·S(e+1)) ≤ 0 by (D2). So gdef(c₀, S(e+1)) ≤ deg(S(e)) − deg(S(e+1)) + 4λ(2e + 2).
- *Telescoping.* Σ_(ℓ∈s) log ℓ·ldef_ℓ ≤ gdef, since every ldef_ℓ ≥ 0; summing over e < 2ΣR gives the first bound, with deg(S(0)) = 0 and λ(2e + 2) ≤ λ(4ΣR).
- *The constant.* HeightsOfFilteredBinaryForms §8.3(B) at e = 2ΣR bounds −deg(S(2ΣR)) by Σ_v D(z_v) + 90·(ΣR)²·log(2HΣR), and 8ΣR·λ(4ΣR) = 32·(ΣR)²·log(8ΣR) ≤ 96·(ΣR)²·log(2HΣR), since 8ΣR ≤ (2ΣR)³ for ΣR ≥ 1 and H ≥ 1. For ΣR = 0, τ₀ = 0.

*Needs:* 4.3; HeightsOfFilteredBinaryForms §§4.4 and 8.3; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.3; ArakelovDegreesOnArithmeticGaussianGeometries §2.1; ArithmeticGaussianGeometriesPartII §5.1, and ArithmeticGaussianGeometriesPartII §3.1 in a Check.

**Checks.**

- *One point at ∞.* For m = [[0, 1], [−1, 0]], with first row (0, 1), the local coefficients are ±f_(e−1−j), so S(e) = {f : f_(e−1−j) ∈ z_(R−j) for j < e} is a product of levels in the coordinates, and c₀ is the projection onto the coordinate 0, with c₀·S(e) = z_(R−e+1). r_ℓ of a product is the product of the r_ℓ (ArithmeticGaussianGeometriesPartII §3.1(a)), so ldef_ℓ(c₀, S(e)) = 0 and τ₀ = 0.
- *The constant.* 90 + 96 = 186; at ΣR = H = 1, 8·λ(4) = 32·log 8 ≈ 66.5 ≤ 96·log 2 ≈ 66.5, an equality since log 8 = 3·log 2.

(AAC26, FH/Range.lean for τ₀ and the bound, LDP/ArithmeticFinRange2.lean for the threshold 186.)

### 8.2 The local bound in one degree

Let u ≠ 0 with (u, 1) off the points, ℓ a prime, ω = v_ℓ(u), R′ ∈ ℕ, and z′ fsg with integer steps within R′. Prove, for every e ≥ 1:

    ω·(j_1(H_e; z′, R′) − m(z′)·ρ_e) − 2R′·ldef_ℓ(c₀, S(e)) ≤ h_ℓ(ev_u·S(e), ev_ℓ(ω·z′)).

Route: apply 2.3 at the prime ℓ, with r = r_ℓ, Γ = S(e), n = 2R′, H = jets^1_(2R′)(H_e), U_i = z′_(R′−i) and 𝔫 = scale_(R′ω)(Λ_ℓ(ω·z′)). Its hypotheses:

- rank ev_u·S(e) = rank c₀·S(e) = ρ_e;
- trunc·S(e) ⊆ H, since S(e) ⊆ H_e(e) (HeightsOfFilteredBinaryForms §5.1(c)) and at the identity matrix the local coefficients are the coordinates;
- σ·H ⊆ H: multiplication by X raises local indices at the identity (HeightsOfFilteredBinaryForms §1.2(b)), maps H_e(e′) into H_e(e′ + 1), and images under a matrix commute with the directed joins defining the jets (HeightsOfFilteredBinaryForms §2.3, ContinuousRankLatticesAndFiltrations §10.3);
- U_i = W for i ≥ 2R′, and scale_(iω)(r_ℓ(U_i)) ⊆ 𝔫 by 2.1(a).

Here rank H = 2R′·ρ_e (HeightsOfFilteredBinaryForms §§2.3(a) and 5.3(a)) and rank(H ∩ ∏_(i<2R′) z′_(R′−i)) = j_1(H_e; z′, R′) + R′·ρ_e (HeightsOfFilteredBinaryForms §6.2). So 2.3 gives rel(r_ℓ(ev_u·S(e)), 𝔫) ≤ 2R′·ldef_ℓ(c₀, S(e)) + ω·(R′·ρ_e − j_1(H_e; z′, R′)). Finally 𝔫 = scale_φ(ev_ℓ(ω·z′)) with φ = (R′ − m(z′))·ω ≥ 0 (2.1(a)), and 1.2 with S = r_ℓ(ev_u·S(e)), of local rank ρ_e, gives φ·ρ_e − rel(r_ℓ(ev_u·S(e)), 𝔫) ≤ h_ℓ(ev_u·S(e), ev_ℓ(ω·z′)).

*Needs:* 1.2, 2.1, 2.3; HeightsOfFilteredBinaryForms §§1.2, 2.3, 4.4, 5.1, 5.3 and 6.2; ArithmeticGaussianGeometriesPartII §5.1; ContinuousRankLatticesAndFiltrations §10.3.

**Checks.**

- *ω = 0.* For ℓ not dividing u, the claim reads −2R′·ldef_ℓ(c₀, S(e)) ≤ h_ℓ(ev_u·S(e), o_ℓ) = 0.
- *Constant hulls.* If H_e = const U for a step-generated U, then j_1(const U; z′, R′) = ⟨1_U, z′⟩ (HeightsOfFilteredBinaryForms §6.2(c)) and ρ_e = rank U; the left side is ω·(⟨1_U, z′⟩ − m(z′)·rank U) − 2R′·ldef, where ⟨1_U, z′⟩ − m(z′)·rank U = M(1_U°, z′°) is the mixed moment of the centred filtrations.

(AAC26, FH/PadicValIntBound.lean for the local bound, FH/Shift.lean for the jets.)

### 8.3 Clause 8

*Clause 8 at C* states: for every k and all integral data E at k points with (0, 1) off the points, there is τ₀ from the primes to ℝ with τ₀ ≥ 0, Σ_(ℓ∈s) τ₀(ℓ)·log ℓ ≤ Σ_v D(z_v) + C·(ΣR)²·log(2HΣR) for every finite set s of primes, and

    v_ℓ(u)·(J_1(h_E; z′, R′) − m(z′)·Σ_v m(z_v)) − 2R′·τ₀(ℓ) ≤ b^ℓ_(spec_(u,1))(ev_ℓ(v_ℓ(u)·z′))

for every integer u ≠ 0 with (u, 1) off the points, every prime ℓ, every R′ ∈ ℕ and every fsg z′ with integer steps within R′.

Prove: clause 8 holds at every C ≥ 186, with τ₀ of 8.1.

Route: the bound for τ₀ is 8.1. Sum 8.2 over 1 ≤ e ≤ 2ΣR:

- the right sides sum to b^ℓ_y(ev_ℓ(ω·z′)) for y = spec_(u,1), whose levels on (−ΣR, ΣR] are the ev_u·S(e) (HeightsOfFilteredBinaryForms §4.4), by LatticeSystemsWithRealScalingAndPlaces §13.5 for the place at ℓ (the point has index 0);
- Σ_e j_1(H_e; z′, R′) = J_1(h_E; z′, R′) + ΣR·m(z′): in the integer-step form of HeightsOfFilteredBinaryForms §6.4(a), the levels H_e with e > 2ΣR are const W, where j_1 = m(z′) cancels the term m(z′) for a < 0, the level H_0 = const 0 contributes 0, and the ΣR unit intervals of (−ΣR, 0] carry the term −m(z′);
- Σ_e ρ_e = rank S(2ΣR) = ΣR + Σ_v m(z_v) (HeightsOfFilteredBinaryForms §4.3(b) at e = 0, mass 1).

So the left sides sum to ω·(J_1(h_E; z′, R′) − m(z′)·Σ_v m(z_v)) − 2R′·τ₀(ℓ).

*Needs:* 8.1, 8.2; HeightsOfFilteredBinaryForms §§4.3, 4.4, 5.1, 6.2 and 6.4; LatticeSystemsWithRealScalingAndPlaces §§12.2 and 13.5; ArithmeticGaussianGeometriesPartII §5.1.

**Checks.**

- *Units.* For u = ±1, every v_ℓ(u) = 0 and the clause reads −2R′·τ₀(ℓ) ≤ b^ℓ_y(o_ℓ) = 0.
- *No radius.* For ΣR = 0, τ₀ = 0, h_E = const(0) has J_1(h_E; z′, R′) = ⟨0, z′⟩ = 0 (HeightsOfFilteredBinaryForms §6.4(g)), y = const_0, and the clause reads 0 ≤ 0.

(AAC26, MDD/ScalarColumnImage.lean for the clause, FH/PadicValIntBound.lean for the sum, LDP/ArithmeticFinRange2.lean for the threshold 186.)

### Examples

Units u = ±1, where the clause reduces to τ₀ ≥ 0; constant hull families, whose local bound is a mixed moment of centred filtrations.

### Dependencies

8.1 uses 4.3, HeightsOfFilteredBinaryForms §§4.4 and 8.3, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.3, ArakelovDegreesOnArithmeticGaussianGeometries §2.1 and ArithmeticGaussianGeometriesPartII §5.1, and ArithmeticGaussianGeometriesPartII §3.1 in a Check. 8.2 uses 1.2, 2.1 and 2.3, HeightsOfFilteredBinaryForms §§1.2, 2.3, 4.4, 5.1, 5.3 and 6.2, ArithmeticGaussianGeometriesPartII §5.1 and ContinuousRankLatticesAndFiltrations §10.3. 8.3 uses 8.1 and 8.2, HeightsOfFilteredBinaryForms §§4.3, 4.4, 5.1, 6.2 and 6.4, LatticeSystemsWithRealScalingAndPlaces §§12.2 and 13.5 and ArithmeticGaussianGeometriesPartII §5.1.

## Layer 9: The inequality at 0, 1, ∞ and a/c

Throughout, a, b, c ∈ ℕ with 1 ≤ a ≤ b, a + b = c and gcd(a, b) = 1, and R₀, R₁ ≥ 1. *Four-point data* E are data at four points over ℚ in M (HeightsOfFilteredBinaryForms §4.1) whose matrices have the first rows (1, 0), (−1, 1), (0, 1) and (c, −a), that is the points 0, 1, ∞ and a/c, with radii (R₀, R₀, R₀, R₁) and fsg filtrations z_0, …, z_3. Put n = ΣR = 3R₀ + R₁ and w = spec_(1,−1). Let E₃ be the integral data at the points 0, 1, ∞ with the matrices 1, [[−1, 1], [−1, 0]] and [[0, 1], [−1, 0]], of determinant 1 and H = 1, the radii R₀ and the filtrations z_0, z_1, z_2. Put Λ₃ = ∏_(j<2R₁) (z_3)_(R₁−j), γ = [[1, a], [0, c]], and for e ≥ 2R₁ let J_e be the integer 2R₁ × e matrix that sends f ∈ Form_e to the first 2R₁ coefficients of f∘γ = f(X + aY, cY).

### 9.1 Four-point data

Prove:

- (a) The four first rows are pairwise non-proportional, and (c, −a) is primitive. So there are integral data E^ℤ with these first rows, the radii of E and the filtrations z_v; E and E^ℤ have the same sections, specialisations and saturated filtration. The values at (1, −1) are u_v(1, −1) = 1, −2, −1 and a + c, so (1, −1) is off the points, with ht(1, −1) = 0.
- (b) S(e) = E₃.S(e) ∩ J_e⁻¹(Λ₃) for e ≥ 2R₁.
- (c) [J_(2n) | 1]·(E₃.S(2n) ⊕ Λ₃) = W^(2R₁).
- (d) Let (g_v, u_v) be (1, a), ([[−1, 1], [−1, 0]], b) and ([[0, 1], [−1, 0]], c) for v = 0, 1, 2, and Φ_(g_v) the matrix of f ↦ f∘g_v. For e ≥ 2R₁, the entry (j, i) of J_e·Φ_(g_v) is divisible by u_v^(i−j) for i ≥ j.

Route:

- (a) The six minors are 1, 1, −a, −1, −b and −c, all nonzero. gcd(a, c) = gcd(a, b) = 1, so x·a + y·c = 1 for integers x, y (Mathlib `Int.gcd_eq_gcd_ab`), and [[c, −a], [x, y]] has determinant 1. The sections depend only on the first rows (HeightsOfFilteredBinaryForms §4.6(a)), and so do the specialisations and the saturated filtration (HeightsOfFilteredBinaryForms §5.5(b)).
- (b) By HeightsOfFilteredBinaryForms §1.2(c) the fourth matrix may be taken as g₃ = [[c, −a], [0, 1/c]], with g₃⁻¹ = [[1/c, a], [0, c]]. Then f∘g₃⁻¹ = (f∘γ)(X/c, Y), so the local coefficient of index j at g₃ is c^(−j) times the coefficient of index j of f∘γ, and nonzero rational multiples preserve the levels. The conditions of index j ≥ 2R₁ are empty, since (z_3)_(R₁−j) = W there; the first three points carry the conditions of E₃ (HeightsOfFilteredBinaryForms §1.2(c)).
- (c) The kernel of [J_(2n) | 1] on E₃.S(2n) ⊕ Λ₃ is {(f, −J_(2n)f)}, which projects isomorphically onto S(2n) by (b). By HeightsOfFilteredBinaryForms §4.3(b) for E at e = 0 and for E₃ at e = 2R₁, and rank Λ₃ = m(z_3) + R₁, the image has rank (2R₁ + Σ_(v<3) (m(z_v) + R₀)) + (m(z_3) + R₁) − Σ_v (m(z_v) + R_v) = 2R₁, and a distinguished subspace of full rank is everything (ContinuousRankLatticesAndFiltrations §10.2).
- (d) J_e·Φ_(g_v) sends f to the first 2R₁ coefficients of f∘(g_v·γ), where g_0γ = γ, g_1γ = [[−1, b], [−1, −a]] and g_2γ = [[0, c], [−1, −a]]. The image of X^i·Y^(e−1−i) is (X + aY)^i·(cY)^(e−1−i), (−X + bY)^i·(−X − aY)^(e−1−i) and (cY)^i·(−X − aY)^(e−1−i) respectively, and in each its coefficient of X^j·Y^(e−1−j) has the factor u_v^(i−j) when i ≥ j, since at most j of the i factors of the first power contribute X.

*Needs:* HeightsOfFilteredBinaryForms §§1.1, 1.2, 4.1, 4.3, 4.6, 5.5 and 8.1; ContinuousRankLatticesAndFiltrations §10.2; Mathlib `Int.gcd_eq_gcd_ab`.

**Checks.**

- *(a, b, c) = (1, 1, 2).* The points are 0, 1, ∞ and 1/2, the values at (1, −1) are 1, −2, −1, 3, and J_e reads the first 2R₁ coefficients of f(X + Y, 2Y).
- *Divisibility at the point 0.* For R₁ = 1 and e = 3, J_e·Φ_1 = J_e has the column of X²: (X + aY)² = X² + 2aXY + a²Y², whose coefficients of X⁰Y², X¹Y¹ are a², 2a, divisible by a² and a, as (d) requires.

(AAC26, FH/Disjoint.lean for the data, FH/ExistsIdealMvPolynomial.lean for (b) and (d), FH/LogLeComapSubmodule.lean for (c).)

### 9.2 The lower bound for the sections

Let ν be a change of integral structure whose support contains no prime dividing a·b·c·(a + c). Prove:

    deg_ν(S(2n)) ≥ deg_ν(E₃.S(2n)) − D_ν(z_3) + m(a; z_3, z_0) + m(b; z_3, z_1) + m(c; z_3, z_2)
                   + a(z_3, z_0; R₁, R₀, c/a) − log c·((n + Σ_v m(z_v))·(R₁ − m(z_3)) + 8R₁²) − Err₉,

where Err₉ = 4R₁·(n + R₀)·log 2 + λ(2n + 2R₁) + 2R₁·(120·R₀²·log(2R₀) + 3λ(4R₀ + 3)) + 3λ(4R₀R₁ + 6R₁ + 2n).

Route, outlined in three steps.

- *The restricted preimage.* By 9.1(b), (c), S(2n) is the projection of the kernel of [J_(2n) | 1] on X = E₃.S(2n) ⊕ Λ₃, whose image is W^(2R₁). The image inequality ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.4(a), with the local defects kept at the primes dividing abc, and the projection bound ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.2(b) give a lower bound for deg_ν(S(2n)) by deg_ν(X) = deg_ν(E₃.S(2n)) − D_ν(z_3) (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3(b), (d)), plus Σ_(ℓ | abc) log ℓ·ldef_ℓ([J_(2n) | 1], X), minus the degree defect of [J_(2n) | q·1] on X, less rank Λ₃·log q, for a positive rational q, minus λ(2n + 2R₁).
- *Local bounds.* At a prime ℓ dividing u_v, with ω = v_ℓ(u_v): by 9.1(d) and 2.1, the j-th coordinate of [J_(2n) | 1]·r_ℓ(X) lies in scale_(ω(R₀−j))(Λ_ℓ(ω·z_v)) + r_ℓ((z_3)_(R₁−j)). The bracket of LatticeSystemsWithRealScalingAndPlaces §13.1 then bounds ldef_ℓ([J_(2n) | 1], X) below by b^ℓ_(z_3)(ev_ℓ(ω·z_v)) + ω·Σ_(j<2R₁) (1 − rank (z_3)_(R₁−j))·(R₀ − j − m(z_v)). a, b and c are pairwise coprime, so the three sets of primes are disjoint, and the sums over ℓ give the local pairings m(u_v; z_3, z_v) with terms log u_v·(…).
- *The archimedean bound.* The degree defect of [J_(2n) | q·1] on X, less rank Λ₃·log q, is bounded above by −a(z_3, z_0; R₁, R₀, c/a) plus explicit terms in log a, log c and log 2, through a factorisation of J_(2n) at the point 0 through the row tower t_(R₀)(c/a) of z_0 (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.7(c)), with weights 2^e·c^(e−1−j)·(c/a)^(j−R₀) and comparison matrices of entries at most 1, the column joins and comparison of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.4, and the row-tower bound with 120·R₀²·log(2R₀). This step carries the difficulty: q must be chosen so that one rescaling of the second block serves all 2R₁ rows, and the comparison must be uniform in j.

Combining the three steps, with log b ≤ log c ≤ log 2 + log b, gives the bound.

*Needs:* 2.1, 4.2, 9.1; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.2, 2.4, 2.7, 3.3, 3.4 and 8.1; LatticeSystemsWithRealScalingAndPlaces §§13.1 and 13.5; ArithmeticGaussianGeometriesPartII §5.1.

**Checks.**

- *Trivial filtrations.* If every z_v = const_0, then D_ν(z_v) = 0, every m(u; z_3, ·) = 0 (as b^ℓ_(const_0) = 0), Σ_v m(z_v) = 0 and m(z_3) = 0. S₀(const_0, R₀) = W^(R₀+1) ⊕ 0^(R₀), the values of z_3 are W at the R₁ integers of (−R₁, 0] and 0 at those of (0, R₁], so a(const_0, const_0; R₁, R₀, x) = R₁·δ_ℚ(W^(R₀+1), (x^(−R₀), …, x^(−1), 1)) with x = c/a. The bound reads deg_ν(S(2n)) ≥ deg_ν(E₃.S(2n)) + R₁·δ_ℚ(W^(R₀+1), (x^(−R₀), …, 1)) − log c·(n·R₁ + 8R₁²) − Err₉.
- *The error at R₀ = R₁ = 1.* n = 4, and Err₉ = 4·5·log 2 + λ(10) + 2·(120·log 2 + 3λ(7)) + 3λ(18) ≈ 13.9 + 30.0 + 166.4 + 110.8 + 193.5 ≈ 514.5, far below 1191·n³·log(2n) = 1191·64·log 8 ≈ 1.6·10⁵.

(AAC26, FH/AevalIdentity.lean for the statement with 8·R₁²·log c, FH/WeierstrassPIdentity.lean for the local bounds, FH/EvalIff.lean for the archimedean bound, FH/LogLeComapSubmodule.lean for the restricted preimage.)

### 9.3 Clause 9

*Clause 9 at C* states: for all a, b, c, R₀, R₁ as above, all four-point data E and every change ν whose support contains no prime dividing a·b·c·(a + c), with w = spec_(1,−1) and n = 3R₀ + R₁,

    −D_ν(z_3) + m(a; z_3, z_0) + m(b; z_3, z_1) + m(c; z_3, z_2) + a(z_3, z_0; R₁, R₀, c/a)
      ≤ log c·r(z_3)·r(w) + 9R₁²·log c + D_ν(z_0) + D_ν(z_1) + D_ν(z_2) − D_ν(w) + C·n³·log(2n).

Nothing here depends on the second rows (9.1(a)).

Prove: clause 9 holds at every C ≥ 1569.

Route:

- *Upper bound.* 6.2 for E^ℤ at p = (1, −1), where ht p = 0, with 𝔓_3 the primes dividing a + c and the other 𝔓_v empty, so that L_3 = log(a + c), together with 4.2(b), gives deg_ν(S(2n)) ≤ −(n + m(w))·(R₁ − m(z_3))·log(a + c) + log(a + c)·r(z_3)·r(w) − D_ν(w) + ε_a, with ε_a ≤ 160·n²·log(2n).
- *Lower bound.* 9.2, and HeightsOfFilteredBinaryForms §8.3(A) for E₃ at e = 2n ≥ 6R₀, with H = 1: deg_ν(E₃.S(2n)) ≥ −Σ_(v<3) D_ν(z_v) − 360·n²·log(4n).
- *Assembly.* m(w) = Σ_v m(z_v) (HeightsOfFilteredBinaryForms §5.4(d)), (n + m(w))·(R₁ − m(z_3)) ≥ 0 and log c ≤ log(a + c) ≤ log 2 + log c, so the term −(n + m(w))·(R₁ − m(z_3))·log(a + c) of the upper bound is at most the term −(n + Σ_v m(z_v))·(R₁ − m(z_3))·log c of the lower bound, and the two cancel in the right direction; and 8R₁²·log c ≤ 9R₁²·log c. The remaining errors are log 2·r(z_3)·r(w) ≤ n²·log(2n), ε_a, 360·n²·log(4n) ≤ 720·n²·log(2n) and Err₉; for n ≥ 4 each term of Err₉ is bounded by a multiple of n³·log(2n) (8, 2, 240 + 24 and 36 respectively), and the total is at most 1191·n³·log(2n) ≤ 1569·n³·log(2n).

*Needs:* 4.2, 6.2, 9.1, 9.2; HeightsOfFilteredBinaryForms §§5.4 and 8.3; and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.3 in a Check.

**Checks.**

- *(a, b, c) = (1, 1, 2).* Only the prime 2 contributes to the local pairings, through m(2; z_3, z_2).
- *Trivial filtrations.* If moreover all four filtrations are const_0, then w = const_0 and the clause reads R₁·δ_ℚ(W^(R₀+1), (2^(−R₀), …, 2^(−1), 1)) ≤ 9R₁²·log 2 + C·n³·log(2n), which holds for C ≥ 1: by ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.3(a) with N = 1 the left side is at most 2R₁·λ(R₀ + 2) ≤ 2n²·log(2n).
- *The constants.* 200 + 8·90 + 2·160 + 329 = 1569, the count of the source; the count above, 1 + 160 + 720 + 8 + 2 + 240 + 24 + 36 = 1191, uses the constants 160 of 6.2 and 120 of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.7(c).

(AAC26, MDD/ScalarColumnImage.lean for the clause, FH/Disjoint.lean for the upper bound, LDP/ArithmeticFinRange2.lean for the threshold 1569 and the use of R₁²·log c ≥ 0.)

### Examples

The triple (1, 1, 2), with the points 0, 1, ∞ and 1/2; trivial filtrations, where the clause bounds a row-tower defect of W^(R₀+1).

### Dependencies

9.1 uses HeightsOfFilteredBinaryForms §§1.1, 1.2, 4.1, 4.3, 4.6, 5.5 and 8.1, ContinuousRankLatticesAndFiltrations §10.2 and Mathlib. 9.2 uses 2.1, 4.2 and 9.1, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§2.2, 2.4, 2.7, 3.3, 3.4 and 8.1, LatticeSystemsWithRealScalingAndPlaces §§13.1 and 13.5 and ArithmeticGaussianGeometriesPartII §5.1. 9.3 uses 4.2, 6.2, 9.1 and 9.2 and HeightsOfFilteredBinaryForms §§5.4 and 8.3, and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §2.3 in a Check.

## Layer 10: The ten estimates

### 10.1 The ten estimates at a constant

For a real C, *the ten estimates at C* for (𝔄, deg) are:

- (0) C ≥ 0.
- (1) For every finitely supported filtration x on the alphabet of 𝔄 (EntropyProfilesAndGaussianModels §§4.1 and 4.3), every δ > 0, θ ∈ ℝ and A ≥ 0, T = trunc_A(disc_(δ,θ)(F x)) is fsg and D(T) ≤ C·(‖F x‖ + δ).
- (2) For all fsg y, z on the grid (δ, R) with 0 < δ ≤ R (ArakelovDegreesOnArithmeticGaussianGeometriesPartII, Conventions), Σ_ℓ log ℓ·sci_ℓ(y, z) is finite and D(y ⊞ z) + Σ_ℓ log ℓ·sci_ℓ(y, z) ≤ D(y) + D(z) + C·R·log(2R/δ), with the box defects sci_ℓ of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §6.1.
- (3) For every B ∈ ℕ, pairwise disjoint finite sets I_0, …, I_(B−1) of coordinates, g ∈ 𝒢, every change ν, every map c from the primes to {0, …, B − 1} and every a ∈ ℝ satisfying the conditions (i) and (ii) of ArakelovDegreesOnArithmeticGaussianGeometriesPartII §7.4, every R ∈ ℕ and every fsg y with integer steps within R: −D_ν(y) ≤ 5·B^(3/4)·a·r(y) + C·B^(3/2)·R·log(2 + R·B·a).
- (4)–(9) Clause 4 (6.4), clause 5 (6.5), clause 6 (5.3), clause 7 (7.2), clause 8 (8.3) and clause 9 (9.3) at C.

Prove: if the ten estimates hold at C, they hold at every C′ ≥ C; and so does each estimate on its own.

Route: in each estimate C multiplies a nonnegative quantity, and nothing else depends on C:

- (1) ‖F x‖ + δ > 0; (2) R·log(2R/δ) ≥ R·log 2 > 0;
- (3) for B = 0 there is no map from the primes to the empty set, so (3) is empty; for B ≥ 1, a ≥ 0 by (ii), and B^(3/2)·R·log(2 + R·B·a) ≥ 0;
- (4), (6), (8): (ΣR)²·log(2HΣR) ≥ 0, since H ≥ 1 when ΣR ≥ 1 and log 0 = 0;
- (5): both terms of Err₅ are nonnegative, since H ≥ 1 when k ≥ 1, and log(2kR) ≥ 0 or kR = 0;
- (7): Σ_v D(z_v) ≥ 0 (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1(a)), ht p ≥ 0, and log(2H(ΣR + 1)) ≥ 0, or H = 0 and log 0 = 0;
- (9): n³·log(2n) > 0.

*Needs:* 5.3, 6.4, 6.5, 7.2, 8.3, 9.3; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.1, 3.3, 6.1 and 7.4 and its Conventions; EntropyProfilesAndGaussianModels §§4.1 and 4.3; and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §5.2 in a Check.

**Checks.**

- *The zero path in (1).* For x the zero path, F x = const_0 and T is a constant filtration with D(T) = 0 (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §5.2, Checks); (1) reads 0 ≤ C·δ, which fails for C < 0. So (1) holds at C exactly when C ≥ 0 for this x, as (0) requires in general.
- *The trivial change in (3).* With n_ℓ = o_ℓ for every ℓ, a may be 0, and (3) reads −D(y) ≤ C·B^(3/2)·R·log 2.

(AAC26, MDD/ScalarColumnImage.lean, where the ten estimates are one structure.)

### 10.2 The ten estimates at 2000

Suppose that every size that occurs at a coordinate of the alphabet of 𝔄 occurs at infinitely many coordinates, and that every 𝒢-invariant L² filtration of Sub(1) is constant (ArakelovDegreesOnArithmeticGaussianGeometriesPartII, Layer 7). Prove:

- (a) For every Arakelov degree deg on 𝔄, the ten estimates hold at every C ≥ 1856, in particular at C = 2000.
- (b) On every coordinate alphabet, for every 𝔄 and deg, the estimates (0)–(2) and (4)–(9) hold at every C ≥ 1856.
- (c) Every arithmetic Gaussian geometry on the mixed alphabet satisfies the hypotheses of (a).
- (d) The pair of conditions C ≥ (3 + 4·3^(1/2))·π and C ≥ 1856 is the condition C ≥ 1856, since (3 + 4·3^(1/2))·π ≤ 11·4 = 44.

Route: each estimate holds from a threshold, and 10.1 extends it to every larger C. The thresholds:

- (0) 0;
- (1) κ ≤ 2·log 2 + 4·3^(1/2) < 9 (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §5.2(b), (c)), with ‖x‖ = ‖F x‖ (EntropyProfilesAndGaussianModels §§8.5 and 10.3);
- (2) 24·log 24 ≈ 76.3 (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §6.3);
- (3) 18·24·log 24 + 33 ≈ 1405.9, with the factor 3, which implies the factor 5 since a·r(y) ≥ 0 (ArakelovDegreesOnArithmeticGaussianGeometriesPartII §7.4); this is the only estimate that needs the hypotheses of (a);
- (4) 920 (6.4); (5) 570 (6.5); (6) 90 (5.3); (7) 1856 (7.2); (8) 186 (8.3); (9) 1569 (9.3).

The largest is 1856. (c) is EntropyProfilesAndGaussianModels §1.1 (the mixed alphabet is rich) and ArithmeticGaussianGeometriesPartII §5.2(b). (d) uses 3^(1/2) ≤ 2 and π ≤ 4 (Mathlib `Real.pi_le_four`).

*Needs:* 5.3, 6.4, 6.5, 7.2, 8.3, 9.3, 10.1; ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§5.2, 6.3 and 7.4; ArithmeticGaussianGeometriesPartII §5.2; EntropyProfilesAndGaussianModels §§1.1, 8.5 and 10.3; Mathlib `Real.pi_le_four`, `Real.sqrt`.

**Checks.**

- *The constants.* (3 + 4·3^(1/2))·π ≈ 31.19 and 2·log 2 + 4·3^(1/2) ≈ 8.31 lie below 1856; 18·24·log 24 + 33 ≈ 1405.9 < 1761 = 18·96 + 33 < 1856 = 16·90 + 416; and 920 = 8·90 + 200, 570 = 4·90 + 200 + 10, 186 = 90 + 96, 1569 = 200 + 8·90 + 2·160 + 329.
- *Where the alphabet matters.* On the binary alphabet (ℕ, all sizes 2) the size 2 occurs at every coordinate, so the hypothesis on the alphabet holds. On the alphabet with s(0) = 3 and s(n) = 2 for n ≥ 1, the size 3 occurs once, so it fails: there (a) is not claimed, and (b) is.

(AAC26, BFI/DegLog4.lean for the two thresholds, BFI/DegLog3.lean for C = 2000, LDP/HpSumLeSum2.lean for (1), (2) and (6), LDP/ArithmeticBox2.lean for (3).)

### Examples

The zero path, whose step filtration has height 0; the mixed alphabet, on which every arithmetic Gaussian geometry satisfies the ten estimates at 2000.

### Dependencies

10.1 uses 5.3, 6.4, 6.5, 7.2, 8.3 and 9.3, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.1, 3.3, 6.1 and 7.4 and its Conventions, and EntropyProfilesAndGaussianModels §§4.1 and 4.3, and ArakelovDegreesOnArithmeticGaussianGeometriesPartII §5.2 in a Check. 10.2 uses 5.3, 6.4, 6.5, 7.2, 8.3, 9.3 and 10.1, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§5.2, 6.3 and 7.4, ArithmeticGaussianGeometriesPartII §5.2, EntropyProfilesAndGaussianModels §§1.1, 8.5 and 10.3 and Mathlib.

## Downstream consumers

The roadmaps named here are planned roadmaps of this family, under the names they are planned with.

- PrimePowerFiltrationSystemsPartII is planned to use the ten estimates at C = 2000 (10.2) in its residue log bound.
- RankDimensionComparisonAndPrimeVanishingPartIII is planned to use that every Arakelov degree on the mixed alphabet satisfies the ten estimates at 2000 (10.2).
- FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry is planned to use the ten estimates at 2000 (10.2) for its packages over a number field, to compare its counterparts over a number field of the estimates (1), (2), (4), (6) and (7) with Layers 5–7 and 10, and to apply the one-prime lemmas of Layer 2 at the places of a number field.

## Scope and ownership

This roadmap owns:

- the estimates at integer points for integral data over an arithmetic Gaussian geometry: good reduction of sections (Layer 5), heights at coprime points (Layer 6), fibres at coprime points (Layer 7), the place function at a prime (Layer 8) and the inequality at 0, 1, ∞ and a/c (Layer 9);
- the values of the points at integer points, the allocation of shared primes, the local pairing m(u; y, z), and multiplication by the linear form of a coprime point (Layer 4);
- the scaled levels of a dilated filtration and the jet comparison at one prime (2.1, 2.3);
- the ten estimates at a constant and their validity at every C ≥ 1856 (Layer 10).

Placed here, with their natural home elsewhere; each is stated in a section of its own and uses no other section of this roadmap except Layer 1:

- 1.1, the distance of bounded filtrations, belongs with ContinuousRankLatticesAndFiltrations Layer 5.
- 1.2, local heights from a containment, belongs with LatticeSystemsWithRealScalingAndPlaces Layer 13.
- 1.3, congruences, rates and chains in closed systems, belongs with LatticeSystemsWithRealScalingAndPlaces Layers 4 and 5.
- 2.2, the image bound at a point, belongs with ArakelovDegreesOnArithmeticGaussianGeometriesPartII Layer 3, beside its one-prime forms of local heights.
- 3.1, controlled subspaces, belongs with ArakelovDegreesOnArithmeticGaussianGeometriesPartII Layer 4, beside the preimage bounds and their rank jumps under reduction.

Stated elsewhere and used here, not restated:

- HeightsOfFilteredBinaryForms: forms, their matrices and local coefficients (1.1, 1.2); data at points, sections, interpolation, specialisations, generated sections and dependence on the data (4.1, 4.3–4.6); jets of saturated families (2.3); hull families and the saturated filtration with its fibres (5.1, 5.3–5.5); jet pairings (6.2, 6.4); integral and reduced data, the master inequality, the bounds with the constant 90 and the reduction of sections (8.1–8.4).
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII: grid filtrations (1.2), the degree defects and their calculus (2.1, 2.3, 2.4), the linear forms m_p (2.6), row towers (2.7), filtration heights (3.1), changes of integral structure (3.3), the image inequality (3.4), the three estimates (5.2, 6.3, 7.4) with box defects (6.1), and the quantity a (8.1).
- ArakelovDegreesOnArithmeticGaussianGeometries: Arakelov degrees and their first consequences (2.1, 2.2), and the step family (Conventions).
- ArithmeticGaussianGeometriesPartII: systems read over a ring (1.1), image defects of saturated realisations (3.1, 3.2), residue data (4.1), arithmetic Gaussian geometries and fixed filtrations on the mixed alphabet (5.1, 5.2), and the consequences at every prime (5.3).
- ArithmeticGaussianGeometries: saturated realisations (2.1).
- LatticeSystemsWithRealScalingAndPlaces: closed systems, scalar conditions, the scaling flow and purity (4.1, 4.2, 4.4, 5.3), places, ev and b (11.1, 12.2, 12.3), and local heights with the pairing formula (13.1, 13.3, 13.5).
- ContinuousRankLatticesAndFiltrations: L² filtrations and their reparametrisations (3.1–3.3), joint rank measures and moments (4.3, 4.4), the distance and the levelwise L¹ bound (5.1, 5.2), measured and finite-mass systems with rank–nullity (10.1–10.3).
- EntropyProfilesAndGaussianModels: coordinate alphabets and the mixed alphabet (1.1), finitely supported filtrations (4.1, 4.3), and the consequences of the Gaussian chain law (8.5, 10.3).

Not in this roadmap:

- the forms, sections and saturated filtrations themselves, and the bounds for sections with the constant 90, which are HeightsOfFilteredBinaryForms;
- counterparts of the estimates over a number field, prime-power filtration systems and their residue log bound, and the comparison of ranks with dimensions of polynomial spaces, which belong to the planned roadmaps named under Downstream consumers;
- the development's uses of the ten estimates, and statements about tensors.

Roadmaps and libraries that use nearby words own other objects: the four-point condition of Gromov hyperbolicity and of tree metrics (ContinuumRandomTrees and its neighbours), good reduction of varieties and abelian varieties (NeronModelsAndSemistableAbelianVarieties and its neighbours), and heights of points (HeightsRationalPointsAndObstructions).

## Exact supplier contracts

### From Mathlib

- `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`: `Real.log`, `Real.log_zero` (log 0 = 0) and `Real.log_nat_eq_sum_factorization`, used in the Conventions, 4.1 and 4.2.
- `Mathlib/NumberTheory/Padics/PadicVal/Basic.lean`: `padicValInt`, `padicValInt.zero`, `padicValInt.eq_zero_of_not_dvd` and `padicValInt.mul`, used in 2.1, 4.1 and 4.2.
- `Mathlib/RingTheory/Coprime/Basic.lean`: `IsCoprime`; `Mathlib/RingTheory/Coprime/Lemmas.lean`: `IsCoprime.pow`; `Mathlib/Data/Int/GCD.lean`: `Int.gcd_eq_gcd_ab`; used in 4.1, 4.3 and 9.1.
- `Mathlib/LinearAlgebra/Matrix/Adjugate.lean`: `Matrix.adjugate_fin_two`, used in 6.1.
- `Mathlib/Analysis/SpecialFunctions/Trigonometric/Basic.lean`: `Real.pi_le_four`; `Mathlib/Analysis/Real/Sqrt.lean`: `Real.sqrt`; used in 10.2.

### From Tau Ceti

No pinned Tau Ceti declaration states a target here. Tau Ceti has no arithmetic Gaussian geometries, Arakelov degrees in this sense, filtration heights or residue data.

### From TauCetiRoadmap.HeightsOfFilteredBinaryForms

- Conventions and §§1.1, 1.2: forms, multiplication, evaluation, local coefficients, and the independence of local conditions from the second rows (1.2(c)); used in 4.3, 6.1, 6.3, 8.2 and 9.1.
- §2.3: jets of saturated families with rank q·rank 𝔟; used in 8.2.
- §§4.1, 4.3–4.6: data and sections, the rank of sections, evaluation off the points and the specialisation, generated sections, and dependence on the first rows; used in Layers 5–9.
- §§5.1, 5.3–5.5: hull families, their ranks and fibres, the saturated filtration with the identity of 5.4(d), and radii and shifts (5.5(b)); used in 5.1, 6.5, 7.1, 8.2 and 9.1.
- §§6.2, 6.4: the jet pairing j_1 at the identity matrix and the integer-step form of J_1; used in 8.2 and 8.3.
- §§8.1–8.4: integral and reduced data, the master inequality 8.2(b), the bounds 8.3(A), (B) with the constant 90, and the reduction of sections 8.4(C), (D); used in Layers 4–9.

### From TauCetiRoadmap.ArakelovDegreesOnArithmeticGaussianGeometriesPartII

- Conventions: λ, ht, m_p, fsg filtrations, grids and integer steps; used throughout.
- §1.2(e): ‖y°‖ ≤ R for y on the grid (1, R); used in 6.5.
- §§2.1, 2.3, 2.4: the rational degree defect with its scaling and restriction laws, the bound 2.3(a) for arbitrary matrices, and the comparison 2.4(b) through a bounded map with the constant 2λ; used in 3.1, 6.2, 6.3, 8.1 and 9.2.
- §2.6: the two-sided bound for δ(S, m_p) and the division matrices of its route; used in 4.3.
- §2.7(c): the row tower S₀(z, R), t_R(x) and the bound m(z)·log abs(x) + 120·R²·log(2R); used in 6.3 and 9.2.
- §§3.1, 3.3, 3.4: filtration heights with D(y) = −Σ deg(y_i) for integer steps, changes of integral structure with deg_ν and D_ν, and the image inequality 3.4(a); used in 3.1, Layers 6–9 and 10.1.
- §§5.2, 6.1, 6.3, 7.4: the Gaussian step estimate, box defects, the box-sum inequality and the invariance estimate; used in Layer 10.
- §8.1: the quantity a(y, z; R′, R, x), its definition only; used in 6.3, 9.2 and 9.3.

### From TauCetiRoadmap.ArakelovDegreesOnArithmeticGaussianGeometries

- Conventions: the step family, closed under ∩, +, products and rational matrices; used in 3.1.
- §§2.1, 2.2: Arakelov degrees with (D1)–(D8), deg 0 = deg W^ι = 0 and additivity on products; used in 3.1, 6.2 and 8.1.

### From TauCetiRoadmap.ArithmeticGaussianGeometriesPartII

- §1.1: systems over an algebra read over the base ring; used in Layer 2.
- §§3.1, 3.2: products and split images under a saturated realisation, and ldef_r = 0 for matrices with a left inverse; used in 2.3, 4.3 and 6.1.
- §4.1: residue data (N1)–(N5), with (a), (b), (d) and reduced filtrations (e); used in 3.1, 5.1, 5.2 and 7.2.
- §5.1: arithmetic Gaussian geometries, their places, (A5) and (A7); used throughout.
- §5.2(b): constant invariant filtrations on the mixed alphabet; used in 10.2.
- §5.3(a): the scalar and determinant laws of local defects; used in Checks of 3.1 and 4.3.

### From TauCetiRoadmap.ArithmeticGaussianGeometries

- §2.1: saturated realisations (R1)–(R4), with r(W^ι) = o^ι at mass 1; used in Layer 2.

### From TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces

- §§3.1, 4.1, 4.2, 4.4, 5.3: lattice and closed systems, the v-scalar condition, the scaling flow, and purity with rel(S, scale_t(o^ι)) = t·lr(S); used in Layer 1, 2.3 and 6.1.
- §§11.1, 12.2, 12.3: realisations, places, ev with d(ev y, o) = ‖y°‖ and index 0, and the pairing b with its Lipschitz bound and the inequalities (d), (e); used in 2.1, 4.2 and Layers 6 and 8.
- §§13.1, 13.3(c), 13.5: the bracket and the local height, invariance under matrices with a left inverse, and b_y(n) = ∫ h(r(y_β), n) dβ; used in 1.2, 4.3, 6.2, 8.3 and 9.2. The routes of LatticeSystemsWithRealScalingAndPlaces §§13.3(a), (b) and 13.5 are outlined in that roadmap.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- §§3.1–3.3: L² filtrations, constants, shifts, dilations, truncations and discretisations; used in 1.1, 2.1 and 4.2.
- §§4.3, 4.4, 5.1, 5.2: joint rank measures and their marginals, reparametrised moments, d² = ∫ (s − t)² dν and the levelwise L¹ identity; used in 1.1, 2.1 and 4.2.
- §§10.1–10.3: measured systems with their rel calculus, finite-mass systems with rank–nullity and additivity on products, and Sub(ι) as a continuous rank lattice; used in Layers 1–3, 5.2, 8.2 and 9.1.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartII

- §7.2: the cone theorem, with ⊞ = ∗ and ⟨x, y⟩ = M(x, y); used in the Conventions.

### From TauCetiRoadmap.EntropyProfilesAndGaussianModels

- §1.1: coordinate alphabets and the mixed alphabet, which is rich; used in the Conventions and 10.2.
- §§4.1, 4.3: finitely supported filtrations; used in 10.1.
- §§8.5, 10.3: the closure conditions and ‖F x‖ = ‖x‖; used in 10.2.

## References

- [AAC26] L. Alpöge, Anonymous and Claude, readable edition by A. V. Sutherland, *Lean proofs*, project 11-abc-roth-subspace-class-groups, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written and unrefereed. The files named at each section, under the folders of the Conventions; locators for statements and proof routes only.
