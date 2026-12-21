<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40912#issuecomment-7907268780 -->
Review (codex) of a3b9097

Verdict: accepted

**Source independence:** 20 passages compared with 1 source, OAI26lib, with no copied expressive prose found; largest share OAI26lib, 34 of 36 numbered locator paragraphs. Its module/import structure and OAI26TCD's printed contents were compared; the dependency order explains the shared progression and the organization is independent.

**Research link:** OpenAI (2026) uses the rank-test obstruction in its formal route to the Tate conjecture for divisors: OAI26lib, `Assembly/TateSurface.lean`, `SurfaceTate.Exclusion.functionBSD`, lines 214–219, consumes `Coding.Theorem.functionBSD`. This checks the README's connection, not the correctness of that entire downstream development.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the publication, personal-mathematics and importance/fit tests for openai/math's tensor geometry and RankTests development. Its field is algebra. The headline constructions occur in that formal development; finite-dimensional modules, matrices and coordinate tensors at the pins provide the lowest layer.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Accepted: the previous finding is repaired, and the added explanation also holds over the small fields that defeated the earlier example. The sampled locators, mathematical interfaces, supplier order and headline signatures pass this review. There are no findings, small corrections or format notes; attribution of adapted formal definitions remains a question for the human reviewers.

## Verified sound

### Previous finding and the repair

| Previous remark | Repaired passage | Status |
| --- | --- | --- |
| F01 (P2), called R01 in the previous computation table | In the direction Check of 3.1, `packages/RankTestsAndBlockApproximation/README.md:273`: “Over k = ℚ, on one loop”; the new qualification is “Over any field, φ is also a map E_(x·c) → E_c exactly when (x² − 1)·c_α = 0 for every arrow α.” | Repaired. Over ℚ the forward composites at (0,1) are (2,0), whereas the reverse composites are (4,0) and (1,0). Over 𝔽₃ those reverse values coincide, exactly as the new criterion predicts. |

The previous review had no small corrections or format notes. The repair changes only this Check. Its added criterion follows by subtracting the two arrow composites: the difference at (u,v) is ((x²−1)c_α(v),0), including when the diagonal arrow maps are nonzero. Over 𝔽₂ the nonzero scalar is 1; over 𝔽₃ the nonzero scalars are 1 and 2, with squares 1 and 1. Over 𝔽₄, an element ω with ω²=ω+1 instead gives ω²−1=ω≠0. The wording correctly names fields, rather than characteristics.

I also checked the numeric matrix examples elsewhere for this pattern. The rank-one all-ones matrix of 1.5 and 4.2, the cancellation example diag(1,0)+diag(−1,0)=0, and the nonzero Jordan block work in characteristics 2 and 3. The examples requiring ℚ, ℝ, ℂ, an infinite field or 𝔽₄ specify it. The group computations of 5.3 distinguish the exponent of the group from the characteristic of the coefficient field.

There are 36 numbered sections. This round freshly checks the 15 seeded sections, the repaired 3.1, the additional headlines 3.5 and 7.3, and 1.1, 1.6, 4.4, 5.2, 5.4, 7.1 and 8.1, for 25 sections. For the other 11 sections, the previous review's explicit computed rows remain applicable: 1.5, 2.1, 2.3, 3.2, 3.4, 4.2, 5.1, 6.1, 7.2, 8.5 and 8.6. I reread their statements and dependencies, and recomputed the boundary cases used below; I have not treated a previous unquantified assertion of soundness as evidence.

### Principles and package form

The package develops algebraic approximation and rank obstructions. Its gates and programs are mathematical multilinear objects, not executable algorithms. The general-field exclusions retain their price-system or recipe-exclusion hypotheses. The characteristic-zero result uses its named supplier; prime-characteristic prices are not silently assumed. There is no good-prime restriction, sorry-filled data, `set_option`, unowned supplier gap, imported roadmap module or machine path in the five package inputs.

The roadmap is absent from both active and completed roadmaps on main, so it is not a second copy or a revision deleting existing recorded items. `additions.json` is empty. The mathematics supports `core = true`. All 60 named Lean declarations have corresponding README descriptions; the three apparent unresolved local names are resolved below. The package inputs are unchanged by this review.

### Computed adversarial instances

