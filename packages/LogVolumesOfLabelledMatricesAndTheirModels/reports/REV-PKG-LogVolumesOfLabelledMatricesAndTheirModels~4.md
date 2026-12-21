<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40784#issuecomment-7904709925 -->
Review (codex) of 14c946f

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Number theory and probability on native library carriers. LSABC26 is a GitHub formalization (2026), with no refereed venue verified for its general convex-log-volume raising and realization targets. Original Alpöge–Anonymous–Claude shifts, Gaussian evaluations and completeness were read, but identification with arbitrary convex-log-volume realization was not established. Decision 1 covers those identified original objects; its coverage of this further abstraction remains a human question.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 22 passages compared with 1 cited source; no copied nonmathematical passage identified. Largest share LSABC26, 30 of 30 section-level source clauses; repository contents compared with LSABC26: independent, with the principal order forced by the stated dependencies.

**Research link:** LSABC26 (Sernau with Claude, 2026, crediting Alpöge et al.) uses Gaussian log volumes and local families in its abc development, as its README and product-formula files state. Layer 5 connects to the classical number-field product formula. This describes the source’s research purpose, not certification of its final arithmetic claims.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: coverage of the general convex-log-volume abstraction by the maintainers’ source exception remains unverified. The package is accepted: all three previous findings are repaired, and no new blocking finding was established. Elaboration and both scheduling checks pass; there are no small corrections and one nonblocking format note.

## N01 — Supplier section signs remain a nonblocking format follow-up.

In `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md`, for example line 94, each supplier name is repeated before its single bare section id. These references are unambiguous and were resolved below; they do not have the dropped-list-item defect. The earlier conditional note remains: write “EntropyProfilesAndGaussianModels §1.1” when the section checker can resolve the signed references to these suppliers.

## Verified sound

The three findings from round 3 were checked first, followed by every repaired passage and its dependents. The review covers the five specified package files, 30 numbered sections, 48 named Lean declarations and all nine admitted theorems. All fifteen seeded targets were reopened against the source. Unchanged adversarial rows below retain the preceding review’s computed witnesses; repaired statements, seeded targets and headlines were checked anew. No maintainer notes were supplied, and no authored package file was changed.

### Previous findings and repair patterns

All locations in the following table are in `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md` unless another file is named.

| previous finding | status | repaired passage and verification |
|---|---|---|
| F01, negative coefficient with coincident coordinates | repaired | §3.1, line 326: “For distinct coordinates m and n, let ξ = 1_m − 1_n”; the same Check now says “For m = n … ξ = 0, and x_ξ is zero instead”. Distinct binary coordinates give 4,2,2,1 classes; coincident coordinates give 2,1 at −1/2,1/2. The other two-coordinate Checks force distinctness by unequal alphabet sizes, disjoint half-images or even/odd indices. |
| F02, re-planned valuation order law | repaired | §5.3, line 545: “Tau Ceti proves its laws, which are inputs here and not targets”. `Suggested.lean`, line 479, defines `primeOrder` by `(𝔭.valuation K).ord z`. The new import and supplier contract name the native order API. The remaining §5.3(b) concerns integral factorization, finite support and ideal-power membership; §5.4 now cites it, and §7.2 uses `Valuation.ord_pow`. At (2), ord(12·3/4)=0=2−2, while ord(0·1/2)=0≠−1 explains the nonzero multiplication hypothesis. |
| F03, re-planned bounded convexity theorem | repaired | §6.2, line 636: “A convex function on a real vector space that is bounded above is constant (Tau Ceti `ConvexOn.eq_of_bddAbove`); this is an input here and not a target.” The remaining (a) is affine translation and (b) is raising. The route bounds η(s)=F(b+sw)−sγ by F(2b)/2 and applies the native theorem. References in §§6.3,8.3 and the Lean docstrings now use (b). For F(x,y)=abs(x)+y and w=(0,1), both sides are abs(x)+y+1. |

The earlier repairs remain intact: the empty alphabet gives a trivial symmetry group and has no variance-12 coefficient; the label-direction example distinguishes a nonzero ring from the zero ring; total prime order has value zero at zero; house inequalities are imported. The two newly imported APIs were searched by object elsewhere in the package: no further target asks to reprove those native statements.

### Adversarial mathematics

