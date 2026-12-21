<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40912#issuecomment-7904337141 -->
Review (codex) of f62310e

Verdict: needs_changes

**Source independence:** 24 passages compared with 2 sources; no copied expressive prose found. OAI26lib has the largest share: 34 positive source locators among 36 numbered target-locator paragraphs (the other two explicitly record derived statements with no counterpart). Contents/module-index comparison: independent organisation subject to the dependencies described above.

**Research link:** OpenAI (2026) uses the RankTests obstruction as Coding.Theorem in its formal route toward the Tate conjecture for divisors: OAI26lib, Assembly/TateSurface.lean, Coding.Theorem.functionBSD and SurfaceTate.Exclusion.functionBSD. This connection is supported by those declarations and the README's conditional surface consumer; this review does not certify that downstream proof.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the publication, personal-mathematics and importance/fit tests for openai/math's tensor geometry and RankTests development. Its field is algebra. The headline constructions occur in that formal development; finite-dimensional modules, matrices and coordinate tensors at the pins provide the lowest layer.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The displayed scaling map goes from E_c to E_(x·c), opposite to the stated isomorphism.

   An implementer following the direction in 3.1(a), `packages/RankTestsAndBlockApproximation/README.md:257`, gets a map that does not intertwine the operators. Take one loop, k = ℚ, U = V = k, both diagonal operators zero, c = 1 and x = 2. For φ(u,v) = (2u,v) and v₀ = (0,1), φ(E₂(v₀)) = (4,0), whereas E₁(φ(v₀)) = (1,0). Thus φ is not the displayed map E₂ → E₁. The route at line 263 correctly checks the opposite direction; OAI26lib, MatrixTuples/Border.lean, Border.split, lines 106–110, uses that direction as well.

   Change (a) to state explicitly that φ : E_c → E_(x·c) is an isomorphism, or retain the displayed direction and use (u,v) ↦ (x⁻¹u,v). On the same instance the forward intertwining expressions both equal (2,0), and the inverse-direction expressions both equal (1,0). The isomorphism class and the degeneration theorem need no change.

2. **F02** (P2) The constant-word Check fails when n is zero.

   The Check in 8.2, `packages/RankTestsAndBlockApproximation/README.md:758`, excludes a case that its definitions allow. For n = 0 and z = 1, the constant function on [n²] has empty domain and sum 0, although z ≠ 0; its word is the empty Kronecker product, the one-by-one identity. The definitions of word and Works do not impose n ≥ 1 globally; compare OAI26lib, Theorem.lean, word, lines 100–102.

   Write: “For n ≥ 1, a constant input row with value z has sum n²z, which is zero exactly when z = 0. For n = 0 every input row has sum zero.” Specify the input row, since the current pronoun could instead refer to a matrix row of word_G(w). This preserves the general definitions and gives the correct values at n = 0 and n = 1.

3. **F03** (P2) The full-test score in the base-change Check requires a nonempty index set.

   The “Scores are kept” Check in 8.3, `packages/RankTestsAndBlockApproximation/README.md:774`, asserts the value (dim C)^(q+1) without the nonemptiness qualification present in 8.1. Take C = k, q = 0 and ι empty. The output has dimension 0 and the denominator is 0, so the defined score is 0/0 = 0, not 1. After any field extension it remains 0. This agrees with the full-test qualification in 8.1 and with the total division convention used by the detector definitions.

   Qualify the displayed value by “for nonempty ι”, and say that both scores are zero for empty ι. For ι a singleton the two values are 1 and 1; for empty ι they are 0 and 0. The base-change theorem itself remains unchanged.

4. **F04** (P2) The product-motion Check also needs ε to be nonnegative.

   The last numerical inequality in the product Check of 8.6, `packages/RankTestsAndBlockApproximation/README.md:853`, is false under its stated condition ε ≤ 1/2. With ε = −1/4, f = (1/2,1/2) and g = (1/4,1/4), both vectors still have entries in [0,1]. Their products are 1/4 and 1/16. The signed change −3/16 is not at most 4ε = −1, and its magnitude 3/16 is not at most −1 either. OAI26lib, Compression/Bounds.lean, product_gap, lines 34–37, explicitly assumes 0 ≤ ε.

   Replace the condition by 0 ≤ ε ≤ 1/2. Then the product increases by ε + ε² as stated: at ε = 1/4 the inequality is 5/16 ≤ 1, and at the endpoints it is 0 ≤ 0 and 3/4 ≤ 2. No change to the compressed-operator theorem is needed.

