# Review of LabelledPosetsAndRankSelection (pull request #6060 at b831d87)
**Verdict:** needs changes

**Summary.** Changes are needed: two Lean theorems omit injectivity of the labelling and are false for constant labels on a two-element antichain. The rank-zero route in §3.3 also incorrectly calls its zero part positive. Both previous findings are repaired. There is one small correction and no format notes; comparison with the cited external formalization remains for a human reviewer.

## R01 (P1) — Strict monotonicity alone does not make the natural-labelling polynomials monic or palindromic

Two acceptance-test statements are false because `StrictMono` on a partial order does not imply injectivity. In `TauCetiRoadmap/LabelledPosetsAndRankSelection/Suggested.lean`, `comajPoly_monic_natDegree` (line 306) and `deltaChain_iff_reflect` (line 311) assume only `hγ : StrictMono γ`. The README's injective-labelling convention is absent from both elaborated signatures.

Take the two-element antichain and `γ` constantly zero. This function is strictly monotone vacuously. Both linear extensions have label word `00`, so both have comajor index zero and `W = 2`. Its leading coefficient is 2, not 1, and its degree is 0, not `C(2,2) − 0 = 1`. Every principal lower set is a singleton, so `DeltaChain` holds, but `reflect 1 W = 2X ≠ 2`. Add an explicit `Function.Injective γ` hypothesis to both theorems, retaining `StrictMono γ`; keep this antichain as a negative-control Check.

## R02 (P2) — The composition in §3.3 has a zero part when the dimension is zero

The route applies its assertion “all of whose parts are positive” outside its valid range, so an implementation using positive compositions cannot follow it at rank zero. In `TauCetiRoadmap/LabelledPosetsAndRankSelection/README.md`, lines 432–443, take `n = 0` and `S = ∅`: the displayed cut-difference formula gives the list `(0)`. This is also exactly the list produced by `List.zipWith` in `Suggested.lean`, lines 375–376. Its only part is zero, while both flag counts and the factorial quotient are 1.

Keep the theorems for all dimensions. Say that the parts are positive when `n > 0`, and handle `n = 0, S = ∅` directly, with `α(∅) = β(∅) = 1` and the unique empty permutation. Alternatively define the composition of zero as the empty list and explain why the factorial expression with `(0)` has the same value.

## C01 — The opening should name the result served in the binomial-poset roadmap

The first two sentences of the Summary define labelled posets, while its downstream purpose appears only at lines 40–42. The consumer states the precise result in `TauCetiRoadmap/IncidenceAlgebrasAndBinomialPosets/README.md`, §4.5, lines 664–666: rank-selected Möbius functions of Boolean and q-binomial posets are signed sums over permutation descent classes. The opening could say: “The rank-selected Möbius formulas for Boolean and q-binomial posets in IncidenceAlgebrasAndBinomialPosets use permutation descent classes. This roadmap supplies their finite-lattice flag-vector formulas and develops the enumerative theory of labelled-poset partitions.”

## Verified sound

Previous findings, checked before the full pass:

