# Review of RankTestsAndBlockApproximation (pull request #7661 at 1531293)
**Verdict:** accepted

**Summary.** Accepted: no blocking defect was found in the mathematical statements, supplier contracts or Lean signatures. One small correction to the pull-request description and one format note remain from the previous review; neither blocks acceptance. The adaptation of declarations from the external formalisation remains a licence question for the human reviewers.

## C01 — The description misclassifies two comparison roadmaps as consumers

The Dependencies paragraph says, “Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite.” PlanarPricesInPositiveCharacteristic and StructuredBlockOperators are open roadmaps, but `TauCetiRoadmap/RankTestsAndBlockApproximation/README.md`, lines 919 and 934, names them for comparison only. Neither supplies or consumes the results here.

Replace that sentence with: “Roadmaps on main are cited by name; the two open suppliers appear in the merge order below, PlanarPricesInPositiveCharacteristic and StructuredBlockOperators are named for comparison only, and the remaining open roadmaps are consumers.” Previous C01: not repaired; the quoted sentence is unchanged.

## N01 — Section 8.6 names a summation index absent from its formula

In `TauCetiRoadmap/RankTestsAndBlockApproximation/README.md`, line 826, delete “and t over the tags”: Δ sums over j and θ, and its tags are determined by j and i. Previous N01: not repaired; the quoted phrase remains.

## Verified sound