**Summary.** Changes are needed for four local mathematical errors: the direction of a scaling map and three Checks that omit boundary assumptions. The headline signatures elaborate, and the source, ownership and dependency audits found no additional blocking issue. There is one small correction to a proof route and no format notes.

## C01 — The no-tester route should dispose of empty rows before invoking the parallel-product theorem.

In 7.3, `packages/RankTestsAndBlockApproximation/README.md:684–685`, step 0 obtains nonempty M only when R is nonempty, while step 1 invokes 2.3(a), stated with nonempty M. The theorem nevertheless handles empty R directly. There is then one array, and it satisfies both tester predicates (choose d = 1, since n > 1). Consequently 1 − n⁻¹⁰ ≤ ρ ≤ α. If α ≥ 1 − n⁻¹⁰, Bernoulli gives α^(n²) ≥ 1 − n⁻⁸, and for n ≥ 2 the third largeness inequality has left side at least 2⁴·2²·(1 − 2⁻⁸) = 255/4, exceeding τ = 2⁻²⁰⁰⁰. Prepend this empty-R contradiction to the route; then its use of 2.3(a) has the stated hypothesis. Do not restrict the no-tester theorem to nonempty R.

## Verified sound

I read all 36 numbered sections, including their definitions, theorem clauses, proof routes, examples and Checks. The four findings above concern explicit statements; the remaining tests below found no further contradiction. There was no previous review and no maintainer note to resolve. The package makes no supplier additions. Its algebraic subject justifies `core = true` in `metadata.toml`.

The roadmap develops general tuple approximation and conditional rank obstructions. It retains arbitrary fields where the arguments allow them, identifies exactly where infinitude or algebraic closure enters, and derives characteristic-zero exclusions from a supplied Euclidean price system. The prime-characteristic existence assumption of the external formalisation is not asserted unconditionally here. Gates and runs are mathematical constructions; no executable decoding procedure is a target. I found no sorry'd data, `set_option`, machine path, copied source passage or prohibited package import.

### Elaboration, signatures and padding

Running `lake env lean` on `packages/RankTestsAndBlockApproximation/Suggested.lean` from the pinned content environment succeeded, with exactly ten warnings that declarations use `sorry` and no other warning or error. Its Tau Ceti imports already had object files, so no build was needed. I elaborated `#check @name` for all 60 named declarations and compared their full types with the README. Required field, finite-dimensionality, nonemptiness and algebra hypotheses remain in scope; no lost section binder was found.

The headline inventory and signatures are:

| README headline | Sections | Admitted signatures |
| --- | --- | --- |
| Normal form and propagation | 3.3, 3.5 | `Approx.stable`, `AtDepth.propagate` |
| Recipe exclusion and descent | 6.2(a)–(c) | `recipeExclusion_of_hasEuclideanPriceSystem`, `RecipeExclusion.of_algebra`, `recipeExclusion_of_charZero` |
| Message-reading obstruction | 6.3 | `not_forall_readsWith` |
| No tester | 7.3 | `not_isTester` |
| Detector exclusion, uniformity and characteristic zero | 8.7(a)–(c) | `not_works_of_isAlgClosed`, `exists_forall_not_works`, `exists_forall_not_works_of_charZero_or` |

Each of these ten theorems was probed on a separate copy with `simp`, `rfl` and `infer_instance`, each required to close the goal. None closed. Object searches and inspection of the pinned declarations below found no single library lemma with any of these conclusions. None merely restates a definition, computes a boundary case or mirrors a README Check. Every statable headline is present; intermediate layout-cost statements are explained in the module documentation rather than replaced by dummy predicates. The few copied supplier carriers have actual bodies on native coordinate tensors, and the local definitions used by the headlines are concrete.

I also elaborated a downstream statement specialising the uniform exclusion to an arbitrary characteristic-zero field. It quantified q, column count, coefficient dimension, K₀, n₀ and positive δ before choosing n, and only then quantified C, D, sign, vault, nonempty register set, alphabet and letters. Applying `exists_forall_not_works_of_charZero_or` closed it without additional assumptions. This checks the advertised uniformity rather than merely the existence of an n depending on a particular vault.

### Computed adversarial instances

The table records computed values, not proof by testing. It covers the seeded sample, all headlines, every finding and additional controls used in reviewing the other sections. Matrix products use the README's column-vector convention. Empty quotients use the specified total real division.

