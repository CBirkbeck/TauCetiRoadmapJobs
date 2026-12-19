Verdict: part-ii
Name: HeightsOfFilteredBinaryFormsPartII
Base: HeightsOfFilteredBinaryForms
Owner: none

# Heights of filtered binary forms, Part II: good reduction of sections, heights and fibres at coprime integer points, the place function at a prime, the inequality at 0, 1, ∞, a/c, and the ten estimates at the constant 2000

Filed as board issue #37139: six sections (§§6–11) in two filed layers.

- §§6–10 state six estimates ("clauses 4–9") for integral data at k points over an arithmetic Gaussian geometry 𝔄 with an Arakelov degree deg, and, in §10, for data at the four points 0, 1, ∞, a/c with a + b = c coprime. Each is a property of a real constant C, with the threshold from which the development proves it.
- §11 bundles them with C ≥ 0 and the three estimates of ArakelovDegreesOnArithmeticGaussianGeometriesPartII into the *ten estimates at C*, which hold for every (𝔄, deg) when C ≥ (3 + 4√3)·π and C ≥ 1856, in particular at C = 2000.

**Why `part-ii`.** HeightsOfFilteredBinaryForms (board issue #37138, triaged `design`; its design is submitted as board pull request #39227, head 0d88936) builds the objects this target estimates: data at points, sections, the saturated filtration h_E with its fibres, specialisations, jet pairings and, in its Layer 8, integral and reduced data over 𝔄 with the master inequality and the bounds with the constant 90. Its scope excludes exactly this target: "the estimates at integer points (good reduction, heights at coprime points, fibres at coprime points, the place function at a prime, the four-point inequality) and the ten estimates, which belong to HeightsOfFilteredBinaryFormsPartII" (base design, Scope and ownership). The filed target imports the base's §§1–5 by name and restates none of them. It goes in the base's direction, from lower bounds for sections to estimates at points, and starts where the base's Layer 8 stops. So it is the base's Part II. The suggested name fits and is used by no roadmap, pull request or package.

**Not planned elsewhere.** Searched by object (details in the report):

- `roadmaps grep` on main and at the heads of the open roadmap pull requests: "ten estimates" has no match. "four-point inequality" finds only the four-point condition of hyperbolic and tree metrics (HyperbolicGroups, GrowthOfGroups, ContinuumRandomTrees, InjectiveMetricSpacesAndTightSpans). "filtered binary form" finds only the family's own scope lists, which name this roadmap as a later topic (ContinuousRankLatticesAndFiltrationsPartII, ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometries). "saturated filtration", "reduced data", "coprime integer point", "place function" and "Arakelov degree" find other objects (p-adic Hodge filtrations, reduced initial data, the subspace theorem, Laplace functionals, hermitian bundles).
- The suppliers' own scope lists:
  - ArakelovDegreesOnArithmeticGaussianGeometriesPartII (board package #39189) puts "the remaining seven of the ten estimates at the constant 2000" in its "Not in this roadmap". Its brief lists the sections this target uses and "the assembly of §§11–13 with seven estimates of its own into its ten estimates at the constant 2000" as this target's.
  - The base design puts all of §§6–11 outside itself (quoted above).
- The board's packages (only the base and ArakelovDegreesOnArithmeticGaussianGeometriesPartII name the ten estimates), the board-package index (empty) and the merge order.
- The pinned libraries: Mathlib has `padicValInt`, `Int.gcd`, `Real.log` and `Real.pi_le_four`. Tau Ceti has no Arakelov degrees, filtration heights or arithmetic Gaussian geometries.

**No merge.** No open target or design plans these estimates.

- PrimePowerFiltrationSystemsPartII (#37162, §13), RankDimensionComparisonAndPrimeVanishingPartIII (#37240, §§10, 12) and FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662, §§4–6) are consumers. They cite "the ten estimates at C (HeightsOfFilteredBinaryFormsPartII §11)", at C = 2000, as owned elsewhere.
- #37662 §5 states clauses 5–13 over a number field L. Their counterparts here are the estimates (1), (2), (4), (6) and (7) over ℚ, built on its own restriction-of-scalars packages and places over L (its §§2–4). They are not restatements: #37662 compares them with this target and notes that one of them (its clause 10) does not follow from estimate (7). Owning them here would need #37662 §§2–4 as a supplier while #37662 needs §11 here, which is a cycle. They stay there.
- DESIGN-HeightsOfFilteredBinaryForms (#39151) is the base and excludes this target. The other open targets and designs are unrelated: EffectiveAbcInequalities (#37249), EffectiveRothRidoutAndSubspaceTheorems (#37355) and the prime-vanishing targets (#37238, #37239, #37351, #37352) neither restate nor cite the four-point inequality or the ten estimates.

## Numbering used in this brief

T6–T11 are the filed §§6–11. They keep the filed clause numbers 4–9 and estimate numbers (0)–(9), with clause n equal to estimate (n) for n = 4, …, 9. The consumers cite "§11", "the ten estimates at 2000", "§6" with C ≥ 90, and "§§6–8, 11". So the design must publish a table from the filed § and clause numbers to its own sections, as the base did.

The filed text cites the base by its filed §§1–5 and the suppliers by their filed numbers. This brief cites the base by its design sections (board pull request #39227, head 0d88936) and the suppliers by their design sections, at the heads named under Suppliers.

| Filed citation | Section used here |
|---|---|
| HeightsOfFilteredBinaryForms §1(i) (jets, rank of jets) | base 2.3(a) |
| HeightsOfFilteredBinaryForms §2 definitions; §2(e); §2(i), last clause; §2(k); §2(l); §2(n) | base 4.1, 4.4, 4.5, 5.1, 5.4; 4.4(a)–(d); 5.3(c); 5.4(b)–(d); 4.6(a), 5.5(b); 4.6(c), 5.7(d) |
| HeightsOfFilteredBinaryForms §3, §3(e), J_0 and j_g | base 6.2 (j_g), 6.4(a) (integer-step form of J_g at the identity matrix) |
| HeightsOfFilteredBinaryForms, setting of §5; §5(A); §5(B); §5(C) and the rank bound | base 8.1, 8.2; 8.3(A); 8.3(B); 8.4(C), (D) |
| ArithmeticGaussianGeometriesPartII §7, (A5), (A20), (A21) | AGG2 5.1 (with (A5); (A20), (A21) are (N4), (N5) of 4.1) |
| ArithmeticGaussianGeometriesPartII §7(c); §7(d) | AGG2 3.1, 5.3(a); 4.1(a)–(e), 5.3(b) |
| ArakelovDegreesOnArithmeticGaussianGeometries §§1, 2, (D1)–(D8) | ADAGG Conventions, 1.4, 2.1, 2.2 |
| ArakelovDegreesOnArithmeticGaussianGeometriesPartII Notation; §8 defs, §8(b), (d), (f), (g) | ADAGG2 Conventions; 2.1, 3.1; 2.1(b); 2.3(a); 2.6; 2.7 |
| ArakelovDegreesOnArithmeticGaussianGeometriesPartII §9(a), (c), (e) | ADAGG2 3.3(d); 3.4(a) with 2.3(a); 3.4(c) |
| ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§11, 12(a)–(c), 13, 14 | ADAGG2 5.2; 6.1(c), 6.2, 6.3; 7.4 (with 7.1); 8.1 (the quantity a) |
| LatticeSystemsWithRealScalingAndPlaces §4; §7(a)–(c); §8(f); §8(h) | LSRSP 4.1–5.4; 12.2(b), (d), 12.3(a), (b); 13.3(c); 13.5 |
| ContinuousRankLatticesAndFiltrations §§4, 9–14; §10; §11(b) | CRL 3.1–3.4, 9.1–10.3; 4.2, 4.3; 5.1, 5.2 |
| ContinuousRankLatticesAndFiltrationsPartII §§16–18 | CRL2 4.1, 4.2, 7.2, 8.1, 8.2 |
| EntropyProfilesAndGaussianModels §§1, 2 | EPGM 1.1, 2.2, 2.4; finitely supported filtrations 4.1, 4.3, norm 5.4 |

## Generality decisions

- **G1 (alphabets and geometries).**
  - T6–T10 hold for every arithmetic Gaussian geometry 𝔄 on every coordinate alphabet and every Arakelov degree on 𝔄. Their routes use only the base (Layers 4–6 and 8 over the infinite fields ℚ and F̄_P), ADAGG2 Layers 2–4, AGG2 3.1, 4.1, 5.1 and 5.3, LSRSP Layers 12–13 and CRL. All of these hold on every coordinate alphabet.
  - T11 holds for every (𝔄, deg) to which ADAGG2 7.4 applies: alphabets in which every size that occurs occurs at infinitely many coordinates, and geometries whose 𝒢-invariant filtrations of Sub(1) are constant. Every 𝔄 on the mixed alphabet qualifies (EPGM 1.1, AGG2 5.2(b)), which is the filed setting and the consumers' setting.
  - Only estimate (3) needs the rich alphabet. Estimate (1) is read for the finitely supported filtrations on the alphabet of 𝔄, since ADAGG2 5.2 holds on every coordinate alphabet. The design says that (0)–(2) and (4)–(9) hold at the same thresholds on every coordinate alphabet.
- **G2 (constants).**
  - *The filed thresholds are theorems.* They are 90 (T6), 920 and 570 (T7), 1856 (T8), 186 (T9), 1569 (T10), and the bundle "C ≥ (3 + 4√3)·π and C ≥ 1856, in particular C = 2000" (T11). The consumers cite C = 2000 and C ≥ 90.
  - *The supplier designs now carry sharper constants, with the development's as consequences.*
    - ADAGG2 5.2: (1) holds for every C ≥ κ ≈ 1.81. The filed (3 + 4√3)·π is its consequence 5.2(c).
    - ADAGG2 6.3: (2) holds for C ≥ 24·log 24 ≈ 76.3, with 96 as a consequence.
    - ADAGG2 7.4: (3) holds with the factor 3 for C ≥ 18·24·log 24 + 33 ≈ 1405.9, with the filed factor 5 at C ≥ 1761 as a consequence.
    - ADAGG2 2.7(c): the row-tower error is 120·R², with 160·R² as a consequence.
    - ADAGG2 2.4(b): the comparison through a bounded map costs 2λ.
  - *The recount.* The design recounts every threshold from the design statements it cites. Where the count is smaller, the filed threshold stays the stated theorem and is derived by monotonicity in C, which is the route of T11. The smaller value is stated in addition only with its complete count, and otherwise as an inference, as the filing does for the constant 8 in T10. The bundle keeps the factor 5 in (3), as filed; ADAGG2 7.4's factor-3 form implies it.
  - *Exact errors.* Where a route writes an exact error, the design may state the exact form first and the constant as a consequence, as the base's G3 did. Examples are T6's sum bound with the errors of base 8.2(b), and T8's budget B.
  - *A larger recount.* If a recount against a supplier's design form gives a larger threshold than filed, the design reports it. The bundle must still hold at 2000. An example is the 3λ of ADAGG2 4.1 where the filed count of T8 used 2λ-terms for the kernel and the projection.
- **G3 (hypotheses that only see points and radii).** The statements of T7 use the matrices m_v only through their first rows and the bound H, and the radii only through the sections. By base 4.6(a), 5.4(a) and 5.5(b), spec_p and h_E depend only on the points and the z_v, and the sections only on the first rows. So:
  - clause 5 is stated for every R ∈ ℕ within which every z_v has integer steps. The filed "R_v = R for all v" is the same statement, after raising the radii;
  - T7(b) and (5c) are stated for every v₀ with P_(v₀) the point 0, that is, first row ±(1, 0), so that u_(v₀)(p) = ±p₁. The filed "m_(v₀) is the identity matrix" is a case.
  - In T10 the data are given by their first rows, as filed.
- **G4 (notation owned here).**
  - u_v(p) = m_(v,00)·p₁ + m_(v,01)·p₂ ∈ ℤ, the value at p ∈ ℤ² of the linear form λ_v of the first row of m_v (base Conventions). The base names it only in its source locator, not in its text. Its reduction mod P is λ̄_v(p̄). So p̄ is off the points of reduced data E′ exactly when p̄ ≠ 0 and P divides no u_v(p).
  - The local pairing m(u; y, z) = Σ_ℓ log ℓ·b^ℓ_y(ev_ℓ(v_ℓ(u)·z)), with v_ℓ the ℓ-adic valuation of Mathlib (`padicValInt`, value 0 at 0), and its bound abs(m(u; y, z)) ≤ log abs(u)·r(z)·r(y) for u ≠ 0.
  - π_v(p) = max(ht p − log abs(u_v(p)), 0), and the error terms Err₅ and Λ₇.
  - The archimedean pairing a(y, z; R′, R, x) is ADAGG2 8.1 (Quantities). It is cited, not restated: it is a definition there, and Part II uses none of 8.1's statements and nothing of 8.2.
- **G5 (general lemmas that are not about forms).** Three lemmas of the filed routes hold far beyond binary forms. They are stated at their own generality, in the lowest layer of this roadmap:
  - (a) *Reduction errors* (T8 step 1). Take a step-generated S ∈ Sub(ι) with an error function ε and a budget β against subspaces X_P of the residue systems. The notion is stable under powers, integer images and kernels, W^κ ⊕ ·, and preimages. This is a statement about every (𝔄, deg) with its residue data, and it belongs with ADAGG2 Layer 4 (preimages and the rank jump under reduction, 4.1, 4.2), which does not state it. Record it as a supplier gap, as the base did for product filtrations (its 6.1).
  - (b) *The distance lemma* (T6(b), T8). For L² filtrations x, y of a continuous rank lattice of finite total rank, with integer steps within R and m(x) = m(y): d(x, y)² ≤ 2R·∫ rd(x_a, y_a) da = 4R·∫ rel(y_a, x_a) da. It is CRL 5.2 with the support of ν_(x,y), and it belongs with CRL Layer 5.
  - (c) *One-prime forms.* The local lemmas behind T7 ingredient (iv), T9 step 2 and the local input of T10 step 2 concern one saturated realisation in a closed system over ℤ with the scalar condition at ℓ. State them one prime at a time, for every such realisation, as ADAGG2 did with its 3.2 and 6.4(a). Then FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662) can apply them at the places of a number field.
- **G6 (routes to write; statuses updated).** The filed statuses are computed against the filed suppliers. Against their designs:
  - *Inputs whose routes are now complete:*
    - base 4.5(d), 5.1(a) and 5.3(c), which are filed §2(f), (g) and the last clause of §2(i), T2 there;
    - LSRSP 13.3(c), filed §8(f);
    - ADAGG2 2.7, 6.2 and 7.4, which are filed §8(g), §12(b) and §13, T2 there.
  - *Inherited outlines.* LSRSP 13.3(a), (b) and 13.5 are outlined there. They enter through ADAGG2 3.2–3.4, 4.1 and 6.4, through base Layer 8, and directly through 13.5, which is filed §8(h).
  - *Own routes to outline or complete:*
    - *T7 ingredient (iv)* (filed: "two lemmas on closed systems that are not outlined"). Lead: ev_p maps r_ℓ(S_(j+1)) into scale_(R_v·ω)(Λ_ℓ(ω·z_v)), with ω = v_ℓ(u_v), by the scalar condition (A5) and the least-upper-bound description of Λ_ℓ (LSRSP 12.2). Scale this into the point n = ev_ℓ(ω·z_v) = scale_(ω·m(z_v))(Λ_ℓ(ω·z_v)) (LSRSP 12.2(b)). Then LSRSP 13.1(c), applied to the image, gives (R_v − m(z_v))·ω·rank Y_j − ldef_ℓ ≤ h_ℓ(Y_j, n). If this holds, (iv), T7(a) and (5a) are T1.
    - *T7 step 3* (filed: "a comparison lemma for rational degree defects whose proof is not outlined"). That lemma is ADAGG2 2.4(b) with N = 1, whose route is complete. Use the matrix g that places the coefficient f_i of a form at the coordinate 2R − i of T_z, with the weight x^(2R−i) at the coordinate 0 for i > 2R; its entries are at most 1 since abs(x) > 1. Then add the scaling law 2.1(b) with q = p₂^j·(p₁/p₂)^R, which gives the error 2λ(2R + j + 2) in place of 3λ. If this holds, T7(b) and (5c) are T1 given (iv).
    - *T9 step 2* (four lemmas on closed systems) and *T10 step 2*: the local lower bound at the primes dividing a, b, c, and the archimedean bound for the rescaled jet map with ADAGG2 2.4 and 2.7. Outline at least, naming where the difficulty lies.
- **G7 (names).**
  - "Four-point inequality" clashes with the four-point condition of Gromov hyperbolicity and of tree metrics, and with ADAGG2 1.5(a). Say "the inequality at 0, 1, ∞, a/c" or "the four-point inequality for a + b = c".
  - "Good reduction" clashes with good reduction of varieties and abelian varieties across the tree. Say "good reduction of sections".
  - "Clause" and "estimate" numbers are the consumers' identifiers and are kept.
  - Lean names are qualified by the binary-form and Arakelov-degree namespaces. None of the source's machine-made identifiers is reused.

## Scope

**Owned here.**

- The local pairing m(u; y, z) and its bound; u_v(p), π_v, Err₅, Λ₇.
- The general lemmas of G5: reduction errors, the distance lemma, and the one-prime local lemmas.
- Good reduction of sections (T6), heights at coprime points (T7), fibres at coprime points (T8), the place function at a prime (T9), the inequality at 0, 1, ∞, a/c (T10).
- The ten estimates at C and their validity at C = 2000 (T11).

**Owned elsewhere and used, not restated:**

- HeightsOfFilteredBinaryForms: forms, local coefficients, jets (1.1, 1.2, 2.3); data, sections, specialisations, generated sections, dependence (4.1–4.6); hull families and h_E (5.1–5.5, 5.7(d)); jet pairings (6.2, 6.4); integral and reduced data, co_e, δ_P(e), the master inequality and the bounds with 90 (8.1–8.4).
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII:
  - δ, δ_ℚ and their calculus (2.1);
  - the bounds 2.3(a), 2.4(b), the linear form 2.6 and row towers 2.7;
  - D (3.1), one-prime local heights (3.2), changes of integral structure with deg_ν and D_ν (3.3), and the image inequality and pairing bound (3.4);
  - preimages (4.1, 4.2);
  - the three estimates (5.2, 6.3, 7.4) with box defects (6.1) and coordinate subgroups (7.1);
  - the quantity a (8.1).
- ArakelovDegreesOnArithmeticGaussianGeometries: (D1)–(D8) (2.1, 2.2), defects (1.4) and the step family (Conventions).
- ArithmeticGaussianGeometriesPartII: arithmetic Gaussian geometries, places, r_ℓ, ldef_ℓ, gdef, (A5) (5.1); split images (3.1, 5.3(a)); residue data, red_P, reduced filtrations (4.1, 5.3(b)); fixed filtrations on the mixed alphabet (5.2(b)).
- LatticeSystemsWithRealScalingAndPlaces: closed systems, purity, scaling (4.1–5.4); places, ev, b (12.2, 12.3); local heights (13.1–13.3, 13.5).
- ContinuousRankLatticesAndFiltrations: L² filtrations, joint rank measures, first moments, d and the levelwise L¹ identity (3.1–3.4, 4.2, 4.3, 5.1, 5.2), finite-mass systems and rank–nullity (9.1–10.3).
- ContinuousRankLatticesAndFiltrationsPartII: the cone, its norm, pairing and box sum (4.1, 4.2, 7.2).
- EntropyProfilesAndGaussianModels: coordinate alphabets and the mixed alphabet (1.1), renamings and 𝒢 (2.2, 2.4), finitely supported filtrations and their norm (4.1, 4.3, 5.4).
- Mathlib: `padicValInt`, `Int.gcd` and `Int.gcd_eq_gcd_ab` (Bézout), `Int.isCoprime_iff_gcd_eq_one`, `Real.log` and `Real.log_nat_eq_sum_factorization`, `Real.pi_le_four`, `Matrix.det_fin_two`, `Matrix.adjugate_fin_two`.

**Not in this roadmap.**

- The base's §§1–5.
- Counterparts over a number field L: FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662).
- Prime-power filtration systems and the residue log bound (#37161, #37162).
- The comparison of ranks with dimensions of polynomial spaces and its good prime (#37238–#37240).
- How the development uses the ten estimates.
- Statements about tensors.

## Final targets

Throughout:

- 𝔄 is an arithmetic Gaussian geometry (AGG2 5.1) on a coordinate alphabet (EPGM 1.1), with Gaussian geometry (M, F, ·) over ℚ of mass 1, module W and Sub(ι). deg is an Arakelov degree on 𝔄 (ADAGG 2.1).
- The notation of ADAGG2 (Conventions, 2.1, 3.1–3.3) is used:
  - step-generated subspaces and fsg filtrations, D, δ and δ_ℚ, λ(m) = m·log(2m);
  - ht p = log max(abs p₁, abs p₂) for p ∈ ℤ²;
  - y° and r(y) = ‖y°‖;
  - changes of integral structure ν with supp ν, deg_ν and D_ν;
  - at each prime ℓ: X_ℓ, o_ℓ, ev_ℓ, b^ℓ, r_ℓ, ldef_ℓ and gdef, and h_ℓ(S, n) = h(r_ℓ(S), n);
  - at each prime P: the residue data (N_P, red_P) over F̄_P and the reduced filtrations red_P∘y.
- Integral data E at k points (m_v, z_v, R_v, H), reduced data E′, sections E.S(e), co_e, δ_P(e), spec_p, H_e and h_E are those of the base (4.1, 4.4, 5.1, 5.4, 8.1, 8.2), over ℚ for E and over F̄_P for E′.
- u_v(p), m(u; y, z) and π_v are as in G4. a(y, z; R′, R, x) is ADAGG2 8.1.
- Err₅(C; k, R, H) = C·k³·R²·log(2H) + C·(kR)²·log(2kR).
- Λ₇(C; E, p) = C·(ΣR + 1)²·(Σ_v D(z_v) + (ΣR + 1)²·(log(2H(ΣR + 1)) + ht p)).
- log 0 = 0. B^(3/4) and B^(3/2) are real powers. s is a finite set of primes.
- A *clause at C* is a statement depending on a real C.
- Status words are as filed: T1 (complete route), T2 (exact statement, outlined route naming the difficulty), T3 (exact statement, the source's proof). A section with parts of different status says which part has which.

### T6. Good reduction of sections (filed §6)

*Clause 6 at C.* For every k and all integral data E at k points there is e : primes → ℝ such that:

- e_P ≥ 0;
- Σ_(P∈s) e_P·log P ≤ 2ΣR·(Σ_v D(z_v) + C·(ΣR)²·log(2HΣR)) for every s;
- for every prime P with reduced data E′:
  - (a) ‖h_(E′)(p′)‖² = ‖h_E(p)‖² + 2e_P for all nonzero p ∈ ℚ² and p′ ∈ F̄_P²;
  - (b) d(red_P∘spec_p(E), spec_(p̄)(E′))² ≤ 4ΣR·e_P for every p ∈ ℤ² whose reduction p̄ is off the points of E′.

*Theorem.* Clause 6 holds for every C ≥ 90. Take e_P = Σ_(1≤j≤2ΣR) (rank E′.S(j) − rank E.S(j)) at primes with reduced data, and e_P = 0 elsewhere. With G2, the sum bound holds first with the exact error Σ_(1≤j≤2ΣR) (Σ_v D(z_v) + 2ΣR·(j − 1)·log(2H) + 3λ(j + 4ΣR)).

Route:

1. e_P ≥ 0 and the sum bound: base 8.4(D) bounds each jump by δ_P(j), base 8.2(b) bounds the sums of δ_P(j)·log P, and base 8.3(B) supplies the constant 90.
2. (a): base 5.4(d) for E and for E′ (mass 1 on both sides), with the same ΣR and the same first moments (AGG2 4.1(e)); subtract.
3. (b): p is off the points of E. x = red_P∘spec_p(E) and y = spec_(p̄)(E′) have integer steps within ΣR and equal first moments (base 4.4(d), 5.4(d), AGG2 4.1(e)).
   - The distance lemma (G5(b)) gives d(x, y)² ≤ 4ΣR·Σ_(1≤j≤2ΣR) rel(ev_(p̄)(E′.S(j)), red_P(ev_p(E.S(j)))).
   - Each term is at most rank E′.S(j) − rank E.S(j), by (N5) (AGG2 4.1), base 8.4(C) and the kernel of ev_(p̄) on E′.S(j) (base 4.4(a) over F̄_P).

Status: T1, given the base (complete routes there) and its inherited inputs.

Checks:

- ΣR = 0: e = 0, and both bounds read 0.
- One point: the rank jump is 0, and (a) reads ‖red_P∘z‖ = ‖z‖.
- Two points that collide mod P: there are no reduced data, and only the first two bullets are asserted.
- k = P + 1 with reduced data: no p ∈ ℤ² reduces off the points, and (b) is empty.

Locators (AAC26): MDD/ScalarColumnImage.lean (the clause); FH/EHp.lean (route); LDP/PrimeWeightedDegrees/HpSumLeSum2.lean (threshold 90); PointHyperplaneModels/ModelAxioms/DistLeMeasure.lean (distance lemma).

### T7. Heights at coprime points (filed §7)

Let E be integral data at k points, and p ∈ ℤ² with coprime coordinates and off the points. Put y = spec_p, which is fsg (base 8.1(c)), and u_v = u_v(p) ≠ 0.

- (0) m(u; y, z) is a finite sum over the primes dividing u ≠ 0. m(0; y, z) = 0, and abs(m(u; y, z)) ≤ log abs(u)·r(z)·r(y) for u ≠ 0 (LSRSP 12.2(b), (d), 12.3(a), (b)).
- (a) *First form.* Let ν be a change of integral structure and 𝔓_v (v < k) pairwise disjoint finite sets of primes, disjoint from supp ν. Put L_v = Σ_(ℓ∈𝔓_v) v_ℓ(u_v)·log ℓ. Then

      deg_ν(S(2ΣR)) + ht p·(‖y‖² − (ΣR)²) + (ΣR + m(y))·Σ_v (R_v − m(z_v))·L_v − 200·(ΣR)²·log(2ΣR)
        ≤ Σ_v Σ_(ℓ∈𝔓_v) log ℓ·b^ℓ_y(ev_ℓ(v_ℓ(u_v)·z_v)) − D_ν(y).

- (b) *Second form* (G3). Suppose moreover that P_(v₀) is the point 0 and abs(p₁) < abs(p₂), and put x = p₂/p₁. Then (a) holds with these two changes:
  - the third term on the left is (ΣR + m(y))·(Σ_v (R_v − m(z_v))·L_v + (R_(v₀) − m(z_(v₀)))·log abs(x));
  - a(y, z_(v₀); ΣR, R_(v₀), x) is added on the right.
- *Clause 4 at C.* For every k, all integral data E and every coprime p off the points: D(spec_p) ≤ Σ_v D(z_v) + (ΣR)²·ht p + C·(ΣR)²·log(2HΣR).
- *Clause 5 at C* (G3). Take every k, all integral data E, every R ∈ ℕ within which every z_v has integer steps, every coprime p off the points, and every ν such that no prime of supp ν divides any u_v(p). Put y = spec_p and Err = Err₅(C; k, R, H). Then:
  - (5a) ht p·r(y)² − Σ_v D_ν(z_v) − Err − 4kR²·Σ_v π_v ≤ Σ_v m(u_v; y, z_v) − D_ν(y);
  - (5b) m(u_v; y, z_v) ≤ ht p·r(z_v)·r(y) + Err for every v;
  - (5c) for every v₀ with P_(v₀) the point 0 and abs(p₁) < abs(p₂), the inequality (5a) with π_(v₀) omitted from the sum and a(y, z_(v₀); kR, R, p₂/p₁) added on the right.

*Theorem.* (0), (a) and (b) hold. Clause 4 holds for C ≥ 920 = 8·90 + 200, and clause 5 for C ≥ 570 = 4·90 + 200 + 10.

Route (filed steps, with design numbers). Work per degree j < 2ΣR, with S_j = S(j) and Y_j = ev_p(S_(j+1)) = y_(ΣR−j):

- the image inequality ADAGG2 3.4(a) for t = ev_p, with s = ⋃_v 𝔓_v;
- S_(j+1) ∩ ker ev_p = l_p·S_j (base 4.4(a));
- deg_ν(l_p·S_j) ≤ deg_ν(S_j) − rank S_j·ht p + 2λ(2j + 1). This is ADAGG2 2.6, with gdef = 0 and equal local heights because m_p has an integer left inverse for coprime p (Bézout on (−p₁)^j and p₂^j; AGG2 3.1, 5.3(a); LSRSP 13.3(c));
- ingredient (iv) (G6);
- δ(S_(j+1), ev_p) ≤ j·ht p·rank Y_j + 2λ(j + 2) (ADAGG2 2.3(a)).

Then sum over j:

- base 5.4(c), (d) for the ranks;
- LSRSP 13.5 for Σ_j h_ℓ(Y_j, n) = b^ℓ_y(n) when ind n = 0;
- ADAGG2 3.3(d) for −D_ν(y);
- errors at most 200·(ΣR)²·log(2ΣR).

The remaining parts:

- (b): step 3 of G6.
- Clause 4: (a) with trivial ν and every 𝔓_v empty, plus base 8.3(A) at e = 2ΣR.
- Clause 5:
  - a prime shared by u_v and u_w divides the 2 × 2 minor of their first rows, of absolute value at most 2H², to at least the smaller valuation;
  - give each shared prime to one index of largest valuation, so that L_v ≥ log abs(u_v) − 2k·log(2H);
  - bound the primes outside the 𝔓_v by (0), and apply base 8.3(A) at e = 2kR.

Status:

- T1: (0); (a) with every 𝔓_v empty; clause 4; (5b).
- (a) in general and (5a): T2 through ingredient (iv) as filed, T1 if the lead of G6 is written.
- (b) and (5c): T2 as filed, T1 given (iv) if step 3 goes through ADAGG2 2.4(b).
- Inherited: LSRSP 13.5.

Checks: one point (k = 1, y = z). Here m(u; z, z) = log abs(u)·r(z)², since ξ ↦ ev_ℓ(ξ·z) is a ray of speed r(z) (LSRSP 12.2(d), 12.3, Checks). (5a) and (5b) then hold for C ≥ 1, and clause 4 reads D(z) ≤ D(z) + R²·ht p + C·R²·log(2HR).

Locators (AAC26): MDD/ScalarColumnImage.lean (u_v, m, clauses 4 and 5); FH/PrimesIsCoprimeCondition.lean, FH/MvPolynomialLog.lean; BSF/RangeEqLog.lean, RBound.lean, PadicValIntLog.lean, ToTowerConstantsImpl.lean; MDD/DegBound.lean, MDD/MDvdMul.lean; LDP/PrimeWeightedDegrees/ArithmeticDataShare2.lean (thresholds 920, 570).

### T8. Fibres at coprime points (filed §8)

*Clause 7 at C.* Take every k, all integral data E, and every p ∈ ℤ² with coprime coordinates, the P_v included. Put y = h_E(p) and Λ = Λ₇(C; E, p). Then y is fsg and D(y) ≤ Λ. Moreover there is err : primes → ℝ such that:

- err_P ≥ 0;
- Σ_(P∈s) err_P·log P ≤ Λ for every s;
- d(red_P∘y, h_(E′)(p̄))² ≤ 4ΣR·err_P for every prime P with reduced data E′.

*Theorem.* Clause 7 holds for C ≥ 1856 = 16·90 + 4·104.

Route:

1. The reduction-error calculus (G5(a)). It rests on ADAGG2 2.3(a), 3.4(a), AGG2 4.1(d), (D3) and (N4).
2. Start from S(j + 1) against E′.S(j + 1), with error δ_P(j + 1) and the budget of base 8.3(B) and 8.4.
3. The level y_(ΣR−j) is ev_p(H_(j+1)(j + 1)) (base 5.3(c), 5.4(b)). This is ev_p of the preimage under V· of G(j + 1, j + 1 + 2ΣR) (base 5.1), and that G is the image of a power of S(j + 1) under a 0/1 matrix. The same operations with the reduced matrices give the level of h_(E′)(p̄).
4. Count: the coefficients of V are at most (2H)^(2ΣR), and ev_p has entries at most max(abs p₁, abs p₂)^j. Then D(y) = −Σ_j deg(y_(ΣR−j)) (ADAGG2 3.1(f)), and the distance lemma (G5(b)).

Status: T1, given base Layer 8 and 5.3(c), whose routes are complete in the base design, and their inherited inputs.

Checks: one point (y = z at every p ≠ 0, distance 0, D(z) ≤ Λ for C ≥ 1); ΣR = 0.

Locators (AAC26): MDD/ScalarColumnImage.lean (the clause); FH/ComapSubmodule.lean (reduction errors), FH/ExistsLogCard.lean, FH/ErrBound.lean, FH/MatrixMatrix.lean; MDD/RedBound.lean; LDP/PrimeWeightedDegrees/ArithmeticFinRange2.lean (threshold 1856).

### T9. The place function at a prime (filed §9)

*Clause 8 at C.* Let k be arbitrary, and E integral data such that (0, 1) is off the points. Write J_0(h_E; z′, R′) for the jet pairing at the identity matrix (base 6.4(a), integer-step form). There is τ₀ : primes → ℝ such that:

- τ₀ ≥ 0;
- Σ_(ℓ∈s) τ₀(ℓ)·log ℓ ≤ Σ_v D(z_v) + C·(ΣR)²·log(2HΣR) for every s;
- for every integer u ≠ 0 with (u, 1) off the points, every prime ℓ, every R′ ∈ ℕ and every fsg z′ with integer steps within R′:

      v_ℓ(u)·(J_0(h_E; z′, R′) − m(z′)·Σ_v m(z_v)) − 2R′·τ₀(ℓ) ≤ b^ℓ_(spec_(u,1))(ev_ℓ(v_ℓ(u)·z′)).

*Theorem.* Clause 8 holds for C ≥ 186 = 90 + 96, with τ₀(ℓ) = Σ_(1≤e≤2ΣR) ldef_ℓ(c₀, S(e)), where c₀ is evaluation at the point 0.

Route:

1. The bound for τ₀ (T1). Use ADAGG2 2.3(a) with entries 0 and 1; S(e + 1) ∩ ker c₀ = X·S(e) (base 4.4(a) at (0, 1)); ADAGG2 2.6 at p = (0, 1); (D1) and (D2). Telescope, then apply base 8.3(B). Here 8ΣR·λ(4ΣR) ≤ 96·(ΣR)²·log(2HΣR).
2. The per-degree local bound (T2, as filed). Evaluation at u agrees with evaluation at 0 modulo u, and the jets of H_e at 0 are compared with the lattice of ω·z′. Four lemmas on closed systems are not outlined in the filing. Leads: LSRSP 13.1(c), 13.3(b), purity (5.3); state the lemmas in one-prime form (G5(c)).
3. Sum over e (T1). Use LSRSP 13.5; base 2.3(a) and 5.3(a) (the 2R′-jets of H_e at 0 have rank 2R′·ρ_e); base 6.2 and 6.4(a) for Σ_e j_0(H_e; z′, R′) = J_0(h_E; z′, R′) + ΣR·m(z′); base 4.3(b) for Σ_e ρ_e.

Status: T2 at step 2. Steps 1 and 3 are T1, step 3 given LSRSP 13.5.

Checks: u = ±1 (the clause reads −2R′·τ₀(ℓ) ≤ 0); ΣR = 0.

Locators (AAC26): MDD/ScalarColumnImage.lean; FH/Range.lean (τ₀ and its bound), FH/PadicValIntBound.lean, FH/Shift.lean, FH/RelLeENNReal.lean; LDP/PrimeWeightedDegrees/ArithmeticFinRange2.lean (threshold 186).

### T10. The inequality at 0, 1, ∞, a/c (filed §10)

*Clause 9 at C.* Let a, b, c ∈ ℕ with 1 ≤ a ≤ b, a + b = c and gcd(a, b) = 1, and R₀, R₁ ≥ 1. Let E be data at four points over ℚ in M (base 4.1; no integer matrices and no H) with:

- first rows (1, 0), (−1, 1), (0, 1) and (c, −a), that is, the points 0, 1, ∞ and a/c;
- radii (R₀, R₀, R₀, R₁);
- every z_v fsg.

Let ν be a change of integral structure whose support contains no prime dividing a·b·c·(a + c). Put w = spec_(1,−1), at the point −1, which is off the points since the u_v there are 1, −2, −1 and a + c. Put n = ΣR = 3R₀ + R₁. Then

    −D_ν(z_3) + m(a; z_3, z_0) + m(b; z_3, z_1) + m(c; z_3, z_2) + a(z_3, z_0; R₁, R₀, c/a)
      ≤ log c·r(z_3)·r(w) + 9·R₁²·log c + D_ν(z_0) + D_ν(z_1) + D_ν(z_2) − D_ν(w) + C·n³·log(2n).

By base 4.6(a) and 5.5(b), nothing here depends on the second rows.

*Theorem.* Clause 9 holds for C ≥ 1569 = 200 + 8·90 + 2·160 + 329. The route appears to give 8·R₁²·log c in place of 9·R₁²·log c. This is stated as an inference, as filed: AAC26 FH/AevalIdentity.lean has 8·R₁²·log c, and the final step uses only R₁²·log c ≥ 0. With ADAGG2 2.7(c), whose error is 120·R², the count gives a smaller constant (G2).

Route:

1. T7(a) at p = (1, −1), where ht p = 0. Use integral data with the same first rows; determinant-1 completions exist because the first rows are primitive. Take 𝔓_3 = the primes dividing a + c and every other 𝔓_v empty.
2. *Outlined.* S(2n) is E₃.S(2n) cut by the 2R₁-jets at a/c, where E₃ is the data at 0, 1, ∞ with H = 1. Its degree is bounded from below by three inputs: a preimage bound with local defects at the primes dividing abc and a rational rescaling (ADAGG2 3.4(a), 4.1); local lower bounds at the primes dividing a, b, c by the place function of z_3 (G5(c)); and an archimedean bound for the rescaled jet map, in which −a(·) appears (ADAGG2 2.4, 2.7).
3. Base 8.3(A) for E₃ at e = 2n ≥ 6R₀.
4. Add: the terms log c·(n + Σ_v m(z_v))·(R₁ − m(z_3)) cancel. Bound the errors by C·n³·log(2n).

Status: T2 at step 2. Steps 1, 3 and 4 are T1 given step 2, T7(a) (with (iv)) and the base.

Checks:

- (a, b, c) = (1, 1, 2): only the prime 2 contributes, through m(2; z_3, z_2).
- If moreover all four filtrations are 0: the clause reads R₁·δ_ℚ(W^(R₀+1), (2^(−R₀), …, 1)) ≤ 9R₁²·log 2 + C·n³·log(2n), which holds for C ≥ 1 by ADAGG2 2.3(a).

Locators (AAC26): MDD/ScalarColumnImage.lean; FH/Disjoint.lean, FH/AevalIdentity.lean (the lower half, with 8·R₁²), FH/ExistsIdealMvPolynomial.lean, FH/WeierstrassPIdentity.lean, FH/EvalIff.lean, FH/LogLeComapSubmodule.lean; LDP/PrimeWeightedDegrees/ArithmeticFinRange2.lean (threshold 1569, the use of R₁²·log c ≥ 0).

### T11. The ten estimates (filed §11)

*The ten estimates at C* for (𝔄, deg) are:

- (0) C ≥ 0.
- (1) For every finitely supported filtration x on the alphabet of 𝔄 (EPGM 4.1, 4.3), every δ > 0, θ ∈ ℝ and A ≥ 0: trunc_A(disc_(δ,θ)(F x)) is fsg, and its D is at most C·(‖F x‖ + δ).
- (2) For all fsg y, z on the grid (δ, R) with 0 < δ ≤ R: D(y ⊞ z) + Σ_ℓ log ℓ·sci_ℓ(y, z) ≤ D(y) + D(z) + C·R·log(2R/δ). The sum is finite by ADAGG2 6.1(c).
- (3) For every B ∈ ℕ, pairwise disjoint finite sets I_0, …, I_(B−1) of coordinates, g ∈ 𝒢, ν, c : primes → {0, …, B − 1} and a ∈ ℝ satisfying (i) and (ii) of ADAGG2 7.4, every R ∈ ℕ and every fsg y with integer steps within R:

      −D_ν(y) ≤ 5·B^(3/4)·a·r(y) + C·B^(3/2)·R·log(2 + R·B·a).

- (4)–(9) Clauses 4 and 5 (T7), 6 (T6), 7 (T8), 8 (T9) and 9 (T10) at C.

*Theorem.* Let (𝔄, deg) be as in G1; in particular 𝔄 may be any arithmetic Gaussian geometry on the mixed alphabet. Then the ten estimates hold at every C with C ≥ (3 + 4√3)·π and C ≥ 1856; in particular at C = 2000.

Route: each estimate holds from its own threshold, by the target named, and each is monotone in C, because C multiplies a nonnegative quantity (D ≥ 0, ht p ≥ 0, log(2R/δ) ≥ log 2, logarithms of natural numbers are nonnegative with log 0 = 0, a ≥ 0 when B ≥ 1, and (3) is empty for B = 0). The thresholds:

- (0) 0;
- (1) κ, with (3 + 4√3)·π as a consequence (ADAGG2 5.2(c));
- (2) 24·log 24, with 96 as a consequence (ADAGG2 6.3);
- (3) 1761 with the factor 5, a consequence of the factor-3 form (ADAGG2 7.4);
- (4) 920, (5) 570, (6) 90, (7) 1856, (8) 186, (9) 1569.

1856 covers all of them except (1). (3 + 4√3)·π ≤ 44 ≤ 1856, by √3 ≤ 2 and Mathlib `Real.pi_le_four`; so the second hypothesis implies the first, and both are kept, as filed.

Status: T1, given T6–T10 and ADAGG2 5.2, 6.3 and 7.4, whose routes are complete there. It inherits the T2 parts of T7, T9 and T10 and the outlines of G6.

Checks:

- 16·90 + 416 = 1856, 8·90 + 200 = 920, 4·90 + 200 + 10 = 570, 90 + 96 = 186, 200 + 720 + 320 + 329 = 1569, 18·96 + 33 = 1761.
- (3 + 4√3)·π ≈ 31.19.
- The trivial change ν: (3) reads −D(y) ≤ (nonnegative right side).

Locators (AAC26): MDD/ScalarColumnImage.lean (the ten estimates as one structure); GaussianGeometryEstimates/BoundedFiltrationIntegrals/DegLog4.lean (the two thresholds) and DegLog3.lean (C = 2000); LDP/PrimeWeightedDegrees/HpSumLeSum2.lean ((1), (2), (6)) and ArithmeticBox2.lean ((3)).

**Headline candidates for Suggested.lean:**

- the ten estimates at 2000 (T11), as a conjunction or a predicate on (𝔄, deg, C) with no sorry'd data;
- clause 6 at 90 (T6);
- clause 4 at 920 (T7);
- clause 7 at 1856 (T8).

Carriers come from the base's package, which does not exist yet, and from the Suggested.lean files of ADAGG2 (`filtrationHeight`, `changedFiltrationHeight`, `boxDefect`, `placePairing`, `filtrationLattice`, `IsFinitelyStepGenerated`, `IsOnGrid`), AGG2 (`Alphabet.IsArithmeticGaussianGeometry`, `Alphabet.IsResidueData`) and ADAGG (`IsArakelovDegree`). δ_ℚ, needed for a(·) in (5c) and (9), is a small definition.

## Suppliers

| Roadmap | Where | Merge order | Sections used |
|---|---|---|---|
| HeightsOfFilteredBinaryForms (base) | board design PR #39227 (0d88936), review: needs changes | not yet placed; goes before this roadmap | 1.1, 1.2, 2.3(a), 4.1, 4.3(b), 4.4, 4.5, 4.6(a), 5.1, 5.3(a), (c), 5.4, 5.5(b), 6.2, 6.4(a), 8.1–8.4 |
| ArakelovDegreesOnArithmeticGaussianGeometriesPartII | board package PR #39189 (57b9d5b) | 511 | Conventions, 2.1, 2.3(a), 2.4(b), 2.6, 2.7, 3.1–3.4, 4.1, 4.2, 5.2, 6.1, 6.3, 7.1, 7.4, 8.1 (definition of a) |
| ArakelovDegreesOnArithmeticGaussianGeometries | roadmap PR #7270 (de0636e) | 510 | Conventions, 1.4, 2.1, 2.2 |
| ArithmeticGaussianGeometriesPartII | roadmap PR #7255 (ebe5873) | 509 | 3.1, 4.1, 5.1, 5.2(b), 5.3 |
| EntropyProfilesAndGaussianModels | roadmap PR #7099 (e54258b) | 503 | 1.1, 2.2, 2.4, 4.1, 4.3, 5.4 |
| ContinuousRankLatticesAndFiltrationsPartII | roadmap PR #7002 (17e47b7) | 502 | 4.1, 4.2, 7.2 |
| LatticeSystemsWithRealScalingAndPlaces | roadmap PR #7030 (48696c9) | 7 | 4.1–5.4, 12.2, 12.3, 13.1–13.3, 13.5 |
| ContinuousRankLatticesAndFiltrations | roadmap PR #6941 (6bd1b31) | 6 | 3.1–3.4, 4.2, 4.3, 5.1, 5.2, 9.1–10.3 |

Every section in the table was checked at the head named (README headings).

Mathlib: `padicValInt`, `Int.gcd_eq_gcd_ab`, `Int.isCoprime_iff_gcd_eq_one`, `Real.log`, `Real.log_nat_eq_sum_factorization`, `Real.pi_le_four`, `Matrix.det_fin_two`, `Matrix.adjugate_fin_two`.

## Consumers

- **PrimePowerFiltrationSystemsPartII** (#37162), §13 (the residue log bound): every Arakelov degree satisfies the ten estimates at C = 2000 (T11).
- **RankDimensionComparisonAndPrimeVanishingPartIII** (#37240), §§10, 12: "(𝔄, deg) satisfies the ten estimates at 2000", link 11 of its chain (T11).
- **FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry** (#37662):
  - §§4, 6: packages over L whose Arakelov degree satisfies the ten estimates at 2000 (T11);
  - §5: its counterparts over L of estimates (1), (2), (4), (6), (7), compared with T11, T6 (C ≥ 90) and T7 at L = ℚ. Its Needs cite §§6–8 and 11.
  - G5(c) lets it reuse the one-prime lemmas at its places.
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII lists this roadmap as a consumer, and its list names the asymptotic place 8.2 among the uses. The filed text uses only the quantity a of 8.1 (G4), so this roadmap does not depend on 8.2, whose route is outlined there.

## Sources

**AAC26**, the only source, as in the base and the rest of the family. It is the readable edition of the Alpöge–Anonymous–Claude Lean proofs: GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd (still the head on 2026-12-19), project 11-abc-roth-subspace-class-groups, folder src/.

- Licence: Apache-2.0. NOTICE names Levent Alpöge for the original release and Andrew V. Sutherland for the edition.
- Licence class: author-page. The work is machine-written and unrefereed, and is cited for definitions and proof routes only.
- All 32 files the filed text names exist at 91ea0fd. They were read through the sources service, and none contains sorry or an axiom.
  - 31 were read from the raw URLs.
  - PointHyperplaneModels/ModelAxioms/DistLeMeasure.lean is refused raw as "not a document". It was read from its GitHub blob page.
  - The files are listed by target above.
- The filed line locators were checked against the extractions: the ten estimates, u_v, m and clauses 4–9 in ScalarColumnImage.lean; the C = 2000 theorem in DegLog3.lean and DegLog4.lean; the 8·R₁² and its use in AevalIdentity.lean and ArithmeticFinRange2.lean.
- The manifest holds the one key AAC26 with a folder-level locator. File names belong in the README sections, and the README cites files, never line numbers of an extraction.
- Folder abbreviations, under src/P/:
  - MDD, FH and BSF are MapDegreeDefects, FiltrationHeights and BoundedStepFiltrations in Framework/ArakelovDegreeBounds;
  - LDP = LocalDegreesAtPrimes/PrimeWeightedDegrees;
  - BFI = GaussianGeometryEstimates/BoundedFiltrationIntegrals.
- The design will need the helper files these import, for the outlines of G6: the closed-system lemmas behind FH/Range.lean, FH/Shift.lean and FH/RelLeENNReal.lean (T9), behind MDD/DegBound.lean and MDD/MDvdMul.lean (T7 (iv)), and behind FH/AevalIdentity.lean (T10). Fetch them through scratch manifests at the same commit.

No book or paper is cited, and no text is missing: nothing is requested.

## Risks

- **The base is not settled.**
  - HeightsOfFilteredBinaryForms is a submitted design whose review asks for changes (F01, C01–C05: Examples lines, a locator, 2.2(g) with a two-sided constant, a Check). None of these touches a section used here, but the numbering is the design's.
  - The base has no package yet, so no Suggested.lean carriers for data, sections or h_E exist. The PKG job of this roadmap must wait for the base's.
  - Re-read the base at its accepted head, and run `roadmaps overlaps` on each supplier before citing.
- **Supplier constants.** ADAGG2's forms differ from the filed ones (sharper constants, 3λ in 4.1). The recount of G2 must keep the bundle at 2000. If a supplier design changes an error term, T6–T10 move with it.
- **Routes that may stay outlined.**
  - T7 ingredient (iv): it carries (a) in general, (5a), and through T10 step 1 the four-point inequality.
  - T9 step 2.
  - T10 step 2.
  - If the leads of G6 fail, T11 rests on these outlines, and so do the consumers #37162, #37240 and #37662. The filing already marks them T2, so nothing is hidden, but the ten estimates are only as complete as these lemmas.
- **Inherited outlines.** LSRSP 13.3(a), (b) and 13.5 are outlined there. They feed ADAGG2 3.2–3.4, 4.1 and 6.4, the base's Layer 8, and T7, T9 directly.
- **Alphabet.** Estimate (3) needs ADAGG2 Layer 7's hypotheses. Every 𝔄 on the mixed alphabet has them (AGG2 5.2(b)), but the bundle is not claimed on every coordinate alphabet (G1).
- **Carriers far above the library.** Arithmetic Gaussian geometries, Arakelov degrees, places, local heights and residue data exist only in the family's packages, not at the pins. Every Suggested.lean carrier is restated from those packages. The ten-estimate statement is long, and stating it needs δ_ℚ and the place point ev_ℓ, which is `filtrationLattice` of the centred filtration in ADAGG2's file.
- **Names (G7).** "Four-point inequality" and "good reduction" have other meanings in the tree.
- **Source.** The source is machine-written, unrefereed and not a pinned library. DistLeMeasure.lean is readable only as an HTML extraction, whose line numbers differ from the repository's.
