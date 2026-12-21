<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40784#issuecomment-7902712150 -->
Review (codex) of 6ba809c

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The field is number theory and probability, with native Mathlib carriers. LSABC26 is a GitHub formalization (2026), not a refereed venue. Its raising/realization and convex-log-volume notions were read; no refereed source for those targets is cited. Decision 1 was reconsidered by object: original Alpöge–Anonymous–Claude renamings and partition-path norms were identified, but coverage of the convex-log-volume abstraction and its realization was not established. The comparison with counting laws is also explicitly this roadmap’s contribution. Human confirmation of the exception’s coverage remains necessary.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 22 passages compared with 1 source; no copied nonmathematical passage identified. Largest share LSABC26, 30 of 30 section-level source clauses; contents compared through its repository/file organization: independent, with the principal layer order forced by the stated needs.

**Research link:** LSABC26 (Sernau with Claude, 2026, crediting Alpöge et al.) places the Gaussian log-volume and family constructions in its abc development; its README and the log-volume/product-formula source files support that link. Layer 5 uses the classical number-field product formula. This records the source’s research purpose, not certification of its ultimate theorems.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The empty alphabet makes the symmetry monoid a group and makes the lower-tail condition vacuous.

   The generality convention includes a valid instance on which §3.4(c) is false. In `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md`, line 38 allows every split alphabet, but line 384 asserts that the symmetry monoid is not a group. Take the coordinate type N empty. Its splitting exists vacuously, Ω is a singleton, `Setoid Ω` is a singleton, and therefore the entire path space and its endomorphism monoid are singletons. Both copies are the identity; S is the trivial group. `Alphabet` and `Alphabet.Splitting` in `Suggested.lean`, lines 79 and 294, impose no nonemptiness condition. I also elaborated proofs that the path space and S are subsingletons on this instance.

   The same missing hypothesis affects the Checks at README lines 697 and 736 and their summaries at lines 704 and 764. On the empty alphabet every finitely supported ξ is zero, so var(ξ) = 0. No ξ has variance 12; hence (N) holds vacuously. J₀ does not fail (N), and the J₀/Δ_ℓ example over ℚ/ℤ does satisfy the stated family conditions. Keep the general alphabet convention, but qualify these negative assertions by N being nonempty. For that case choose n and ξ_n = √(12/log s(n)), all other coefficients zero: var(ξ) = 12 and J₀ gives difference 0 < exp(−5), exactly the intended counterexample. Record the empty case as the trivial symmetry monoid with vacuous (N).

2. **F02** (P2) The label-direction Check needs a nonzero coefficient ring.

   The Check in §4.1 asserts a direction distinction that disappears over an allowed ring. In `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md`, line 450, (1) is said not to be label-increasing from ((x,1)) to ((x,0)), nor between unequal paths. In the zero ring (1) = (0); the implication defining label-increasingness has a false premise at every entry. Both directions, and every pair of paths, are label-increasing. This follows directly from `IsLabelIncreasing` at `Suggested.lean`, line 148, and agrees with the zero-matrix clause of `TauCetiRoadmap/RealisationOfMatrixRankFunctionals/README.md`, §1.1, lines 66–78, at pull request #7014.

   Begin this Check with “Over a nonzero ring, for example ℤ”. No restriction on the definition or general layer is needed. I elaborated the zero-ring counterinstance with `[CommRing R] [Subsingleton R]`: for any two labellings, `IsLabelIncreasing a b (1 : Matrix Unit Unit R)` follows because every entry equals zero. Over ℤ the reverse direction instead requires the false inequality 1 ≤ 0, so the proposed qualification restores the intended test.

3. **F03** (P2) The claimed positivity of prime order on multiples includes zero, whose order is defined to be zero.

   The sign Check contradicts the total-function convention the roadmap correctly uses elsewhere. In `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md`, line 561, “ord is positive on the multiples of 𝔭” includes 0 ∈ 𝔭. Lines 545 and 551 explicitly reserve the nonzero hypothesis for the valuation and ideal-membership identities; `primeOrder` in `Suggested.lean`, line 476, returns 0 at zero. Thus at K = ℚ, 𝔭 = (2), z = 0, membership is true and the asserted strict positivity is 0 > 0, false.

   Change the phrase to “ord is positive on the nonzero elements of 𝔭”. The surrounding statement that the weighted sum is nonnegative on all integral elements remains correct: at zero its terms are all 0. The calculation for 12 stays ord₂(12) = 2.

