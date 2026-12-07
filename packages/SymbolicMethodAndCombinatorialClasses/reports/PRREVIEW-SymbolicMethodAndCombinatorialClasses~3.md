# Review of SymbolicMethodAndCombinatorialClasses (pull request #4335 at 7dd16be)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (1.5 is now stated on Tau Ceti's `TauCeti.RamificationIndex`, and `SET(A) = exp A` is in `Suggested.lean`), and every identity, convention and numerical Check was recomputed and agrees. There are two small corrections and one format note, none blocking. The humans who approve have three points to read: the sources that could not be read, the author's prior formalization, and the level of Layers 1, 2 and 6.

## C01 — The description lists AnalyticCombinatoricsSingularityAnalysis among the open pull requests, and it is on main

"Named in Scope as nearby owners … AnalyticCombinatoricsSingularityAnalysis (#3472, singularity analysis and tree functions `y = z φ(y)`); on main SymmetricFunctions 4.7 …" describes an earlier state: that roadmap is on main now, with the Catalan numbers and Cayley's `nⁿ⁻¹/n!` among the instances of its tree-function theorem, as the Scope says. The text that would be right: move it to the "on main" half of the sentence and drop the number. The README could then link it as it links the other roadmaps on main (Scope, "Nearby owners", and "Beyond this roadmap", Asymptotics).

## C02 — The value `P(1) = d! · lead p` of 2.3 holds over every commutative ring, and the statement asks for a field of characteristic `0`

`PowerSeries.eval_one_eq_factorial_mul_leadingCoeff` carries `[Field K] [CharZero K]`, but the route the README gives for it uses neither: `P` has degree at most `d` because the coefficient of `x^{n+d+1}` is `Δ^{d+1} p(n) = 0`, `P(1)` is the coefficient of `x^d` in `(1 − x)^d ∑ p(n)xⁿ`, that is `Δ^d p(0)`, and Mathlib's `Polynomial.fwdDiff_iter_degree_eq_factorial` and `Polynomial.fwdDiff_iter_eq_zero_of_degree_lt` are stated over a commutative ring (`Mathlib/Algebra/Group/ForwardDiff.lean`). An instance outside the stated generality: over `ℤ/2`, `p = n` gives `(1 − x)² ∑ n xⁿ = x`, and `P(1) = 1 = 1! · 1`. The README already says the like of the second and third conditions of `exists_eq_eval_iff` ("agree over every commutative ring").

Characteristic `0` is needed only for the equivalence with "polynomial of degree at most `d`" and for the exact-degree criterion `P(1) ≠ 0`. If the narrower statement is meant to follow Stanley's Corollary 4.3.1, it can stay; otherwise the statement and its README bullet would read "over a commutative ring".

## N01 — In the exact-degree corollary of 2.3 (line 301), "degree exactly `d`" is false for `f = 0`, `d = 0` if degree is read as `natDegree` (`P = 0`, `P(1) = 0`); a Check "`f = 0`: `P = 0`, and `0` has no degree" would pin the convention.

## Verified sound

