# Review of SieveMethodsAndRookTheory (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the q-analogues of the descent-set determinants, (2.20) and (2.21), which the opening overview lists among the headline results, are declared not statable in `Suggested.lean`, but they can be written today against Tau Ceti's Gaussian binomial coefficient and inversion sets. Every other statement, Check and worked example I recomputed is correct, and the source locators of all fifteen sampled sections agree with the text of EC1. There are four small corrections and one format note, none blocking. Two questions are left for the human reviewers: the roadmap's single-source scope, and the agreement of the Lean declarations with the Axiom formalisation.

## R01 (P2) — The q-analogues (2.20) and (2.21) of §1.4 are statable at the pins, so the module docstring's reason for omitting them is wrong and a headline theorem is missing from `Suggested.lean`

The overview names "its refinement by inversions is the same determinant of q-binomial coefficients" as a headline result, and PPartitionsAndBinomialPosets takes (2.20) from §1.4 for its Theorem 3.13.3. The module docstring of `Suggested.lean` (lines 24–26) says these are not statable because q-multinomial coefficients "exist in neither Mathlib nor Tau Ceti at the pins". That is true of a q-multinomial by that name, but (2.21) needs only q-binomial coefficients, and the README's own route writes the q-multinomial of (2.20) as the product `∏_i [s_{i+1}, s_i]_q`.

At the pin, Tau Ceti has `TauCeti.gaussianBinomial t n k` over any semiring (`TauCeti/RingTheory/Polynomial/GaussianBinomial/Basic.lean`, with `gaussianBinomial_eq_zero_of_lt` and `gaussianBinomial_one`) and `Finset.inversions f s` (`TauCeti/Data/Finset/Inversions.lean`). On a copy of the file with these two imports, the following elaborates with `sorry` as its only warning:

```lean
theorem sum_pow_inv_descentSet_eq_det (n : ℕ) (S : Finset ℕ) (hS : S ⊆ Ico 1 n) :
    ∑ w ∈ univ.filter (fun w : Equiv.Perm (Fin n) => stanleyDescentSet w = S),
        (X : ℤ[X]) ^ #((univ : Finset (Fin n)).inversions w) =
      (Matrix.of fun i j : Fin (#S + 1) =>
        if cutSeq S n i.castSucc ≤ cutSeq S n j.succ then
          TauCeti.gaussianBinomial (X : ℤ[X]) (n - cutSeq S n i.castSucc)
            (cutSeq S n j.succ - cutSeq S n i.castSucc)
        else 0).det := by
  sorry
```

So does (2.20), with left side the same sum over `stanleyDescentSet w ⊆ S` and right side `∏ i : Fin (#S + 1), TauCeti.gaussianBinomial X (cutSeq S n i.succ) (cutSeq S n i.castSucc)`. Both identities are true: I confirmed them, and the second determinant `det [[s_{j+1}, s_i]_q]`, for every `n ≤ 6` and every S at `q = 2, 3`.

The smallest repair: state (2.21) in `Suggested.lean` in this form (and (2.20) as the product, or keep (2.20) alone in the docstring as awaiting the q-multinomial of PermutationStatistics §5.1), and correct the docstring. In the README, §1.4 calls these "the q-binomial coefficients of PermutationStatistics §5.1"; that roadmap's Conventions say `[n k]_q` is Tau Ceti's `TauCeti.gaussianBinomial`, so name it in §1.4 and under "From Tau Ceti".

## C01 — The overview says the roadmap is built "following Chapter 2 of Stanley's *Enumerative Combinatorics*"

A roadmap's organisation is its own and it does not say it follows a source (line 5). The layers are in fact regrouped: the involutions of EC1 §2.6 come second, and §§2.1–2.2 and §§2.3–2.4 are merged. A wording such as "the classical sieve methods of enumerative combinatorics (the material of Chapter 2 of Stanley's …)" would say what is covered without claiming the book's order.

## C02 — The scope paragraph hands the k-discordant boards to a roadmap that does not state them

"Outside this roadmap" (line 927) reads "the transfer-matrix method of Example 4.7.19, which belongs to TransferMatrixMethod". At the head of the open pull request that adds TransferMatrixMethod, neither Example 4.7.19 nor k-discordant permutations nor rook polynomials occur, so a reader looking there for the rook polynomials `R_{n,k}` finds nothing. It would be accurate to say that the method is that roadmap's subject and that the k-discordant rook polynomials are not planned by any roadmap.