4. **F04** (P2) Section 5.1(a) replans house inequalities already proved by Mathlib.

   This new roadmap assigns an implementer results that the pinned library already supplies. In `packages/LogVolumesOfLabelledMatricesAndTheirModels/README.md`, lines 508–510, “Prove” includes nonnegativity, the addition and multiplication inequalities, powers, natural multiples, integer values and the lower bound for a nonzero algebraic integer. These are precisely `NumberField.house_nonneg`, `house_add_le`, `house_mul_le`, `house_pow`, `house_nat_mul`, `house_intCast` and `one_le_house_of_isIntegral` in `Mathlib/NumberTheory/NumberField/House.lean`, lines 51, 59, 53, 62, 71, 76 and 95. I opened the statements at the pin; they apply to the ring-of-integers elements here, and several have the stronger hypothesis of an arbitrary number-field element. The route at line 514 already cites these declarations, but still presents them as work to prove.

   Make these existing house facts imported inputs, recorded in the existing supplier contract, rather than targets of §5.1(a). Keep the row-mass construction and its results (b), (c), and the section’s identity. For example, on z = 12 the existing integral lower-bound theorem already supplies 1 ≤ 12; no new house theorem is needed to deduce a nonzero row’s mass bound. This finding concerns the duplicated library targets, not the new logarithmic product theorem or the row-mass adapter.

**Summary.** Possibly out of scope: coverage of the convex-log-volume abstraction by the maintainers’ source exception remains unverified. The previous fibre-count finding is repaired, and the Lean file elaborates with only nine `sorry` warnings. Four findings remain: the empty alphabet invalidates the non-group and lower-tail examples, the zero ring invalidates a label-direction Check, the order-at-zero convention contradicts a positivity sentence, and §5.1(a) replans existing Mathlib results. There are no small corrections and one format note; the scope question does not contribute to the finding count.

## N01 — Restore section signs when the four pending suppliers enter the content repository.

The repeated full-name citations such as “EntropyProfilesAndGaussianModels 1.1” are unambiguous and the dependency check retains their edges. The previous note remains a formatting follow-up: write “§1.1” when the suppliers are available to the section checker. This is not a blocking citation ambiguity or a request to change the merge order.

## Verified sound

### Previous remarks and their repairs

I checked the old finding first, then the changed passages and the same patterns elsewhere. The following quotations are from this package, not its sources.

| previous remark | status | passage and verification |
|---|---|---|
| F01, fibre count in §2.2 | repaired | README line 189 now says “fibres with 1, 0, 0 and 1 elements on Ω_({0})”. Enumerating its two outcomes gives precisely those four counts. Enlarging support to two binary coordinates instead gives 2,0,0,2. |
| C01, existence of supplier Lean definitions | earlier premise refuted; no repair needed | README line 42 says “restated there with identical bodies”. The supplier package at f006b90 has `CalculusData`, its submodule laws, distance, completeness, strictness and boxes; the Part II package at d27abb8 has exact maps and log volumes. All eight bodies, plus `IsLabelIncreasing`, compare identically with this package. The earlier conclusion from the design-only copies was incorrect. |
| C02, source-name collisions | repaired | README line 39 now says “with three exceptions” and lists `symmetries`, `vol`, `shift`. LSABC26 `New/Foundations/Place/Basic.lean` (`symmetries`), `New/Foundations/RankModule/LogVolume.lean` (`vol`) and `Lib/ValuedLattice/RealFiltration/Basic.lean` (`shift`) contain those names. |
| C03, existing Tau Ceti norm bound | repaired | README line 578 adds “Tau Ceti `NumberField.abs_norm_le_pow` gives abs(N(z)) ≤ house(z)^d”. The declaration at `TauCeti/NumberTheory/NumberField/RingOfIntegers/Norm.lean`, line 116, has exactly the required conjugate-bound hypothesis. It is also in the needs line and contracts. |
| N01, signs on supplier citations | unchanged, nonblocking | The complete supplier name is repeated before each id; the mechanical dependency result below retains the edges. See N01 above. |
| N02, finite coefficients in §3.2 | repaired | README line 334 says “For every finitely supported ξ”. For coefficients 1 at every binary coordinate the proposed variance would diverge; this input is now excluded. |
| N03, library file pointers | repaired | The contract names “`Data/Finsupp/Defs.lean`”, “`Data/Finsupp/Basic.lean`”, core Lean for `Setoid`, and “`Order/Setoid/Basic.lean`”. At the pin the first two definitions are at lines 88 and 264; `Setoid.ker` and `Setoid.completeLattice` are at lines 80 and 186 of the latter file. |
| N04, attribution of Checks | repaired | Source clauses now say, for example, “Both Checks are examples in the description of frame” (README line 474). The Balanced, coefficient-path, rotation, convex-volume and family source clauses also identify their adapted examples. The numerical Checks were recomputed below. Attribution alone was not treated as a licence to copy wording. |
| N05, headlines versus additional theorems | repaired | README line 40 says “It also states three further results the roadmap is built to reach”. The module docstring makes the same distinction for §§2.3(b), 2.4(b), 3.3(c); the four summary headlines remain identified separately. |

