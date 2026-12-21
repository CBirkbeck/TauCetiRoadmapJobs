<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40784#issuecomment-7903626811 -->
Review (codex) of 89bcffc

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Number theory and probability on native library carriers. LSABC26 is a GitHub formalization (2026), with no refereed venue verified for its general convex-log-volume raising and realization targets. Original Alpöge–Anonymous–Claude shifts, Gaussian evaluations and completeness were read, but identification with arbitrary convex-log-volume realization was not established. Decision 1 covers those identified original objects; its coverage of this further abstraction remains a human question.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 22 passages compared with 1 cited source; no copied nonmathematical passage identified. Largest share LSABC26, 30 of 30 section-level source clauses; repository contents compared with LSABC26: independent, with the principal order forced by the stated dependencies.

**Research link:** LSABC26 (Sernau with Claude, 2026, crediting Alpöge et al.) uses Gaussian log volumes and local families in its abc development, as its README and product-formula files state. Layer 5 connects to the classical number-field product formula. This describes the source’s research purpose, not certification of its final arithmetic claims.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The negative-coefficient Check needs distinct coordinates.

   The Check gives the wrong partition when its two coordinates coincide. In `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md`, the Check “A negative coefficient” in §3.1, line 326, takes ξ = 1_m − 1_n without assuming m ≠ n. Set m = n in the alphabet consisting of one binary coordinate. Then ξ = 0. At t = −1/2 the actual partition is equality, with two classes, whereas the claimed π^({n}) has one class. At t = 1/2 the actual partition has one class, whereas the claimed π_({m}) is equality. This follows directly from `Alphabet.coeffPath` and was also checked by elaborating a proof that the two different outcomes are not related at −1/2. The source example, LSABC26 `New/Model/Gaussian/Profile/Basic.lean`, lines 106–108, specifies values 1 and −1 at the two sites, which implicitly excludes coincident sites; subtraction of singleton coefficients does not.

   Begin the Check “For distinct coordinates m and n, let ξ = 1_m − 1_n”. With two distinct binary coordinates the four successive partitions have respectively 4, 2, 2 and 1 classes, as claimed. The coincident case instead gives x_0 and can be recorded as its cancellation check. No change to the coefficient-path definition or the general alphabet convention is needed.

2. **F02** (P2) Section 5.3(b) replans the multiplication law for the existing valuation order.

   The package assigns an implementer a theorem the pinned library already proves. The order in `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md`, §5.3, line 545, and `primeOrder` in `Suggested.lean`, line 476, is exactly `Valuation.ord` applied to the prime-adic valuation: both are −`WithZero.log` of that valuation. At the pin, `TauCeti/RingTheory/Valuation/Discrete/Order.lean`, lines 58, 86, 104 and 156, supplies `Valuation.ord`, `ord_zero`, `valuation_eq_exp_neg_ord` and `ord_mul`. The last theorem gives precisely §5.3(b), line 548; its hypotheses that the valuation values are nonzero follow from z,z′ ≠ 0 in a field. For example, at (2) in ℚ it already gives ord(12·3/4) = ord(9) = 0 = 2 + (−2). The main roadmap `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/README.md`, §2.1, line 115, likewise identifies its prime order with this native declaration.

   Treat this order API as an imported input and cite those declarations in the Tau Ceti contract and §5.3’s needs. The transparent `primeOrder` adapter may remain for the headline theorem, expressed using the native order. Remove the instruction to prove the already supplied multiplication law; keep the weights, integral factorization consequences and product inequality. This is the same duplication pattern repaired in §5.1, on a different object.

3. **F03** (P2) The bounded-convex-function theorem of §6.2(a) is already in Tau Ceti.

   The raising route has an available general input, rather than a new foundational target. In `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md`, line 636 asks to prove that a convex real function bounded above is constant, and the supplier contract at line 890 expressly assigns it to §6.2(a). At the pin, `TauCeti/Analysis/Convex/BddAbove.lean`, line 56, declares `ConvexOn.eq_of_bddAbove`: for any real vector space E, `ConvexOn ℝ Set.univ f` and `BddAbove (Set.range f)` imply f x = f y for all x,y. Taking E = ℝ gives exactly the target, with no topological or differentiability assumptions. On f(t) = 7 its conclusion is 7 = 7; f(t) = t is excluded by the missing upper bound.

   Import this theorem through the Tau Ceti supplier contract and cite it in the route for §6.2(b), instead of planning §6.2(a) as new work. Keep the affine-translation result and the exact raising theorem. The main roadmap `TauCetiRoadmap/CATZeroSpaces/README.md`, §5.2, lines 566–571, also uses this convexity fact in its flat-strip route; there is no reason to create a second owner here.

