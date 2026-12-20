# Review of SieveMethodsAndRookTheory (pull request #6060 at 4610b53)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the proof route of §3.5 describes the sequence `d_j = ν.rowLen j + j` in the opposite orientation to the one it has just defined, so its last two sentences are false as written (for every diagram with distinct row lengths the sequence falls and then rises, it does not rise and then fall). Every stated theorem, Check and worked example I recomputed is correct, the finding and all four small corrections of the previous review are repaired, and the locators of all eleven sections agree with the text of EC1. There are one small correction and two format notes, none blocking. Two questions are left for the human reviewers: the single-textbook scope and the relation of the Lean declarations to the Axiom formalization.

## R01 (P2) — The route of §3.5 says the arrangement of the `d_j` rises in unit steps to its maximum and then weakly decreases; for the `d_j` it defines, the opposite holds

An implementer who follows the route of Theorem 2.4.4 and Corollary 2.4.5 (lines 618–622) is told to characterise the diagrams with distinct row lengths by a shape their sequence never has. The route sets `d_j = ν.rowLen j + j` for `j < m`, with `d_{j+1} ≤ d_j + 1` and the value at `j = m − 1` forced, and then says: "Distinct row lengths force the arrangement to rise in unit steps to its maximum and then weakly decrease". For the rows `3, 1` with `m = 5` the sequence is `d = (3, 2, 2, 3, 4)`: it weakly decreases to its minimum and then rises in unit steps to `m − 1`. Among the 24 diagrams with at most 8 cells and distinct nonzero row lengths, at the smallest admissible m, none has a sequence that rises in unit steps to its maximum and then weakly decreases, and all 24 weakly decrease and then rise in unit steps; conversely that shape occurs only for those 24. The sentence before it has the same slip: "each value i in one of the gaps after the values i − 1" is false for the values of d (in `(3, 2, 2, 3, 4)` a 3 stands before every 2).

Both sentences are Stanley's description (EC1, proof of Theorem 2.4.4 and the paragraph before Corollary 2.4.5, pp. 236–237) of his sequence of the numbers `−s`, read from the empty columns outward; in the README's indexing that is `e_i = m − 1 − d_{m−1−i}`, the sequence d reversed and complemented, which satisfies `e_0 = 0` and `e_{i+1} ≤ e_i + 1`. The statements of §3.5 themselves are correct (Theorem 2.4.4 at the three smallest admissible m and Corollary 2.4.5 hold for every diagram with at most 8 cells).

The smallest change: either state the route for `e_i = m − 1 − d_{m−1−i}` ("place the values of e level by level, each value i in one of the gaps after the values i − 1; distinct row lengths force e to rise in unit steps to its maximum and then weakly decrease"), or keep d and write "distinct row lengths force d to decrease weakly to its minimum and then rise in unit steps to `m − 1`", with the placement read from `j = m − 1` downward.

## C01 — The overview names IncidenceAlgebrasAndBinomialPosets as the roadmap that takes the inversion-weighted descent-class formulas; the consumer is LabelledPosetsAndRankSelection

The overview (lines 45–46) says "It feeds IncidenceAlgebrasAndBinomialPosets, which takes the inversion-weighted descent-class formulas". At this head IncidenceAlgebrasAndBinomialPosets cites this roadmap nowhere. The roadmap that uses (2.20) and `β_n(S, q)` of §1.4 is LabelledPosetsAndRankSelection, in its §3.3 (EC1 Theorem 3.13.3) and under "From TauCetiRoadmap.SieveMethodsAndRookTheory". Replace the name.

## N01 — Ten HTML comments mark locators as unverified; two of them can be resolved

The comments `<!-- UNVERIFIED: … -->` (in the Source lines of §§1.1, 1.2, 3.1, 3.2, 3.3, 3.4 and four in the References) are invisible on the rendered page and date the text. The two on Gordon and Zeilberger can go: EC1's bibliography of Chapter 2, items [12] and [24] (pp. 251–252), gives J. Combin. Theory Ser. A 34 (1983), 90–93, and Discrete Math. 51 (1984), 109–110, as the README does. For the others (Riordan's chapter and pages, Mansour–Schork p. 39) it would be cleaner to cite the chapter alone, as EC1's Notes do ("Chs. 7–8", p. 249), than to keep a page with a hidden caveat.

## N02 — `linearNonconsecutive` is in code font in §3.3 but is not declared in `Suggested.lean`

A reader who searches for it finds nothing. Write it in prose ("the k-subsets of `{0, …, m − 1}` with no two consecutive elements") or declare it; `circularNonconsecutive` and `menageBoard`, defined in the same sentence, are declared.

