# Review of PartitionProductsAndShapes (pull request #6060 at 4610b53)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason: §4.1 states the cover description of Young's lattice and the count of addable cells against corners, which the open roadmap DifferentialPosets §4.2 also proves, and neither cites the other, while the Scope here says that material is not restated. Every identity, Check and worked value was recomputed (by hand and by enumeration up to n = 12) and none is wrong; `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and three format notes, none blocking. Two questions are left for the human reviewers (the Axiom formalization the Lean was shaped by, and the EC2 problem that carries the cover-pair count, which could not be read).

## R01 (P2) — The cover description of Young's lattice and the count "one more addable cell than corners" are proved both in §4.1 here and in DifferentialPosets §4.2, with no citation either way

Two roadmaps that each prove `μ ⋖ ν ↔ ν = addCell μ c` on Mathlib's `YoungDiagram` will produce two copies of the same lemmas in the library, and the consumer of §4.1 (TableauAlgorithms §2.2) cannot tell which one is the owner.

In §4.1, the second statement is `μ ⋖ ν` if and only if `ν = μ.addCell c` for an addable `c` (`covBy_iff`, with the count `natCard_covBy`), and the third gives `#μ.addables = #distinct row lengths + 1` and `#μ.corners = #distinct row lengths` (`card_addables`, `card_corners`); the paragraph after the list draws the consequence "`#(covers above μ) = #(covers below μ) + 1`". The grading by `card` rising by one along covers is the first statement. DifferentialPosets (pull request #3550, a new roadmap by another author, `TauCetiRoadmap/DifferentialPosets/README.md` lines 373–404 at its head a593cbb) proves in §4.2, marked "Proved here": the bullet *Covers* (upper covers of `μ` are exactly the `addCell μ c`, `c` addable, distinct for distinct `c`; lower covers the `erase μ c`, `c` a corner), (D1) (`card` rises by one along covers), and (D2) (a bijection from corners onto the addable cells outside row 0, so one more addable cell than corners). Its Scope owns "the `1`-differential structure of Young's lattice". The Scope here (line 580) lists DifferentialPosets under "Taken from elsewhere, not restated" for exactly that structure, which §4.1 contradicts for (D1) and (D2).

The smallest change this pull request can make alone: cite `DifferentialPosets §4.2` on the `*Needs:*` line of §4.1 for the cover description, the grading along covers and the equality `#addables = #corners + 1`; keep as this roadmap's own what §4.2 there does not state (the `GradeMinOrder` instance as an instance, the two counts by distinct row lengths, the cover-pair bijection and its count); add `### From DifferentialPosets` to the supplier contracts; and replace the description's sentence "nothing here depends on either" by one naming that dependency. The alternative is to keep the cover description here and have DifferentialPosets §4.2 cite §4.1, which needs the agreement of that roadmap's author and a stated order of the two pull requests; in that case the Scope line 580 should say that the covers and the two counts are owned here and that DifferentialPosets consumes them.

## C01 — No roadmap states unimodality with the predicates of §5.1, although the Summary and the Downstream consumers say they do

The Summary says "The unimodality predicate of Layer 5 is the one other roadmaps use for sequences" (lines 39–40), and Downstream consumers says any roadmap that states the unimodality of a finite sequence "states it with the predicates of §5.1" (lines 544–545). No README on main or in this pull request cites §5.1. PeckOrdersAndGaussianUnimodality §4.5 states Sylvester's theorem as `c_j = c_{k(n−k)−j}` and `c_i ≤ c_j` for `i ≤ j ≤ k(n − k)/2`, and Tau Ceti's `TauCeti.IsPeck` has the field `rank_unimodal : MonotoneOn … (Set.Iic (R / 2))`; §5.1 itself explains how those forms imply `ListIsUnimodal`, which is the accurate statement. Would say instead that §5.1 offers one predicate into which the symmetric-and-monotone-on-the-lower-half form of those roadmaps translates (`listIsUnimodal_ofFn_of_symm`), and list under Downstream consumers only roadmaps that cite §5.1 (at this head, none besides §§5.2–5.3).

## C02 — Three sorried statements of `Suggested.lean` follow from one library lemma, and five declarations are already complete, so they ask an implementer for nothing

`card_boxPartitionOrderIso` closes with the term `YoungDiagram.card_ofRowLensFin _ _` (Tau Ceti, `TauCeti/Combinatorics/Young/OfRowLens.lean`); `card_parts_sigmaPartitionEquivFinsupp_symm` reduces under `simp` with the simp lemma `TauCeti.parts_sigmaPartitionEquivFinsupp_symm` and `Finsupp.card_toMultiset` to `(s.sum fun _ => id) = s.sum fun _ k => k`, which holds by unfolding; and §1.1 itself describes `sum_sq_colLen` as Tau Ceti's `Nat.Partition.sum_sq_conjugate_parts_eq_add_two_mul_sum_choose_two` read through `rowIndexSum_eq_sum_choose`. `conjugateBoundedEquiv`, `conjugateExactEquiv`, `boxPartitionOrderIso`, `rectTransposeOrderIso` and `instGradeMinOrderYoungDiagram` are given with full proofs and no headline theorem of the file uses the first two. If these are kept as sanity checks that the carriers fit together, say so in their docstrings; otherwise they can stay in the README as the targets and API bullets they already are. (The other one-tactic attempts, on `count_conjugate_parts`, `fst_sigmaPartitionEquivFinsupp_symm`, `rowIndexSum_eq_sum_rowLen`, `card_boundaryWord_eq_one`, `listIsUnimodal_iff`, `listIsUnimodal_choose`, `covBy_iff`, `partsCount_series_mul_qPochhammer` and `doublePartitions_series`, did not close.)

## C03 — Three locators point one step away from where the text is

In §5.1, "Stanley, *Log-concave and unimodal sequences …* (1989), §1" (lines 428–430): the survey's sections are not numbered; the definitions of unimodal and log-concave and the statement that a nonnegative log-concave sequence with no internal zeros is unimodal are in its Introduction, p. 500. With that locator the `UNVERIFIED` mark can go. In §1.2, Corollary 1.8.2 is on p. 69 of the author's version, not p. 68 (Proposition 1.8.1 starts on p. 68 and ends on p. 69); in §1.1, Proposition 1.8.3 is on p. 69 alone.

## C04 — The recursion `p(j + 1, k + 1, n) = p(j + 1, k, n) + p(j, k + 1, n − k − 1)` is called Stanley's, but EC1 §1.7 does not print it

After Proposition 1.7.3, EC1 says only that a proof by induction through (1.67) is possible and then gives the echelon-matrix proof (p. 65–66); the recurrence it prints on p. 65 is `p_k(n) = p_{k−1}(n − 1) + p_k(n − k)`. The displayed recursion in §3.1 (lines 315–316) is correct (it is the split of PeckOrdersAndGaussianUnimodality §4.2 on the last part, written in the notation `p(j, k, n)`), so "in Stanley's notation `p(j, k, n)`" would be accurate where the text has "that is Stanley's".

## N01 — `BoxPartition k j` in the Conventions reads as the name PeckOrdersAndGaussianUnimodality uses

The Rectangles bullet puts (`BoxPartition k j`) right after that roadmap's `L(k, j)`; its own `Suggested.lean` calls the type `YoungBox m n`. Say that `BoxPartition` is this file's copy of that type, as the module docstring already does.

## N02 — Locators hidden in HTML comments

Fifteen `<!-- UNVERIFIED … -->` comments stand in the Source lines and the References, and two of them hold the only locator (EC2 problems 1 and 2, p. 575, solutions p. 626). A reader of the rendered page sees neither the caveat nor the problem number. Would put the locator in the visible text, with the caveat in words if it must stay.

## N03 — Sections of other roadmaps cited in prose without the section sign

"PeckOrdersAndGaussianUnimodality 4.2", "4.5", "1.2's Check", "QSeriesPartitionsAndMockModularForms 3.1" and the ids in the Scope list ("(2.1)", "(2.4, …)", "(3.5)") are written bare; the `*Needs:*` lines are in the signed form already. `§` before each would make them uniform.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 multiplicities of the conjugate, `m_{i+1}(λ') = rowLen i − rowLen (i+1)` | 75332; all λ ⊢ n ≤ 12 | conjugate 5542211; counts 2,2,0,1,2 both sides; enumeration equal | true | none |
| §1.1 `n(λ)` three forms (Prop. 1.8.3) | 75332; (3,1); all λ ⊢ n ≤ 12; ∅ | 28 = 28; 76 = 20 + 56; (3,1): 1 = 1, row-from-1 gives 5; ∅: 0 = 0 | true | none |
| §1.1 conjugation equivalences | n = 5, k = 2 | ≤ 2 parts: 5, 41, 32 ↔ parts ≤ 2: 11111, 2111, 221; exactly 2 ↔ largest 2: 2 each | true | none |
| §1.1 multiplicity vector | `single 0 2 + single 2 1`; `s = 0` | (3,1,1): size 5, 3 parts; empty partition: 0, 0 | true | none |
| §1.2 Prop. 1.8.1 (`hasProd_multiplicity`) | S r+1 ∌ 0 for some r; c with c r₀ ∉ S | partial product coefficient at c is 0 once F ∋ r₀, 1 when all c r ∈ S and F ⊇ supp c; eventually constant, any topology | true | none |
| §1.2 Cor. 1.8.2 (`hasProd_card_multiplicity`) | S ≡ {0,1}; S 1 = {1}, S i = {0}; S ≡ ℕ | q⁴ coefficient 2 (4, 31); product q, count [n = 1]; 1,1,2,3,5,7 | true | none |
| §2.1 `partsCount_succ_succ` | all n, k < 15 incl. n < k | p₃(6) = 3 = 2 + 1; n < k: 0 = 0 + p_{k+1}(0) = 0 | true | none |
| §2.1 series `· (q;q)_k = q^k` | k = 0, 1 | k = 0: 1·1 = 1; k = 1: (q + q² + …)(1 − q) = q | true | none |
| §2.1 Euler's recurrence | n = 1..20; n = 0 | p(5) = 5 + 3 − 1 = 7; p(7) = 15; n = 0 would read 1 = 0, excluded by `1 ≤ n` | true | none |
| §2.2 staircase shift | m < 8, k < 5; k = 0 | m=1,k=2: 1 = 1; m=2,k=2: 2 = 2; k=0: [m = 0] both sides | true | none |
| §2.3 fixed side with marker | s = 0, 1, 2, 3; 75332 | s=1, q³: a + a² + a³; s=2: 1,2,5,8,14,20; s=3: 1,2,5,10,18; 9 + 6 + 5 = 20, 3 + 2 = 5 | true | none |
| §2.3 two-variable Durfee identity | q²⁰ at a = 1 | sum over s ≤ 4 gives 627 = p(20) | true | none |
| §3.1 boundary word | all μ in k × j, k, j ≤ 3; alternate placement | (2,1): 1010, 3 inversions; ∅: 0011, 0; (1) in 2×3: 00101, 1; count C(j+k, k); `i + rowLen i` gives 1 for ∅ in 1×1 | true | none |
| §3.1 the two carriers, transposition | L(1, n); 2 × 2 | rows (0)…(n); six diagrams of sizes 0,1,2,2,3,4 | true | none |
| §4.1 covers, addables, corners | 75332; ∅; ranks 0–5 | 4 distinct lengths, 5 addable, 4 corners; ∅: 1 addable, 0 corners; pairs 1,2,4,7,12,19 | true | R01 (ownership) |
| §4.1 cover-pair bijection | all n ≤ 8; rank 2 by hand | image multiset equals partitions of 0..n; ∅, (2), (1), (1,1) | true | none |
| §5.1 valley criterion, split form | all compositions of n ≤ 12; [2,1,2]; [1,2,3,1]; [] | split form = valley-free on every composition; j = 2 splits [1,2],[3,1]; [] unimodal | true | none |
| §5.1 log-concave ⇒ unimodal; symmetric form | [1,0,0,1]; R = 3; levels 2,1,2 | log-concave, not unimodal (positivity needed); f₀ ≤ f₁ = f₂ ≥ f₃; 2,1,2 fails monotone half | true | C01 (prose) |
| §5.2 `d`, `v`, sieve, Prop. 2.5.1 | n ≤ 12 by direct enumeration | d: 1,2,5,10,20,36,65,110,185,300,481,752,1165; v: 1,1,3,6,12,21,38,63,106,170,272,422,653; sieve equal | true | none |
| §5.2 maps `Γ_i` | i ≤ 5, n ≤ 12; Γ₁(∅,(1)), Γ₁((1),∅) | image in V^{i−1}; fibre 2 on V^i, 1 elsewhere; V^i empty for n < C(i+1,2); both give (1; ∅; ∅) | true | none |
| §5.2 (2.26) and V-analogue | n ≤ 12 | both sides equal coefficientwise | true | none |
| §5.3 Prop. 2.5.2, Cor. 2.5.3 | n ≤ 12; n = 0 | u: 0,1,2,4,8,15,27,47,79,130,209,330,512; u + v = d; n = 0: 0 + 1 = 1 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | PartitionFunctionAsymptotics §2.1 | yes, on main | yes: `durfeeSize`, Stanley's form, transpose | |
| 3.1 | PeckOrdersAndGaussianUnimodality §4.1 | yes, on main | yes: `L(m, n)` as antitone maps, pointwise order, grade `Σ λ_r` | |
| 3.1 (prose) | PeckOrdersAndGaussianUnimodality §4.2; QSeriesPartitionsAndMockModularForms §3.1; WordAndPermutationStatistics §1.3 | yes (main; main; this pull request) | yes: rank numbers as Gaussian coefficients; rectangle polynomial; inversions of multiset words | not on a Needs line |
| 2.1–2.3 (prose) | QSeriesPartitionsAndMockModularForms §§2.4, 3.5, 4.3 | yes, on main | yes: Euler identities, `Π · P̂₊(1; X) = 1`, Durfee form of the rank series | not on a Needs line |
| 5.1 (prose) | PeckOrdersAndGaussianUnimodality §§1.2, 4.5 | yes, on main | yes: levels 2,1,2 Check; Sylvester's theorem | |
| 4.1 (prose) | DifferentialPosets | open pull request #3550, §4.2 | states more than the text says: see R01 | |

- Source locators checked against the text: 16 in EC1 (author's version, all sampled sections), 7 in Pak's preprint, 1 in Stanley 1989; three off by a page or a section (C03).
- Library declarations opened at the pins: 31 (Mathlib `Nat.Partition.genFun`, `hasProd_genFun`, `pentagonalSeries`, `List.SortedLE`; Tau Ceti `sigmaPartitionEquivFinsupp`, `boundedPartGenFun_mul_qPochhammer`, `qPochhammer`, `Finset.inversions`, `durfeeDissection`, `IsPeck`, `card_ofRowLensFin` and the rest of the Needs lines); every name on the Needs lines exists.
- Cross-roadmap citations resolved: 14, all found.
- Automatic checks: dependency check `52 roadmaps, 175 edges, 0 problem(s)`; section check `0 finding(s)`; no change outside the folder other than the fingerprint record.
- Elaboration: `Suggested.lean` elaborates, 37 `sorry` warnings and nothing else; `#check` of four declarations confirmed their binders (`[TopologicalSpace R]`, `[IsStrictOrderedRing α]` present); eleven one-tactic probes, results in C02.
- No library declaration at the pins states a target of this roadmap (searched by object: grading and covers of `YoungDiagram`, unimodality predicates, Durfee series with a length marker, Euler's recurrence for `Fintype.card (Nat.Partition n)`).
- Downstream use: cover pairs from rank n number `p(0) + ⋯ + p(n)`, 4 clauses: Young's lattice → Mathlib `YoungDiagram`; cover → Mathlib `CovBy` with §4.1 `covBy_iff`; rank → `YoungDiagram.card`, §4.1 grading; `p(j)` → `Fintype.card (Nat.Partition j)`.
- Downstream use: `Σ u(n) qⁿ = (1 − θ) P²`, 4 clauses: unimodal composition → §5.1 `ListIsUnimodal` on Mathlib `Composition`; `θ` → §5.2 `triangularSignSeries`; `P` → Mathlib `Nat.Partition.genFun`; ring → every commutative ring. Downstream use: two-variable Durfee identity, 4 clauses: `ℓ(λ)` weight → Tau Ceti `partCountGenFun`; Durfee side → Tau Ceti `durfeeSize` (PartitionFunctionAsymptotics §2.1); `(q; q)_s`, `(aq; q)_s` → Tau Ceti `qPochhammer`; quotient → `invOfUnit 1`.

Overlap check: read DifferentialPosets (#3550), PartitionFunctionAsymptotics, PeckOrdersAndGaussianUnimodality, QSeriesPartitionsAndMockModularForms; the covers of Young's lattice and the count of addable cells against corners are stated both here and in DifferentialPosets §4.2 (R01); the Durfee size is PartitionFunctionAsymptotics'; `L(m, n)` and its rank numbers are PeckOrdersAndGaussianUnimodality's; the rectangle polynomial, the Euler identities and the rank series are QSeriesPartitionsAndMockModularForms'.

Source independence: 11 passages compared with 3 sources (EC1, Pak, Stanley 1989), none shared; largest share EC1, 10 of 39 source citations (one in every section); contents compared with EC1: independent (Layers 1–3 draw on §§1.7–1.8 in another order, Layer 4 on §3.21 and EC2, Layer 5 on §2.5, whose internal order the needs of §5.3 on §5.2 on §5.1 force). EC2 could not be read.

Research link: Durfee-square and part-size product identities are the tools of the partition-bijection literature (Pak 2006, read; Andrews 1976, README); the covers of Young's lattice feed differential posets (Stanley 1988, README) and tableau theory; the unimodality predicates serve results of the kind surveyed in Stanley 1989 (read).

Scope: mainstream mathematics — Stanley, *Enumerative Combinatorics* 1, 2nd ed., Cambridge University Press 2012 (read in the author's version of 15 July 2011) states the headlines of Layers 1–3 and 5; Pak, Ramanujan J. 12 (2006) (preprint read) and Stanley, Ann. New York Acad. Sci. 576 (1989) (read) support them; no cited author matches the pull request's author.

## Not verifiable

- EC2, second edition, supplementary problems 1 and 2 to Chapter 7 (pp. 575, 626): no legal copy; the cover-pair count and the fixed-Durfee-square series were checked by computation instead.
- Andrews, *The Theory of Partitions* (Theorem 1.1, Corollary 1.7, (2.2.9), Theorem 3.1); Macdonald, Ch. I §1, (1.5)–(1.6); Aigner, pp. 38 and 126: books with no legal copy found.
- Stanley, *Differential posets* (1988), §1; Fomin, *Duality of graded graphs* (1994); Auluck (1951); Wright (1968): publisher pages paywalled or refused, no author copy found at the address tried.

Automatic checks set aside as false positives: the report of TeX-style subscripts on lines 249–250 of the README, where the `_{` and `^{` stand inside one inline code span that runs over a line break.

## Source issues

- **Misprint** in Stanley EC1 (author's version of 15 July 2011) at the proof of Proposition 1.8.1, p. 69: the source says the coefficient is 1 if each multiplicity `m_i` lies in `S_j`; it should be `m_i ∈ S_i`; affects nothing.
- **Misprint** in Pak, *Partition bijections* (preprint of 18 September 2002) at §2.2.3, p. 11: the source says the last sum is `Σ_n sⁿ P_k(t)`; it should be `Σ_n sⁿ tⁿ P_n(t)`, the series of partitions with exactly n parts; affects nothing.

## For the human reviewers

- Licence: `Suggested.lean` shares the names `doublePartitions` and `vPartitions`, the general `Γ_i` formula and the emptiness bound `n < C(i+1, 2)` with AxiomMath/EnumerativeCombinatorics (`Partition/DoublePartition.lean`, `UnimodalSequence.lean`, Apache-2.0); carriers and statements differ. The description says that Lean was read.
- Not tested: the cover-pair count of §4.1, a headline, rests on an EC2 (2023) supplementary problem that could not be read; EC1 §3.21 gives the differential structure but not that count.