**Summary.** Possibly out of scope: coverage of the general convex-log-volume abstraction by the maintainers’ source exception remains unverified. All four previous findings are repaired, but three new findings remain: a coefficient-path Check needs distinct coordinates, and two auxiliary targets already belong to pinned Tau Ceti. The Lean file elaborates with nine expected `sorry` warnings; there are no small corrections and one format note.

## N01 — Restore section signs when the pending supplier locations are available to the section checker.

The full supplier names are repeated before the bare section ids, so these citations remain unambiguous. The previous nonblocking note remains applicable: prefer, for example, “EntropyProfilesAndGaussianModels §1.1” to “EntropyProfilesAndGaussianModels 1.1”. This is not a request to change the merge order or a finding about a lost supplier edge.

## Verified sound

The four repaired findings were checked first. All changed assertions, their surrounding routes and the same patterns elsewhere were reread. Unchanged mathematics was carried forward only where the previous adversarial table recorded actual values; all fifteen seeded source targets and the headline statements were checked again. The package has 30 numbered sections, 48 Lean declarations and nine admitted theorems. No maintainer notes were supplied.

| previous remark | status | repaired passage and verification |
|---|---|---|
| F01: empty alphabet | repaired | §3.4(c), line 384: “If N is nonempty, S is not a group”. The new Check at line 396 says “S is the trivial group” for empty N. Indeed #Ω = #Setoid(Ω) = #paths = #S = 1. §3.3’s non-surjectivity Check now assumes a coordinate. |
| F01: lower tail and family examples | repaired | §6.4, line 698: “no ξ has variance 12 and (N) holds for every convex log volume”. For nonempty N, the preceding Check uses ξ = √(12/log s(n))·1_n: variance 12, J₀ difference 0 < exp(−5). The Layer 6 and 7 examples and §7.1 now distinguish these cases consistently. |
| F02: zero-ring direction | repaired | §4.1, line 451: “Over a nonzero ring, for example ℤ” and “Over the zero ring (1) = (0), which is label-increasing between any two labellings.” Over ℤ the reverse direction requires 1 ≤ 0; over the zero ring its nonzero-entry premise is false. |
| F03: order at zero | repaired | §5.3, line 561: “positive on the nonzero elements of 𝔭 (and ord_𝔭(0) = 0)”. At (2), orders of 12,2,0 are respectively 2,1,0. The integral nonnegativity and product bounds are compatible with all three. |
| F04: house inequalities | repaired | §5.1, line 509: “It rests on the inequalities of the house that Mathlib proves on K”. The new “Prove” list consists of row-mass consequences; the house inequalities are imported and recorded in the contracts. Their pinned declarations are listed below. R02 and R03 concern other duplicated inputs, not a failure of this repair. |
| N01: supplier signs | unchanged, nonblocking | Full names are retained before each section id; the dependency output has no lost or upward edge. The earlier conditional format follow-up is N01 above. |

### Adversarial mathematics