These are checks of definitions, hypotheses and proof routes, not substitutes for proofs of the universal theorems. The table covers every seeded section, all headlines and all repaired patterns. It includes both implications where an equivalence is asserted, sign and zero conventions, and examples distinguishing the intended object from a plausible wrong one.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 balanced maps | empty domain; unequal fibres; ℤ/6 → ℤ/3 | empty fibres all 0 but nonempty target not hit; 3 ≠ 1; three fibres size 2 and 6 = 3·2 | nonempty-domain hypothesis for surjectivity essential; finite criterion correct | none |
| 1.2 renamings | binary flip; ternary 3-cycle; full flip on infinite binary alphabet | transported bit = 1−ω₀, untouched bit = ω₁; g·1₀ = 1₁ whereas 1₀∘g = 1₂; full flip changes infinitely many coordinates | inverse action and finite support correct | none |
| 1.3 splitting and relabelling | one size-3 coordinate; mixed τ_a(m,l)=(m,2l+a); empty alphabet | two injections on singleton both have image size 1, intersection size 1; τ₁(0,1)=(0,3), τ₀(1,2)=(1,4); ∅ is disjoint union of two empty images | infinite-size-class criterion includes empty case | none |
| 2.1 uniform variables | projection; Boolean AND on two bits | projection fibres 2,2; AND fibres 3,1 | projection uniform, AND not uniform | none |
| 2.2 independence | diagonal on one bit; XOR pair on two bits; three-valued uniform variable on binary alphabet | diagonal cells 1,0,0,1; XOR cells 1,1,1,1; 3 does not divide 2ⁿ | correct marginal and divisibility tests | none |
| 2.3 moving variables | one bit without a fresh coordinate; extra independent bit | only 2 of 4 joint cells nonempty in first case; four cells probability 1/4 in second | fresh-coordinate hypothesis essential | none |
| 2.4 abelian-group variables | ℤ/4 with subgroup {0,2}; independent bits T,U/2 | T+U takes 0,1,2,3 once each; dependent substitute 3T only 0,3 | independence and quotient direction correct | none |
| 2.5 copies | τ₁(n)=2n+1; X=ω₀ | X∘h₁=ω₁ = transported X under swap(0,1) | copy and action directions agree | none |
| 2.6 counting/product-law bridge | eight outcomes with marginals (4,4),(2,6); fresh size-8 block | joint counts 1,3,1,3 = products/8; extended counts 8,24,8,24 = (32·16,32·48,32·16,32·48)/64 | both directions work with finite dependence and fresh blocks | none |
| 2.6 finite dependence | change one value of a bit on the all-zero infinite outcome | point mass 0; old and new marginal probabilities both 1/2,1/2; new map has no finite support | uniform law alone is insufficient | none |
| 3.1 coefficients | distinct binary m,n; m=n on one binary coordinate | at t=−2,−1/2,1/2,2 the distinct case has 4,2,2,1 classes; coincident case at −1/2,1/2 has 2,1, exactly zeroPath | both clauses of repaired Check agree | F01 repaired |
| 3.1 zero dilation | c=0, t=−1 and 1 | meet of all levels = equality; empty meet = universal relation; x_(0ξ) gives the same two values | zero convention correct | none |
| 3.2 variance | coefficients 3/2,−2 at sizes 2,3; zero | variance = norm² = (9/4)log 2+4log 3 = 5.95403031; at zero both 0 | weights and finite support correct | none |
| 3.3 rotation | binary singleton coefficient 1; unit pairs (1,0), (1/√2,1/√2); wrong pair (1,1) | rotated variance log 2, log 2, 2log 2 respectively | unit-pair restriction distinguishes rescaling | none |
| 3.4 symmetries | empty N; binary split | empty space has one path and S one element; copy₀ misses the path reading coordinate 1 for the binary split | repaired non-group assertion correct | earlier empty-alphabet repair retained |
| 3.5 copy order | τ₀(n)=2n, τ₁(n)=2n+1 | composites 4n+2 and 4n+1; finite swap interchanges the relevant coordinates | commuting requires the intervening renaming | none |
| 4.1 label direction | ℤ and zero ring, shifts 0 and 1 | over ℤ: 0≤1 true, 1≤0 false; zero ring: both entry implications true | repaired Check correct | earlier zero-ring repair retained |
| 4.2 frames | coordinate bit and majority of three bits | agreement 6/8=3/4; a single-coordinate indicator gives agreement 1,0 or 1/2 | a fixed frame does not cover every pair of labels | none |
| 4.3 exponential value | coin; the three labels in its numerical Check | L=e^β√2; slope at 10⁻⁵ is 1.500062886, limit .7−1.2+2=1.5 | displayed rounding correct | none |
| 5.1 row mass | (12,−5); (1+i,1); zero row; nonintegral (1/2); product (2)(1,1) | masses 17,√2+1,0,1/2; product mass 4 = 2·2 | integral lower bound and product bound correct | earlier house repair retained |
| 5.2 Hadamard size | merge (1,−1); merge (1,1); identity n; no rows | 0<log 3; log 3=log 3; n log 2; 0 | offset and merging direction correct | none |
| 5.3 prime weights/orders | ℚ:12,3/4,0; ℚ(i):2 at (1+i); multiplication and powers | orders 2,−2,0; ramified order 2, weight log2/2; ord₂9=0=2−2; ord₂144=4=2·2; ord₂(0⁰)=0=0·0 | signs and native API agree, including total-function values | F02 repaired |
| 5.3(b) ideal powers | 12 at (2), e=2,3; 0,e=5 | 12∈(2)² and 2≤2; 12∉(2)³ and 3>2; 0∈(2)⁵ but 5>ord₂0=0 | nonzero hypothesis correctly scopes the iff | none |
| 5.4 product inequality | 12; 1+i; 1+√2; nonintegral 2/3 | log 12 on all sides; log 2/2 on all sides; 0=0<log(1+√2); log 2>log(2/3) without integrality | degree and support clauses correct | none |
| 6.1 convex volumes | zero ring; Δ_ℓ on (ℓ) and unit | C1 and V1 would force 1≤0 over zero ring; scalar values β−1 and β | layer 6 excludes zero ring through its laws, unlike layer 4 | none |
| 6.2 imported bounded convexity | constant 7; t; −t² | 7=7; t has no upper bound; −t² has values −1,0,−1 at −1,0,1, so midpoint inequality would be 0≤−1 | boundedness and convexity both needed; theorem now imported | F03 repaired |
| 6.2(a) affine translation | F(x,y)=abs(x)+y, w=(0,1), γ=1; w=0 | F(b+w)=abs(x)+y+1=F(b)+1; η(s)=abs(x)+y=F(2b)/2; w=0 forces γ=0 | repaired route works on any real vector space | none |
| 6.2(b) raising | max(t,0); zero 1×1 matrix; surjective identity; no rows | at b=−1: 0≠0+1 if only t≥0 bound assumed; zero matrix stays 0; identity β→β+c; no rows 0→0 | two-sided bound and surjectivity essential | none |
| 6.3 pair values/orders | Δ₂, e=1, a=4 and 3; a=0 | max(−2,−1)=−1; max(0,−1)=0≠−1; a=0 gives −e for every e | scalar order predicate handles zero separately from total primeOrder | none |
| 6.4 H,U,N | Δ₂ shifts −1 then −2; J₀ with variance12; empty alphabet | Δ₂ values −1,−1, not −2; J₀ pair-value difference 1−1=0<e⁻⁵≈.006738; empty variance0 never12 | repaired nonempty qualification correct | earlier empty-alphabet repair retained |
| 7.1 family bound | row(12,1), shifts(0,−2), primes2,3; empty alphabet | J₀=0, Δ₂=−2, Δ₃=−1; loss log12≤log13; empty alphabet has no lower-tail test at variance12 | repaired empty-alphabet family and loss bound agree | none |
| 7.2 power limit | a=12 and 1 | log145/2=2.488366871; log(12ⁿ+1)/n→log12; log2/n→0 for1 | removes additive 1 with nonzero integral hypothesis | none |
| 8.1 realization | J₀; equal shifts, distinct paths; zero-path shifts0,2 | d=2β−β−β=0; ordered zero-path distance2; values β unbounded below | quotient and absence of least subspace consistent | none |
| 8.2 convex realized values | J₀ with endpoint shift pairs(1,0),(0,1) | endpoint maxima1,1; midpoint maximum1/2≤1, not equality | convex, not affine | none |
| 8.3 exact action | β=2,c=3; two shifts2 and3 | value5, whereas wrong sign gives−1; composite increment5=2+3 | action sign and composition correct | none |