These are computations and separating examples, not substitutes for proofs of universal statements. Fractions and subtraction in the error bounds are real unless specified otherwise. The matrix coefficient field is separate from the finite group in the shear construction.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 tuples, products and exact sequences | Empty alphabet; zero space; one-loop extension k → J₂ → k | Empty-alphabet isomorphism classes have dimensions 0,1,2; J₂ has rank 1, its split ends have rank 0; inclusion and projection have ranks 1 and 1, and ker projection = image inclusion is one-dimensional | The operators and exactness conditions distinguish the nonsplit tuple from its ends | None |
| 1.2 nearness and symmetry | J₃ and J₂⊕J₁, S=span(e₁,e₃), δ=1/3; dimension 1 at δ=−1; dimension 0 | Both operators send e₁ to e₂ and e₃ to 0; 3=2+(1/3)3 in either direction. A negative-error witness in dimension 1 would require 1≤dim S−1≤0; in dimension 0 the inequality is 0≤0 | The agreement subspace need not be invariant; the negative-error boundary is correct | None |
| 1.2 composition and products | Continue J₂⊕J₁ to the zero operator using S′=span(e₂,e₃); take two copies | Intersection has dimension 1, giving 3=1+(2/3)3; two copies give 6=4+(1/3)6 | Addition of errors and preservation under products agree with codimension | None |
| 1.3 approximability | Repertoire {J₂}; empty product at error −1 | Split ends give the zero operator of dimension 2 at error 0; ranks are 1 versus 0 before splitting. Empty product has dimension 0 and inequality 0≤0 | The extension rule has content; negative error is confined to the zero-dimensional boundary | None |
| 1.4 linear contexts | Two copies of the J₃ near pair; identity-only coefficient E=J₂; empty auxiliary register | Near pair dimensions 6, agreement dimension 4, bound 6≤4+2=6. E⊗1₃ has dimension 6 and rank 3; dropping the identity letter would give rank 0. Empty register has dimension 0 | The context uses the identity letter and preserves the same relative error; the induction adds b+e | None |
| 1.6 base change | ℚ⊂ℝ, J₃ near J₂⊕J₁; extension k → J₂ → k | Before and after extension: dimensions 3 and 2, inequality 3≤3, operator ranks 2 and 1; kernel and image dimensions in the extension are both 1 | No extra separability or characteristic hypothesis enters the route | None |
| 1.7 lightness | Constant J₂ on a two-element memory, K₀=1,n=2; three spectator copies; n=0 on zero memory | Template size 2≤2; approximation error 0≤2⁻³⁰. Spectators have dimension 6 and rank 3 but template size remains 2. At n=0 the error is 0⁻¹=0 and the zero-memory template has size 0 | The repertoire bound controls templates rather than total memory; the stated junk value is correct | None |
| 2.2 runs of approximable letters | One cell; no cells, singleton workspace and scalar gate 2 over ℚ | One-cell run is L with error 1e=e; empty-cell run is [2], rank 1, and its template has error 0e=0 | No input letter or nonempty-cell hypothesis is needed in the empty case | None |
| 3.1 repaired Check | x=2,c=1 over ℚ and 𝔽₃; x=ω over 𝔽₄; x=−1 and c=0 | Over ℚ: forward 2=2, reverse 4≠1, inverse map gives 1=1. Over 𝔽₃: reverse 1=1. Over 𝔽₄: x²−1=ω≠0. At x=−1 or c=0 the difference is 0 | The repair and its new iff both hold | None |
| 3.3 normal form | Zero operator on k² obtained from {J₂} by splitting | One copy and depth 1; punctured points xJ₂ have rank 1 and centre has rank 0 | Normal form agrees with the extension degeneration | None |
| 3.5 propagation | Rank-at-most-one condition on xJ₂ over an infinite field; L=D=1₂ over 𝔽₂ | Infinite-field line has ranks 1 off zero and 0 at zero. Over 𝔽₂, rank(L+D)=0 but rank L=2 | The punctured-line closure hypothesis is substantive and retained | None |
| 4.1 planar prices | Binary and four-level wires at distance 3; unit-square corners; one site | Wire costs 3·log₂2=3 and 3·log₂4=6; √2≤δ(square)≤3; one-site price 0 | The wire normalization and tree bound have the stated scale | None |
| 4.3 zero, sums and one site | Two sites at distance 1: A=diag(1,0), B=diag(0,1); cancellation B=−A; collapse both sites | Costs 0,0 and cost(A+B)=1, so 1≤max(0,0)+1=1. Cancellation costs 0≤1. At one site all three costs are 0 | The sum constant is necessary; zero tensors use their normalized value | None |
| 4.3 products, tensor products and matching | Matrix identities on registers of sizes 2 and 4; reindex either register; factor through a common site | Binary identity over a length-2 segment costs 2=1+1 through its midpoint; tensor identity cost log₂8=3=1+2 at distance 1; permutations preserve ranks 2 and 4 and therefore costs 1 and 2 | Product direction, addition of nonzero tensor costs and matching agree | None |
| 4.3 wires and transport | Empty first register and second register of size 4; nonempty registers of sizes 2 and 4 transported distance 3 | Empty pair identity has cost 0, whereas the unqualified pair formula could give 2. Nonempty pair identity costs 3·1+3·2=9; a direct length-2 wire and its two length-1 transports give 2≤2 | The pair formula's nonemptiness condition excludes the counterexample | None |
| 4.4 closure and curve form | Two sites at distance 1, A(x)=x·1₂; negative bound and empty set; finite-field curve x↦(x,1) | Over an infinite field punctured cost is 1 and centre cost 0≤1. For b=−1 the bounded set and its closure are empty. Over 𝔽₂ the sole punctured value is (1,1); x₀−1 vanishes there but has value 1 at (0,1) | Closure is compatible with zero cost; infinitude is required for the curve form | None |
| 5.2 excess bounds | bits A=0, bits B=2000, height²=1/2, M=1; M=0; spectators of size 2 | Identity excess 6000−6000=0; factorization with X=A×B and c=b gives 0≤0; small-register bound 0≤1. Zero excess −6000≤0; with spectators, nonzero identity excess remains 0 and zero excess becomes −6003. Star length 1+3+√10≈7.162<10 | The zero branch and the nonnegative threshold in spectator equivalence matter; local identity factors preserve the value | None |
| 5.3 shear identity | G=ℤ/2 and ℤ/3 at (0,1); trivial group; integer two-by-two matrices | Exponent 2 composite is (1,0); exponent 3 composite is (2,0), rather than swap (1,0). Integer product is [[0,−1],[1,0]]. Trivial-group wire cost is d·log₂1=0 | The inverse back-shear and the negation are correct for general abelian groups | None |
| 5.4 geometric contradiction | bits G=1000, height 1 | Required negated-swap cost is 2000√82≈18110.8; three cheap strips would give at most 18075. The route's lower bound is 18100 | Positive contradiction margin 25 already follows from the weaker lower bound | None |
| 6.2 recipe exclusion, descent and characteristic zero | G=(ℤ/2)^2000, S a point, w=1, constant identity letters, δ=0, empty recipe and R=0; ℚ⊂ℂ | 3w=3≤4; recipe error 0; shear-difference rank 2^4000, threshold τ·2^4000=2^2000. Both ranks and all dimensions are unchanged over ℂ | A nonvacuous admissible instance; descent keeps the inequality and has the correct direction | None |
| 6.3 reading messages | J=ℤ/2, #I=2000, S a point, all letters [1], w=1, b=e=δ=0; correction A=diag(1,0) | bits(J^I)=2000 and 3≤4. Matching rank 1 meets 1, but every nonmatching rank is 1>0. For the correction example X=diag(1,0), rank(1−AX)=1=b·2 at b=1/2 | Constant templates do not read all messages; the correction bound has the right sign | None |
| 7.1 affine-plane book | n=2,F=𝔽₄, p=(0,0), val(j)=3; message with value (u+v) mod 4 in binary coordinates | Four selected lists of records are [6,−1,−3,−5], [4,−2,−1,−4], [4,−3,−2,−2], [4,0,−4,−3]. Every sum is −3=val(x(p))−val(j); all 16 selected cells are distinct among 48. Scaling a row by −2 gives 6 | The minus sign, bit encoding and simultaneous disjoint selection agree | None |
| 7.3 no tester | Empty row set; n=2 for the numerical lower bound; zero workspace; α=0,D=K₀=r=0 at n=2^500 for largeness | Empty rows force α≥1−n⁻¹⁰, giving the lower bound 255/4>τ. Empty workspace gives rank fraction 0<1−n⁻¹⁰. At the stated scale cap=1, the third left side is 2⁻²⁰⁰⁰=τ and the last is 0 | The route excludes empty registers before multiplying rank fractions; largeness is not an inconsistent premise | None |
| 8.1 detector test | Full test, dim C=2,q=1,#ι=3; ι empty; all tags H with H=0; zero algebra | Full output dimension 6²=36, score 36/9=4. Empty index set has dimension 0 and score 0/0=0. Zero H or zero algebra gives dimension and score 0 | Position count q+1 ensures the zero factor kills the tensor product | None |
| 8.2 vaults, words and gaps | e=0 or 1; constant word input z=3 at n=0,1,2; empty I | e=1 is injective on N; e=0 kills N, hence injectivity forces dim N=0. Row sums are 0,3,12; factor counts 0,1,4, with empty word [1]. Empty-I scores are 0 and 0, so positive gap would require δ≤0 | Idempotent and total-function boundaries match the definitions | None |
| 8.3 detector base change | Full test over C=ℚ[ε]/(ε²), extended to ℝ; q=1,#ι=3 and 0 | dim C=dim C_ℝ=2; nonempty output dimensions 36=36 and scores 4=4; empty outputs and scores 0=0 | Nilpotents do not obstruct tensor base change; no reducedness assumption is needed | None |
| 8.4 observation | Scalar action on k² and I=k·e₁; projection to first or second coordinate; ℂ acting on ℂ² over ℝ | First projection has ker∩I dimension 0 and sees I; second has dimension 1 and fails on x=y=e₁. Over ℝ, p=Re on ℂ·e₁ kills ie₁ although it is linked with e₁; simple quotient has real dimension 2, not 1 | Both directions of the scalar criterion hold; algebraic closure is essential in the general statement | None |
| 8.7 exclusions and uniform scale | q=0,#Col=1,dim C=1,δ=1; δ=b=5; empty I | b=5, α=4/5<1; h≥#I and h≤5#I. At δ=5, α=0. With I empty, gap demands 0+δ≤0. For K₀=1 the workspace bound is n² | Positivity precedes division by h; empty carriers do not bypass the exclusion; uniform n precedes the varying detector data in Lean | None |