The earlier review had no findings. Its head is this head, so there are no intervening repairs to assess. This review rechecked the whole README and Lean file. The nine admitted declarations cover stability, propagation, the three recipe-exclusion forms, reader exclusion, tester exclusion and the two detector-exclusion forms. Section 8.7(c) is the stated composition with 6.2.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| 1.1 tuples and exact sequences | Empty alphabet; nilpotents E₀₁, E₁₀; zero operator | Swap conjugates E₀₁ to E₁₀; ranks 1 = 1, versus 0. Empty-alphabet dimensions 0 ≠ 1 forbid an isomorphism. | Consistent | none |
| 1.2 nearness | J₃ versus J₂ ⊕ J₁; S = span(e₁,e₃); δ = 1/3 | Agreement on S; 3 = 2 + (1/3)·3. J₃e₁ = e₂ ∉ S. | Invariance correctly unnecessary | none |
| 1.2 composition, symmetry, negative errors | Identity maps; S = span(e₁), S′ = span(e₂) in k² | Intersection dimension 0 = 1 + 1 − 2; total error 1. Negative δ gives 2 > 2 + 2δ. | Bounds and signs consistent | none |
| 1.3 approximability | Empty product; J₂ template degenerating to two zero one-dimensional ends | Empty dimension 0 ≤ e·0 for every e; J₂ rank 1, split operator rank 0. | Exact-sequence rule does real work | none |
| 1.4 linear contexts | One scalar letter 3, coefficient 2; identity-only coefficient E | Output 6 = 2·3; identity-only output E ⊗ I_dim(V). | Operator and constant slots distinguished | none |
| 1.5 finite-family ranks | All-ones 2×2 matrix ⊗ I₂; empty families; opposite rank-one diagonal matrices | Tensor rank 2 = 1·2; empty tensor rank 1, empty block rank 0; ordinary sum rank 0 versus block rank 2. | Product and sum conventions consistent | none |
| 1.6 base change | Rational J₂ and J₃-nearness witness extended to ℂ | Rank 1 = 1; dimensions 3 = 3 and 2 = 2; near bound remains 3 ≤ 3. | Rank, dimension and error preserved | none |
| 1.7 lightness | Constant one-dimensional letters; three spectator copies | Repertoire size 1 ≤ n⁰ = 1; error 0 ≤ n⁻³⁰; spectator tuple dimension 3 = 3·1. | Nonvacuous examples | none |
| 2.1 gates, programs, runs | Two cells; workspace size 3; templates of dimensions 1 and 2 | Repertoire dimensions 3,6,6,12 sum to 27 = 3·3²; scalar product gate gives 6 = 2·3. | Native multilinearity matches run | none |
| 2.2 approximation of runs | Two cells each of error 1/10; no cells | Error budget 1/10 + 1/10 = 1/5; empty sum 0, workspace-only repertoire size 3. | Sum of cell errors | none |
| 2.3 parallel products | Two rank-one projections on k²; empty product | Rank fraction 1/4 = (1/2)²; empty product identity has fraction 1. | Nonempty register hypothesis retained | none |
| 2.3 coefficient twists | 𝔽₄, ω² = ω+1, σ(x)=x², coefficient and letter ω | Untwisted coefficient gives ω·ω²=1; σ(ω·ω)=ω; twisting both gives ω²·ω²=ω. | Gate coefficients must twist too | none |
| 3.1 line degeneration | Extension E_x on k²; x=2 over ℚ; x=0 | diag(2,1)E₁(0,1)=(2,0)=E₂diag(2,1)(0,1); reverse direction gives (4,0)≠(1,0). At 0, ranks 0 versus 1. | Direction correct | none |
| 3.2 depth and stability | Template J₂; split ends; zero-dimensional tuple, e=−1 | Template depth 0; split ends depth 1; zero-dimensional bound 0 ≤ 0+(−1)·0. | Degenerate errors consistent | none |
| 3.3 stability headline | J₂ repertoire and zero operator on k² | Exact sequence gives approximation error 0 and degeneration depth 1; one copy suffices. | No mismatch with inductive closure | none |
| 3.4 packing | One dimension-one template, ten copies, s=1, δ=0 | r=10, packed template dimension 2≤3; r·2=20≤2·10; perturbation rank 0≤0. | Bounds consistent | none |
| 3.5 propagation headline | Rank≤1 condition; L=D=I₂ over 𝔽₂ and ℚ | Over 𝔽₂, rank(L+D)=0 but rank L=2; over ℚ, det(L+2D)=9≠0. | Infinite-field rank Check correctly scoped | none |
| 4.1 price systems | Binary wire length 3, wire dimension 4; unit-square sites | Cost 6 = 3·log₂4; √2≤shared-bit price≤3. | Supplier normalisation matches | none |
| 4.2 layouts and matrix costs | All-ones 2×2 matrix at two sites distance 1; one-site placement | Rank 1 gives cost 0 = log₂1; counting four entries would give 2. One-site cost 0. | Wrong entry-count model excluded | none |
| 4.3 cost calculus | Identity on k² and k⁴, both crossings length 3 | Combined cost 9 = 3·log₂2 + 3·log₂4; an empty register instead gives zero tensor and cost 0. | Nonzero/nonempty hypotheses needed | none |
| 4.4 closure | Polynomial curve x↦(x,1) over 𝔽₂ | Nonzero-parameter image {(1,1)}; polynomial X₀−1 vanishes there but is 1 at (0,1). | Infinite-field hypothesis essential | none |
| 5.1 strips | Identity; bits B=4000 | Excess 0 = cost−3(bits A+bits B); squared height 1000/4000=1/4. | Normalisation consistent | none |
| 5.2 excess bounds | Four rectangle corners; low-rank error; y=2 | Star length 1+3+√10≈7.162<10; logarithmic defect −2000+1000=−1000≤0; √5≤3. | Constants have slack | none |
| 5.3 shear identity | All pairs in ℤ/2 and ℤ/3 | sh·back⁻·sh=(-y,x) on all 4 and 9 pairs; (0,1)↦(2,0) over ℤ/3, versus unnegated swap (1,0). | Sign correct | none |
| 5.4 no cheap shear | bits G=1000, height squared=1 | Lower cost 2000√82≈18110.770; required lower bound 18100 exceeds upper bound 18075. | Strict contradiction retained | none |
| 6.1 recipes | Empty word; two scalar stages 2,3; exact comparison maps | Empty product I has excess 0≤15; product 6=2·3; exact intertwining defect rank 0≤0; 14≤15. | Order and constants consistent | none |
| 6.2(a) recipe exclusion headline | G=(ℤ/2)^2000, S singleton, empty recipe, R=I, size-one repertoire | bits G=2000; 3≤4; rank(sh−I)/#G²=(1−2⁻²⁰⁰⁰)/2>τ. | Hypotheses realizable; excluded approximation indeed fails | none |
| 6.2(b) descent headline | Matrices over ℚ extended to ℂ | J₂ ranks 1=1; zero defects 0=0; repertoire dimensions unchanged 1=1. | All exclusion data transport | none |
| 6.2(c) characteristic-zero headline | Same empty-recipe instance over ℚ | 3≤2² and normalized error (1−2⁻²⁰⁰⁰)/2>2⁻²⁰⁰⁰; characteristic-zero supplier covers ℚ. | Not a vacuous specialization | none |
| 6.3 reader exclusion headline | J=ℤ/2, S=k²; perfect reader (I₂,0); empty S | At the selected symbol ranks 2≥2 and 0≤0; empty S makes both ranks 0, hence is explicitly excluded. | Nonempty hypothesis necessary | none |
| 7.1 affine-plane book | n=2, F=𝔽₄ | 16 lines + 32 point cells = 48 = 3·2⁴; two distinct slopes meet in one point. | Cell count matches later exponents | none |
| 7.2 testers and largeness | α=0, D=K₀=r=0, n=2^500; α=1 | cap=1; third term n⁻⁴=2⁻²⁰⁰⁰; last term 0. For α=1, n⁴2ⁿ>τ. | Correct threshold and gap range | none |
| 7.3 no-tester headline | Empty row set; n=2 bound; empty message register with nonempty rows | Same array demands 1−n⁻¹⁰≤ρ≤α; largeness term ≥255/4>τ. Empty register has ρ=0<1−n⁻¹⁰. | Degenerate cases covered by route | none |
| 8.1 slots and scores | Full test, C=k, q=1, two indices; empty indices; all-H with H=0 | Full output dimension 4, denominator 4, score 1; empty output 0/0=0; all-H output rank 0. | Total-function convention consistent | none |
| 8.2 vaults, words, working detectors | Idempotents e=0 and e=1; constant word 1; n=0 | Injectivity of multiplication by 0 forces N=N⁺=0; for n=2 sum is 4; n=0 word is 1×1 identity. | Empty word distinguished from sum | none |
| 8.3 detector base change | Full test over ℚ and ℂ, q=1, two indices | Both output dimensions 4 and denominators 4 give score 1; δ-gap inequality unchanged. | Faithful flatness supports transport | none |
| 8.4 observation | A=k, projection onto first coordinate; A=ℂ over ℝ, real-part projection | On span(e₁), p(e₁)=1; wrong projection gives 0. Over ℝ, p(i)=0 though ℂi=ℂ·1. | Algebraic closure excludes wrong model | none |
| 8.5 cuts | Δ=id on k², X=Y=k²; h=0 | Identity cut has kernel dimension 0≤0 and rank 2≤2; zero cut has domain dimension 0 and kernel dimension 0. | Dimension bounds consistent | none |
| 8.6 compression | Full test, q=0, C=k, two indices; ε=0,1/4,1/2,−1/4 | h=2=vacuum rank; b=5≥1; product bounds 0≤0, 5/16≤1, 3/4≤2; negative ε gives −3/16>−1. | Nonnegative error essential | N01 |
| 8.7(a) detector exclusion headline | δ=b; empty I; q=0,K₀=1 | α=max(0,0)=0; empty-I gap requires δ≤0; h≤n·#I≤n². | Gap and workspace hypotheses agree | none |
| 8.7(b),(c) uniform detector headline | Fixed q=0,c=1,d=1,δ=5,K₀=1; base change | b=5 and α=0 for every such detector; both fields give d=1,c=1, independent of coefficients. | Uniform n precedes C,D in Lean | none |
| C01 description | Open roadmap classifications | Two suppliers, two comparison-only roadmaps; comparison-only count 2≠0. | Description needs correction | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | SpectralPointsOfPlacedTensors §4.3 | yes, #6836 ccb2323 | yes | labels and wire normalisation |
| 4.1 | SpectralPointsOfPlacedTensors §5.1 | yes, same head | yes | compatible price systems, zero convention |
| 4.1 Checks | SpectralPointsOfPlacedTensors §5.3 | yes | yes | two-point rank price |
| 4.2 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | placed tensors and products |
| 4.2 | SpectralPointsOfPlacedTensors §4.1 | yes | yes | price axioms |
| 4.2 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | system at finite sites |
| 4.3 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | product of placed tensors |
| 4.3 | SpectralPointsOfPlacedTensors §1.4 | yes | yes | contraction as restriction |
| 4.3 | SpectralPointsOfPlacedTensors §4.1 | yes | yes | restriction and product laws |
| 4.3 | SpectralPointsOfPlacedTensors §4.4 | yes | yes | ordinary-sum bound |
| 4.3 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | coherent placements |
| 4.4 | SpectralPointsOfPlacedTensors §3.1 | yes | yes | polynomial-curve closure, infinite field |
| 4.4 | SpectralPointsOfPlacedTensors §4.5 | yes | yes | price bound on closure |
| 4.4 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | fixed-site price system |
| 6.2(c), Layer 6 Dependencies | ArithmeticTensorPricesPartII §9.3(b) | yes, #6991 571f6d5 | yes | characteristic-zero Euclidean system |
| 1.1, 3.1; ownership | QuiverRepresentations §§1.1, 4.1 | yes, main | yes | path-algebra representations; arrow-extension comparison |
| 5.3 | ElementarySubgroupsOfChevalleyGroups §0.3 | yes, main | yes | Weyl matrix, with specified transpose convention |
| Conventions; ownership | ArithmeticTensorPricesPartII §8.4 | yes | comparison only | dual-test prices |
| Ownership | PlanarPricesInPositiveCharacteristic §§4.3, 6.4(c) | yes, #7654 | comparison only | positive-characteristic price existence not consumed |
| Ownership | AsymptoticSpectra §3.2 | yes, main | comparison only | two-matrix flattening-rank route, not finite-family target |
| Ownership | SchurWeyl Layer 10 | yes, main | comparison only | invariants under simultaneous conjugation |
| Ownership | CocliquesColouringsAndTheta §6.2 | yes, main | comparison only | Kronecker rank inequality |

