# Review of ExponentialStructuresAndPartitionLattice (pull request #6060 at b831d87)
**Verdict:** needs changes

**Summary.** Changes are needed: the interpretation of a generating-function coefficient omits its factorial normalization, and some negative examples fail over the allowed zero ring. The `Setoid` interval decomposition also duplicates work already specified on main. The previous blocking finding is repaired; there are no small corrections or format notes. Source access and possible reuse of the cited external formalization remain for human review.

## R01 (P2) — The coefficient interpretation in §4.2 omits the factor n!²

The sentence following Proposition 5.5.8 in `TauCetiRoadmap/ExponentialStructuresAndPartitionLattice/README.md`, lines 591–593, says “the coefficient of `∏ t_i^{a_i}` is the number of matrices”. In the displayed series it is the number multiplied by `Xⁿ/n!²`, where `n = ∑ i a_i`. For line sum two and two singleton components there are two matrices, the two doubled permutation matrices of size two. Their contribution is `2 t₁² X²/4 = t₁² X²/2`: the joint coefficient is `1/2`, not `2`.

Specify that the count is `n!² [Xⁿ ∏ t_i^{a_i}]` of the displayed series, or explicitly take the coefficient in the inner weight polynomial before applying `sqFactorialEGF`. The Lean identity at `Suggested.lean`, lines 526–534, already has the correct normalization.

## R02 (P2) — The negative examples require a nonzero coefficient ring

The Checks of §2.2 in `TauCetiRoadmap/ExponentialStructuresAndPartitionLattice/README.md`, lines 283–286, assert “the monoid is not commutative” and “`X²` is not a unit” under the standing hypothesis that `R` is a commutative ring. Over `ZMod 1`, every series is the same series, so the composition monoid has one element and every element is a unit. The nonunit assertion for `F` at line 339 likewise fails for the zero commutative ℚ-algebra. These are allowed by the actual Lean signatures; the zero-ring witness elaborates using `FormalSubstitution.ext`, `Subsingleton.elim`, and `isUnit_one`.

State that these Checks are over ℚ. This also makes the particular noncommutativity witness valid: its difference is `2X³`, which vanishes over characteristic two. Keep the general theorem signatures unchanged.

## R03 (P2) — The Setoid interval decomposition already belongs to MobiusFunctionsOfLattices §4.1

Planning the same construction twice leaves two owners. The `Setoid` bullet of §1.1 in `TauCetiRoadmap/ExponentialStructuresAndPartitionLattice/README.md`, lines 130–136, and `Setoid.exists_orderIso_Icc` in `Suggested.lean`, lines 109–115, request the interval decomposition with the relation given by containment in a common class. On main, `TauCetiRoadmap/MobiusFunctionsOfLattices/README.md`, §4.1, lines 314–323, already specifies the same maps: first pass to the blocks of σ, then restrict to the blocks of the induced partition, with the inverse relation and monotonicity explicitly stated. Its last sentence identifies each factor with the blocks of σ contained in a block of π. For `01|2 ≤ 012`, both constructions give the same two-element partition lattice and the same two relations.

Cite MobiusFunctionsOfLattices §4.1 as the owner of the `Setoid` construction and consume it in the compatibility statement. Retain the new `Finpartition` decomposition and its block correspondence here. Saying that neither roadmap uses the other's construction does not resolve the duplicate ownership.

## Verified sound

Previous review, finding by finding: R01 repaired: §2.1 now says “by IncidenceAlgebrasAndBinomialPosets §1.2” (line 243), lists that section in its Needs (line 252), and records it in the supplier contracts (line 766); the supplier's §1.2 states the criterion over rings. C01 repaired: “carried along `univ ≃ α`” (line 136) supplies the transport and the three names match the supplier. C02 repaired: `Pi.isMin_iff` is explicitly “a sanity check” (`Suggested.lean`, line 128) with a real proof and an `IsMin.apply` citation. C03 repaired: the three §1.1 signatures now constrain the isomorphism by its action on blocks or classes. N01 repaired: the hidden unverified markers and dated pull-request phrase are absent. N02 repaired: Stanley 1978 now has section, theorem and printed-page locators; their text could not be rechecked in this run.

