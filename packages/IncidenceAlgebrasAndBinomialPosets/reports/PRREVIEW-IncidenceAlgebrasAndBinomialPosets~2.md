# Review of IncidenceAlgebrasAndBinomialPosets (pull request #6060 at b831d87)
**Verdict:** needs changes

**Summary.** Changes are needed: the characteristic-polynomial coefficient formula lacks its rank bound, and the zeta-polynomial degree theorem is a statable headline missing from the acceptance test. The three previous mathematical findings are repaired. There is one small correction and no format notes; the extent and licensing of reuse from the cited formalization remain for human review.

## R01 (P2) — The Whitney coefficient identity needs `k ≤ n`

An implementer cannot state the coefficient identity of §3.4 for arbitrary natural `k`. In `TauCetiRoadmap/IncidenceAlgebrasAndBinomialPosets/README.md`, lines 456–457, “The coefficient of `X^(n−k)` is the Whitney number of the first kind” has no bound on `k`. For the two-element chain, `n = 1`, `χ = X − 1`, and `k = 2`, natural subtraction gives `n − k = 0`: the coefficient is `−1`, whereas the sum over rank-two elements is `0`. With integer subtraction the requested polynomial coefficient has a negative index instead.

Write “For `0 ≤ k ≤ n`, the coefficient …”. EC1 (3.39), printed page 319 of the cited author's version, explicitly indexes its expansion from `0` to `n`. This adds the missing range without changing the intended characteristic polynomial.

## R02 (P2) — The headline degree theorem is absent from `Suggested.lean`

The acceptance test does not require the degree assertion promised in the overview, README line 21, and stated precisely for nonempty finite posets in §2.2, lines 305–306. `TauCetiRoadmap/IncidenceAlgebrasAndBinomialPosets/Suggested.lean`, lines 246–294, supplies evaluation and comparison theorems but no degree theorem; its docstring does not identify a missing carrier for this assertion. EC1 Proposition 3.12.1(a), page 333, states it.

Add the degree theorem with the nonemptiness hypothesis of §2.2. The following signature elaborates at the pins after opening this roadmap's namespace; it needs no further definition:

```lean
example (P : Type*) [PartialOrder P] [Fintype P] [Nonempty P] :
    ((stanleyZeta P).degree.map (fun n : ℕ => (n : ℕ∞))) =
      Order.krullDim P := by
  sorry
```

## C01 — Boundary identities are presented as acceptance targets

`IsBinomialPoset.factorial_zero_one` and `stanleyZeta_eval_two` (Suggested.lean lines 426 and 266) ask only for boundary values already specified in the README. Mark them as sanity checks, or keep these statements in the README's API and Checks while using the Lean file for the general counting and degree theorems. This is nonblocking; no deletion of a mathematical target from the README is requested.

## Verified sound

Previous findings, checked against this head:

- R01 repaired: §1.1 now says “let `f'` and `g'` be two-sided inverses”; both Lean locality theorems carry both multiplication equations. The route now uses uniqueness after restriction.
- R02 repaired: §1.4 now says “`∅` spans no subspace while `{0}` spans `0`” and counts nonempty subsets. At dimension zero both its count and formula are `1`.
- R03 repaired: §4.5 now opens “For `S ⊆ ℕ` with `0 ∉ S`”; the negative-control calculation for `S = {0}` remains explicit.
- Earlier C01, C03–C05 repaired: `IsBinomialPoset` explicitly carries both instances; inverse closure has its own theorem; Ehrenborg–Readdy (2.1) is identified as the Eulerian special case; the overview points to §1.3. Earlier C02 is identified as unfolding API in the docstrings. Earlier N01–N03 are addressed by removing the unverified comments, supplying docstrings/`Finite F`, and removing the roadmap import.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 restriction | three-chain, omit middle point | ambient `ζ²=3`; restricted convolution `=2` | convexity necessary | none |
| 1.1 transport | translated Boolean two-intervals | `η²=2` on each | agrees | none |
| 1.1 inverse locality | one-point algebra; two-sided inverse | both restrictions inverse to same element; `b=bab'=b'` | repaired | none |
| 1.2 units and recursion | upper triangular matrix `(2,1;0,3)` over ℚ | inverse `(1/2,−1/6;0,1/3)`; `2(−1/6)=−1/3` | agrees | none |
| 1.2 ring boundary | diagonal `−1` over ℤ; zero ring | unit inverse `−1`; zero ring `0=1` | agrees | none |
| 1.3 powers and total chains | `B₂`, three-chain | `c₁+c₂=1+2=3`; `1+1=2` | agrees | none |
| 1.3 nilpotence | `B₂`, `k=3`; singleton, `k=0` | `η³=0`; `η⁰=c₀=1` | agrees | none |
| 1.3 relation paths | steps at least two, `n=0,…,5` | count and inverse coefficients `1,0,1,1,2,3` | agrees | none |
| 1.4 chain Möbius | adjacent, distance two, reversed | recurrence and formula `−1,0,0` | agrees | none |
| 1.4 Boolean Möbius | empty interval; rank three | recurrence `1,−1`; signs `1,−1` | agrees | none |
| 1.4 spanning subsets | `F₂⁰`, `F₂`, `F₂²` | counts `1,2,8`; sums `1,−1+3,2−9+15` | repaired | none |
| 2.1 Hall and duality | empty, two-antichain, two-chain | reduced characteristics `−1,1,0`; Möbius values same | agrees | none |
| 2.1 interval Hall | proper part of `B₃` | `−1+6−6=−1=μ` | agrees | none |
| 2.2 zeta evaluations | point, antichain of two, empty | polynomials `1,2,0`; values at two `1,2,0` | agrees | none |
| 2.2 degree and differences | three-chain | `Z=X(X+1)/2`; degree `2`; differences at two `3,3,1` | true, signature missing | R02 |
| 2.2 bounded and integer evaluations | `B₃`, three-chain | at `−1`: `−1,0`; Möbius `−1,0` | agrees | none |
| 2.2 simplicial case | digon | `1+2(X−1)+2(X−1)²`; at two `5` | agrees | none |
| 3.1 Möbius algebra | two-chain | `δ₀=e₀`, `δ₁=e₁−e₀`; product `0`, square `δ₁` | meet convention agrees | none |
| 3.1 structure map | two-chain, singleton, zero ring | images `(1,0),(0,1)`; identity; singleton zero algebra | agrees | none |
| 3.2 crosscut and dual | `M₃`, `B₃` | `3−1=2=μ`; atom sum `−1=μ` | agrees | none |
| 3.2 coatom vanishing | three-chain; singleton interval | `μ=0`; empty meet gives sum `1=μ` | agrees | none |
| 3.3 partitions | `n=0,1,3` | sums and falling factorials `1,X,X³−3X²+2X` | agrees | none |
| 3.3 Whitney numbers | `Π₃` | rank sums `1,−3,2`; Stirling values same | agrees | none |
| 3.4 characteristic polynomials | `Π₃`, `F₂²`, `B₃` | `X²−3X+2` twice; `(X−1)³` | agrees | none |
| 3.4 products and evaluation | two-chain squared; singleton | `(X−1)²`; singleton `χ(1)=1` | nontriviality bound needed and present | none |
| 3.4 coefficient range | two-chain, `k=2>n=1` | constant coefficient `−1`; rank sum `0` | fails | R01 |
| 4.1 rank count | Boolean rank two; subspace rank two over F₂ | `2·1·1=2`; `3·1·1=3` | agrees | none |
| 4.1 factorial and divisibility | Boolean, `k=n=2` | `B(2)=2`; atom product `2`; `4` divides `24` | agrees | none |
| 4.1 nonexamples | ℕ²; bouquet of finite chains | rank-two flag counts `2≠1`; unbounded heights but zero infinite chains | excluded | none |
| 4.2 examples | Boolean product, Segre, Veronese `k=2` | rank-two flags `2,4,6`; factorial formulas `2,4,24/4` | agrees | none |
| 4.3 reduced algebra | ℕ, Boolean, butterfly | inverse series `1−x`, `exp(−x)`, `(1−x/2)/(1+x/2)` | agrees | none |
| 4.3 closure negative control | two rank-two intervals in ℕ² | `ζ²=4` and `3` | nonbinomial case excluded | none |
| 4.3 φ multiplication | Boolean rank two, `f=g=ζ` | convolution `4`; coefficient `4/2!=2` of `exp(2x)` | agrees | none |
| 4.4 chain series | Boolean `n=0,…,4` | all chains `1,1,3,13,75`; large-step chains `1,0,1,1,7` | agrees | none |
| 4.4 fixed chains | Boolean `n=3,k=2` | ordered blocks `6`; `2! S(3,2)=6` | agrees | none |
| 4.5 selected Möbius recursion | ℕ, `S=∅`; forbidden `S={0}` | left/right `x/(1−x)`; forbidden right `2x/(1−x)` | repaired | none |
| 4.5 Veronese inversion | ℕ, `k=2` | even-degree Möbius series `1−x²`; inverse of `1/(1−x²)` | agrees | none |
| 4.5 descent identity | `k=2,n=3` | `−(q+q²)+(1+q+q²)=1` | agrees | none |
| 4.5 signs and specialization | `k=1,n=2`; `q=1,k=2` | `(1+q)−q=1`; counts `1,1,2,5` | agrees | none |