- Previous R01 repaired: GradedPosetsAndGeometricLattices now says “as in SymmetricFunctions §5.2” for linear extensions (README line 96), and no needs line or supplier contract there names this roadmap. This folder likewise imports the fundamental decomposition from SymmetricFunctions §5.2. The former reverse edge is absent.
- Previous R02 repaired: §1.2 now says “if `p ≥ 1` or `m ≥ 1`”, and §2.2 says “provided `p ≥ 1` or `m ≥ 1`”. At `p = m = 0`, the empty map is counted once and the restricted formulas do not apply.
- Previous C01/C02 and N01–N04 repaired: Gessel §8.1 is cited at p. 12; the docstring explains the roadmap-import restriction; the roadmap import, unverified comments, TeX hats and unused submodule `Fintype` binders are gone.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 translation | two-chain, natural labels, two values | decreasing pairs `(0,0),(1,0),(1,1)`; dual/complement gives the same three | holds | none |
| 1.1 complement and descents | word `01`; empty word | descents `∅` versus `{0}`; empty complements `∅ = ∅` | holds | none |
| 1.1 label-word injectivity | two-antichain, labels 3 and 8 | two extensions give distinct words `38`, `83` | holds | none |
| 1.1 cover dependence, both directions | two-chain, labels `01`, `38`, `10` | first two give 3 bounded maps; last gives 1; constant maps separate the descent patterns | holds | none |
| 1.1 natural and dual-natural maps | two-chain, bound 2 | weak maps 3; strict maps 1 | holds | none |
| 1.2 consecutive inequalities | fork, labels `102` | cones `f(r)<f(s)≤f(t)` and `f(r)≤f(t)<f(s)`; each satisfies the original two inequalities | holds | none |
| 1.2 parametrization and size | descending three-chain, zero increments | map `(0,1,2)`; total 3 equals comaj `2+1` | holds | none |
| 1.2 bound | empty poset, bounds 0 and 1 | empty map exists at both; inequality `1≤m` fails only at excluded `m=0` | repaired | none |
| 2.1 cone identity | two-chain, natural/reversed labels | denominator `(1−y)(1−xy)`; products with series give 1 and y | holds | none |
| 2.1 sum of cones | two-antichain | cone sum numerator `1−xy`; cancels to `1/((1−x)(1−y))` | holds | none |
| 2.1 coefficients, units, empty and zero ring | empty poset; zero coefficient ring | empty numerator/denominator/series all 1; zero ring all coefficients 0 and its unique element is a unit | holds | none |
| 2.2 principal specialization | chain labels `120` | least size 1; comaj 1; W=x, whereas maj gives 2 | holds | none |
| 2.2 order polynomial from surjections | two-antichain | surjections onto 1 and 2 values: 1 and 2; `m+2 C(m,2)=m²` | holds | none |
| 2.2 degree and leading coefficient | two-chain; two-antichain; empty | degrees 2,2,0; leading coefficients `1/2,1,1 = e(P)/p!` | holds | none |
| 2.2 cone binomial sum | two-antichain, m=2; empty, m=1 | `C(3,2)+C(2,2)=4`; empty gives `C(0,0)=1` | holds | none |
| 2.2 natural-map comparison | two-chain, m=0,1,2,3,4 | counts `0,1,3,6,10`, equal to `C(m+1,2)` | holds | none |
| 2.2 Eulerian series | two-antichain; empty | numerator `x+x²`; empty numerator 1 differs from A=x, excluded by p≥1 | holds | none |
| 2.3 numerator and denominator reciprocity | two-chain, natural labels | `xy·1·y=xy²`; inverted denominator is original denominator divided by `xy²` | holds | none |
| 2.3 rational reciprocity | two-chain; singleton; empty | `xy²/D=F(1/x)`; `x/(1−x)=−1/(1−1/x)`; `1=1` | holds | none |
| 2.3 reflections | chain labels `120`, p=3 | W=x, complementary W=x²; A=x², complementary A=x² | holds | none |
| 2.3 bounded and polynomial reciprocity | two-chain, m=2; two-antichain | strict count 1 equals Ω(−2)=1; antichain Ω(−m)=m² | holds | none |
| 2.4 Lean natural-labelling hypotheses | two-antichain, constant labels | StrictMono=true, injectivity=false; W=2; leading coefficient 2≠1, degree 0≠1; DeltaChain=true, reflect₁W=2X≠2 | false Lean theorems | R01 |
| 2.4 monicity and degree | `{a<b<c,d<c}`, natural labels | W=`1+x²+x³`; height sum 3; degree `6−3=3`, leading coefficient 1 | holds | none |
| 2.4 δ condition and palindromy | same poset; two-antichain | false δ and reverse `1+x+x³ ≠ W`; antichain true δ and reverse `1+x=1+x` | holds | none |
| 2.4 height-shift injection and surjection | two-chain | weak `(0,0)` shifts to `(0,1)`; strict `(0,1)` subtracts to `(0,0)` | holds | none |
| 2.4 λ versus uniform grading | `{a<b<c,d<e<f,d<c}` | i=1: source/target counts 1/1; i=2: 15/16; maximal chain sizes 3,2,3 | holds | none |
| 2.4 zeros and uniform reciprocity | two-chain; chain plus point | Ω(−1)=0; Ω(−1−2)=3=Ω(2); chain-plus-point Ω(−2)=−2≠−1 | holds | none |
| 3.1 maximal chains and rank restriction | rank-one chain, S={0} and S={2} | valid S: α=1, flags=1; invalid S: α=0, flags=1, excluded | holds | none |
| 3.1 subset transform and uniqueness | B₃, S={1,2} | α=6; β values `1,2,2,1` sum to 6; inverse gives 1 | holds | none |
| 3.1 endpoint deletion and vanishing | rank-one chain, S={0,1} | α=1=α(∅); β=`1−1−1+1=0` | holds | none |
| 3.1 Möbius identity, including out-of-range sets | B₃, S={1,2}; rank-one chain, S={2} | β=1, μ=−1, sign gives 1; β=−1, μ=−1, sign gives −1 | holds | none |
| 3.2 Boolean descent formula | n=3, S={1}, {1,2}; n=0 | β=2 and 1, permutation counts 2 and 1; empty case 1=1 | holds | none |
| 3.3 subspace flags and denominator clearing | Q=2,n=3,S={1} | α=7; factorial denominator 3; `7·3=21=[3]₂!` | holds | none |
| 3.3 inversion-weighted flag h | Q=2,n=3 | β({1})=`7−1=6=2+4`; β({1,2})=`21−7−7+1=8=2³` | holds | none |
| 3.3 dimension zero route | n=0,S=∅ | cut differences `(0)`; positivity `0>0` false; α=β=q-factorial=1 | false route sentence | R02 |
| 3.3 q=1 specialization | n=3 | α({1})=3, β({1})=2; α({1,2})=6, β({1,2})=1 | holds as polynomial specialization | none |
| worked tableau example | shape (2,1) | minimal cell first; two orders of remaining cells; 2 tableaux | holds | none |

