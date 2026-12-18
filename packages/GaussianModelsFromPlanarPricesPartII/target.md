Verdict: part-ii
Name: GaussianModelsFromPlanarPricesPartII
Base: GaussianModelsFromPlanarPrices
Owner: none

# Gaussian models from planar prices, Part II: Euclidean Gaussian functionals, the limit functional of a flat and its realisation, ℓ-adically smoothed values, the product-formula inequality, a sandwich theorem and the binary Gaussian model of a certificate

This target was filed as board issue #37051, together with its base GaussianModelsFromPlanarPrices (#37050, filed §§1–12). Its sections are the filed §§13–22.

The base has a submitted design: board issue #37655, on board branch `chris-x24/DESIGN-GaussianModelsFromPlanarPrices`, with its review (#37822) also submitted. It is not yet on main or in the merge order. That design lists this Part II as its planned continuation (base README, "Downstream consumers"). It also places every object of the filed §§13–22 here (base README, "Scope and ownership", "Not in this roadmap").

**Why part-ii.** The filing continues the base in the base's own direction:
- the base ends with the Gaussian pair limit of planar product families (base 9.5);
- this roadmap turns that limit into a tag functional, realises it, reads Gaussian filtrations off the realisation, and builds a binary Gaussian model from a Liouville flat certificate (base 6.2).

No roadmap on main, in an open pull request or on the board owns any of these objects (report, "Searches"):
- Euclidean Gaussian functionals or Gaussian charts;
- limit functionals of flats, or step-label and product enlargements;
- realisations of flats;
- ℓ-adically smoothed values, or the product-formula inequality for certificates;
- the sandwich theorem;
- the existence of a binary model.