Downstream use: characteristic-zero recipe exclusion, 4 clauses: field and characteristic zero → Mathlib `Field`, `CharZero`; recipe and approximability → 1.3, 6.1, 6.2 `RecipeExclusion`; compatible Euclidean prices → SpectralPointsOfPlacedTensors §5.1; their existence → ArithmeticTensorPricesPartII §9.3(b). Lean witness: `recipeExclusion_of_charZero`, elaborated with its characteristic hypothesis.

Downstream use: no tester, 6 clauses: recipe exclusion → 6.2; programs and ranks → 2.1; lightness → 1.7; gap and numerical largeness → 7.2; finite field of cardinality n² → explicit existential in `not_isTester`, with Mathlib `GaloisField` for prime n; finite registers → `Fintype`. The elaborated statement retains all six clauses and assumes no extraneous characteristic restriction.

Downstream use: the uniform detector obstruction for the stated DivisorClassesOnSurfacesOverFiniteFields consumer, 8 clauses: field/algebraic closure → Mathlib; exclusion over that closure → 6.2; coefficient dimension d → `FiniteDimensional`, `Module.finrank`; detector arity and c columns → 8.1; vault, words, correction, gap and affine reading → 8.2; lightness → 1.7; base change and compression → 8.3–8.6; n≥n₀ uniform in detector coefficients → 8.7(b). The elaborated `exists_forall_not_works` quantifies n before C and D, retaining `Nonempty M` and finite-dimensional C.