| Statement | Instances tried | Values on the two sides | Result and change |
| --- | --- | --- | --- |
| 1.1–1.2 tuples and nearness | One letter J₂ versus zero; J₃ versus J₂ ⊕ J₁ | Operator ranks 1 versus 0; common agreement space has dimension 2 and 3 = 2 + (1/3)·3 | Distinguishes isomorphism from nearness; no change |
| 1.2 negative error | Positive dimension 1, δ = −1; zero space | Required inequality is 1 ≤ 0 in the first case, 0 ≤ 0 in the second | Correctly excludes negative error only in positive dimension |
| 1.3 approximability | Empty product; split extension of two one-dimensional zero operators | Empty product dimension 0 and nearness inequality 0 ≤ 0 for every e; extension J₂ has rank 1 while the split tuple has rank 0 | Empty product and extension rules have different content; nonempty replication is essential |
| 1.4–1.6 contexts, ranks, base change | Identity context; empty tensor/block families; J₂ over ℚ and ℂ | Identity context returns L; empty tensor rank 1 = empty product, empty block rank 0 = empty sum; J₂ rank 1 over both fields | Correct conventions and base-change direction |
| 1.7 lightness | Constant one-dimensional tuple, K₀ = 0, n = 2 | Repertoire size 1 ≤ 2⁰ = 1; exact agreement gives error 0 ≤ 2⁻³⁰ | Nonvacuous control; total n = 0 error is also 0 |
| 2.1 gates, programs and family repertoire | Two cells, template dimensions 1 and 2, workspace dimension 3 | Family dimensions 3, 6, 6, 12 sum to 27 = 3·(1+2)² | Size formula and workspace factor agree |
| 2.2 propagation of approximable letters | No cells, one workspace state, scalar output 2; one cell | No-cell operator rank 1, inherited error 0 = 0·e; one-cell error bound e = 1·e | Empty-cell case does not require approximate input letters |
| 2.3 parallel products | Nonempty identity registers; empty parallel family; empty register with a nonempty cell set | Rank fractions multiply as 1·1 = 1; empty family gives 1; empty register gives 0 instead of the naively expected identity fraction 1 | Explains explicit nonemptiness hypothesis and C01 |
| 3.1 scaling | k = ℚ, c = 1, x = 2, input (0,1) | Claimed-direction composites (4,0) and (1,0); reversed-direction composites both (2,0) | Fails as written; R01 |
| 3.2–3.3 normal form | Extension J₂ of zero operators; zero tuple with negative error | Centre has rank 0, every nonzero point rank 1; depth 1 reaches the split centre. For dimension 0, depth-0 inequality is 0 ≤ 0 | Splitting and replication are compatible with the rules |
| 3.4 packing | One dimension-1 template, target dimension d = 10, repetition r = 10 | b = 2 gives rb = 20 = 2d and b = 2 ≤ 3·size C = 3 | Packing constant and nonempty-copy requirement agree |
| 3.5 propagation | Rank-at-most-one locus on the J₂ line; finite-field negative control | Over ℚ, nonzero ranks 1 specialise to rank 0. Over 𝔽₂, I₂ + xI₂ has rank 0 at the only nonzero x but rank 2 at x = 0 | Line-closure hypothesis is substantive; finite-field closure is not silently assumed |
| 4.1 Euclidean prices | Binary wire across distance 3; four-level wire | Costs 3·log₂2 = 3 and 3·log₂4 = 6 | Euclidean normalisation and bit convention agree |
| 4.2 layouts and matrix cost | All-ones two-by-two matrix; identity matrix between sites at distance 1 | Ranks 1 and 2, hence costs 0 and 1 | Cost is not the logarithm of the number of nonzero entries |
| 4.3 cost calculus | Two complementary diagonal rank-one matrices; empty versus four-element register | Costs 0, 0, and sum cost 1 ≤ 0+1; empty identity has cost 0, whereas log₂4 = 2 | Sum correction is needed; empty registers cannot use the nonempty identity formula |
| 4.4 closure of cost bounds | diag(1,x) over ℚ; punctured line over 𝔽₂ | Nonzero-point rank 2 gives cost 1, centre rank 1 gives cost 0 ≤ 1. Over 𝔽₂ the polynomial x−1 is 0 on the puncture and −1 at the centre | Infinite-field hypothesis for punctured-line use is necessary |
| 5.1–5.2 strips and excess | 4,000 binary wires across height 1/2; spectator of dimension 2 | Identity cost 2,000 and excess 0; a spectator adds 3 to both cost and baseline; route constants 1+3+10 = 14 ≤ 15 | Normalisations and the excess constant agree |
| 5.3 shear identity | All pairs in ℤ/2 and ℤ/3 | Three signed shears give (−y,x) on all 4 and 9 pairs. At (0,1) this is (1,0) mod 2 and (2,0) mod 3 | General signed formula is correct; an ordinary swap would fail mod 3 |
| 5.4 no cheap shear | bits G = 1,000, strip parameter d₀ = 1 | Geometric lower value 2,000√82 ≈ 18,110.7703; stated lower bound 18,100; proposed cheap upper bound 18,075 | Strict separation holds; auxiliary tree cost 4+√10 ≈ 7.1623 < 10 |
| 6.1–6.2 recipe exclusion | Empty recipe, R = 0, S singleton, G = (ℤ/2)^2000, w = 1, δ = 0 | 3w = 3 ≤ 4; shear difference rank 2^4000 > τ·2^4000 = 2^2000; ℓδ = 0 | Headline is nonvacuous; rank is unchanged after extending the coefficient field |
| 6.3 reading messages | One-dimensional perfect reader at two symbols | Matching matrix [1] has rank fraction 1 ≥ 1−0; nonmatching [0] has rank fraction 0 ≤ 0 | The read predicate has the intended two directions; exclusion needs the common-small-repertoire hypotheses |
| 7.1 affine-plane book | 𝔽₄ represented by x²+x+1, 16 points, four digit strings | For all 64 point/digit pairs and four slopes, row sum equals val(x(p))−j. Examples: −3 = 0−3 and 2 = 3−1; all sums lie in [−3,3] | 256 identities checked; each associated 16-cell map injective; book has 48 cells |
| 7.2 largeness | α = 0, D = K₀ = r = 0; n = 2^500 | cap = 1; error term n⁴n²n⁻¹⁰ = n⁻⁴ = 2⁻²⁰⁰⁰; approximation term 0 | The extreme scale is real, not a division-by-zero artefact. Also 3⁵ = 243 < 1000 ≤ 4⁵ = 1024 |
| 7.3 no tester | R empty; W empty, n ≥ 2 | Empty rows impose 1−n⁻¹⁰ ≤ ρ ≤ α, incompatible with largeness as C01 computes. Empty W gives ρ = 0 < 1−n⁻¹⁰ | No false boundary exception to the headline; route needs C01 |
| 8.1 detector scores | C = k, q = 0, full test, singleton or empty ι | Scores 1/1 = 1 and 0/0 = 0; a zero tag gives output rank 0 | Score convention distinguishes nonempty and empty carriers |
| 8.2 vault and words | e = 0 on zero/nonzero space; n = 0 and constant z = 1 | Zero map injective on dimension 0 but not dimension 1; empty input sum 0 although z = 1, word is [1] | Vault control correct; constant-word assertion fails, R02 |
| 8.3 detector base change | Empty full test; nonempty full test with dim C = 2, q = 1 | Empty scores 0 and 0, not 1 and 1 when C = k, q = 0; nonempty scores 2² = 4 on both sides | Base-change theorem survives; Check needs R03 |
| 8.4 observation | k = ℝ, A = ℂ, I = ℝ·1, p = real part | x = i and y = 1 generate the same ideal ℂ, p(x) = 0, but y ≠ 0 lies in I | Correct negative control for dropping algebraic closure |
| 8.5 cuts | One-dimensional spaces, identity Δ and σ, h = 1 | Kernel dimension 0 ≤ 0; output rank 1 ≤ h = 1 | Source/target and rank conventions agree |
| 8.6 compression bounds | q = 0, one column, C = k; two product factors | b(D) = 5 ≥ 1. At ε = 1/4, change 5/16 ≤ 1; at ε = −1/4, change −3/16 is not ≤ −1 | Constant is safe; product Check fails, R04 |
| 8.7 detector exclusion | b = 5, δ = 1; empty I; h = 0 | α = 4/5 < 1; positive gap gives #I ≤ h ≤ 5#I for nonempty I; empty-I score difference 0 cannot be ≥ 1; h = 0 contradicts h ≥ #I > 0 | Endpoint and empty-carrier exclusions support the headline; no arbitrary-vault uniformity loss |