- Sources: the 15 seeded sections checked against EC1 at the cited propositions, equations and examples, including pp. 299–301, 305–308, 314–320, 333–334, 353, 365–372; supplementary comparisons with Ardila §§4.5.1, 4.5.3–4.5.4, Wachs §§1.2, 3.4, and Ehrenborg–Readdy §§1–2. Secondary texts not retrieved are listed below.
- Library inspection: Mathlib `Combinatorics/Enumerative/IncidenceAlgebra.lean` lines 212, 291, 333, 372, 393, 576, 650; Tau Ceti's corresponding file line 69, `AlgebraicTopology/SimplicialComplex/OrderComplex.lean` lines 68–83, `Data/Finset/Inversions.lean` line 90, Gaussian-binomial Basic line 110 and QPochhammer Basic line 108.
- Supplier contracts: 27 grouped citations resolved below; main's three closest scopes and all four distinct open closest scopes inspected. The new folder is absent from the merge base; no existing units are removed. No unauthorized outside-folder change was found, and `core = true` is present.
- Automatic checks: the supplied gate reports every check passed, including targeted build and supplier gaps; rerun dependency output `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`; section output `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: the original file succeeds with only `sorry` warnings; a scratch copy with `#check @name` for every named declaration succeeds. The seven suspected binder drops are harmless generalizations of definitions; `IsBinomialPoset` retains its required instances.
- Padding probes: plain `simp` attempted on all 53 admitted theorems; none closed. Boundary-value targets are nevertheless boundary targets (C01). The rank-selected interval subtype and its endpoint Möbius expression also elaborate without new carriers.
- Headlines: units/locality, chain counts, Hall, Stanley zeta evaluations, Möbius-algebra decomposition, crosscuts, partition falling factorial, binomial rank counts, reduced-algebra correspondence and periodic descent identity are represented; the degree clause is R02. The module docstring explicitly names the omitted graded example constructions and rank-selected Möbius function.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | MobiusFunctionsOfLattices §1.1 | yes | yes | isomorphic intervals |
| 1.3 | EulerianPosetsAndCdIndex §1.1 | yes | yes | `c_k`, multichains, `Z(a,b;±m)`, finite `P`, applied in `[s,t]` |
| 1.3 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | maximal chains are `c_n(⊥,⊤)` |
| 1.4 | MobiusFunctionsOfLattices §§1.1, 1.2 | yes | yes | intervals, finite products |
| 1.4 | MobiusFunctionsOfLattices §3.1 | yes | yes | `μ(W,W') = (−1)^m q^(m choose 2)` |
| 1.4 | SymbolicMethodAndCombinatorialClasses §1.4 | yes | yes | inversion with finite principal ideals |
| 1.4 | MatricesOverFiniteFields §1.1 | yes | yes | subspaces of given dimension in an interval |
| 2.1 | EulerianPosetsAndCdIndex §1.1 | yes | yes | Hall's theorem at `m = 1` |
| 2.2 | EulerianPosetsAndCdIndex §1.1 | yes | yes | pair polynomial |
| 2.2 | EulerianPosetsAndCdIndex §2.6 | yes | yes | `Σ_i W_i m^i` monotone maps; added by this pull request |
| 3.3 | GradedPosetsAndGeometricLattices §1.2 | yes | yes | `Finpartition s ≃o Setoid s` |
| 3.3 | MobiusFunctionsOfLattices §4.1 | yes | yes | product formula on `Setoid α` |
| 3.3 | SymbolicMethodAndCombinatorialClasses §1.4 | yes | yes | dual form |
| 3.3 | StirlingLahAndBellNumbers §§1.1–1.2 | yes | yes | `s(n,k)` are the coefficients of `descPochhammer` |
| 3.4 | GradedPosetsAndGeometricLattices §§1.1, 1.2 | yes | yes | uniqueness of gradings; grading of `Π_n` |
| 3.4 | GradedPosetsAndGeometricLattices §§1.4, 1.5 | yes | yes | grading by `finrank`; product grading |
| 3.4 | MobiusFunctionsOfLattices §§1.2, 3.1 | yes | yes | |
| 3.4 | MatricesOverFiniteFields §1.1 | yes | yes | |
| 4.1 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | uniqueness, lengths of intervals |
| 4.2 | GradedPosetsAndGeometricLattices §§1.1, 1.4 | yes | yes | §1.4 is for finite-dimensional `V`; used inside each `U` |
| 4.2 | MatricesOverFiniteFields §§1.1–1.2 | yes | yes | interval isomorphism; `[n]_q!` complete flags |
| 4.5 | LabelledPosetsAndRankSelection §3.1 | yes | yes | (3.54) for every finite `S` |
| 4.5 | LabelledPosetsAndRankSelection §§3.2, 3.3 | yes | yes | `β_n(S)`; `Σ Q^(inv w)` |
| 4.5 | WordAndPermutationStatistics §§1.1–1.2 | yes | yes | descents, inversions |
| Scope | WordAndPermutationStatistics §2.5 | yes | yes | periodic descent classes at `q = 1` |
| 3.2, Scope | MobiusFunctionsOfLattices §5.1 | yes | yes | vanishing for atoms, every interval |
| Conventions | GradedPosetsAndGeometricLattices §2.1 | yes | yes | finite meet-semilattice with top is a lattice |