## C03 — Proposition 2.2.2 as stated quantifies its hypothesis over all n, but the conclusion at n uses the hypothesis at n only

In §1.2 and in `card_none_eq_fwdDiff_iter`, the hypothesis for the other values of n is never used: for a fixed n the statement is the case `T = ∅`, weight `1`, of the symmetric-case formula just above it (`f_≥(Y) = g(n − #Y)`, so `f_=(∅) = Σ_i (−1)^{n−i} C(n, i) g(i) = Δⁿ g(0)`). As a separate target it asks an implementer for one rewriting step. It would help to say that it is the symmetric case read as a finite difference, kept because Stanley states it, or to state it for one n.

## C04 — The pull request's description lists Stanley's example near Theorem 2.7.1 among the false printed statements

Under "Corrections to the book" the description says "Stanley's own example after Thm 2.7.1 does not satisfy that theorem's hypothesis". The example with `δ = (1, 0)` stands before the theorem (p. 247) and illustrates the weight `B(α, β, γ, δ)`; Stanley does not apply the theorem to it, and the README's Check in §5.3 says exactly this. Nothing printed is false there. The text that would be right: "the example before Thm 2.7.1 illustrates B and does not satisfy the theorem's hypothesis; the theorem's sufficient condition also holds with weakly increasing α and β".

## N01 — Three points of form

