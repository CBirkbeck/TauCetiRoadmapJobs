Verdict: part-ii
Name: ArakelovDegreesOnArithmeticGaussianGeometriesPartII
Base: ArakelovDegreesOnArithmeticGaussianGeometries
Owner: none

# Arakelov degrees on arithmetic Gaussian geometries, Part II: the degree calculus, changed integral structures, preimages, three estimates for filtration heights, and the asymptotic place

Filed as board issue #37111: seven sections (§§8–14) in three layers. It continues ArakelovDegreesOnArithmeticGaussianGeometries (board issue #37110, filed §§1–7; its design is board job #38862, submitted at 60463da and now in a fix round). Throughout, 𝔄 is an arithmetic Gaussian geometry and deg an Arakelov degree on 𝔄, both in the sense of the base.

**Why `part-ii`.** The base defines Arakelov degrees by (D1)–(D8) and proves that every arithmetic Gaussian geometry has one (base Layers 2 and 7). This target fixes one degree and develops what follows from the eight conditions:

- the calculus of degree defects of matrices;
- degrees changed at finitely many primes;
- a lower bound for the degree of a preimage;
- three estimates for filtration heights;
- the asymptotic place built from the degree.

It works on the same objects in the same direction, and it starts where the base stops. The base design says so in two places:

- its "Not in this roadmap" list: "the degree calculus (integral and rational degree defects), changed integral structures, preimages, the estimates for filtration heights and the asymptotic place. These are ArakelovDegreesOnArithmeticGaussianGeometriesPartII";
- its Downstream consumers: "ArakelovDegreesOnArithmeticGaussianGeometriesPartII is planned to use the whole roadmap".

The suggested name follows the `<Base>PartII` convention and is used by no roadmap, pull request or package.

**Not planned elsewhere.** These searches found no owner:

- `roadmaps grep` on main and at the heads of the 413 open roadmap pull requests, for: filtration height, degree defect, box sum and box defect, integral structure and change of integral structure, row tower, invariance estimate, Gaussian step, asymptotic place, Arakelov degree, supermodular up to, midpoint concave, Fix(I), integrated degree. The only hits are suppliers, neighbours or unrelated:
  - the classical Arakelov degree of hermitian bundles, ArakelovGeometryAndAbelianHeights §1.3;
  - "degree defect" of vector bundles, VectorBundlesAndIsocrystals;
  - the row tower of theta lifts, RowTowerAndRallisIdentities;
  - near-maximisers of a complex-analytic functional, EntireCurvesAndGeneralTypePartII §11.1.
- The suppliers' scope lists. ArithmeticGaussianGeometriesPartII (#7255) puts "Arakelov degrees and the asymptotic place" in its "Not in this roadmap", and EntropyProfilesAndGaussianModelsPartII (#7129) leaves "Arakelov degrees" to later roadmaps. LatticeSystemsWithRealScalingAndPlaces (#7030) owns places, the pairing b and local heights in general (its Layers 12–13); this target uses them at the primes of 𝔄 and does not restate them.
- The board's packages and designs, and the merge order. The board-package index lists no package under review.
- The pinned libraries. Tau Ceti has no Arakelov degree in this sense and no submodule systems; Mathlib has neither. Tau Ceti supplies E Z⁴ = 3 (`TauCeti.Probability.integral_sub_pow_four_gaussianReal`), which P11 uses.

Two neighbours are close but distinct, and the design states the boundary with each:

- ContinuousRankLatticesAndFiltrations 8.2, the superadditivity of integrated degrees, ID_deg(x) + ID_deg(y) ≤ ID_deg(x ∗ y) for deg exactly supermodular. P12(b) is the approximate form, with an error per use of the hypothesis and join defects carried along. With e = 0 and all w_ℓ = 0 it is 8.2 on grid filtrations (G2).
- SlopesOfHermitianVectorBundles §§1.4, 1.5, 2.4 (on main) state the hermitian counterparts of P8(c), (d), (e), without error terms or defects. They are a comparison only.

**No merge.** No open target or design plans these objects.