### Sources and locators

All 15 seeded targets were checked against legally obtained text at the recorded openai/math commit 25d68c0. There are no remaining explicitly unverified locators requiring a new text. The formal source uses file/declaration locators, not printed theorem numbers or pages. The table identifies the hypotheses compared; source extraction line numbers are only report evidence.

| Seeded target | Source location opened | Comparison |
| --- | --- | --- |
| 1.3 Approximability | OAI26lib, Approx.lean, App, lines 89–98; Near, lines 69–72 | Five closure rules, finite products and nonempty replication agree; negative e remains allowed |
| 2.1 Gates, programs and runs | MatrixTuples/Gate.lean, Gate/run, lines 30–38; catalog/out_dim/size, lines 94–106 | Finite cells, workspace, alphabet and multilinear signal convention agree |
| 2.2 Runs of approximable letters | MatrixTuples/Gate.lean, Circuit.app, lines 144–149, with preceding mixed construction | Error is number of cells times the letter error; source permits arbitrary output alphabet |
| 3.1 Line degenerations | MatrixTuples/Border.lean, Border.split, lines 88–110 | Source tuple construction supports degeneration; general quiver version follows from the cited native extension; scaling direction requires R01 |
| 3.4 Packing | MatrixTuples/Pack.lean, Packed, lines 47–54; pack, 96–100; of_onto/of_border/propagate, 143–191 | Retraction, repetitions and rank-error bound match the stated packing input |
| 4.1 Euclidean price systems | SpectralPrices/Spec.lean, Existence, lines 17–19 | Source has prime-characteristic dual-test prices; README explicitly distinguishes its supplied price-system hypothesis |
| 4.2 Layouts and cost | Rectangles/Market.lean, price/cost, lines 29 and 88; reindex, 153–157; Transcendence/Tensor/Layout.lean, lines 39–43 | Grouping of legs, operator index order and logarithmic rank normalisation agree |
| 4.4 Closure | Rectangles/Market.lean, price_closed, lines 48–50; cost_closed, 94–97 | General closedness and infinite-field punctured-line use are distinguished |
| 5.3 Shear identity | Rectangles/Shear.lean, triplet, lines 36–37; cost_back/cost_swap, 45–57 | Source specialises the swap to exponent two; README's signed generalisation passes both mod-2 and mod-3 tests |
| 7.1 Book | Decoding/Grid.lean, val/val_diff, lines 30–36; probe, 69–71; grid, 99–102 | Field size n², binary digit values, affine incidences and range of row sums agree |
| 7.2 Testers and largeness | Decoding/Numbers.lean, cap/Large/often_large, lines 28–39; Decoding/Tester.lean, Tester, 38–44 | 0 ≤ α < 1 for eventual largeness, natural exponents and all three numerical conditions agree |
| 7.3 No tester | Decoding/Tester.lean, protocol, 58–62; refute_field/refute, 96–133 | Source assumes nonempty memory/workspace and prime-characteristic prices; README uses recipe exclusion and handles extra cases by its route, with C01 needed |
| 8.2 Vaults and working detectors | Theorem.lean, Vault/Good/Correct/Gap/word/Reads/Works, lines 48–127 | Idempotent injectivity, two vacuum slots, exact quantifiers on charged rows and affine reading agree |
| 8.4 Observation | Compression/Observe.lean, linked/sees, lines 26–29; drop/observe, 36–61 | Algebraic closure, finite-dimensional module, commutative algebra and compatible actions are present |
| 8.7 Detector exclusion | Compression/Proof.lean, impossible, lines 59–63; obstruction, 123–139 | Source assumes its price class in prime characteristic; the README's earlier conditional recipe and base-change results supply the broader formulation |