Previous findings, at this head: R01 (the divisor poset duplicated `TauCeti.RamificationIndex`) repaired: "No second type is introduced; the targets below are stated on it", and `mu_apply` is stated on `TauCeti.RamificationIndex`; the pin has no `DecidableEq`, `DecidableLE` or `LocallyFiniteOrder` instance on it. R02 (`SET(A) = exp A` absent) repaired: `LabelledClass.egf_set` is declared and elaborates. C01 repaired (Scope, "Nearby owners", first item; BellPolynomialsAndRiordanArrays states the reciprocal sentence at its head). C02 repaired (the description lists ExponentialFormulaAndLabelledStructures under "On main"). N01–N03 repaired (single `import Mathlib` and seven `TauCeti.*` modules; the pins stand with their layers; the necklace and `MSET₂` locators agree between README and docstrings).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 subset inversion | `f(U) = (#U+1)² + 7[0∈U]` on a 3-set; sign `(−1)^{#U}` | `f({0,1,2}) = 23`; wrong sign gives `(−1)³ · 23 = −23` | true | none |
| 1.2 binomial inversion, `egf_mul_egf` (sampled) | `a ≡ 1`; unsigned inverse; `1 · 1` | `b = 2ⁿ`; unsigned `3ⁿ`; `(eˣ−1)²`: `0,0,2,6,14,30,62`; convolution `n+1 ≠ 2ⁿ` at `2` | true | none |
| 1.3 fixed points | `n = 4`; `eˣ/(1−x)` | `1+0+6+8+9 = 24`; `1,2,5,16,65` | true | none |
| 1.4 `sum_Iic_eq_iff` (sampled) | `ℕ`; `ℤ`; noncommutative `𝕜`; (⇐) probe | `μ = 1,−1,0`; `Iic` infinite on `ℤ`; `μ` integer-valued, central; (⇐) closes by one rewrite with Tau Ceti's lemma, (⇒) new | true | none |
| 1.5 `mu_apply` (sampled) | `(2,12)`, `(1,12)`, `(5,30)`, `(1,30)`, `(3,5)`; `φ`; instance probe | `1, 0, 1, −1, 0`; `1,1,2,2,4,2,6,4`; `LocallyFiniteOrderBot` resolves from `OrderBot` | true | none |
| 2.1 `exists_mul_mk_eq_iff` (sampled) | Fibonacci; `Q = 1`; `Q = 2 − x`; zero ring; `(1+x)/(1−2x)`; `(1+x²)/(1−x−x²)` | `Q·F = x`; `d = 0`: `P = 0 ⇔ f = 0`; reverse `2x−1`, product `2,1,1,…`; `f(1)−2f(0) = 1`; `1,1,3,4,7`, defect `1` | true | none |
| 2.1 coefficients of `ofMonic Q.reverse` | general `Q`, `d = natDegree Q` | `reverse.coeff i = α_{d−i}`, leading `Q(0) = 1`; recurrence `u(n+d) = −∑_{i<d} α_{d−i} u(n+i)` | true | none |
| 2.2 closed form | `Q = (1−x)²` | reverse `(x−1)²`, constant term `1 ≠ 0`, splits; `f = a + bn` | true | none |
| 2.3 polynomial case, `P(1)` | `3n²−n+5`; `2ⁿ`; `nʳ`, `r ≤ 4`; `p = 0`; `ℤ/2`, `p = n` | `5,−8,9,0,…`, `P(1) = 6`; `1,−1,1,1,2,4,8`; Eulerian rows, `P(1) = r!`; `0 = 0`; `P = x`, `P(1) = 1` | true | C02, N01 |
| 3.1 sum, product | atoms; infinite size class | `0,2,0,…`; `0,0,2,2,…`; `Nat.card = 0`, `FiniteSizes` fails | true | none |
| 3.2 `ogf_seq` (sampled) | one object per size; object of size `0` | `1,1,2,4,8,16`; infinitely many lists of size `0` | true | none |
| 3.3 `MSET`, `PSET`, both forms (sampled) | one object per size; counts `0,1,2,1`; `dilationSum 1 1` | `1,1,2,3,5,7,11,15,22`; `1,1,1,2,2,3,4,5,6`; product and exp form both `1,1,3,4,7,9,14,17,24`; `0` | true | none |
| 3.4 `two_mul_ogf_sym2` (sampled) | one object per size; two atoms; class with size-0 objects | `0,0,1,1,2,2,3,3,4`; `3` (ordered `4`); identity needs no hypothesis on size `0` | true | none |
| 3.5 necklaces, `ogf_cyc` (sampled) | `k = 2, 3` by enumeration; `n = 0`; `k = 0`; one object per size; weights `1/k` | `2,3,4,6,8,14,20,36`; `3,6,11,24,51,130,315`; `0·1 = 0`; `0`; `1,2,3,5,7,13,19,35`; `10/3` | true | none |
| 4.1 labelled sum, product (sampled) | `U ⋆ U`; `Z ⋆ Z`; `Z + U` | `0,0,2,6,14,30,62`; `2`; `0,2,1,1` | true | none |
| 4.2 `egf_seq` (sampled) | `U`; `A = 1 + Z` | `1,1,3,13,75,541,4683`; count `n!` while `1 − A = −x` is no unit | true | none |
| 4.3 `count_set`, `egf_set` | counts `0,1,2,1,3,0,5,2`; `U`; `A = 1 + Z` | `1,1,3,8,32,126,621,3125` by enumeration and from `exp`; Bell `1,1,2,5,15,52,203`; count `1` against `e` | true | none |
| 4.4 `egf_cyc` | `U`; one block; `n = 0` | `0,1,2,6,26,150,1082`; identity is a cycle on `univ`; excluded by the nonempty clause | true | none |
| 4.5 composition (sampled) | `f(k) = (k−1)!`, `g ≡ 1`, over all set partitions | `0,1,2,6,26,150,1082`, equal to `CYC(U)` | true | none |
| 5.1 tree classes | all labelled trees, `n ≤ 7`, by Prüfer codes and canonical forms | rooted `1,1,2,4,9,20,48`; free `1,1,1,2,3,6,11`; edge `0,1,1,3,6,16,37`; arc `0,1,2,5,12,30,74` | true | none |
| 5.2 Pólya (sampled) | iteration of the equation, `n ≤ 14` | `1,1,2,4,9,20,48,115,286,719,1842,4766,12486,32973`; first ten equal the supplier's `θ_n` | true | none |
| 5.3 dissymmetry (sampled) | `n ≤ 7` by enumeration; route, centre a vertex and an edge | both sides `1,2,3,7,15,36,85`; vertices off centre ↔ arcs towards, edges off centre ↔ arcs away | true | none |
| 5.4 Otter (sampled) | `n ≤ 14`; without `T(x²)` | `1,1,1,2,3,6,11,23,47,106,235,551,1301,3159`; `1/2` at `n = 2`; `T²`, `(T²+T(x²))/2` equal arc, edge counts | true | none |
| 6.1 triangulations (sampled) | Lean definitions, `N = 2..7`, all subsets | diagonals `0,0,2,5,9,14`; noncrossing sets `1,1,3,11,45,197`; maximal `1,1,2,5,14,42` | true | none |
| 6.2 `card_avoids_231` | Lean definition, `n ≤ 7`, six patterns; consecutive; `1342`; `2413` | all `1,1,2,5,14,42,132,429`; `16`; `23`; contains `231` | true | none |
| 6.3 tableaux `(n, n)` | hooks | `(2n)!/((n+1)! n!) = C_n`; `rect 2 0` empty, count `1 = C_0` | true | none |
| 6.4 Narayana, `narayana_genFun` | Dyck words `n ≤ 7`; `(0,0)`, `(n,0)`, `(0,k)`; quadratic through `x⁹` | peaks equal `narayana` in every cell; `1, 0, 0`; quadratic vanishes; valleys `1,6,6,1` at `n = 4` | true | none |