## Questions for the author

- §3.3 cites "Riordan, Ch. 7" for the ménage problem. I believe Riordan treats it in Chapter 8 (permutations with restricted position II), and EC1's Notes cite "Chs. 7–8" for rook theory as a whole. I could not read Riordan's text, so this is a question: is the chapter 8?

## Earlier findings

- R01 (the q-analogues (2.20), (2.21) statable but absent): repaired. `sum_pow_inv_descentSet_subset_eq_prod`, `sum_pow_inv_descentSet_eq_det` and `sum_pow_inv_descentSet_eq_det'` are stated against `TauCeti.gaussianBinomial` and `Finset.inversions`; the module docstring no longer calls them not statable; §1.4 and "From Tau Ceti" name the Gaussian binomial.
- C01 ("following Chapter 2 of Stanley's …"): repaired; the overview now reads "This roadmap builds the classical sieve methods of enumerative combinatorics".
- C02 (k-discordant boards handed to TransferMatrixMethod): repaired; the scope now says "which Stanley computes by the transfer-matrix method (Example 4.7.19), the subject of TransferMatrixMethod".
- C03 (Proposition 2.2.2 quantified over all n): repaired; it is stated for one n, with the sentence "the conclusion at each n uses the hypothesis at that n only".
- C04 (the description's remark on the example before Theorem 2.7.1): repaired; the sentence is no longer in the description, and the material is now in NonintersectingPathsAndLGV.
- N01: repaired (`stanleyDescentSet` is named in §1.4; the sentence about a search of Mathlib pull requests and the note on EC2's printing are gone).

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SymbolicMethodAndCombinatorialClasses §1.1 | yes, on main and at this head | yes | subset form on any type, superset form on a finite type, values in an additive commutative group; `Finset.sum_subset_eq_iff`, `Finset.sum_superset_eq_iff` are that roadmap's declarations |
| 1.2 | SymbolicMethodAndCombinatorialClasses §1.2 | yes | yes | binomial inversion `sum_choose_eq_iff` for sequences in an additive commutative group |
| 1.4 | WordAndPermutationStatistics §1.1 | yes, this pull request | yes | `descentSubset` (Stanley's indexing), `standardize` |
| 1.4 | WordAndPermutationStatistics §1.2 | yes, this pull request | yes | `inv(σ⁻¹) = inv(σ)` (Tau Ceti's), invariance of inv under standardization |
| 1.4 | WordAndPermutationStatistics §1.3 | yes, this pull request | yes | q-multinomial, `Σ q^inv` over words of a content, standardization onto `descentSet ⇑σ⁻¹ ⊆ B_M` |
| 1.4 | WordAndPermutationStatistics §2.1 | yes, this pull request | yes | `α_n`, `β_n`, `α = Σ β`, `α_n(S) = ∏ C(s_{i+1}, s_i)` |
| 3.1 | MatchingPolynomial §1.1 | yes, on main | yes | `matchingCount` as `Set.ncard` of the matchings with k edges, on any vertex type |

## Verified sound

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 1.1 sieve formulas, (2.25) | derangements n = 3 | `2 + 3(y+1) + (y+1)³ = y³+3y²+6y+6 = Σ (3−#Y)! y^#Y`; unsigned sum 16 vs 2 | holds |
| 1.2 symmetric case, Prop 2.2.2 | multiset `{1²,…,n²}`, n ≤ 4; `g = i!`, n ≤ 5 | formula 1, 0, 2, 30, 864 = enumeration; `Δⁿ g(0)` = 1, 0, 1, 2, 9, 44 | holds |
| 1.3 Hessenberg expansion | k = 0..4, 15 random integer f each, `f(0,0)` and row `k+1` arbitrary | det = signed sum in all 75; `[[a,b],[2,c]]`: `ac−2b` vs `ac−b` | holds |
| 1.3 Prop 2.2.6 | n ≤ 4, 10 random e each, every `T ⊆ [1,n]` including `n ∈ T` | signed sum of `f_≤` = det in all cases (0 = 0 when `n ∈ T`: two equal columns) | holds |
| 1.4 (2.16)′, (2.17) | n = 8, S = {1,5}; n = 3, S = {1,2}; n = 0 | 272−56+1 = 217 both; 1 (2 with truncated subtraction); 1 = 1 | holds |
| 1.4 (2.20), (2.21) | all n ≤ 6, all S, as polynomials in q; n = 8, S = {1,5} | both dets = `β_n(S,q)`, both products = `Σ_{D⊆S} q^inv`; coefficients 1,3,6,9,13,17,21,23,24,23,21,18,14,10,7,4,2,1, sum 217 | holds |
| 2.1 involutions, (2.31) | X = {1,2,3}; toggling `min Y` | `#Fix = 1 = 1−1+1`; `(x,{i}) ↦ (x,∅)` fixed | holds |
| 2.2 involution principle | 2305 random signed sets of size ≤ 9 (867 with a non-trivial orbit); ℕ counterexample | image of `Fix τ` = `Fix τ'`, injective, every time; `{0}` vs ∅ | holds |
| 2.2 sieve equivalence, (2.34) | 4000 random `(X, Y, Y', f, g)`, size ≤ 8; Example 2.6.1; ℕ counterexample | image of `X−Y` = `X'−Y'` every time; (2.34) every disjoint case; ∅ vs {0} | holds |
| 3.1 rook numbers | Stanley's board; rectangles a, b ≤ 3; 150 random boards | 1, 5, 8, 5, 1; `C(a,k)C(b,k)k!` (2×3: 1, 6, 6); cell recurrence equal | holds |
| 3.2 marked hits, Theorem 2.3.1 | Stanley's board; 150 random boards n ≤ 4, k ≤ n+2, x = −1, 0, 2, 3 | N = 6, 9, 7, 1, 1; 7+3+6 = 16 = 8·2!; both sides equal (0 = 0 for k > n) | holds |
| 3.3 linear count, Lemma 2.3.4 | m ≤ 10, k ≤ 12 | `C(m+1−k,k)`; `(m−k)K = m C(m−k,k)`; second form for m ≥ 2; K(1,1) = 0 vs 1 | holds |
| 3.3 Example 2.3.3, Touchard | n = 1..6 | n=4: r = K = 1, 8, 20, 16, 2; N₀ = Touchard = 0, 1, 2, 13, 80 (n = 2..6); n = 1: r₁ = 1 ≠ 2, −1 ≠ 0 | holds for n ≥ 2 |
| 3.4 Theorem 2.4.1, both forms | weakly increasing b, m ≤ 4, entries ≤ 4, x = −3..7; diagrams ≤ 8 cells, m = rows..rows+2 | equal; (1,2,4): 1, 7, 10, 2; (2,0): `x(x+1)` vs `(x+2)(x−1)` | holds |
| 3.4 Cor 2.4.2, 2.4.3 | staircases m ≤ 6 and the bijection for m ≤ 5; all pairs of diagrams ≤ 8 cells, two values of m | `S(m, m−k)`; injective onto partitions with m−k blocks; iff in both directions | holds |
| 3.5 Theorem 2.4.4, Cor 2.4.5 | diagrams ≤ 8 cells (∅ with m = 0, 1, 2), three smallest m; squares n = 2, 3 | product = class size; 3 and 9 with (3,1), (5,3,1); 207 failures for smaller m, so the condition is needed | holds |
| 3.5 route (R01) | 24 strict diagrams ≤ 8 cells; (3,1), m = 5 | rise-then-fall: 0 of 24; fall-then-rise: 24 of 24; d = (3, 2, 2, 3, 4) | route sentence false |

- Downstream use: (2.20) and `β_n(S, q)` as LabelledPosetsAndRankSelection §3.3 uses them, 4 clauses: descent set → WordAndPermutationStatistics §1.1 (`stanleyDescentSet` in Lean); inversions → Tau Ceti `Finset.inversions`; q-multinomial → WordAndPermutationStatistics §1.3, written as a product of `TauCeti.gaussianBinomial`; q in any commutative semiring → §1.4. In Lean: stated, elaborates.
- Downstream use: Touchard's formula (overview), 4 clauses: ménage board → §3.3; hit number → §3.2; `r_k = #K(2n, k)` → §3.3; exact division → Lemma 2.3.4. In Lean: stated.
- Downstream use: rook equivalence of Ferrers boards (overview), 3 clauses: Young diagram and `rowLen` → Mathlib; rook numbers → §3.1; the multiset criterion and the count → §§3.4–3.5. In Lean: stated.
- Source locators checked against the text: 11 sections, every theorem, equation, example and page number of EC1 §§2.1–2.4 and 2.6 that the README cites (EC1 lines 11162–11868 and 12051–12208), and EC1's Notes and bibliography of Chapter 2 (pp. 249–252) for Kaplansky–Riordan, Goldman–Joichi–White, Gordon, Zeilberger, Stanley 1976 and MacMahon p. 190.
- Library declarations opened at the pin: 34 Mathlib names of the supplier contracts (the others, such as `Finset.min'` and `YoungDiagram.cells`, are used by the elaborating file) and the 8 Tau Ceti names and 5 files the README cites, all present; `Finset.inversions f s`, `SimpleGraph.matchingCount` and `Matrix.IsUpperHessenberg` read for their definitions. No rook numbers, hit numbers, involution principle or descent set in either library.
- Cross-roadmap citations resolved: 7 (table above), and the scope's pointers to PartitionProductsAndShapes Layer 5, NonintersectingPathsAndLGV §§2.3–2.5, SymbolicMethodAndCombinatorialClasses §1.3 and LabelledPosetsAndRankSelection §3.3.
- Elaboration: `Suggested.lean` elaborates with 36 `sorry` warnings and nothing else; each elaborated type compared with its README statement, no change (four definitions of the rook section do not carry the `DecidableEq` binders, which they do not use).
- One-tactic probe: none of the 36 theorems closes with `rfl`, `simp`, `simp` with the roadmap's definitions unfolded, or `decide`.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Pull request text: the row for this roadmap and the paragraph "Outside this pull request" agree with the head; nothing to correct.

Overlap check: read StirlingLahAndBellNumbers, NonintersectingPathsAndLGV, SymbolicMethodAndCombinatorialClasses, FiniteOperatorCalculus; nothing shared (subset and binomial inversion and derangements are cited from SymbolicMethodAndCombinatorialClasses; Stanley's determinant and the crossing lemma are NonintersectingPathsAndLGV §§2.3–2.5; no other roadmap, on main or open, states rook numbers, hit numbers, the ménage problem, the involution principle or sieve equivalence).

Source independence: 18 passages compared with 1 source, none shared; largest share EC1, 11 of 26 source citations and every theorem-number locator; contents compared with EC1 Chapter 2: Layers 1, 2, 3 correspond to §§2.1–2.2, 2.6, 2.3–2.4, not one to one and not in the book's order, and §§2.5 and 2.7 are in other roadmaps: independent.

Research link: the involution principle is Garsia–Milne (1981), introduced for a bijective proof of the Rogers–Ramanujan identities; rook equivalence is Goldman–Joichi–White (1975); (2.20)–(2.21) are Stanley (1976), used for the flag h-vector of subspace lattices (EC1 Theorem 3.13.3, LabelledPosetsAndRankSelection §3.3). Rests on EC1's Notes, p. 249, and the README.

Scope: mainstream mathematics — R. P. Stanley, Enumerative Combinatorics vol. 1, 2nd ed., Cambridge University Press 2012 (author's version read); Goldman–Joichi–White, Proc. Amer. Math. Soc. 52 (1975); Kaplansky–Riordan, Duke Math. J. 13 (1946); venues read in EC1's bibliography. No cited work is the pull request author's.

## Not verifiable

- Riordan's chapter and page numbers (Ch. 3; Ch. 7, pp. 163–168; p. 180; the chapter of the ménage problem): no legal copy of the text was found; a library catalogue gives the title of Chapter 3 as the principle of inclusion and exclusion.
- Mansour–Schork, p. 39: the book was not read.
- Touchard (1934), Garsia–Milne (Proc. Nat. Acad. Sci. 1981; EC1 cites their J. Combin. Theory paper of the same year instead) and Kaplansky–Riordan: the papers were not opened; no statement rests on them.
- The Axiom file paths of the Provenance table and the agreement of the Lean declarations with that repository were not re-opened at this head.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders reported the file under `goals/fingerprint-changes/`, which classifies the pull request's edits to existing roadmaps as the repository's rules require; it does not concern this folder.

## Source issues

- **Misprint** in Stanley EC1 (author's version of 15 July 2011) at the proof of Theorem 2.4.1, p. 236: the source says the first column admits `x + b₁ = x − s₁` rooks and calls the count `f_m(B′)`; it should be `x + b₁ = x + s₁` and `r_m(B′)`; affects nothing.
- **Misprint** in Stanley EC1 (author's version of 15 July 2011) at (2.5), p. 224: the source says the sum runs over `Y ⊇ T`; it should run over all `Y ⊆ S`, as the next line says; affects nothing.

## For the human reviewers

- Scope: every theorem-number locator of the README points into one textbook chapter (EC1 Chapter 2, §§2.1–2.4 and 2.6); the other sources are named for attribution, and ten locators or bibliographic details of those sources are marked unverified in the README.
- Licence: the README's Provenance section maps its sections to files of AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1); the previous review found shared declaration names in `InclusionExclusion/RookPolynomial.lean` and `InclusionExclusion/InvolutionPrinciple.lean`. Not re-opened at this head.
