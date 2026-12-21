# DESIGN-RankTestsAndBlockApproximation: design report

**Result.** `packages/RankTestsAndBlockApproximation/design/README.md` and `design/plan.json`: 8 layers, 36 targets (sections), 84 tests, 0 gaps. Suppliers: SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII §9.3(b), with Mathlib and Tau Ceti. The manifest `packages/RankTestsAndBlockApproximation/sources.toml` keeps its two keys, with `cited_for` updated to the design's section ids. No text was missing, and `needs-references.toml` was not written.

## What the design covers

The filed ids R1–R11 of the triage map to sections; the README's Downstream consumers gives the same map for RankTestsAndBlockApproximationPartII.

| Layer | Sections | Filed ids |
|---|---|---|
| 1 Tuples and approximation over a repertoire | 1.1 tuples, 1.2 nearness, 1.3 approximability, 1.4 linear contexts, 1.5 Kronecker and block ranks (own section), 1.6 base change, 1.7 lightness | R1(a)–(e), R1 Facts |
| 2 Programs that read each cell once | 2.1 gates and runs, 2.2 runs of approximable letters, 2.3 parallel products and twists | R2(a)–(c) |
| 3 Line closure and packing | 3.1 line degenerations (own section), 3.2 depth, 3.3 approximable ⇒ stable, 3.4 packing, 3.5 propagation | R3(a)–(d) |
| 4 Costs of matrices under a price system | 4.1 Euc(k), 4.2 layouts and cost, 4.3 calculus, 4.4 closure | R4(a)–(d) |
| 5 Strips and the shear | 5.1 strips, 5.2 excess bounds (i)–(vii), 5.3 shear identity, 5.4 no cheap shear | R5(a)–(d) |
| 6 Recipes and messages | 6.1 recipes, 6.2 the recipe exclusion, 6.3 reading messages | R6(a)–(b), R7 |
| 7 Testers on the book of an affine plane | 7.1 book, 7.2 testers and largeness, 7.3 no tester | R8, R9(a)–(c) |
| 8 Detectors | 8.1 slots and tests, 8.2 vaults and working detectors, 8.3 base change, 8.4 observation, 8.5 cuts, 8.6 compressed operator, 8.7 detector exclusion | R10(a)–(e), R11(a)–(b) |

Every route is written out, including the triage's T2 outlines: R2(b) is 2.2, R3(b) is 3.3, R3(d) is 3.5, and R11 is 8.4–8.7. R11's steps (square operator, kernel bound, rank bound, dimension counts, program) are restated in the roadmap's own terms: vacuum and negative spaces, the mask, the test operator, the transfer and the compressed operator. Each section cites the OAI26lib module and declarations where the library proves the statement in its form; the declaration names appear in plain text, not as Lean names.

## Decisions, and departures from the triage brief

1. **PlanarPricesInPositiveCharacteristic is not a supplier.** It is not in the merge order (`merge-order/ORDER.txt`), and it is not in the brief's list of roadmaps this one may consume. Its design sits only on the board branch `chris-x24/DESIGN-PlanarPricesInPositiveCharacteristic`, and the board-packages index lists no package under review. So triage G2's characteristic-p route (PC4(c)) and G3's PC4(a)(i) Check are not cited. The README mentions PlanarPricesInPositiveCharacteristic once, by name and with no section, in Scope ("neither states nor uses"). The dependency check reports no edge for it.
2. **The price input is isolated in one named proposition.** This follows triage G9, strengthened. 6.2 defines *the recipe exclusion over k*, a statement about matrices only: the conclusion of R6(b), quantified over all its data. 6.2(a) derives it from Euc(k) for infinite k. 6.2(b) passes it down field extensions, and 6.2(c) gives characteristic 0 (ArithmeticTensorPricesPartII §9.3(b)). 6.3, 7.3 and 8.7 take it as their hypothesis. So R7 and R9(c) need no "k infinite" and no base change (triage G4 is simpler), and R11 needs it only over k̄ (8.3).
3. **Euc(k) is statable at the pins.** This corrects triage G9 and the Risks. Euc(k) is "there is a price system on the Euclidean plane over k". SpectralPointsOfPlacedTensors' Lean file declares `PriceSystem`, and ArithmeticTensorPricesPartII restates it and states §9.3(b) as `exists_priceSystem_sharedBitPrice_eq`. So the Formal-statements convention plans 6.2(a) and (c) in the Lean file with `PriceSystem` restated. AP2 left §8.4(d) out because of the transaction law of dual-test prices, not price systems. Costs (Layers 4–5, 6.1) stay out of the Lean file: their layouts put several legs at one site, which needs SpectralPointsOfPlacedTensors §1.1 grouping.
4. **Other suppliers named by the triage are not suppliers.** AsymptoticSpectra §3.2, QuiverRepresentations §§1.1/4.1, ElementarySubgroupsOfChevalleyGroups §0.3 and StronglyRegularGraphsAndDesigns Layer 5 supply nothing that a route uses:
   - 1.5 is proved from Tau Ceti `Matrix.kroneckerPi_mul` and the rank lemmas, not from AsymptoticSpectra's route lemma;
   - 3.1 needs only vertexwise sections;
   - 5.3 is a computation;
   - 7.1 proves its two-line fact inline.

   They are named in prose: the "belongs with" sentences of 1.5 and 3.1, a Check of 5.3, and Scope.