The source-specific hypotheses are also preserved in the retained examples: parallel rank fractions require nonempty memory; twists transport gate coefficients as well as letters; packing uses a common error quotient; the product-error bound uses ε≥0. For ε=0,1/4,1/2 its two-factor values are respectively 0≤0, 5/16≤1 and 3/4≤2; ε=−1/4 gives −3/16>−1, explaining the retained qualification in 8.6.

### Sampled sources

All 15 sampled sections are readable. No author-flagged unverified locator occurs in the package. OAI26lib is the development at commit 25d68c0; its locators are file/declaration names, not printed theorem or page numbers. The line numbers below identify the legally cached text that was opened. Module paths are relative to its FunctionFieldBSD directory, with `RankTests/` abbreviated only in this table's repeated matrix, rectangle and compression paths.

| Sample | Source locator opened | Hypotheses and support |
| --- | --- | --- |
| 1.2 Nearness | OAI26lib, `RankTests/Approx.lean`, `Tuple.Near`, lines 69–79, `Tuple.Near.of_iso`, 102–104; `MatrixTuples/Base.lean`, `Near.mono`, `Near.trans`, `pi_bound`, `Near.pi`, 41–90 | Same agreement subspace and relative dimension inequality. Symmetry is expressly the roadmap's own consequence, using f⁻¹ and f(S), rather than a claimed source declaration. |
| 1.3 Approximability | `Approx.lean`, `App`, `App.iso`, `App.mono`, `App.copies`, 89–113 | All five rules agree, including nonempty replication, arbitrary real errors and finite empty products. |
| 1.4 Linear contexts | `MatrixTuples/Lift.lean`, `liftTuple`, `Lift.iso`, `near`, `ses`, `pi`, `prod`, `app`, `matrix`, 26–153 | Finite Λ and auxiliary I; arbitrary output alphabet. The source induction concludes b+e and includes the identity option. |
| 1.7 Lightness | `RankTests/Theorem.lean`, `Light`, 39–44 | One common repertoire and automorphism, with approximation chosen for every integer. The field-extension claims are explicitly additional results; the pinned extension-of-automorphism and flat base-change inputs support their routes. |
| 2.2 Approximable runs | `MatrixTuples/Gate.lean`, `Circuit.hole`, `coeff`, `eval`, `iso`, `mixed`, `app`, 52–150 | The cell induction adds e per cell; the empty case chooses the unique template assignment. Workspace size is included in `catalog` and `size`, 94–113. |
| 3.3 Stability | `MatrixTuples/Border.lean`, `Stable.pi`, `App.stable`, 123–150 | Common finite nonempty copies, finite depth, near pairs and splitting match the stated induction. No infinite-field assumption appears here. |
| 4.1 Euclidean systems | `SpectralPrices/Spec.lean`, `Existence`, 15–19 | The source really assumes dual-test prices over prime-characteristic fields. The README says this explicitly; its own price system and laws come from SpectralPointsOfPlacedTensors §§4.3, 5.1, resolved below. |
| 4.3 Cost calculus | `Rectangles/Market.lean`, `cost_zero`, `cost_add`, `cost_mul`, `mat_kron`, `cost_kron_le`, `cost_kron`, `cost_reindex`, `cost_single`, `cost_one`, `cost_pair_one`, `cost_move`, 106–199 | Formats and matrix order agree. Equality for tensor products retains nonzero inputs; the pair-wire formula retains nonempty registers. The changed kind of price is justified by the explicit supplier-based routes, not attributed to the source. |
| 5.3 Shear identity | `Rectangles/Shear.lean`, `shear`, `back`, `triplet`, `cost_back`, `cost_swap`, 29–64 | Source `triplet` assumes g+g=0. The README identifies that restriction and proves its general version with bk⁻ and a negated swap; the integer calculation verifies the extension. |
| 6.2 Recipe exclusion | `Rectangles/Recipe.lean`, `recipe_app`, `impossible`, 140–175 | Source has prime characteristic, `Prices.Existence`, exponent-two G, and the numerical size/error bounds. The package replaces these inputs through its explicit general shear and price-system argument. Descent and characteristic zero are correctly marked as absent from the source. |
| 6.3 Reading by rank | `Decoding/Letters.lean`, `correct`, `reads`, `Gets.mul`, `Gets.byStage`, 30–101, `gather_tr`, `no_letters`, 188–224 | Same order R′R in the product correction and same normalized defects. `no_letters` has exponent-two and price assumptions; the README uses the stronger recipe exclusion as its explicit premise, and the gathering calculation works for any finite abelian J. |
| 8.2 Vaults and detectors | `RankTests/Theorem.lean`, `Vault`, `Good`, `Correct`, `Gap`, `word`, `Reads`, `Works`, 46–127 | C-linearity of the chart/gap isomorphism, invertible correcting matrix, idempotent injection, two dimension bounds and both input conditions are all present. |
| 8.3 Base change | `RankTests/Theorem.lean`, 64–127, and `FrobeniusGraphDetection/Test.lean`, `Test.output`, `rank`, `score`, 66–82 | No base-change theorem is claimed at these locators. The displayed route extends the actual output span and keeps its dimension; the automorphism-extension hypothesis is retained. |
| 8.4 Observation | `Compression/Observe.lean`, `linked`, `sees`, `drop`, `observe`, 23–79 | Compatible module actions, commutative A, finite k-dimension and algebraically closed k agree. The simple-quotient proof and linear extension are at the stated locators. |
| 8.7 Detector exclusion | `Compression/Proof.lean`, `dim_lower`, `impossible`, `obstruction`, 43–139; `RankTests/Theorem.lean`, `Theorem`, 129–139 | The source algebraic-closure/prime-characteristic/price assumptions are reported accurately. Empty I is handled separately in the README, and base change supplies its extension to general k. The uniform bound uses only q, number of columns and coefficient dimension. |