Three supplier roadmaps say so in their own Scope sections:
- RealisationOfMatrixRankFunctionals (#7014) leaves Euclidean tag functionals, Gaussian charts and the reading off of filtrations outside its scope. RealisationOfMatrixRankFunctionalsPartII (accepted board package) places them here by name.
- EntropyProfilesAndGaussianModelsPartII (#7129) says the existence of a binary model is planned here. Its existence chain (4.3, 9.5, 11.4, 11.5) takes a binary model as hypothesis.
- EntropyProfilesAndGaussianModels (#7099) says the existence of a binary model from a planar price is planned for the base and this Part II.

No open target or design on the board plans the same theory. The three targets that cite this one are consumers, not merges: ArithmeticGaussianGeometriesPartII #37072, RankDimensionComparisonAndPrimeVanishingPartIII #37240 and FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry #37662. The base design is not narrower than this target: it excludes every object here.

So the verdict is `part-ii` with base GaussianModelsFromPlanarPrices, under the filed name.

## Numbering used in this brief

- **Targets.** T13–T22 are the filed §§13–22, with the filed parts (a), (b), …. The status words T1, T2 and T3 are the base's: T1 means the written route is complete; T2 means the route is the source's, outlined, with the difficulty named; T3 means the only proof is the source's, at the file named.
- **Own numbering.** The design numbers its own layers and sections from 1, as the sibling Part IIs do: ContinuousRankLatticesAndFiltrationsPartII and EntropyProfilesAndGaussianModelsPartII. It cites the base as "base k.l", by the base design's numbers.
- **Consumers cite the filed numbers** (§22, §22(a), §22(b), §22(c); see Consumers). The design README therefore publishes a table from filed §§13–22 to its sections under "Numbering used by the consumers", and the package keeps it.
- **Abbreviations for suppliers.**
  - RMRF = RealisationOfMatrixRankFunctionals;
  - CRL = ContinuousRankLatticesAndFiltrations, CRL2 = its Part II;
  - EPGM = EntropyProfilesAndGaussianModels, EPGM2 = its Part II;
  - AP = ArithmeticTensorPrices, P2 = ArithmeticTensorPricesPartII.

  The filed text cites them by the numbers of the targets they were planned from. Each of those designs publishes a translation table, and the design here cites the translated numbers below.

**Filed base citations → base design sections** (base README, "Numbering used by the consumers"):

| Filed citation of the base | Base design |
| --- | --- |
| §1 (labelled tensors, equality tensors, integral tensors, integer restrictions) | Conventions, 1.1 |
| §2, §2(b) (tensor valuations, shared bit; decompositions and restrictions do not raise values) | 2.1, 2.3 |
| §3 (flats, positive homogeneity) | 3.1 |
| §3(d) (the mirror flat F′) | 3.3 |
| §5 (the shared bit of a flat is W) | 4.3 |
| §6 (S-adic approximations; Liouville flat certificates; existence) | 6.1; 6.2; 6.5 |
| §7(a), §7(b) (near-minimality) | 6.3(a), 6.3(b) |
| §8 (a certificate from an arithmetic geometric price) | 6.4 |
| §9, §9(a) (leg valuations; the leg valuation of a flat; type classes and Ψ) | 7.1, 7.2 (Ψ), 7.4 (placed weighted tensors, Φ_F, e_G) |
| §10, §10(a) (planar tensor families; local restriction ≼ and its monotonicity) | 8.2, 8.3; 8.1 |
| §10(d), §10(e) (sum bound; block bound) | 8.5(a); 8.5(c) |
| §10(g), §10(h) (log-convexity; translation, homogeneity, mirror) | 8.6(a); 8.6(b) |
| §11 (uniform dyadic samples, the family of a path at stage j) | 9.1, 9.2 |
| §11(c) (product families and the product decomposition of samples) | 9.3 |
| §12(b) (the Gaussian pair limit, families P_j) | 9.5 |

**Filed supplier citations → supplier design sections** (each supplier's "Numbering used by the consumers" table):

| Filed citation | Supplier section |
| --- | --- |
| RMRF §2 (two-sided functionals), §2(a) (laws, entry bound) | RMRF 7.1, 7.2 |
| RMRF §2(b) (ultralimits) | RMRF 7.4 |
| RMRF §2(d) (tags, tag functionals, the exponential shift law) | RMRF 7.6 |
| RMRF §3, §3 Checks (realisation by complete strict measured systems; rel(U(c), K(d)) = N((d), (c), (1))) | RMRF 8.3 (route 8.1–8.2; the one-coordinate formula is the first Check of 8.2), with R = ℚ |
| RMRF §4 (interval systems and read maps) | RMRF 4.1, 4.2 |
| CRL §1, §1(c) (real-valued lattices; completeness and intervals) | CRL 1.1–1.3; 1.3 |
| CRL §3(c) (normal form of generated families) | CRL 9.4 |
| CRL §4, §4(c) (measured and finite-mass systems, rank; distinguished lattices as continuous rank lattices) | CRL 10.1–10.2; 10.3 |
| CRL §5 (ultraproducts) | CRL 11.1–11.6 |
| CRL §6, §6(c) (morphisms, sub-quotients) | CRL 12.1–12.5; 12.3 |
| CRL §8 (independent families) | CRL 13.3 |
| CRL §§9–13 (L² filtrations, joint rank measures, d, convolution) | CRL 3.1–3.4, 4.1–4.4, 5.1–5.3, 6.1–6.4, 7.1–7.2 |
| CRL2 §16, §16(b) (cone structures; the box sum and its characterisation) | CRL2 4.1; 4.2, 4.3 |
| CRL2 §17 (the cone of L² filtrations: box sum = convolution, pairing, radius) | CRL2 7.1–7.3 |
| EPGM §§1–3 (binary alphabet, partitions, renamings, paths, filtrations on I, nonnegative filtrations, zero, D_ξ, x + x′, ⟨x, x′⟩_I, ‖x‖, common chains) | EPGM 1.1, 1.2, 2.1, 4.1–4.3, 5.3, 5.4 |
| EPGM §3(e) (the Gram formula) | EPGM 5.6 |
| EPGM §4 (column systems, Q-admissibility with the unit-column condition, CA, PD with star) | EPGM 8.1, 8.2, 8.3, 8.4, 8.5 |
| EPGM §6, §6(a), §6(e) (integrated column ranks; the column filtration is L²; column-functional laws, diag) | EPGM 9.1; 9.2; 9.6 |
| EPGM §7, §7(a) (the Gaussian chain law γ_(p,q,r); its consequences) | EPGM 10.1; 10.3 |
| EPGM2 §8 (seed models, binary models and their clauses) | EPGM2 3.1 |
| AP §14, §14(a) (comparison only: samples, the raw cost, the product formula) | AP 12.1 |
| P2 §4 (comparison only) | P2 2.2 (product formula from the height inequality); P2 states no subadditive hull of the raw cost, so that half of the filed comparison has no counterpart (G9) |
| P2 §17(b) | P2 9.2(b), reached only through base 6.5 |

## Scope

The roadmap owns the following theory. Throughout, flats are flats on ℝ² over ℚ (base 3.1), and paths are partition paths on the binary alphabet (EPGM 1.1, 4.1).

- **Euclidean Gaussian functionals and Gaussian charts (T13).** Tag functionals on a real inner product space that are log-convex in one tag and have the Gaussian pair value. The theorem: in every realisation, the steps of a ray have the normal law, and two rays have the bivariate normal law with their Gram matrix. Gaussian charts transport this to any tag functional.
- **The limit functional of a flat (T14).**
  - An existence lemma for tag functionals obtained as ultralimits of exponential values of contracted planar tensor families, with the finite-stage inequalities behind each law of a tag functional.
  - Limit functionals of flats along the hyperfilter on ℕ.
  - Their properties (D): renaming invariance, and Gaussian charts along common chains and for disjoint sums.
- **Reading off the filtrations (T15).** In a realisation of a tag functional with (D): the interval system between the zero labels, the map Θ from paths to L² filtrations given by the steps of rays, and the seed-model clauses (move), (normal) and (add) for Θ.
- **Independence on disjoint coordinates (T16).** Step-label enlargements and product enlargements of a tag functional. Their existence for a limit functional of a positively homogeneous flat. The clause (prod) for Θ whenever product enlargements exist.
- **The exponential transform and the link (T17).**
  - The layer-cake identity r(s; a) = ∫ a·e^(aβ)·f(β) dβ.
  - An analytic lemma on exponential transforms of bounded functions.
  - The limit giving integrated column ranks.
  - The finite-stage link between values of the flat at encoded tensors and the limit functional.
- **The realisation theorem (T18).** Realisations of a flat: mass-one systems with the seed clauses and the link. Every positively homogeneous flat has one.
- **ℓ-adically smoothed values (T19).** soft_ℓ, reg_ℓ and smoothed_ℓ of a tensor valuation, their finiteness, bounds, ℓ-shift law, and the leg-valuation laws.
- **The product-formula inequality (T20).** Spreading of a labelled tensor by flats. The bound Σ_(ℓ ∈ S) log ℓ·(F(T; y) − smoothed_ℓ(T)) ≤ h + j for a certificate. The bound F(Z; y) ≤ reg_ℓ(Z) on equality products.
- **A sandwich theorem (T21).** Additive functionals between subadditive doubling functionals on a commutative monoid and a submonoid of lower bounds.
- **Prime functionals and the binary Gaussian model (T22).** Column functionals with the prime-defect axioms for the integrated column ranks of a realisation of a certificate's flat. The binary model of a certificate. The existence of a binary model.

**Generality and route decisions.**

- **G1. Own layers, organised by the mathematics.**
  - The filed Layers 5–6 follow the source's folders: tagged functional realisation, planar families, flat evaluations, Gaussian models, ℓ-adic valuations and ultrafilter limits.
  - The design derives its layers from the final targets, T18 and T22(c), worked backwards. Three statements use no flat, and each is stated in its own generality:
    - T13, on every real inner product space;
    - T17(b), for every bounded measurable function;
    - T21, on every commutative monoid.

    They come before the flat-dependent layers that use them.
  - Two chains then follow, each in the order its dependencies force:
    - the realisation chain T14 → T15 → T16 → T17(a), (c), (d) → T18;
    - the ℓ-adic chain T19 → T20, which is independent of the realisation chain.

    T22 needs both chains.
  - No layer is named after a source folder.
- **G2. The binary alphabet is the general case.** The planar encoding of paths (base 9.1–9.3) uses uniform dyadic samples of the binary cube, and EPGM2 4.3 passes from a binary seed model to a seed model on every countable alphabet. So T15–T18 and T22 stay on the binary alphabet. This is not a special case: the other alphabets come from EPGM2 Layer 4, which consumes T22.
- **G3. Fields.**
  - T13 involves no field beyond ℝ, and holds on every real inner product space E.
  - T14–T18 use flats over ℚ on ℝ² (base Layers 6–9 are over ℚ), and realisations over ℚ (RMRF 8.3 with R = ℚ; EPGM2 3.1 asks for systems over ℚ).
  - T19–T22 read ℓ-adic divisibility of rational values, and certificates are over ℚ (base 6.2). So they stay over ℚ. No consumer needs another field.
- **G4. The existence of a binary model through base 6.5.** T22(c) is "T1 given T22(b) and base 6.5". The filed alternatives "§6 (T3) or §8" are both base 6.5, which the base design makes "T1 given P2 9.2(b)" through base 6.4. Consumers' status lines for this link can be updated when their designs are written (Consumers).
- **G5. The bivariate law is EPGM 10.1's γ_(p,q,r).** T13(a)–(b) state the two-step identities as γ_(p,q,r)(Q(a, b)), the law of (pZ₁, qZ₁ + rZ₂) that EPGM 10.1 defines through Mathlib `ProbabilityTheory.multivariateGaussian`. Then T15(b)'s (normal), the Gaussian chain law of EPGM 10.1, is read off T13(b) with no change of notation.
- **G6. Unstated comparisons in the routes.** Four statements named in routes are not stated in the filing:
  - the hull comparison of path families with product families (T14(c));
  - the comparison of the two base legs of product families (T14(c));
  - the counting identity for tilted families (T16(a));
  - the kill and mass bounds for tilted families (T16(a)).

  None of them is located among the files the filing cites (report, "Locators"). They are laws of planar tensor families, which the base does not plan. So if the design states one, it is a section of this roadmap, in the layer that uses it, citing base 8.1–8.3 and 9.3–9.5, with status T3 unless the design outlines it. The design locates each in the source before giving it a locator.
- **G7. The finite-test functionals stay outside the sections, as filed.** These are the functionals q_ℓ of T22(a), step 1, with their laws and the finite-test star of step 2. The base Scope says the same ("stated by neither part"), and T22(a) stays T3. If the design writes the finite-test layer as sections with outlined proofs, T22(a) becomes T2, and the base's "Not in this roadmap" bullet then needs a one-line correction in the base's next FIX or PKG round. That bullet is the only cross-roadmap change this would cause.
- **G8. A route for T21.** The source separates with an extension lemma for additive functionals on the Grothendieck group of M below a subadditive majorant (UL/AddSubmonoid.lean, applied to L → GrothendieckAddGroup M). The design tries to write this step from Mathlib:
  - subadditivity with q_ℓ(a + a) = 2q_ℓ(a) makes each q_ℓ homogeneous under positive integers, q_ℓ(na) = n·q_ℓ(a). The proof is elementary. Subadditivity gives q_ℓ(ma) ≤ m·q_ℓ(a) for m ≥ 1, and q_ℓ(0) = 0. For 1 ≤ n ≤ 2^k, doubling gives 2^k·q_ℓ(a) = q_ℓ(2^k·a) ≤ q_ℓ(na) + q_ℓ((2^k − n)a) ≤ q_ℓ(na) + (2^k − n)·q_ℓ(a), so q_ℓ(na) ≥ n·q_ℓ(a);
  - the separation is then Hahn–Banach (Mathlib `exists_extension_of_le_sublinear`), on the real vector space generated by the Grothendieck group (Mathlib `Algebra.GrothendieckAddGroup`), for the majorant Σ_ℓ w_ℓ·q_ℓ and the lower bounds from B.

  If this goes through, T21 becomes T2 or T1 (filed: T3). The statement is kept as filed in any case.
- **G9. Comparisons.** The filed comparisons with the product formula of AP 12.1 (T19, T22) are kept as comparisons and assert nothing. P2 2.2 (the filed "P2 §4") states the product formula from the height inequality, not a subadditive hull of the raw cost. So that half of the filed comparison in T19 is dropped or reworded.
- **G10. Statuses after G4–G8.**

| Target | Status |
| --- | --- |
| T13 | T2 |
| T14 | T2. T3 parts: the change of coordinate set in (b); the comparison of path families with product families and of the two base legs in (c); move invariance; the four finite-stage inequalities' own proofs |
| T15 | T2. T3 parts: the filtration property of b ↦ read(St(…, b)); the expression of column-span ranks through r |
| T16 | T2. Seven T3 parts: the kill and mass bounds for tilted families; the counting identity; (mul) for the product functional; the change-of-coordinates factor; the four label lemmas of (b); the correspondence of normal forms in (b) |
| T17 | (a) T2; (b) T1; (c) T1 given (a); (d) T3 |
| T18 | T2 (rests on T14–T17) |
| T19 | T1, except the leg-valuation laws (T3) |
| T20 | (a) T2. T3 parts: the tile construction; the existence of b_ℓ and U_ℓ; the equivalence with a causal tensor; the merging of the Z_ℓ. (b) T3 |
| T21 | T3 as filed; T2 or T1 if G8 goes through |
| T22 | (a) T3 (steps 1–2 of its route, and T21); (b) T1 given (a) and T18; (c) T1 given (b) and base 6.5 |

**Not in this roadmap.**
- GaussianModelsFromPlanarPrices (base 1.1–9.5): labelled tensors, tensor valuations, flats, certificates, leg valuations, planar tensor families, partition-path encodings and the Gaussian pair limit.
- Tag functionals, their ultralimits and realisations (RMRF 7.1–7.6, 8.1–8.3), interval systems (RMRF 4.1–4.2, CRL 12.3).
- Finite-mass systems, L² filtrations, normal forms and independent families (CRL), the cone of L² filtrations with ⊞ (CRL2 4.1–4.3, 7.1–7.3).
- Paths, profiles, column systems, CA, PD, integrated column ranks and the Gaussian chain law (EPGM); seed and binary models and the existence chain beyond a binary model (EPGM2 3.1, 4.3, 9.5, 11.4, 11.5).
- The finite-test functionals of the source (G7).
- The integral structure of Gaussian geometries at primes and arithmetic Gaussian geometries (ArithmeticGaussianGeometries and its Part II, filed targets).
- The source's four-cycle route to a certificate (base Scope). P/GaussianGeometryExistence/Diophantine/BinaryGaussianModel.lean composes T22(b) with that route. This roadmap composes it with base 6.5 instead.

## Final targets

Throughout:
- **Paths.** Paths, nonnegative filtrations, filtrations on a finite set I, the zero path, dilations D_ξ and sums x + x′ are those of EPGM 4.1–4.3. So are the profile pairing ⟨x, x′⟩_I, the norm ‖x‖ (EPGM 5.3–5.4) and common chains (EPGM 4.1).
  - For y ∈ ℝ, x·y = D_y x if y > 0, and the zero path if y ≤ 0.
  - Q_I(x) says that x is a nonnegative filtration and a filtration on I.
- **Normal variables.** Z, Z₁, Z₂ are independent standard normal variables. For σ ≥ 0, tail(σ, b) = P(σZ ≥ b). γ_(p,q,r) is the law of (pZ₁, qZ₁ + rZ₂) (EPGM 10.1, G5).
- **Tag functionals** are those of RMRF 7.6. For sets C (column labels) and R (row labels), a tag functional for (C, R) assigns N(b, a, m) ≥ 0 to row tags b_k = (r_k, h_k) ∈ R × ℝ, column tags a_i = (c_i, h_i) ∈ C × ℝ and a rational matrix m. (1) is the 1 × 1 identity matrix.
- **Realisations.** A realisation (M, U, K) of N is that of RMRF 8.3 over ℚ: a complete strict measured system M over ℚ with monotone maps U, K from column and row tags to Sub(1), such that rel(q[U∘a], p⁻¹(1[K∘b])) = N(b, a, pq). In particular rel(U(c, h), K(r, h′)) = N(((r, h′)), ((c, h)), (1)) (RMRF 8.2, first Check).
- **Steps of a ray.** For a realisation, a row label r₀, a map γ from [0, ∞) to column labels and reals c, b, St(γ, c, b) is the greatest lower bound in Sub(1) of the subspaces U(γ(y), c − y·b) + K(r₀, 0), over y ≥ 0. It exists for these reasons:
  - every member contains K(r₀, 0);
  - the member at y = 0 has finite relative size over it (RMRF 8.3);
  - the interval between them is a complete lattice (CRL 12.3, 10.3, 1.3), and the greatest lower bound of the meets with the member at y = 0 is the greatest lower bound of the family.
- **Locators** are files of AAC26 under projects/11-abc-roth-subspace-class-groups/src/. They use the abbreviations:
  - TF = P/Framework/GaussianModelRealization/TaggedFunctionalRealization;
  - PT = P/Framework/GaussianModelRealization/PlanarTensorFamilies;
  - FE = P/Framework/GaussianModelRealization/FlatEvaluations;
  - GM = P/Framework/GaussianModelRealization/GaussianModels;
  - CH = P/Framework/FlatPrimeFunctionals/ConvexHullPerimeters;
  - PV = P/Framework/FlatPrimeFunctionals/PadicTensorValuations;
  - UL = P/Framework/FlatPrimeFunctionals/UltrafilterLimits;
  - GGE = P/GaussianGeometryExistence.

### T13. Euclidean Gaussian functionals and Gaussian charts

Let E be a real inner product space. A *Euclidean Gaussian functional* on E is a tag functional N for (E, E) with the exponential shift law, subject to three conditions:
- (i) *log-convexity in a column.* For all tag families b, a, every rational matrix m with one column more than a, all ξ, ξ′ ∈ E, β, β′ ∈ ℝ and θ ∈ [0, 1]: the value of N with the extra column tagged ((1 − θ)ξ + θξ′, (1 − θ)β + θβ′) is at most N(extra column tagged (ξ, β))^(1−θ)·N(extra column tagged (ξ′, β′))^θ;
- (ii) the same for one extra row;
- (iii) N(((ζ, 0)), ((ξ, 0)), (1)) = exp(‖ξ − ζ‖²/2) for all ξ, ζ ∈ E.

Gaussian charts are defined as follows. Let N be a tag functional for (C, R), J a set, pc_j : [0, ∞) → C and pr_j : [0, ∞) → R maps (j ∈ J), and Γ a real J × J matrix. These form a *Gaussian chart* if there are:
- q ∈ ℕ and vectors ξ_j ∈ ℝ^q with ⟨ξ_j, ξ_j′⟩ = Γ_jj′;
- a Euclidean Gaussian functional N′ on ℝ^q;

such that N(rows (pr_(j_k)(y_k), h_k); columns (pc_(j_i)(y_i), h_i); m) = N′(rows (y_k·ξ_(j_k), h_k); columns (y_i·ξ_(j_i), h_i); m) for all finite families with all y ≥ 0 and every rational m.

- (a) Let N be a Euclidean Gaussian functional on E with a realisation. Put r₀ = 0, B = K(0, 0) and St_b(ξ) = St(y ↦ y·ξ, 0, b). Then:
  - rel(St_b(ξ), B) = tail(‖ξ‖, b);
  - rel(St_a(ξ) ∩ St_b(η), B) = γ_(p,q,r)({(u, v) : u ≥ a, v ≥ b}) whenever p² = ‖ξ‖², pq = ⟨ξ, η⟩ and q² + r² = ‖η‖²;
  - N(((0, 0)); ((ξ, β), (0, β′)); (1 1)) = E exp(max(‖ξ‖Z + β, β′)).
- (b) Take a Gaussian chart with pc_j(0) = c₀ and pr_j(0) = r₀ for all j. Then:
  - N(((r₀, d)), ((pc_j(y), c)), (1)) = exp(c − d + y²Γ_jj/2) for y ≥ 0;
  - for every realisation of N, rel(St(pc_j, c, b), K(r₀, 0)) = e^c·tail(Γ_jj^(1/2), b);
  - for every realisation of N, rel(St(pc_j, 0, a) ∩ St(pc_j′, 0, b), K(r₀, 0)) = γ_(p,q,r)({u ≥ a, v ≥ b}) whenever p² = Γ_jj, pq = Γ_jj′ and q² + r² = Γ_j′j′.

Route, as filed:
- (a) b ↦ St_b(ξ) is a decreasing family in [B, U(0, 0) + B], of relative size 1 by (iii), with a rank measure ν_ξ (CRL 4.1–4.3).
- The pair law and a layer-cake formula give ∫ e^x dν_ξ = exp(‖ξ‖²/2). Rescaling the infimum gives ν_(tξ) = (x ↦ tx)_*ν_ξ for t > 0, and the functional's inequalities give reflection for −ξ.
- So the moment generating function is exp(t²‖ξ‖²/2) for all real t, and ν_ξ is N(0, ‖ξ‖²) (Mathlib `MeasureTheory.Measure.ext_of_complexMGF_eq` with `ProbabilityTheory.eqOn_complexMGF_of_mgf`, and `ProbabilityTheory.mgf_gaussianReal`).
- Log-convexity gives St_a(ξ) ∩ St_b(η) ⊆ St_(a+b)(ξ + η). With vanishing first moments, this identifies the joint rank measure as bivariate normal.
- (b) Transport (a) through the chart.
- The difficulty lies in turning the lattice inequalities into identities of measures: the layer-cake, reflection and sum steps.

Locator: TF/TagMatrixIccData.lean, TF/MeasureIdentity.lean, TF/GaussianRealReal.lean (tail(σ, b), E exp(max(σZ + β, β′)) and the three identities over a real inner product space), TF/BelowKillAckMembershipKillData.lean.

*Needs:* RMRF 7.1–7.6, 8.2–8.3; CRL 1.3, 4.1–4.3, 10.3, 12.3; EPGM 10.1; Mathlib `gaussianReal`, `multivariateGaussian`, the moment generating function lemmas above.

Checks to keep:
- ξ = 0 gives rel(St_b(0), B) = [b ≤ 0] = tail(0, b).
- The third identity at ξ = 0 reads exp(max(β, β′)), by the shift law and (iii).
- In (b), y = 0 gives e^(c−d).

Status: T2.

### T14. The limit functional of a flat

Let F be a flat.

- (a) *Existence lemma.* Let 𝒰 be an ultrafilter on a set Σ and s > 0. For σ ∈ Σ, let A(σ) be a finite index set with planar tensor families u_c(σ) (c ∈ C) and t_r(σ) (r ∈ R) over A(σ) (base 8.2). Assume:
  - (i) for all c and r, the largest norm of a leg position of u_c(σ) and of t_r(σ) tends to 0 along 𝒰;
  - (ii) for every (c, r), e_s of the pair contraction at height s (base 8.3) of t_r(σ) as rows and u_c(σ) as columns is bounded on a member of 𝒰.

  Then there is a tag functional N for (C, R) with the exponential shift law such that N(b, a, m) is the 𝒰-limit of the following exponential value e_s (base 7.4). The contraction at height s has:
  - as rows the families t_(r_k)(σ), with their constants lowered by s·h_k;
  - as columns the families u_(c_i)(σ), with their constants raised by s·h_i;
  - the matrix m.
- (b) *Limit functionals.* A tag functional r for (paths, paths) is a limit functional of F if it satisfies the following for every finite I, all row and column tag families whose labels x satisfy Q_I(x), and every rational m. Take the contraction at height 1 of:
  - the families at stage j (base 9.2) of the row labels, constants lowered by the row heights;
  - those of the column labels, constants raised by the column heights;
  - the matrix m.

  Its e_1 tends to r(b, a, m) along the hyperfilter on ℕ in j (Mathlib `Filter.hyperfilter`). *Theorem:* every flat has a limit functional with the exponential shift law.
- (c) Every limit functional r of F satisfies (D):
  - (move) r(b, a, m) is unchanged when all labels, nonnegative filtrations, are transported by one renaming (EPGM 2.1);
  - (chain) for nonnegative filtrations x₀, x₁ on a common chain over I, the maps y ↦ x_j·y (j = 0, 1), on both sides, form a Gaussian chart with Γ_jj′ = ⟨x_j, x_j′⟩_I;
  - (add) for x on I and x′ on I′ disjoint from I with Q_I(x) and Q_I′(x′), the maps y ↦ x·y, x′·y and (x + x′)·y form a Gaussian chart with Γ = ((α, 0, α), (0, β, β), (α, β, α + β)), where α = ‖x‖² and β = ‖x′‖².

Route, as filed:
- (a) Each law of a tag functional (RMRF 7.1) is the limit of a finite-stage inequality for families with leg positions of norm ≤ ρ. These come from base 8.1 (col, row, triangular), base 8.5(a) at G = s + 4ρ (subadditivity), base 8.5(c) at the two index legs (block, lower) and base 8.4(a) (shift, zero). Hypothesis (i) makes the error factors tend to 1, and the limits exist as in RMRF 7.4. Positive homogeneity is not used.
- (b) Apply (a) for each finite J, then take an ultralimit over J (RMRF 7.4). r_J is eventually constant, because adding trivial coordinates changes contraction values by factors tending to 1.
- (c) (chain) and (add) compare the families at stage j with the product families of base 9.3, then with the families P_j of base 9.5, whose limits form a Euclidean Gaussian functional by (a), base 8.6 and 9.5.
- The Gram matrix is Σ_r ξ_r ξ′_r e_r, the profile pairing, by the Gram formula EPGM 5.6.

Locator: PT/ComapSubmodule.lean, PT/ScalarColumnImage2.lean, PT/ExpIdentity.lean, PT/RecLoc.lean, PT/UltrafilterRec.lean; FE/TagKroneckerMap.lean, FE/TendstoBound.lean, FE/HyperfilterLeAtTopFinSumFinEquiv.lean, FE/TagMove.lean.

*Needs:* base 7.4, 8.1–8.6, 9.2–9.5; T13; RMRF 7.1–7.4, 7.6; EPGM 2.1, 4.1–4.3, 5.3–5.6; Mathlib `Filter.hyperfilter`, `Nat.hyperfilter_le_atTop`.

On the relevant labels, r is determined by F and the hyperfilter, since ultrafilter limits are unique. Only labels outside every Q_I are left free. Nothing is canonical.

Status: T2, with the T3 parts of G10.

### T15. Reading off the filtrations

Let r be a tag functional for (paths, paths) with the exponential shift law and (D), and (M, U, K) a realisation of r. Put B = K(zero, 0) and A = U(zero, 0) + B.

- (a) rel(A, B) = 1. There are reading data:
  - the interval system N of [B, A] (CRL 12.3) with its read maps (RMRF 4.1–4.2), a mass-one finite-mass system over ℚ;
  - a map Θ from paths to L² filtrations of N (CRL 3.1) with (Θx)_b = read(St(y ↦ x·y, 0, b)) for every nonnegative filtration x and every b ∈ ℝ, St taken with r₀ = zero.
- (b) Θ satisfies (move), (normal) and (add) of EPGM2 3.1 for nonnegative filtrations, with Θ in the place of F there. (add) is in the box-sum form of EPGM2 3.1, Θ(x + x′) = Θx ∗ Θx′, CRL2 7.2.

Route, as filed:
- rel(A, B) = 1 is T13(b) at y = 0 for the chart of (chain).
- (normal) is T13(b) with G5, read preserving relative sizes and intersections.
- (add) comes from the radii and pairings given by the chart of (add), and the characterisation of the box sum (CRL2 4.2).
- (move) holds because column-span ranks of steps are values of r.

Locator: GM/AevalIff.lean, GM/GramRead.lean.

*Needs:* T13, T14(c); RMRF 4.1–4.2, 8.3; CRL 3.1, 10.1–10.3, 12.3; CRL2 4.1–4.2, 7.1–7.2; EPGM 10.1, 10.3; EPGM2 3.1.

Status: T2, with the T3 parts of G10.

### T16. Independence on disjoint coordinates

Let r be as in T15. A column label u is *dominated* by c₀ if, for all tag families, every matrix with one extra column and every height h, r′ with the extra column tagged (u, h) is at most r′ with it tagged (c₀, h). Row labels are dominated in the same way, with an extra row.

A *step-label enlargement* of r over a finite set I consists of:
- sets C and R;
- a tag functional r′ for (C, R) with the exponential shift law;
- maps pc, pr from paths to C and R, with c₀ = pc(zero) and r₀* = pr(zero);
- labels u(x, b) ∈ C and τ(x, b) ∈ R for paths x and reals b.

It must satisfy the following, where (source) and (target) are required for Q_I(x) with ‖x‖ > 0 and every b:
- (agree) r′(pr∘b, pc∘a, m) = r(b, a, m) when all labels satisfy Q_I;
- (source) u(x, b) is dominated by c₀; r′(((pr(x·y), 0)), ((u(x, b), 0)), (1)) ≤ e^(−yb) for y ≥ 0; and tail(‖x‖, b) ≤ r′(((r₀*, 0)), ((u(x, b), 0)), (1));
- (target) τ(x, b) is dominated by r₀*; r′(((τ(x, b), 0)), ((pc(x·y), 0)), (1)) ≤ e^(yb) for y ≥ 0; and 1 − tail(‖x‖, b) ≤ r′(((τ(x, b), 0)), ((c₀, 0)), (1));
- (column layer cake) take column labels a_i (i ∈ ι), each c₀ or some u(x, b) with Q_I(x) and ‖x‖ > 0, a rational ρ × ι matrix v and c ≥ 0. Then r′ with ρ rows (r₀*, 0), columns (a_i, c) followed by ρ columns (c₀, 0), and matrix [v | 1], equals (e^c − 1)·r′(rows (r₀*, 0); columns (a_i, 0); v) + card ρ;
- (row layer cake) the same for row labels b_k (k ∈ κ), each r₀* or some τ(x, β), with rows (b_k, −c) followed by ρ rows (r₀*, 0), ρ columns (c₀, 0), and v stacked over the identity.

A *product enlargement* over disjoint finite I, I′ consists of enlargements 𝔄 over I and 𝔅 over I′ and a tag functional r″ for (C_𝔄 × C_𝔅, R_𝔄 × R_𝔅) with the exponential shift law, such that:
- (mul) r″ on the product tags ((c, c′), h + h′) of tag families over 𝔄 and 𝔅, with the Kronecker product m ⊗ m′, equals r′_𝔄(b, a, m)·r′_𝔅(b′, a′, m′);
- (agree) r″ with labels (pr_𝔄 x, pr_𝔅 x′) and (pc_𝔄 x, pc_𝔅 x′) equals r with the labels x + x′, the same heights and matrix, when Q_I(x) and Q_I′(x′);
- (dominations) (u_𝔄(x, b), u′) is dominated by (c₀_𝔄, u′) for every u′ ∈ C_𝔅, and (u, u_𝔅(x, b)) by (u, c₀_𝔅) for every u ∈ C_𝔄. Likewise for the row labels τ. Each is required for x satisfying Q with positive norm on its side.

- (a) Let F be a positively homogeneous flat, r a limit functional of F with the exponential shift law, and I, I′ disjoint finite sets (I′ may be empty). Then a product enlargement of r over (I, I′) exists.
- (b) Let r have the exponential shift law and (D), (M, U, K) a realisation with reading data (N, Θ) (T15), and suppose a product enlargement exists for every pair of disjoint finite sets. Then Θ satisfies (prod) of EPGM2 3.1: for disjoint finite I, I′, the steps of Θ at nonnegative filtrations on I and those at nonnegative filtrations on I′ form independent families (CRL 13.3).

Route, as filed:
- (b) Normal forms (CRL 9.4) reduce (prod) to column spans and row-cut intersections. In a realisation of an enlargement, the step of x at level b is U(u(x, b), c) + K(r₀*, 0), by the shift law and (source). Four label lemmas, from (mul) and the dominations, give multiplicativity of ranks.
- (a) The labels are the paths and the step labels (x, b). A step label gets a tilted family built from the family of x at stage j, indexed by (m, n, Ξ, j) ∈ ℕ⁴. The row families use F and the column families the mirror flat F′ (base 3.3), transposed.
- The iterated hyperfilter limit exists by T14(a): rescaling sends leg norms to 0, and homogeneity bounds the pair values.

Locator: GM/AevalIff.lean, GM/InfiniteExistsNotMemFinset.lean, GM/SubSumMatrixCases.lean, GM/SingleIdentityCondition.lean, GM/AevalIff2.lean, GM/Step.lean; PT/HFExistsFlat.lean, PT/Target.lean, PT/DualNumberFilterCondition.lean, PT/UltrafilterRec.lean, PT/ElimDistinctLeP.lean, PT/CardElim.lean, PT/AdjoinIdentity.lean; CH/ExistsFlat.lean.

*Needs:* base 3.3, 8.1–8.6, 9.2–9.5; T13–T15; CRL 9.4, 13.3; RMRF 4.1–4.2, 7.1–7.6, 8.3.

Status: T2, with seven T3 parts (G10).

### T17. The exponential transform and the link

For a column system s (EPGM 8.1) whose labels satisfy Q_I, with matrix v, labels x_i and shifts β_i, and for a > 0, put r(s; a) = r(one row (zero, 0) per row of s; columns (x_i·a, a·β_i); v).

- (a) Let r have the exponential shift law and (D), (M, U, K) a realisation with reading data (N, Θ), and suppose a step-label enlargement of r over I exists. Let s be Q_I-admissible (EPGM 8.1, with the unit-column condition), and put f(β) = rank Σ_i v_i·(Θx_i)_(β − β_i). Then β ↦ e^(aβ)·f(β) is integrable and r(s; a) = ∫ a·e^(aβ)·f(β) dβ for every a > 0.
- (b) Let f : ℝ → ℝ be measurable with:
  - 0 ≤ f ≤ m for some m > 0;
  - m − f integrable on (−∞, 0);
  - e^(aβ)·f integrable, with V(a) = ∫ a·e^(aβ)·f(β) dβ, for every a > 0.

  Then m·L·(log V(1/L) − log m) → ∫ (f(β) − m·[β < 0]) dβ as L → ∞ through the integers.
- (c) Under (a), for s with a nonempty row set ρ, card ρ·L·(log r(s; 1/L) − log card ρ) → icr_Θ(s) (EPGM 9.1) as L → ∞ through the integers.
- (d) *Finite-stage link.* Let I be a finite set, E a finite set of positive reals, j ∈ ℕ and L > 0.
  - y_(j,L) places legs o, o′ and e ∈ E at 0, (0, L) and (e·w_j, 0), with w_j as in base 9.
  - Let s be a column system with rows ρ, columns κ and matrix v. Every leg gets the alphabet (κ ⊔ ρ) × Λ_j, where Λ_j is the set of sequences of length 2^j of subsets of {0, 1}^I.
  - T_(s,j) is the sum, over rows k, columns i and uniform dyadic samples ω (base 9.1), of v_ki times the indicator of the letters o ↦ (i, [ω]_⊥), o′ ↦ (k, [ω]_⊥) and e ↦ (i, [ω]_(x_i(e))). Here [ω]_⊥ is the sequence of the singletons {ω_n}, and x_i(e) is the value of x_i at time e.
  - wt_(s,j) is β_i − c_j(x_i) (base 9.2) at the letters (i, ·) of leg o, and 0 elsewhere.

  Let F be a positively homogeneous flat, r a limit functional of F, and s a column system with the unit-column condition, ρ nonempty, and labels that are nonnegative filtrations on I jumping only at E (base 9.2). Then r(s; 1/L) > 0. Moreover Ψ(T_(s,j), wt_(s,j)) − L·log(number of uniform dyadic samples of I at stage j) → L·log r(s; 1/L) along the hyperfilter in j. Here Ψ is taken for the leg valuation of F at y_(j,L) (base 7.1–7.2).

Route, as filed:
- (a) In a realisation of the enlargement, the layer cakes turn r(s; a) into an integral over levels of ranks of column spans of step labels.
- (b) Write V(a) = m + a·∫ e^(aβ)·g with g = f − m·[β < 0]. g is integrable, on β ≥ 0 because e^(aβ) ≥ 1 there. Dominated convergence (Mathlib `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`) and log(1 + u) ~ u finish.
- (c) Apply (b) with m = card ρ, using EPGM 9.2.
- (d) Compare the encoded tensor with the contraction at height L of the label families, rescaled by 1/L through base 8.6(b).

Locator: GM/TendstoGtCard.lean, GM/TendstoGtLog.lean, GM/Step.lean; FE/TagMove.lean, FE/Local.lean.

*Needs:* base 7.1–7.4, 8.6, 9.1–9.2; T14–T16; EPGM 8.1, 9.1, 9.2.

Check to keep for (b): f = m·[β < c] gives V(a) = m·e^(ac), and the limit is m·c.

Status: (a) T2; (b) T1; (c) T1 given (a); (d) T3.

### T18. The realisation theorem

A *realisation* of a flat F is a pair (M, Θ) of a finite-mass system M over ℚ of mass 1 and a map Θ from paths to L² filtrations of M with the following properties:
- (move), (normal), (add) and (prod) of EPGM2 3.1 for nonnegative filtrations, with Θ in the place of F;
- (link): let s be a column system over finite ρ, κ, I a finite set and E a finite set of positive reals, such that s is admissible for "nonnegative filtration on I jumping only at E". Then card ρ·(Ψ(T_(s,j), wt_(s,j)) − L·(log card ρ + log(number of samples of I at stage j))) → icr_Θ(s) along the filter on (L, j) ∈ ℕ² given by "for all large L, for hyperfilter-most j" (Mathlib `Filter.curry` of `Filter.atTop` and the hyperfilter). The notation is that of T17(d), and the left side is 0 when ρ is empty.

*Theorem.* Every positively homogeneous flat has a realisation.

Route, as filed:
- T14(b)–(c) give r with the shift law and (D).
- RMRF 8.3 gives a realisation of r. T15 gives the reading data, mass 1, (move), (normal) and (add). T16 gives (prod).
- For (link): T17(d) gives the limit in j for each large L, and T17(c) gives the limit in L, with the step-label enlargement over I taken from the product enlargement over (I, ∅).
- Positive homogeneity is used only in T16(a) and T17(d).

Locator: FE/Local.lean (the realisation as a structure: a mass-one system over ℚ, a map, move, normal, add, prod, link; its jump predicate asks E to consist of positive reals), FE/MoveHcolsMatrix.lean (the theorem).

*Needs:* T14–T17; RMRF 8.3; EPGM 9.1; EPGM2 3.1.

Status: T2.

### T19. ℓ-adically smoothed values

Let val be a tensor valuation over ℚ on a set P (base 2.1), ℓ a prime, G > 0 and y : V → P with V finite. For a tensor T on V over ℚ:
- soft_ℓ(T) is an infimum over decompositions T = Σ_(j ≤ J) t_j into nonzero tensors of the format of T, with integers m_j such that every value of t_j has ℓ-adic absolute value ≤ ℓ^(−m_j). The quantity minimised is G·log Σ_j exp((val(t_j; y) − m_j)/G).
- reg_ℓ(T) = inf_(n ≥ 1) soft_ℓ(T^⊗n)/n.
- An equality product is Z = ∏_(i ≤ k) Δ_(S_i)(n_i + 1): the legwise Kronecker product on V of equality tensors on subsets S_i ⊆ V with n_i + 1 letters (base 1.1). For k = 0 it is the one-letter tensor 1.
- smoothed_ℓ(T) = inf over equality products Z of reg_ℓ(T ⊗ Z) − val(Z; y).

- (a) Assume δ(y) ≤ G (base 2.1) and val(Z; y) ≤ reg_ℓ(Z) for every equality product Z. Then for every nonzero T:
  - soft_ℓ(T), reg_ℓ(T) and smoothed_ℓ(T) are finite;
  - smoothed_ℓ(T) ≤ val(T; y) if T is integral;
  - smoothed_ℓ(ℓT) = smoothed_ℓ(T) − 1;
  - T ↦ smoothed_ℓ(T) is a leg valuation on V (base 7.1) with w = G and w_S = δ(y|_S).

Route, as filed:
- Lower bounds by −ν, where ν is the least ℓ-adic valuation of a value of T. Integer restrictions map decompositions to decompositions without raising values (base 2.3).
- Upper bounds from one-term decompositions and Z = 1.
- The shift law: divide every term of a decomposition of ℓ^n·T^⊗n by ℓ^n.
- The leg-valuation laws are the source's (T3).

Locator: PV/SInfIntegral.lean, PV/VleftIdentityLeRfl2.lean, PV/VleftIdentityLeRfl.lean.

*Needs:* base 1.1, 2.1, 2.3, 7.1; Mathlib `padicNorm`, `Nat.Prime`.

Status: T1, except the leg-valuation laws (T3).

### T20. The product-formula inequality

For a tensor T on legs V, a finite nonempty set B and k : B → ℝ², the *copy of T over B* is the tensor on legs V × B in which leg (v, b) has alphabet X_v. Its value is T(x) when every copy of each leg v carries x_v, and 0 otherwise.

A flat G′ *spreads* (T; y) at rate c if G′(T; y) + c·W(k) ≤ G′(copy of T over B; (v, b) ↦ y_v + k_b) for every such B and k. Spr(T, y, f₀, c) says that every flat G′ with G′(T; y) ≥ f₀ spreads (T; y) at rate c.

- (a) Let (K, F) be a Liouville flat certificate (base 6.2). Let T be a nonzero integral tensor on V with labels y, t ∈ V, and A a set of letters of t containing every letter that t carries at a nonzero value of T. Let ε₀ > 0, j ≥ 0, h ∈ ℝ and G > 0 with W(y) ≤ G. Assume:
  - Spr(T, y, F(T; y) − ε₀, log card A − j);
  - Σ_(x : x_t = a) abs(T(x)) ≤ e^h for every letter a of t.

  Then for every finite set S of primes, Σ_(ℓ ∈ S) log ℓ·(F(T; y) − smoothed_ℓ(T)) ≤ h + j, with smoothed values for F at parameter G.
- (b) For a Liouville flat certificate (K, F), V nonempty, a prime ℓ and G > 0 with W(y) ≤ G: F(Z; y) ≤ reg_ℓ(Z) for every equality product Z on V. So T19(a) applies to F, whose shared bit is W (base 4.3).

Route, as filed:
- (a) Choose near-optimal equality products Z_ℓ and merge them.
- Pass to an equivalent tensor of causal ℓ¹ height h that spreads at the given rate.
- Bound the defects by the key lemma: by contradiction, using near-minimality (base 6.3), tile tensors, compactness (base 6.3(a)) and the Liouville clause (base 6.2(v)), with S-adic approximations (base 6.1) built from the U_ℓ.
- (b) Apply steps 2–4 of (a) to the one-letter tensor with S = {ℓ}.

Locator: PV/VleftIdentityLeRfl.lean, PV/PosNode.lean, PV/LogBound.lean, PV/OrdPsum.lean, PV/LogCard.lean, PV/DetGtFromBlocks.lean; CH/EquivPermRangeChainData.lean.

*Needs:* base 3.1–3.2, 4.3, 6.1–6.3, 8.4(b); T19.

Status: (a) T2 with the T3 parts of G10; (b) T3.

### T21. A sandwich theorem

Let M be a commutative monoid, L a finite set, w_ℓ > 0 (ℓ ∈ L), and B a submonoid of M × ℝ. Let q_ℓ : M → ℝ be subadditive with q_ℓ(a + a) = 2q_ℓ(a). Write a ≤_(ℓ, c) b if q_ℓ(a + u) ≤ q_ℓ(b + u) + c for all u ∈ M. Assume:
- every (x, t) ∈ B has t ≤ Σ_ℓ w_ℓ·q_ℓ(x);
- for every a ∈ M there are d ∈ M and r ∈ ℝ with (d, (Σ_ℓ w_ℓ)·r) ∈ B, q_ℓ(d) ≤ r and d ≤_(ℓ, 0) a for every ℓ.

Then there are additive Δ_ℓ : M → ℝ with two properties:
- a ≤_(ℓ, c) b implies Δ_ℓ(a) ≤ Δ_ℓ(b) + c, for all a, b and c;
- every (x, t) ∈ B has t ≤ Σ_ℓ w_ℓ·Δ_ℓ(x).

Locator: UL/AddSubmonoid.lean (the statement, and the separation on L → GrothendieckAddGroup M), UL/GrothendieckAddGroupAddSubmonoid.lean (the relation ≤_(ℓ, c) and its calculus).

*Needs:* Mathlib `AddCommMonoid`, `AddMonoidHom`; for G8, `Algebra.GrothendieckAddGroup` and `exists_extension_of_le_sublinear`.

Checks, as filed (verified here):
- On M = ℕ every such q is linear, so Δ_ℓ = q_ℓ.
- For M = ℕ², one ℓ of weight 1, q(a) = max(a₁, a₂), and B generated by ((1, 0), 1/2) and ((0, 1), 1/2): the hypotheses hold with d = 0 and r = 0, and q is not additive. Δ(a) = (a₁ + a₂)/2 is the only additive function with the two properties: B gives Δ(1, 0), Δ(0, 1) ≥ 1/2, and (1, 1) ≤_(ℓ, 1) 0 gives Δ(1, 1) ≤ 1.

Status: T3 as filed; G8 proposes a route.

### T22. Prime functionals and a binary Gaussian model

- (a) Let (K, F) be a Liouville flat certificate and (M, Θ) a realisation of F (T18; F is positively homogeneous because it lies in K, base 6.2(ii)). Then there are column functionals Δ = (Δ_ℓ)_(ℓ ∈ ℕ) with PD(nonnegative filtrations, icr_Θ, Δ) (EPGM 8.4).
- (b) *Theorem.* For (K, F), (M, Θ) and Δ as in (a), the triple (M, Θ, Δ) is a binary model in the sense of EPGM2 3.1:
  - M is a mass-one system over ℚ;
  - Θ maps paths on the binary alphabet to L² filtrations of M;
  - Δ is a family of column functionals;
  - (move), (normal), (add), (prod) and (prime defect) hold for nonnegative filtrations.

  Consequently every Liouville flat certificate gives a binary model.
- (c) A binary model exists.

Route of (a), as filed (steps 1–2 are not sections, G7):
- Fix finite I, a finite set E of positive reals and a finite set P of primes. Tests are the column systems admissible for "nonnegative filtration on I jumping only at E".
- *Step 1.* Define the finite-test functionals q_ℓ from smoothed values (T19) of F at y_(j,L) (T17(d)), with G = W(y_(j,L)). The hypotheses of T19 hold by base 4.3 and T20(b). Take a limit along an ultrafilter finer than the filter of T18. Prove the laws of q_ℓ, including q_ℓ ≤ icr_Θ from T19(a) and (link).
- *Step 2.* Prove star on tests from T20(a) and (link).
- *Step 3.* Apply T21 on the monoid of tests up to bijections, under ⊕, with weights log ℓ. Here icr_Θ is additive on tests (EPGM 9.6).
- *Step 4.* Take an ultralimit over (I, E, P).

Route of (b): the fields are those of a realisation together with Δ. Route of (c): (b) with base 6.5 (G4).

Comparison, as filed: the prime-defect axioms have the shape of the product formula of AP 12.1. No statement relates the two.

Locator: UL/ExistsPrimeFunctionalsOfFlatRealization.lean (statement of (a); its composite with T18 gives (b)), UL/ExistsUltrafilterMatrix.lean, UL/FlatIdentity.lean, UL/Matrix.lean, UL/UltrafilterFlat.lean, UL/ExistsLogLogPos.lean, UL/Below.lean, UL/SValid.lean, UL/MonoHs.lean; PV/InlInrIdentity.lean; GGE/Diophantine/BinaryGaussianModel.lean (existence, through the source's own certificate).

*Needs:* base 4.3, 6.2, 6.5, 7.1–7.2; T17(d), T18–T21; EPGM 8.2, 8.4, 9.6, 10.3; EPGM2 3.1.

Status: (a) T3; (b) T1 given (a) and T18; (c) T1 given (b) and base 6.5.

## Suppliers

This roadmap is not in the merge order. It goes after its base, which is not yet in the merge order either, and after its last listed supplier, EntropyProfilesAndGaussianModelsPartII (merge order 502).

- **GaussianModelsFromPlanarPrices** (the base; board design #37655 submitted, on board branch `chris-x24/DESIGN-GaussianModelsFromPlanarPrices`; review #37822 submitted; not in the merge order). Sections used: Conventions, 1.1, 2.1, 2.3, 3.1–3.3, 4.3, 6.1–6.3, 6.5, 7.1–7.4, 8.1–8.6, 9.1–9.5 (table above).
- **ContinuousRankLatticesAndFiltrations** (merge order 6; roadmap pull request #6941): 1.1–1.3, 3.1, 4.1–4.3, 9.4, 10.1–10.3, 12.3, 13.3.
- **RealisationOfMatrixRankFunctionals** (merge order 8; roadmap pull request #7014): 4.1–4.2, 7.1–7.6, 8.1–8.3.
- **ContinuousRankLatticesAndFiltrationsPartII** (merge order 500; roadmap pull request #7002): 4.1–4.3, 7.1–7.3.
- **EntropyProfilesAndGaussianModels** (merge order 501; roadmap pull request #7099): 1.1, 1.2, 2.1, 4.1–4.3, 5.3, 5.4, 5.6, 8.1–8.5, 9.1, 9.2, 9.6, 10.1, 10.3.
- **EntropyProfilesAndGaussianModelsPartII** (merge order 502; roadmap pull request #7129): 3.1, the definitions of seed and binary models. 4.3 is the reason for G2.
- **Comparison only:** ArithmeticTensorPrices (merge order 498; on main) 12.1; ArithmeticTensorPricesPartII (merge order 499; roadmap pull request #6991) 2.2. P2 9.2(b) is reached only through base 6.5.
- **Not used:** RealisationOfMatrixRankFunctionalsPartII (merge order 503) and LatticeSystemsWithRealScalingAndPlaces. Closed systems are not needed: realisations here are those of RMRF 8.3.
- **Mathlib:**
  - filters: `Ultrafilter`, `Filter.hyperfilter`, `Nat.hyperfilter_le_atTop`, `Filter.curry`;
  - Gaussian laws: `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.multivariateGaussian`, `ProbabilityTheory.mgf_gaussianReal`, `MeasureTheory.Measure.ext_of_complexMGF_eq`, `ProbabilityTheory.eqOn_complexMGF_of_mgf`;
  - integration: the Bochner integral and `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`;
  - arithmetic: `padicNorm`, `Nat.Prime`;
  - for T21: `AddCommMonoid`, `Algebra.GrothendieckAddGroup`, `exists_extension_of_le_sublinear`.
- **Tau Ceti:** none directly. Through the base, `TauCeti.CoordTensor`.

## Consumers

The consumers cite the filed numbers. The design's table must cover each number listed here.

- **ArithmeticGaussianGeometriesPartII** (#37072), §8. It cites §22 (Needs), §22(a) at status T3, §22(b) as T1 given (a) and §18, and §22(c) for "an arithmetic Gaussian geometry exists".
- **RankDimensionComparisonAndPrimeVanishingPartIII** (#37240). It cites §22 and §22(c) as one of three existence inputs, and lists §22 in its status table with "(a) T3; (b) T1 given (a) and §18 there (T2); (c) T1 given (b) and GaussianModelsFromPlanarPrices §6".
- **FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry** (#37662). It cites §22(c) in its §6 and in its Status lines.
- **Status change for these consumers.** Under G4, §22(c) is T1 given §22(b) and base 6.5, and base 6.5 is T1 given P2 9.2(b). The statements are unchanged.
- **Indirectly**, through ArithmeticGaussianGeometriesPartII and the existence chain of EntropyProfilesAndGaussianModelsPartII (4.3, 9.5, 11.4, 11.5), which takes a binary model as hypothesis. This covers the other targets of the family: ArithmeticGaussianGeometries #37071, ArakelovDegreesOnArithmeticGaussianGeometries #37110/#37111, HeightsOfFilteredBinaryForms #37138/#37139, PrimePowerFiltrationSystems #37161/#37162, the FrobeniusPrimeSumBounds parts II–III #37663/#37664 and the targets built on them. They do not cite this target (report).
- **Could not cite it**, because they come earlier in the merge order: EntropyProfilesAndGaussianModelsPartII, whose existence chain becomes unconditional through T22(c). Its README names this roadmap only as a plan (but see Risks, on the depcheck).

## Sources

- **AAC26.** The readable edition of the Alpöge–Anonymous–Claude Lean proofs: GitHub repository AndrewVSutherland/alpoge-anon-claude, folder projects/11-abc-roth-subspace-class-groups/src/, at commit 91ea0fd. This was still the head of the repository on 2026-12-18.
  - Licence: Apache-2.0. The NOTICE names Levent Alpöge for the original release and Andrew V. Sutherland for the edition.
  - Licence class author-page: the edition author's own repository.
  - Recorded in sources.toml under the family's key AAC26, which is also the key in the base and the sibling roadmaps. The fetched file is FE/Local.lean.
  - All 53 files the filed text cites exist at that commit (tree listing). All 53 were read through the sources service at that commit, 52 as raw files. PT/CardElim.lean was read as its github.com page, because the raw file was refused as an unrecognised file type. None contains sorry or an axiom.
  - The files are listed at each target above.
  - AAC26 is cited for definitions, statements over ℚ and proof routes. It is machine-written and unrefereed, and its identifiers are not reused as names (Risks).
- **No classical source is needed.** Ultrafilters, Gaussian laws, moment generating functions, dominated convergence and Hahn–Banach come from Mathlib. Everything else comes from the base and the supplier roadmaps, which cite their own sources.
- **Optional reference, not cited.** A classical sandwich theorem for commutative semigroups (R. Kaufman, *Interpolation of additive functionals*, Studia Mathematica 27 (1966)) was looked for as background to T21. The sources service found no legal copy, so it is not cited, its content is not described, and it is not requested: T21 needs it neither for its statement nor for the route of G8.
- **Nothing was requested.** No text the roadmap needs is missing.

## Risks

- **The realisation and the binary model rest on many T3 parts.** These are T14 (five parts), T15 (two), T16 (seven), T17(d), the leg-valuation laws of T19, T20 ((b) and four parts of (a)), T21 and T22(a).
  - T18, T22 and, through T22(c), the three consumers and the whole existence chain of the family rest on them.
  - The proofs pointed to are AAC26's: machine-written and unrefereed. The repository's README reports independent checking.
  - The design names the difficulty of each part and outlines what it can.
  - *Mitigations:* T21 has a likely route from Mathlib (G8). The steps of T13 that are pure measure theory (moment generating functions determine the law) are in Mathlib.
- **Comparisons named in routes but not located (G6).** The hull comparison of path families with product families, the base-leg comparison, and the counting, kill and mass bounds for tilted families are not stated in the filing or the base. None of them was found among the files the filing cites. The design must find their files in AAC26 before citing them. If they are stated, they are own sections here.
- **The base is under review.** The base design (#37655) has a submitted review (#37822), and its numbers may move in a FIX round. The filed→base table above is from the submitted design. The design re-checks every base number against the accepted base README, which also fixes the base's Lean carriers (labelled tensors, flats, leg valuations, planar families). The PKG job here must restate those carriers with identical bodies.
- **Unmerged suppliers.** CRL (#6941), RMRF (#7014), CRL2 (#7002), EPGM (#7099) and EPGM2 (#7129) are open pull requests. The design re-checks their numbers with `roadmaps overlaps` and the heads.
- **A false dependency cycle in depcheck, caused by another README.** Line 1210 of the EntropyProfilesAndGaussianModelsPartII README at #7129 is the Scope bullet "the existence of a binary model, which neither this roadmap nor its suppliers construct, and which is planned for GaussianModelsFromPlanarPricesPartII".
  - The worker's dependency graph reads it as a supplier statement and builds an edge EPGM2 → this roadmap. This was tested with `depgraph.supplier_edges` on that README: the edge comes from line 1210. The base design README gives no such edge.
  - Once this roadmap cites EPGM2 3.1, depcheck will report a CYCLE.
  - The fix is in EPGM2's pull request: drop "suppliers" from that line, or list this roadmap as a bullet under its "Downstream consumers". Nothing in this roadmap's folder can clear it. The design and PKG jobs should raise it early (in a review of #7129) rather than answer a repair round.
- **Units and normalisations.** smoothed_ℓ subtracts ℓ-adic exponents m_j as plain numbers, while values are in nats. T20(a) weights the defects by log ℓ, as PD in EPGM 8.4 does. The design checks that the Δ_ℓ produced in T22(a) are on the scale EPGM 8.4 asks for.
- **Size.** Ten filed sections; T14 and T16 are each several sections' worth. The design will split them (for T16: dominations and enlargements; existence (a); independence (b)), keeping the filed→design table.
- **Lean statability.**
  - Statable with Mathlib alone: T21 and T17(b).
  - Statable over the restated RMRF and CRL carriers: T13(a).
  - T18 and T22(c) need the base's flats and leg valuations, and EPGM2's binary models (`Alphabet.IsSeedModel` in its package), restated with identical bodies.
  - The base has no package yet, so its Lean carriers are not fixed.
- **AAC26 identifiers.** They must not be reused as names. Examples: FlatMassMoveMoveData, HasBinaryGaussianModel, LiouvilleFlatCertificate, PrimeDefectAxioms, integratedColumnRank, ValuationSubmonoidCondition, PadicNormCondition, SInfData, sInfLog, expMax, gaussianRealReal_2, UniformDyadicSample, PartitionPath, FilteredColumnSystem, columnSpan, IndependentRanksMultiply, HasGaussianChainLaw. The filed licence paragraph promises this, and the sibling packages follow the rule.