### Seeded source verification

The following fifteen targets were checked against LSABC26 at commit `6b1a33c`. Each locator is a file under `src/` and a declaration; these code sources have no printed theorem or page numbers. The numbers below are extraction lines identifying the inspected text, not claimed printed pages. No author-flagged unverified locator remained, no additional cited work was missing, and no manifest entry was changed. General-alphabet, real-coefficient and general-ring extensions were checked as the README’s deductions, not attributed to the source at a wider generality than it states.

| sampled section | LSABC26 locator opened | hypotheses and support |
|---|---|---|
| 1.3 Splittings and relabelling renamings | `New/Model/Gaussian/Profile/Copies.lean`: `bijective_restrictCopy`, `exists_localPerm_permuting_sites`, `relabelOn`, `pattern_relabelOn_inv`; lines 1348–1500 | source split and finite relabelling agree; arbitrary size-class criterion follows from cardinal doubling and the cited supplier’s extension theorem |
| 2.2 Independent variables | `Lib/Probability/Independent.lean`: `Independent`, `Independent.uniform_pair`, `comp`, `independent_pattern`; lines 176–244 | counting joint-uniform factorization and finite dependence agree; arbitrary alphabet-product existence has the stated fresh-coordinate condition |
| 2.3 Moving and combining independent variables | same file: `Independent.exists_fixing_factorsThrough`, `DependsOnFinite.exists_smul_smul_eq`, `Uniform.exists_eq_comp_of_independent`, `Uniform.add_comp_and_independent`, `Uniform.independent_pair`, `Uniform.independent_of_notMem`; lines 249–309 | finite dependence, common marginals and uniform independent auxiliary variables retained; the fresh-coordinate deduction supplies the general alphabet case |
| 3.3 Copies and rotations | `Profile/Copies.lean`: `UnitPair`, `rotateCoeffs`, `siteVariance_rotateCoeffs`, `PartitionProfile.rotate`, `rotate_ofCoeffs`; lines 1632–1716,1860 | nonnegative unit pair, disjoint size-preserving halves and variance equality; zero coefficients use zeroPath, not positive dilation |
| 3.4 The monoid of symmetries | same file: `Symmetry`, `Symmetry.copy`, `Symmetry.induction_on`, `rotate_ofCoeffs`, the `SMulCommClass` instance, `Symmetry.smul_zero`; lines 1750–1930 | generated composition monoid, coefficient-path preservation and zero/dilation behavior agree; empty-alphabet exception is handled locally |
| 3.5 Relabelling coefficient paths | same file: eventual relabelling, copy/rotation equivariance and commutation; lines 1938–2008 | eventual agreement applies to a finite family; commuting copies requires a renaming, as stated |
| 4.1 Labels | `Profile/Frame.lean`: `Label`, symmetry, dilation and raising definitions, `Label.vadd_def`; lines 38–59 | path equality plus ordered shift, with raising sign β+c, matches |
| 5.2 Hadamard sizes | `Lib/NumberField/House/RowNorm.lean`: `hadamardSize`, `hadamardSize_nonneg`, block-row/identity laws; lines 37–53; `New/Model/Adelic/Lattices/BuiltFrom.lean`: `Matrix.hadamardSize_mul_selectionMatrix_le`, lines 858–868 | finite matrices, integral entries and log(mass+1) normalization retained; merging-column inequality follows from the row-mass triangle inequality |
| 5.3 Weights and orders at the primes | `Lib/NumberField/Prime/Weight.lean`: `normalizedLogNorm`, `normalizedLogNorm_pos`, `divisor`, `exists_divisor_eq`, lines 34–55; `Lib/Valuation/Discrete/Dedekind.lean`: `ord_algebraMap_nonneg`, `le_ord_iff_mem_pow`, `hasFiniteSupport_ord`, lines 49–53,152 | nonzero primes, degree normalization, nonzero element for the ideal-power iff; native total order is now cited separately |
| 5.4 The product inequality | `Prime/Weight.lean`: `normalizedLogAbsNorm_eq_sum_of_subset`, `sum_normalizedLogNorm_mul_divisor_le`, lines 89–105; `New/Model/Gaussian/ProductFormula/LocalFunctional.lean`, sharp bound at line 278 | nonzero integral element and finite prime set; equality requires containing support; source sharper mean-log-norm bound supports the stated house bound |
| 6.1 Convex log volumes and unit values | `New/Model/Gaussian/LogVolume/Basic.lean`: `ConvexLogVolume`, fields `one`, `invariant`, `convexOn`, lines 101–115; underlying log-volume laws through supplier §13.1 | C1–C3 agree; general-ring deduction for invertible matrices uses equal kernels and zero-ring contradiction uses V1 |
| 6.4 Homogeneity and the tail bounds | same file: `GaussianLogVolume`, homogeneity and tail fields, lines 142–162 | source tail conditions correspond to H,U,N; Δ₂ disproves automatic homogeneity and J₀ disproves N on nonempty alphabets; empty alphabet handled separately |
| 7.1 Families and their losses | `New/Model/Gaussian/ProductFormula/Defs.lean`: `LocalLogVolumeFamily`, lines 141–160 | source local log volumes, weighted finite loss bound and order conditions agree; extension from the source’s algebraic integers to arbitrary commutative local algebras is explicitly the roadmap’s formulation |
| 7.2 The product inequality from a family | same file, power argument lines 134–140; `ProductFormula/LocalFunctional.lean`, lines 273–283 | apply the loss bound to (aⁿ,1), use integral orders, then divide by n and pass to infinity; native `ord_pow` supplies the re-lettered route |
| 8.2 Convexity of realised values | `New/Model/Gaussian/LogVolume/Realization.lean`: `convexOn_val_mapSup`, line 190 | source’s common-frame case checked; general separate finite frames follow directly by applying C3 to the surjective bordered matrix in §8.1, as the README states |