The two manifest entries cover the cited works. The service returned the requested additional module from the same author repository; no new work or key was needed, and the author's manifest entries remain unchanged. Other comparisons included the source definitions of tuples and slots, `MatrixTuples/Pack.lean`, `Rectangles/Strip.lean` and `Decoding/Grid.lean`. OAI26TCD's printed contents and its comparison-only role were checked; it is not substituted for the formal library's different rank-test statement.

### Elaboration, binders and headline coverage

The content checkout was at `57ac747d4222`, with Mathlib pinned to `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti to `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Running `lake env lean` on `packages/RankTestsAndBlockApproximation/Suggested.lean` from that checkout exited 0. The only warnings were the ten admitted theorem declarations, at lines 222, 230, 365, 370, 376, 390, 434, 605, 619 and 630. The imported Tau Ceti object files were present; no build was needed.

I elaborated one separate copy with `#check @name` for all 60 named declarations and compared the resulting types with their README statements. No needed binder was lost. In particular the first recipe theorem retains `Infinite k`, descent retains `Algebra k K`, the characteristic-zero theorem retains `CharZero k`, and detector exclusion retains finite-dimensional C and nonempty M. The bound n is chosen before C, D, sign, vault, alphabet and letters in the uniform theorem. The simple data definitions are on native carriers; every admitted declaration is a theorem.