### Mathematics and adversarial instances

The table includes all 15 sampled targets, the headline theorems, every finding’s mathematical target, and supplementary tests of the other layers. For unchanged material I reused earlier rows only where they actually recorded computed values; the newly found empty and zero cases supersede the earlier positive conclusions on those cases. A finite list of instances is evidence against mistakes, not a proof of a universal statement. I also read the definitions, hypotheses and proof routes: the general counting-to-measure bridge, general-alphabet extensions and real-shift completion statements are presented as this roadmap’s deductions, rather than attributed verbatim to the narrower source.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| 1.1 balancedness and onto | empty domain; fibres 3,1; ℤ/6 → ℤ/3 | empty fibres all 0, balanced but not onto nonempty target; 3 ≠ 1; three fibres of size 2, 6 = 3·2 | nonempty hypothesis in (b) essential; fibre criterion correct | none |
| 1.2 action and renaming criterion | binary flip at 0; ternary 3-cycle; full binary flip | transported coordinate 0 is 1−ω(0), coordinate 1 unchanged; g·1₀ = 1₁ but 1₀∘g = 1₂; full flip moves infinitely many coordinates | inverse and finite-support conventions correct | none |
| 1.3 splitting and finite relabelling | one size-3 coordinate; mixed τ_a(m,l)=(m,2l+a); empty N | both size-preserving injections must fix the sole size-3 coordinate, so images intersect; τ₁(0,1)=(0,3), τ₀(1,2)=(1,4); empty images partition ∅ | criterion and construction correct; empty splitting permitted | feeds R01 |
| 2.1 uniform variables | projection and Boolean AND on two bits | projection fibres 2,2; AND fibres 3,1 | first uniform, second not | none |
| 2.2 independence | diagonal pair; (ω₀,ω₀+ω₁); three values on binary alphabet | diagonal fibres 1,0,0,1; XOR pair fibres 1,1,1,1; 3 does not divide 2ⁿ | repaired count and nonexistence correct | old F01 repaired |
| 2.3 moving independent variables | one binary coordinate without fresh coordinates; independent extra bit | pair of a coordinate and any permutation of it has 2 nonempty cells out of 4; with fresh bit all four cells have probability 1/4 | infinite-size-class hypothesis prevents obstruction | none |
| 2.4 group quotient | ℤ/4, subgroup {0,2}; independent bits T,U/2 | T+U takes 0,1,2,3 once each; dependent substitute 3T takes only 0,3 | independence cannot be dropped | none |
| 2.5 copies | binary τ₁(n)=2n+1; X=ω₀ | X∘h₁=ω₁, also the transported X under swap(0,1) | direction correct | none |
| 2.6 uniform-law and independence comparisons | eight equiprobable outcomes, marginal counts (4,4),(2,6); null-point modification on infinite binary product | joint cells 1,3,1,3 = marginal products/8; after fresh size-8 block cells 8,24,8,24 out of 64; null-point modification preserves probabilities 1/2,1/2 but loses finite dependence | both directions retain necessary finite dependence and fresh-coordinate hypothesis | none |
| 3.1 coefficients and zero scaling | ξ=1_m−1_n; c=0 | successive levels ⊥, π^n, π_m, ⊤ at breaks −1,0,1; zero scaling gives ⊥ for t≤0 and ⊤ for t>0 | negative and zero conventions agree with paths | none |
| 3.2 variance/norm | coefficients 3/2,−2 at sizes 2,3; zero coefficients | variance and squared norm both (9/4)log 2+4log 3 ≈ 5.954; both 0 at zero | repaired finite-support statement correct | none |
| 3.3 rotation identity | unit pairs (1,0),(1/√2,1/√2); wrong pair (1,1) | rotated variances log 2, log 2, 2log 2 respectively for unit binary coefficient | unit-pair restriction necessary; zero weight allowed | none |
| 3.4 symmetry monoid | empty N; binary split with n=0 | empty path space and S each have cardinal 1; copy₀ is identity and onto; nonempty composites move 0 to 2 versus 1 | asserted non-group result false at empty N | R01 |
| 3.5 order of copies and finite relabelling | τ₀(n)=2n, τ₁(n)=2n+1 | τ₀τ₁(n)=4n+2, τ₁τ₀(n)=4n+1; swapping these finite supported coordinates equates the two tested paths | equality requires the stated intervening renaming | none |
| 4.1 labels and matrix direction | ℤ versus zero ring; shifts 0,1 | over ℤ forward requires 0≤1, reverse 1≤0; over zero ring both are True because 1=0 | unconditional Check false | R02 |
| 4.2 frames | coordinate bit versus majority of three bits; coordinate flip | agreement probability 6/8=3/4, distinct from 1,0,1/2 for the possible single-coordinate alternatives; coordinate flip preserves its partition | non-surjectivity of one frame and non-uniqueness of frame representation distinguished | none |
| 4.3 exponential value | variance log 2; three labels with shifts .7,−1.2,2 | L=e^β√2; slope at t=10⁻⁵ ≈1.50006, limiting sum of shifts =1.5 | variance scales quadratically, shift linearly | none |
| 5.1 house and mass | row (12,−5); row (1+i,1); empty row; rational 1/2 | masses 17, √2+1, 0; house(1/2)=1/2<1 outside integral hypothesis | numerical assertions correct; house input already proved | R04 |
| 5.2 Hadamard size | merge (1,−1); merge (1,1); identity of size n; no rows | merged sizes 0<log 3 and log 3=log 3; identity n·log 2; empty sum 0 | merging inequality and offsets correct | none |
| 5.3 orders and weights | 12 and 3/4 in ℚ; 2 in ℚ(i) at (1+i); 0 | ord₂12=2, ord₃12=1, ord₂(3/4)=−2; Gaussian prime order of 2 is 2 with weight log 2/2; ord₂0=0 although 0∈(2) | ramification normalization correct; positivity sentence fails | R03 |
| 5.4 product inequality | 12; 1+i; 1+√2; 2/3; 0 | 2log 2+log 3=log 12=log house(12); log 2/2 on all three sides for 1+i; 0=0<log(1+√2); log 2>log(2/3) without integrality; zero prime sum 0 | field degree, nonzero and integrality hypotheses correct | none |
| 6.1 convex volumes | zero ring; Δ_ℓ on (ℓ) versus unit | V1 and C1 would force 1≤0 over zero ring; Δ_ℓ values β−1 versus β | no convex log volume on zero ring; layer 4 alone still permits it | none |
| 6.2 raising | J₀ on zero 1×1 matrix, on identity; zero rows; convex max(t,0) | zero-matrix value 0 stays 0, not 0+c; identity value β becomes β+c; zero rows give 0=0; max(−1+1,0)=0 whereas max(−1,0)+1=1 | surjectivity and two-sided affine bound are necessary | none |
| 6.3 scalar order | Δ_ℓ, nonzero a, exponent e; unit at e=1; a=0 | pair=max(−ord_ℓ(a),−e), equal to −e iff ord≥e; unit gives 0≠−1; a=0 gives −e for every e | logarithmic order convention differs correctly from total primeOrder(0) | none |
| 6.4 H,U,N | Δ₂ at (2,1), shifts (0,−1), then (0,−2); J₀, nonempty/empty alphabet | Δ₂ values −1 and −1, not −2; for variance 12 J₀ difference 1−1=0<e⁻⁵; empty alphabet has only variance 0 | Δ₂ counterexample correct; J₀ counterexample needs N nonempty | R01 |
| 7.1 family loss | ℚ/ℤ, row (12,1), shifts (0,−2), primes 2,3; empty prime set; empty alphabet | J₀=0, Δ₂=−2, Δ₃=−1, weighted loss log 12≤log 13; empty sum 0; empty-alphabet lower-tail quantification has no instances | loss bounds correct; “no family” false on empty alphabet | R01 |
| 7.2 power limit | a=12, all supporting primes; a=1 | log(12ⁿ+1)/n tends to log 12, equal to weighted order sum; log 2/n tends to 0 for 1, equal to its sum 0 | removes additive 1 with nonzero integral a | none |
| 8.1 realisation and distance | J₀; equal shifts, differing paths; shifts 0,2 | d(U(x,β),U(0,β))=2β−2β=0; ordered zero-path labels at 0,2 have distance 2; values β unbounded below | quotient and absence of least arity-one subspace consistent | none |
| 8.2 convex realised values | J₀ supremum at shift pairs (1,0),(0,1) | endpoint maxima 1,1; midpoint maximum 1/2≤1 | convexity holds; affine substitute fails | none |
| 8.3 exact shifts and composition | β=4, c=2, c′=−3; arity 2 and c=1 | composed shift 3=4+2−3; change of value at arity 2 is 2·1=2; inverse-sign convention would give −2 | action order and exact-map normalization correct | none |