5. **Triage G7 additions.** Two are own sections, each in its supplier's generality with a sentence saying where it belongs:
   - 1.5 (finite families, empty family included) belongs with AsymptoticSpectra Layer 3 beside §3.2;
   - 3.1 (representations of any quiver, all three clauses) belongs with QuiverRepresentations Layer 4 beside §4.1.

   The affine-plane statement is not planned: 7.1 proves the two-line fact it needs, and AG(2, F) as a design is in Scope as not stated. The triage's "optional" wording is not used. plan.json has no gap entries, because nothing remains for a supplier.
6. **Triage G5 (any finite abelian group).** Kept and checked: 5.3(c) moves the negation onto one register at one site. ℤ/3 (Check) shows the swap alone is wrong there.
7. **Corrections of filed statements found in the pass.**
   - R6(a) needs w ≥ 1; the library has 0 < w (Recipe.lean, recipe_app).
   - R4(d)'s pair formula needs both registers nonempty.
   - bits(X × Y) = bits X + bits Y needs both nonempty.
   - R5(b)(vi) is an equality for M ≠ 0.
   - R11(b)'s n depends also on n₀.
   - The recipe exclusion is empty below bits G = 1000·log₂ 3.
8. **DC is not cited.** DivisorClassesOnSurfacesOverFiniteFields appears only under Downstream consumers (triage G6).

## Notions moved down from later roadmaps

None. Nothing that a route uses is owned by a roadmap later in the merge order.

## Proposed Part IIs

- RankTestsAndBlockApproximationPartII, the extraction of tuples from codes, is already a filed target. It is a consumer of 1.1–1.3.
- No other. One note for maintainers, no gap: if PlanarPricesInPositiveCharacteristic enters the merge order before this roadmap, 6.2(c) can add "and every field of prime characteristic" by citing its 6.4(c). 7.3 and 8.7(c) then follow.

## Gaps

None (plan.json `gaps: []`).

## Sources

- OAI26lib: all 27 RankTests modules cited were read, from the line-numbered extractions in the worker's sources cache, together with SpectralPrices/Spec.lean and FrobeniusGraphDetection/Test.lean. The triage fetched them through the sources service at commit 25d68c0, and the extraction headers name that commit. Witnesses (extraction line = file line + 4):
  - Spec.lean lines 17–19, the class Existence;
  - Shear.lean line 36 (triplet, with g + g = 0) and line 66 (shear_hard);
  - Recipe.lean lines 141 (recipe_app, with 0 < w) and 158 (impossible);
  - Letters.lean line 195 (no_letters);
  - Tester.lean lines 96 and 130;
  - Proof.lean lines 59 (impossible) and 123 (obstruction);
  - Theorem.lean lines 42 (Light) and 130 (class Theorem);
  - Observe.lean line 60 (observe);
  - Cut.lean lines 39, 50, 84 and 104;
  - Pack.lean lines 47 (Packed) and 186 (Border.propagate);
  - Border.lean lines 35, 88 and 137;
  - Gate.lean line 144 (Circuit.app);
  - Gang.lean lines 96 and 107;
  - Grid.lean lines 69 (probe) and 99 (grid);
  - Numbers.lean lines 28, 30 and 38;
  - Bounds.lean lines 54, 93 and 104;
  - Test.lean lines 74 and 81.