Every sorried theorem was separately required to resist `simp`, `rfl`, `infer_instance` and a direct assumption proof, using closing probes in the copied file. All ten resisted all four and the file elaborated. Searches by object, and the pinned declarations opened below, supplied no one-library-lemma proof of a headline. None is a definition expansion, boundary theorem, computed Check or weaker stand-in.

| README headline | Sections and Lean acceptance statements | Result |
| --- | --- | --- |
| Normal form and propagation | 3.3 `Approx.stable`; 3.5 `AtDepth.propagate` | Both stated with the actual tuple, depth and packed-letter predicates |
| Recipe exclusion and its field forms | 6.2 `recipeExclusion_of_hasEuclideanPriceSystem`, `RecipeExclusion.of_algebra`, `recipeExclusion_of_charZero` | All three stated; the infinite-extension consequence composes the first two |
| Reading messages | 6.3 `not_forall_readsWith` | Full finite abelian-group and common-repertoire statement |
| No tester | 7.3 `not_isTester` | Explicit largeness and existence of a field of n² elements |
| Detector exclusion | 8.7 `not_works_of_isAlgClosed`, `exists_forall_not_works`, `exists_forall_not_works_of_charZero_or` | All three forms stated with the quantitative/uniform clauses |

The module docstring correctly explains why intermediate multi-leg layout costs are not encoded. This omits no headline: their consequence, the recipe exclusion under a price system, is present.

### Downstream use

I selected the recipe obstruction, tester obstruction and uniform detector obstruction from the opening summary and the downstream-consumer paragraph. Their providers are:

Downstream use: recipe exclusion, 7 clauses: finite abelian G and its shear → 5.3 and `shearMatrix`; nonempty spectator set → 6.2 and `RecipeExclusion`; stages/list order/local R → 6.1; common approximability → 1.1–1.3; size and cumulative-error bounds → 6.2; strict rank threshold → 5.2, 5.4, 6.1; field hypotheses → 4.1, ArithmeticTensorPricesPartII §9.3(b), and `RecipeExclusion.of_algebra`.

Downstream use: no tester for light letters, 7 clauses: cell/workspace program → 2.1 and `Gate`/`run`; zero-row lower bound and charged-row upper bound → 7.2 and `IsTester`; uniform repertoire and automorphism → 1.7 and `IsLight`; numerical scale → 7.2 and `IsLarge`; field of n² elements → 7.1 and pinned `GaloisField.card`; disjoint message probing → 7.1–7.3; contradiction from approximable message reading → 2.2, 2.3 and 6.3.