### Source sample and wording

All fifteen seeded targets were read against the cached source at commit 6b1a33c. The manifest has one source key, LSABC26; no source is marked unverified, and no new fetch or manifest edit was needed. These are code sources: locators are file and declaration, not a purported printed page. The source’s mixed sample space is nonempty and has infinitely many copies of each size; where the roadmap generalizes it, the stated supplier route must supply that generalization. In particular the source cannot justify removing nonemptiness in R01.

| sampled section | LSABC26 locator opened | support and limits |
|---|---|---|
| 1.2 | `Lib/Probability/SampleSpace.lean`: `DependsOnFinite`, `pattern_surjective`, `mem_localPerms`, action API (source lines 52–180) | finite-dependence criterion and inverse action supported; general alphabet uses EPGM restrictions |
| 1.3 | `New/Model/Gaussian/Profile/Copies.lean`: `indexCopy`, `bijective_restrictCopy`, `exists_localPerm_permuting_sites`, `relabelOn` | source supplies the mixed-coordinate copies; general splitting criterion is explicitly this roadmap’s cardinal argument |
| 2.2 | `Lib/Probability/Independent.lean`: `Independent`, `Uniform.independent`, `Independent.uniform_pair`, fresh-variable results (176–234) | pair criterion and finite-coordinate independence supported; fresh α is limited here to alphabet products as required |
| 3.2 | `New/Model/Gaussian/Profile/Basic.lean`: `siteVariance`, `siteVariance_smul`, `siteVariance_neg` (90–97) | finite sum and scaling supported; identification with EPGM norm is an additional derivation |
| 3.5 | `New/Model/Gaussian/Profile/Copies.lean`: `eventually_smul_eq_copy`, `exists_smul_eq_of_relabel`, `exists_smul_copy_eq_copy_rev`, `exists_smul_rotate_rotate` | finite-family relabelling supported, not one global finite permutation of an entire infinite copy |
| 4.1 | `New/Model/Gaussian/Profile/Frame.lean`: `Label`, scalar and shift actions (38–54); log-volume preorder | equality on path component and ordered real shifts supported; coefficient-ring exception is R02 |
| 4.2 | same file: `frame`, `exists_frame`, `frames`, `exists_frames`, `exists_map_rotate_frame` (74–105) | joint frame choices and rotation supported; neither a unique frame nor a single surjective frame is asserted |
| 5.1 | `Lib/AsymptoticSpectrum/Tensor/Mass.lean`: `mass`, `mass_nonneg` (34–37); `Lib/NumberField/House/Bounds.lean`, normed-ring construction (47–54); `House/RowNorm.lean`: `mass_mul_le` | mass is sum of norms and multiplication uses triangle/submultiplicativity; house input belongs to Mathlib, R04 |
| 5.2 | `Lib/NumberField/House/RowNorm.lean`: `hadamardSize`, `hadamardSize_nonneg`; `New/Model/Adelic/Lattices/BuiltFrom.lean`: `hadamardSize_mul_selectionMatrix_le` | selection sums columns; logarithmic offset is 1, so empty and zero rows are allowed |
| 5.3 | `Lib/NumberField/Prime/Weight.lean`: `normalizedLogNorm`, `divisor`; `Lib/Valuation/Discrete/Dedekind.lean`: `ord`, `le_ord_iff_mem_pow` | log norm divided by degree; order zero at zero; ideal-power equivalence requires nonzero argument, matching actual target but not R03’s sentence |
| 5.4 | `Prime/Weight.lean`: `normalizedLogAbsNorm_eq_sum_of_subset`, `sum_normalizedLogNorm_mul_divisor_le` (89,98); `House/MeanLogNorm.lean` | finite supporting set gives equality, arbitrary finite set inequality; nonzero integrality retained |
| 6.2 | `Lib/Convex/Bounded.lean`, affine-translation result (61); `New/Model/Gaussian/LogVolume/Basic.lean`: `ConvexLogVolume.raise` (120) | convexity plus global bounded affine error yields exact raising on surjective matrices |
| 7.1 | `New/Model/Gaussian/ProductFormula/Defs.lean`: `LocalLogVolumeFamily` (126–157) | order and bounded-loss fields supported; general local algebras are the roadmap’s extension; R01 concerns the example, not those fields |
| 7.2 | same file, family description; `ProductFormula/LocalFunctional.lean` | intermediate log(house(a)+1), then powers; general local coefficients used through the order and loss laws only |
| 8.3 | `New/Model/Gaussian/LogVolume/Realization.lean`: `apply_smul`, `labelAction`, `labelAction_lattice`, `action` (62–118); `New/Foundations/RankModule/LogVolume.lean`: `exists_action` | source action supported; real shifts and uniqueness resolved through DMDS Part II §13.5, not inferred from the source’s integer bordered formula |