- DESIGN-ArakelovDegreesOnArithmeticGaussianGeometries (#38862) is the base. This target is not narrower than that design, since that design excludes all of it; it is the base's declared continuation.
- These open targets consume this one and list it as "owned elsewhere":
  - HeightsOfFilteredBinaryForms (#37138): §§8–10, 9(a), 10(a), 10(b), 11–13;
  - HeightsOfFilteredBinaryFormsPartII (#37139): §§8(b), (d), (f), (g), 9(a), (c), (e), 11, 12(b), (c), 13, 14, and the assembly of §§11–13 with seven estimates of its own into its ten estimates at the constant 2000;
  - PrimePowerFiltrationSystemsPartII (#37162): the filtration height, §8;
  - RankDimensionComparisonAndPrimeVanishingPartIII (#37240): §§8, 9;
  - FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662): §§8, 9, 12. It defines a counterpart of §9 over a number field L, with the places of L and their weights, and checks it against §9 at L = ℚ. Its Part II (#37663) uses changed integral structures over L.
- None of them restates a statement of §§8–14. The counterpart over L is that roadmap's own (G6 makes the local forms reusable there).
- The other open targets and designs on the board are unrelated.

## Numbering used in this brief

P8–P14 are the filed §§8–14, with the filed letters. The consumers cite these numbers, so the design publishes a table from filed to design numbers in its report, as the base does.

Supplier sections are cited here by the suppliers' own design numbers, read at the heads named in Suppliers. The filed text cites its suppliers by their filed numbers; this table translates them.

| Filed citation | Supplier section used here |
|---|---|
| base §1(a) restriction; §1(b) cocycle identity | base 1.1(a), 1.1(b); global forms 1.4(a) |
| base §1(d) joins; jdef = gdef([1 1], S ⊕ S′) | base 1.2(b), 1.4(a) |
| base §1(e): gdef, jdef, the product formula | base 1.4; ArithmeticGaussianGeometriesPartII 5.3(a) |
| base §2: (D1)–(D8), max(g), cost(g), h | base 2.1 and its Conventions |
| base §2(a): deg 0 = deg W^ι = 0; products | base 2.2(a), (b) |
| base §2: the lines L_q | base 2.3 |
| base §7: existence | base 7.1, 7.2 |
| ArithmeticGaussianGeometriesPartII §7: (A1)–(A21), ldef_ℓ, gdef, fsg filtrations, the action of 𝒢 on X_ℓ | ArithmeticGaussianGeometriesPartII 5.1 |
| ArithmeticGaussianGeometriesPartII §7(a): equivariance at primes | ArithmeticGaussianGeometriesPartII 5.2(a) |
| ArithmeticGaussianGeometriesPartII §7(b): invariant filtrations are constant | ArithmeticGaussianGeometriesPartII 5.2(b), on the mixed alphabet (from EntropyProfilesAndGaussianModelsPartII 5.5) |
| ArithmeticGaussianGeometriesPartII §7(c): local laws of r_ℓ | ArithmeticGaussianGeometriesPartII 3.1, 3.2, 5.3(a); ArithmeticGaussianGeometries 2.1 |
| ArithmeticGaussianGeometriesPartII §7(d): residue laws, (A17), (A20), (A21) | ArithmeticGaussianGeometriesPartII 4.1 ((N1), (N4), (N5), (a)), 5.3(b) |
| EntropyProfilesAndGaussianModels §§1–2: alphabets, 𝒢, finitely supported filtrations | EntropyProfilesAndGaussianModels 1.1, 2.1–2.4, 4.1, 4.3 |
| EntropyProfilesAndGaussianModelsPartII §10(a): ‖F x‖ = ‖x‖, rank((F x)_b) = P(‖x‖Z ≥ b) | EntropyProfilesAndGaussianModelsPartII 5.3(a) |
| EntropyProfilesAndGaussianModelsPartII §10(b): 𝒢 on filtrations, the step family is 𝒢-stable | EntropyProfilesAndGaussianModelsPartII 5.2 |
| LatticeSystemsWithRealScalingAndPlaces §3: closed systems, X, ind | LatticeSystemsWithRealScalingAndPlaces 3.2, 3.4, 4.1, 4.2 |
| LatticeSystemsWithRealScalingAndPlaces §5(b): 𝒢 acts on X by isometries fixing o, preserving ind | LatticeSystemsWithRealScalingAndPlaces 8.1, 8.2 |
| LatticeSystemsWithRealScalingAndPlaces §7: places, Λ, ev, b; §7(c) the Lipschitz bound | LatticeSystemsWithRealScalingAndPlaces 12.2, 12.3(a), (b), 12.4 |
| LatticeSystemsWithRealScalingAndPlaces §8(b), (d), (e), (f), (h): local heights | LatticeSystemsWithRealScalingAndPlaces 13.2(a)–(d), 13.3(a), 13.3(b), 13.3(c), 13.5 |
| RealisationOfMatrixRankFunctionals §5: shift-preorder functionals | RealisationOfMatrixRankFunctionals 9.1 (laws 9.2–9.5) |
| RealisationOfMatrixRankFunctionalsPartII §4: the closed-system realisation | EntropyProfilesAndGaussianModelsPartII 6.3; uniqueness and symmetries RealisationOfMatrixRankFunctionalsPartII 5.1–5.3 |
| RealisationOfMatrixRankFunctionalsPartII §6: actions from dense generation | RealisationOfMatrixRankFunctionalsPartII 4.2 |
| ContinuousRankLatticesAndFiltrations §4: measured and finite-mass systems, rel, rank–nullity | ContinuousRankLatticesAndFiltrations 10.1, 10.2 |
| ContinuousRankLatticesAndFiltrations §5(d): ultraproducts | ContinuousRankLatticesAndFiltrations 11.4, 11.5 |
| ContinuousRankLatticesAndFiltrations §9: 1_S, shifts, dilations, truncation, discretisation | ContinuousRankLatticesAndFiltrations 3.2, 3.3 |
| ContinuousRankLatticesAndFiltrations §10: the first moment m | ContinuousRankLatticesAndFiltrations 4.3, 7.2(b), 7.2(d) |
| ContinuousRankLatticesAndFiltrations §13: convolution | ContinuousRankLatticesAndFiltrations 7.1, 7.2 |
| ContinuousRankLatticesAndFiltrationsPartII §§16, 17: ‖·‖, ⟨·,·⟩, ⊞ = ∗ | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2, 7.2 |
| ContinuousRankLatticesAndFiltrationsPartII §21: ultralimits | ContinuousRankLatticesAndFiltrationsPartII 6.2, 6.3 |

## Generality decisions

- **G1 (alphabets).**
  - P8–P12 hold on every coordinate alphabet, as the base does. Their routes use only (D1)–(D8), ArithmeticGaussianGeometriesPartII 4.1 and 5.1–5.3(b), and EntropyProfilesAndGaussianModelsPartII 5.2–5.3, which hold there.
  - P13 uses that 𝒢-invariant L² filtrations of Sub(1) are constant. ArithmeticGaussianGeometriesPartII 5.2(b) proves this on the mixed alphabet. State P13 for every geometry with that property, and give the mixed alphabet as the instance.
  - P14: the source works on the mixed alphabet. The design states it on every alphabet if its outline uses nothing more, and otherwise says which step needs the mixed alphabet.
- **G2 (filtration heights through integrated degrees; lattice lemmas in lattice generality).**
  - D(y) = −ID_deg(y), with ID_deg the integrated degree of ContinuousRankLatticesAndFiltrations Layer 8; the two agree because deg W = 0.
  - The grid lemma behind P12(b) uses no Arakelov structure. It concerns a function on a modular lattice that is supermodular up to e, and two finite decreasing chains on a grid. State it in that generality, in a section of its own; it is the approximate form of ContinuousRankLatticesAndFiltrations 8.2 and belongs with that layer. P12(b) applies it in the modular lattice of pairs (S, (K_ℓ)_ℓ).
  - The averaging lemma of P8(h) also uses no Arakelov structure: for χ ≥ 0 on the values of a finite-step filtration with χ(⊤) = χ(⊥) = 0, some offset θ ∈ [0, δ) makes ∫ χ of the discretisation at most ∫ χ. It belongs with ContinuousRankLatticesAndFiltrations Layers 3 and 8.
- **G3 (constants).** Where the route the filed text writes gives a better constant, the sharper statement is the target, and the development's constant is a stated consequence (the consumers cite it, notably the ten estimates at 2000 of #37139):
  - P8(e): error card ι·log 24 (the development has 4·card ι);
  - P11: D(T) ≤ κ·‖x‖ + δ·log 2 with κ = ∫_ℝ h(P(Z ≥ u)) du ≈ 1.81. Hence D(T) ≤ C·(‖x‖ + δ) for every C ≥ κ, and in particular for C ≥ (3 + 4√3)·π;
  - P12(c), (d): every C ≥ 24·log 24 ≈ 76.3 (the development has 96);
  - P13: the factor 3 in place of 5, for every C ≥ 18·C₀ + 33 where P12(c) holds at C₀. This gives C ≥ 1406 with C₀ = 24·log 24, and the development's 1761 with C₀ = 96. The source has the factor-3 form for a ≥ 1 and R ≥ 1 (AAC26, LDP/PrimeWeightedDegrees/ArithmeticBox2.lean). The remaining cases follow from P9(e) and ‖y°‖ ≤ R, as in the Check of P13.
- **G4 (lower bounds from a controlled left inverse).** P8(f) is the instance of a general lower bound, the mirror of P8(c):
  - if s·t = c·1 with c ≠ 0 rational and every |s_ik| ≤ M, then rank S·log(|c|/M) − 2λ(card ι + card κ) ≤ δ_ℚ(S, t);
  - route: the cocycle identity for s, t and P8(d) for s.
  - The linear form is stated for every p ≠ 0, not only coprime p, and two-sided, the upper bound being P8(d).
- **G5 (row towers).** The step lemma the filed text does not outline is the general statement behind P8(g), and the design states it:
  - appending a block x·(t·g), with |x| ≥ 1, every |g_ij| ≤ 1 and g·V ⊆ S, raises δ_ℚ by at most rank V·log|x| + 4λ(2·card ι + card ι′) (AAC26, MDD/Row.lean);
  - the tower is its iteration, and the filed consequence follows.
- **G6 (local forms).** P9(b)–(d) and P12(d) are sums over primes of statements at one prime, weighted by log ℓ. Each one-prime form is stated on its own, for every saturated realisation r of a mass-one system in a closed system over ℤ (the setting of base Layer 1) with the place of LatticeSystemsWithRealScalingAndPlaces 12.2(a). Then FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry can import them at the places of L.
- **G7 (the metric lemmas of P13).** P13 rests on two statements that are metric geometry:
  - near-maximisers of a function that is midpoint-concave up to ε, with the defect Λ·d²/8, lie within 4·√(ε/Λ) of each other (AAC26, FH/MetricSpaceMemElimFixData.lean);
  - distances to the projections onto the fixed sets of the subgroups Fix(I) of a group acting by isometries on a Hadamard space are subadditive in square over a family of coordinate sets (same file).

  State both for every such function and every such action, in a section of their own. Their neighbours are ContinuousRankLatticesAndFiltrationsPartII 2.1–2.3 (equivariant projections, barycentres, fixed points near an orbit); import them where they apply.
- **G8 (status).** The filed text gives no complete route for four parts:
  - the step lemma of P8(g) (T2);
  - the grid lemma of P12(b) (T2);
  - the core statement, the midpoint lemma and the combinatorial lemma of P13 (T2);
  - all of P14 (T3).

  The design writes routes where the cited source files allow; G2, G5 and G7 have short sources. P14 gets at least an outline that names the supplier sections and the earlier sections behind each of (i)–(vi) and behind the laws of the word functional, and says where the difficulty lies. A section with no route is the last resort.

## Scope

This roadmap owns:

- integral and rational degree defects of matrices: their calculus, upper bounds from (D7) and (D8), the general upper bound for rational matrices, lower bounds from controlled left inverses, the join inequality, the linear-form bound, the row-tower bound, and filtration heights with their elementary laws (P8);
- changes of integral structure at finitely many primes, the changed degree and filtration height, their image inequality, equivariance and a pairing bound (P9);
- the lower bound for the degree of a preimage and the rank jump of a preimage under reduction (P10);
- the Gaussian step estimate (P11), the box-sum inequality with its general form and its local form (P12), and the invariance estimate (P13);
- the asymptotic place built from the degree along an ultrafilter on ℕ (P14).

Placed here, with their natural home elsewhere (G2, G7):

- the grid lemma for functions supermodular up to e, and the averaging lemma for discretisations, belong with ContinuousRankLatticesAndFiltrations Layer 8;
- the near-maximiser lemma and the projection bound for fixed sets belong with ContinuousRankLatticesAndFiltrationsPartII Layer 2.

Each is stated in a section of its own, so that it can be cited without the rest.

Stated elsewhere and used here, not restated:

- the base: image and join defects, (D1)–(D8), the first consequences, the lines, existence;
- ArithmeticGaussianGeometriesPartII: arithmetic Gaussian geometries, residue data, equivariance at primes, constancy of invariant filtrations;
- LatticeSystemsWithRealScalingAndPlaces: places, ev, b and local heights;
- ContinuousRankLatticesAndFiltrations and its Part II: L² filtrations, convolution, integrated degrees, ultraproducts, cones and ultralimits;
- RealisationOfMatrixRankFunctionals 9.1 and EntropyProfilesAndGaussianModelsPartII 6.3: shift-preorder functionals and their closed-system realisation.

Not in this roadmap:

- heights of filtered binary forms, the remaining seven of the ten estimates at the constant 2000, prime-power filtration systems and the comparison of ranks with dimensions of polynomial spaces. These belong to the consumers named above;
- the counterparts over a number field L (FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry);
- uniqueness of an Arakelov degree, and any statement about tensors;
- the classical Arakelov degree of hermitian bundles (ArakelovGeometryAndAbelianHeights §1.3) and any metric at an infinite place;
- the published statements of the source development that use this material.

## Final targets

Throughout:

- 𝔄 is an arithmetic Gaussian geometry on a coordinate alphabet (ArithmeticGaussianGeometriesPartII 5.1; G1), with Gaussian geometry (M, F, ·) over ℚ, module W of mass 1, and Sub(ι) = Sub_M(ι).
- At each prime ℓ, 𝔄 carries T_ℓ, o_ℓ, rel_ℓ, r_ℓ, X_ℓ, ev_ℓ and b^ℓ ((A3), (A6)–(A11)). At each prime P it carries the residue data (N_P, red_P) over F̄_P ((A15)–(A21)).
- deg is an Arakelov degree on 𝔄 (base 2.1), with gdef and jdef as in base 1.4, and max(g) and cost(g) as in the base Conventions. h is the binary entropy.
- Step-generated subspaces are as in the base Conventions. An fsg (finitely step-generated) filtration is an L² filtration of Sub(1) with finitely many values, all step-generated.
- For filtrations: y_a is the value at a and m(y) the first moment, y° = shift_(−m(y)) y, ‖y‖ is the norm, ⟨y, z⟩ the pairing and y ⊞ z = y ∗ z the box sum. g·y is the action of g ∈ 𝒢, 1_S the one-step filtration, and ξ·y the dilation; truncation at a ≥ 0 and discretisation with mesh δ > 0 and offset θ are as in ContinuousRankLatticesAndFiltrations 3.3.
- y is integer-step within R ∈ ℕ if y_a = y_⌈a⌉ for all a, y_(−R) = W and y_(R+1) = 0. For 0 < δ ≤ R, y is on the grid (δ, R) if y_a = y_(δ⌈a/δ⌉) for all a, y_(−R) = W and y_a = 0 for a > R.
- λ(m) = m·log(2m) for m ∈ ℕ, with λ(0) = 0. For p ∈ ℤ², ht p = log max(|p₁|, |p₂|), and ht 0 = 0. Z is a standard Gaussian variable (Mathlib `ProbabilityTheory.gaussianReal`) and P its law.
- Relative sizes and defects lie in [0, ∞]. A sum over all primes of terms in [0, ∞] is the supremum of its finite partial sums. Where a statement reads an extended real as a real, it says so.

### P8. Degree calculus (filed §8; G2–G5)

Definitions:

- For an integer κ × ι matrix t and step-generated S ∈ Sub(ι), the integral degree defect is δ(S, t) = deg S − deg(S ∩ ker t) − deg(tS) + gdef(t, S). It is real by (D1).
- For a rational t, let den(t) be the product of the denominators of its entries in lowest terms. The rational degree defect is δ_ℚ(S, t) = δ(S, den(t)·t) − rank(tS)·log den(t).
- For fsg y, the filtration height is D(y) = −∫ deg(y_a) da = −ID_deg(y) (G2).

Statements:

- (a) *Denominators.* For every integer q ≠ 0 with q·t integral, δ_ℚ(S, t) = δ(S, q·t) − rank(tS)·log|q|; for integer t, δ_ℚ(S, t) = δ(S, t).
- (b) *Calculus,* for rational matrices:
  - δ_ℚ(S, q·t) = δ_ℚ(S, t) + rank(tS)·log|q| for rational q ≠ 0;
  - δ_ℚ(S, 1) = 0, and δ_ℚ(S, t) = 0 if tS = 0;
  - δ_ℚ(S, t) = δ_ℚ(S, t′) if S ⊆ ker(t − t′);
  - δ_ℚ(S ⊕ S₁, diag(t, t₁)) = δ_ℚ(S, t) + δ_ℚ(S₁, t₁);
  - δ_ℚ(e·S, F t E⁻¹) = δ_ℚ(S, t) for bijections e, f with matrices E, F;
  - δ_ℚ(g·S, t) = δ_ℚ(S, t) for g ∈ 𝒢;
  - δ_ℚ(S, p·t) = δ_ℚ(S, t) + log|det p| if tS = W^κ and det p ≠ 0;
  - the cocycle identity δ_ℚ(S, s·t) + δ_ℚ(S ∩ ker(st), t) = δ_ℚ(S, t) + δ_ℚ(tS, s);
  - δ(S, t) = deg S − deg(tS) if st = 1 for integer matrices.
- (c) *Upper bounds from (D7) and (D8).*
  - If g is an integer matrix injective on integer vectors (equivalently s·g = c·1 for an integer matrix s and an integer c ≠ 0), then δ(S, g) ≤ rank S·log max(g) + cost(g).
  - For step-generated X ∈ Sub(ι ⊔ κ) and the projection pr, δ(X, pr) ≤ card(ι ⊔ κ)·log 2.
- (d) *Arbitrary maps.* If every |t_ki| ≤ N for a real N > 0, then δ_ℚ(S, t) ≤ rank(tS)·log N + 2λ(card ι + card κ).
- (d′) *Controlled left inverses* (G4). If s·t = c·1 with c ≠ 0 and every |s_ik| ≤ M, M > 0, then rank S·log(|c|/M) − 2λ(card ι + card κ) ≤ δ_ℚ(S, t).
- (e) *Join inequality* (G3). For step-generated S, S′ ∈ Sub(ι): deg S + deg S′ + jdef(S, S′) − card ι·log 24 ≤ deg(S + S′) + deg(S ∩ S′). The development's form, with 4·card ι, is a consequence.
- (f) *A linear form* (G4). Identify W^e with the polynomials of degree < e over W, and let m_p : W^e → W^(e+1) be multiplication by p₂X − p₁. For every p ≠ 0 in ℤ² and every step-generated S ∈ Sub(e): |δ(S, m_p) − rank S·ht p| ≤ 2λ(2e + 1).
- (g) *Row towers* (G5).
  - The step lemma of G5.
  - The tower: for step-generated one-coordinate U_0 ⊇ U_1 ⊇ ⋯, rationals r_0 ≠ 0 and x with |x| ≥ 1, r_i = x^i·r_0 and n ∈ ℕ: δ_ℚ(∏_(i≤n) U_i, (r_0 ⋯ r_n)) ≤ rank U_0·log|r_0| + (Σ_(1≤i≤n) rank U_i)·log|x| + 4n·λ(2n + 1).
  - Consequence: for fsg z integer-step within R and rational x with |x| ≥ 1: δ_ℚ(∏_(0≤i≤2R) z_(i−R), (x^(i−R))_i) ≤ m(z)·log|x| + 160R²·log(2R), with 0·log 0 = 0.
- (h) *Filtration heights.* For fsg y, D(y) is defined, and:
  - D(y) ≥ 0 and D(0) = 0;
  - D(shift_c y) = D(y), D(ξ·y) = ξ·D(y) for ξ ≥ 0, and D(g·y) = D(y);
  - D(1_S) = −deg S;
  - truncations of y are fsg with D at most D(y);
  - for every δ > 0, some offset θ ∈ [0, δ) gives an fsg discretisation with D at most D(y) (G2).

Status: T1, except the step lemma of (g), which the design completes or outlines (G8). The routes of the filed text are complete for (a)–(f) and (h); this brief checked (c), (d), (e), (f) and the 160R² bound step by step (report).

Locators: AAC26, all in MDD except the last two:

- ScalarColumnImage.lean (definitions);
- AddBound.lean (the calculus, (d), the join inequality, the bound from a left inverse, the coprime linear form);
- Matrix.lean (the division matrices);
- DegBound2.lean ((c), (d) for integer matrices, the join inequality);
- LogSum.lean and KerCongr.lean;
- Row.lean (the step lemma, the tower and the consequence);
- FH/MvPolynomialLog.lean and FH/StepBound.lean ((h)).

### P9. Changed integral structures (filed §9; G6)

A change of integral structure ν consists of a finite set supp ν of primes and, for every prime ℓ, a point n_ℓ ∈ X_ℓ with ind n_ℓ = 0. The trivial change has empty support and n_ℓ = o_ℓ. For g ∈ 𝒢, g·ν has the same support and the points g·n_ℓ (LatticeSystemsWithRealScalingAndPlaces 8.2).

Put deg_ν(S) = deg S + Σ_(ℓ∈supp ν) log ℓ·h_ℓ(r_ℓ(S), n_ℓ), where h_ℓ is the local height of T_ℓ (LatticeSystemsWithRealScalingAndPlaces 13.1) and r_ℓ(S) is pure. For fsg y, put D_ν(y) = D(y) − Σ_(ℓ∈supp ν) log ℓ·b^ℓ_y(n_ℓ).

- (a) D_ν(y) = −∫ deg_ν(y_a) da for fsg y.
- (b) deg_ν(S ⊕ S′) = deg_ν S + deg_ν S′; deg_ν(∏_j U_j) = Σ_j deg_ν U_j for step-generated one-coordinate U_j; deg_ν(0) = deg_ν(W^ι) = 0.
- (c) For an integer κ × ι matrix t and a finite set s of primes disjoint from supp ν: deg_ν S − deg_ν(S ∩ ker t) − deg_ν(tS) + Σ_(ℓ∈s) log ℓ·ldef_ℓ(t, S) ≤ δ(S, t).
- (d) D_(g·ν)(g·y) = D_ν(y) for fsg y and g ∈ 𝒢.
- (e) −D_ν(y) ≤ (Σ_(ℓ∈supp ν) log ℓ·d(n_ℓ, o_ℓ))·‖y°‖ for fsg y.

Checks: for the trivial change, deg_ν = deg and D_ν = D; (c) reads Σ_(ℓ∈s) log ℓ·ldef_ℓ(t, S) ≤ gdef(t, S), and (e) reads −D(y) ≤ 0.

Status: T1 given LatticeSystemsWithRealScalingAndPlaces 13.3(a), (b), 13.5, whose routes are outlined there.

Locators: AAC26, MDD/ScalarColumnImage.lean (definitions); FH/MvPolynomialLog.lean, FH/PsiLeSupp.lean, FH/BoundedDegree.lean.

### P10. Preimages (filed §10)

Let Λ ∈ Sub(κ) be step-generated, t an integer κ × ι matrix, and E = [t | −1] : W^(ι⊔κ) → W^κ. Let Γ = (W^ι ⊕ Λ) ∩ ker E, which projects bijectively onto t⁻¹Λ.

- (a) If every |t_ki| ≤ N for a real N ≥ 1, ν is a change of integral structure and s is a finite set of primes disjoint from supp ν, then

      deg_ν(Λ) − deg_ν(tW^ι + Λ) + Σ_(ℓ∈s) log ℓ·ldef_ℓ(E, W^ι ⊕ Λ) − card κ·log N − 3λ(card ι + 2·card κ) ≤ deg_ν(t⁻¹Λ).

- (b) For every prime P: rank(t̄⁻¹red_P(Λ)) − rank(t⁻¹Λ) ≤ ldef_P(E, W^ι ⊕ Λ), the first rank taken in N_P.

The statement concerns the whole preimage; no element of small size is produced.

Checks:

- t = 0: (b) reads 0 ≤ ldef_P.
- Λ = W^κ: every deg_ν term vanishes, ldef_ℓ(E, W^(ι⊔κ)) = 0, and (a) reads −card κ·log N − 3λ ≤ 0.

Status: T1, given P8, P9 and ArithmeticGaussianGeometriesPartII 4.1.

Locators: AAC26, FH/PowLeAdd.lean, FH/Swap.lean.

### P11. The Gaussian step estimate (filed §11; G1, G3)

For every finitely supported filtration x and all δ > 0, θ ∈ ℝ and a ≥ 0, let T be the discretisation of F x with mesh δ and offset θ, truncated at a (discretisation first). Then:

- T is fsg;
- D(T) ≤ κ·‖x‖ + δ·log 2, with κ = ∫_ℝ h(P(Z ≥ u)) du (G3);
- consequently D(T) ≤ C·(‖x‖ + δ) for every C ≥ κ, in particular for every C ≥ (3 + 4√3)·π ≈ 31.19, the development's threshold.

The route is the filed one:

- rank((F x)_b) = P(‖x‖Z ≥ b) (EntropyProfilesAndGaussianModelsPartII 5.3(a));
- −deg ≤ h on steps, by (D6);
- D(T) ≤ δ·Σ_k φ(θ + kδ) with φ(b) = h(P(‖x‖Z ≥ b)), which increases on (−∞, 0] and decreases on [0, ∞);
- a Riemann sum of such a function is at most ∫ φ + δ·max φ.

The development's form uses h ≤ 2√q, E Z⁴ = 3 (Tau Ceti `TauCeti.Probability.integral_sub_pow_four_gaussianReal`) and ∫ dc/(1 + c²/s²) = π·s (Mathlib `integral_univ_inv_one_add_sq`).

Checks: x = zero or a = 0 gives D(T) = 0; κ ≥ 2·h(P(Z ≥ 1)) ≥ log 2.

Status: T1.

Locators: AAC26, MDD/ScalarColumnImage.lean (the condition), FH/GaussianReal.lean, LDP/PrimeWeightedDegrees/HpSumLeSum2.lean, P/Framework/ArakelovDegreeBounds/BoundedStepFiltrations/DoubleFactorialLePow.lean, P/GaussianGeometryEstimates/BoundedFiltrationIntegrals/DegLog3.lean.

### P12. The box-sum inequality (filed §12; G2, G3, G6)

For filtrations y, z and a prime ℓ, the local box defect is

    sci_ℓ(y, z) = ∫_ℝ inf_s rel_ℓ(r_ℓ((y ⊞ z)_c), ⋁_(a∈s) r_ℓ(y_a ∩ z_(c−a))) dc,

the infimum over finite sets s of reals (an empty join is 0).

- (a) For 0 < δ ≤ R and fsg y, z on the grid (δ, R): the integrand is finite at every grid point, with s the grid points in [−R, R], and Σ_ℓ log ℓ·sci_ℓ(y, z) converges.
- (b) *General form.* Let y, z be as in (a), χ : Sub(1) → ℝ with χ(0) = χ(W) = 0, real weights (w_ℓ) with |w_ℓ| ≤ c′·log ℓ for a constant c′, and e ≥ 0. Suppose that χ(S) + χ(S′) + Σ_ℓ w_ℓ·jdef_ℓ(S, S′) − e ≤ χ(S + S′) + χ(S ∩ S′) for all step-generated S, S′ ∈ Sub(1). Then

      ∫ χ(y_a) da + ∫ χ(z_a) da + Σ_ℓ w_ℓ·sci_ℓ(y, z) − 24·R·log(2R/δ)·e ≤ ∫ χ((y ⊞ z)_a) da.

  The grid form, without χ(W) = 0, is stated too: P14 uses it with χ(W) ≠ 0. Its lattice core is the grid lemma of G2.
- (c) *For the degree* (G3). For y, z as in (a) and every C ≥ 24·log 24: D(y ⊞ z) + Σ_ℓ log ℓ·sci_ℓ(y, z) ≤ D(y) + D(z) + C·R·log(2R/δ). In particular every C ≥ 96 works.
- (d) *Local form and changed structures* (G6).
  - For a prime ℓ and n ∈ X_ℓ with ind n = 0: b^ℓ_y(n) + b^ℓ_z(n) − sci_ℓ(y, z) ≤ b^ℓ_(y⊞z)(n).
  - For every change of integral structure ν and every C as in (c): D_ν(y ⊞ z) ≤ D_ν(y) + D_ν(z) + C·R·log(2R/δ).

Checks:

- y = z = 0;
- R = δ, where the error is 24·δ·log 2·e;
- e = 0 and all w_ℓ = 0, where (b) is ContinuousRankLatticesAndFiltrations 8.2 on grid filtrations;
- an exact realisation (r(S + S′) = r(S) + r(S′)), where sci = 0 and the local form is the superadditivity of the pairing.

Status: (a) T1; (b) T2 (the grid lemma, G8); (c) and (d) T1 given (b), and (d) also given LatticeSystemsWithRealScalingAndPlaces 13.3(a), 13.5.

Locators: AAC26.

- MDD: ScalarColumnImage.lean, DivRightStep.lean, WordSupInfLeAssocOfLe.lean, InfLeOfRightLeInfLeOfLeftLe.lean, MulLeLog.lean, DegBound.lean.
- FH: StepBound.lean, MvPolynomialLog.lean, MeasureLeScalarColumnImage.lean.
- LDP/PrimeWeightedDegrees/HpSumLeSum2.lean.

### P13. The invariance estimate (filed §13; G1, G3, G7)

For a finite set I of coordinates, Fix(I) is the subgroup of the g ∈ 𝒢 with g(ω) equal to ω on I for every ω.

Let:

- B ∈ ℕ, and I_0, …, I_(B−1) pairwise disjoint finite sets of coordinates;
- g ∈ 𝒢, ν a change of integral structure, c a map from the primes to {0, …, B − 1}, and a ∈ ℝ;
- (i) (g h g⁻¹)·n_ℓ = n_ℓ for every ℓ ∈ supp ν and every h ∈ Fix(I_(c(ℓ)));
- (ii) Σ_(ℓ∈supp ν, c(ℓ)=i) d(n_ℓ, o_ℓ)·log ℓ ≤ a for every i < B.

Let C₀ be a constant at which P12(c) holds, and C ≥ 18·C₀ + 33. Then for every R ∈ ℕ and every fsg y integer-step within R:

    −D_ν(y) ≤ 3·B^(3/4)·a·‖y°‖ + C·B^(3/2)·R·log(2 + R·B·a).

The development's statement, with 5 in place of 3 and C ≥ 1761, is a consequence.

Checks:

- B = 1, a ≤ 1 or R = 0 follow from P9(e) with ‖y°‖ ≤ R.
- Summing (ii) gives −D_ν(y) ≤ B·a·‖y°‖ (P9(e)); the main term is smaller only for B > 81 (B > 625 with the factor 5).
- With the trivial change, both sides are trivial.

Status: T2. The route is the filed outline:

- reduce to g = 1 by P9(d);
- prove the core statement for grid filtrations, through Ψ = −D_ν − (Λ/2)‖(·)°‖², its approximate midpoint concavity from P12(d), the near-maximiser lemma and the projection bound of G7, and the constancy of invariant filtrations;
- choose β = B^(3/4), Λ = 2βa/(‖y°‖ + 1/a) and the mesh 1/⌈2Ba²⌉.

The design writes the core statement and the two lemmas of G7, or outlines them with their difficulty named (G8).

Locators: AAC26.

- MDD/ScalarColumnImage.lean (the condition).
- LDP/PrimeWeightedDegrees/ArithmeticBox2.lean: the factor-3 form for a, R ≥ 1, and the general statement.
- FH: PsiLeSupp.lean (the core statement), MaxLeRange.lean (midpoint concavity), MetricSpaceMemElimFixData.lean (G7).
- P/Framework/GaussianModelRealization/PartitionPaths/RenamingGroup.lean (Fix(I)).

### P14. The asymptotic place (filed §14; G1, G8)

Let 𝒰 be an ultrafilter on ℕ finer than the cofinite filter, and u, lam : ℕ → ℕ with lam_J → ∞ along 𝒰 and lam_J² ≤ c₀·log u_J for 𝒰-almost all J, for some real c₀.

For fsg y, z, natural numbers R′, R and a rational x ≠ 0, put

- a(y, z; R′, R, x) = Σ_(−R′<i≤R′) [δ_ℚ(S₀ ∩ t⁻¹(y_i), t) − rank(y_i)·m(z)·log|x|], with S₀ = ∏_(0≤i≤2R) z_(i−R) and t the row (x^(i−R))_i;
- pl(y, z) = D(y) + D(z) − D(y ⊞ z) − Σ_ℓ log ℓ·sci_ℓ(y, z).

A sequence (y_J) is admissible with constant c ∈ ℕ if every y_J is fsg and integer-step within c·lam_J.

**Theorem.** There are:

- a continuous rank lattice 𝔏 of total rank 1;
- a place (T, r, B, Λ) for 𝔏 (LatticeSystemsWithRealScalingAndPlaces 12.2), with space X, point map ev and pairing b;
- a map cls from sequences of filtrations to L² filtrations of 𝔏;
- a homomorphism g ↦ μ_g from sequences in 𝒢 to the isometries of X that preserve B and ind and fix o;

such that for every c and all sequences y, z admissible with constant c:

- (i) ⟨y_J, z_J⟩/lam_J² → ⟨cls y, cls z⟩ and m(y_J)/lam_J → m(cls y) along 𝒰;
- (ii) cls(y ⊞ z) = cls y ⊞ cls z;
- (iii) d(ξ·y_J, z_J)/lam_J → d(ξ·cls y, cls z) along 𝒰 for every ξ ≥ 0;
- (iv) ev(cls(g·y)) = μ_g(ev(cls y)) and b_(cls(g·y))(μ_g n) = b_(cls y)(n) for every sequence g and every n ∈ X;
- (v) if y_J, z_J are fsg and integer-step within R′_J, R_J ≤ c·lam_J, and x_J are rationals with |x_J| ≥ 1 and log|x_J|/log u_J → ξ ≥ 0 along 𝒰, then a(y_J, z_J; R′_J, R_J, x_J)/(lam_J²·log u_J) → b_(cls y)(ev(ξ·cls z)) along 𝒰;
- (vi) if pl(y_J, z_J) ≤ κ·lam_J²·log u_J for 𝒰-almost all J, then b_(cls y)(n) + b_(cls z)(n) − κ ≤ b_(cls y ⊞ cls z)(n) for every n ∈ B with ind n = 0.

The construction, as filed:

- a functional r_φ on words (m_J, S_J, t_J) of controlled size, built from δ_ℚ along 𝒰 with s_J = lam_J·log u_J, is a shift-preorder functional (RealisationOfMatrixRankFunctionals 9.1);
- T and U are its closed-system realisation (EntropyProfilesAndGaussianModelsPartII 6.3);
- 𝔏 is the ultraproduct of the lattices Sub(1) (ContinuousRankLatticesAndFiltrations 11.4), and r sends the class of (S_J) to U of the word (1, S_J, (1));
- B is the closure of the points U(l) above some shifted base word;
- cls y is the limit of the rescaled filtrations lam_J⁻¹·y_J;
- μ comes from renamings acting on words (RealisationOfMatrixRankFunctionalsPartII 4.2, 5.3).

Nothing is asserted on whether B = X.

Status: filed T3. The design writes at least an outline (G8):

- the twelve laws of the word functional from P8(b)–(d);
- (i)–(iii) from ContinuousRankLatticesAndFiltrations 11.4 and ContinuousRankLatticesAndFiltrationsPartII 6.2, 6.3;
- (iv) from LatticeSystemsWithRealScalingAndPlaces 12.4;
- (v) from P8(g) and the definition of the pairing;
- (vi) from the grid form of P12(b), applied to χ(U) = δ_ℚ(S₀ ∩ t⁻¹U, t) + deg U with e = 4·card ι.

Locators: AAC26.

- MDD/ScalarColumnImage.lean (the data and the six properties).
- LDP/FinrankAndSaturationBounds: LamTendstoAtTopMono.lean (existence of the data), IdealInclusionBound.lean.
- LDP/WordMatrices: WordDiag.lean, Points.lean (the place and B), SignIdentityWittVectorCondition.lean, ExpNonnegHalfPos.lean.

## Suppliers

All are earlier in the merge order, on a roadmap pull request, or a board package. The heads were read for this triage.

- **ArakelovDegreesOnArithmeticGaussianGeometries** (the base). Board design #38862 at 60463da (branch chris-x24/DESIGN-ArakelovDegreesOnArithmeticGaussianGeometries), in a fix round, not yet in the merge order; this roadmap goes right after it. Used:
  - 1.1, 1.2(b), 1.4: defects, joins, global forms, the product formula;
  - 2.1–2.3: (D1)–(D8), the first consequences, the lines (in Checks);
  - 7.1, 7.2: existence, in Examples.
- **ArithmeticGaussianGeometriesPartII** (merge order 507; PR #7255):
  - 3.1, 3.2: local laws;
  - 4.1: residue data (N1), (N4), (N5), (a), (e);
  - 5.1: the geometries and fsg filtrations;
  - 5.2(a), (b): equivariance and the constancy of invariant filtrations;
  - 5.3(a), (b).
- **ArithmeticGaussianGeometries** (506; board package): saturated realisations and the kernel law, 2.1.
- **EntropyProfilesAndGaussianModels** (501; PR #7099):
  - 1.1, 2.1–2.4: alphabets, renamings, the mixed alphabet;
  - 4.1, 4.3: finitely supported filtrations.
- **EntropyProfilesAndGaussianModelsPartII** (504; PR #7129):
  - 5.1–5.3, 5.5: Gaussian geometries, the action of 𝒢, the Gaussian law of steps, fixed filtrations;
  - 6.2, 6.3: the closed-system realisation, for P14.
- **RealisationOfMatrixRankFunctionals** (8; PR #7014): 9.1–9.5, shift-preorder functionals.
- **RealisationOfMatrixRankFunctionalsPartII** (505; board package): 4.2, actions from dense generation; 5.1–5.3, closed realisations, uniqueness and symmetries.
- **LatticeSystemsWithRealScalingAndPlaces** (7; PR #7030):
  - 3.2, 3.4, 4.1, 4.2: closed systems;
  - 8.1, 8.2: actions;
  - 12.2–12.4: places, ev, b, equivariance;
  - 13.1–13.3, 13.5: local heights.
- **ContinuousRankLatticesAndFiltrations** (6; PR #6941):
  - 2.2, 3.1–3.3: chains and filtrations;
  - 4.3, 7.1, 7.2: moments and convolution;
  - 8.1, 8.2: integrated degrees;
  - 9.2, 9.4, 10.1, 10.2: systems and rank;
  - 11.4, 11.5: ultraproducts.
- **ContinuousRankLatticesAndFiltrationsPartII** (500; PR #7002):
  - 2.1–2.3: projections and fixed points;
  - 4.1, 4.2: cones and the box sum;
  - 6.2, 6.3: ultralimits;
  - 7.2: the cone theorem, ⊞ = ∗.
- **Mathlib:** `Real.binEntropy`, `ProbabilityTheory.gaussianReal`, `integral_univ_inv_one_add_sq`, `Ultrafilter`, `Filter.Tendsto`, `MeasureTheory.integral`, `Nat.Primes`, `tsum`, `padicValInt`, `Rat.den`, `Matrix.fromCols`, `Matrix.fromBlocks`, `Matrix.det`.
- **Tau Ceti:** `TauCeti.Probability.integral_sub_pow_four_gaussianReal` (P11).
- **Comparison only:** SlopesOfHermitianVectorBundles §§1.4, 1.5, 2.4 (main, under RiemannHypothesisForDirichletLFunctions).

## Consumers

The open targets of the family, all later in the order. They cite the filed numbers, which the design's report translates in its filed-to-design table:

- HeightsOfFilteredBinaryForms and its Part II (#37138, #37139). They use the calculus, the preimage bound, the row towers, the three estimates and the asymptotic place, and assemble P11–P13 with seven estimates of their own into ten estimates at the constant 2000.
- PrimePowerFiltrationSystemsPartII (#37162): the filtration height, for its residue log bound.
- RankDimensionComparisonAndPrimeVanishingPartIII (#37240): D and deg_ν.
- FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662) and its Part II (#37663): D, fsg filtrations, changed integral structures and the box-sum inequality, and their counterparts over a number field (G6).

## Sources

- **AAC26** (the only source; key reused from the base and the family). The readable edition of the Alpöge–Anonymous–Claude Lean proofs, GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, project 11-abc-roth-subspace-class-groups, folder src/P/. It is under Apache-2.0: NOTICE names Levent Alpöge for the original release and Andrew V. Sutherland for the edition.
  - Licence class: author-page (the edition's author's repository). It is machine-written and unrefereed, and is cited for definitions and proof routes only.
  - All 33 files the filed text names exist at 91ea0fd. They were fetched through the sources service with no refusal, and none contains sorry or an axiom. They are listed by section above.
  - Folder abbreviations: MDD = Framework/ArakelovDegreeBounds/MapDegreeDefects, FH = Framework/ArakelovDegreeBounds/FiltrationHeights, LDP = LocalDegreesAtPrimes.
  - The manifest holds one key with a folder-level locator. File names belong in the README sections, not in the manifest.
  - The design will need further files that these import: the step-lemma helpers of Row.lean, the grid lemma behind DivRightStep.lean and its neighbours, the core statement behind PsiLeSupp.lean, and the word-functional files of LDP/WordMatrices. Fetch them through scratch manifests at the same commit, as here.
- No book or paper is cited, and no text is missing: nothing is requested.

## Risks

- **The base is not settled.** Its design is in a fix round and not yet in the merge order, and the review's findings do not renumber it (C01–C03, N01–N03, F01). The design re-reads the base at its accepted head and keeps its section numbers. Its Lean carriers (`Alphabet.IsArithmeticGaussianGeometry`, the predicate for a degree) are restated from the base package when the package exists.
- **Routes the filing does not give (G8).**
  - P14 is the heaviest. The twelve laws of a shift-preorder functional must be checked for a functional defined through δ_ℚ along an ultrafilter, and (i)–(vi) need the ultraproduct, the realisation, the closure B and the limit cls to fit together.
  - P13's combinatorial lemma and P12(b)'s grid lemma are the other gaps.
  - If the design can only outline them, the roadmap carries status T2 there. That is honest, but it leaves the consumers' ten estimates resting on outlines.
- **Inherited outlines.** P9, P10 and P12(d) rest on LatticeSystemsWithRealScalingAndPlaces 13.3(a), (b) and 13.5, which are outlined there (T2). P13 rests on ArithmeticGaussianGeometriesPartII 5.2(b), proved on the mixed alphabet only (G1).
- **Constants derived here (G3).** κ, log 24, 24·log 24, the factor 3 and C ≥ 18·C₀ + 33 are not all statements of the source. Each must be rechecked in the design, and the development's constants kept as stated consequences, since #37139 cites them.
- **Extended reals.** The integrand of sci_ℓ is an infimum in [0, ∞] that the source reads as a real with value 0 at ∞. The statements are made only for grid filtrations, where P12(a) shows it is finite; a formalisation must not let the convention carry content.
- **Names.** "Arakelov degree" also names the classical degree of hermitian bundles (ArakelovGeometryAndAbelianHeights §1.3), and "height" names heights of points across the tree. Lean names are qualified by arithmetic Gaussian geometries (as in the base), and the filtration height is not called a height of a point.
- **Foundations.** Everything rests on the family's suppliers, all open pull requests or board packages far above the pinned Mathlib. A revision that renumbers one of them shifts this design's citations: run `roadmaps overlaps` on each before citing.
