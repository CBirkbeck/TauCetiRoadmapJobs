# Review of FactorizationStatisticsOfRandomPolynomials (pull request #5437 at f49a13d)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every exact identity of Layers 1 and 2 was recomputed by brute-force factorization over `𝔽₂` (`n ≤ 8`), `𝔽₃` (`n ≤ 6`) and `𝔽₅` (`n ≤ 4`), the explicit constants of 2.1–2.3 were rederived line by line and tested numerically, all source locators were read at their place, and every supplier section and library declaration was opened. There is one small correction (what Flajolet–Sedgewick's Example VII.4 states) and one format note, neither blocking. Two points are left for the human reviewers: the explicit constants are the roadmap's own, and the external Lean library the README credits was not opened.

## C01 — Flajolet–Sedgewick's Example VII.4 states the mean and variance only up to asymptotic equivalence, not as `log n + O(1)`

In 2.1 (line 248) and 2.2 (line 289) the README says that Flajolet, Gourdon and Panario, Fact (13), and Flajolet–Sedgewick, Example VII.4, "state `E Ω = log n + O(1)`" and "state `Var Ω = log n + O(1)`". Fact (13), p. 13, does state both in that form. Example VII.4, p. 450, says only that the mean and the variance are each asymptotic to `log n`; the theorem it applies (Theorem VII.1 (ii), p. 446) gives the mean to `O(1/log n)` but the variance only as `O(log n)`. A reader who opens the book for the `O(1)` remainder of the variance does not find it there.

The smallest change: in both sentences attribute `log n + O(1)` to Fact (13) and say that Example VII.4 gives "asymptotic to `log n`". The pull-request description repeats the sentence ("These sources state the asymptotic forms (mean and variance `log n + O(1)`, …)") and would take the same change.

## N01 — 1.1 could say that RiffleShufflesAndFiniteFieldPolynomials 3.3 derives the same count inside its route