I also compared the changed attributions and prose in §§1.1, 2.6, 3.1, 3.3, 6.1, 6.4 and the Lean module docstring against the relevant source descriptions. No copied nonmathematical passage or transferred table was identified. The shared formulas, short standard expressions and explicitly adapted small examples do not establish copied expression.

### Library and ownership audit

The package is new to main; I found no second copy on main. `additions.json` is empty. The `math.NT` topic and `core = true` classification agree with the number-theory and probability subject. The scope reads of the neighboring heads found no conflicting ownership of the new coefficient-path/log-volume bridge. The shared sample spaces and path calculus belong to EntropyProfilesAndGaussianModels; label-increasing matrices belong to RealisationOfMatrixRankFunctionals; general calculus completion, boxes, log-volume realization and exact maps belong to the two DimensionModules roadmaps. This roadmap supplies the coefficient-path labels, their convex log volumes, and the specialized consequences. The nine re-used supplier bodies have different roadmap namespaces and are identical adapters, not rival constructions.

The library audit included the following declarations opened at the pins. These are statement comparisons, not reliance on an empty name-search result.

| pinned file and line | declaration and conclusion used |
|---|---|
| `Mathlib/Logic/Equiv/Sum.lean:236`; `Mathlib/Logic/Equiv/Basic.lean:195` | `Equiv.sigmaFiberEquiv`, `Equiv.ofFiberEquiv`: decomposition into fibres and matching fibres; no finite-count probability bridge |
| `Mathlib/SetTheory/Cardinal/Arithmetic.lean:242` | `Cardinal.add_eq_self`: infinite-cardinal doubling for the splitting criterion |
| `Mathlib/Probability/ProductMeasure.lean:354,373` | `Measure.infinitePi`, `infinitePi_map_restrict`: product probability and finite restrictions; probability-measure instances matter |
| `Mathlib/Probability/UniformOn.lean:60`; `Mathlib/Probability/Independence/Basic.lean:142` | `uniformOn` is normalized counting measure, not automatically a probability for arbitrary infinite/empty sets; `IndepFun` is measure-theoretic independence, with no built-in finite-coordinate dependence |
| `Mathlib/NumberTheory/NumberField/House.lean:40,51–95` | native house and its already-proved inequalities: R04; not the new row-mass or log-volume carriers |
| `Mathlib/RingTheory/DedekindDomain/AdicValuation/Valuation.lean:250,319,338` | `intValuation_le_pow_iff_mem`, `valuation`, `valuation_of_algebraMap`: sign and integral comparison |
| `Mathlib/RingTheory/DedekindDomain/Factorization.lean:147,270` | `Ideal.finite_factors`, `finprod_heightOneSpectrum_factorization`: nonzero-ideal finite factorization |
| `Mathlib/NumberTheory/NumberField/Completion/FinitePlace.lean:119,237` | `one_lt_absNorm`, `embedding_mul_absNorm`: norm positivity and finite-place normalization |
| `Mathlib/RingTheory/Ideal/Norm/AbsNorm.lean:504`; `Mathlib/NumberTheory/NumberField/ProductFormula.lean:47` | `absNorm_span_singleton`, `FinitePlace.prod_eq_inv_abs_norm_int`: ideal norm and nonzero integral product formula |
| `Mathlib/NumberTheory/NumberField/InfinitePlace/Basic.lean:336,371` | `sum_mult_eq`, `prod_eq_abs_norm`: degree multiplicities and archimedean norm product |
| `TauCeti/NumberTheory/Height/House.lean:149,200` | `TauCeti.house_eq_numberField_house`, `TauCeti.house_map`: compatibility and invariance under embeddings |
| `TauCeti/NumberTheory/NumberField/RingOfIntegers/Norm.lean:116` | `NumberField.abs_norm_le_pow`: repaired route for the upper product bound |
| `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean:329` | `Matrix.mulVec_surjective_iff_exists_right_inverse`: base change of finite free surjections |
| `Mathlib/Topology/UniformSpace/Cauchy.lean:35` | `IsComplete` is a predicate on a set in a uniform space; a same-name hit does not duplicate this package’s calculus completeness predicate |