Downstream use: uniform detector exclusion, 8 clauses: finite-dimensional commutative coefficient algebra → 8.1; slots/output normalization → 8.1 and `DetectorTest.score`; vault data → 8.2; goodness, affine letters and lightness → 8.2 and `Works`; correction and positive charged gap → 8.2; compression into a tester → 8.4–8.6; one scale before all varying detector data → 7.2 and 8.7(b); extension from k to its algebraic closure → 1.7, 8.3 and 6.2.

A downstream example over an arbitrary characteristic-zero field elaborated without new mathematical assumptions. Its statement quantified q, column count, coefficient dimension, K₀, n₀ and positive δ first, then asserted one n≥n₀ for every C, D, sign, vault and nonempty memory of those sizes. Its proof was the single application `exists_forall_not_works_of_charZero_or (Or.inl inferInstance) q c d K₀ n₀ hδ`. This tests consumption of the interface; it is not a padding probe for the theorem itself.

### Pinned declarations and duplication by object

The following declarations were opened at the pins. Paths in this table are relative to the named library. Their hypotheses cover the uses made in the README.

| Object | Pinned declaration and location | What it provides, and the ownership boundary |
| --- | --- | --- |
| Matrix rank and reindexing | Mathlib `Matrix.rank`, `LinearAlgebra/Matrix/Rank.lean:132`; `rank_one`:168; `rank_submatrix`:358; `rank_add_rank_le_card_of_mul_eq_zero`:638 | Natural finite rank, identity/reindexing and the zero-product bound; these are imported, not targets |
| Rank operations | Tau Ceti `Matrix.rank_map`, `LinearAlgebra/Matrix/Rank.lean:339`; `rank_add_le`:712; `rank_fromBlocks_zero₁₂_zero₂₁`:723; `exists_eq_mul_fin_rank`:876; `rank_le_iff_exists_mul_mul_eq`:919 | General field extension, two-block rank, factorization including rank zero, and rank comparison; no finite-family rank formula is asserted here |
| Matrix carriers | Mathlib `Matrix.kronecker`, `LinearAlgebra/Matrix/Kronecker.lean:273`; `Matrix.blockDiagonal`, `Data/Matrix/Block.lean:344`; `Matrix.mulVecLin`, `LinearAlgebra/Matrix/ToLin.lean:287` | Pair indexing, a family of same-format blocks, and column-vector action |
| Finite Kronecker products | Tau Ceti `Matrix.kroneckerPi`, `LinearAlgebra/Matrix/Kronecker/Pi.lean:87`; `kroneckerPi_mul`:101; `kroneckerPi_one`:129 | Entrywise finite product, multiplication and identity. The empty product is [1]; rank multiplicativity for a whole family remains 1.5's target |
| Quiver extensions | Tau Ceti `TauCeti.QuiverRep`, `RepresentationTheory/Quiver/Representation/Basic.lean:49`; `arrowExtension`, `ArrowExtension/Basic.lean:44`; `arrowExtensionComplex_shortExact`:137; `arrowExtensionSection`:308; `exists_arrowExtension_iso_fixing_ends`, `ArrowExtension/Classification.lean:191` | Arbitrary quivers and vertex spaces over a field; upper-triangular arrows, exactness and classification fixing the ends. They do not state the scaling degeneration |
| Linear/subspace base change | Mathlib `LinearMap.baseChange`, `LinearAlgebra/TensorProduct/Tower.lean:654`; `Submodule.baseChange`:826; `Module.finrank_baseChange`, `LinearAlgebra/Dimension/Constructions.lean:374`; `Module.Flat.lTensor_preserves_injective_linearMap`, `RingTheory/Flat/Basic.lean:132` | Scalar extension, subspace as the range of the extended inclusion, dimension preservation for free modules, and preservation of injectivity under flatness. Field hypotheses supply freeness and flatness |
| Extending automorphisms | Mathlib `IsAlgClosure.equivOfEquiv`, `FieldTheory/IsAlgClosed/Basic.lean:484`; `equivOfEquiv_algebraMap`:493 | Ring equivalence of algebraic closures commuting with the given base-field equivalence |
| Tensor bases | Mathlib `Basis.piTensorProduct`, `LinearAlgebra/PiTensorProduct/Basis.lean:36` | Basis indexed by a product of basis index sets for finitely many factors; applies to the actual tensor products in 8.1 and 8.3 |
| Observation inputs | Mathlib `IsSimpleModule.finrank_eq_one_of_isMulCommutative`, `RepresentationTheory/AlgebraRepresentation/Basic.lean:50`, with binders at 25–26; `LinearMap.exists_extend`, `LinearAlgebra/Basis/VectorSpace.lean:289` | Finite-dimensional simple modules over a commutative algebra over an algebraically closed field have dimension one; a linear map on a subspace extends. The first is not true over arbitrary k, as the README Check records |
| Numerical/finite-field inputs | Mathlib `one_add_mul_le_pow`, `Algebra/Order/Ring/Pow.lean:99`; `GaloisField.card`, `FieldTheory/Finite/GaloisField.lean:116`; `finFunctionFinEquiv`, `Algebra/BigOperators/Fin.lean:577`; `tendsto_pow_atTop_nhds_zero_of_lt_one`, `Analysis/SpecificLimits/Basic.lean:189`; `Nat.exists_infinite_primes`, `Data/Nat/Prime/Infinite.lean:35` | Bernoulli with a≥−2, field cardinality with prime base and nonzero exponent, binary encoding, decay with 0≤α<1, and arbitrarily large primes |