The table records finite witnesses and direct calculations, not proofs of the general statements. Source certification limits appear below.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Finpartition interval and block correspondence | ⊥ ≤ 01/23 on four points | 4 interval elements = 2·2 product elements; top has 2 = 1+1 blocks | agrees | none |
| 1.1 general interval | 0/1/2/34 ≤ 012/34 | 5 = card Π₃ · card Π₁ = 5·1 | agrees | none |
| 1.1 relabelling | swap 0 and 2 in 01/2 | 12/0; block sizes {2,1} = {2,1} | agrees | none |
| 1.1 Setoid interval | 01/2 ≤ 012 | 2 relations = card Π₂; identical to existing route | duplicate | R03 |
| 1.2 product intervals and lower sets | two two-element chains; reversed endpoints | 4 = 2·2; reversed interval 0 = 0·2 | agrees | none |
| 1.2 minimal elements and count | chain × two-point antichain; empty index | 2 = 1·2; 1 = empty product | agrees | none |
| 1.2 maximal chains | Π₂ × Π₂; empty product | 3 = 1+(2−1)+(2−1); 1 = 1+0 | agrees | none |
| 1.3 uniqueness of factors | {2,2}, {3,1}; omit positivity or equal sums | cards 4 versus 5; Π₂ = Π₂×Π₁ = Π₂×Π₀ as orders | hypotheses distinguish controls | none |
| 1.3 rank-one counting route | factors {4,2,1}; k=2,3,4 | 7,4,1 = Σ binomial(bⱼ,k) | agrees | none |
| 2.1 multiplicativity, uniqueness, δ and ζ | n=0,1,2 | F₀=1; F₁=f₁; F₂(⊥,⊤)=f₂; δ diagonal=1, off-diagonal=0 | agrees | none |
| 2.1 convolution closure | ζ², n=1,2,3,4 | 1,2,5,15 = Bell counts | agrees | none |
| 2.1 units and inverses | f≡2 over ℤ and ℚ; ζ inverse | diagonal at size 1 is 2; unit only over ℚ; μ₂=−1 | agrees | none |
| 2.2 composition, monoid laws and unit criterion | X² and X+X² over ℚ | X²+2X³+X⁴ versus X²+X⁴; inverse coefficients 1,−1,2,−5 | agrees over ℚ | R02 |
| 2.2 negative controls | zero ring; characteristic two | zero ring: 0=1, IsUnit X²; characteristic two: difference 2X³=0 | stated control needs scope | R02 |
| 2.3 Bell convolution and reversed composition | F=ζ, g₁=g₂=1, higher g=0; n=4 | FG=1+7=8; GF=10; 4!·[X⁴](e²ˣ−1)/2=8 | agrees | none |
| 2.3 bijection and monoid anti-isomorphism | f₂=1, other positive f=0; G=ζ | E_F=X²/2; (FG)₄=3=24/8 | includes nonunits | none |
| 2.3 Eδ, Eζ, Eμ | degrees 1 through 4 | δ: 1,0,0,0; ζ:1,1,1,1; μ:1,−1,2,−6 in EGF normalization | agrees | none |
| 2.3 nonunit control | zero ℚ-algebra | F=1, hence IsUnit F despite linear coefficient 0=1 | false without nontriviality | R02 |
| 2.4 lower sums and Bell identification | ζ, μ; n=4 | 0,1,7,6,1 and 0,−6,11,−6,1 | agrees | none |
| 2.4 product rule and boundary | ζμ, n=3,k=1; n=k=0 | 1−3+2=0; 1=1·1 | agrees | none |
| 3.1 structure axioms and denominator | Π₀, Π₁, Π₃; three-element chain | M=1; chain lengths 1,1,3; chain cardinal 3 differs from 1,2,5 | agrees with n≥1 condition | none |
| 3.1 type and upper interval | 01/2/3 in Π₄ | type (2,1,1); upper interval 5 = card Π₃ | agrees | none |
| 3.1 simultaneous E3 criterion | Π₃, π=01/2 | lower interval Π₂×Π₁: 2=2·1; b sum 3=2+1 | agrees | none |
| 3.2 count by type | Π₄, λ=(2,1,1); n=0 | 6·4=24; empty type gives 1·1=1 | agrees | none |
| 3.2 denominator composition | Π₃, f₁=f₂=f₃=1; outer g arbitrary | h₃=g₃+3g₂+g₁=6[X³](egf g)(eˣ−1) | agrees | none |
| 3.2 exponential specialization | 2-partitions, n=1,2,3 | counts 1,3,16 = n!²[Xⁿ] exp(Σ Xⁱ/i!²) | agrees | none |
| 3.3 balanced partitions, denominators, types | r=2,n=2,3; r=0,n=2 | types: (1,1):2,(2):1; (1,1,1):6,(2,1):9,(3):1; r=0 chain length 1≠2 | agrees | none |
| 4.1 components and 2-partition | all-ones 2×2; doubled identity; empty matrix | one size-2 component; two singleton components; zero components | agrees | none |
| 4.1 failure at r=0 | zero 2×2 | 4 irreducible singleton pairs, overlapping rows and columns | positive r necessary | none |
| 4.2 weight formula | r=2,n=2 | inner polynomial 2t₁²+t₂; exponential coefficient t₁²/2+t₂/4 | identity agrees; prose normalization fails | R01 |
| 4.2 unweighted and exclusion formula | r=2,n=3; r=3,n=3 | H=21,H*=6; H=55,H*=31; coefficients 7/12,1/6 and 55/36,31/36 | agrees | none |
| 4.3 permutation decomposition and component criterion | identity plus transposition on two points | all-ones matrix; whole row set maps to whole column set under both | agrees | none |
| 4.3 irreducible count | n=1,2,3,4 | f₂=1,1,6,72; for n≥2: 2,12,144=n!(n−1)! | agrees | none |
| 4.3 weighted line-sum-two formula | n=3 | weight polynomial 6t₁³+9t₁t₂+6t₃; divided by 36 gives t₁³/6+t₁t₂/4+t₃/6 | agrees | none |
| 4.3 closed forms | n=0,1,2,3,4 | H=1,1,3,21,282; H*=1,0,1,6,90; n=4 coefficients 47/96,5/32 | agrees | none |
| Worked Π₃ example | three types | 1·6=3·2=1·6=6; 6·(1/3)=2=μ | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GradedPosetsAndGeometricLattices §1.2 | yes, #6060 | yes | upper/lower intervals and Setoid transport |
| 1.2 | GradedPosetsAndGeometricLattices §§1.1–1.2 | yes, #6060 | yes | grading and maximal chain lengths |
| 1.3 | GradedPosetsAndGeometricLattices §§1.1–1.2 | yes, #6060 | yes | partition ranks and covers |
| 2.1 | IncidenceAlgebrasAndBinomialPosets §1.2 | yes, #6060 | yes | unit criterion over rings |
| 2.3 | BellPolynomialsAndRiordanArrays §4.1 | yes, main and #6060 | yes | partial Bell polynomial and relabelling |
| 2.3 | BellPolynomialsAndRiordanArrays §5.1 | yes, main and #6060 | yes | Faà di Bruno |
| 2.3 | ExponentialFormulaAndLabelledStructures §1.1 | yes, main and #6060 | yes | EGF |
| 2.4 | GradedPosetsAndGeometricLattices §1.2 | yes, #6060 | yes | upper interval |
| 2.4 | BellPolynomialsAndRiordanArrays §4.1 | yes, main and #6060 | yes | relabelling |
| 2.4 | BellPolynomialsAndRiordanArrays §5.2 | yes, main and #6060 | yes | Bell matrices multiply in reversed composition order |
| 2.4 | BellPolynomialsAndRiordanArrays §6.4 | yes, main and #6060 | yes | Riordan/Bell identification |
| 3.1 | GradedPosetsAndGeometricLattices §§1.1–1.2 | yes, #6060 | yes | grading and upper intervals |
| 3.2 | BellPolynomialsAndRiordanArrays §4.2 | yes, main and #6060 | yes | block-type counts |
| 3.2 | SymbolicMethodAndCombinatorialClasses §4.5 | yes, main and #6060 | yes | arbitrary outer constant term |
| 3.2 | ExponentialFormulaAndLabelledStructures §1.1 | yes, main and #6060 | yes | EGF normalization |
| 3.3 | GradedPosetsAndGeometricLattices §§1.1–1.2 | yes, #6060 | yes | intervals and chain lengths |
| 4.1 | LatticePointEnumeration §6.1 | yes, #6060 | yes | finite magic-square carrier |
| 4.2 | LatticePointEnumeration §6.1 | yes, #6060 | yes | magic-square counts |