ArithmeticTensorPrices §2.1, `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, lines 134–150, supplies the normalized product formula with base-2 logarithms. The adapter at this package’s line 589 correctly multiplies by −log 2 with the appropriate inequality direction. It does not duplicate the composite headline’s house bound, support-equality clause and exact local normalization. The new comparison with finite counting independence is likewise absent from the pinned `IndepFun` definition.

The overlap checks found no dropped cited id, conflicting revision of this roadmap, open-revision-only id or competing supplier addition. I read the relevant scopes at #7099, #7129, #7258, #7271 and #7014, and the main roadmap named below. Gaussian models, planar constructions and Arakelov degree estimates remain their respective subjects, rather than a second owner of this roadmap’s convex-volume realization. The main-roadmap style and ownership comparison also included ArithmeticTensorPrices and RandomMatrices.

Overlap check: read EntropyProfilesAndGaussianModels, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII, ArakelovDegreesOnArithmeticGaussianGeometriesPartII, RealisationOfMatrixRankFunctionals, EffectiveCountsOfNumberFieldsAndClassGroupTorsion; shared alphabets, renamings and general paths belong to EntropyProfilesAndGaussianModels, label-increasing matrices to RealisationOfMatrixRankFunctionals, and the other scopes share no newly owned construction.

### Suppliers and scheduling

All cross-roadmap needs were resolved again. In the table, EPGM means EntropyProfilesAndGaussianModels (head of #7099); RMRF means RealisationOfMatrixRankFunctionals (#7014); DMDS and DMDS PartII mean DimensionModulesAndDefinableSubspaces and DimensionModulesAndDefinableSubspacesPartII (supplier packages at f006b90 and d27abb8). Paths are their respective `TauCetiRoadmap/<Name>/README.md` for open content roadmaps and `packages/<Name>/README.md` for board packages. Every listed id was read, rather than inferred from the dependency tool.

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

Additional prose and contract citations were also resolved: EPGM §3.1 for entropy, §4.4 for path operations, and §4.7 for weighted copies; DMDS §§1.1, 1.2, 2.1 for calculus data, §8.2 for evaluation against least subspaces; DMDS PartII §13.5 for the invariant action used in the §6.1 discussion; and ArithmeticTensorPrices §2.1 for the normalization comparison. In DMDS §8.2 the least arity-one subspace is an actual prerequisite, so it cannot substitute for the missing completed-formula carrier in this package’s uniqueness statement. DMDS PartII §13.3 requires a nonempty label type, met by the zero path with shift zero even when N is empty. EPGM §4.7 uses positive weights: zero rotation coefficients are handled here by the separately defined zero path, not fed into a positivity-only supplier result.

Mechanical outputs, from the commands specified for this review:

```text
depcheck: 55 roadmaps, 191 edges, 0 problem(s)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward edge or cycle was found; no supplier addition or gap is introduced. These outputs do not by themselves validate the bare supplier section ids; the manual table does that.