Searches used the underlying objects and operations, not just proposed names: finite-family Kronecker/block ranks, common-subspace approximation, punctured-line closure of matrix tuples, recipe obstructions and working detectors. Neither pin supplies the latter theories. The basic bases, exactness, multilinear maps and coordinate tensor carriers used by the Lean definitions are genuine pinned declarations, as both their definitions and the successful elaborations confirm.

AsymptoticSpectra §3.2, `TauCetiRoadmap/AsymptoticSpectra/README.md:668–705`, proves the two-matrix rank identities in its route for flattening ranks. Section 1.5 here expressly owns only the finite-family forms. CocliquesColouringsAndTheta §6.2 gives the Kronecker rank inequality, not this new family theorem. QuiverRepresentations §§1.1 and 4.1 describe representations and use the pinned extension classification; its route at §4.1 does not own degenerations. SchurWeyl Layer 10 concerns invariant functions on simultaneous conjugacy classes, not nearness or approximability. ElementarySubgroupsOfChevalleyGroups §0.3 has the transposed Weyl matrix [[0,1],[−1,0]], in agreement with the comparison in 5.3. StronglyRegularGraphsAndDesigns Layer 5 owns design theory, whereas 7.1 constructs and checks a particular integer record using lines. StructuredBlockOperators' numerical block approximation is distinct.

The board contains PlanarPricesInPositiveCharacteristic's design, whose summary explicitly includes Euclidean price systems in characteristic p, and DivisorClassesOnSurfacesOverFiniteFields' target material. Neither is used as a supplier. The former follows this package in the merge order; the README's exclusion of its subject is accurate. The proposed Part II's extraction direction is likewise outside this package.

