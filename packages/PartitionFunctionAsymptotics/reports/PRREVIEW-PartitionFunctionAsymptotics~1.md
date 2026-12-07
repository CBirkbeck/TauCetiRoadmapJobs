# Review of PartitionFunctionAsymptotics (pull request #4338 at b3ed533)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the Frobenius coordinates of a Young diagram, with their strict decrease, size formula, injectivity and behaviour under transposition, are already a target of SymmetricFunctions §2.3 on main, and 2.2 states them again as owned here. Every formula, constant and numerical Check I recomputed is correct, and `Suggested.lean` elaborates with only the 38 `sorry` warnings. There are four small corrections and five format notes, none blocking. The human reviewers are asked to look at the overlap with Tau Ceti's post-pin Durfee file, the reuse of the author's own formalisation, and the two books that could not be read.

## R01 (P2) — The Frobenius coordinates of 2.2 are already owned by SymmetricFunctions §2.3 on main

Section 2.2 defines the arms and legs of the diagonal hooks and lists as its own targets that the arms strictly decrease, that `|μ| = ∑ aᵢ + ∑ bᵢ + r`, that the coordinates determine the diagram, and that transposition swaps them. Scope says "the Frobenius coordinates of 2.2 are owned here" (line 755), and the description says no roadmap on main owns "Durfee squares and Frobenius coordinates of Young diagrams". An implementer following both roadmaps would build the same object twice.