### Lean acceptance test, signatures and downstream use

`Suggested.lean` elaborated from the pinned content environment with exit status 0. The only warnings were nine instances of “declaration uses sorry”, at lines 319, 329, 345, 353, 363, 415, 484, 523 and 536. There are no sorry-bodied data declarations, `set_option` commands, roadmap-module imports or imports of an absent pinned module. The file has 48 declarations including its simple carrier definitions, and 557 lines. No change was made to it.

I elaborated a copy with `#check @name` for all 48 declarations and compared the printed types with the README. No needed section binder was lost: number-field, finite-index, splitting, finite-dependence, unit-pair and surjectivity hypotheses occur in the corresponding signatures. The nine supplier definition bodies also matched their owning packages. A separate copy tested every one of the nine admitted theorems with `rfl`, closing `simp`, `infer_instance`, and a closing single-lemma `exact?` search before falling back to `sorry`. All nine fell through to `sorry`; no padding correction is established by these probes. This is not a claim that proof search exhausted every lemma in Mathlib.

The summary’s four headlines are the counting/product-law comparison (§2.6), product inequality (§5.4), exact raising (§6.2(c)), and realization with action (§§8.1, 8.3). Their statable parts occur respectively in `isCountingUniform_iff`, `IsCountingIndependent.indepFun`, `isCountingIndependent_iff_indepFun`, `sum_primeWeight_mul_primeOrder_le`, `vol_addShift`, and `exists_realisation`. The three additional results are the moving theorem, group-quotient theorem and rotation identity. The docstring specifically excludes uniqueness of the action on the completion generated by labelled formulas: the pinned libraries lack that construction. The general formula-evaluation carrier in DMDS §8.2 is not a replacement, because it assumes a least subspace; here β is unbounded below. The existence theorem states the actual volume, boxes, bordered formula and exact action, not an arbitrary predicate standing for them. The 48 declaration names are accounted for in the README.

Downstream use: counting probability comparison, 6 clauses: alphabet/product factors → EPGM §1.1 and `Alphabet`; finite coordinate dependence → §1.2; counting-uniform map → §2.1; counting independence → §2.2; native product measure and discrete laws → §2.6 and `Measure.infinitePi`; converse with fresh coordinates → §2.2(c) and §2.6(b). All three Lean comparison signatures carry the relevant finiteness and fresh-coordinate hypotheses.