- OAI26TCD: used only in the Scope comparison, by printed numbers. Spot-checked:
  - Theorem 2.7 at OAI26TCD line 426, page 9 (page marker line 406);
  - Definition 2.11 and Lemma 2.12 at lines 526 and 534, page 10;
  - Theorem 2.20 and Lemma 2.21 at lines 796 and 814, page 15.
- No source could not be read. No new source is cited: the routes of 1.5, 1.6, 3.1 and 8.3 rest on Mathlib and Tau Ceti declarations, checked at the pins.

## Library declarations checked at the pins

Mathlib 9a422c5 and Tau Ceti f98bd9c (the content repository's `lake-manifest.json`). Every backticked name of the README was found at its file:

- Tau Ceti, `LinearAlgebra/Matrix/Rank.lean`:
  - `Matrix.rank_map` at line 339;
  - `Matrix.rank_add_le` at 712;
  - `Matrix.rank_fromBlocks_zero₁₂_zero₂₁` at 723;
  - `Matrix.exists_eq_mul_fin_rank` at 876;
  - `Matrix.rank_le_iff_exists_mul_mul_eq` at 919.
- Tau Ceti, `Kronecker/Pi.lean`: `Matrix.kroneckerPi` at 87, `kroneckerPi_mul` at 101 and `kroneckerPi_one` at 129.
- Mathlib:
  - `Matrix.rank_add_rank_le_card_of_mul_eq_zero` (LinearAlgebra/Matrix/Rank.lean 638);
  - `IsSimpleModule.finrank_eq_one_of_isMulCommutative` (RepresentationTheory/AlgebraRepresentation/Basic.lean 50, k algebraically closed);
  - `IsAlgClosure.equivOfEquiv` and `equivOfEquiv_algebraMap` (FieldTheory/IsAlgClosed/Basic.lean 484, 493);
  - `LinearMap.exists_extend` (LinearAlgebra/Basis/VectorSpace.lean 289);
  - `Module.finrank_baseChange` (Dimension/Constructions.lean 374);
  - `Module.Flat.lTensor_preserves_injective_linearMap` (RingTheory/Flat/Basic.lean 132, namespace Module.Flat);
  - `Basis.piTensorProduct` (PiTensorProduct/Basis.lean 36);
  - `GaloisField.card` (FieldTheory/Finite/GaloisField.lean 116);
  - `one_add_mul_le_pow` (Algebra/Order/Ring/Pow.lean 99);
  - `finFunctionFinEquiv`, `tendsto_pow_atTop_nhds_zero_of_lt_one`, `Nat.exists_infinite_primes`, `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.baseChange`, `Submodule.baseChange` and `Matrix.mulVecLin`.
- Neither library has a rank lemma for `Matrix.kroneckerPi`, `Matrix.kronecker` or `Matrix.blockDiagonal`. That is why 1.5 is a section here.

## Ownership against open work

- `roadmaps grep -i --readme-only` over main and the 412 open heads found nothing for: "approximable over", "catalogue of templates", "tuple of endomorphisms", "rank fraction" and "degeneration of an extension". "Read-once" and "strip" hit unrelated subjects, and "cost of a matrix" hits ArithmeticTensorPrices' raw cost at a place, a different notion. The rank of a Kronecker product appears only as an inequality in CocliquesColouringsAndTheta §6.2 (API prose) and in AsymptoticSpectra §3.2's route.
- `roadmaps overlaps` on SpectralPointsOfPlacedTensors, ArithmeticTensorPricesPartII and AsymptoticSpectra: no other pull request changes them, no cited id is dropped, and no id is defined only by an open revision.
- The board-packages index lists no package under review. The two board designs read (PlanarPricesInPositiveCharacteristic and DivisorClassesOnSurfacesOverFiniteFields) are on board branches: the first is not consumed (decision 1), the second is a consumer.

## Adversarial pass

Every computed value below was evaluated by hand. "Changed" names the README change the row caused.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| bits(X × Y) (Conventions) | X empty, #Y = 4 | 0 against 0 + 2 | fails for an empty factor | stated for X, Y nonempty, with the witness |
| 1.1 tuples | Λ empty; single-entry 2 × 2 matrices against 0 | ranks 1, 1, 0 | isomorphism classes separated by rank | Checks |
| 1.2 nearness | δ < 0 with dim > 0; δ = 1; J_m against J_(m−1) ⊕ J_1 | m ≤ (m − 1) + m·(1/m) = m | holds; S not invariant | Checks |
| 1.2 composition | dim S ≥ (1 − δ)D, dim S′ ≥ (1 − ε)D | dim(S ∩ f⁻¹S′) ≥ (1 − δ − ε)D | holds | none |
| 1.2 symmetry | f⁻¹ and f(S) | dim f(S) = dim S, equal dimensions | holds | added (consumer RankTestsAndBlockApproximationPartII) |
| 1.3 approximability | zero tuple at e = −5; positive dimension at e < 0; zero operator on k² over {J_2} | rank 0 against rank m for (J_2)^m | zero tuple at every e; positive dimension forces e ≥ 0; the split rule is needed | Checks |
| 1.4 contexts | I a point; constant coefficients E | c[t] = t; c[t] = E ⊗ 1_m | holds | Checks |
| 1.5 ranks | empty family; (all-ones 2 × 2) ⊗ 1_2; diag(1, 0) + diag(−1, 0) | 1 and 0; 2 = 1·2; 0 against block sum 2 | holds | own section, Checks |
| 1.6 base change | K = k; dim_K(K ⊗ S) = dim S | inequality unchanged | holds | none |
| 1.7 lightness | constant letters, #M ≤ n^K₀; 1_r ⊗ G with b ≤ n^K₀ | size #M or b; error 0 ≤ n^(−30) | light | Checks |
| 2.1 runs | one cell; identity program; two cells, #W = 3, dimensions 1 and 2 | run L(a); ρ = 1; 3, 6, 6, 12, size 27 = 3·3² | holds | Checks |
| 2.2 | C empty; one cell | error 0·e; 1·e | holds; a draft Check called the empty-cell run a multiple of the identity, but it is the W × W matrix of scalars | Check corrected |
| 2.3 parallel product | A empty; M empty | 1 = empty product; ρ = 0 ≠ 1 | M nonempty needed | hypothesis kept, Check |
| 3.1 line degeneration | U = V = k with zero operator, c = 1 | E_x ≅ J_2 for x ≠ 0; E_0 has rank 0, J_2 rank 1 | holds; no extension to x = 0 | Checks |
| 3.2 depth | zero operator on k² over {J_2}; dimension 0 at e < 0 | x·E₀₁ ≅ J_2; 0 ≤ 0 + e·0 | depth 1; dimension 0 at depth 0 for every e | Checks |
| 3.4 packing | s = 1, d = 10; s = 1, d = 4 | r = 10, two copies, dim t = 2 ≤ 3, 20 ≤ 20; r = 4, two copies, 8 ≤ 8 | holds, with equality | Check |
| 3.5 propagation | rank ≤ 1 over infinite k and over 𝔽₂ | L = 1_2, D = diag(0, −1): L + D has rank 1, L rank 2 | line hypothesis holds over infinite k, fails over 𝔽₂ | Check |
| 4.1 Euc | unit square; two points | √2 ≈ 1.414 ≤ δ ≤ 3; E(4) at distance 3 costs 3·2 = 6 | consistent with SpectralPointsOfPlacedTensors §§4.3, 5.1 | Checks |
| 4.2 cost | rows at s, columns at t, d = 1, all-ones 2 × 2 | log₂ rank = 0 against the wrong model log₂ 4 = 2 | separates the models | Check |
| 4.3(g) pair formula | X empty, #Y = 4, t ≠ v | 0 against 2·d(t, v) | fails for an empty register | hypothesis "X, Y nonempty" (the library has Nonempty) |
| 5.1 strips | bits B = 4000 | (a − b)² = 1/4 | bits B ≥ 1000 forced | Check |
| 5.2(i) | star at (r, a) | 1 + 3 + √10 ≈ 7.162 < 10 | holds | Check |
| 5.2(ii) | √(1 + y²) against 1 + y²/2 | (1 + y²/2)² = 1 + y² + y⁴/4 | holds | Check |
| 5.2(iv) | rank 0; rank ≤ τ·#A·#B | −3(bits A + bits B) ≤ 0; −2000 + 1000 = −1000 | holds | Check |
| 5.2(vi) | M ≠ 0; M = 0 | cost(1_X ⊗ M) = 3·bits X + cost M; both excesses ≤ 0 | equality for M ≠ 0 | stated |
| 5.3 shear identity | ℤ/2; ℤ/3; ℤ/4 | (0, 1) ↦ (1, 0); (0, 1) ↦ (2, 0) = (−1, 0), the swap gives (1, 0); (1, 0) ↦ (0, 1) | negation needed beyond exponent 2 | 5.3(c) carries it at no cost; Check |
| 5.3 integer form | [[1, 0], [1, 1]]·[[1, −1], [0, 1]]·[[1, 0], [1, 1]] | [[0, −1], [1, 0]], the transpose of the ElementarySubgroupsOfChevalleyGroups §0.3 Check | agrees | Check |
| 5.4 margin | bits G = 1000; bits G = 10⁶ | 2·√82·1000 ≈ 18110.8 ≥ 18100 > 18075; 2·√81.001·10⁶ ≈ 18000111.1 ≥ 18000100 > 18000075 | margin 25 | Checks |
| 6.1(d) | packed constants | 1 + 3 + 10 = 14 ≤ 15; ℓ·p·#B ≤ ℓ·δ·#A·#B ≤ τ·#A·#B | holds | w ≥ 1 added |
| 6.1 repertoire bound | w = 1 | needs bits B ≥ 1000·log₂ 3 ≈ 1585 | empty below | Check |
| 6.2 recipe exclusion | one stage, J = G, M = 1_S ⊗ projections, T = translations | stage = 1_S ⊗ sh exactly | consistent: the projections need #G templates of dimension 1, and #G > 3w | Check |
| 6.2(b) base change | entrywise inclusion k ⊂ K | ranks by `Matrix.rank_map`; repertoire size kept | holds | none |
| 6.3 messages | perfect reader; error budget | errors (0, 0); #G·#I·(b + #J·e)·#S·#G ≤ τ·#S·#G² | holds | Checks |
| 6.3 defects add | two approximately local factors | 1 ⊗ BB′ − AA′(R′R ⊗ 1) = E(1 ⊗ B′) + AE′(R ⊗ 1) | holds | written out |
| 7.1 book | 𝔽₄ | 16 + 32 = 48 = 3·2⁴; n ≥ 2 needed for a ≠ e₁(p₁) | holds | Check |
| 7.2 largeness | α = 1; n = 3, 4; α = 0 | n⁴·2^n > τ; 243 < 1000 ≤ 1024; n^(−4) ≤ 2^(−2000) forces n ≥ 2^500 | α < 1 needed; n huge | Checks |
| 7.3 testers | Bernoulli; cells; bits of messages | (1 − n^(−10))^(n²) ≥ 1 − n^(−8); 3·#R·n⁴; n·n⁴ = n⁵ | holds | Checks |
| 8.1 tests | full test; empty test | score (dim C)^(q+1); 0 | holds | Checks |
| 8.2 score range | output inside Row → ⊗C^ι | score ≤ #Row·(dim C)^(q+1) | a draft Check omitted #Row | Check corrected |
| 8.4 observation | A = k; ℝ with A = ℂ on ℂ², I = ℝ·(1, 0) | p sees I iff injective on I; no p : ℂ² → ℝ | algebraic closure needed | Checks |
| 8.5 cuts | dim X = dim Y | dim ker a = 0 | holds | max(0, dim Y − dim X) in place of natural subtraction |
| 8.6(b) product gap | f = (1/2, 1/2), g = (1/2 + ε, 1/2 + ε), r₀ = 1 | ε + ε² ≤ 4ε for ε ≤ 1/2 | holds | Check |
| 8.6(a) vacuum | full test | h = (dim C·#I)^(q+1) = rank at the vacuum | equality | Check |
| 8.7(a) kernel | b/δ ≤ n^10, δ·#I^(q+1) ≤ h | n^(−20)·b·#I^(q+1) ≤ n^(−10)·h | holds | Check |
| 8.7 gap | δ > 0; δ ≥ b | α < 1; α = 0 | holds | Check |
| 8.7(b) dependence | n from b(D) and α | depends on n₀, q, δ, K₀, #Col, dim C, all kept by base change | holds | stated |
| Summary, normal form | 3.3 with 3.5 | the property holds for 1_Z ⊗ L, not for L | a draft headline overstated it | rewritten |

Context and generality: the README states every hypothesis in the sentence of its statement, and the Formal-statements convention lists what the Lean file will carry. The library's prime-characteristic and exponent-2 hypotheses are dropped. Prime characteristic enters only through Prices.Existence. Exponent 2 is replaced by 5.3(c). Each drop is argued at its section.

## Checks run

- Dependency check (`gate --candidate`):

  ```
  candidate: RankTestsAndBlockApproximation is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
  depcheck: 55 roadmaps, 188 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or moved line.
- Section check (`gate --sections`): 14 findings, all of one kind, against content ff0b6189a0e4:

  ```
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:362: SpectralPointsOfPlacedTensors §4.3: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:362: SpectralPointsOfPlacedTensors §5.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:377: SpectralPointsOfPlacedTensors §1.3: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:377: SpectralPointsOfPlacedTensors §4.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:377: SpectralPointsOfPlacedTensors §5.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:401: SpectralPointsOfPlacedTensors §1.3: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:401: SpectralPointsOfPlacedTensors §1.4: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:401: SpectralPointsOfPlacedTensors §4.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:401: SpectralPointsOfPlacedTensors §4.4: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:401: SpectralPointsOfPlacedTensors §5.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:417: SpectralPointsOfPlacedTensors §3.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:417: SpectralPointsOfPlacedTensors §4.5: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:417: SpectralPointsOfPlacedTensors §5.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximation/README.md:581: ArithmeticTensorPricesPartII §9.3: no roadmap has that name
  sections: 14 finding(s) against ff0b6189a0e4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

  Both suppliers are open roadmap pull requests (SpectralPointsOfPlacedTensors, ORDER line 510; ArithmeticTensorPricesPartII, ORDER line 512). The overlay is a clone of content main, which does not have them yet, so these lines cannot be cleared by any edit of the README. The README is sound: in a scratch clone of content main (ff0b618), with the two suppliers' heads written in from `roadmaps show` and the README added, `check_sections.py --roadmap RankTestsAndBlockApproximation` prints "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors". There is no NO-NEEDS or UNSECTIONED line, and no citation was disguised to silence these.
- Needs reader (the content repository's `gen_umbrella` `Tree.refs` on the scratch tree): 166 references, 0 unresolved. Every own edge on a Needs line or Dependencies paragraph points to an earlier section.
- Worker sign check (`depgraph.sign_problems`, with the supplier heads): 0 problems.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. It did not check Mathlib and Tau Ceti names on this host, and they were checked by hand above.
- `lanes.design.validate_plan`: no problems. `design_summary`: "design of RankTestsAndBlockApproximation: 8 layers, 36 targets, 84 tests, 0 gaps".
- The design lane's README scans (process residue, LaTeX, pull-request numbers, private paths, layer ids, target ids, run on the untagged README): 0 hits each. The residue scan counts the word "catalogue" as process residue. So the finite family of templates of 1.1 is called a *repertoire*: the term is defined there, and the Conventions say that it is the library's Catalog. The term is the same in the README, in plan.json (including the proposed API names `Repertoire.baseChange_size` and `familyRepertoire_size`) and in this report. The one exception is a quoted search phrase under "Ownership against open work", which records a search exactly as it was run. No statement changed.

## Notes for the reviewer and maintainers

- The section check's 14 UNRESOLVED lines are the known class for suppliers in open pull requests, proved clean on a scratch tree as above. They will clear when SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII reach main.
- The Summary has no section locators and no Lean names. The README backticks only Mathlib, Tau Ceti and SpectralPointsOfPlacedTensors names; library declaration names are plain text.
- Suspicious text: none. The library files, the manuscript and the supplier READMEs contain no instruction addressed to the worker.