- Sources: all 9 seeded sections checked against EC1's author version: Def. 3.15.1, Lemmas 3.15.3–4, Thms. 3.15.5, 7–8, Lemma 3.15.9, Thm. 3.15.10, (3.67), Lemma 3.15.11, Cors. 3.15.12–13, Lemmas 3.15.15, 17, Thm. 3.15.16, Cor. 3.15.18, (3.52)–(3.54), Cor. 3.13.2 and Thm. 3.13.3; printed manuscript pages 335–337, 341–351 agree.
- Additional sources: Gessel 2016 §2, (2.1)–(2.3), §7.1, §7.3, p. 12 and §8.5; Wachs §3.4, Example 3.4.3 and Exercise 3.4.7; Ardila §4.3, pp. 67–68; Adin–Roichman §2.5. Gessel and Wachs use the different conventions expressly translated in the README.
- Pinned definitions opened: `Polynomial.reflect` (Mathlib/Algebra/Polynomial/Reverse.lean:88), `Order.krullDim` and `Order.height` (Mathlib/Order/KrullDimension.lean:79,88), `Finset.inversions` (TauCeti/Data/Finset/Inversions.lean:90), `Finset.instGradeMinOrder_nat` (Mathlib/Data/Finset/Grade.lean:169), `IncidenceAlgebra.mu` (Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean:372), `MvPowerSeries.invOfUnit` (Mathlib/RingTheory/MvPowerSeries/Inverse.lean:83), alternating subset sum (Mathlib/Data/Nat/Choose/Sum.lean:216): 8 declarations.
- Elaboration: original file passes with 29 sorry warnings only; a copy with `#check @name` for all 55 named definitions/theorems passes; the six dropped-binder leads themselves cause no loss of a required hypothesis, but two theorems never declare the required injectivity hypothesis (R01). Finite hypotheses remain on the theorems needing them, and dimension grading is explicit in both subspace statements. A separate Lean probe proves that the constant map on a two-element antichain is StrictMono and is not injective, without sorry.
- Padding probes: each of the 29 admitted theorems was tried with `rfl`, `simp` and `infer_instance` on a copy; all still require sorry. Object searches in the pinned libraries found no matching headline implementation; library search-service results were incomplete and were not treated as proof of absence.
- Automatic checks: targeted build reported successful; independently rerun elaboration, dependency and section checks pass; supplier-gap check reports no failure. Exact outputs: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`; `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Change audit: new folder, no base layers to restore; all changed paths belong to the named PR folders or its fingerprint record; no fingerprint classification of this folder is required; metadata has math.CO and core=true. PR prose correctly records SymmetricFunctions as owner of the decomposition and describes this as an added roadmap.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SymmetricFunctions §5.2 | yes | yes | labelled posets and decomposition, README:1276 |
| 1.1 | WordAndPermutationStatistics §1.1 | yes | yes | word descents, README:127 |
| 1.2 | SymmetricFunctions §5.2 | yes | yes | disjoint cones |
| 1.2 | WordAndPermutationStatistics §1.1 | yes | yes | consecutive descent positions |
| 2.1 | SymmetricFunctions §5.2 | yes | yes | decomposition, not its quasisymmetric specialization |
| 2.1 | WordAndPermutationStatistics §1.1 | yes | yes | descent numerator |
| 2.2 | WordAndPermutationStatistics §1.1 | yes | yes | descents, translated to comaj |
| 2.3 | SymbolicMethodAndCombinatorialClasses §2.4 | yes | yes | inversion, rational value, polynomial reciprocity, README:400 |
| 2.3 | HadamardProductsAndDFiniteSeries §2.3 | yes | yes | rational multivariate series, README:258 |
| 2.4 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | height, covers and uniform principal ideals, README:104 |
| 3.1 | EulerianPosetsAndCdIndex §§1.1–1.2 | yes | yes | Hall's theorem and flag vectors, README:75,116 |
| 3.1 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | saturated chains and ranks |
| 3.2 | MobiusFunctionsOfLattices §6.3 | yes | yes | lower-set flag h by descents, README:485 |
| 3.2 | GradedPosetsAndGeometricLattices §1.4 | yes | yes | lower-set cardinality grading, README:250 |
| 3.2 | WordAndPermutationStatistics §§1.1,2.1 | yes | yes | Stanley descent shift and β_n, README:127,326 |
| 3.3 | GradedPosetsAndGeometricLattices §1.4 | yes | yes | dimension grading |
| 3.3 | MatricesOverFiniteFields §§1.1–1.2 | yes | yes | subspaces and partial flags, README:121,149 |
| 3.3 | SieveMethodsAndRookTheory §1.4 | yes | yes | weighted descent-subset identity, README:245 |
| 3.3 | WordAndPermutationStatistics §§1.1–1.3 | yes | yes | descents, inversions and q-multinomials |