Downstream use: number-field product bound, 5 clauses: number field and nonzero integral element → native `NumberField`, `RingOfIntegers` and explicit z ≠ 0; prime weights/orders → §5.3; arbitrary finite prime set → §5.4; support equality → §5.3(c) and §5.4; house bound → pinned `NumberField.abs_norm_le_pow` through §5.1. All five clauses occur in `sum_primeWeight_mul_primeOrder_le`; the repaired citation supplies the shorter proof route.

Downstream use: convex-volume realization and exact raising/action, 8 clauses: coefficient-path labels → §§3.1, 4.1; convex log volume → §6.1 and DMDS PartII §13.1; exact shift formula → §6.2(c); strict complete calculus → DMDS PartII §§10.2, 13.3, 13.4; boxes → DMDS §3.2 and §8.1; bordered volume identity → §8.1 and DMDS PartII §13.4; exact symmetry/real-shift action → §8.3, DMDS §7.3 and DMDS PartII §13.5; uniqueness on every generated formula → DMDS PartII §13.5, named but not yet statable at the pins in the module docstring. `vol_addShift` and `exists_realisation` cover the statable clauses without requiring nonempty coordinates or a nontrivial coefficient-ring instance.

### Independence of sources and scope

There are 30 section-level source clauses and all cite LSABC26. Its source layout is not a chapter sequence that the roadmap follows: probability and profile files supply Layers 1–4, arithmetic files form the independent Layer 5, and log-volume/product-formula/realization files supply Layers 6–8. The needs force the path through finite variables, coefficients, frames, convex volumes and realization; Layer 7 combines the independent arithmetic branch with Layer 6. Layer 5’s explicit independence and the cross-file grouping differ from a reproduction of one source’s contents. No computational algorithm, route-specific prime exclusion, hidden instruction or machine path was found in the authored package files.

Source independence: 22 passages compared with 1 source; no copied nonmathematical passage identified. Largest share LSABC26, 30 of 30 section-level source clauses; contents compared through its repository/file organization: independent, with the principal layer order forced by the stated needs.

Research link: LSABC26 (Sernau with Claude, 2026, crediting Alpöge et al.) places the Gaussian log-volume and family constructions in its abc development; its README and the log-volume/product-formula source files support that link. Layer 5 uses the classical number-field product formula. This records the source’s research purpose, not certification of its ultimate theorems.

Scope: POSSIBLY OUT OF SCOPE — the field is number theory and probability, with native Mathlib carriers. LSABC26 is a GitHub formalization (2026), not a refereed venue. Its raising/realization and convex-log-volume notions were read; no refereed source for those targets is cited. Decision 1 was reconsidered by object: original Alpöge–Anonymous–Claude renamings and partition-path norms were identified, but coverage of the convex-log-volume abstraction and its realization was not established. The comparison with counting laws is also explicitly this roadmap’s contribution. Human confirmation of the exception’s coverage remains necessary.

## Not verifiable

- I did not rebuild the external LSABC26 development. Source verification here means reading the declarations and relevant proof text at the cited revision, not certifying its whole dependency graph or its claimed final arithmetic theorems.
- The original Alpöge–Anonymous–Claude files inspected supply renamings and partition-path norms. I did not establish an object-level identification of their later constructions with LSABC26’s convex log volumes and completed realization. A different name alone is not evidence that an object is absent; the earlier review’s name-only exclusion is not adopted.
- The brief supplies no pull-request author identity for comparison with the source’s named authors. Personal-authorship overlap therefore could not be decided.
- No cited source text was unavailable, and no additional reference request was made. Source passages explicitly identified by the README as new deductions were checked through their stated routes rather than certified as source theorems.
- Automatic checks set aside as false positives: unresolved board-package supplier locations are not missing sections; DMDS PartII §13.3 and DMDS §8.2 were opened in their packages. The same-name `IsComplete` library hit is a different object, as specified above. No failing dependency or section-check line was set aside.

## Source issues

- none

## For the human reviewers

- LSABC26 carries the convex-log-volume raising and realization targets in an unrefereed rewrite. Original renaming/norm carriers were identified, but coverage of these further objects by maintainers’ decision 1 remains unverified; see the scope assessment.
- The source manifest records Apache-2.0 for LSABC26. Its formalization and attribution lineage are visible in its README; compatibility of adapted formal statements with the project’s licence is left to human review.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "6ba809c263de8696f7815e91c59f9537f9b6145b", "job": "REV-PKG-LogVolumesOfLabelledMatricesAndTheirModels~2", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