The manuscript comparison is deliberately not treated as an interchangeable source for the detector theorem. OAI26TCD, Definitions 2.1–2.6 and Theorem 2.7, printed pages 8–9, have their own code parameters and coefficient restrictions. I also checked Definition 2.11/Lemma 2.12 (page 10), Corollary 2.14 (page 13), Theorem 2.20/Lemma 2.21 (page 15), Corollary 2.22 (page 17), and the cited beginning of §§7.2–7.3 (page 37). The README's comparison respects these distinctions. The PDF page-marker positions were not substituted for printed page numbers. Both cited works have existing manifest entries; no source was left inaccessible.

### Pinned declarations and duplication by object

The following are declarations I opened at the pins, grouped by the objects supplied. These are native inputs, not new targets claimed by this package.

| Object | Pinned declaration and file/line | Boundary checked |
| --- | --- | --- |
| Matrix rank and composition | `Matrix.rank`, Mathlib/LinearAlgebra/Matrix/Rank.lean:132; `rank_one`:168; `rank_submatrix`:358; `rank_add_rank_le_card_of_mul_eq_zero`:638; `mulVecLin`, Mathlib/LinearAlgebra/Matrix/ToLin.lean:287 | Natural rank, finite indices where needed, and field hypotheses |
| Rank under operations | `Matrix.rank_map`, TauCeti/LinearAlgebra/Matrix/Rank.lean:339; `rank_add_le`:712; `rank_fromBlocks_zero₁₂_zero₂₁`:723; `exists_eq_mul_fin_rank`:876; `rank_le_iff_exists_mul_mul_eq`:919 | Field extension and two-block rank are already supplied; finite-family statements are the package's extension |
| Kronecker and block families | `Matrix.kronecker`, Mathlib/LinearAlgebra/Matrix/Kronecker.lean:273; `blockDiagonal`, Mathlib/Data/Matrix/Block.lean:344; `kroneckerPi`, TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean:87, with mul:101 and one:129 | Empty families and pair-index ordering |
| Quiver extensions | `TauCeti.QuiverRep`, TauCeti/RepresentationTheory/Quiver/Representation/Basic.lean:49; `arrowExtension`, ArrowExtension/Basic.lean:44; short exactness:137; splitting section:308; `exists_arrowExtension_iso_fixing_ends`, ArrowExtension/Classification.lean:191 | Representation has no built-in finiteness; extension arguments are quotient first, subobject second; native classification is not the scaling degeneration |
| Finite-dimensional spaces | `Module.Finite`, Mathlib/RingTheory/Finiteness/Defs.lean:121; `Module.finBasis`, Mathlib/LinearAlgebra/Dimension/Free.lean:343; submodule dimension and rank-nullity, Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean:53,173; basis extension, Mathlib/LinearAlgebra/Basis/VectorSpace.lean:289 | Finite generation is a hypothesis, not a consequence of merely giving operators |
| Base change | `LinearMap.baseChange`, Mathlib/LinearAlgebra/TensorProduct/Tower.lean:654; `Submodule.baseChange`:826; `Module.finrank_baseChange`, Mathlib/LinearAlgebra/Dimension/Constructions.lean:374; `Module.Flat.lTensor_preserves_injective_linearMap`, Mathlib/RingTheory/Flat/Basic.lean:132 | Submodule base change is an image; injectivity uses flatness, available over a field |
| Tensor and multilinear carriers | `PiTensorProduct`, Mathlib/LinearAlgebra/PiTensorProduct/Basic.lean:102; map:484; `Basis.piTensorProduct`, PiTensorProduct/Basis.lean:36; `MultilinearMap`, Mathlib/LinearAlgebra/Multilinear/Basic.lean:91; mkPiAlgebra:1251 | Finite tensor indices and scalar-action conventions |
| Free algebra and simple quotients | `FreeAlgebra`, Mathlib/Algebra/FreeAlgebra.lean:167; lift:368; `IsSimpleModule.finrank_eq_one_of_isMulCommutative`, Mathlib/RepresentationTheory/AlgebraRepresentation/Basic.lean:50 | The latter uses algebraic closure and compatible module actions; these are retained in 8.4 |
| Coordinate tensors | `CoordTensor`, TauCeti/LinearAlgebra/CoordTensor/Basic.lean:99; restrictLE:251 | Native carrier supplies dimensions and coefficients, not geometric placement or price systems |
| Finite fields and digit indexing | `GaloisField`, Mathlib/FieldTheory/Finite/GaloisField.lean:67; card:116; `finFunctionFinEquiv`, Mathlib/Algebra/BigOperators/Fin.lean:577 | Prime parameter and nonzero extension exponent; digit orientation agrees with the book |
| Numerical and limiting inputs | `one_add_mul_le_pow`, Mathlib/Algebra/Order/Ring/Pow.lean:99; `tendsto_pow_atTop_nhds_zero_of_lt_one`, Mathlib/Analysis/SpecificLimits/Basic.lean:189; `Nat.exists_infinite_primes`, Mathlib/Data/Nat/Prime/Infinite.lean:35 | Nonnegative base below one, and unbounded primes, supply the eventual bounds |
| Logarithms and the plane | `Real.logb`, Mathlib/Analysis/SpecialFunctions/Log/Base.lean:47, with zero:54 and one:57; `EuclideanSpace`, Mathlib/Analysis/InnerProductSpace/PiL2.lean:113 | bits(empty) = 0 is explicit; the plane uses Euclidean, not supremum, distance |