- Source locators checked directly against source text this run: 0; all 13 sampled sections were read, but source retrieval failed or returned uncertified citations. Venue checks used publisher pages.
- Pinned library definitions opened: `Finpartition` and `map` (Mathlib `Order/Partition/Finpartition.lean`, lines 85, 135, 311, 417); `IncidenceAlgebra` (line 80) and multiplication (line 208); `FormalCoordinate` (Tau Ceti `RingTheory/PowerSeries/Coordinate/Basic.lean`, lines 99, 164); `IsMin.apply` (`Order/Pi.lean`, line 22); `binomialSeries` (Mathlib `RingTheory/PowerSeries/Binomial.lean`, line 52).
- Supplier citations: 18 rows resolved above. Existing roadmaps retain ownership of Bell polynomials, labelled composition, magic-square counts and incidence units; R03 records the overlapping Setoid construction.
- Dependency check: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- The worker's targeted build and supplier-gap check have no reported failure. Independent `lake env lean` elaboration succeeded with only sorry warnings. No sorried data or set_option was found; metadata has `topic = "math.CO"` and `core = true`; all changed paths belong to the brief's authorized folders or fingerprint record.
- All 44 sorried theorems were probed with `simp`, `rfl`, and `infer_instance` alternatives; none closed. Existing proved sanity checks were retained. All 73 named declarations were also sent through `#check @name`; the six binder warnings do not expose lost hypotheses: the Q-family instances remain, while finite-set component predicates need no ambient finiteness.
- Headline coverage: interval decomposition (§1.1), convolution anti-isomorphism (§2.3), denominator-weighted composition (§3.2), r-partitions (§3.3), weighted matrix formula (§4.2) and line-sum-two closed forms (§4.3) have signatures. Compatibility with the supplier's Finpartition–Setoid isomorphism is explicitly named as unavailable at the pins.
- Filed text: none found.