Seven further prose comparisons covered §§3.1,3.2,4.2,4.3,6.2,8.1,8.3, including the Lean module description and theorem docstrings. The formulas and short mathematical definitions necessarily share notation; no copied nonmathematical sentence, table, exercise list or translated prose passage was identified.

### Pinned declarations and ownership

The package is new to main; no second copy, conflicting revision, dropped cited section, revision-only dependency or competing supplier addition was found. `additions.json` is empty. The metadata’s `math.NT` and `core = true` fit its number-theory and probability content. No algorithm, route-specific prime exclusion, hidden instruction, machine path, sorry-bodied data, `set_option`, or unsupported import was found in the authored package files.

The library comparisons included these declarations opened at the pins. They also show the assumptions that a same-name or keyword search alone cannot establish.

| pinned file and line | declaration and mathematical comparison |
|---|---|
| `Mathlib/Logic/Equiv/Sum.lean:236`; `Mathlib/Logic/Equiv/Basic.lean:195` | `Equiv.sigmaFiberEquiv`, `Equiv.ofFiberEquiv`: fibre decompositions and matching fibres; no counting-probability bridge |
| `Mathlib/SetTheory/Cardinal/Arithmetic.lean:242` | `Cardinal.add_eq_self`: doubling an infinite cardinal for the splitting criterion |
| `Mathlib/Probability/ProductMeasure.lean:354,373` | `Measure.infinitePi`, `infinitePi_map_restrict`: factors must be probability measures; here each finite alphabet is nonempty |
| `Mathlib/Probability/UniformOn.lean:60`; `Mathlib/Probability/Independence/Basic.lean:142` | `uniformOn` is normalized counting measure; `IndepFun` contains no finite-coordinate condition; neither supplies §2.6’s equivalence |
| `Mathlib/MeasureTheory/MeasurableSpace/Defs.lean:562` | `DiscreteMeasurableSpace` supplies measurable singletons/all sets; it does not assert finite cardinality |
| `Mathlib/Data/Finsupp/Defs.lean:88`; `Mathlib/Data/Finsupp/Basic.lean:264` | `Finsupp` and `Finsupp.mapDomain`: finite coefficient support and its transport |
| `Mathlib/Order/Setoid/Basic.lean:80,186,462` | `Setoid.ker`, complete lattice and `Setoid.comap`: equality kernels and relation pullback; no support or filtration conditions built in |
| `Mathlib/Analysis/Convex/Function.lean:57` | `ConvexOn`: the native whole-space convexity predicate used in frames |
| `TauCeti/Analysis/Convex/BddAbove.lean:56` | `ConvexOn.eq_of_bddAbove`: the bounded-convexity input, now correctly imported by §6.2 |
| `Mathlib/Analysis/SpecialFunctions/ExpDeriv.lean:304`; `Mathlib/Analysis/Calculus/Deriv/Add.lean:222`; `Mathlib/Analysis/Calculus/Deriv/Slope.lean:89` | `HasDerivAt.exp`, `HasDerivAt.sum`, `HasDerivAt.tendsto_slope_zero_right`: derivative and slope route of §4.3 |
| `Mathlib/NumberTheory/NumberField/House.lean:40,47,51,53,59,62,71,76,95,102` | native house, finite-sum bound, nonnegativity, product/addition bounds, powers, natural multiples, integer value, integral lower bound and norm bound; earlier repair retained |
| `TauCeti/NumberTheory/Height/House.lean:149,200` | `TauCeti.house_eq_numberField_house`, `TauCeti.house_map`: adapter and invariance under embeddings |
| `TauCeti/RingTheory/Valuation/Discrete/Order.lean:58,86,94,104,156` | `Valuation.ord`, `ord_zero`, `ord_pow`, `valuation_eq_exp_neg_ord`, `ord_mul`: exact native order and laws, now imported in §5.3 |
| `Mathlib/RingTheory/DedekindDomain/AdicValuation/Valuation.lean:250,319,338` | `intValuation_le_pow_iff_mem`, `valuation`, `valuation_of_algebraMap`: sign and integral comparison |
| `Mathlib/RingTheory/DedekindDomain/Factorization.lean:147,270` | `Ideal.finite_factors`, `finprod_heightOneSpectrum_factorization`: finite factorization of nonzero ideals |
| `Mathlib/NumberTheory/NumberField/Completion/FinitePlace.lean:119,237` | `one_lt_absNorm`, `embedding_mul_absNorm`: norm positivity and finite-place normalization |
| `Mathlib/RingTheory/Ideal/Norm/AbsNorm.lean:504`; `Mathlib/NumberTheory/NumberField/ProductFormula.lean:47` | `Ideal.absNorm_span_singleton`, `FinitePlace.prod_eq_inv_abs_norm_int`: nonzero integral product formula |
| `Mathlib/NumberTheory/NumberField/InfinitePlace/Basic.lean:336,371`; `Mathlib/RingTheory/Norm/Defs.lean:99` | `sum_mult_eq`, `prod_eq_abs_norm`, `Algebra.norm_algebraMap`: degree multiplicities and rational-scalar norm |
| `TauCeti/NumberTheory/NumberField/RingOfIntegers/Norm.lean:116` | `NumberField.abs_norm_le_pow`: all complex conjugates bounded by C implies absolute norm at most C^d |
| `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean:329` | `Matrix.mulVec_surjective_iff_exists_right_inverse`: finite free surjections and the kernel form of V1 |
| `Mathlib/Topology/UniformSpace/Cauchy.lean:35` | native `IsComplete` is a predicate on a set in a uniform space, not this package’s calculus-completeness predicate |

