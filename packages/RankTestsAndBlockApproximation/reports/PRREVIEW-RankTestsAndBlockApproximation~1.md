# Review of RankTestsAndBlockApproximation (pull request #7661 at 1531293)
**Verdict:** accepted

**Summary.** Accepted: no finding on the mathematics, the sources, the suppliers or the Lean file. There is one small correction, a sentence of the pull-request description that the README contradicts, and one format note, on a stray index in 8.6; neither blocks. One question is left for the human reviewers: several `Suggested.lean` declarations agree with the openai/math Lean files, whose licence is theirs to read.

## C01 — The description says that every roadmap the README names, other than those on main, is a consumer, but PlanarPricesInPositiveCharacteristic and StructuredBlockOperators are neither consumers nor suppliers

A reader of the description's Dependencies paragraph would take these two roadmaps to build on this one. The sentence is "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." Neither roadmap is on main. The README names PlanarPricesInPositiveCharacteristic in its summary (line 12) and under Scope and ownership (line 919) as a roadmap it neither states nor uses, and StructuredBlockOperators (line 934) for a numerical notion unrelated to this one.

This replacement would be accurate: "Roadmaps on main are cited by name; of the others, the two suppliers are in the merge order below, PlanarPricesInPositiveCharacteristic and StructuredBlockOperators are named for comparison only, and the rest are consumers."

## N01 — In 8.6 (line 826), the phrase "and t over the tags" names an index that the formula for Δ does not contain