SymmetricFunctions §2.3 ("Determinantal formulas", README lines 401–404 on main, and in this branch's own tree) defines the Frobenius coordinates of a diagram `λ` with `r` the number of cells `(i, i)`, `a_i = YoungDiagram.armLength λ (i, i)` and `b_i = YoungDiagram.legLength λ (i, i)`, and asks for exactly these four facts. The numbers are the same: Tau Ceti's `armLength μ c` is `μ.rowLen c.1 - c.2 - 1` (`TauCeti/Combinatorics/Young/HookLength/Basic.lean`), which at `c = (i, i)` is the `rowLen i − i − 1` of `frobeniusArms`. SymmetricFunctions is on main, so it is the earlier owner.

The smallest change: in 2.2 cite SymmetricFunctions §2.3 for the coordinates, the strict decrease, the size formula, injectivity and the transposition law, and keep as this roadmap's own what that section does not have, namely the finite-set form of the coordinates, surjectivity (`YoungDiagram.exists_frobenius_eq`), and the Durfee size as a named function with the API of 2.1. Say in one clause how the set form differs from the sequences of §2.3. Then `card_frobeniusArms`, `card_eq_sum_frobenius` and `frobenius_injective` are either dropped from `Suggested.lean` or described as the set-form restatements of §2.3. Add SymmetricFunctions §2.3 to the *Needs* of 2.2, to the supplier contracts and to the Scope list, and replace the ownership sentence at line 755.

## C01 — The Euler-function identity of 3.1 is the complex realization of QSeriesPartitionsAndMockModularForms 3.5, but its route proves it again

Scope lists "`∑ p(n) qⁿ = 1/P(q; q)` for `|q| < 1`" under "Consumed, not restated". The proof route of 3.1 nevertheless derives `P(q) · eulerFunction q = 1` from the formal identity by a Cauchy product of two absolutely convergent series, which is how that supplier statement would itself be proved. With Mathlib's `hasProd_eulerFunction` identifying `eulerFunction q` with `∏ (1 − q^{n+1})`, the bullet is the supplier's fourth public law in Mathlib's vocabulary.

Would the route say so: "by the complex realization of QSeriesPartitionsAndMockModularForms 3.5 and `hasProd_eulerFunction`", with the bullet described as the adapter to `eulerFunction`? The Cauchy-product argument is still needed in 5.2 and 5.3, where the product is new.

## C02 — The hook Check of 2.2 labels a row of length `m + 1` as `(m, 1^k)`

In the second Check of 2.2 (line 253), "the hook `(m, 1^k)`, i.e. a row of length `m + 1` and `k` further rows of length `1`" gives two different diagrams: `(m, 1^k)` has first row `m` and coordinates `({m − 1}, {k})`. The coordinates `({m}, {k})` stated are those of `(m + 1, 1^k)`; write that.

## C03 — The Check "so `sc(2) = 0`" in 2.3 does not follow from what precedes it

Line 297 reads "`(2, 1)` is self-conjugate and `(2)` is not, so `sc(2) = 0`". The partition `(2, 1)` is a partition of `3`, and the partitions of `2` are `(2)` and `(1, 1)`. The conclusion is true because these two are conjugate to each other; say that, and keep `(2, 1)` as the separate example for `sc(3) = 1`.

## C04 — The description's ownership paragraph and supplier list omit SymmetricFunctions

The description says "No roadmap on main or in an open PR owns … Durfee squares and Frobenius coordinates of Young diagrams". SymmetricFunctions §2.3 on main defines the Frobenius coordinates (R01). After the repair the paragraph would read that SymmetricFunctions §2.3 owns the coordinates with their size formula and injectivity, that this roadmap adds the set form, surjectivity and the Durfee size, and the "Suppliers. On main" list would gain SymmetricFunctions §2.3.

## N01 — `Suggested.lean` imports 22 Mathlib submodules

The file opens with `module`, 22 lines `public import Mathlib.…`, and `@[expose] public section`. The house form is the single line `import Mathlib` followed by the two `TauCeti.*` modules.

## N02 — The closing block of 61 `#check` lines is a catalogue under a heading with no declaration

The section "Supplier declarations used in the routes" at the end of `Suggested.lean` repeats the names of the README's supplier contracts. The contracts already carry them; the block could go, or shrink to the few declarations whose exact form a statement depends on.

## N03 — One formula in "Prior formalization" is TeX-like text outside a code span

Line 860: `COMB.eulerProd z = ∏' n, (1 − e^{−z(n+1)})` stands in running text. Put it in a code span.

## N04 — Scope refers to an open roadmap without its name

"The roadmap on singularity analysis and saddle points (Layer 6 there)" at lines 745–746 is AnalyticCombinatoricsSingularityAnalysis, Layer 6; name it, as the other roadmaps are named.

## N05 — Several of the 38 Lean statements are intermediate lemmas

The two counts of 1.1, the four Durfee-size facts of 2.1, and the comparison and explicit minor-arc bounds of 3.5, 5.2 and 5.3 are steps of routes. None closes by one tactic, so nothing here is padding; but the file would read as an acceptance test more clearly if these stayed README targets and the Lean kept the results the Summary names.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 multiplicities | `n=4, d=1`; `n=0`; `j=0`; `S` odd, `d=2` | ones in partitions of 4: 7 = 3+2+1+1; `n=0`: 0 = empty sum; `j=0`: both `p_S(n)` | true | none |
| 1.2 recurrence | `n=4`; `S=∅`; distinct, `n=5`; `σ₀` control | 3+6+4+7 = 20 = 4·5; 2+2+4+1+6 = 15 = 5·3; control 12 ≠ 20 | true; DLMF 26.10.11, 26.10.6, 26.9.9, 27.14.7 read | none |
| 1.3 log derivative | `k=1, 2, 5` | −1; −2; −(0+0−4−7+6) = 5 = 5·e₅ | true | none |
| 2.1 Durfee size | 75332; empty; one row; rows from 1 control | 7>0, 5>1, 3>2, 3≯3 gives 3; control gives 2 | true; Stanley Fig. 1.18 | none |
| 2.2 Frobenius | 77421; single cell; hook; beta numbers `ℓ=5` | arms 6,5,1; legs 4,2,0; 12+6+3 = 21; betas 11,10,6,3,1 | true; duplicated on main | R01, C02 |
| 2.3 self-conjugate | `sc(0..20)`; 665332; 54431; `∏(1+qᵏ)` at `q³` | list reproduced; hooks 11+9+5 = 25, 9+5+3 = 17; control coefficient 2 ≠ 1 | true; Stanley 1.8.4, (1.80) | C03 |
| 2.4 Durfee decomposition | `n=9`; `n=0,k=0`; `n=2,k=0`; `n=2,k=1` | 333 and 51111; 1 = 1; `restricted 1 (≤0)` empty, 0 = 0; odd, 0 | true; Stanley sol. 1.76 | none |
| 3.1 analytic API | `q=0`; `q=1`; `0.3+0.4i`; `−0.9` | `P(e⁻¹)` = 1.98244090741287; 0.68937808 ≤ 6.3890561; 8.0355771 against 777563 | true | C01 |
| 3.2 elementary bounds | `t=1`; `n=0`; `n=100`; `n ≤ 10000` | exponent at `t=π/√(6n)` is `π√(2n/3)`; max log-ratio for `n ≥ 1` is −2.565 | true; F–S (63), (66) | none |
| 3.3 eta, modular law | `z=2π`; `τ=iz/2π`; sign of `z/24` | `−1/τ = i(4π²/z)/2π`; factor 1 at `2π`; control factor `e^{1/12}` = 1.0869 | true; F–S (70), DLMF 27.14.12 | none |
| 3.4 modular estimate | `t=10, 2π, 1` | 0.0198646 ≤ 0.0200631; 0.00187268 ≤ 0.00187444; 7.157e−18 | true; F–S (67) has `O(t²)` | none |
| 3.5 minor arcs | three points; grid `t=0.05, 0.02, 0.01` | exponent `1/(1.1t) − 1/t − 1/2`; grid excess −15.5, −37.4, −74.0 | true | none |
| 4.1 coefficient integral | `F = 1/(1−e^{−z})` | only `m=n` survives; half interval adds `2i/(n−m)` terms | true | none |
| 4.2 major arc | `P` at `n=100, 1000, 10000` | `2 − v²/(1+iv)`; Simpson: 1.69505, 1.74772, 1.76461 against 1.77245 | true | none |
| 4.3 coefficient theorem | three constants; `F = P(e^{−2z})`; `C=0` | 0.144338, 0.189958, 0.225900; control `‖F(t+iπ)‖ = F(t)`; `C=0` gives limit 0 | true | none |
| 5.1 Hardy–Ramanujan | `n=100, 1000, 10000` | ratios 0.95628, 0.98605, 0.99557; `p(200)` = 3972999029388 | true; F–S (72), DLMF 27.14.8 | none |
| 5.2 distinct parts | same `n`; identity for `D(e^{−z})` | ratios 0.98235, 0.99458, 0.99830; `1/2.2 − 1/2 = −1/22` | true; F–S Note VIII.24, DLMF 26.10.16 | none |
| 5.3 self-conjugate | same `n`; root factors; exponents | ratios 0.96972, 0.98988, 0.99681; roots cancel; `(4+1−4)π²/24z`; `½·log 2/2 ≥ 1/6` | true | none |

- Downstream use: Hardy–Ramanujan (README Summary), 3 clauses: `p(n)` → Mathlib `Nat.Partition`, `Fintype.card`; `∼` → Mathlib `Asymptotics.IsEquivalent`; right side → Mathlib `Real.exp`, `Real.sqrt`.
- Downstream use: coefficient theorem 4.3 (README Summary), 5 clauses: series `F` → hypothesis with Mathlib `HasSum`; cone limit → `saddleCone` (Layer 4) and Mathlib `nhdsWithin`; principal power → Mathlib complex `cpow`; minor-arc bound → Mathlib `Real.rpow`, `Real.exp`; conclusion → Mathlib `IsEquivalent`.
- Downstream use: divisor-sum recurrence 1.2 (README Summary), 3 clauses: `p_S` → Mathlib `Nat.Partition.restricted`; `σ_S` → Mathlib `Nat.divisors` with `Finset.filter`; identity in `ℕ` → 1.1.
- Source locators checked against the text: 14 in Flajolet–Sedgewick (printed pages 574–581), 12 in the DLMF (online §§26.9, 26.10, 27.14), 9 in Stanley (author's version of 15 July 2011, by number).
- Library declarations opened at the pin: 14 (among them `ModularForm.eta` and `ModularForm.logDeriv_eta_eq_E2` in `Mathlib/NumberTheory/ModularForms/DedekindEta.lean`, `ModularForm.eta_comp_eq_csqrt_I_inv` in `Discriminant.lean`, `Nat.Partition.hasProd_genFun`, `Real.cos_le_one_sub_mul_cos_sq`, Tau Ceti `YoungDiagram.armLength`, `YoungDiagram.betaNumber`, `Nat.Partition.conjugate_parts`, `YoungDiagram.colLen_ofPartition`); neither pin has a Durfee size, Frobenius coordinates or self-conjugate partitions.
- Cross-roadmap citations resolved on main: QSeriesPartitionsAndMockModularForms 2.4, 3.5, 4.3; ModularForms 0.2; AsymptoticExpansions Layers 5 and 8; SpecialFunctionsTheta 5.1; ArithmeticStatisticsPartIV 3.3; and AnalyticCombinatoricsSingularityAnalysis Layer 6 at its open head.
- Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every *Needs* line names Mathlib, Tau Ceti, an earlier section or QSeriesPartitionsAndMockModularForms 3.5.
- Elaboration: `Suggested.lean` gives 38 `sorry` warnings and no error. The file has no section variables, so no binder can be lost; the 44 elaborated signatures agree with the README. One-tactic probe on a scratch copy (`rfl`, `simp`, `simp` with the six definitions, `infer_instance`): 0 of 38 close.
- Overlap check: read AnalyticCombinatoricsSingularityAnalysis, QSeriesPartitionsAndMockModularForms, CircleMethodThreePrimes, and SymmetricFunctions §2.3; Frobenius coordinates: owner SymmetricFunctions §2.3 (R01); `∑ p(n) qⁿ = 1/∏(1 − qᵏ)`: owner QSeriesPartitionsAndMockModularForms 3.5 (C01); nothing else shared. SymbolicMethodAndCombinatorialClasses, HadamardProductsAndDFiniteSeries, HallAlgebraOfFiniteAbelianPGroups, AsymptoticExpansions and ExponentialFormulaAndLabelledStructures were searched by object, with no hit.
- Source independence: 16 passages compared with 3 sources, none shared; largest share Flajolet–Sedgewick, about 14 of 40 locators; contents compared with Flajolet–Sedgewick: independent (its single section VIII.6 against Layers 3–5). Charalambides and Aigner could not be read.
- Research link: Layer 5 states the Hardy–Ramanujan asymptotic formula as in Flajolet–Sedgewick 2009, Proposition VIII.6, and DLMF 27.14.8; Layers 3–4 are the first step toward the Hardy–Ramanujan–Rademacher series and Meinardus' theorem (Flajolet–Sedgewick, Notes VIII.22–VIII.23). Rests on the README's "Beyond this roadmap" and the text read.

## Not verifiable

- Charalambides, *Enumerative Combinatorics*, Theorem 10.8 and Remark 10.4, pp. 387–388: no legal copy found.
- Aigner, *A Course in Enumeration*, Exercise 3.77, p. 134: the publisher's page is paywalled.
- Stanley EC1, printed pages 63, 65, 115, 116, 161, 163 of the 2012 edition: only the author's version of 15 July 2011 was read, where the same numbered items are on other pages; the numbers (Proposition 1.8.4, (1.80), Figures 1.16, 1.18, 1.33, Exercises 1.70 and 1.76, (1.129)) agree.
- DLMF printed pages 627, 628, 646, and the remark that 27.14.7 prints `σ₁(n)` for `σ₁(k)`: only the online DLMF was read, and it has `σ₁(k)`.
- Ownership against the board's packages was not checked beyond the open pull requests and main.

## Source issues

- **Misprint** in Stanley EC1 (author's version of 15 July 2011) at the solution of Exercise 1.76: the source says the two pieces left by the Durfee square, a partition and its conjugate, both have largest part at most k; it should be that one has largest part at most k and the other at most k parts; affects nothing.

## For the human reviewers

- **Licence.** `selfConjugates`, `card_selfConjugates_eq_card_oddDistincts`, `hasProd_selfConjugates` and `isEquivalent_card_partition` agree in name and statement with the author's own `bjbraams/lean-COMB` at 8341dcc (`COMB/Partitions/SelfConjugate.lean`, `COMB/Asymptotics/HardyRamanujan.lean`; Apache-2.0 header), as the README says.
- **Scope.** Tau Ceti's main branch, later than the pin, has `YoungDiagram.durfeeSize` and `mk_mem_iff_lt_durfeeSize` in `TauCeti/Combinatorics/Young/Durfee.lean` with another definition; 2.1 becomes a duplicate when the pin moves. The description says so.
- **Not tested.** Charalambides and Aigner were not read; wording and locators of 2.3's second citation and of 1.2's exercise were not compared.