Object searches covered the pinned libraries, main roadmaps, the provided open heads and board packages. There is no existing roadmap on main that this package replaces. AsymptoticSpectra §3.2 uses the two-matrix rank computations; it does not own this finite-family approximation theory. QuiverRepresentations §§1.1 and 4.1 supply representations and native extension theory, not line degenerations. The checks against SchurWeyl, CocliquesColouringsAndTheta, StronglyRegularGraphsAndDesigns and StructuredBlockOperators found related matrices, rank bounds or affine planes, but no second owner of the tuple approximation, book/tester or detector-exclusion constructions. PlanarPrices is later in the order and is not consumed here. The proposed Part II and surface application are identified as downstream work, not missing prerequisites.

No conflicting modification of this roadmap, dropped cited section, revision-only citation or colliding supplier addition was found. The supplier heads used below are SpectralPointsOfPlacedTensors, pull request #6836 at 811058e, and ArithmeticTensorPricesPartII, pull request #6991 at 571f6d5. Existing ArithmeticTensorPrices on main and the scopes at #5447 and #7134 were compared, without taking an open revision as a supplier.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorPrices (main and #5447/#7134), NetworkCodingAndMulticast, BilinearComplexityAndBorderRank and InformationTheoreticCryptography; the results/headings list was empty. Placed tensors, prices and price systems belong to SpectralPointsOfPlacedTensors; characteristic-zero Euclidean existence belongs to ArithmeticTensorPricesPartII; the other scopes share no owned construction with this package.