The table covers the seeded sample, all headlines, all repaired patterns and each new finding. Finite tests supplement the statement and proof-route comparisons; they do not prove the universal assertions. In particular, general alphabets, the counting-to-measure comparison, general local coefficients and completion actions were checked as the README’s deductions where its sources are narrower.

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
| 2.6 counting/product-law bridge | eight outcomes with marginals (4,4),(2,6); fresh size-8 block | joint counts 1,3,1,3 = products/8; extended counts 8,24,8,24 = products | both directions work with finite dependence and fresh blocks | none |
| 2.6 finite dependence | change one value of a bit on the all-zero infinite outcome | point mass 0; old and new marginal probabilities both 1/2,1/2; new map has no finite support | uniform law alone is insufficient | none |
| 3.1 coefficients | distinct binary m,n; m=n on one binary coordinate | distinct case classes 4,2,2,1 across −1,0,1; coincident case at −1/2 actual 2 vs claimed 1, at 1/2 actual 1 vs claimed 2 | Check false without distinctness | R01 |
| 3.1 zero dilation | c=0, t=−1 and 1 | meet of all levels = equality; empty meet = universal relation; x_(0ξ) gives the same two values | zero convention correct | none |
| 3.2 variance | coefficients 3/2,−2 at sizes 2,3; zero | variance = norm² = (9/4)log 2+4log 3 = 5.95403031; at zero both 0 | weights and finite support correct | none |
| 3.3 rotation | unit pairs (1,0), (1/√2,1/√2); wrong pair (1,1) | rotated variance log 2, log 2, 2log 2 respectively | unit-pair restriction distinguishes rescaling | none |
| 3.4 symmetries | empty N; binary split | empty space has one path and S one element; copy₀ misses the path reading coordinate 1 for the binary split | repaired non-group assertion correct | prior F01 repaired |
| 3.5 copy order | τ₀(n)=2n, τ₁(n)=2n+1 | composites 4n+2 and 4n+1; finite swap interchanges the relevant coordinates | commuting requires the intervening renaming | none |
| 4.1 label direction | ℤ and zero ring, shifts 0 and 1 | over ℤ: 0≤1 true, 1≤0 false; zero ring: both entry implications true | repaired Check correct | prior F02 repaired |
| 4.2 frames | coordinate bit and majority of three bits | agreement 6/8=3/4; a single-coordinate indicator gives agreement 1,0 or 1/2 | a fixed frame does not cover every pair of labels | none |
| 4.3 exponential value | coin; the three labels in its numerical Check | L=e^β√2; slope at 10⁻⁵ is 1.500062886, limit .7−1.2+2=1.5 | displayed rounding correct | none |
| 5.1 row mass | (12,−5); (1+i,1); zero row; nonintegral (1/2); product (2)(1,1) | masses 17,√2+1,0,1/2; product mass 4 = 2·2 | integral lower bound and product bound correct | prior F04 repaired |
| 5.2 Hadamard size | merge (1,−1); merge (1,1); identity n; no rows | 0<log 3; log 3=log 3; n log 2; 0 | offset and merging direction correct | none |
| 5.3 prime weights/orders | ℚ:12,3/4,0; ℚ(i):2 at (1+i); multiplicativity | ord₂ values 2,−2,0; ramified order 2, weight log 2/2; ord₂9=0=2−2 | sign repair sound; multiplication already supplied | R02 |
| 5.4 product inequality | 12; 1+i; 1+√2; nonintegral 2/3 | log 12 on all sides; log 2/2 on all sides; 0=0<log(1+√2); log 2>log(2/3) without integrality | degree and support clauses correct | none |
| 6.1 convex volumes | zero ring; Δ_ℓ on (ℓ) and unit | C1 and V1 would force 1≤0 over zero ring; scalar values β−1 and β | layer 6 excludes zero ring through its laws, unlike layer 4 | none |
| 6.2(a) bounded convexity | constant 7; t↦t | values 7=7; second function exceeds every upper bound | theorem true, already native in greater generality | R03 |
| 6.2(b,c) raising | max(t,0); zero 1×1 matrix; surjective identity; no rows | at b=−1: 0≠0+1 if only t≥0 bound assumed; zero matrix stays 0; identity β→β+c; no rows 0→0 | two-sided bound and surjectivity essential | none |
| 6.3 pair values/orders | Δ₂, e=1, a=4 and 3; a=0 | max(−2,−1)=−1; max(0,−1)=0≠−1; a=0 gives −e for every e | scalar order predicate handles zero separately from total primeOrder | none |
| 6.4 H,U,N | Δ₂ shifts −1 then −2; J₀ with variance12; empty alphabet | Δ₂ values −1,−1, not −2; J₀ difference1−1=0<e⁻⁵≈.006738; empty variance0 never12 | repaired nonempty qualification correct | prior F01 repaired |
| 7.1 family bound | row(12,1), shifts(0,−2), primes2,3; empty alphabet | J₀=0, Δ₂=−2, Δ₃=−1; loss log12≤log13; empty alphabet has no lower-tail test at variance12 | repaired empty-alphabet family and loss bound agree | none |
| 7.2 power limit | a=12 and 1 | log145/2=2.488366871; log(12ⁿ+1)/n→log12; log2/n→0 for1 | removes additive 1 with nonzero integral hypothesis | none |
| 8.1 realization | J₀; equal shifts, distinct paths; zero-path shifts0,2 | d=2β−β−β=0; ordered zero-path distance2; values β unbounded below | quotient and absence of least subspace consistent | none |
| 8.2 convex realized values | J₀ with endpoint shift pairs(1,0),(0,1) | endpoint maxima1,1; midpoint maximum1/2≤1, not equality | convex, not affine | none |
| 8.3 exact action | β=2,c=3; two shifts2 and3 | value5, whereas wrong sign gives−1; composite increment5=2+3 | action sign and composition correct | none |