Downstream use: Otter's formula `2t = 2T − T² + T(x²)`, 5 clauses: free trees → 5.1; rooted trees → 5.1; series over a commutative ring → 3.1; `T(x²)` → Mathlib `PowerSeries.subst`, `PowerSeries.HasSubst.X_pow`; route → 5.3, 3.4, 3.1. In Lean: `two_mul_ogf_freeTrees`.
Downstream use: Pólya's equation, 4 clauses: rooted trees → 5.1; exponent → 3.3 (`PowerSeries.polyaExponent`); `exp` → Mathlib `PowerSeries.exp`, `PowerSeries.subst`; route → 3.3 (`ogf_mset`), 3.1. In Lean: `ogf_rootedTrees`.
Downstream use: `SET(A) = exp A`, 4 clauses: labelled set class → 4.3; `egf` → ExponentialFormulaAndLabelledStructures 1.1 (on main, definitions agree word for word); block count → 4.3 (`count_set`); exponential formula with `c(0) = 0` → that roadmap's 1.1. In Lean: `LabelledClass.egf_set`.

- Source locators checked against the text: 9 in Flajolet–Sedgewick (Theorem I.1, p. 27, with its hypothesis on size `0`; (64)–(65), p. 64, with the `m`-ary sentence; (73), p. 71; Note I.44, (76), p. 72; the `MSET₂` display, p. 83; Theorem I.3, p. 84; Theorem II.1, pp. 103–104; (57), p. 481; Note VII.26, (59), pp. 481–482), statement and page; 10 in Stanley EC1 by number and statement only, in the author's 2011 version (Theorem 2.1.1; (2.8); (2.9)–(2.10); Example 2.2.1; Propositions 3.7.1, 3.7.2; Example 3.8.4; Theorem 4.1.1; Example 4.1.3; Corollary 4.3.1 and the remark after it).
- Library declarations opened at the pins: Tau Ceti `TauCeti.RamificationIndex` (no decidability or interval instance there), `IncidenceAlgebra.sum_Iic_sum_Iic_mu_mul`, `LinearRecurrence.isSolution_iff_exists_eq_sum_eval_mul_pow`, `PowerSeries.logOf_mul`, `PowerSeries.subst_exp_logOf`, `PowerSeries.logOf_one_sub_C_mul_X`, `PowerSeries.hasProd_expand`, `PowerSeries.coeff_tprod_expand`, `TauCeti.NoncrossingPartition.card_fin_mul_card_parts_eq`; Mathlib `Nat.Partition.hasProd_genFun`, `PowerSeries.expand_apply`, `PowerSeries.coeff_expand`, `Polynomial.fwdDiff_iter_degree_eq_factorial`, `Polynomial.fwdDiff_iter_eq_zero_of_degree_lt`, `Equiv.Perm.card_of_cycleType_singleton`; all 49 pinned names elaborate under `#check`.
- Cross-roadmap citations resolved: 4 suppliers on main with their sections (ExponentialFormulaAndLabelledStructures 1.1, 2.3; PoissonApproximation 4.2; ClassicalArithmeticCompletion 2.26, 2.27, 2.39, 2.59; RungeKuttaOrderTheoryAndBSeries 2.3) and 14 neighbours named in the Scope, on main or at their open heads; none missing.
- Dependency check: `depcheck: 49 roadmaps, 241 edges, 0 problem(s)`; no change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates against the pins with 31 `sorry` warnings and nothing else; no `set_option`, no sorried data; the elaborated signatures were compared with the README statements, no binder lost.
- One-tactic probe on a separate copy: none of the 31 admitted theorems closes with `rfl` or `simp`.
- Duplication: no target found in the pinned Mathlib or Tau Ceti (searched for binomial and subset inversion, necklaces and `Cycle` counts, peaks and Narayana by Dyck words, triangulations, pattern containment, exponential generating functions, rational series with `IsSolution`, unlabelled trees).