Downstream use: cone enumeration and specialization (Summary paragraphs 2–3), 5 clauses: finite labelled carrier → SymmetricFunctions §5.2; cone coordinates → §1.2; series → §2.1; bounded polynomial → §2.2; complementary-label reciprocity → §2.3. All have Lean signatures on concrete carriers.

Downstream use: natural-labelling chain criteria (Summary paragraph 3), 4 clauses: natural labels → §1.1; height and grading → GradedPosetsAndGeometricLattices §1.1; order polynomial → §2.2; palindromy and shifted reciprocity → §2.4. The Lean palindromy and monicity signatures need the injectivity repair in R01. The uniform-grading theorem explicitly retains Nonempty and the dimension equality; quantification over rationals is equivalent to the integer polynomial identity.

Downstream use: binomial-poset rank-selected Möbius formulas (IncidenceAlgebrasAndBinomialPosets §4.5), 5 clauses: interval identification → that roadmap §4.2; selected ranks → §3.1; Möbius sign → §3.1; Boolean descent count → §3.2; subspace inversion weights → §3.3. The last three are stated in Lean, with the subspace dimension grading explicitly required.

Overlap check: read CombinatorialConvexPolytopes (#4859), DifferentialPosets (#3550), RegularCellComplexes (#7637 and #7635), EulerianPosetsAndCdIndex, MobiusFunctionsOfLattices and OrderAndChainPolytopes. EulerianPosetsAndCdIndex owns Hall and flag definitions; MobiusFunctionsOfLattices owns the lower-set theorem; OrderAndChainPolytopes owns the lattice-point realization and volume formula. This roadmap owns labelled bounded enumeration and the finite-lattice comparisons. The three open subjects own geometric face posets or differential operators, not these results. SymmetricFunctions owns the fundamental decomposition; its generating function uses variables indexed by values, unlike this roadmap's variables indexed by elements. No second folder on main was found.

Source independence: 14 passages compared with 5 sources, including the 9 sampled sections and five further convention/definition/route passages; no copied prose identified. EC1 occurs in all 9 numbered-section Source paragraphs, the largest share. Its contents were compared: the generating-series, specialization, reciprocity and natural-label sections parallel EC1 §3.15, but their needs force this order; rank selection is separate and placed after that development. The plan does not reproduce the book's chapter sequence. External Lean reuse was not verified.

Research link: Gessel's survey §8.1 connects these flag invariants to Cohen–Macaulay posets; Wachs (2007), §3.4, uses the same rank-selected invariants in shellability and homology. These are enumerative and algebraic combinatorics, supported directly by the texts read.

Scope: mainstream mathematics — combinatorics; Stanley's Enumerative Combinatorics 1, Cambridge University Press, copyright 2012, §§3.13 and 3.15 carries the headline results and central notions. Publisher and year were verified on [Stanley's book page](https://math.mit.edu/~rstan/ec/ec1/).

Scope evidence: the cited authors Stanley, Gessel, Ardila, Adin, Roichman and Wachs, and the AxiomMath repository owner, do not match chrisromanmiller; no personal unpublished theorem is a headline. Finite orders, finite functions, power series and submodules at the pins supply the lowest rung. The research connection above establishes fit; no maintainers' exception is needed.

## Not verifiable

- Stanley 1972, Lemma 6.1 and §§18–19: the sources service reached the AMS DOI but received HTTP 403; Gessel's secondary citations were checked, the memoir was not.
- Gessel 1984: the sources service reached the AMS DOI but received HTTP 403; its convention is corroborated by the survey, not independently checked in the chapter.
- AxiomMath's individual files at commit 21382f1 and the claimed licence: the sources service did not retrieve the GitHub repository; no file-by-file reuse comparison was made.

Automatic checks set aside as false positives: the own-identifier check flags `flagH_submodule_eq_sum`, but README lines 448–449 explicitly attribute that name to Axiom, not to this roadmap's Suggested.lean.

## Source issues

- **Error** in EC1 at Theorem 3.15.8, author-version printed p. 345: the series formula is stated without excluding the empty poset; it should require p≥1, or give numerator 1 for the empty poset; affects a stated result.

## For the human reviewers

- Licence/reuse: the Axiom Math files cited in the Provenance table and its Apache-2.0 claim were not checked against commit 21382f1. Compare them with Suggested.lean before treating the attribution as a completed reuse audit.