### Suppliers and scheduling

Every cross-roadmap prerequisite in the numbered sections resolves as follows. The additional rows identify contextual and Check-only citations so that they are not mistaken for hidden inputs. All file references in this table are to the named roadmap's README under TauCetiRoadmap.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | SpectralPointsOfPlacedTensors §§1.2, 1.3, 4.1, 5.1 | yes | yes | Definitions at lines 57, 78, 305, 410: labels, operations, prices, systems |
| 3.1 | QuiverRepresentations §§1.1, 4.1 | yes, main | yes | Contextual comparison; the actual extension prerequisites are the named pinned Tau Ceti declarations |
| 4.1 | SpectralPointsOfPlacedTensors §4.3 | yes, line 351 | yes | Conditions and operations on individual prices |
| 4.1 | SpectralPointsOfPlacedTensors §5.1 | yes, line 410 | yes | Price-system carrier and wire normalisation |
| 4.1 Check | SpectralPointsOfPlacedTensors §5.3 | yes, line 446 | yes | Two-point restriction used by the wire Check |
| 4.2 | SpectralPointsOfPlacedTensors §1.3 | yes, line 78 | yes | Tensor operations used by layouts |
| 4.2 | SpectralPointsOfPlacedTensors §4.1 | yes, line 305 | yes | Price definition |
| 4.2 | SpectralPointsOfPlacedTensors §5.1 | yes, line 410 | yes | Evaluation by a price system |
| 4.3 | SpectralPointsOfPlacedTensors §1.3 | yes, line 78 | yes | Sum/product/restriction operations |
| 4.3 | SpectralPointsOfPlacedTensors §1.4 | yes, line 96 | yes | Wire/label identities |
| 4.3 | SpectralPointsOfPlacedTensors §4.1 | yes, line 305 | yes | Price axioms |
| 4.3 | SpectralPointsOfPlacedTensors §4.4 | yes, line 372 | yes | Operations on prices used by the cost calculus |
| 4.3 | SpectralPointsOfPlacedTensors §5.1 | yes, line 410 | yes | System evaluation |
| 4.4 | SpectralPointsOfPlacedTensors §3.1 | yes, line 199 | yes | Specialisation input, including the relevant closed-set form |
| 4.4 | SpectralPointsOfPlacedTensors §4.5 | yes, line 387 | yes | Closed bounds for prices |
| 4.4 | SpectralPointsOfPlacedTensors §5.1 | yes, line 410 | yes | Conversion to the chosen price system |
| 5.3 Check | ElementarySubgroupsOfChevalleyGroups §0.3 | yes | yes | Transposed Weyl-matrix comparison, not a prerequisite for the shear proof |
| 6.2 | ArithmeticTensorPricesPartII §9.3(b) | yes, lines 916–921 | yes | Euclidean price systems over every characteristic-zero field |

The dependency check returned:

```text
depcheck: 56 roadmaps, 192 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

I independently read every Needs line and the supplier contracts. There is no upward supply, cycle, supplier gap or addition to review. The dependency-forced order is approximation before program propagation and normal form; prices before shear costs and recipe exclusion; the book and recipe exclusion before no testers; observation and compression before detector exclusion.

### Downstream use

Downstream use: recipe exclusion, 7 clauses: finite abelian G and bit size → 5.3 and 6.2; nonempty S → 6.1 and 6.2; repertoire/approximate letters → 1.1–1.3; stage product and arbitrary R → 6.1; numerical size/error bounds → 6.2; strict rank conclusion → 6.2(a) and its Lean predicate; characteristic-zero input → ArithmeticTensorPricesPartII §9.3(b), 6.2(c).

Downstream use: no tester for light letters, 7 clauses: arbitrary finite rows and signs → 7.2; cell count and affine-plane encoding → 7.1; finite workspace/program → 2.1; lightness → 1.7; both rank tests and quantifiers on d → 7.2; largeness and suitable finite field → 7.2 and Mathlib GaloisField; contradiction under recipe exclusion → 6.3 and 7.3, with C01 completing the empty-row route. `not_isTester` states the result at the pins.

Downstream use: uniform detector exclusion, 8 clauses: finite-dimensional commutative coefficient algebra → 8.1; concrete detector/slot data → 8.1; vault and correcting/gap conditions → 8.2; positive δ and size/lightness exponent → 8.2; algebraic-closure transfer → 1.7 and 8.3; compression → 8.4–8.6; n depending only on the listed numerical parameters → 7.2, 8.7(b), Nat.exists_infinite_primes; characteristic-zero or conditional prime-characteristic input → 6.2 and 8.7(c). All three versions are in Suggested.lean, and the characteristic-zero uniform statement was elaborated as described above.

### Source independence and research connection

Beyond the 15 seeded comparisons, I compared the wording of 1.2, 1.4, 3.2, 5.1 and 6.3 with their formal-source locations, and four manuscript-comparison passages with OAI26TCD. Shared words were mathematical notation, standard terminology or declaration names, not copied explanatory prose. The declarations noted under human review are a separate licence question.

The formal library's module/import index and the manuscript's contents were compared with the roadmap. The manuscript's §§2–7, §§8–12 and §§13–14 do not map to the eight roadmap layers. The formal modules naturally share the proof's dependencies, but the README separates approximation, cost geometry, affine-plane testing and compression by their mathematical inputs. Its stated dependencies force the substantial order; the general quiver, arbitrary-characteristic conditional, general signed-shear and base-change arguments also prevent a one-to-one reproduction of source sections.

Source independence: 24 passages compared with 2 sources; no copied expressive prose found. OAI26lib has the largest share: 34 positive source locators among 36 numbered target-locator paragraphs (the other two explicitly record derived statements with no counterpart). Contents/module-index comparison: independent organisation subject to the dependencies described above.

Research link: OpenAI (2026) uses the RankTests obstruction as Coding.Theorem in its formal route toward the Tate conjecture for divisors: OAI26lib, Assembly/TateSurface.lean, Coding.Theorem.functionBSD and SurfaceTate.Exclusion.functionBSD. This connection is supported by those declarations and the README's conditional surface consumer; this review does not certify that downstream proof.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the publication, personal-mathematics and importance/fit tests for openai/math's tensor geometry and RankTests development. Its field is algebra. The headline constructions occur in that formal development; finite-dimensional modules, matrices and coordinate tensors at the pins provide the lowest layer.

## Not verifiable

No requested source text or sampled locator remained unreadable. I inspected the external formalisation's declarations and relevant proof text but did not rebuild that separate development. Its licence and the attribution consequences of adapted declarations require human assessment below. Elaboration of the package, of course, verifies types rather than proving its admitted theorems.

The semantic-library search service returned errors for its docstring queries. I did not treat these as evidence of absence; the duplication conclusions above use object searches and direct inspection at the pins.

Automatic checks set aside as false positives: the unresolved-name leads for `Tuple.ofMatrices`, `Tuple.withOps` and `Vault.Corrects` refer to concrete local declarations in Suggested.lean, which were opened and included in the successful signature elaboration.

## Source issues

- none

## For the human reviewers

- Suggested.lean's Slot and Vault declarations adapt names, binders and fields from openai/math's FrobeniusGraphDetection/Test.lean and RankTests/Theorem.lean (OAI26lib). Its lean/LICENSE states Apache-2.0. Please assess the attribution and licence requirements for this reuse.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f62310e9126a476592356007c84367a9c20dece7", "job": "REV-PKG-RankTestsAndBlockApproximation", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