### Source locators and wording

All fifteen seeded targets were opened against LSABC26 at the recorded revision. These are source-code locators: declaration and file names are the stable locators, and there are no printed page or theorem numbers to invent. No manifest entry was flagged unverified, no additional cited work was missing, and no source fetch or manifest rewrite was needed. The source’s mixed-alphabet setting was distinguished from the roadmap’s general alphabet; its generalizations have explicit routes. The following records the sampled comparison, not a certification of the entire external Lean development.

| sampled section | LSABC26 locator opened | hypotheses and support |
|---|---|---|
| 1.1 Balanced maps | `Lib/Probability/Balanced.lean`: `IsBalanced`, composition/product APIs, fibre-count criterion; lines 33–127 | product decomposition matches; finite/nonempty hypotheses for cardinality and surjectivity retained |
| 1.2 Variables and renamings | `Lib/Probability/SampleSpace.lean`: `DependsOnFinite`, `mem_localPerms`, action API; lines 52, 136, 180–245 | finite coordinate dependence and inverse transport match |
| 1.3 Splittings and relabelling | `New/Model/Gaussian/Profile/Copies.lean`: split bijection, relabelling permutation, `relabelOn`; lines 1348–1500 | source binary splitting read; arbitrary size-class criterion and general injection extension are explicit roadmap/supplier deductions |
| 2.1 Uniform variables | `Lib/Probability/Independent.lean`: `Uniform`, `Uniform.exists_smul_eq`, `shear`, `subfamily`; lines 47–140 | finite patterns and balanced maps; source shear even works for noncommutative additive groups |
| 2.2 Independent variables | same file: `Independent`, `Independent.uniform_pair`, `comp`, `independent_pattern`; lines 176–206, 230–244 | counting definition, finite dependence and disjointness agree; arbitrary finite target existence uses available alphabet sizes |
| 2.4 Abelian-group variables | same file: `add_of_uniform_mk`, `exists_mk_eq`; lines 325–349 | additive commutativity, subgroup quotients, uniform joint variable and kernel equality retained |
| 2.5 Copies of variables | `Profile/Copies.lean`: `DependsOnFinite.eventually_smul_eq`, `Uniform.comp_restrictCopy`, `DependsOnFinite.independent_comp_restrictCopy`, `Independent.exists_smul_eq_comp_restrictCopy`; lines 1576–1610 | one finite set supports the finite family; copying disjoint coordinates preserves uniformity and gives independence |
| 3.1 Coefficient paths | `Profile/Basic.lean`: `PartitionProfile`, `ofCoeffs`, `iInf_dilate`, `ofCoeffs_smul`; lines 106–154, 216–247 | all real levels, finite coefficients and nonnegative dilation agree; R01 is the roadmap’s rewritten Check, not a source error |
| 3.2 Variance | same file: `siteVariance`; `Profile/Copies.lean`: `siteVariance_rotateCoeffs`; lines 90 and 1674 | positive log weights, finite sums and squared norm agree; general-alphabet norm comes through EntropyProfilesAndGaussianModels |
| 3.5 Relabelling paths | `Profile/Copies.lean`: eventual finite relabelling, copy/rotation equivariance and commutation; lines 1938–2008 | eventual agreement applies to a finite family; compositions agree after renaming, not literally |
| 4.1 Labels | `Profile/Frame.lean`: `Label`, symmetry/scaling/shift definitions, `Label.vadd_def`; lines 38–59 | path equality plus shift order, and shift sign agree; the matrix-direction Check needs the repaired ring qualification |
| 5.3 Weights and prime orders | `Lib/NumberField/Prime/Weight.lean`: `normalizedLogNorm`, `divisor`, `exists_divisor_eq`; `Lib/Valuation/Discrete/Dedekind.lean`: `valuation_eq_exp_neg_ord`, `ord_algebraMap_nonneg`, `le_ord_iff_mem_pow`, `hasFiniteSupport_ord` | degree-normalized log norm and order convention agree; nonzero hypothesis for ideal-power membership retained; native overlap R02 |
| 6.2 Raising shifts | `Lib/Convex/Bounded.lean`: `eq_of_forall_le`, `apply_add_eq_of_le_on_line`, lines 45,61; `LogVolume/Basic.lean`: `ConvexLogVolume.raise`, line120 | whole-space convexity and bound for every real t; surjectivity for raising; native overlap R03 |
| 6.3 Pair values/orders | `LogVolume/Basic.lean`: `pairLogVolume`, `HasOrderGE`, lines73,81 | rows(1,1) and(a,1), label order and negative exponent agree; roadmap’s consequences follow from V1 and raising |
| 8.3 Exact actions | `LogVolume/Realization.lean`: `apply_smul`, `labelAction`, `labelAction_lattice`, `action`, lines62–118; `New/Foundations/RankModule/LogVolume.lean`: `exists_action` | source supplies relabelling action; real shifts, exactness and uniqueness use DimensionModulesAndDefinableSubspacesPartII §13.5, not a stronger reading of the source’s integer formula |