Overlap check: read ExponentialFormulaAndLabelledStructures, SymmetricFunctions, AnalyticCombinatoricsSingularityAnalysis (main) and StirlingLahAndBellNumbers, PartitionFunctionAsymptotics, FormalLagrangeInversion, HadamardProductsAndDFiniteSeries, BellPolynomialsAndRiordanArrays, MobiusFunctionsOfLattices, TransferMatrixMethod (open); shared: the compositional formula with BellPolynomialsAndRiordanArrays 5.1, set-partition form owned here and Bell-polynomial form there, each text naming the other; Stanley's Theorem 4.1.1 with ClassicalArithmeticCompletion 2.59, which owns the case `ℂ`, 2.1 here being the kept variant over every nontrivial commutative ring, as the Scope says; nothing else shared.

Source independence: 12 passages compared with 2 sources (flajolet-sedgewick; Stanley EC1 in the author's version), no sentence or displayed list shared beyond formulas and standard names; largest share flajolet-sedgewick, 19 of 56 locators; contents compared with flajolet-sedgewick: independent (Layers 3 and 4 touch its Chapters I and II without matching their sections; Layers 1, 2, 5, 6 have no counterpart run); Stanley EC2, *Catalan Numbers*, Bergeron–Labelle–Leroux, Aigner, Graham–Knuth–Patashnik and Kauers–Paule could not be read.

Research link: Layers 3–5 are the exact translations (Flajolet–Sedgewick 2009, Theorems I.1 and II.1; Otter's formula, their (57)) from which the singularity analysis of tree classes in their §VII.5 starts; the README's "Beyond this roadmap" names that asymptotic theory as the continuation. Rests on the README and on flajolet-sedgewick as read.

## Not verifiable

- Stanley, *Enumerative Combinatorics 1*, 2nd ed. (2012 print): the printed pages cited (pp. 195–199, 264–268, 464–472) could not be read; the author's 2011 version on his own page has the same numbering of results and other pages.
- Stanley, *Enumerative Combinatorics 2*, 2nd ed. (Proposition 5.1.1, Theorem 5.1.4): no legal copy found.
- Stanley, *Catalan Numbers* (Theorem 1.5.1; items 1, 116, 168; A46): no legal copy found.
- Bergeron–Labelle–Leroux §4.1 ((3b), (5), Theorem 1, p. 280): no legal copy found.
- Kauers–Paule, Theorem 4.3; Aigner; Graham–Knuth–Patashnik (7.75): no legal copy found.
- The description's list of Tau Ceti declarations added after the pin was not checked.

Automatic checks set aside as false positives: a Mathlib declaration whose name ends in an apostrophe (`PowerSeries.coeff_subst'`, cited in 4.4 and pinned in the Lean file) was read as a name of this roadmap's own that the Lean file fails to declare.

## Source issues

- **Misprint** in flajolet-sedgewick at Note VII.26, (59), printed p. 481: the source says vertex-pointed plus edge-pointed trees correspond to unrooted trees plus ordered pairs of unrooted trees; it should be unrooted trees plus ordered pairs of rooted trees (size 4: 7 against 5); affects nothing.
- **Misprint** in flajolet-sedgewick at Note VII.26, printed p. 481: the source says edge-pointed unlabelled trees are sets of two rooted trees; it should be multisets of two, since the two halves may be isomorphic, as (57) requires; affects nothing.

## For the human reviewers

- Not tested: wording and printed pages against Stanley's *Enumerative Combinatorics 2* and *Catalan Numbers*, Bergeron–Labelle–Leroux, Aigner, Graham–Knuth–Patashnik, Kauers–Paule (24 of 56 locators); EC1 was read only in the author's 2011 version. Flajolet–Sedgewick, the largest share, was read.
- Licence: the README's "Prior formalization" section says most headlines are proved in the author's lean-COMB (Apache-2.0, commit 8341dcc) under matching names (`sum_choose_eq_iff`, `standardCount_rect_two`, …); that repository was not opened in this review.
- Scope: Layer 6 cites items 1, 116, 168 and A46 of the problem lists of Stanley's *Catalan Numbers*; Layers 1 and 2 are textbook material of *Enumerative Combinatorics 1*, Chapters 2–4. Layers 3–5 follow refereed monographs.
