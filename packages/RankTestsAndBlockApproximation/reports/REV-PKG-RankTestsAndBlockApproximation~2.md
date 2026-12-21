<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40912#issuecomment-7906033477 -->
Review (codex) of 50b920c

Verdict: needs_changes

**Source independence:** 20 passages compared with OAI26lib, no copied expressive prose found; largest share OAI26lib, 34 positive source locators among 36 numbered locator paragraphs. Its module/import structure and OAI26TCD's section structure were compared: the mathematical dependency order explains the shared progression, and no independent source-arrangement defect was found.

**Research link:** OpenAI (2026) uses the rank-test obstruction in its formal route toward the Tate conjecture for divisors: OAI26lib, `Assembly/TateSurface.lean`, `Coding.Theorem.functionBSD` and `SurfaceTate.Exclusion.functionBSD` (lines 214–219 for the latter's input). This verifies the README's stated connection, not the correctness of that entire downstream development.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the publication, personal-mathematics and importance/fit tests for openai/math's tensor geometry and RankTests development. Its field is algebra. The headline constructions occur in that formal development; finite-dimensional modules, matrices and coordinate tensors at the pins provide the lowest layer.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The new scaling-map Check does not distinguish the two directions in characteristic three.

   The negative control in “Direction of φ” in 3.1, `packages/RankTestsAndBlockApproximation/README.md:273`, says that φ is not a map E₂ → E₁, although the standing conventions allow every field. Take k = 𝔽₃, U = V = k, both operators zero and c = 1, exactly as the Check permits. Here 2 is nonzero and 2⁻¹ = 2. For every (u,v), φ(E₂(u,v)) = (4v,0) = (v,0) = E₁(φ(u,v)). Thus φ actually is an isomorphism in the reverse direction too. At the Check's vector (0,1), its purportedly different values (4,0) and (1,0) coincide. In characteristic two, the chosen x = 2 is zero and the inverse-direction assertion also falls outside 3.1(a).

   Begin this Check “Over k = ℚ, on one loop …”. This changes only the example, retaining the general theorem and the corrected direction E_c → E_(x·c). Over ℚ its forward composites at (0,1) are both (2,0), its reverse composites are (4,0) and (1,0), and the inverse map (u,v) ↦ (u/2,v) has both reverse composites equal to (1,0). The previous finding about the theorem's direction is repaired; this finding concerns the additional Check.

**Summary.** Changes are needed for one new false Check: the scaling-map negative example needs a specified coefficient field. All four previous findings and the previous small correction are repaired. The headline signatures elaborate and the dependency checks pass; there are no small corrections or format notes in this round.

## Verified sound

### Previous findings and changed passages

I first checked each previous finding against the repaired text, then reviewed the changed passages and searched the rest of the package for the same boundary and direction patterns. The previous report supplies computed rows for all 36 numbered sections; I retain that evidence only for untouched, unseeded material. I freshly reviewed all 15 targets in this round's sample, the five changed sections, all headline signatures, current supplier citations and overlap scopes. There are no maintainer notes or supplier additions.

| Previous remark | Repaired passage in `packages/RankTestsAndBlockApproximation/README.md` | Status and verification |
| --- | --- | --- |
| F01, scaling direction | 3.1(a), line 257: “the map φ(u, v) = (x·u, v) is an isomorphism E_c → E_(x·c)” | Repaired. Both composites are (xUu + xcv,Vv). The added negative Check needs R01. The ownership paragraph states only the symmetric isomorphism class and is correct. |
| F02, zero-length words | 8.2, line 759: “For n ≥ 1 this sum is zero exactly when z = 0. For n = 0 every input has sum zero” | Repaired. The sum is n²z in ℤ, and the empty word is [1]. The remaining word uses do not silently assume a nonempty index set. |
| F03, empty full-test score | 8.3, line 775: “For ι nonempty” and “For ι empty both scores are 0” | Repaired. Scores are 36/9 = 4 for dim C = 2, q = 1, #ι = 3, and 0/0 = 0 for empty ι, before and after extension. The full-test Check in 8.6 has nonempty I in that section's hypotheses. |
| F04, product-error sign | 8.6, line 854: “for 0 ≤ ε ≤ 1/2”; route (b), line 841: “for some ε ≥ 0 (here ε = n^(−20))” | Repaired. The differences and upper bounds are 0 ≤ 0, 5/16 ≤ 1 and 3/4 ≤ 2 at ε = 0, 1/4 and 1/2. The negative control gives −3/16 > −1. |
| C01, empty rows in the no-tester route | 7.3, line 685: “If R is empty, the only array is the empty one” and “So R is nonempty.” | Repaired. Both tester clauses apply using d = 1; Bernoulli gives the stated contradiction before the parallel-product theorem is used. At n = 2 the lower bound is 255/4; at n = 4 it is 65535/16, both greater than τ. |

The general-field exclusions keep the price-system or recipe-exclusion hypothesis where needed. No good-prime restriction, algorithmic deliverable, sorry'd data, `set_option`, package import, machine path, unowned supplier gap or re-planning of a roadmap on main was found. The finite-family rank statements extend the two-matrix inputs rather than replacing their owner. The mathematical subject supports `core = true` in `metadata.toml`.

### Computed adversarial instances

These are computations and separating controls, not proofs of the universal theorems. Together with the retained computed rows for untouched material, they cover this round's sample, the repairs and every headline. Real division at zero has the package's total-function convention.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.3 approximability | Empty product at e = −1; J₂ template and its split ends | Zero-dimensional inequality 0 ≤ 0; ranks of J₂ and the split zero operator are 1 and 0 | Empty products allow negative error only in dimension zero; extension rule has content | None |
| 1.5 finite-family ranks | All-ones 2 × 2 matrix A and identity B of size 2; empty families | rank(A ⊗ B) = 2 = 1·2; block-sum rank = 3 = 1+2; empty tensor rank 1 = empty product; empty block rank 0 = empty sum | Correct, also in characteristics 2 and 3 | None |
| 2.1 runs and repertoire size | Two cells, workspace size 3, template dimensions 1 and 2 | Template dimensions 3,6,6,12; sum 27 = 3(1+2)² | Workspace factor and product convention agree | None |
| 2.2 approximable runs | Empty cells, singleton workspace, scalar gate 2 over ℚ; one cell | Run [2] has rank 1; empty-cell approximation error 0 = 0e; one-cell error e = 1e | Empty cells do not require any input letter | None |
| 2.3 parallel products | Identity programs, nonempty M; empty parallel family; M empty and C singleton | Rank fractions 1·1 = 1; empty product 1 = 1; with empty M, fraction 0 differs from empty product 1 | Nonempty-M condition is necessary | None |
| 2.3 twists | 𝔽₄, ω² = ω+1, Frobenius σ, one-letter gate with coefficient ω and letter ω | Untwisted run at σL is ωω² = 1; σ(run at L) = σ(ω²) = ω; twisted coefficient ω² gives ω²ω² = ω | Coefficients, as well as input letters, must be transported | None |
| 3.1 repaired direction and new Check | c = 1, x = 2, zero diagonal operators, (0,1), over ℚ and 𝔽₃ | Over ℚ: forward 2 = 2, reverse 4 ≠ 1. Over 𝔽₃: forward 2 = 2, reverse 1 = 1 | The theorem is repaired; the new universal negative Check is false | R01 |
| 3.2 depth and stability | Repertoire {J₂}; zero tuple of dimension 2; zero-dimensional tuple at e = −1 | Nonzero points xJ₂ have rank 1; centre rank 0, reached at depth 1. Dimension-zero depth-0 inequality 0 ≤ 0 | Definitions distinguish degeneration from isomorphism | None |
| 3.3 normal form | Split ends of J₂ with error 0 | One copy, depth 1; centre rank 0 versus punctured rank 1 | Approximation and stable closure agree on the extension witness | None |
| 3.4 packing | s = 1, ten copies of a dimension-1 template; zero target | r = 10, b = 2, rb = 20 = 2d, b = 2 ≤ 3s; for d = 0 take r = 1, b = p = 0, all dimension bounds 0 ≤ 0 | Rounding and the zero case satisfy the stated inequalities | None |
| 3.5 propagation | Rank-at-most-one along xJ₂ over ℚ; L = D = I₂ over 𝔽₂ | Over ℚ ranks 1 off zero and 0 at zero. Over 𝔽₂ rank(L+D) = 0 but rank L = 2 | Line-closure hypothesis cannot be omitted | None |
| 4.2 layouts and cost | All-ones matrix and identity of size 2 between sites at distance 1 | Ranks 1 and 2 give costs 0 and 1; counting nonzero entries would wrongly give 2 for the first | Correct rank-based normalisation | None |
| 5.1 strips and excess | #A = 2, bits B = 4000, height 1/2, identity | Height²·bits B = 1000; cost 3(1+4000) = 12003; excess 12003−12003 = 0 | Strip constraints and baseline agree | None |
| 6.1 recipes | Empty list on nonempty registers; packed-letter bound | Recipe identity has excess 0 ≤ 15; bound from packing and repair is 1+3+10 = 14 ≤ 15 | Product order and constants agree | None |
| 6.2 recipe exclusion and descent | G = (ℤ/2)^2000, singleton S, w = 1, empty recipe, R = 0, δ = 0, constant identity letters | 3w = 3 ≤ 4; shear-difference rank 2^4000 > τ·2^4000 = 2^2000; ℓδ = 0. These ranks are identical over ℚ and ℂ | Nonvacuous instance; field-extension direction preserves the numerical data | None |
| 6.3 message obstruction | #I = 2000, J = ℤ/2, S singleton, all letters [1], w = 1, b = e = δ = 0 | bits(J^I) = 2000; 3 ≤ 4; matching rank 1 ≥ 1, nonmatching rank 1 is not ≤ 0 | A common constant repertoire cannot read every message | None |
| 7.2 largeness | α = D = K₀ = r = 0; n = 2^500; α = 1 control | cap = 1; third left side n^(−4) = 2^(−2000) = τ; final error 0. For α = 1 and n ≥ 2, n⁴2^n ≥ 64 > τ | Nonvacuous scale and substantive α < 1 restriction | None |
| 7.3 no tester, repaired empty-row route | R empty, n = 2 and 4; empty workspace | Empty rows force α ≥ 1−n^(−10); lower bounds 255/4 and 65535/16 exceed τ. Empty workspace gives ρ = 0 < 1−n^(−10) | Route establishes both nonempty registers before 2.3 | None |
| 8.2 constant words | z = 3, n = 0,1,2 | Integer row sums 0,3,12; word factor counts 0,1,4, with empty word [1] | Repaired qualification handles the junk value | None |
| 8.3 full-test base change | dim C = 2, q = 1, #ι = 3 or 0 | Nonempty scores 36/9 = 4 on both sides; empty scores 0/0 = 0 on both sides | Correct after repair | None |
| 8.4 observation | A = k, I = k·e₁, p projection to first coordinate; over ℝ, A = ℂ and p real part on ℂ·e₁ | Scalar case ker(p) ∩ I has dimension 0. Complex-action control: x = ie₁ and y = e₁ generate the same complex line, p(x) = 0, y ≠ 0 | Scalar criterion holds; the algebraic-closure hypothesis excludes the counterexample | None |
| 8.5 cuts | M = k², Y = M, X = k·e₁, Δ first projection, σ = id, h = 1; choose a = 0, β = id, p second projection | dim ker a = 1 = dim Y−dim X; for three registers and t = id, Ω = 0 has kernel dimension 3 = 3·1 and rank 0 ≤ 1 | Kernel bound allows the necessary loss; observation conditions hold | None |
| 8.6 compression | Full test, C = k, q = 1, #I = 2, e = 1; product perturbations | h = 4, b = 17, upper bound 68, defect 0, mask rank 4. Product differences at ε = 0,1/4,1/2 are 0,5/16,3/4 against 0,1,2 | Constants and repaired nonnegative-error hypothesis agree | None |
| 8.7 exclusions and uniformity | q = 0, b = 5, δ = 1; empty I; h = 0 | α = 4/5 < 1; nonempty I forces h ≥ #I > 0 and h ≤ 5#I. Empty-I gap would require 0+1 ≤ 0 | Empty carriers cannot evade the exclusion; uniform n precedes vault data in Lean | None |

### Sources and locators

All sampled locators were readable in the legally cached texts at openai/math commit 25d68c0. No author-flagged unverified locator remains. OAI26lib uses module/declaration locators, not printed theorem or page numbers; the numerical references below are extraction lines identifying the inspected declarations. The two references in `sources.toml` cover all cited works, and no new manifest entry was needed.

| Sampled section | OAI26lib location inspected | Hypotheses and support |
| --- | --- | --- |
| 1.3 | `Approx.lean`, `App`, `App.iso`, `App.mono`, `App.copies`, lines 89–113 | Same five closure rules, real error, finite products and nonempty replication; positivity follows by the stated induction. |
| 1.5 | `Decoding/Gang.lean`, `frac_parallel`, lines 68–94; `Decoding/Letters.lean`, `no_letters` and its block/rank inputs | These are uses of the rank identities, as the locator says. The README supplies its own finite-family factorisation argument; it does not pretend these are numbered finite-family theorems in the cited modules. |
| 2.1 | `MatrixTuples/Gate.lean`, `Gate`, `run`, `catalog`, `out_dim`, `size`, lines 30–38, 94–113 | Finite cells, workspace and alphabet; arbitrary output alphabet; product of individual cell dimensions and workspace factor agree. |
| 2.2 | `MatrixTuples/Gate.lean`, `hole`, `coeff`, `eval`, `iso`, `mixed`, `app`, lines 52–150 | One-variable context induction gives #C·e; no nonempty-cell hypothesis is smuggled in. |
| 2.3 | `Decoding/Gang.lean`, `parallel`, `frac_parallel`, `gang`, `twist`, lines 52–131 | Nonempty memory is explicit for parallel fractions. Twisting conjugates the gate coefficients. |
| 3.2 | `MatrixTuples/Border.lean`, `Border`, `Stable`, `near`, `mono`, `pi`, `split`, `Stable.pi`, lines 31–135 | Arbitrary fields, punctured lines, common-copy products and depth increment agree. |
| 3.4 | `MatrixTuples/Pack.lean`, `Packed`, `pack`, `Packed.of_onto`, `Packed.of_border`, lines 47–54, 96–183 | Split surjection, common error port, b ≤ 3s and rb ≤ 2d agree, including d = 0. |
| 3.5 | `MatrixTuples/Pack.lean`, `Border.propagate`, lines 186–200 | The property is on fixed-size matrices; packed base and punctured-line closure are both hypotheses. |
| 4.2 | `Rectangles/Market.lean`, `price`, `mat`, `cost`, `leg`, `pair`, lines 29, 85–89, 163–167; `Tensor/Layout.lean`, `Layout` | Source uses dual-test prices; README explicitly changes the price input to the resolved price-system supplier and derives the needed cost laws. |
| 5.1 | `Rectangles/Strip.lean`, `Strip`, `coords`, `straight`, `zone`, `excess`, lines 33–62 | Length 3, squared-height constraint, altitude 1000 and subtraction of 3(bits A + bits B) agree. |
| 6.1 | `Rectangles/Recipe.lean`, `stage`, `recipe`, `recipe_repeat`, `recipe_near`, `recipe_polynomial`, `recipe_packed`, `recipe_app`, lines 31–145 | Finite summation register, nonempty A and B in the excess theorem, infinite k for line specialisation, common rank-error port and constants agree. |
| 7.2 | `Decoding/Tester.lean`, `Tester`, lines 38–44; `Decoding/Numbers.lean`, `cap`, `Large`, `often_large`, lines 28–77 | Both tester clauses and the five inequalities agree; eventual largeness has 0 ≤ α < 1. |
| 8.4 | `Compression/Observe.lean`, `linked`, `sees`, `drop`, `observe`, lines 26–79 | Compatible module actions, finite k-dimension, commutative A and algebraically closed k are retained. |
| 8.5 | `Compression/Cut.lean`, `cuts`, `cut`, `cuts.op`, `cuts.high`, `cuts.low`, lines 39–113; `Compression/Link.lean`, `linked_matrix`, `linked_columns`, lines 26–61 | Source/target, linkage, observation, injectivity on X and truncated dimension difference agree. The range argument only needs finite-dimensional J, as the README's factorisation through J shows. |
| 8.6 | `Compression/Tensor.lean`, `box_finrank`, `box_inj`, `weave_unit`; `Algebra.lean`, `selector_inj`, `vacuum`, `action`; `Correct.lean`, `high`, `sound_word`; `Charged.lean`, `charged`, `low`; `Bounds.lean`, `product_gap`, `bound`, `dim_le`, `defect`; `Program.lean`, `atom`, `frac_operator`, `program`; `Proof.lean`, `dim_lower` | Checked all six clauses against these declarations. In particular `product_gap` (Bounds, lines 34–37) assumes nonnegative error, now stated in the route; `dim_lower` requires positive n. |

The source's prime-characteristic and exponent-two hypotheses on its final recipe theorem are explicitly distinguished in 6.2. The README's extension to general finite abelian groups uses its signed three-shear identity, and its characteristic-zero form uses the named supplier, rather than silently dropping those source hypotheses.

### Elaboration, signatures, headlines and padding

`lake env lean` on `packages/RankTestsAndBlockApproximation/Suggested.lean`, from the pinned content environment, exited 0 with exactly ten warnings that declarations use `sorry`, and no other warnings or errors. The required Tau Ceti object files were present; no build was necessary. The file's imports exist at the pins and contain no roadmap or other-package imports.

I reran the copy containing `#check @name` for all 60 named declarations and compared the elaborated types with the README. No needed section hypothesis is lost. In particular `Works` itself allows empty I and M, while the exclusion signatures explicitly retain nonempty M; `not_isTester` permits empty R and uses the repaired argument; the detector headlines retain finite-dimensional C, the field/algebra structures, and the correct uniform quantifier order. The three unresolved-name leads are local definitions at lines 88, 107 and 558.

| README headline | Sections | Signatures present |
| --- | --- | --- |
| Normal form and propagation | 3.3, 3.5 | `Approx.stable`, `AtDepth.propagate` |
| Recipe exclusion, field descent and characteristic zero | 6.2 | `recipeExclusion_of_hasEuclideanPriceSystem`, `RecipeExclusion.of_algebra`, `recipeExclusion_of_charZero` |
| Reading messages by rank | 6.3 | `not_forall_readsWith` |
| No tester for light letters | 7.3 | `not_isTester` |
| Detector exclusion and uniformity | 8.7 | `not_works_of_isAlgClosed`, `exists_forall_not_works`, `exists_forall_not_works_of_charZero_or` |

All ten admitted theorems were probed with `simp`, `rfl` and `infer_instance`, each required to close the goal. All ten still required `sorry`. Object searches and the inspected pinned declarations supplied no single-lemma `exact` proof of these conclusions. None merely unfolds a definition, computes a small case or mirrors a README Check. Every headline is present; the module documentation accurately explains why the intermediate multiple-leg layout costs are not encoded as stand-ins. Definitions retained in Lean have concrete bodies and serve the headline statements.

A further downstream probe specialising uniform exclusion to an arbitrary characteristic-zero field elaborated successfully. It chose n after q, column count, coefficient dimension, K₀, n₀ and positive δ, but before C, D, sign, vault, memory, alphabet or letters; applying `exists_forall_not_works_of_charZero_or` required no additional mathematical hypothesis.

### Pinned declarations and ownership

The following are directly opened pinned declarations, not conclusions inferred from the name-search service. A library path here is relative to that library's root.

| Object | Declaration and file/line opened | Relevant content |
| --- | --- | --- |
| Matrix rank | Mathlib `Matrix.rank`, `LinearAlgebra/Matrix/Rank.lean:132`; `rank_one`:168; `rank_submatrix`:358; `rank_add_rank_le_card_of_mul_eq_zero`:638 | Natural rank, reindexing invariance, and the dimension bound for a zero product. |
| Rank operations | Tau Ceti `Matrix.rank_map`, `LinearAlgebra/Matrix/Rank.lean:339`; `rank_add_le`:712; `rank_fromBlocks_zero₁₂_zero₂₁`:723; `exists_eq_mul_fin_rank`:876; `rank_le_iff_exists_mul_mul_eq`:919 | Field extension, two-block rank, factorisation through rank including zero, and rank comparison by matrices. |
| Matrix carriers | Mathlib `Matrix.kronecker`, `LinearAlgebra/Matrix/Kronecker.lean:273`; `Matrix.blockDiagonal`, `Data/Matrix/Block.lean:344`; `Matrix.mulVecLin`, `LinearAlgebra/Matrix/ToLin.lean:287` | Pair indexing, a family of same-format diagonal blocks, and column-vector action. |
| Finite Kronecker products | Tau Ceti `Matrix.kroneckerPi`, `LinearAlgebra/Matrix/Kronecker/Pi.lean:87`; `kroneckerPi_mul`:101; `kroneckerPi_one`:129 | Entrywise finite product, multiplication and identity; no finite-family rank theorem in this module. |
| Quiver extensions | Tau Ceti `QuiverRep`, `RepresentationTheory/Quiver/Representation/Basic.lean:49`; `arrowExtension`, `ArrowExtension/Basic.lean:44`; `arrowExtensionComplex_shortExact`:137; `arrowExtensionSection`:308; `exists_arrowExtension_iso_fixing_ends`, `ArrowExtension/Classification.lean:191` | Functors from paths to modules, no finiteness assumption; quotient first and subobject second; native classification supplies the extension, not the scaling degeneration. |
| Finite-dimensional linear algebra | Mathlib `Module.Finite`, `RingTheory/Finiteness/Defs.lean:121`; `Module.finBasis`, `LinearAlgebra/Dimension/Free.lean:343`; submodule dimension formula and rank–nullity, `LinearAlgebra/FiniteDimensional/Lemmas.lean:53,173`; `LinearMap.exists_extend`, `LinearAlgebra/Basis/VectorSpace.lean:289` | Finite generation and bases; intersections, kernels and extension of a linear form. |
| Products and exactness | Mathlib `LinearMap.pi`, `Algebra/Module/Pi.lean:88`; `LinearMap.prodMap`, `LinearAlgebra/Prod.lean:287`; generated `Function.Exact`, `Algebra/Exact/Basic.lean:40–43` | Coordinatewise maps; exactness at the middle term is a kernel/image condition, with injectivity and surjectivity separately required by the package. |
| Base change | Mathlib `LinearMap.baseChange`, `LinearAlgebra/TensorProduct/Tower.lean:654`; `Submodule.baseChange`:826; `Module.finrank_baseChange`, `LinearAlgebra/Dimension/Constructions.lean:374`; `Module.Flat.lTensor_preserves_injective_linearMap`, `RingTheory/Flat/Basic.lean:132` | Submodule base change is the image of the tensor-subtype map; field flatness provides injectivity. |
| Tensor and multilinear carriers | Mathlib `PiTensorProduct`, `LinearAlgebra/PiTensorProduct/Basic.lean:102`; `map`:484; `Basis.piTensorProduct`, `PiTensorProduct/Basis.lean:36`; `MultilinearMap`, `LinearAlgebra/Multilinear/Basic.lean:91`; `mkPiAlgebra`:1251 | Tensor bases and the changed semilinear parameter in the pinned multilinear API, correctly handled by `Gate`. |
| Free algebra and observation | Mathlib `FreeAlgebra`, `Algebra/FreeAlgebra.lean:167`; `lift`:368; `IsSimpleModule.finrank_eq_one_of_isMulCommutative`, `RepresentationTheory/AlgebraRepresentation/Basic.lean:50`; `IsCoatomic`, `Order/Atoms.lean:267` | The simple-module theorem explicitly assumes algebraic closure, finite dimension and the scalar tower. |
| Coordinate tensors | Tau Ceti `CoordTensor`, `LinearAlgebra/CoordTensor/Basic.lean:99`; `restrictLE`:251 | Format and coefficients, including zero dimensions; restriction by a Kronecker family. No site grouping is bundled. |
| Fields and arithmetic | Mathlib `IsAlgClosure.equivOfEquiv`, `FieldTheory/IsAlgClosed/Basic.lean:484`; compatibility with algebraMap:493; `GaloisField`, `FieldTheory/Finite/GaloisField.lean:67`; `card`:116; `finFunctionFinEquiv`, `Algebra/BigOperators/Fin.lean:577` | Automorphisms extend compatibly; the finite-field cardinality theorem takes prime p and nonzero extension exponent. |
| Bounds and limits | Mathlib `one_add_mul_le_pow`, `Algebra/Order/Ring/Pow.lean:99`; `tendsto_pow_atTop_nhds_zero_of_lt_one`, `Analysis/SpecificLimits/Basic.lean:189`; `Nat.exists_infinite_primes`, `Data/Nat/Prime/Infinite.lean:35` | Bernoulli applies to −n^(−10); eventual powers and unbounded primes supply the scale. |
| Normalisations | Mathlib `Real.logb`, `Analysis/SpecialFunctions/Log/Base.lean:47`; `EuclideanSpace`, `Analysis/InnerProductSpace/PiL2.lean:113` | Total logarithm and the L² metric, as required by bits and planar lengths. |

Object searches covered main, the indexed open roadmap heads, the board package index and the pinned libraries. Main has no existing RankTestsAndBlockApproximation roadmap to duplicate. AsymptoticSpectra §3.2 (`TauCetiRoadmap/AsymptoticSpectra/README.md:667`, route at 696) treats two-matrix ranks; finite families remain the extension here. QuiverRepresentations §§1.1 and 4.1 (`TauCetiRoadmap/RepresentationTheory/QuiverRepresentations/README.md:137,333`) supply representation and extension context. SchurWeyl Layer 10 concerns invariants of simultaneous conjugation; StructuredBlockOperators, open pull request #260, concerns Frobenius-norm block means (`TauCetiRoadmap/StructuredBlockOperators/README.md:62`); neither owns this approximation relation. CocliquesColouringsAndTheta §6.2 uses a Kronecker rank inequality for graph bounds, and StronglyRegularGraphsAndDesigns Layer 5 owns designs rather than the integer-array encoding here.

No dropped supplier id, conflicting revision, duplicate fully qualified headline name or supplier-addition collision was found. The two actual open suppliers are new roadmaps, earlier in the merge order: SpectralPointsOfPlacedTensors (#6836, head 811058e) and ArithmeticTensorPricesPartII (#6991, head 571f6d5). ArithmeticTensorPrices was read on main and at #5447/#7134 without consuming an open revision.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorPrices (main and #5447/#7134), NetworkCodingAndMulticast, BilinearComplexityAndBorderRank and InformationTheoreticCryptography; the results/headings list is empty. Placed tensors, prices and price systems belong to SpectralPointsOfPlacedTensors; characteristic-zero Euclidean price-system existence belongs to ArithmeticTensorPricesPartII. The other scopes share no owned construction with this package.

### Supplier-order and section audit

Every Needs line and supplier contract was read. The table resolves the cross-roadmap inputs; contextual and Check-only citations are identified separately. SpectralPointsOfPlacedTensors references below are to `TauCetiRoadmap/SpectralPointsOfPlacedTensors/README.md` at #6836; ArithmeticTensorPricesPartII references are to `TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md` at #6991. Line numbers exclude the display wrapper added by the reading service.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | SpectralPointsOfPlacedTensors §§1.2, 1.3, 4.1, 5.1 | Yes, lines 57,78,305,410 | Yes | Labels, placements, prices and compatible systems. |
| Formal statements | SpectralPointsOfPlacedTensors §1.1 | Yes, line 36 | Yes | Grouping multiple legs at a site is planned there, absent from the pinned carrier. |
| 3.1 | QuiverRepresentations §1.1 | Yes, main, line 137 | Yes | Context only; actual prerequisites are the named Tau Ceti extension declarations. |
| 4.1 | SpectralPointsOfPlacedTensors §4.3 | Yes, line 351 | Yes | Wire, tree and one-site laws. |
| 4.1 | SpectralPointsOfPlacedTensors §5.1 | Yes, line 410 | Yes | Price-system carrier and normalisation. |
| 4.1 Check | SpectralPointsOfPlacedTensors §5.3 | Yes, line 446 | Yes | Restriction to two points. |
| 4.2 | SpectralPointsOfPlacedTensors §1.3 | Yes, line 78 | Yes | Placed tensors and product coordinates. |
| 4.2 | SpectralPointsOfPlacedTensors §4.1 | Yes, line 305 | Yes | Invariance and nonnegativity. |
| 4.2 | SpectralPointsOfPlacedTensors §5.1 | Yes, line 410 | Yes | Evaluation at a finite placement. |
| 4.3 | SpectralPointsOfPlacedTensors §1.3 | Yes, line 78 | Yes | Products and ordinary sums. |
| 4.3 | SpectralPointsOfPlacedTensors §1.4 | Yes, line 96 | Yes | Contraction is restriction. |
| 4.3 | SpectralPointsOfPlacedTensors §4.1 | Yes, line 305 | Yes | Price axioms. |
| 4.3 | SpectralPointsOfPlacedTensors §4.4 | Yes, line 372 | Yes | Sum bound; the zero-scale and zero-tensor cases follow from the other cited laws. |
| 4.3 | SpectralPointsOfPlacedTensors §5.1 | Yes, line 410 | Yes | System laws on arbitrary finite sets of sites. |
| 4.4 | SpectralPointsOfPlacedTensors §3.1 | Yes, line 199 | Yes | Infinite-field curve lemma. |
| 4.4 | SpectralPointsOfPlacedTensors §4.5 | Yes, line 387 | Yes | Closure at a fixed placement. |
| 4.4 | SpectralPointsOfPlacedTensors §5.1 | Yes, line 410 | Yes | Price-system evaluation. |
| 5.3 Check | ElementarySubgroupsOfChevalleyGroups §0.3 | Yes, its README, Weyl and torus elements | Yes | Contextual transposed Weyl matrix; no dependency on its proof. |
| 6.2 | ArithmeticTensorPricesPartII §9.3(b) | Yes, lines 916–921 | Yes | Euclidean price systems over every characteristic-zero field. |
| Scope | QuiverRepresentations §4.1; SchurWeyl Layer 10; CocliquesColouringsAndTheta §6.2; StronglyRegularGraphsAndDesigns Layer 5 | Yes, main | Yes | Ownership comparisons, not hidden prerequisites. |
| Conventions and scope | ArithmeticTensorPricesPartII §8.4 | Yes, line 775 | Yes | Identifies the source's different dual-test price; explicitly not consumed. |

The dependency check returned:

```text
depcheck: 59 roadmaps, 207 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no upward edge, cycle or new supplier gap. PlanarPricesInPositiveCharacteristic is later and not consumed. The approximation-extraction Part II is described as proposed downstream work, not an available supplier. No supplier additions are recorded in `additions.json`.

### Downstream use

Downstream use: recipe exclusion, 7 clauses: finite abelian group and bit bound → 5.3, 6.2; nonempty spectator set → 6.1, 6.2; common repertoire and approximation → 1.1–1.3; ordered recipe and arbitrary terminal R → 6.1; size and cumulative-error hypotheses → 6.2; strict rank bound → 6.2(a), `RecipeExclusion`; characteristic-zero price input → ArithmeticTensorPricesPartII §9.3(b), 6.2(c).

Downstream use: no tester for light letters, 7 clauses: finite rows and arbitrary integer signs → 7.2; n² cells and finite-field book → 7.1; finite workspace and multilinear program → 2.1; common light repertoire → 1.7; both rank clauses with one nonzero d → 7.2; eventual largeness and suitable finite field → 7.2, Mathlib `GaloisField.card`; contradiction including empty rows → 6.3, repaired 7.3, `not_isTester`.

Downstream use: uniform detector exclusion, 8 clauses: finite-dimensional commutative coefficient algebra → 8.1; slots and finite test data → 8.1; vault, correction and gap → 8.2; positive gap and size/lightness bound → 8.2, 8.7; algebraic-closure transfer → 1.7, 8.3; compression → 8.4–8.6; n uniform in the numerical parameters → 7.2, 8.7(b), Mathlib `Nat.exists_infinite_primes`; characteristic-zero or conditional price-system input → 6.2, 8.7(c). The successful downstream Lean probe retains this order of quantifiers.

### Source independence and scope

I compared the 15 sampled passages with their formal-source locations, and five further passages from 1.1, 1.2, 3.1, 8.1 and 8.2 with `Approx.lean`, `MatrixTuples/Border.lean`, `FrobeniusGraphDetection/Test.lean` and `Theorem.lean`. Shared text is mathematical terminology, formulae and declaration names; no copied expressive prose or copied table/figure was identified. The adapted Lean declarations remain a human licence question below.

The formal development's module/import arrangement and OAI26TCD's section structure do not give an independent, freely chosen chapter sequence that the README follows. Its dependencies force approximation before program propagation and normal form; price laws before strips and shear; packing and shear before recipe exclusion; the book and recipe exclusion before no testers; observation and cuts before compression and detector exclusion. The quiver generalisation, field descent and signed-shear extension are organised around those targets. For unchanged unseeded prose, the earlier wording comparison remains applicable.

Source independence: 20 passages compared with OAI26lib, no copied expressive prose found; largest share OAI26lib, 34 positive source locators among 36 numbered locator paragraphs. Its module/import structure and OAI26TCD's section structure were compared: the mathematical dependency order explains the shared progression, and no independent source-arrangement defect was found.

Research link: OpenAI (2026) uses the rank-test obstruction in its formal route toward the Tate conjecture for divisors: OAI26lib, `Assembly/TateSurface.lean`, `Coding.Theorem.functionBSD` and `SurfaceTate.Exclusion.functionBSD` (lines 214–219 for the latter's input). This verifies the README's stated connection, not the correctness of that entire downstream development.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the publication, personal-mathematics and importance/fit tests for openai/math's tensor geometry and RankTests development. Its field is algebra. The headline constructions occur in that formal development; finite-dimensional modules, matrices and coordinate tensors at the pins provide the lowest layer.

## Not verifiable

No sampled source text or requested locator was inaccessible. OAI26lib was read as text; its separate Lean development was not rebuilt. The external source and manuscript are unrefereed, as recorded in the manifest; the maintainers' scope decision applies. The task does not identify a separate package author's personal name for an independent identity comparison. Licence consequences of adapting formal declarations require human assessment.

The available semantic-search record contains failed docstring queries; absence of a match there was not treated as evidence. Ownership conclusions use direct object searches and the opened texts. Elaboration checks types, not proofs of the admitted theorems.

Automatic checks set aside as false positives: `Tuple.ofMatrices`, `Tuple.withOps` and `Vault.Corrects` exist locally in `Suggested.lean:88,107,558` and are included in the successful signature elaboration.

## Source issues

- none

## For the human reviewers

- `Suggested.lean:452,529` adapts `Slot` and `Vault` from openai/math's `FrobeniusGraphDetection/Test.lean` and `RankTests/Theorem.lean` (OAI26lib). Its `lean/LICENSE` is Apache-2.0. Please assess the attribution and licence requirements for these adapted declarations.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "50b920c4a293bca37471561c4617c487b4847bcc", "job": "REV-PKG-RankTestsAndBlockApproximation~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