Downstream use: convolution anti-isomorphism from the Summary, 4 clauses: multiplicative monoid → §2.1; zero-constant substitution monoid → §2.2; EGF → §2.3; reversal → `exists_mulEquiv_multiplicativeEGF` with opposite monoid. The native carriers and coefficient assumptions elaborate.

Downstream use: denominator-weighted composition from the Summary, 5 clauses: finite poset family and axioms → §3.1; type → `IsExponentialStructure.type`; positive denominators → §3.1; weights over a commutative ℚ-algebra with f(0)=0 → §3.2; composition → `denomEGF_eq_subst` and SymbolicMethodAndCombinatorialClasses §4.5. The theorem includes these binders.

Downstream use: line-sum-two closed form from the Summary, 4 clauses: matrices and counts → LatticePointEnumeration §6.1 and §4.1; irreducible decomposition → §§4.1–4.2; factorial-square normalization → `sqFactorialEGF`; closed series → §4.3 and Mathlib `binomialSeries`/`rescale`. The signature elaborates; R01 concerns the prose interpretation, not that signature.

Overlap check: read BellPolynomialsAndRiordanArrays, SymbolicMethodAndCombinatorialClasses, ExponentialFormulaAndLabelledStructures, FiniteOperatorCalculus (#4385), RandomMappingsAndFunctionalGraphs (#5438), GradedPosetsAndGeometricLattices, IncidenceAlgebrasAndBinomialPosets, LatticePointEnumeration and MobiusFunctionsOfLattices. Owners: Bell polynomials/matrices → BellPolynomialsAndRiordanArrays; labelled composition → SymbolicMethodAndCombinatorialClasses; EGF → ExponentialFormulaAndLabelledStructures; upper/lower partition intervals → GradedPosetsAndGeometricLattices; incidence units → IncidenceAlgebrasAndBinomialPosets; magic squares → LatticePointEnumeration; Setoid interval decomposition → MobiusFunctionsOfLattices (R03). The two closest open roadmaps supply no additional overlapping target. An object search across open heads and main found no second roadmap for exponential structures.

Source independence: 0 source-text passages compared in this run; source retrieval did not produce readable texts. EC2 has the largest share, appearing in 12 of the 13 numbered sections' Source paragraphs. Its text and contents were not certified, so wording and arrangement independence are not certified. The internal order is explained by §§2.1, 3.1 and 4.1 needing the interval theory and §§4.2–4.3 needing the exponential formula.

Research link: the README connects multiplicative incidence functions to composition and generalizes labelled enumeration to exponential structures, then to matrices with prescribed line sums. Stanley's Enumerative Combinatorics volume 2 (1999) covers composition and generating functions; its [publisher](https://www.cambridge.org/core/books/enumerative-combinatorics/D8DDDFF7E8EBF0BCFE99F5E6918CE2A8) describes it as a graduate and research reference. This connection rests on the README and publisher description, not newly verified theorem text.

Scope: mainstream mathematics — enumerative combinatorics, carried by Stanley’s [EC1](https://www.cambridge.org/core/books/enumerative-combinatorics/3155CDE1D973D49F873BDE2EAF8D7651) and [EC2](https://www.cambridge.org/core/books/enumerative-combinatorics/D8DDDFF7E8EBF0BCFE99F5E6918CE2A8) (Cambridge University Press, 2012/1999), and [Exponential Structures](https://onlinelibrary.wiley.com/doi/abs/10.1002/sapm197859173) (Studies in Applied Mathematics 59, 1978); venues verified on publisher pages. No cited author matches chrisromanmiller. Native partitions, incidence algebras and power series supply the base.

## Not verifiable

- EC2: (5.11), Lemma 5.1.10, Theorem 5.1.11, Proposition 5.1.12, Definition 5.5.1, Example 5.5.2(d), Lemma 5.5.3, Theorem 5.5.4, Corollaries 5.5.5/5.5.9/5.5.11, Propositions 5.5.8/5.5.10 and second-edition pages: the sources service returned the Cambridge landing page without a permitted full text.
- Stanley 1978, §2 p. 74, Example 2.5 p. 76, Lemma 3.1 p. 76, Theorem 3.2 p. 77 and Corollary 3.3 p. 78: Wiley returned HTTP 403; the service did not authorize the attempted author-page URL.
- EC1 Example 3.10.4: source discovery returned HTTP 429; the prior review's certification was not substituted for reading it again.
- Doubilet–Rota–Stanley §5.2 and Bergeron–Labelle–Leroux substitution/weighted-species passages: the service returned publisher landing pages without permitted full texts.
- Comtet pp. 133–137 and Pitman (1.7), (1.11), Exercise 1.2.4: the service returned uncertified paywalled citations.
- Anand–Dumir–Gupta: the attempted DOI did not resolve; no claim about its contents is made.
- Axiom provenance comparisons: external source files at commit 21382f1 were not read in this run; code reuse and statement correspondence are not certified.

Automatic checks set aside as false positives: the choice in `IsExponentialStructure.type` constructs a partition from E3, with independence separately required by `map_eq_type_parts`; the two alleged undeclared identifiers are explicitly attributed to BellPolynomialsAndRiordanArrays §§4.2 and 6.4, whose README defines those names.

## Source issues

- none

## For the human reviewers

- Not tested: EC2's text and contents could not be read; it is cited in 12 of 13 numbered sections. This review does not certify source locators, wording independence or arrangement against it.
- Licence: the README's Provenance section cites AxiomMath/EnumerativeCombinatorics, commit 21382f1, as prior formalization. Any adaptation of that code needs licence review; the external files were not compared here.
