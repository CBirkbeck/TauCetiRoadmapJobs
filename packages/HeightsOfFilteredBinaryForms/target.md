Verdict: design
Name: HeightsOfFilteredBinaryForms
Base: none
Owner: none

# Heights of filtered binary forms: saturated families of module-valued binary forms, data at finitely many points with filtered vanishing conditions, the slope inequality, Frobenius limits, and lower bounds for the degrees of sections

Filed as board issue #37138: five sections (§§1–5) in two layers.

- Layer 1 (§§1–4) works over a field K and a finite-mass system M of any mass.
- Layer 2 (§5) works over an arithmetic Gaussian geometry with an Arakelov degree.

Its continuation, HeightsOfFilteredBinaryFormsPartII, is the open target #37139 (§§6–11). It builds on this roadmap, restates none of it, and is a separate roadmap.

**Why `design`.** The objects are new to the tree. They are binary forms whose coefficients lie in the module W of a finite-mass system, together with:

- saturated graded families of such forms, with rank, degree, fibres and jets;
- data at k points of the projective line, made of points, filtrations and radii;
- the sections of the data, their saturated filtration and specialisations;
- the slope inequality for jet pairings;
- Frobenius limits of filtrations placed at points;
- over an arithmetic Gaussian geometry, lower bounds for the degrees of sections.

The target does not continue one roadmap in its own direction. It builds a new theory on four suppliers:

- ContinuousRankLatticesAndFiltrations and its Part II (submodule systems, L² filtrations and their cone);
- ArithmeticGaussianGeometriesPartII;
- the two Arakelov-degree roadmaps.

So it is a new roadmap, not a Part II. The suggested name fits and is used by no roadmap, pull request or package.

**Not planned elsewhere.** These searches found no owner (details in the report):

- `roadmaps grep` on main and at the heads of the open roadmap pull requests, for the following phrases: saturated family, binary form, Frobenius limit, slope inequality, jet pairing, local coefficient, filtered vanishing, graded family, Frobenius pullback, saturated filtration, data at k points, specialisation at, generic pairing. Every hit is about another object:
  - Bost's slope inequality for hermitian bundles (SlopesOfHermitianVectorBundles §2.4 and its consumers);
  - inverse Frobenius limits of perfectoid rings (AdicSpacesPartIV, ArcTopologyAndDescent, PerfectoidSpaces);
  - saturated filtrations of lattices in p-adic Hodge theory;
  - invariants of binary forms (SymmetricPolynomialsAndBinaryForms Layer 5).