Additional declarations opened were `MeasureTheory.Measure.map` (`Mathlib/MeasureTheory/Measure/Map.lean:98`, whose fallback on a nonmeasurable map is irrelevant because the variables here have finite dependence), `Submonoid.closure` and `closure_induction` (`Mathlib/Algebra/Group/Submonoid/Basic.lean:116,165`), `Function.End` (`Mathlib/Algebra/Group/End.lean:48`), `Matrix.fromRows` and `fromCols` (`Mathlib/Data/Matrix/ColumnRowPartitioned.lean:35,40`), and `Matrix.det_fromBlocks_zero₂₁` (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:702`). In particular, product measure, uniform law and native independence do not include finite dependence by definition; §2.6 is a substantive bridge.

The object audit read the scopes of DimensionModulesAndDefinableSubspaces (#7645), EntropyProfilesAndGaussianModels (#7099), its Part II (#7129), GaussianModelsFromPlanarPricesPartII (#7258), ArakelovDegreesOnArithmeticGaussianGeometriesPartII (#7271), and EffectiveCountsOfNumberFieldsAndClassGroupTorsion on main. These are all the roadmaps in the three closest-roadmap lists. The generic calculus belongs to DimensionModulesAndDefinableSubspaces and its Part II; alphabets, renamings and general partition paths belong to EntropyProfilesAndGaussianModels. Its Part II’s Gaussian model and central-limit targets, the planar model constructions and Arakelov degree bounds do not duplicate arbitrary convex-log-volume realization. The prime-order overlap leads to the native Tau Ceti input now cited.

Further scope reads included RealisationOfMatrixRankFunctionals (#7014), ArithmeticTensorPrices, RandomMatrices, CATZeroSpaces and completed Exchangeability. ArithmeticTensorPrices §2.1 gives the base-2 product normalization; multiplying its finite-place inequality by −log 2 gives the direction used here, not the combined support-equality/house-bound headline. CATZeroSpaces §5.2 uses the now-imported convexity fact. `Completed/Exchangeability/README.md:295–307,1041` identifies finite permutation extensions, distinguished here by size-preserving coordinate injections. `TauCetiRoadmap/InformationTheoreticCryptography/README.md:156` states the finite-group uniform-law comparison cited in the ownership paragraph. No rival fully qualified Lean declaration was found. Supplier definitions in the acceptance file are attributed, concrete bodies in this package’s distinct namespace; they do not assign supplier work to this roadmap.

Overlap check: read DimensionModulesAndDefinableSubspaces, EntropyProfilesAndGaussianModels, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII, EffectiveCountsOfNumberFieldsAndClassGroupTorsion; generic submodule calculi belong to DimensionModulesAndDefinableSubspaces, log-volume formula completion/action to its Part II, alphabets/renamings/general paths to EntropyProfilesAndGaussianModels, prime order to pinned Tau Ceti; the other compared scopes share no newly owned construction.

### Supplier citations and scheduling

EPGM below means EntropyProfilesAndGaussianModels at #7099; RMRF means RealisationOfMatrixRankFunctionals at #7014; DMDS means DimensionModulesAndDefinableSubspaces at #7645. Their paths are `TauCetiRoadmap/<Name>/README.md`. DMDS PartII means `packages/DimensionModulesAndDefinableSubspacesPartII/README.md` at the recorded package revision `d27abb8`; its sections were read again, with the freshness limit recorded below. This table resolves every cross-roadmap prerequisite of the sections, including those unchanged by the repair.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | EPGM §1.1 | yes | yes | Ω_I, restriction, splitting over disjoint sets |
| 1.2 | EPGM §2.1 | yes | yes | renaming on I, transport |
| 1.2 | EPGM §2.2 | yes | yes | (a), (b): larger sets, induced permutation of Ω_I |
| 1.3 | EPGM §1.1 | yes | yes | |
| 1.3 | EPGM §2.1 | yes | yes | |
| 1.3 | EPGM §2.2 | yes | yes | |
| 1.3 | EPGM §2.4 | yes | yes | (a) r_σ, (b) extension of a size-preserving injection |
| 2.1 | EPGM §1.1 | yes | yes | |
| 2.1 | EPGM §2.2 | yes | yes | |
| 2.1 | EPGM §2.3 | yes | yes | equal fibre counts, kernels supported on I |
| 2.2 | EPGM §1.1 | yes | yes | |
| 2.3 | EPGM §1.1 | yes | yes | |
| 2.6 | EPGM §1.1 | yes | yes | |
| 3.1 | EPGM §1.2 | yes | yes | π_I, π^I, supports |
| 3.1 | EPGM §1.3 | yes | yes | (a), (c) |
| 3.1 | EPGM §2.1 | yes | yes | g·ker(f) = ker(f∘g⁻¹) |
| 3.1 | EPGM §2.2 | yes | yes | (d) |
| 3.1 | EPGM §4.1 | yes | yes | conditions (i)–(vii) |
| 3.1 | EPGM §4.2 | yes | yes | F(Y), N_I(Y), D_ξ, sums |
| 3.1 | EPGM §4.5 | yes | yes | D_ξ D_ξ′ = D_ξξ′, transport commutes |
| 3.2 | EPGM §5.2 | yes | yes | quantiles 1 and −1 |
| 3.2 | EPGM §5.4 | yes | yes | the norm |
| 3.2 | EPGM §5.5 | yes | yes | disjoint sums, ‖D_ξ x‖ = ξ‖x‖, invariance |
| 3.3 | EPGM §4.2 | yes | yes | |
| 3.3 | EPGM §4.5 | yes | yes | |
| 3.3 | EPGM §4.7 | yes | yes | C_ι, T_W with positive weights |
| 3.4 | EPGM §4.5 | yes | yes | |
| 3.4 | EPGM §4.7 | yes | yes | |
| 3.5 | EPGM §2.4 | yes | yes | |
| 3.5 | EPGM §4.3 | yes | yes | finitely many filtrations on one finite set |
| 3.5 | EPGM §4.5 | yes | yes | |
| 3.5 | EPGM §4.7 | yes | yes | (a) |
| 4.1 | RMRF §1.1 | yes | yes | label-increasing matrices |
| 6.1 | DMDS PartII §13.1 | yes | yes | (V1)–(V3), (c) |
| 6.2 | DMDS PartII §13.1 | yes | yes | (b), (d) |
| 6.3 | DMDS PartII §13.1 | yes | yes | (e) |
| 6.3 | RMRF §1.1 | yes | yes | |
| 7.2 | DMDS PartII §13.1 | yes | yes | (V1), (e) |
| 7.2 | RMRF §1.1 | yes | yes | |
| 8.1 | DMDS PartII §10.2 | yes | yes | strict, complete in every arity |
| 8.1 | DMDS PartII §13.3 | yes | yes | needs T nonempty; Lab is |
| 8.1 | DMDS PartII §13.4 | yes | yes | (a)–(d), every matrix v |
| 8.1 | DMDS §3.1 | yes | yes | (a) |
| 8.1 | DMDS §3.2 | yes | yes | boxes, (b) |
| 8.1 | DMDS §4.1 | yes | yes | (c) |
| 8.3 | DMDS PartII §13.5 | yes | yes | no condition relating action and order; hypothesis holds by 6.2(b) and (C2) |
| 8.3 | DMDS §7.3 | yes | yes | |
| 2.6, Check | EPGM §3.1 | yes | yes | uniform finite entropy, lines 235–255 |
| 3.5, Check | EPGM §4.4 | yes | yes | filtration operations, lines 384–410 |
| Conventions: calculus carriers | DMDS §1.1 | yes | yes | P0–P6, lines 56–103 |
| Conventions: distance/completeness | DMDS §1.2 | yes | yes | pseudometric and Cauchy completeness, lines 104–130 |
| Conventions: strictness | DMDS §2.1 | yes | yes | equality from order and value, lines 156–179 |
| Conventions: excluded formula evaluation | DMDS §8.2 | yes | yes | requires least subspace; lines 825–850 |
| 6.1, Check | DMDS PartII §13.5 | yes | yes | maximum-basis example and invariant action |
| 5.4, Check | ArithmeticTensorPrices §2.1 | yes | yes | base-2 product formula, lines 134–150 |

No supplier addition, gap, upward citation or cycle was found. EPGM §4.7 has positive weights; zero rotation coefficients use the separately defined zero path. DMDS PartII §13.3 asks for a nonempty label type; (zero,0) supplies one even when the coordinate alphabet is empty. DMDS §8.2 requires least subspaces and therefore cannot replace the generated-completion interface in the uniqueness assertion.

The current DMDS `Suggested.lean` bodies for `CalculusData`, its laws, distance, completeness, strictness and boxes were compared at lines 77–150 and 184–188. They agree with the adapters here. Its `IsFormulaValue` at line 363 concerns the least-subspace evaluation of §8.2, not the missing completed-formula carrier. No supplier drift in these interfaces was found.

The prescribed dependency and section commands returned:

```text
depcheck: 57 roadmaps, 199 edges, 0 problem(s)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Lean headlines, probes and downstream use

`packages/LogVolumesOfLabelledMatricesAndTheirModels/Suggested.lean` elaborated in the pinned content environment with exit status 0. Its only warnings were nine “declaration uses sorry” warnings, at lines 320,330,346,354,364,416,485,524,537. Its 558 lines contain no admitted data, forbidden options or imports of roadmap modules. The imported Tau Ceti object file was already available.

A separate elaboration printed `#check @name` for all 48 declarations. Each elaborated type was compared with the README. Number-field structure, nonzero integral input, finite arities, splitting, finite dependence, discrete measurable structures, unit-pair conditions and surjectivity remain in scope. No lost section binder or change of generality was found. The product inequality quantifies over every finite prime set, and the raising theorem uses the number of rows. The realization theorem uses actual calculus data and volume, with laws expressed on native matrices, not free predicates replacing missing mathematics. Every backticked name attributed to this roadmap is accounted for.

Each of the nine admitted theorems was tried on a copy with `rfl`, a closing `simp`, `infer_instance`, and a closing single-lemma `exact?` search. All nine fell through to `sorry`; the probe also emitted unused-tactic notices, not errors. None is a boundary computation or a mirrored README Check, and no padding correction was established. This is a one-tactic probe, not an exhaustive proof search.

| README headline or additional deep result | Lean acceptance statement | outcome |
|---|---|---|
| §2.6 counting/product-law comparison | `Alphabet.isCountingUniform_iff`, `Alphabet.IsCountingIndependent.indepFun`, `Alphabet.isCountingIndependent_iff_indepFun` | finite target/finite dependence and fresh-coordinate hypotheses present |
| §5.4 product inequality | `sum_primeWeight_mul_primeOrder_le` | both inequalities and support-equality implication present |
| §6.2(b) raising | `ConvexLogVolumeFunction.vol_addShift` | arbitrary real shift, actual volume, surjective matrix and row count present |
| §§8.1,8.3 realization and action | `ConvexLogVolumeFunction.exists_realisation` | strict complete calculus, boxes, bordered value and exact action present |
| §8.3 uniqueness on completed labelled formulas | named in module docstring, lines 36–43 | generated formula images and completion carrier absent at pins; no stand-in asserted |
| §2.3(b) moving independent copies | `Alphabet.exists_isRenamingOn_isCountingIndependent` | actual finite-dependent variable and infinite-size-class hypothesis |
| §2.4(b) group quotient | `Alphabet.exists_isCountingUniform_quotient` | additive commutativity, subgroups, uniform quotient and kernel identity |
| §3.3(c) rotations | `Alphabet.Splitting.rotatePath_coeffPath` | coefficient-path equality and variance preservation |

Downstream use: counting probability comparison, 6 clauses: alphabet/product factors → EPGM §1.1 and `Alphabet`; finite coordinate dependence → §1.2; counting-uniform map → §2.1; counting independence → §2.2; native product measure/discrete law → §2.6 and `Measure.infinitePi`; converse using fresh coordinates → §§2.2(c),2.6(b). The three comparison signatures carry these hypotheses and elaborate.

Downstream use: number-field product bound, 5 clauses: number field/nonzero integral element → native `NumberField`, `RingOfIntegers` and explicit z ≠ 0; weights/orders → §5.3 and native `Valuation.ord`; arbitrary finite prime set → §5.4; support equality → §§5.3(b),5.4; house bound → `NumberField.abs_norm_le_pow` and §5.1. All five clauses occur in `sum_primeWeight_mul_primeOrder_le` and elaborate.

Downstream use: realization with exact raising/action, 8 clauses: coefficient-path labels → §§3.1,4.1; convex volume → §6.1 and DMDS PartII §13.1; exact shift formula → §6.2(b) using native bounded convexity; strict complete calculus → DMDS PartII §§10.2,13.3,13.4; boxes → DMDS §3.2 and §8.1; bordered volume identity → §8.1 and DMDS PartII §13.4; exact symmetry/real-shift action → §8.3, DMDS §7.3 and DMDS PartII §13.5; uniqueness on generated formulas → DMDS PartII §13.5, explicitly named as not statable at pins. `vol_addShift` and `exists_realisation` elaborate these available interfaces; `Multiplicative ℝ` is the additive shift monoid and adds no mathematical restriction.

### Source independence and scope

There are 30 section-level source clauses, all citing LSABC26. Its repository organization is not reproduced as a chapter plan. The needs force coefficient paths before their rotations, frames before convex volumes, and convex volumes before realization. Layer 5 is an independent number-field branch, and Layer 7 combines that branch with volumes. The counting-to-measure bridge and general-alphabet extensions have their own scope and routes. The Basic/Copies/Frame sequence shares necessary dependencies rather than imposing an independent expository order.

The source README identifies LSABC26 as Sernau’s 2026 GitHub rewrite crediting Alpöge et al.; it is not a refereed journal or academic-publisher venue. The log-volume and realization files carry the general headline abstraction. Original Alpöge–Anonymous–Claude files at `91ea0fd` were reread by object: `Framework/GaussianModelRealization/TaggedFunctionalRealization/Shift.lean`, `GaussianRealReal.lean` and `InstCompleteSpaceSub.lean` provide shifts of generated sublattices, Gaussian evaluations and completeness infrastructure. They establish related arithmetic Gaussian geometry, but identification with realization of an arbitrary convex log volume satisfying this roadmap’s laws was not established. Decision 1 covers identified original objects without resolving that broader coverage question. No refereed source for the latter abstraction is cited by the package. The subject is mathematics, connected to the source’s arithmetic Gaussian arguments; its lowest carriers are native finite types, setoids, matrices, product measures and number fields.

Source independence: 22 passages compared with 1 cited source; no copied nonmathematical passage identified. Largest share LSABC26, 30 of 30 section-level source clauses; repository contents compared with LSABC26: independent, with the principal order forced by the stated dependencies.

Research link: LSABC26 (Sernau with Claude, 2026, crediting Alpöge et al.) uses Gaussian log volumes and local families in its abc development, as its README and product-formula files state. Layer 5 connects to the classical number-field product formula. This describes the source’s research purpose, not certification of its final arithmetic claims.

Scope: POSSIBLY OUT OF SCOPE — number theory and probability on native library carriers. LSABC26 is a GitHub formalization (2026), with no refereed venue verified for its general convex-log-volume raising and realization targets. Original Alpöge–Anonymous–Claude shifts, Gaussian evaluations and completeness were read, but identification with arbitrary convex-log-volume realization was not established. Decision 1 covers those identified original objects; its coverage of this further abstraction remains a human question.

## Not verifiable

- DimensionModulesAndDefinableSubspaces is now readable at open roadmap #7645. Its Part II is readable at package revision `d27abb8`, and every cited section there was opened. No newer Part II package-head association was available in the supplied inventory or open content-roadmap listing. Freshness beyond that revision is not claimed; this is not evidence that the supplier or its sections are absent.
- The external LSABC26 development was not rebuilt. Reading its declarations and local proofs does not certify its full dependency graph or its final claimed arithmetic theorems.
- The identification needed to extend maintainers’ decision 1 to every general convex-log-volume headline was not established. No source text used for the fifteen locator checks was unavailable, and no missing-reference request was needed.
- The brief supplies no package-author identity for comparing personal authorship with source ownership.
- Automatic checks set aside as false positives: this package’s declared names need not exist already in the libraries; the cited DimensionModules sections exist at the inspected locations; native `IsComplete` denotes a different object. No failing dependency or section-check output was set aside.

## Source issues

- none

## For the human reviewers

- LSABC26 carries arbitrary convex-log-volume realization in an unrefereed rewrite. Original arithmetic Gaussian shifts and completeness were identified, but coverage of the full abstraction by decision 1 remains unverified; see `README.md` §§6.1,8.1 and the scope assessment.
- The manifest records Apache-2.0 for LSABC26. The Lean statements adapt that formalization’s mathematics and supplier interfaces; compatibility of any protectable adapted expression with the project licence remains for human review.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "14c946fc12b4c6c7a305cfd1aa5a97bb6f9aae69", "job": "REV-PKG-LogVolumesOfLabelledMatricesAndTheirModels~4", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