Seven further prose comparisons covered §§4.2, 4.3, 5.1, 6.1, 6.4, 7.1 and 8.2. I read the relevant frame, exponential, row-mass, Gaussian-volume, family and realization descriptions beside the roadmap. Shared mathematical formulas and short conventional names were not counted as copied expression. I found no copied nonmathematical passage or transferred table. In particular the row-mass rewrite imports the existing house facts in its own prose, and the numerical examples were recalculated above.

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
| `TauCeti/Analysis/Convex/BddAbove.lean:56` | `ConvexOn.eq_of_bddAbove`: exact duplicate of §6.2(a), in greater generality; R03 |
| `Mathlib/Analysis/SpecialFunctions/ExpDeriv.lean:304`; `Mathlib/Analysis/Calculus/Deriv/Add.lean:222`; `Mathlib/Analysis/Calculus/Deriv/Slope.lean:89` | `HasDerivAt.exp`, `HasDerivAt.sum`, `HasDerivAt.tendsto_slope_zero_right`: derivative and slope route of §4.3 |
| `Mathlib/NumberTheory/NumberField/House.lean:40,47,51,53,59,62,71,76,95,102` | native house, finite-sum bound, nonnegativity, product/addition bounds, powers, natural multiples, integer value, integral lower bound and norm bound; prior F04 repaired |
| `TauCeti/NumberTheory/Height/House.lean:149,200` | `TauCeti.house_eq_numberField_house`, `TauCeti.house_map`: adapter and invariance under embeddings |
| `TauCeti/RingTheory/Valuation/Discrete/Order.lean:58,86,104,156` | `Valuation.ord`, `ord_zero`, `valuation_eq_exp_neg_ord`, `ord_mul`: exact native order and law; R02 |
| `Mathlib/RingTheory/DedekindDomain/AdicValuation/Valuation.lean:250,319,338` | `intValuation_le_pow_iff_mem`, `valuation`, `valuation_of_algebraMap`: sign and integral comparison |
| `Mathlib/RingTheory/DedekindDomain/Factorization.lean:147,270` | `Ideal.finite_factors`, `finprod_heightOneSpectrum_factorization`: finite factorization of nonzero ideals |
| `Mathlib/NumberTheory/NumberField/Completion/FinitePlace.lean:119,237` | `one_lt_absNorm`, `embedding_mul_absNorm`: norm positivity and finite-place normalization |
| `Mathlib/RingTheory/Ideal/Norm/AbsNorm.lean:504`; `Mathlib/NumberTheory/NumberField/ProductFormula.lean:47` | `Ideal.absNorm_span_singleton`, `FinitePlace.prod_eq_inv_abs_norm_int`: nonzero integral product formula |
| `Mathlib/NumberTheory/NumberField/InfinitePlace/Basic.lean:336,371`; `Mathlib/RingTheory/Norm/Defs.lean:99` | `sum_mult_eq`, `prod_eq_abs_norm`, `Algebra.norm_algebraMap`: degree multiplicities and rational-scalar norm |
| `TauCeti/NumberTheory/NumberField/RingOfIntegers/Norm.lean:116` | `NumberField.abs_norm_le_pow`: all complex conjugates bounded by C implies absolute norm at most C^d |
| `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean:329` | `Matrix.mulVec_surjective_iff_exists_right_inverse`: finite free surjections and the kernel form of V1 |
| `Mathlib/Topology/UniformSpace/Cauchy.lean:35` | native `IsComplete` is a predicate on a set in a uniform space, not this package’s calculus-completeness predicate |