- The suppliers' own scope lists:
  - ArakelovDegreesOnArithmeticGaussianGeometriesPartII (board design #39064) puts "heights of filtered binary forms" in its "Not in this roadmap" and lists this roadmap as a consumer.
  - ContinuousRankLatticesAndFiltrationsPartII (#7002) names heights of filtered binary forms as a later topic of the family.
  - ArithmeticGaussianGeometriesPartII (#7255) lists this roadmap and its Part II as consumers of its 5.1 and 5.3(a), (b).
  - EntropyProfilesAndGaussianModels (#7099), EntropyProfilesAndGaussianModelsPartII (#7129) and the ArithmeticGaussianGeometries brief name this target and its Part II only as consumers.
- The board's packages, the board-package index (empty) and the merge order.
- The pinned libraries. Mathlib and Tau Ceti have K-valued binary forms only. These are Tau Ceti `binaryForms`, `MvPolynomial.linearSubst`, `frobeniusBinaryForms` and `Polynomial.homogSubst`, and Mathlib `Polynomial.homogenize`. Neither library has submodule systems, module-valued forms with filtered conditions, or saturated families.

**No merge.** No open target or design plans these objects.

- HeightsOfFilteredBinaryFormsPartII (#37139) is the declared continuation. It plans §§6–11 and cites §§1–5 here as owned elsewhere.
- PrimePowerFiltrationSystems (#37161), PrimePowerFiltrationSystemsPartII (#37162) and RankDimensionComparisonAndPrimeVanishingPartIII (#37240) import the Frobenius limits of T4, with their laws, by name. They restate none of them.
- FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662) uses the data of T2 over a number field L (K = L) and T5. It defines counterparts over L of its own, and these are not restatements.
- DESIGN-ArakelovDegreesOnArithmeticGaussianGeometriesPartII (#38980, board pull request #39064) is a supplier. It excludes this theory.
- The other open targets and designs on the board are unrelated. EffectiveRothRidoutAndSubspaceTheorems (#37355) and EffectiveAbcInequalities (#37249) use integer binary forms F(x, y), and ValuesAndBijectionsOfBinaryPolynomials (#38627) uses polynomials in two variables. These are other objects.

## Numbering used in this brief

T1–T5 are the filed §§1–5, with the filed letters (T1(a), T2(k), T4(5), …). Part II and the four consumer targets cite this roadmap by the filed numbers:

- §§1(i), 2(e), 2(i), 2(k), 2(l), 2(n), 2 Checks, 3, 3(e), 4, 4(3), 4(4), 4(5), 4(8), 5(A), 5(B), 5(C);
- "Notation" (integer-step filtrations);
- "the setting of §5".

So the design publishes a table from the filed numbers to its own section numbers, in its README Conventions or its report, as ContinuousRankLatticesAndFiltrations did.

Supplier sections are cited here by the suppliers' own design numbers, read at the heads named in Suppliers. The filed text cites its suppliers by their filed numbers. This table translates them.

| Filed citation | Supplier section used here |
|---|---|
| ContinuousRankLatticesAndFiltrations §1, §1(c) | 1.1–1.4; 1.3 (directed joins, completeness) |
| ContinuousRankLatticesAndFiltrations §3, §3(b), §3(c) | 9.1, 9.2; 9.3 (morphisms); 9.4 (generated families) |
| ContinuousRankLatticesAndFiltrations §4, §4(b) | 10.1–10.3; 10.2 (rank, rank–nullity) |
| ContinuousRankLatticesAndFiltrations §6, §6(a), §6(d) | 12.1–12.5; 12.1 (rank-preserving morphisms); 12.4 (lax morphisms) |
| ContinuousRankLatticesAndFiltrations §9 | 3.1–3.4 (L² filtrations, 1_S, shifts, dilation, truncation, discretisation) |
| ContinuousRankLatticesAndFiltrations §10 | 4.1–4.3 (joint rank measure, rank measures, first moments) |
| ContinuousRankLatticesAndFiltrations §11 | 5.1, 5.2 (distance d) |
| ContinuousRankLatticesAndFiltrations §12(b) | 6.2 (completeness) |
| ContinuousRankLatticesAndFiltrations §13 | 7.1, 7.2 (convolution) |
| ContinuousRankLatticesAndFiltrations §14(a) | 8.1 (pairings with one-step filtrations, layer cake) |
| ContinuousRankLatticesAndFiltrationsPartII §16 | 4.1–4.3 (cone, norm, pairing, box sum) |
| ContinuousRankLatticesAndFiltrationsPartII §17 | 7.1–7.3 (cone theorem) |
| ContinuousRankLatticesAndFiltrationsPartII §18, §18(a) | base 4.4 and 8.1, 8.2 (functional calculus, maps of lattices) |
| ArithmeticGaussianGeometriesPartII §7 | 5.1 (definition; ldef_ℓ, gdef, reduced and fsg filtrations), 4.1 (residue data), 5.3 |
| ArithmeticGaussianGeometriesPartII §7(d) | 4.1(b), (c), (e) and 5.3(b) |
| ArakelovDegreesOnArithmeticGaussianGeometries, Notation and §2 | Conventions (step subspaces, step family), 2.1 ((D1)–(D8)), 2.2 |
| ArakelovDegreesOnArithmeticGaussianGeometriesPartII, Notation and §8 | Conventions (λ, integer steps, fsg), 3.1 (filtration height D) |
| ArakelovDegreesOnArithmeticGaussianGeometriesPartII §9(a), (b) | 3.3(b), (d) (deg_ν of products, D_ν on integer steps) |
| ArakelovDegreesOnArithmeticGaussianGeometriesPartII §10(a), (b) | 4.1 (degree of a preimage), 4.2 (rank jump under reduction) |
| LatticeSystemsWithRealScalingAndPlaces §8 (T5 Status line only) | 13.3, 13.5, which are outlined there; used through the supplier ADAGG2 3.2–3.4 |

## Generality decisions

- **G1 (base fields, as filed).** The setting of each part is as follows:
  - the definitions of T1 and T2, and T1(a)–(i), (k), T2(a)–(e) and the first clauses of T2(f): every field K;
  - T1(j), the rest of T2 and T3: every infinite field;
  - T4: every infinite perfect field of characteristic p.

  The consumers apply them at K = ℚ and at F̄_P (Part II), at a number field L (#37662) and at F̄_p (#37161, #37162, #37240). No hypothesis is "good primes only".
- **G2 (T3(e): the jet pairing for every filtration).** The filed text defines the jet pairing J_g(c; z, R) only for z integer-step within R, and asserts its bounds only for such z. The source defines J_g(c; z) for every L² filtration z of Sub(1), in two steps:

  - For a saturated family 𝔟, the jet pairing is the limit, as q → ∞, of (1/q) times the following difference: the pairing of the one-step filtration of jets^g_q(𝔟) ∈ Sub(q) with the product filtration of the shifts of z by 0, 1, …, q − 1, minus the same pairing for z = 0.
  - For a saturated filtration c, J_g(c; z) is the integral over a of the jet pairing of c_a, less [a < 0]·m(z).

  The source proves the following for every z (AAC26, SaturatedFamilies/SaturatedFiltration.lean and LimUnderLeMatrix.lean):
  - lim_s ⟨z, c(s, 1)⟩ ≤ J_g(c; z) ≤ ⟨z, c(P_g)⟩;
  - J_g(c; z) − J_g(c; z′) ≤ d(z, z′)·gp(c, c)^(1/2);
  - (J_g(c; z) − J_g(c; z′)) − (J_g(c′; z) − J_g(c′; z′)) ≤ d(z, z′)·gd(c, c′);
  - z ↦ J_g(c; z) is geodesically concave on the cone of filtrations;
  - J_g(c; z) + lim_s ⟨z′, c(s, 1)⟩ ≤ J_g(c; z ⊞ z′);
  - for z integer-step within R, J_g(c; z) is the filed integral J_g(c; z, R).

  The target is this general form. The filed integer-step statements are its cases, and they are what Part II uses (J_0(h_E; z′, R′) in its §9).
- **G3 (T5: the exact error, with the development's constant as a consequence).** The filed route bounds an exact error term by 90·μ²·log(2Hμ). That error is 2ΣR·(e − 1)·log(2H) + 3λ(e + 4ΣR), which is card κ·log N + 3λ(card ι + 2·card κ) of ArakelovDegreesOnArithmeticGaussianGeometriesPartII 4.1 at ι = e, κ = ⊔_v {0, …, 2R_v − 1} and N = (2H)^(e−1).
  - The target is the master inequality T5(M) below, with this error. It holds for every e ≥ 1, every change of integral structure ν and every finite set s of primes disjoint from supp ν.
  - Its first consequences are the bound for e ≥ 2ΣR and every ν, and the bound for trivial ν and every e ≥ 1.
  - The filed (A) and (B) with the constant 90 are stated consequences, because Part II cites them (its §6 takes C ≥ 90).
- **G4 (placed data; optional for the design).** By T2(l), sections and specialisations depend only on the points P_v, the z_v and the R_v, and h_E depends only on the points and the z_v. T4 already takes its data as a finite set N ⊆ P¹(K) with filtrations z_v. The design may make such placed filtrations the primary datum, with the matrices g_v as a presentation.

  For T5 the second rows of the m_v enter only through H. Let a point of P¹(ℚ) have a primitive integer representative (a, b) with max(abs a, abs b) ≤ H. Then (a, b) is the first row of an integer matrix of determinant 1 with all entries at most H in absolute value (bounded Bézout: take d ≡ a⁻¹ mod b with abs d ≤ abs b / 2). So T5 may be phrased through the points and their heights, as Part II §10 does for its four points.
- **G5 (names).** The filed words clash with existing names in the tree:
  - "degree" of a saturated family, with the Arakelov degree deg and deg_ν of T5. The design never writes deg for the former.
  - "slope inequality", with Bost's slope inequality (SlopesOfHermitianVectorBundles §2.4). Say "the slope inequality for data at points".
  - "Frobenius limit", with the inverse Frobenius limits of the perfectoid roadmaps. Keep "Frobenius limit of placed filtrations", the name the consumers cite.
  - "saturated filtration", with saturated filtrations of lattices in p-adic Hodge roadmaps.

  Lean names are qualified by the binary-form namespace. None of the source's machine-made identifiers is reused.
- **G6 (background and a Check).** Let W = K^n with every subspace distinguished (rank = dimension, mass n). Then the sections H⁰(P¹, F(e − 1)) ⊆ H⁰(P¹, O(e − 1))^n = Form_e of a subbundle F of the trivial bundle of rank n form a saturated family. Its rank is rank F, its degree is −deg F ≥ 0, and fibre_p is the fibre of F at p. The filed Check of §1 is the tautological line O(−1) ⊂ O², of rank 1 and degree 1, with fibre K·p.

  This reading explains the names and gives Checks. It is not a supplier: no roadmap or library owns vector bundles on P¹ in this form, and nothing here depends on it.
- **G7 (boundary kept as filed).** The development's lower bound for the jet pairing at a point P_g off the points (k ≥ 2, ξ ≥ k − 2; AAC26, LocalConditionsAtPoints/ValuationBound.lean) stays out of this roadmap, as filed. No filed consumer cites it. If a later roadmap of the family needs it, it belongs in T3 here.

## Scope

**Owned here.** Module-valued binary forms over a field and their saturated families (T1); data at k points with sections, hull families, the saturated filtration and specialisations (T2); jet pairings, the slope inequality and its consequences (T3); Frobenius limits of placed filtrations over infinite perfect fields of characteristic p (T4); integral and reduced data over an arithmetic Gaussian geometry and lower bounds for the degrees of their sections (T5). The exactness lemma for split sequences of K-matrices acting on powers of W is stated here (T1(0)), as a lemma on modules.

**Owned elsewhere and used, not restated** (design numbers):

- ContinuousRankLatticesAndFiltrations (#6941): real-valued and continuous rank lattices (1.1–1.4); submodule systems, morphisms, generated families (9.1–9.4); measured and finite-mass systems, rank, mass, rank–nullity (10.1–10.3); rank-preserving and lax morphisms (12.1, 12.4); L² filtrations, 1_S, shift, dilation, truncation, discretisation (3.1–3.4); joint rank measure ν_(x,y), rank measures, first moments m (4.1–4.4); the distance d (5.1, 5.2); completeness (6.2); convolution (7.1, 7.2); layer-cake identities (8.1).
- ContinuousRankLatticesAndFiltrationsPartII (#7002): the cone of L² filtrations with ‖·‖, ⟨·,·⟩ and ⊞ (4.1–4.3, 7.1–7.3); functional calculus and maps of lattices (8.1, 8.2).
- For T5 only: ArithmeticGaussianGeometriesPartII (#7255) 4.1, 5.1, 5.3 (arithmetic Gaussian geometries, r_ℓ, ldef_ℓ, gdef, residue data N_P over F̄_P with red_P and its laws, reduced and fsg filtrations); ArakelovDegreesOnArithmeticGaussianGeometries Conventions, 2.1, 2.2 (step subspaces, step family, (D1)–(D8)); ArakelovDegreesOnArithmeticGaussianGeometriesPartII Conventions, 3.1, 3.3, 4.1, 4.2 (λ, D, changes of integral structure ν with deg_ν and D_ν, the degree of a preimage, its rank jump); EntropyProfilesAndGaussianModels 1.1 (coordinate alphabets, through the definition of 𝔄).
- Mathlib: polynomials in one and two variables over a field and their unique factorisation (`MvPolynomial.uniqueFactorizationMonoid`, `Polynomial.homogenize`), perfect fields and the p-th power map (`PerfectRing`, `frobeniusEquiv`), limits along `Filter.cofinite`, `Real.log`.

**Not in this roadmap.**

- The estimates at integer points and the ten estimates: HeightsOfFilteredBinaryFormsPartII §§6–11.
- Prime-power filtration systems (#37161, #37162), the comparison of ranks with dimensions of polynomial spaces (#37238–#37240), counterparts over number fields (#37662).
- The off-point jet-pairing bound (G7).
- K-valued binary forms as representations of SL₂ and their invariants (Tau Ceti; SymmetricPolynomialsAndBinaryForms Layer 5).
- Vector bundles on P¹ (G6).
- Statements about tensors.

## Final targets

Throughout:

- K is a field and M a finite-mass system over K (ContinuousRankLatticesAndFiltrations 10.1, 10.2), of any mass, with module W and distinguished subspaces Sub(ι) ⊆ W^ι.
- **Forms.** Form_e = W^e (e ∈ ℕ) is read as the W-valued binary forms f = Σ_(i<e) f_i·X^i·Y^(e−1−i) of degree e − 1, and Form_0 = 0.
  - Multiplication by a K-valued form of degree m is a K-matrix Form_e → Form_(e+m).
  - For γ ∈ GL₂(K), the substitution f ↦ f∘γ, (f∘γ)(X, Y) = f(γ₀₀X + γ₀₁Y, γ₁₀X + γ₁₁Y), is an invertible K-matrix.
  - For p = (p₁, p₂) ∈ K², ev_p(f) = Σ_i f_i·p₁^i·p₂^(e−1−i) ∈ W is a row matrix, and l_p = p₂X − p₁Y vanishes at p.
  - The point (s, 1) is s ∈ K and (1, 0) is ∞. p and cp (c ≠ 0) are the same point of P¹(K).
- **Local coefficients.** For invertible g ∈ M₂(K), put λ_g = g₀₀X + g₀₁Y and λ′_g = g₁₀X + g₁₁Y, and let P_g = (−g₀₁, g₀₀) be the zero of λ_g; λ′_g(P_g) = det g. The local coefficients c_j(f) ∈ W of f ∈ Form_e satisfy f = Σ_(j<e) c_j(f)·λ_g^j·λ′_g^(e−1−j), with c_j(f) = 0 for j ≥ e; f ↦ (c_j(f))_j is the matrix of f ↦ f∘g⁻¹. The q-jet is jet^g_q(f) = (c_0(f), …, c_(q−1)(f)) ∈ W^q.
- **Filtrations** are the L² filtrations of Sub(1) (ContinuousRankLatticesAndFiltrations 3.1, 10.3), with top W and bottom 0. Notation:
  - y_a is the value at a and m(y) the first moment;
  - ‖y‖ = d(y, 0), ⟨y, z⟩ is the pairing, y ⊞ z = y ∗ z, and c·y is the dilation;
  - y is integer-step within R ∈ ℕ if y_a = y_⌈a⌉ for all a, y_(−R) = W and y_(R+1) = 0; then m(y) = Σ_(−R<i≤R) rank y_i − R·mass;
  - ∏_(i<q) U_i ⊆ W^q is a product of one-coordinate subspaces.
- **Partial objects.** The saturation, generic pairings, jet pairings and Frobenius limits are asserted to exist under the stated hypotheses. Statements in Lean assert existence (or use predicates) and never rely on junk values.
- **Status words** are as filed:
  - T1-status: the route is complete from Mathlib, the cited roadmaps and earlier sections.
  - T2-status: the statement is exact and the route is the source development's, outlined with the difficulty named.

### T1. Graded and saturated families (filed §1)

(0) *Exactness.* Let a, b, J, s be K-matrices with b·a = 1, J·s = 1, J·a = 0 and a·b + s·J = 1. Then on powers of W the image of a is the kernel of J, and J is onto. Every exact sequence 0 → K^m → K^n → K^r → 0 of K-matrices has such splittings. So a kernel or image statement for K-valued forms proved by such a sequence holds for W-valued forms.

Definitions:

- A *graded family* 𝔟 is a family 𝔟(e) ∈ Sub(e), e ∈ ℕ, of distinguished subspaces of Form_e.
- 𝔟 is *closed under linear forms* if l·𝔟(e) ⊆ 𝔟(e + 1) for every linear form l = αX + βY.
- 𝔟 is *saturated* if {f ∈ Form_e : l·f ∈ 𝔟(e + 1)} = 𝔟(e) for every e and every nonzero l. Saturated families are ordered degreewise.
- The *saturation* of a family closed under linear forms has, in degree e, the join in Sub(e) of the sets {f : l_1⋯l_m·f ∈ 𝔟(e + m)}, over m ∈ ℕ and nonzero linear forms l_i.
- *Operations:*
  - const S (S^e in degree e) for S ∈ Sub(1);
  - the meet 𝔟 ∧ 𝔟′ (degreewise ∩) and the saturated join 𝔟 ∨ 𝔟′ (the saturation of the degreewise sum);
  - φ(𝔟) for a morphism φ of submodule systems;
  - γ·𝔟 = {f∘γ : f ∈ 𝔟(e)} for γ ∈ GL₂(K);
  - for q ≥ 1, pull_q(𝔟): f ∈ pull_q(𝔟)(e) iff, for every r < q, the form with coefficients (f_(qj+r))_j lies in 𝔟(⌊(e + q − 1 − r)/q⌋).
- A *Frobenius datum* is q ≥ 1 with an automorphism φ of K such that φ(x) = x^q and (X − s)^q = X^q − φ(s) in K[X] for all x, s ∈ K. Examples: (1, id); and (p, x ↦ x^p) for K perfect of characteristic p.
- For saturated 𝔟 and p ∈ K²:
  - fibre_p(𝔟) = ⋁_e ev_p(𝔟(e)) ∈ Sub(1);
  - rank 𝔟 = sup_e (rank 𝔟(e + 1) − rank 𝔟(e));
  - 𝔟 has *finite degree* if e·rank 𝔟 − rank 𝔟(e) is bounded above, and degree 𝔟 is then its supremum;
  - jets^g_q(𝔟) = ⋁_e jet^g_q(𝔟(e)) ∈ Sub(q).
- A *saturated filtration* c is a decreasing map a ↦ c_a from ℝ to saturated families of finite degree such that:
  - it has finitely many values;
  - it is constant on some (a − ε, a] for every a;
  - c_a = const W for some a, and c_a = const 0 for some a.

  Put ∫deg c = ∫ degree(c_a) da. For p ≠ 0, the fibre c(p) is the filtration a ↦ fibre_p(c_a).

Let 𝔟, 𝔟′ be saturated and p ≠ 0.

- (a) const S, 𝔟 ∧ 𝔟′, φ(𝔟) and γ·𝔟 are saturated. The saturation of a family closed under linear forms exists and is saturated. For a Frobenius datum, pull_q(𝔟) is saturated.
- (b) rank ev_p(𝔟(e + 1)) = rank 𝔟(e + 1) − rank 𝔟(e).
- (c) ev_p(𝔟(e)) ⊆ ev_p(𝔟(e + 1)).
- (d) The increments rank 𝔟(e + 1) − rank 𝔟(e) are nondecreasing with limit rank 𝔟, and rank fibre_p(𝔟) = rank 𝔟.
- (e) e·rank 𝔟 − rank 𝔟(e) is nonnegative and nondecreasing in e. For finite degree, degree 𝔟 ≥ 0 is its limit.
- (f) fibre_(cp)(𝔟) = fibre_p(𝔟) for c ≠ 0, and 𝔟 ≤ 𝔟′ implies fibre_p(𝔟) ⊆ fibre_p(𝔟′). In particular c(p) is a filtration.
- (g) const S has fibre S at every p, rank rank S and degree 0.
- (h) If ϱ·e − C ≤ rank 𝔟(e) ≤ ϱ·e for all e, then rank 𝔟 = ϱ.
- (i) rank jets^g_q(𝔟) = q·rank 𝔟 and jets^g_1(𝔟) = fibre_(P_g)(𝔟). For q ≤ q′, truncation maps jets^g_(q′)(𝔟) onto jets^g_q(𝔟).
- (j) Let K be infinite, and let 𝔟, 𝔟′ have finite degree. Then:
  - 𝔟 ∧ 𝔟′ and 𝔟 ∨ 𝔟′ have finite degree;
  - rank(𝔟 ∨ 𝔟′) + rank(𝔟 ∧ 𝔟′) = rank 𝔟 + rank 𝔟′;
  - for every finite set T ⊆ P¹(K), degree(𝔟 ∨ 𝔟′) + degree(𝔟 ∧ 𝔟′) + Σ_(s∈T) (rank(fibre_s 𝔟 ∩ fibre_s 𝔟′) − rank(𝔟 ∧ 𝔟′)) ≤ degree 𝔟 + degree 𝔟′;
  - rank(fibre_s 𝔟 ∩ fibre_s 𝔟′) → rank(𝔟 ∧ 𝔟′) along the cofinite filter on P¹(K).
- (k) fibre_p(γ·𝔟) = fibre_(γp)(𝔟), with γp = (γ₀₀p₁ + γ₀₁p₂, γ₁₀p₁ + γ₁₁p₂). γ·𝔟 has the rank of 𝔟; it has finite degree exactly when 𝔟 has, and then it has the degree of 𝔟. For a Frobenius datum:
  - fibre_p(pull_q 𝔟) = fibre_(φp)(𝔟), with φ acting coordinatewise;
  - rank(pull_q 𝔟) = rank 𝔟;
  - pull_q 𝔟 has finite degree exactly when 𝔟 has, and then degree(pull_q 𝔟) = q·degree 𝔟.

Status: as filed. Saturations and pullbacks in (a), (j), and pullbacks in (k) have T2-status; the rest has T1-status. The routes of (b)–(i) and (k) for γ are written in the filed text; the route of (i) is the filing's own. Checks: const S; the tautological line of G6 (rank 1, degree 1, varying fibre, 2-jets of rank 2).

Locators: AAC26, SaturatedFamilies/GradedFamily.lean, SaturatedFamily.lean, SaturatedFiltration.lean, SatTendstoAtTopCiSup.lean, TendstoCofinite.lean, PullEqFam.lean, Frobenius.lean.

### T2. Data at k points, sections and the saturated filtration (filed §2)

*Data* E at k points consist, for v < k, of:

- an invertible g_v ∈ M₂(K), with the first rows of g_v and g_w non-proportional for v ≠ w;
- a filtration z_v;
- R_v ∈ ℕ with z_v integer-step within R_v.

Notation:

- λ_v = λ_(g_v) and P_v = P_(g_v) (k distinct points); c^v_j are the local coefficients at g_v;
- ΣR = Σ_v R_v and V = ∏_v λ_v^(2R_v);
- p is *off the points* if p ≠ 0 and λ_v(p) ≠ 0 for all v.

Definitions:

- The *sections*: S(e) = {f ∈ Form_e : c^v_j(f) ∈ (z_v)_(R_v−j) for all v and j < e}.
- The *generated sections*, for e ≤ e′: G(e, e′) = Σ_μ μ·S(e) over the monomials μ of degree e′ − e.
- ρ_0 = 0, and ρ_e = rank S(e) − rank S(e − 1) for e ≥ 1.
- The *hull families*: H_e(e′) = {f ∈ Form_(e′) : V·f ∈ G(min(e, 2ΣR + 1), e′ + 2ΣR)} for e′ ≥ 1, and H_e(0) = 0.
- The *level index*: n(a) = max(ΣR − ⌈a⌉ + 1, 0).
- For K infinite, the *saturated filtration* of E is h_E : a ↦ H_(n(a)), with fibres h_E(p).
- The *specialisation* spec_p at p off the points is a ↦ ev_p(S(n(a))); spec_p = 0 otherwise.

Statements:

- (a) *Second rows.* If g, g′ have proportional first rows and X_0 ⊆ X_1 ⊆ ⋯ in Sub(1), then the f with c_j(f) ∈ X_j for all j < e are the same for g and g′.
- (b) *Closure and division.* l·S(e) ⊆ S(e + 1) for every linear l. Moreover {f : l·f ∈ S(e + 1)} = S(e) when l vanishes at no P_v.
- (c) *Interpolation.* The stacked jet map J_e : Form_(e+2ΣR) → ∏_v W^(2R_v) is onto with kernel V·Form_e. S(e + 2ΣR) = J_e⁻¹(Λ_E) with Λ_E = ∏_v ∏_(j<2R_v) (z_v)_(R_v−j), so V·Form_e ⊆ S(e + 2ΣR).
- (d) rank S(e + 2ΣR) = e·mass + Σ_v (m(z_v) + R_v·mass).
- (e) For p off the points:
  - S(e) ∩ ker ev_p = l_p·S(e − 1), so rank ev_p(S(e)) = ρ_e;
  - for e > 2ΣR, ρ_e = mass and ev_p(S(e)) = W;
  - spec_p is a filtration, integer-step within ΣR.

  For every p ≠ 0, ev_p(S(e)) ⊆ ev_p(S(e + 1)).
- (f) G(e, e) = S(e), G(e, e′) ⊆ S(e′), and ev_p(G(e, e′)) = ev_p(S(e)) for p ≠ 0. For K infinite, rank G(e, e + j) = rank S(e) + j·ρ_e, and G(e, e′) = S(e′) for 2ΣR < e ≤ e′.
- (g)–(o) hold for K infinite.
- (g) Every H_e is saturated, e ↦ H_e is increasing, H_0 = const 0, and H_e = const W for e > 2ΣR.
- (h) H_e is the least saturated family containing S(e) in degree e.
- (i) rank H_e = ρ_e, and H_e has finite degree at most e·ρ_e − rank S(e). fibre_p(H_e) = ev_p(S(e)) off the points, and fibre_p(H_e) = ev_p(H_e(e)) for every p ≠ 0.
- (j) h_E is a saturated filtration, and h_E(p) = spec_p off the points.
- (k) For p ≠ 0:
  - h_E(p) is integer-step within ΣR;
  - rank S(e) = Σ_(j<e) rank h_E(p)_(ΣR−j);
  - m(h_E(p)) = Σ_v m(z_v);
  - 2·Σ_(1≤e≤2ΣR) rank S(e) = ‖h_E(p)‖² + (2ΣR + 1)·Σ_v m(z_v) + ΣR(ΣR + 1)·mass.

  So the rank measure and the norm of h_E(p) do not depend on p.
- (l) *Dependence.* Let ι map the indices of E injectively into those of data E′, with:
  - proportional first rows;
  - z′_(ι(v)) = shift_(q_v)(z_v) and R′_(ι(v)) = R_v + q_v, for integers q_v;
  - z′_w = 0 and R′_w = 0 off the image.

  Then E and E′ have the same sections in every degree. Without the condition on the radii, (h_(E′))_(a + Σq_v) = (h_E)_a and h_(E′)(p) = shift_(Σq_v)(h_E(p)). Changing the radii within which the z_v are integer-step does not change h_E.
- (m) *Monotonicity.*
  - ⋂_v (z_v)_(a_v) ⊆ h_E(p)_(Σ_v a_v) for all reals a_v.
  - If E′ has the points of E and z_v ≤ z′_v levelwise, then (h_E)_a ≤ (h_(E′))_a.
- (n) *Generation.* If every value of every z_v lies in the family generated by a set 𝒰 of one-coordinate subspaces (ContinuousRankLatticesAndFiltrations 9.4), then so do:
  - every S(e) and every H_e(e′);
  - the values of spec_p;
  - the values of h_E(p).
- (o) *Equivariance.*
  - (g_v·γ, z_v, R_v) has saturated filtration a ↦ γ·(h_E)_a and fibres h_E(γp).
  - For a rank-preserving morphism φ (ContinuousRankLatticesAndFiltrations 12.1), (g_v, φ∘z_v, R_v) has fibres φ∘h_E(p).
  - For a lax morphism (12.4 there), ‖h(p)‖ does not decrease.

Status: as filed.

- T1-status: (a)–(e), the first three statements of (f), (g) except saturation, (h) given (g), (i) except its last clause, (j), (k) given (i), (l) except the shifted form, and (n).
- T2-status, to be outlined: the rank formula in (f), the saturation in (g), the last clause of (i), the shifted form in (l), (m) and (o).
- The route of (c) (unique factorisation in K[X, Y] and counting) is the filing's own.

Checks (filed): trivial filtrations; one point (h_E(p) = z at every p ≠ 0, also at P, where ev_P(S(e)) is smaller); single jumps; k = 0.

Locators: AAC26, SaturatedFamilies/Data.lean, SaturatedHull.lean, FreeAlgebraLePow2.lean, OtherEqOfForallGeIff.lean, SubSat.lean, ValueEqZero.lean, StepBound.lean; LocalConditionsAtPoints/SumIdentity.lean; FiltrationHeights/LogDegCondition.lean, ExistsIdealMvPolynomial.lean.

### T3. Jet pairings and the slope inequality (filed §3; G2)

Let K be infinite and E data at k points. Definitions:

- For a saturated family 𝔟, invertible g, a filtration z and R ∈ ℕ: j_g(𝔟; z, R) = rank(jets^g_(2R)(𝔟) ∩ ∏_(i<2R) z_(R−i)) − R·rank 𝔟.
- For a saturated filtration c, the *jet pairing* at P_g is J_g(c; z), defined for every filtration z as in G2. For z integer-step within R, J_g(c; z) = ∫ (j_g(c_a; z, R) − [a < 0]·m(z)) da.
- For 𝔟 of finite degree, Φ_E(𝔟) = Σ_v j_(g_v)(𝔟; z_v, R_v) − degree 𝔟, and T_E(c) = Σ_v J_(g_v)(c; z_v) − ∫deg c.
- The *generic pairing* is gp(c, c′) = lim ⟨c(s, 1), c′(s, 1)⟩ along the cofinite filter on s ∈ K, and gd(c, c′) = (gp(c, c) + gp(c′, c′) − 2·gp(c, c′))^(1/2).

Statements:

- (a) For 𝔟 of finite degree, rank(𝔟(e) ∩ S(e)) − (e − ΣR)·rank 𝔟 → Φ_E(𝔟) as e → ∞.
- (b) Φ_E(𝔟) ≤ ⟨1_(fibre_p 𝔟), h_E(p)⟩ for every p ≠ 0, with equality for 𝔟 = H_e.
- (c) Φ_E(𝔟) + Φ_E(𝔟′) ≤ Φ_E(𝔟 ∨ 𝔟′) + Φ_E(𝔟 ∧ 𝔟′).
- (d) *Slope inequality for data at points.* T_E(c) ≤ ⟨c(p), h_E(p)⟩ for every p ≠ 0, T_E(c) ≤ gp(c, h_E), and T_E(h_E) = gp(h_E, h_E).
- (e) *The pairings.*
  - gp(c, c′) exists, gp(c, c′) ≤ ⟨c(p), c′(p)⟩ for every p ≠ 0, and gp(c, c) = ‖c(p)‖².
  - j_g(const S; z, R) = ⟨1_S, z⟩ for z integer-step within R.
  - For every filtration z, z′ (G2): the bounds of G2 hold, including lim_s ⟨z, c(s, 1)⟩ ≤ J_g(c; z) ≤ ⟨z, c(P_g)⟩ and the two Lipschitz bounds with d(z, z′).
- (f) *Distance bound.* For data E′ with the matrices of E, d(h_E(p), h_(E′)(p)) ≤ Σ_v d(z_v, z′_v) for every p ≠ 0.
- (g) *Superadditivity.* Σ_v ⟨z_v, y⟩ ≤ ⟨h_E(p), y⟩ for every filtration y and p ≠ 0.
- (h) *Few points.* For p ≠ 0, h_E(p) is 0 if k = 0, z_0 if k = 1, and z_0 ⊞ z_1 if k = 2.

Status: T2-status, as filed. Steps 3–7 of the filed route ((c), (d), (f), (g), (h)) have T1-status given the following:

- step 1, the asymptotic independence of jet conditions at distinct points, which gives (a);
- step 2 (b);
- (e);
- T1(j) and T2(m).

The existence of gp, the rest of (e) and step 1 must be outlined.

Checks (filed): one point, where T_E(h_E) = ‖z‖² = gp(h_E, h_E); the tautological line at x = 0.

Locators: AAC26, SaturatedFamilies/SaturatedFiltration.lean, Data.lean, ValueEqZero.lean, LimUnderLeMatrix.lean, SqrtBound.lean, StepBound.lean, PullEqFam.lean, PullEqMul.lean, ConstSubSub.lean; LocalConditionsAtPoints/SqEqSqValueNonnegLe.lean.

### T4. Frobenius limits of placed filtrations (filed §4)

Let K be infinite, N ⊆ P¹(K) finite, z : P¹(K) → filtrations, R ∈ ℕ and s a point.

- Fib(N, z, R, s) is the fibre at s of h_E, for data E with:
  - points N;
  - filtrations the discretisation (mesh 1, offset 0) of z_v truncated at R;
  - all radii R.

  It is well defined by T2(l).
- For a Frobenius datum (q, φ), acting on points coordinatewise, and f ∈ ℕ: Fr_f(N, z, s) = q^(−f)·Fib(φ^(−f)N, v ↦ q^f·z(φ^f v), f·q^f, φ^(−f)s).
- For K perfect of characteristic p and φ the p-th power map, the *Frobenius limit* is FL(N, z, s) = lim_(f→∞) Fr_f(N, z, s).

In (1)–(10), K is infinite and perfect of characteristic p, N is finite, and z, z′ are arbitrary maps to filtrations (no integrality is assumed).

- (1) Fr_f(N, z, s) converges.
- (2) If every z_v (v ∈ N) is integer-step within R, then FL(N, z, s) = Fib(N, z, R, s) = h_E(s) for data with points N and filtrations z_v.
- (3) FL(N, z, s) depends only on the z_v with v ∈ N. Points with z_v = 0 may be added or removed, and FL(N, 0, s) = 0.
- (4) d(FL(N, z, s), FL(N, z′, s)) ≤ Σ_(v∈N) d(z_v, z′_v), and ‖FL(N, z, s)‖ ≤ Σ_(v∈N) ‖z_v‖.
- (5) Σ_(v∈N) ⟨z_v, u⟩ ≤ ⟨FL(N, z, s), u⟩ for every filtration u.
- (6) m(FL(N, z, s)) = Σ_(v∈N) m(z_v). The rank measure of FL(N, z, s), hence its norm, does not depend on s.
- (7) Levelwise monotone in z. FL(N, v ↦ shift_(c_v) z_v, s) = shift_(Σ c_v) FL(N, z, s) for real c_v.
- (8) FL({a}, z, s) = z_a, and FL({a, b}, z, s) = z_a ⊞ z_b for a ≠ b.
- (9) FL(φ^(−e)N, v ↦ p^e·z(φ^e v), φ^(−e)s) = p^e·FL(N, z, s). For N ⊆ P¹(F_p), FL(N, p^e·z, φ^(−e)s) = p^e·FL(N, z, s).
- (10) FL(γN, z∘γ⁻¹, γs) = FL(N, z, s) for γ ∈ GL₂(K). FL(N, ψ∘z, s) = ψ∘FL(N, z, s) for every rank-preserving morphism ψ to a finite-mass system over K.

Input F (Frobenius pullback; T2-status, to be outlined). Let q ≥ 1 satisfy (αX + βY)^q = α^qX^q + β^qY^q on K. Let E, E′ be data such that the first rows of E are the entrywise q-th powers of those of E′, and z′_v = q·z_v. Then:

- if R′_v = q·R_v, the sections of E′ are pull_q of those of E;
- h_(E′)(p) = q·h_E(p₁^q, p₂^q) for p ≠ 0.

Status: the passage to the limit, and so (1)–(10) given F, has T1-status. It uses:

- T2(l) shifted form, (m), (o), and T3(f)–(h), all of T2-status;
- ContinuousRankLatticesAndFiltrationsPartII 8.1 (the rounding estimate);
- ContinuousRankLatticesAndFiltrations 6.2 (completeness).

For q = 1 no limit is asserted. Checks: N empty, one point, two points.

Locators: AAC26:

- PointHyperplaneModels/ProjectiveLineConfigurations/OneCoordSub.lean, AppRangeCondition.lean (the laws (1)–(10)), DetNeZeroOnePoint.lean;
- SaturatedFamilies/Frobenius.lean;
- ArakelovDegreeBounds/BoundedStepFiltrations/TendstoFinsetSumOnePoint.lean (the limit), Term.lean;
- LocalConditionsAtPoints/PowIdentity.lean, ValuationBound.lean (input F), ExpandCondition.lean.

### T5. Lower bounds for sections over an arithmetic Gaussian geometry (filed §5; G3)

**Setting.**

- 𝔄 is an arithmetic Gaussian geometry on a coordinate alphabet (ArithmeticGaussianGeometriesPartII 5.1), with Gaussian geometry (M, F, ·) over ℚ: K = ℚ and mass 1.
- deg is an Arakelov degree on 𝔄 (ArakelovDegreesOnArithmeticGaussianGeometries 2.1).
- At a prime P, N_P is the residue system over F̄_P, which is infinite, and red_P is the reduction.

**Integral data** at k points are data over ℚ (T2) with:

- g_v = m_v an integer matrix of determinant 1;
- every z_v fsg;
- H ∈ ℕ bounding the absolute values of all entries of the m_v, with H ≥ 1 if k ≥ 1.

**Reduced data** E′ at a prime P are the data over F̄_P in N_P with g′_v = m̄_v, z′_v = red_P∘z_v and R′_v = R_v.

- They exist exactly when P divides none of the 2 × 2 minors of the first rows of m_v and m_w (v ≠ w), and they are then unique.
- They never exist when k > P + 1.

**The stacked jet map** co_e : Form_e → W^κ, with κ = ⊔_v {0, …, 2R_v − 1}, sends f to (c^v_j(f))_(v, j<2R_v).

- It is an integer matrix with entries at most (2H)^(e−1) in absolute value.
- Its reduction mod P is the stacked jet map of E′.
- S(e) = co_e⁻¹(Λ_E), with Λ_E step-generated and red_P(Λ_E) = Λ_(E′) (ArithmeticGaussianGeometriesPartII 4.1(b)).

Let E be integral data at k ≥ 1 points (for k = 0, S(e) = W^e and everything below is trivial), e ≥ 1, ν a change of integral structure, and s a finite set of primes disjoint from supp ν. Write δ_P(e) = ldef_P([co_e | −1], W^e ⊕ Λ_E) ≥ 0.

- (M) *Master inequality* (G3):

      −Σ_v D_ν(z_v) − deg_ν(co_e·W^e + Λ_E) + Σ_(P∈s) log P·δ_P(e) − 2ΣR·(e − 1)·log(2H) − 3λ(e + 4ΣR) ≤ deg_ν(S(e)).

  Consequences:
  - for e ≥ 2ΣR the second term vanishes;
  - for trivial ν, −deg(co_e·W^e + Λ_E) ≥ 0 by (D2), for every e;
  - so Σ_(P∈s) δ_P(e)·log P ≤ Σ_v D(z_v) + 2ΣR·(e − 1)·log(2H) + 3λ(e + 4ΣR).
- (A) For every ν and every e ≥ 2ΣR: deg_ν(S(e)) ≥ −Σ_v D_ν(z_v) − 90·e²·log(2·H·e).
- (B) If ΣR ≥ 1 and e ≤ 2ΣR + 1:
  - deg S(e) ≥ −Σ_v D(z_v) − 90·(ΣR)²·log(2·H·ΣR);
  - Σ_(P∈s) δ_P(e)·log P ≤ Σ_v D(z_v) + 90·(ΣR)²·log(2·H·ΣR) for every finite s;
  - rank E′.S(e) − rank E.S(e) ≤ δ_P(e) at every prime P with reduced data E′.
- (C) red_P(E.S(e)) ⊆ E′.S(e) for reduced data E′ at P. So the rank differences in (B) are nonnegative.

Route as filed. (M) is ArakelovDegreesOnArithmeticGaussianGeometriesPartII 4.1 for t = co_e, Λ = Λ_E and N = (2H)^(e−1), with deg_ν(Λ_E) = −Σ_v D_ν(z_v) by 3.3(b), (d) there and T2(c) for onto-ness. The constant 90 comes from 2ΣR·(e − 1)·log(2H) + 3λ(e + 4ΣR) ≤ 90μ²·log(2Hμ) for e ≤ 3μ and 1 ≤ ΣR ≤ μ. The rank bound in (B) is 4.2 there. (C) is ArithmeticGaussianGeometriesPartII 4.1(c).

Status: T1-status, given ArakelovDegreesOnArithmeticGaussianGeometriesPartII 3.3, 4.1 and 4.2. Their routes use LatticeSystemsWithRealScalingAndPlaces 13.3 and 13.5, which have T2-status there.

Checks: ΣR = 0 (S(e) = W^e; (A) reads 0 ≥ −90·e²·log(2He)); one point (rank jump 0).

Locators: AAC26:

- ArakelovDegreeBounds/MapDegreeDefects/ScalarColumnImage.lean (integral data, u_v(p), reduced data);
- FiltrationHeights/LogDegCondition.lean (the two clauses), GeneralTypeAdjoin.lean, TruncTerm.lean (co_e and Λ_E), PowLeAdd.lean, EHp.lean;
- LocalDegreesAtPrimes/PrimeWeightedDegrees/HpSumLeSum2.lean.

**Headline candidates for Suggested.lean:** T2(c), (h), (k); T3(d), (f), (h); T4(1), (2), (8); T5(M), (A), (B). The carriers of CRL, CRL2, AGG2 and the Arakelov-degree roadmaps are restated from their packages. The jet and evaluation matrices are defined from Mathlib polynomial coefficients.

## Suppliers

| Roadmap | Where | Merge order | Sections used |
|---|---|---|---|
| ContinuousRankLatticesAndFiltrations | roadmap PR #6941 (6bd1b31) | 6 | 1.1–1.4, 3.1–3.4, 4.1–4.4, 5.1, 5.2, 6.2, 7.1, 7.2, 8.1, 9.1–9.4, 10.1–10.3, 12.1, 12.4 |
| ContinuousRankLatticesAndFiltrationsPartII | roadmap PR #7002 (17e47b7) | 500 | 4.1–4.3, 7.1–7.3, 8.1, 8.2 |
| EntropyProfilesAndGaussianModels | roadmap PR #7099 (e54258b) | 501 | 1.1 (coordinate alphabets), through the definition of 𝔄; T5 only |
| ArithmeticGaussianGeometriesPartII | roadmap PR #7255 (ebe5873) | 507 | 4.1, 5.1, 5.3; T5 only |
| ArakelovDegreesOnArithmeticGaussianGeometries | board package PR #39015 (07cb61c) | 508 | Conventions, 2.1, 2.2; T5 only |
| ArakelovDegreesOnArithmeticGaussianGeometriesPartII | board design PR #39064 (80f270b) | not yet placed; goes before this roadmap | Conventions, 3.1, 3.3, 4.1, 4.2; T5 only |

Layer 1 (T1–T4) needs only the first two rows, and Mathlib.

Library carriers:

- Mathlib: `MvPolynomial.uniqueFactorizationMonoid`, `Polynomial.uniqueFactorizationMonoid`, `MvPolynomial.IsHomogeneous`, `Polynomial.homogenize`, `PerfectRing`, `frobeniusEquiv`, `Filter.cofinite`, `Matrix.GeneralLinearGroup`.
- Tau Ceti, for Checks and K-valued comparisons: `binaryForms`, `MvPolynomial.linearSubst` (substitution of a 2 × 2 matrix in binary forms), `frobeniusBinaryForms` (the forms in X^p and Y^p, the K-valued case of pull_p), and `Polynomial.homogSubst`.

## Consumers

- **HeightsOfFilteredBinaryFormsPartII** (#37139): the setting of §5 (integral and reduced data, co_e), and the following parts:
  - §1(i);
  - §2(e), (i) (last clause), (k), (l), (n) and the Checks of §2;
  - §3, with j_g and J_0 at the identity matrix, and §3(e);
  - §5(A), (B), (C).
- **PrimePowerFiltrationSystems** (#37161): FL and its laws, §4(3), (4), (5), (8), at F̄_p.
- **PrimePowerFiltrationSystemsPartII** (#37162): FL (§4), with its values at all points.
- **RankDimensionComparisonAndPrimeVanishingPartIII** (#37240): integer-step filtrations (Notation) and FL (§4).
- **FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry** (#37662): §2 with K a number field L and mass 1, and §5, beside Part II.
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII (#39064) lists this roadmap among its consumers (its Layers 2–4).

## Sources

**AAC26**, the only source. It is the readable edition of the Alpöge–Anonymous–Claude Lean proofs: GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, project 11-abc-roth-subspace-class-groups, folder src/P/.

- Licence: Apache-2.0. NOTICE names Levent Alpöge for the original release and Andrew V. Sutherland for the edition.
- Licence class: author-page. The work is machine-written and unrefereed, and is cited for definitions and proof routes only.
- Key: the same key and work as in the rest of the family.
- All 36 files the filed text names exist at 91ea0fd. They were read through the sources service, and none contains sorry or an axiom.
  - 35 were read from the raw URLs.
  - BoundedStepFiltrations/Term.lean is refused raw as "not a document". It was read from its GitHub blob page.
  - The files are listed by target above.
- Folder abbreviations, under src/P/:
  - SaturatedFamilies = Framework/BinaryFormFiltrations/SaturatedFamilies;
  - LocalConditionsAtPoints = Framework/BinaryFormFiltrations/LocalConditionsAtPoints;
  - ProjectiveLineConfigurations = Framework/PointHyperplaneModels/ProjectiveLineConfigurations;
  - BoundedStepFiltrations, FiltrationHeights and MapDegreeDefects are under Framework/ArakelovDegreeBounds;
  - PrimeWeightedDegrees = LocalDegreesAtPrimes/PrimeWeightedDegrees.
- The manifest holds one key with a folder-level locator. File names belong in the README sections.
- The design will need further files that these import, for the T2-status outlines: the saturated-hull lemmas behind SubSat.lean, the asymptotic-independence lemma behind ValueEqZero.lean, and the pullback lemmas behind ExpandCondition.lean and PowIdentity.lean. Fetch them through scratch manifests at the same commit.

No book or paper is cited, and no text is missing: nothing is requested.

## Risks

- **Suppliers not settled.**
  - ArakelovDegreesOnArithmeticGaussianGeometriesPartII is a board design under review (#39064), not yet in the merge order.
  - ArakelovDegreesOnArithmeticGaussianGeometries is a package under review (#39015).
  - T5 must wait for both, and the design must re-read 3.3, 4.1 and 4.2 at their accepted heads. A change to the error term of 4.1 changes T5(M).
  - Layer 1 depends only on ContinuousRankLatticesAndFiltrations and its Part II (open roadmap PRs). If T5 blocks, it could be designed first.
  - Run `roadmaps overlaps` on each supplier before citing, because a renumbering shifts the table above.
- **Routes of T2-status that the design must outline.** The filing names them, and the source files are in hand:
  - T1(a) saturations and pullbacks, T1(j) and T1(k) pullbacks;
  - T2(f) rank formula, T2(g) saturation, the last clause of T2(i), the shifted form of T2(l), T2(m) and T2(o);
  - T3 step 1 (asymptotic independence of jet conditions at distinct points), the existence of gp and T3(e);
  - T4 input F (pullback of local conditions with increasing levels).

  The heaviest are T3 step 1 and input F. If they can only be outlined, the slope inequality and every Frobenius limit rest on outlines, and so do the consumers #37139, #37161, #37162 and #37240.
- **Inherited outlines.** ContinuousRankLatticesAndFiltrationsPartII 8.1, 8.2 (filed §18, T2-status there) feed T2(o) and T4. LatticeSystemsWithRealScalingAndPlaces 13.3, 13.5 feed T5 through the Arakelov roadmap.
- **Partial objects.** The saturation (a join that exists by ContinuousRankLatticesAndFiltrations 1.3(b)), the generic pairing, the jet pairing and FL are limits or joins asserted to exist. Suggested.lean must state existence, or use predicates, and must have no sorry'd data.
- **Carriers far above the library.** Finite-mass submodule systems, L² filtrations and their cone exist only in the family's open roadmaps, not at the pins. Every Suggested.lean carrier is restated from those packages. Module-valued forms as W^e with K-matrices need their own small API (multiplication, substitution, evaluation, local coefficients, jets) from Mathlib polynomial coefficients.
- **Size.** T1–T5 hold about seventy statements. The design will likely split Layer 1 by the dependencies: families, data and hulls, jet pairings, Frobenius limits. The filed order is not the plan.
- **Names (G5).** "degree", "slope inequality", "Frobenius limit" and "saturated filtration" each have another meaning in the tree.
- **Source.** The source is machine-written, unrefereed and not a pinned library. Term.lean is readable only as an HTML extraction, whose line numbers differ from the repository's.