`stanleyDescentSet` is declared in `Suggested.lean` and named nowhere in the README (§1.4's "Suggested form" could list it). The sentence "open Mathlib pull requests were searched … without result" (line 956) narrates a search and will date. The References note on page numbers mentions EC2's 1999 printing, but the README cites neither EC2 nor any page.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SymbolicMethodAndCombinatorialClasses §1.1 | yes, on main | yes | subset form on any type, superset form on a finite type, values in an additive commutative group |
| 1.2 | SymbolicMethodAndCombinatorialClasses §1.2 | yes, on main | yes | binomial inversion for sequences in an additive commutative group |
| 1.4 | PermutationStatistics §1.1 | yes, this pull request | yes | `descentSubset`, standardization and its bijection onto permutations |
| 1.4 | PermutationStatistics §1.2 | yes, this pull request | yes | `inv(σ⁻¹) = inv(σ)`, invariance under standardization |
| 1.4 | PermutationStatistics §2.1 | yes, this pull request | yes | `α_n`, `β_n`, `α = Σ β`, `α_n(S) = ∏ C(s_{i+1}, s_i)` |
| 1.4 | PermutationStatistics §5.1 | yes, this pull request | yes | q-multinomial and inversions of words of given content; the q-binomial itself is Tau Ceti's (R01) |
| 3.1 | MatchingPolynomial §1.1 | yes, on main | yes | `matchingCount` as `Set.ncard` of matchings with k edges |
| 5.1, 5.2 | NonintersectingPathsAndLGV §1.1 | yes, on main | yes | path matrix, `IsVertexDisjoint`, `disjointWeight`, families of type σ as sources `a ∘ σ` |
| 5.3 | NonintersectingPathsAndLGV §1.2 | yes, on main | yes | the lemma under finiteness of path sets, and its corollary when only type 1 is disjoint |

## Verified sound

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 1.1 sieve formulas, (2.25) | derangements n = 3 | `2 + 3(y+1) + (y+1)³` = `y³+3y²+6y+6` = `Σ (3−#Y)! y^#Y`; unsigned sum 16 vs D(3) = 2 | holds |
| 1.2 symmetric case, Prop 2.2.2 | multiset `{1²,…,n²}`, n ≤ 4 | formula 1, 0, 2, 30, 864; direct enumeration 1, 0, 2, 30, 864 | holds; see C03 |
| 1.3 Hessenberg expansion | k = 0..4, 20 random integer f each; non-unit subdiagonal | det = signed sum in all 100; `[[a,b],[2,c]]`: `ac−2b` vs `ac−b` | holds |
| 1.3 Prop 2.2.6 | T ∋ n, T = ∅ | `e(n,n) = 1` unused entry; both sides `c·e(0,n)` | holds |
| 1.4 (2.16)′, (2.17) | all n ≤ 6, all S; n = 8, S = {1,5}; n = 3, S = {1,2} | both dets = count; 217 = 217 = 217; 1 (and 2 with truncated subtraction) | holds |
| 1.4 (2.20), (2.21) | all n ≤ 6, all S, q = 2, 3; β₈({1,5}, q) by enumeration | equal; coefficients 1,3,6,9,13,17,21,23,24,23,21,18,14,10,7,4,2,1 | holds; R01 |
| 2.1 involutions, (2.30), toggleMin | X = {1,2,3}; S = ∅; toggling min Y | `#Fix = 1 = 2 − 1`; `(x,{i}) ↦ (x,∅)` fixed, not an involution | holds |
| 2.2 involution principle | ℕ counterexample; τ = τ′, f = id | Fix τ = {0}, Fix τ′ = ∅; identity | holds |
| 2.2 sieve equivalence, (2.34) | Example 2.6.1, n = 3; ℕ counterexample | 213→(12)(3), 231→e, 312→(23), 321→(13); ∅ vs {0} | holds |
| 3.1 rook numbers | Stanley's board; rectangles a, b ≤ 3; 60 random boards for the cell recurrence | 1, 5, 8, 5, 1; `C(a,k)C(b,k)k!`; recurrence equal | holds |
| 3.2 Theorem 2.3.1 | Stanley's board; 60 random boards n ≤ 4 at x = 0, 2, 3 | N = 6, 9, 7, 1, 1; `x⁴+x³+7x²+9x+6`; both sides equal | holds |
| 3.3 Lemma 2.3.4, ménage | m ≤ 10, k ≤ 12 (both forms, and the linear count); n = 1..6 | all equal; K(1,1) = 0; r(menage 4) = 1, 8, 20, 16, 2; Touchard −1, 0, 1, 2, 13, 80 vs N₀ = 0, 0, 1, 2, 13, 80 | holds for n ≥ 2 |
| 3.4 Theorem 2.4.1, Cor 2.4.2, 2.4.3 | diagrams ≤ 7 cells, m = rows..rows+2, x = −3..5; staircases m ≤ 6; all pairs of diagrams ≤ 8 cells | equal; `S(m, m−k)`; iff holds both directions | holds |
| 3.5 Theorem 2.4.4, Cor 2.4.5 | diagrams ≤ 8 cells (incl. ∅ with m = 0, 1, 2), three smallest m; squares n = 2, 3 | product = class size; classes 3 and 9 with (3,1), (5,3,1); staircase class of size 1 | holds |
| 4.1 unimodality | all lists over {0..3} of length ≤ 5 | split form = no valley = sequence form; positive log-concave ⇒ unimodal; `[1,0,0,1]` fails | holds |
| 4.2 V-partitions, sieve, Γ_i | n ≤ 8; Γ_i for n ≤ 7, i ≤ 4 | v = 1,1,3,6,12,21,38,63,106; d = 1,2,5,10,20,36,65,110,185; fibres 2 on V^i, 1 elsewhere | holds |
| 4.3 Prop 2.5.2, Cor 2.5.3 | n ≤ 7 bijection; n ≤ 8 counts | image = U_n ⊔ V_n, each once; u = 0,1,2,4,8,15,27,47,79; u + v = d | holds |
| 5.1 path generating function | sources and sinks in a 3×4 by 4×4 range | weights = `h(a−b; c, d)`; counts = binomial or 0 | holds |
| 5.2 crossing lemma, monotone criterion | 8704 path pairs in a 4×4 grid; all monotone data n = 2 (≤ 3), n = 3 (≤ 2) | always a common vertex; no disjoint family of type σ ≠ 1; γ-control has one | holds |
| 5.3 Theorem 2.7.1, Example 2.7.2 | Stanley's data with δ = (1,0) and (0,1); 400 random (r, s, S) with S also off the rectangle | det = `x₂x₃²+x₁x₃²+x₁x₂x₃ − x₀²x₃`; six families = `x₃e₂`; det = direct count | holds |

- Downstream use: Touchard's formula (overview), 4 clauses: ménage board → §3.3; hit number → §3.2; rook numbers = `#K(2n, k)` → §3.3; exact division → Lemma 2.3.4. In Lean: stated.
- Downstream use: Stanley's determinant (overview), 4 clauses: grid and weights → §5.1; type-σ families → NonintersectingPathsAndLGV §1.1; hypothesis and monotone criterion → §5.2; determinant entries `stanleyH` → §5.1. In Lean: stated.
- Downstream use: (2.20) as PPartitionsAndBinomialPosets uses it, 3 clauses: descent set → PermutationStatistics §1.1; inversions → PermutationStatistics §1.2 (Tau Ceti `Finset.inversions`); q-multinomial → PermutationStatistics §5.1, or a product of `TauCeti.gaussianBinomial`. In Lean: absent though statable (R01).
- Source locators checked against the text: 15 sections, every theorem, equation and example number of EC1 §§2.1–2.7 that the README cites (pp. 223–249 of the author's version).
- Library declarations opened at the pin: 32 Mathlib names of the supplier contracts and all 8 Tau Ceti names and files the README cites, all present; `TauCeti.gaussianBinomial` and `Finset.inversions` in addition.
- Cross-roadmap citations resolved: 9 (table above), plus QSeriesPartitionsAndMockModularForms §3.5 (`Π_K` is the same term).
- Elaboration: `Suggested.lean` elaborates with 45 `sorry` warnings and nothing else; each elaborated type compared with its README statement, no change (the four definitions without their `DecidableEq` binders do not use them).
- One-tactic probe: none of the 45 theorems closes with `rfl`, `simp`, `simp` with the definitions unfolded, or `infer_instance`.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`.
- Automatic checks: all passed at this head.

Overlap check: read NonintersectingPathsAndLGV, StirlingLahAndBellNumbers, SymbolicMethodAndCombinatorialClasses; nothing shared (the crossing step of NonintersectingPathsAndLGV Layer 2 is an unnumbered route step for east/north paths; §5.2 states its right/down form as its own target and says so; no other roadmap, on main or open, states rook numbers, hit numbers, the involution principle or unimodal sequences).

Source independence: 21 passages compared with 1 source, none shared; largest share EC1, all source locators; contents compared with EC1 Chapter 2: Layers 1–5 correspond to §§2.1–2.2, 2.6, 2.3–2.4, 2.5, 2.7, not one to one and not in the book's order (see C01 and the note to the human reviewers).

Research link: the involution principle is Garsia–Milne (1981), used for a bijective proof of the Rogers–Ramanujan identities; Theorem 2.7.1 is Gessel–Viennot (1985); rook theory is Kaplansky–Riordan (1946) and Goldman–Joichi–White (1975). Rests on the README's References and EC1's Notes, p. 249.

## Not verifiable

- The Axiom file paths of the Provenance table: two were opened (`InclusionExclusion/RookPolynomial.lean`, `InclusionExclusion/InvolutionPrinciple.lean`) and exist at commit 21382f1; the others were not opened.
- The bibliographic details of Garsia–Milne, Gessel–Viennot, Kaplansky–Riordan, Goldman–Joichi–White and Touchard: no statement rests on them and the papers were not opened.

## Source issues

- **Misprint** in Stanley EC1 (author's version of 15 July 2011) at the proof of Theorem 2.4.1, p. 236: the source says the first column admits `x + b₁ = x − s₁` rooks and calls the count `f_m(B′)`; it should be `x + b₁ = x + s₁` and `r_m(B′)`; affects nothing.
- **Misprint** in Stanley EC1 (author's version of 15 July 2011) at Example 2.7.2, p. 248: the source says S is a subset of `[0, r] × [0, s]`; it should be `[0, s] × [0, r]`, since the paths run from `(0, r)` to `(s, 0)`; affects nothing.

## For the human reviewers

- Scope: every source locator of the README points into one textbook chapter (EC1 Chapter 2), and the scope paragraph describes the roadmap as that chapter minus named exclusions; EC1's Notes (p. 249) give the refereed origins.
- Licence: `Suggested.lean` shares declaration names and statement shapes with AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1), for example `hitPolynomial_eq_sum_rookNumber` in `InclusionExclusion/RookPolynomial.lean` and `bijOn_involutionPrincipleMap`, `sieveEquivalenceMap` in `InclusionExclusion/InvolutionPrinciple.lean`; the README cites that repository.