Downstream use: FiniteGroupInvariants §5.1, four clauses: finite subgroup intervals → Mathlib subgroup lattice and local finiteness; coatoms → §3.2; intersection with the interval top → `mu_eq_sum_coatoms_Icc`; signed count → that theorem. The singleton interval has empty intersection equal to its top and value `1`.

Downstream use: reduced incidence algebra as power series, five clauses: binomial hypotheses → §4.1; reducedness → §4.3 `IsReducedFun`; closure → `exists_subalgebra`; normalization → `phi`; multiplication and bijection → `phi_mul`, `bijOn_phi`. The reference elements carry `grade (t n)=n`, and §4.1 supplies existence at every rank.

Downstream use: periodic descent polynomial identity, four clauses: permutations and descent positions → §4.5 `periodicDescentPoly`; inversion weights → Tau Ceti `Finset.inversions`; Gaussian coefficients → Tau Ceti `gaussianBinomial`; identity → `sum_gaussianBinomial_periodicDescentPoly`, with `k,n≥1` explicit.

Overlap check: read MobiusFunctionsOfLattices, EulerianPosetsAndCdIndex, TuttePolynomialAndArrangements, RegularCellComplexes (#7637 and #7635), CombinatorialConvexPolytopes (#4859), FiniteOperatorCalculus (#4385), DifferentialPosets (#3550). Pair zeta polynomials and chain Hall belong to EulerianPosetsAndCdIndex; interval Möbius values to MobiusFunctionsOfLattices; arrangement characteristic polynomials to TuttePolynomialAndArrangements; native order complexes to Tau Ceti. This roadmap's simplicial Hall comparison, arbitrary-poset Stanley polynomial, Möbius algebra and binomial reduced algebra are distinct from those owners. The open scopes concern CW reconstruction, convex polytopes, differential operators and differential posets, respectively.

Source independence: 20 passages compared with four sources, including five additional routes/definitions beyond the sampled statements; no nonmathematical wording reuse identified. EC1 supplies all 15 sampled sections, the largest share. Its contents were compared: Layers 1–3 regroup §§3.6–3.16, while §4.1 → §4.3 → §§4.4–4.5 forces the binomial dependency order. This is not a chapter-by-chapter plan. Secondary sources listed below were not compared.

Research link: Ehrenborg–Readdy's classification of Eulerian binomial factorial functions uses precisely the reduced Möbius generating series, equation (1.1). Wachs §3.4 uses rank-selected Möbius invariants in poset topology. Both texts were read.

Scope: mainstream mathematics — enumerative combinatorics; headline results and central notions occur in Stanley, Cambridge University Press 2012, verified against the author's text and publisher's front matter. No cited manuscript author or repository owner matches chrisromanmiller; the lowest layer directly extends the pinned incidence algebra.

Venue verification: [Cambridge front matter](https://assets.cambridge.org/97811076/02625/frontmatter/9781107602625_frontmatter.pdf). Field: mathematical counting and poset algebra. Published mathematics: EC1 carries the headline results, including the ring extensions justified by the stated convolution routes. Personal mathematics: Stanley, Rota, Doubilet, Greene, Aigner, Kung, Yan, Ardila, Wachs, Ehrenborg and Readdy, and the AxiomMath/google-deepmind owners, do not match the PR author. Fit: the named classification and topology applications use these objects; Mathlib already provides convolution, zeta and Möbius functions.

## Not verifiable

- Rota 1964, DRS 1972, Greene 1973, Aigner 2007 and Kung–Rota–Yan: the sources service returned no readable legal text; DRS resolved to a publisher landing page and Kung–Rota–Yan to Cambridge's book page.
- Stanley 1974 and Aigner 1979: the sources service classified the publisher citations as paywalled/uncertified; detailed locators were not rechecked.
- Stanley 1976: publisher metadata verified JCTA 20 (1976), 336–356; the service did not classify the author's abbreviated MIT URL. The mathematical sample was checked against EC1 instead.
- The cited Axiom and google-deepmind code was not independently retrieved in this round; the earlier review's reuse observation remains a human-review question, not a new verified finding.

## Source issues

- **Error** in EC1 at the paragraph after Corollary 3.9.4, p. 316: the source says containing all coatoms is equivalent to both crosscut conditions; it should be equivalent to coverage assuming the top is excluded; affects nothing.
- **Misprint** in Ardila at §4.5.4, partition-lattice calculation, p. 76: the source says the final Möbius value has sign `(-1)^n`; it should be `(-1)^(n−1)`; affects nothing.
- **Misprint** in EC1 at Example 3.10.4, p. 319: the source starts the displayed factorial solution from `μ₀=1`; it should start the recurrence at `μ₁=1` for the formula on positive ranks; affects nothing.

## For the human reviewers

- The previous review identified four signatures matching AxiomMath/EnumerativeCombinatorics (commit 21382f1). README's Provenance cites that repository and Apache-2.0; assess attribution and permitted reuse. This round did not independently repeat the code comparison.