The route of RiffleShufflesAndFiniteFieldPolynomials 3.3 (on main) obtains `∏_d multichoose(I_q(d), m_d(μ))` for the monic polynomials of factorization type `μ` as a step, without stating it as a target. 1.1 here is the first statement of it; a clause in 1.1 or in the Scope paragraph saying so would tell an implementer that the two proofs are one.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 type count | `𝔽₂` n=3; `𝔽₃` n=4; n=0, μ=0; μ={1,1}, n=3; `0 ∈ μ`; all types `𝔽₂` n≤8, `𝔽₃` n≤6, `𝔽₅` n≤4 | 4, 2, 2 (sum 8); {2,2}: 6, {4}: 18; 1 = 1; LHS 0 vs product 3 (hypothesis needed); `multichoose(0,m)=0` both sides; brute force equal | true | none |
| 1.2 common multiples | `𝔽₂`, T={X, X+1}, n=3 and n=1; T=∅ | 2 = 2^(3−2); 0 = 0 (deg T > n); qⁿ | true | none |
| 1.3 factorial moments | `𝔽₃` n=2, D={1}, k=2; `𝔽₂` n=1, k=2 (outside range); `0 ∈ D`, k₀≥1 | 3·2 = 6 = 3⁰·(3)₂; LHS 0, RHS 2 (hypothesis needed); both 0; bound `∏ dᵏ (N_d)_k ≤ q^(∑dk)` | true | none |
| 1.4 patterns and sieve | roots `𝔽₂` n=2,3; `𝔽₃` n=3,4; `𝔽₃` n=2 (below range); S=∅ | 1, 2; 8, 24 (brute force 24); sieve 9−9+3 = 3 = N₃(2), product formula 8/3 not an integer; qⁿ | true | none |
| 1.5 multiplicities | `𝔽₂`, S={X}, k=1, n=2 and 3; k=0 | 1 = 2⁰·1 (`X²+X`); 2 = 2¹·1 (`X³+X`, `X³+X²+X`); reduces to 1.4, T=∅ | true | none |
| 2.1 means | `𝔽₂` n≤4; `𝔽₃` n≤4; all n in brute-force range; tail constants | Eω 0,1,5/4,3/2,27/16; EΩ 0,1,7/4,9/4,21/8; `𝔽₃` 0,1,4/3,44/27,50/27; 1/2+1/6+1/8+1/20+1/8 = 0.967 < 1; sup(H_n−Eω) 0.452 (q=2); lim(EΩ−Eω) 1.142 ≤ 2 | true | none |
| 2.2 variance | `𝔽₂`, `𝔽₃`, `𝔽₅` n≤4 by brute force; formula at n=1, 2 | 0,0,3/16,1/4,87/256; 0,0,2/9,224/729,308/729; formula 5/4−9/16−1/2 = 3/16; n=1: 1−1−0 = 0; double sum ≤ 2n/(n+1) | true | none |
| 2.3 largest factor | `𝔽₂` n=4, u=2; n=20, 100; `𝔽₃` n=4, u=4 (outside range); n=1; 10 prime powers ≤ 1024, n ≤ 300, six u | 9/16 (brute force 9); 0.33394, 0.31183 vs 0.30685; 15/81 vs 12/81; k=0 case 1 vs log u ≤ log 2; max n·error 1.49 ≤ 10 | true | none |
| 3.1 cycle-type limit | n=2 both types; n=3 type {3}, q=1024; n=0; μ not a partition of n | (q+1)/(2q), (q−1)/(2q) → 1/2, 1/2; (1−2⁻²⁰)/3 → 1/3; 1 = 1; 0 = 0; `card_of_cycleType` gives n!/∏ d^m m! | true | none |
| 3.2 restricted degrees | p true; p(m) ⇔ m ≥ 2, n=3; n=0 | 1 = [Xⁿ] 1/(1−X); (q³−q)/(3q³) → 1/3 = 2/6; 1 = 1; `mk` has constant term 0 so `subst` is defined | true | none |
| C01 (2.1, 2.2 attributions) | Fact (13) p. 13; Example VII.4 p. 450; Theorem VII.1 (ii) p. 446 | `log n + O(1)` both; "asymptotic to log n" both; mean to O(1/log n), variance O(log n) | attribution too strong for the book | small correction |
| Conventions | `a_1`, `N_q(0)`, `f = 1`, `ρ` on [1,2] | 1; 0; ω=Ω=ω_d=0; integrand `1/t` gives `1 − log u` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | PolynomialsOverFiniteFields §1.2 | yes, on main | yes: `nᵢ N(nᵢ)/qᵢ^(nᵢ) → 1` when `qᵢ^(nᵢ) → ∞`; used with constant `d ≥ 1` | `tendsto_mul_ncard_monicIrreduciblesOfDegree_div` in its Lean file |
| 3.1 (Remark) | RiffleShufflesAndFiniteFieldPolynomials §3.3 | yes, on main | yes: shuffle cycle type and factorization type have the same law for every `q`, `n`, `μ` | remark only, not in *Needs* |
| 3.2 | ExponentialFormulaAndLabelledStructures §1.1 | yes, on main | yes: `egf a = ∑ aₙ Xⁿ/n!` | |
| 3.2 | ExponentialFormulaAndLabelledStructures §2.3 | yes, on main | yes: counts by `minimalPeriod`, fixed points included, series as written in the Lean here | `egf_card_perm_cycle_lengths` |
| Scope | ArithmeticStatisticsPartI §0.9 | yes, on main | yes: squarefree monic count | named only |
| Scope | AnalyticNumberTheoryPartI §3.21, §3.34 | yes, on main | yes: Dickman function, fixed-`u` asymptotic | named only |
| Scope | CharacterSumsOverFiniteFields §3.1 | yes, on main | yes: `L`-series of a multiplicative function on monic polynomials | named only |