The scope comparison read the open heads of EntropyProfilesAndGaussianModels (#7099), its Part II (#7129), GaussianModelsFromPlanarPricesPartII (#7258), ArakelovDegreesOnArithmeticGaussianGeometriesPartII (#7271) and RealisationOfMatrixRankFunctionals (#7014), together with EffectiveCountsOfNumberFieldsAndClassGroupTorsion on main. The first provides the alphabet and general partition-path calculus; its Part II develops Gaussian models and central limits. The planar-price and Arakelov roadmaps own their respective model constructions and degree bounds, not an arbitrary convex-log-volume realization. The prime-order overlap with the main effective-counts roadmap leads to native Tau Ceti, as R02 records.

Additional object searches and scope reads included ArithmeticTensorPrices, RandomMatrices and Exchangeability on main, and CATZeroSpaces §5.2. ArithmeticTensorPrices §2.1, lines 134–150, gives the base-2 product normalization; multiplying its finite-place inequality by −log 2 yields the direction used here. It does not supply the composite house-bound headline with support equality. RandomMatrices’ product-measure constructions do not give finite renamings on one prescribed coordinate alphabet. Exchangeability’s permutation invariance is not the counting-uniformity equivalence. No rival fully qualified Lean declaration was found; supplier definitions are explicitly reproduced in this package’s distinct namespace as adapters.

Overlap check: read EntropyProfilesAndGaussianModels, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII, RealisationOfMatrixRankFunctionals, EffectiveCountsOfNumberFieldsAndClassGroupTorsion; alphabets, renamings and general partition paths belong to EntropyProfilesAndGaussianModels, label-increasing matrices to RealisationOfMatrixRankFunctionals, prime order to pinned Tau Ceti, and the other compared scopes share no newly owned construction.

### Supplier citations and scheduling

The table resolves each cross-roadmap prerequisite in the sections. EPGM denotes EntropyProfilesAndGaussianModels at #7099, RMRF denotes RealisationOfMatrixRankFunctionals at #7014, and DMDS and DMDS PartII denote the two DimensionModulesAndDefinableSubspaces supplier packages, read at f006b90 and d27abb8. For the latter two, section contents are verified but newer-head coverage could not be established; see Not verifiable. The referenced paths are `TauCetiRoadmap/<Name>/README.md` for content roadmaps and `packages/<Name>/README.md` for the two board packages.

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
| 8.3 | DMDS PartII §13.5 | yes | yes | no condition relating action and order; hypothesis holds by 6.2(c) and (C2) |
| 8.3 | DMDS §7.3 | yes | yes | |
| 2.6, Check | EPGM §3.1 | yes | yes | uniform finite entropy, lines 235–255 |
| 3.5, Check | EPGM §4.4 | yes | yes | filtration operations, lines 384–410 |
| Conventions: calculus carriers | DMDS §1.1 | yes, at recorded head | yes | P0–P6, lines 56–103 |
| Conventions: distance/completeness | DMDS §1.2 | yes, at recorded head | yes | pseudometric and Cauchy completeness, lines 104–130 |
| Conventions: strictness | DMDS §2.1 | yes, at recorded head | yes | equality from order and value, lines 156–179 |
| Conventions: excluded formula evaluation | DMDS §8.2 | yes, at recorded head | yes | requires least subspace; lines 825–850 |
| 6.1, Check | DMDS PartII §13.5 | yes, at recorded head | yes | maximum-basis example and invariant action |
| 5.4, Check | ArithmeticTensorPrices §2.1 | yes | yes | base-2 product formula, lines 134–150 |

No new supplier addition, supplier gap or upward citation was found. Positive weights in EPGM §4.7 are not used at zero: the separately defined zero path handles zero rotation coefficients. DMDS PartII §13.3’s nonempty label type is supplied by (zero,0), even for an empty coordinate alphabet. The general formula evaluation of DMDS §8.2 requires a least subspace and therefore cannot replace the generated-completion interface in the uniqueness statement.

The prescribed dependency and section commands returned:

```text
depcheck: 55 roadmaps, 191 edges, 0 problem(s)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Lean headlines, probes and downstream use

`Suggested.lean` elaborated from the pinned content environment with exit status 0. The only warnings were nine “declaration uses sorry” warnings, at lines 319, 329, 345, 353, 363, 415, 484, 523 and 536. Its 557 lines contain no admitted data, forbidden options or imports of roadmap modules. No package content was edited.

A separate elaboration printed `#check @name` for all 48 declarations. Their types were compared with the README: number-field structure, finite arities, splitting, finite dependence, unit-pair conditions and surjectivity remain present where needed. No lost section binder was found. The two DimensionModules supplier interfaces and the label-increasing predicate were read against their owning statements; their repeated bodies are documented adapters. Every name attributed to this roadmap in the README is accounted for in the Lean file.

Every admitted theorem was tried with `rfl`, a closing `simp`, `infer_instance`, and a closing single-lemma `exact?` search on a copy. All nine attempts fell through to `sorry`. None is a boundary computation or a mirrored README Check, and no padding correction was established. This does not claim exhaustive proof search. The coincident-coordinate counterexample in R01 was separately proved without adding any new admission.

| README headline or additional deep result | Lean acceptance statement | outcome |
|---|---|---|
| §2.6 counting/product-law comparison | `Alphabet.isCountingUniform_iff`, `Alphabet.IsCountingIndependent.indepFun`, `Alphabet.isCountingIndependent_iff_indepFun` | finite target/finite dependence and fresh-coordinate hypotheses present |
| §5.4 product inequality | `sum_primeWeight_mul_primeOrder_le` | both inequalities and support-equality implication present |
| §6.2(c) raising | `ConvexLogVolumeFunction.vol_addShift` | arbitrary real shift, actual volume, surjective matrix and row count present |
| §§8.1,8.3 realization and action | `ConvexLogVolumeFunction.exists_realisation` | strict complete calculus, boxes, bordered value and exact action present |
| §8.3 uniqueness on completed labelled formulas | named in module docstring, lines 35–42 | generated formula images and completion carrier absent at pins; no stand-in asserted |
| §2.3(b) moving independent copies | `Alphabet.exists_isRenamingOn_isCountingIndependent` | actual finite-dependent variable and infinite-size-class hypothesis |
| §2.4(b) group quotient | `Alphabet.exists_isCountingUniform_quotient` | additive commutativity, subgroups, uniform quotient and kernel identity |
| §3.3(c) rotations | `Alphabet.Splitting.rotatePath_coeffPath` | coefficient-path equality and variance preservation |

Downstream use: counting probability comparison, 6 clauses: alphabet/product factors → EPGM §1.1 and `Alphabet`; finite coordinate dependence → §1.2; counting-uniform map → §2.1; counting independence → §2.2; native product measure/discrete law → §2.6 and `Measure.infinitePi`; converse using fresh coordinates → §§2.2(c),2.6(b). The three comparison signatures carry these hypotheses.

Downstream use: number-field product bound, 5 clauses: number field/nonzero integral element → native `NumberField`, `RingOfIntegers` and explicit z ≠ 0; weights/orders → §5.3, with native order correction R02; arbitrary finite prime set → §5.4; support equality → §§5.3(c),5.4; house bound → `NumberField.abs_norm_le_pow` and §5.1. All five clauses occur in `sum_primeWeight_mul_primeOrder_le`.

Downstream use: realization with exact raising/action, 8 clauses: coefficient-path labels → §§3.1,4.1; convex volume → §6.1 and DMDS PartII §13.1; exact shift formula → §6.2(c), with native convexity input R03; strict complete calculus → DMDS PartII §§10.2,13.3,13.4; boxes → DMDS §3.2 and §8.1; bordered volume identity → §8.1 and DMDS PartII §13.4; exact symmetry/real-shift action → §8.3, DMDS §7.3 and DMDS PartII §13.5; uniqueness on generated formulas → DMDS PartII §13.5, explicitly named as not statable at pins. `vol_addShift` and `exists_realisation` state the available interfaces on the actual volume and calculus carriers.

### Source independence and scope

There are 30 section-level source clauses, all citing LSABC26. Its repository organization is not reproduced as a chapter plan. The needs force finite variables before coefficient-path operations, then frames before convex volumes and realization. The number-field branch in Layer 5 is independent of Layers 1–4; Layer 7 combines that branch with volumes. The counting-to-measure bridge and general-alphabet extensions have their own scope and routes. The source’s Basic/Copies/Frame file sequence shares necessary dependencies, not an independently chosen chapter order imposed on this roadmap.

The source README identifies LSABC26 as Sernau’s 2026 GitHub rewrite crediting Alpöge et al.; it is not a refereed journal or academic-publisher venue. Its log-volume and realization files carry the general headline abstraction. Original Alpöge–Anonymous–Claude files at 91ea0fd were also examined by object: `Framework/GaussianModelRealization/TaggedFunctionalRealization/Shift.lean`, `GaussianRealReal.lean` and `InstCompleteSpaceSub.lean` provide shifts of generated sublattices, Gaussian evaluations and completeness infrastructure. They establish related arithmetic Gaussian geometry, but I did not establish the identification with realization of an arbitrary convex log volume satisfying this roadmap’s laws. Thus decision 1 covers identified original objects without resolving that broader coverage question. No refereed source for the latter abstraction is cited by the package. The subject is mathematics and its lowest carriers are native finite types, setoids, matrices, product measures and number fields. No author identity was supplied for a personal-authorship comparison.

Source independence: 22 passages compared with 1 cited source; no copied nonmathematical passage identified. Largest share LSABC26, 30 of 30 section-level source clauses; repository contents compared with LSABC26: independent, with the principal order forced by the stated dependencies.

Research link: LSABC26 (Sernau with Claude, 2026, crediting Alpöge et al.) uses Gaussian log volumes and local families in its abc development, as its README and product-formula files state. Layer 5 connects to the classical number-field product formula. This describes the source’s research purpose, not certification of its final arithmetic claims.

Scope: POSSIBLY OUT OF SCOPE — number theory and probability on native library carriers. LSABC26 is a GitHub formalization (2026), with no refereed venue verified for its general convex-log-volume raising and realization targets. Original Alpöge–Anonymous–Claude shifts, Gaussian evaluations and completeness were read, but identification with arbitrary convex-log-volume realization was not established. Decision 1 covers those identified original objects; its coverage of this further abstraction remains a human question.

## Not verifiable

- The two DimensionModules supplier packages were readable at f006b90 and d27abb8 and their cited sections were opened. No newer package-head association was available in the supplied board inventory or open content-roadmap listing. Their section contents are verified at those revisions; freshness beyond them is not claimed. This is not evidence that the suppliers or cited sections are absent.
- The external LSABC26 development was not rebuilt. Reading its declarations and local proofs does not certify its full dependency graph or its final claimed arithmetic theorems.
- The identification needed to extend maintainers’ decision 1 to every general convex-log-volume headline was not established. No source text used for the fifteen locator checks was unavailable, and no missing-reference request was needed.
- The brief supplies no pull-request author identity for comparing personal authorship with source ownership.
- Automatic checks set aside as false positives: this package’s declared names are not required to exist already in the libraries; the two DimensionModules suppliers have the cited sections at the readable package revisions; the native `IsComplete` name denotes a different object. No failing dependency or section-check output was set aside.

## Source issues

- none

## For the human reviewers

- LSABC26 carries the arbitrary convex-log-volume abstraction and realization in an unrefereed rewrite. Original arithmetic Gaussian shifts and completeness were identified, but coverage of the full abstraction by decision 1 remains unverified; see the scope assessment.
- The manifest records Apache-2.0 for LSABC26. The Lean statements adapt that formalization’s mathematics and supplier interfaces; compatibility of any protectable adapted expression with the project licence remains for human review.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "89bcffce1fed87757f243947bf29be428652e25e", "job": "REV-PKG-LogVolumesOfLabelledMatricesAndTheirModels~3", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