The closest scopes were read on main and at the available open heads, including both ArithmeticTensorPrices revisions (#5447 and #7134), ArithmeticTensorPricesPartII (#6991), SpectralPointsOfPlacedTensors (#6836) and NetworkCodingAndMulticast (#3358). The overlap facts list no second copy, dropped supplier id, conflicting change to this package, or colliding supplier addition. Direct comparison found no duplicate ownership of a rank-test construction. The price carrier definitions copied into the acceptance file are attributed to their supplier and live in this package's own namespace, so no fully qualified declaration name collides.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorPrices (main and both listed revisions), NetworkCodingAndMulticast, BilinearComplexityAndBorderRank and InformationTheoreticCryptography; placed tensors and price systems belong to SpectralPointsOfPlacedTensors, characteristic-zero planar existence to ArithmeticTensorPricesPartII, arithmetic/geometric-price predicates to ArithmeticTensorPrices, and the rank-test costs/approximation/detectors to this package. The other three scopes share no construction owned here; the results-and-headings list is empty.

### Supplier resolution and order

The two mathematical suppliers resolve at SpectralPointsOfPlacedTensors #6836, head `811058e`, and ArithmeticTensorPricesPartII #6991, head `571f6d5`. Every cross-roadmap prerequisite in the numbered sections is included here; no changed or added supplier unit exists.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | SpectralPointsOfPlacedTensors §4.3 | Yes | Yes | Label/wire law, diameter/tree bound and one-site price; README line 352 |
| 4.1 | SpectralPointsOfPlacedTensors §5.1 | Yes | Yes | Compatible price systems with prescribed wire metric; line 411 |
| 4.2 | SpectralPointsOfPlacedTensors §1.3 | Yes | Yes | Placement and grouping of legs; line 79 |
| 4.2 | SpectralPointsOfPlacedTensors §4.1 | Yes | Yes | Monotonicity, additivity and nonnegativity on nonzero tensors; line 306 |
| 4.2 | SpectralPointsOfPlacedTensors §5.1 | Yes | Yes | Evaluation independent of padding, normalized at zero |
| 4.3 | SpectralPointsOfPlacedTensors §1.3 | Yes | Yes | Products and matched grouped coordinates |
| 4.3 | SpectralPointsOfPlacedTensors §1.4 | Yes | Yes | Contraction at a single party is restriction; line 97, clause (a) |
| 4.3 | SpectralPointsOfPlacedTensors §4.1 | Yes | Yes | Cost monotonicity and nonzero product additivity |
| 4.3 | SpectralPointsOfPlacedTensors §4.4 | Yes | Yes | Sum bound by the shared-bit price; line 373; zero-scale case follows from normalization |
| 4.3 | SpectralPointsOfPlacedTensors §5.1 | Yes | Yes | The finite-set laws apply to a system; normalized zero cases |
| 4.4 | SpectralPointsOfPlacedTensors §3.1 | Yes | Yes | Clause (d), polynomial curve over an infinite field; line 200 |
| 4.4 | SpectralPointsOfPlacedTensors §4.5 | Yes | Yes | Zariski closure at a fixed placement; line 388 |
| 4.4 | SpectralPointsOfPlacedTensors §5.1 | Yes | Yes | Price at zero is zero and one-site prices vanish |
| 6.2 | ArithmeticTensorPricesPartII §9.3(b) | Yes | Yes | Euclidean planar price system over every characteristic-zero field; line 922 |

The introductory references to SpectralPointsOfPlacedTensors §§1.1–1.3 and the two-point Check's reference to §5.3 resolve respectively to grouping, labels, placements and restriction of systems. ArithmeticTensorPricesPartII §8.4 is the stated dual-test-price comparison, not a consumed existence theorem. Other prose comparisons resolve as recorded in the ownership discussion. No `Needs` paragraph uses a later roadmap, a shorthand supplier id, a nonexistent section, a consumer note, or an unexplained alternative route.

The dependency check returned:

```text
depcheck: 60 roadmaps, 214 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 57ac747d4222 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Wording, arrangement, research and scope

I compared the 15 sampled passages and five additional passages from 1.1, 3.2, 3.4, 5.2 and 7.1 with the source definitions or proofs, and inspected the formal definitions' reuse separately. No expressive prose passage, copied table or list of exercises was found. The common formulas and short definitions express the same mathematical data. Formal declaration adaptation is identified for human licence review below.

OAI26lib accounts for 34 of the 36 numbered locator paragraphs; the other two explicitly report no counterpart. It has a module/import structure rather than a book's contents. I compared that structure with the roadmap and also opened OAI26TCD's printed contents (p. 7). The manuscript's sections 2 and 7 are not reproduced section by section. The formal development's shared progression is explained by actual dependencies: contexts feed runs (1.4→2.2), extension lines feed stability and packing (3.1→3.2→3.3–3.5), costs feed strips and recipes (4.3→5.2, 5.3→5.4, then 6.1–6.2), and recipes/messages/testers feed detector exclusion (6.2→6.3→7.3→8.7). The roadmap adds base change and general abelian shears and organizes the final obstruction around these mathematical requirements. No source-arrangement defect was found.

Source independence: 20 passages compared with 1 source, OAI26lib, with no copied expressive prose found; largest share OAI26lib, 34 of 36 numbered locator paragraphs. Its module/import structure and OAI26TCD's printed contents were compared; the dependency order explains the shared progression and the organization is independent.

Research link: OpenAI (2026) uses the rank-test obstruction in its formal route to the Tate conjecture for divisors: OAI26lib, `Assembly/TateSurface.lean`, `SurfaceTate.Exclusion.functionBSD`, lines 214–219, consumes `Coding.Theorem.functionBSD`. This checks the README's connection, not the correctness of that entire downstream development.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the publication, personal-mathematics and importance/fit tests for openai/math's tensor geometry and RankTests development. Its field is algebra. The headline constructions occur in that formal development; finite-dimensional modules, matrices and coordinate tensors at the pins provide the lowest layer.

## Not verifiable

No sampled source text or requested locator was inaccessible. OAI26lib was read as text; its separate development was not rebuilt. Elaboration here checks the signatures, not the proofs represented by `sorry`. The manuscript and formal library are unrefereed; the scope decision above addresses that fact.

The available material does not identify a separate package author's personal name for an independent identity comparison. The downstream surface package's complete design is not present in this checkout; its prospective use is verified against the named formal consumer instead. No unverified consumer interface is used as a prerequisite.

Semantic-search failures and its incomplete coverage were not treated as absence evidence. The duplication conclusions use direct searches and opened pinned/current declarations.

Automatic checks set aside as false positives: `Tuple.ofMatrices`, `Tuple.withOps` and `Vault.Corrects` are defined in `packages/RankTestsAndBlockApproximation/Suggested.lean:88,107,558` and occur in the successful 60-declaration signature check.

## Source issues

- none

## For the human reviewers

- `packages/RankTestsAndBlockApproximation/Suggested.lean:113,452,529` adapts tuple nearness, `Slot` and `Vault` from OAI26lib's `RankTests/Approx.lean`, `FrobeniusGraphDetection/Test.lean` and `RankTests/Theorem.lean`. The repository's `lean/LICENSE` is Apache-2.0. Please assess the attribution requirements for these formal definitions.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "a3b909789e51f20c84c571f8de79edad546e1cc7", "job": "REV-PKG-RankTestsAndBlockApproximation~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