- Source locators checked against the text: 9 of 9 (Flajolet–Sedgewick Example I.20 pp. 90–91, Example VII.4 pp. 449–450, Proposition VII.1 pp. 451–452, Proposition IX.15 pp. 672–673; Flajolet–Gourdon–Panario Fact (13) and §1.4 p. 13, Theorems 3.1 and 3.2 p. 19, Theorem 5.1 p. 34), the latter in the authors' own copy, whose page numbers agree with those cited.
- Library declarations opened at the pins: 36 (17 Mathlib, 19 Tau Ceti), all present with the statements the README gives; among them `Equiv.Perm.card_of_cycleType` in `Mathlib/GroupTheory/Perm/Centralizer.lean`, `TauCeti.dickman_eq_one_sub_integral`, `Polynomial.pow_sub_two_mul_pow_le_mul_ncard_monicIrreduciblesOfDegree`, `Polynomial.ncard_monicSquarefreePolysOfDegree`, `Equiv.Perm.fullCycleType_def`.
- Cross-roadmap citations resolved: 7 of 7 on main (table above). FactorizationOfPolynomials is an open new roadmap, named in Scope only; it has no statistics of random polynomials.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins with ten `declaration uses sorry` warnings and nothing else. Elaborated types of all 14 declarations compared with the README: no binder lost, generality equal. One-tactic probe (`simp`, `rfl`, `norm_num`) on a probe copy: none of the ten theorems closes.
- Duplication by object in pinned Tau Ceti (`monicsOfDegree`, `multichoose` with irreducibles, `dickman`): only the parametrisation `sum_finsuppAntidiag_eq_sum_monicsOfDegree`; no target is already proved.
- Downstream use: type count 1.1, 5 clauses: monic polynomials of degree n → Tau Ceti `monicsOfDegree`; factor degrees → Mathlib `normalizedFactors`, `natDegree`; `N_q(d)` → Tau Ceti `monicIrreduciblesOfDegree`; `multichoose` → Mathlib; `μ.sum = n` → hypothesis of 1.1.
- Downstream use: mean bound 2.1, 4 clauses: mean → Mathlib `Finset.expect`; `ω` → `numDistinctFactors` (defined here); `H_n` → Mathlib `harmonic`; `q ≥ 2` → `[Finite F]`, `Nat.card`. Large-field limit 3.1, 4 clauses: fields with `q → ∞` → as PolynomialsOverFiniteFields §1.2; type law → 1.1; cycle type with fixed points → Mathlib `Equiv.Perm.partition`; sum over partitions → Mathlib `Nat.Partition`. Each is written in `Suggested.lean` and elaborates.

Overlap check: read RiffleShufflesAndFiniteFieldPolynomials, PolynomialsOverFiniteFields, ExponentialFormulaAndLabelledStructures (on main) and FactorizationOfPolynomials, RandomMappingsAndFunctionalGraphs (open); nothing shared. The type count of 1.1 occurs as a step in the route of RiffleShufflesAndFiniteFieldPolynomials 3.3 and is owned here (N01); the counts of irreducibles are PolynomialsOverFiniteFields' and Tau Ceti's and are cited.

Source independence: 9 passages at locators and 6 further passages (routes of 1.1, 1.4, 2.1, 2.3, 3.1 and the docstring of 2.3) compared with 2 sources, none shared beyond forced terms; largest share Flajolet–Gourdon–Panario, 8 of 13 locators; contents compared with Flajolet–Gourdon–Panario (sections 1–6, organised by the phases of the factorization algorithm): independent.

Research link: The headlines are exact and explicit forms of results of Knopfmacher–Knopfmacher as given in Flajolet–Gourdon–Panario (2001, Theorem 5.1, Fact (13), Theorem 3.1, §1.4) and Flajolet–Sedgewick (2009, Examples VII.4, IX.21); the large-field limit meets Diaconis–McGrath–Pitman through RiffleShufflesAndFiniteFieldPolynomials 3.3. Rests on the README's citations, read in both sources.

## Not verifiable

- The declarations and file paths of `google-deepmind/formal-papers` (PaperLib, commit 91adefe64) named under "Related formal work": that repository was not opened, so the three names and what they prove are unchecked.
- The technical report ALCOM-FT TR-01-2 itself: its host could not be classified as a legal place; the locators were read instead in the copy on Flajolet's own page, which carries the same page numbers.

## Source issues

- none

## For the human reviewers

- **Scope.** The explicit constants of 2.1–2.3 (`H_n − 1`, `2/(q − 1)`, `H_n − 4`, `10/n`) are stated in neither cited source, which give asymptotic forms; the README marks them "Proved here". The derivations were rechecked and tested numerically.
- **Licence.** The README credits PaperLib (`google-deepmind/formal-papers`, Apache-2.0) as related work. That repository was not opened, so `Suggested.lean` was not compared with it.