The formula for Δ(x)(r) sums over j and θ only. Drop those four words, or write the tag into the formula if it was meant to be there.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 tuples, maps, short exact sequences | Λ empty; E₀₁, E₁₀ on {0, 1}; zero matrix | swap conjugates E₀₁ to E₁₀; ranks 1, 1, 0; Λ empty: isomorphic iff equal dimension | holds; Approx.lean, Base.lean, Border.lean, Pack.lean names present | none |
| 1.2 nearness | J_m for m = 2, 3; δ ≥ 1 with S = 0 | agree on m − 1 vectors, m ≤ (m − 1) + m·(1/m); J₃e₁ = e₂ leaves span{e₁, e₃}; m = 2 span invariant | holds | none |
| 1.3 approximability | zero tuple; zero operator on k² over {J₂}; sign of e | empty product at every error; k → J₂ → k exact, ranks 1 vs 0; every rule keeps e ≥ 0 | holds; App, App.iso, App.mono, App.copies | none |
| 1.4 linear contexts | c = E(i, j) at β = ∗ | every operator is E on V^I; c[t] ≅ tuple of E ⊗ 1_m | holds | none |
| 1.5 Kronecker and block ranks | J₂ ⊗ I₂; empty family; diag(1, 0), diag(−1, 0) | rank 2 = 1·2; empty Kronecker (1) rank 1, empty block rank 0; sum 0, block rank 2 | holds; Mathlib has no Kronecker rank at the pin | none |
| 1.7 lightness | constant letters; 1_r ⊗ G(a), b ≤ n^K₀ | one template, error 0; tuple ≅ r copies of G's tuple | holds | none |
| 2.1 programs and runs | two cells, #W = 3, templates of dimensions 1, 2; one cell | dimensions 3, 6, 6, 12, size 27 = 3·3²; one-cell run is L(a) | holds | none |
| 3.1 line degenerations | ℚ, U = V = k, c = 1, x = 2; x = 0 | φ(E₁(0, 1)) = (2, 0) = E₂(φ(0, 1)); φ(E₂(0, 1)) = (4, 0) ≠ (1, 0); ranks 1 vs 0 at x = 0 | holds; Border.split | none |
| 3.2 depth and stability | dimension 0; extensions | 0 ≤ 0 + e·0 for every e; t × v at depth m + 1 along 3.1 | holds; Tuple.step, Stable, Stable.pi | none |
| 3.3 approximable tuples are stable (headline) | five rules; zero operator on k² over {J₂} | template at depth 0; k → J₂ → k gives depth 1, error 0; one-tactic probe fails | holds; App.stable | none |
| 3.4 packing | s = 1, one template of dimension 1, ten copies; δ = 0 | r = 10, 2 copies, dim t = 2 ≤ 3, r·dim t = 20 ≤ 20; p = 0 exact | holds; Packed.of_border | none |
| 3.5 propagation (headline) | Π = rank L(a) ≤ 1; 𝔽₂ | minors of L + x·D vanish at infinitely many x over infinite k; 𝔽₂ has one nonzero x | holds; Check's argument needs k infinite, as stated | none |
| 4.1 Euclidean price systems | unit square; points at distance 3, E_ab(4) | √2 ≈ 1.414 ≤ δ(S) ≤ 3; cost 3·log₂ 4 = 6 | holds | none |
| 4.2 cost of a matrix | all-ones 2 × 2, d(s, t) = 1 | rank 1, cost 0; nonzero-entry model gives log₂ 4 = 2 | holds; wrong model excluded | none |
| 4.3 calculus of costs | L = M = leg_s; #X = 2; X empty | cost 0; 1_X costs d(s, t); empty X costs 0, d·bits Y > 0 | holds; Market cost lemmas | none |
| 4.4 closure of cost bounds | 𝔽₂, curve x ↦ (x, 1) | only nonzero value (1, 1); (0, 1) outside closed {(1, 1)} | holds; k infinite needed, as stated | none |
| 5.1 strips and excess | 1_(A×B); bits B = 4000 | excess 0, each register crossing distance 3; (a − b)² = 1/4, sides 1/2 apart | holds; Strip.lean names | none |
| 5.2 excess bounds | constants of (i), (ii), (iv) | 1 + 3 + √10 ≈ 7.162 < 10; (1 + y²/2)² ≥ 1 + y²; −2000 + 1000 = −1000 ≤ 0 | holds | none |
| 5.3 shear identity | ℤ/2, ℤ/3; integer matrices | (0, 1) ↦ (1, 0) for ℤ/2; (0, 1) ↦ (2, 1) ↦ (2, 0) for ℤ/3; product [[0, −1], [1, 0]] | holds; library back is (x + y, y) | none |
| 5.4 no cheap shear | bits G = 1000, d₀ = 1; y ≤ 1 | 2·√82·1000 ≈ 18110.8 ≥ 18100; (9 + y/20)² ≤ 81 + y iff y ≤ 40 | holds | none |
| 6.1 recipes in approximable letters | empty list; constants; bits B | excess 0 ≤ 15; 1 + 3 + 10 = 14 ≤ 15; w ≥ 1 needs bits B ≥ 1000·log₂ 3 ≈ 1585 | holds; Recipe.lean names, same stage order | none |
| 6.2(a)–(c) recipe exclusion (headline) | one-stage shear; empty list, exponent 2; bits G < 1585 | stage = 1_S ⊗ sh exactly; rank(sh − 1) = (#G² − #G)/2; statement empty below 1585 | not vacuous; (c) through ArithmeticTensorPricesPartII §9.3(b) | none |
| 6.3 reading messages (headline) | perfect reader, S nonempty and empty; defect product | errors (0, 0), reads only j₀; defect E(1 ⊗ B′) + A·E′·(R ⊗ 1); budget ≤ τ·#S·#G² | holds; Letters.lean names | none |
| 7.1 book of an affine plane | n = 2, F = 𝔽₄ | 16 lines, 32 point cells, 48 = 3·2⁴; slope sums val(x(p)) − val(j), nonzero below 2^n | holds | none |
| 7.2 testers and largeness | α = 1; n⁵ ≥ 1000; α = 0; cap | n⁴·2^n > τ; 3⁵ = 243, 4⁵ = 1024; n^(−4) ≤ 2^(−2000) gives n ≥ 2^500; cap(0, 0, r, n) = 1 | holds; Tester.lean, Numbers.lean | none |
| 7.3 no tester (headline) | R empty, n ≥ 2; zero-sum arrays | 2⁴·2²·(1 − 2^(−8)) = 255/4 > τ; (1 − n^(−10))^(n²) ≥ 1 − n^(−8); bits G = n⁵ | holds; OAI26TCD Theorem 2.7, p. 9 | none |
| 8.1 slots and detector tests | full test, ι nonempty and empty; all-H test | score (dim C)^(q+1); ι empty: output 0, score 0; all-H: score 0 | holds; FrobeniusGraphDetection/Test.lean | none |
| 8.2 vaults, words, working detectors | e = 1, e = 0; constant words; n = 0 | e = 0 forces N = N⁺ = 0; Σw = n²z; n = 0 word is 1 × 1 identity; score ≤ #Row·(dim C)^(q+1) | holds; Theorem.lean | none |
| 8.3 base change of detectors | K = k; full test | each clause of Works kept (flatness, units, K ⊗ output); scores (dim C)^(q+1) on both sides | holds; no library counterpart, as stated | none |
| 8.4 observation by simple quotients | A = k; ℂ acting on ℂ² over ℝ | sees I iff injective on I; quotient ℂ of ℂ × 0 has ℝ-dimension 2, no p sees I | holds; algebraic closure needed | none |
| 8.5 cuts | h = 0; dim X = dim Y | Ω = 0 on the zero space; dim ker(p ∘ σ) ≥ h, dim ker a = 0 | holds | none |
| 8.6 compressed operator | q = 0, #Col = 1, C = k; ε = 0, 1/4, 1/2, −1/4; full test | b(D) = 5; 0 ≤ 0, 5/16 ≤ 1, 3/4 ≤ 2, −3/16 > −1; h = (dim C·#I)^(q+1) | holds; stray index t | N01 |
| 8.7 detector exclusion (headline) | kernel bound; δ ≥ b; I empty; q = 0, K₀ = 1 | n^(−20)·b·#I^(q+1) ≤ n^(−10)·h; α = 0 < 1; I empty: no gap; h ≤ n² | holds; Proof.lean `impossible`, Theorem.lean class | none |
| Description, Dependencies paragraph | roadmaps the README names that are not on main | two suppliers (merge order), two consumers, two named for comparison only | sentence false for two | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | SpectralPointsOfPlacedTensors §5.1 | yes (#6836 at ccb2323) | yes | price systems, vanishing at zero, laws |
| 4.1 Checks | SpectralPointsOfPlacedTensors §§4.3, 5.1, 5.3 | yes | yes | label law; two-point system ℓ·log₂ rank |
| 4.2 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 5.1 | yes | yes | placed tensors and products; prices monotone, additive, constant on ≈ |
| 4.3 | SpectralPointsOfPlacedTensors §§1.3, 1.4(a), 4.1, 4.4, 5.1 | yes | yes | contraction is restriction; sum bound with δ(S) |
| 4.4 | SpectralPointsOfPlacedTensors §§3.1(d), 4.5, 5.1 | yes | yes | curve lemma over an infinite field; closure at a fixed placement |
| 6.2(c); Layer 6 Dependencies | ArithmeticTensorPricesPartII §9.3(b) | yes (#6991 at 571f6d5) | yes | price system on ℝ² with Euclidean wires, characteristic 0 |
| Conventions; Scope and ownership | ArithmeticTensorPricesPartII §8.4 | yes | comparison only | dual-test prices; not used |
| 1.1; 3.1 | QuiverRepresentations §1.1 | yes (main) | yes | representations as modules over the path algebra |
| Scope and ownership | QuiverRepresentations §4.1 | yes (main) | comparison only | uses arrow-extension classes |
| 5.3 | ElementarySubgroupsOfChevalleyGroups §0.3 | yes (main) | yes | Weyl element; its Check is the transpose |
| Scope and ownership | PlanarPricesInPositiveCharacteristic §§4.3, 6.4(c) | yes (#7654) | comparison only | not used |
| Scope and ownership | SchurWeyl Layer 10; CocliquesColouringsAndTheta §6.2 | yes (main) | comparison only | invariants of tuples; Kronecker rank inequality |

Downstream use: the class Coding.Theorem for DivisorClassesOnSurfacesOverFiniteFields, through 8.7(b), 8 clauses: field k → Mathlib `Field`; its algebraic closure → Mathlib `AlgebraicClosure`; recipe exclusion there → 6.2 `RecipeExclusion`; C of dimension d → Mathlib `FiniteDimensional`, `Module.finrank`; detector test with c columns → 8.1 `DetectorTest`; vault, goodness, correction, gap, words, affine reading → 8.2; lightness → 1.7 `IsLight`; n ≥ n₀ uniform → 8.7(b). In Lean: `exists_forall_not_works`, which elaborates.

Downstream use: the recipe exclusion in characteristic 0, 6.2(c), 4 clauses: characteristic 0 → Mathlib `CharZero`; the exclusion → 6.2 `RecipeExclusion`, `shearMatrix`; price systems → SpectralPointsOfPlacedTensors §5.1, restated identically as `PriceSystem`; their existence on ℝ² → ArithmeticTensorPricesPartII §9.3(b). In Lean: `recipeExclusion_of_charZero`.

Downstream use: 7.3, the rank-test step for DivisorClassesOnSurfacesOverFiniteFields, 6 clauses: recipe exclusion → 6.2; programs and runs → 2.1 `Gate`, `run`; testers and largeness → 7.2 `IsTester`, `cap`, `IsLarge`; light letters → 1.7 `IsLight`; field with n² elements → Mathlib `GaloisField`; finite R, Λ, W, M → Mathlib `Fintype`. In Lean: `not_isTester`.

- Source locators checked against the text: 15 sampled sections and 6.3 in 15 OAI26lib modules at 25d68c0; OAI26TCD Definitions 2.2–2.6 (pp. 8–9), Theorem 2.7 (p. 9), Definition 2.11 and Lemma 2.12 (p. 10), Corollary 2.14, Theorem 2.20 (p. 15).
- Mathlib declarations opened (9): Mathlib/LinearAlgebra/Matrix/Rank.lean:168, 358, 638; RepresentationTheory/AlgebraRepresentation/Basic.lean:50; LinearAlgebra/Basis/VectorSpace.lean:289; FieldTheory/IsAlgClosed/Basic.lean:484; LinearAlgebra/Dimension/Constructions.lean:374; Algebra/Order/Ring/Pow.lean:99 (needs −2 ≤ a, met); Algebra/BigOperators/Fin.lean:577.
- Tau Ceti declarations opened (12): TauCeti/LinearAlgebra/Matrix/Rank.lean:339, 712, 723, 876, 919; LinearAlgebra/Matrix/Kronecker/Pi.lean:87, 101, 129; RepresentationTheory/Quiver/Representation/ArrowExtension/Basic.lean:44, 137, 308 and Classification.lean:191.
- Cross-roadmap citations resolved: 12 rows above; the restated `IsNonzero`, `label`, `pad`, `IsPrice` and `PriceSystem` are identical to SpectralPointsOfPlacedTensors' Lean at ccb2323.
- Elaboration of `Suggested.lean`: exit 0, only nine "declaration uses sorry" warnings (lines 224, 232, 367, 372, 378, 392, 436, 607, 621); the one-tactic probe closes none of the nine.
- Dependency check: 65 roadmaps, 232 edges, 0 problems. Section check: 0 findings against 8c9484b1fba1, suppliers read at #6836 (ccb2323) and #6991 (571f6d5).
- Automatic checks: all passed at this head; no fingerprinted unit changed; the diff outside the folder is empty; `metadata.toml` has `core = true` for math.RA.
- Filed text: none found.

Overlap check: read PlanarPricesInPositiveCharacteristic (#7654), ArithmeticTensorPricesPartII (#6991), SpectralPointsOfPlacedTensors (#6836), ArithmeticTensorPrices (main, #7654) and BilinearComplexityAndBorderRank (main); shared, each cited and none restated as owned here: price systems (owner SpectralPointsOfPlacedTensors §5.1), the characteristic-0 Euclidean price system (owner ArithmeticTensorPricesPartII §9.3(b)); tuples, recipes, strips, testers and detectors appear in none of them.

Source independence: 29 passages compared with 2 sources (16 OAI26lib locators, 9 docstring and definition passages, 4 OAI26TCD locators), none shared beyond forced wording; largest share OAI26lib, 34 of 36 locator paragraphs; contents compared with OAI26lib's RankTests folders: independent, eight layers against the library's folders, not one to one; the order of Layers 6–8 is forced by the needs of 6.1, 7.3 and 8.7.

Research link: 7.3 is the manuscript form of OAI26TCD Theorem 2.7 (OpenAI, 2026, p. 9), and 8.7(b) yields the class Coding.Theorem that OAI26lib's route to the Tate conjecture for divisors in positive characteristic uses at its rank-test step; rests on the README's comparison and consumer paragraphs and on both sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, RankTests, 25d68c0, unrefereed), which carries the headlines of Layers 3, 6, 7 and 8. Field: mathematics (linear algebra). Authors OpenAI; none matches CBirkbeck. Lowest rung: Mathlib matrix ranks, Tau Ceti `kroneckerPi` and arrow extensions.

## Not verifiable

- OAI26lib modules outside the sample (among them Gate, Lift, Cut, Link, Correct, Charged and SpectralPrices/Spec.lean) were not opened, so locators of unsampled sections pointing only to them were not checked.
- OAI26lib was read as text and not elaborated: it is not a dependency of this repository at its pins.
- The natural-language Mathlib search was unavailable; the absence of a Kronecker rank lemma for finite families rests on a grep of Mathlib at the pin.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Formalisation: `Vault`, `IsGood`, `Corrects`, `HasGap`, `word`, `ReadsAffinely` and `Works` have the binders and statements of `Vault`, `Good`, `Correct`, `Gap`, `word`, `Reads`, `Works` in openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Theorem.lean, at 25d68c0; `Suggested.lean` names no source.
- Formalisation: `Tuple`, `Tuple.ofMatrices`, `Tuple.Near`, `ShortExact`, `Approx`, `AtDepth`, `Stable`, `Packed`, `IsTester`, `cap`, `IsLarge` and the slot and test declarations of 8.1 follow that repository's Approx.lean, MatrixTuples, Decoding and FrobeniusGraphDetection/Test.lean in binders and statements. Licence not read here.