- Source checks: all 15 seeded sections checked against their stated OAI26lib declarations or, for 1.6, its explicitly supplied base-change derivation; additional checks in 1.3, 3.1, 4.2, 5.1–5.2, 8.1 and 8.6. Manuscript comparisons checked at OAI26TCD Definitions 2.2–2.6, Theorem 2.7 (pp. 8–9), Definition 2.11/Lemma 2.12 (p. 10), Definitions 2.15–2.19 and Theorem 2.20/Lemma 2.21 (pp. 14–15).
- Pinned library evidence: 17 declaration locators recorded from the files opened: TauCeti/LinearAlgebra/Matrix/Rank.lean:339,712,723,876,919; TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean:87,101,129; TauCeti/RepresentationTheory/Quiver/Representation/ArrowExtension/Basic.lean:44,137; TauCeti/RepresentationTheory/Quiver/Representation/ArrowExtension/Classification.lean:191; Mathlib/RepresentationTheory/AlgebraRepresentation/Basic.lean:50; Mathlib/LinearAlgebra/Dimension/Constructions.lean:374; Mathlib/FieldTheory/IsAlgClosed/Basic.lean:484,493; Mathlib/RingTheory/Flat/Basic.lean:132; Mathlib/Algebra/Order/Ring/Pow.lean:99.
- Supplier audit: 22 citation rows resolved above; the five simple price-interface definitions agree with the supplier's Lean declarations. Roadmap, board-package and pinned-library object searches found no second owner of the finite-family ranks, tuple approximation or detector obstruction.
- Lean: target elaboration exited 0 with only nine `sorry` warnings. All 59 `#check @name` signatures were compared; no lost binder or quantifier mismatch. None of nine targets closed under `simp`, `rfl`, `infer_instance` or `assumption`; no direct library match was found.
- Dependency output: `depcheck: 65 roadmaps, 232 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; open suppliers resolved at #6836 ccb2323 and #6991 571f6d5.
- Automatic checks: all passed, including targeted build and supplier-gap check; none set aside. New folder, no changed fingerprints, no changes outside it; `core = true` matches its algebraic content.
- Filed text: none found.

Overlap check: read PlanarPricesInPositiveCharacteristic (#7654), ArithmeticTensorPricesPartII (#6991), SpectralPointsOfPlacedTensors (#6836), ArithmeticTensorPrices (main, #5447 and #7654), and BilinearComplexityAndBorderRank (main), covering all three closest-roadmap lists. Shared price systems belong to SpectralPointsOfPlacedTensors §5.1; their characteristic-zero Euclidean existence belongs to ArithmeticTensorPricesPartII §9.3(b). Both are cited. Bilinear tensor border rank, valued tensor prices and positive-characteristic planar prices are distinct from the tuple approximation and exclusions owned here. No conflicting ownership found.

Source independence: 23 passages compared with 2 sources, including the 15 seeded sections and six additional definition/proof passages; no non-forced prose copying found. OAI26lib occurs in all 36 labelled locator paragraphs (some explicitly record that an added result has no library counterpart). The eight layers do not reproduce the source's module layout or the manuscript's contents: the tuple material is split by approximation and degeneration, and the price, recipe, decoding and compression inputs are arranged by their dependencies. Sections 6.1, 7.3 and 8.7 force the final order. Formal declaration reuse is referred below.

Research link: OpenAI (2026), OAI26TCD §2 and OAI26lib RankTests/Theorem.lean, place rank-test obstructions in the proposed route to the Tate conjecture for divisors. This roadmap supplies the library-form detector obstruction; its comparison distinguishes the manuscript formulation and its positive-characteristic price input. 

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, RankTests, 25d68c0, unrefereed), which carries the headlines of Layers 3, 6, 7 and 8. Field: mathematics (linear algebra). Authors OpenAI; none matches CBirkbeck. Lowest rung: Mathlib matrix ranks, Tau Ceti `kroneckerPi` and arrow extensions.

## Not verifiable

- OAI26lib was read as source text, not rebuilt against its own toolchain; it is not a pinned dependency of this repository.
- Unsampled declaration locators in Compression/Link.lean, Correct.lean and Charged.lean were not individually certified; the README's corresponding statements and routes were read and checked mathematically.
- The natural-language library search returned service errors; duplication conclusions use the pinned-source searches and opened declarations instead.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- `Suggested.lean` adapts `Vault`, goodness, correction, gap, words, affine reading and `Works` from openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Theorem.lean at 25d68c0. Confirm licence and attribution requirements for this reuse.
- Tuple approximation, depth, tester and slot/test declarations also follow that repository's Approx.lean, MatrixTuples, Decoding and FrobeniusGraphDetection/Test.lean. Its ownership is OpenAI; these formal declarations need the same licence assessment.
