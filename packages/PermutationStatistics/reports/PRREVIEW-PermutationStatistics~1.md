# Review of PermutationStatistics (pull request #6060 at ee30c80)

**Verdict:** needs changes

**Summary.** Needs changes, on three points of planning; no stated result was found false: every identity, Check and worked example was recomputed (permutations up to n = 6 or 7, all degenerate cases), and every locator into Stanley's text was read. The findings are that the roadmap's scope and layer order are those of Chapter 1 of *Enumerative Combinatorics* with that book as its only located source (R01), that three targets are already theorems of the pinned libraries (R02), and that one headline of the Summary is statable and missing from `Suggested.lean` (R03). There are five small corrections and three format notes, none blocking; the humans who approve have a scope question and a licence fact to read.

## R01 (P2) — The scope and the layer order are those of Chapter 1 of Stanley's book, which is also the only source with a locator

A roadmap's organisation has to come from what its targets need, and it may not define itself as a source's chapter. Here the Summary says the roadmap builds "the classical enumerative theory of the first chapter of Stanley's *Enumerative Combinatorics*, except its finite-field section" (line 8), the scope section owns "the partition generating functions of Stanley's §1.8 not listed below" and excludes "the book's exercises", and all 19 `*Source:*` lines cite EC1 alone (Foata 1968 and Ehrenborg–Readdy stand in the References without a locator and are cited by no section).

Set beside the book's contents (EC1, Chapter 1, §§1.1–1.9, pp. 9–88) the pairs are: Layer 0 ↔ §§1.1–1.2; Layer 2 ↔ §1.4; Layer 3 ↔ §1.5; Layer 4 ↔ §1.6; Layer 5 ↔ §§1.7–1.8; Layer 6 ↔ §1.9, in the same order; inside them 2.1–2.4 run in the order of §1.4 (1.4.1, 1.4.3–1.4.5, 1.4.6–1.4.9, 1.4.10–1.4.12), 4.1–4.2 in the order of §§1.6.1–1.6.3, 5.1–5.3 in the order of §§1.7–1.8, 6.1–6.2 in the order of §1.9. Only Layer 1 is the roadmap's own grouping (the definitions of §§1.3, 1.4, 1.5 and 1.7 gathered, inversions before cycles). The `*Needs:*` lines force Layer 1 before Layer 2, and 2.1 and Layer 3 before Layer 4, and 5.2 before 6.1; they do not force the rest. Section 5.1 needs only §0.3 and §1.2, yet stands after Layer 4. Three items are needed by no target and by no named consumer, and are here because the chapter has them: 0.1 (convergence of sums and products of power series), the count of solutions of `x_0 + ⋯ + x_(k−1) ≤ n` in 0.2, and 6.2 (finite differences on ℤ, unrelated to 6.1).

The smallest reorganisation that makes the plan the roadmap's own: (a) state the scope by its objects and delete the three sentences that define it by the book; (b) give 0.1, the `≤ n` count and 6.2 a consumer in a `*Needs:*` line, or move each to the roadmap whose subject it is (the criterion of 6.2 extends SymbolicMethodAndCombinatorialClasses §2.3 from ℕ to ℤ and would be an added section at the end of that layer); (c) place 5.1 with the inversion material it generalises (it is 1.2 for multiset words), so that Layer 5 is partitions only, and say in one sentence why partitions and orbit counts belong in a roadmap of permutation statistics, or split them off; (d) support the main results from further sources. Two that I read: D. Foata and M.-P. Schützenberger, *Théorie géométrique des polynômes eulériens* (Lecture Notes in Math. 138, 1970; arXiv:math/0508232), Chapitre I §3, Définition 1.8 and Lemme 1.9, p. 7, for the fundamental bijection of 1.4 and its records, and Chapitre IV §1, Théorème 4.1, p. 32, for the exponential generating function of 2.2; R. P. Stanley, *A survey of alternating permutations* (arXiv:0912.4240), Theorem 3.2 for the flip classes of 4.1 and §6, Theorem 6.1, for the cd-index of `S_n` by min-max trees (4.2). The zero-indexed conventions, the orbit form of 6.1 and the cleared denominators are already the roadmap's own and need no change.

## R02 (P2) — Three targets are theorems of the pinned libraries, and one of them is a headline of the Summary

A new roadmap cites what the pins prove; a target that restates it asks an implementer for nothing and makes the Summary claim as its own a result the library has.

In 1.2 (lines 270–271) the README asks to prove `inv(⇑σ) = (TauCeti.permCoxeterSystem n).length σ` and `Σ_σ q^inv(⇑σ) = [n]_q!`, and the Summary lists the second as a headline ("Consequently `Σ_w q^inv(w) = [n]_q!`"). The first is `TauCeti.permCoxeterSystem_length_eq_card_inversion` (`TauCeti/GroupTheory/Perm/Coxeter.lean`) after `Finset.inversions_univ`: on a copy of the file, `card_inversions_eq_length` closes by `rw` with those two lemmas. The second closes by one `simp only` with `Finset.inversions_univ`, `TauCeti.permCoxeterSystem_length_eq_card_inversion`, `TauCeti.sum_pow_permCoxeterSystem_length` (`TauCeti/GroupTheory/Perm/Poincare.lean`) and `TauCeti.qFactorial_eq_prod_Icc` (`TauCeti/Algebra/Ring/QPochhammer/Basic.lean`), once `TauCeti.GroupTheory.Perm.Poincare` is imported. In 0.2 (line 166) the count of submultisets, `∏_(a ∈ M.toFinset) (Multiset.count a M + 1)`, is Mathlib's `Multiset.card_Iic` (`Mathlib/Data/Multiset/Interval.lean`), word for word.

Repair: in 1.2 replace the two bullets by a sentence that these are Tau Ceti's theorems (the Conventions already say so for the first) and remove `card_inversions_eq_length` and `sum_pow_card_inversions` from `Suggested.lean`; in the Summary say that the inversion generating function is Tau Ceti's and that the roadmap adds the inversion table and the major-index side; in 0.2 drop the submultiset count from "Prove" and list `Multiset.card_Iic` in the Mathlib contract (the `*Needs:*` line names `Multiset.powerset` instead).

## R03 (P2) — The generating function of periodic descent sets, a headline of the Summary, is statable at the pins and absent from `Suggested.lean`

The Summary's fourth headline (lines 33–35) is Stanley's (1.59), proved in 4.1. `Suggested.lean` has nothing of it, and its docstring names as given "in prose only" the binary-tree constructions and the multivariate product, not this identity, so a reader takes the file to cover every statable headline. It is statable with the file's own `betaDescent`; this elaborates when appended to the file:

```lean
theorem egf_betaDescent_periodic (A : Type*) [CommRing A] [Algebra ℚ A] {k : ℕ} (hk : 1 ≤ k) :
    PowerSeries.mk (fun m ↦ if k ∣ m then algebraMap ℚ A
        ((betaDescent m ((Finset.Icc 1 (m - 1)).filter (k ∣ ·)) : ℚ) / m.factorial) else 0) *
      PowerSeries.mk (fun m ↦ if k ∣ m then algebraMap ℚ A
        ((-1 : ℚ) ^ (m / k) / m.factorial) else 0) = (1 : PowerSeries A) := by
  sorry
```

State it (in this or a better form). The twelvefold way is in the same position in part: the Summary's headline is the whole table, the file states entries 9 and 12 of the nine the README owns, and entries 4–8, 10 and 11 are statable with the same orbit quotients; either state them or let the docstring say that two entries stand for the table.

## C01 — The reference for the cd-index of `S_n` is not the one Stanley's Notes give, and the hidden comment asking to check it can go

The References cite Ehrenborg and Readdy, *Coproducts and the cd-index*, for "the cd-index of the symmetric group", with an HTML comment marked UNVERIFIED. The Notes to Chapter 1 of EC1 (p. 107) say that `Φ_n` was first considered by Foata and Schützenberger (*Nombres d'Euler et permutations alternantes*), that Purtill identified it with the cd-index of the boolean algebra, and that the approach by min-max trees used in 4.2 "is due to G. Hetyei and E. Reiner", *Permutation trees and variation statistics*, European J. Combin. 19 (1998), 847–866. Ehrenborg–Readdy is not cited there for any of this. Replace the entry by Hetyei–Reiner (and Foata–Schützenberger if wanted) and delete the comment.

## C02 — Two section numbers of EC1 are off by one

The Source line of 4.2 (line 698) gives "EC1 §1.6.2 pp. 57–61": the pages are right, but min-max trees and the cd-index are §1.6.3; §1.6.2 is flip equivalence. The Source line of 4.1 (line 649) gives "§1.6.1 pp. 55–57" for material of which the flips and Proposition 1.6.2 are in §1.6.2. Write §§1.6.1–1.6.2 in 4.1 and §1.6.3 in 4.2.

## C03 — Three roadmaps named as owners exist nowhere

The scope section says that SieveMethodsAndRookTheory §1.4 "owns the determinant formulas for `β_n(S)`", that MatricesOverFiniteFields "owns Stanley's §1.10" and that PPartitionsAndBinomialPosets "owns" the flag h-vector identification, and the Downstream consumers name the last as a reader of §§1.1–1.2. None of the three is on main or in an open pull request, so a reader who follows the pointer (in one case to a section number) finds nothing. Say that these topics are outside this roadmap and planned, without a section number, and keep only RiffleShufflesAndFiniteFieldPolynomials and SymmetricFunctions as consumers.

## C04 — SymbolicMethodAndCombinatorialClasses §6.2 does not state the Catalan count for every pattern of length 3

The scope section (line 958) gives that roadmap "the Catalan count of each pattern of length 3 (6.2)". Its §6.2 proves the count for `231`, derives `132`, `213` and `312` by symmetry as a prose corollary, and has `123` and `321` only as numerical values in a Check. So the count of the `2 1 0`-avoiders in 3.3 is this roadmap's own statement and no duplicate; the scope sentence should say "of `231` and its symmetry class".

## C05 — Two statements of `Suggested.lean` hold by unfolding

`majorIndex_eq_sum_descentSubset` closes by `simp [majorIndex, descentSubset]` and `standardize_perm` by `simp [standardize]`, so neither asks an implementer for anything. If they are kept as checks that the definitions say what the Conventions say, mark them so in their docstrings; otherwise they can stay in the README alone.

## N01 — A Mathlib pull-request number in the Conventions

Line 105 names "Mathlib PR #43780"; the number dates the text. "A q-binomial coefficient proposed for Mathlib (`qBinomial`, with `qNat` and `qFactorial`)" says the same.

## N02 — `letI` in the statement of `card_orbits_surjective_both`

The action is installed by `letI := bothAction N X` inside the signature; an instance argument written out (`@MulAction.orbitRel.Quotient _ _ _ (bothAction N X)`) or a local instance before the theorem keeps the statement free of tactic-style binders.

## N03 — Two dependency lines

The Dependencies of Layer 3 list Layer 2, which no section of Layer 3 uses (3.1 needs §1.1, 3.2 needs §§1.1 and 1.4, 3.3 needs §§1.2–1.3). In 5.3 the second identity speaks of the Durfee square without citing PartitionFunctionAsymptotics §2.1, where it is defined.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 necessity for sums and products | ℤ, `X^j`; constant 1; `G 0 = −1`; zero ring | orders `j → ⊤`; order 0 not summable; product 0 multipliable; trivial ring: order ⊤ | true; Checks true | none |
| 0.2 compositions, submultisets | n = 4, k = 2; n = 0, k = 1; `{0,0,1}` | 3 = C(3,1); 0 against C(0,0) = 1; 6 = 3·2 | true | R02 (submultisets are Mathlib's) |
| 0.3 words of content, paths | `{0,0,1}`; v = (1,1); v = 0 | 3 words; 2 paths; 1 path | true | none |
| 1.1 descents, standardization, `B_M` | all words of 5 contents up to length 6; `1 1 0` | image of standardization = `{σ : Des(σ⁻¹) ⊆ B_M}` each time; `1 2 0`; reversal formula for n ≤ 5 | true | C05 |
| 1.2 code, inversion table | all of `S_n`, n ≤ 5; `2 0 1` | table `(1,1,0)`, code `(2,0,0)`; table injective, entries ≤ n−1−i, sum = inv = inv of inverse | true | R02 |
| 1.3 Rothe diagram | all of `S_n`, n ≤ 5; `0 2 1` | rows = code, columns = table, size = inv; `{(1,1)}` | true | none |
| 1.4 fundamental bijection, records | all of `S_n`, n ≤ 5; `1 3 0 2` | cycles = records of σ̂; n − des(σ̂) = wexc; `3 2 0 1`; record counts = c(n,k) incl. n = 0 | true | none |
| 2.1 α, β, Prop. 1.4.1 | all S ⊆ [n−1], n ≤ 5; n = 0 | α·∏ parts! = n!; α = ∏ C(s_(i+1), s_i); β_4 = 1,3,5,3,3,5,3,1; α_0(∅) = 1 | true | none |
| 2.2 excedances, Eulerian e.g.f. | n ≤ 5, all k; n = 0; t⁰..t² | exc = k count A(n,k) incl. n = 0; wexc = k+1 for n ≥ 1; coefficients 1, 1, (1+x)/2; Stanley's form derived | true | none |
| 2.3 Foata (README and Lean definition) | all of `S_n`, n ≤ 6; `683941725`; `2 0 3 1 4` | bijection; maj = inv∘φ; inverse descent sets equal; `364891725` (Stanley's value); `2 3 0 1 4`; three joint symmetries n ≤ 5 | true | none |
| 2.4 compatible functions | d ≤ 4, m ≤ 4; d = 0; n ≤ 3 series to q⁸ | count = multichoose(m − des, d), 0 for m ≤ des, 1 at d = 0; unique σ = sort; series·∏(1−qⁱ) = q^maj | true | none |
| 3.1 increasing binary trees | n ≤ 6 | bijection; child patterns as stated; left-child count = des; complete trees 1, 2, 16 | true | none |
| 3.2 increasing trees | n ≤ 6; n = 0 | bijection; root children = left-to-right minima; endpoints = descents and last; Lean counts = c(n,k), A(n,k) | true | none |
| 3.3 pattern avoidance | n ≤ 6 | `2 1 0`-avoiders ↔ Dyck words, 1,1,2,5,14,42,132; `0 2 1`-avoiders ⇔ Young-shaped diagram, code onto Λ_n; inv and size distributions equal | true | C04 |
| 4.1 (1.59), (1,2)-trees, flips | k = 1..4 to x⁸; n ≤ 7 | product = 1; β_6({3}) = 19; f = 1,1,2,5,16,61,272; recurrence n ≤ 5; classes = E_n, n ≤ 6 | true | R03, C02 |
| 4.2 min-max trees, cd-index | all of `S_n`, n ≤ 7 (commuting to n = 6) | shape kept, involutions, class size 2^ι, descent changes, θ(Φ_σ) = class sum, one alternating per class, E_n classes; Φ_3, Φ_4, Φ_5 as in EC1; ω statements; equality cases incl. n = 0, 1, 2 | true | C01, C02 |
| 5.1 q-multinomials, Prop. 1.7.1 | 7 contents incl. empty, `{0,0}`, every order of parts | `1+q+2q²+q³+q⁴`; `1+2q+3q²+3q³+2q⁴+q⁵`; order-independent; weak inversions give q on `0 0` | true | none |
| 5.2 partition counts | k ≤ 5, n ≤ 12; boxes ≤ 4×4; n ≤ 13 | both recurrences incl. n < k; box count = inversion count; Lean recurrence gives p(n) | true | none |
| 5.3 partition series | a = 1, 2, −3 to q¹³; `S_i = {1}`, `S_i = ∅` | three identities agree coefficientwise; degenerate products converge to 0 as stated | true | N03 |
| 6.1 twelvefold way | all n, x ≤ 4 incl. 0 | nine orbit counts equal the nine formulas; n = 3, x = 2: 4,0,2,4,0,3,2,0,1; S(n,n−2) for n ≤ 8 | true | R03, N02 |
| 6.2 finite differences | n², 2ⁿ truncated, C(n,2) | 2n+1, 2, 0; never 0; f(−1) = 1 | true | R01 |
| Lean: `exists_cdIndex_eq_sum_words`, `existsUnique_cdSubst_eq_abIndex` | n = 0, 1 | ab-index 1, Φ = 1, one alternating permutation, one word | true | none |
| Lean: `alphaDescent_mul_prod_factorial` | composition of 0; `(1,2,1)` | set ∅, 1·1 = 0!; set {1,3}, 12·2 = 24 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ClassicalArithmeticCompletion §§2.4, 2.18, 2.29 | on main | yes | verified: unshifted `A(n,q)` with `A(0,0) = 1`; alternating = descents at even 0-based positions |
| Conventions | ArithmeticStatisticsPartIV §3.2 | on main | yes | exists; the recursion quoted is `TauCeti.gaussianBinomial_succ_succ` at the pin |
| 2.1 | SymbolicMethodAndCombinatorialClasses §1.1 | on main | yes | verified: subset inversion over an additive group |
| 2.2 | ClassicalArithmeticCompletion §2.39 | on main | yes | verified: (d) is Worpitzky's identity, (b) the symmetry |
| 2.4 | SymmetricFunctions §5.2 | on main | yes | exists (P-partitions); prose pointer only |
| 3.1 | ClassicalArithmeticCompletion §§2.4, 2.29 | on main | yes | verified |
| 3.3 | SymbolicMethodAndCombinatorialClasses §6.2 | on main | yes | verified: definition identical to the copy; see C04 |
| 4.1 | ClassicalArithmeticCompletion §§2.4, 2.29, 2.30 | on main | yes | verified: `sec + tan` over every ℚ-algebra |
| 4.2 | EulerianPosetsAndCdIndex §3.2 | on main | yes | verified: injectivity of `c ↦ a + b`, `d ↦ ab + ba`; 3.1 has `B_3`, `B_4` |
| 4.2 | ClassicalArithmeticCompletion §§2.4, 2.29 | on main | yes | verified |
| 6.1 | ExponentialFormulaAndLabelledStructures §2.1 | on main and at this head | yes | verified: partitions of a finite set into k blocks |
| 6.1 | StirlingLahAndBellNumbers §3.2 | on main | yes | exists (surjections, entry 3); not consumed |
| 6.2 | SymbolicMethodAndCombinatorialClasses §2.3 | on main | yes | verified: the criterion for `f : ℕ → K` |

- Source locators: 19 Source lines read against EC1 (author's version of 15 July 2011, whose printed page numbers equal the page positions): every proposition, theorem, corollary, lemma and equation number and every page range is where the README says, except the two section numbers of C02; the README's one flagged citation was checked against the Notes, p. 107 (C01).
- Library declarations opened at the pins: `Finset.inversions`, `Finset.inversions_univ` (`TauCeti/Data/Finset/Inversions.lean`), `Equiv.Perm.descentCount`, `TauCeti.eulerianNumber`, `TauCeti.add_one_pow_eq_sum_eulerianNumber_mul_choose` (`TauCeti/Combinatorics/Enumerative/Eulerian.lean`), `TauCeti.permCoxeterSystem_length_eq_card_inversion`, `TauCeti.sum_pow_permCoxeterSystem_length`, `TauCeti.qFactorial`, `TauCeti.qFactorial_eq_prod_Icc`, `TauCeti.qPochhammer`, `TauCeti.gaussianBinomial_succ_succ`, `TauCeti.gaussianBinomial_eq_sum_powersetCard`, `Nat.Partition.partCountGenFun`, `Nat.Partition.distinctPartGenFun`, `TauCeti.orbitCount`, Mathlib `Multiset.card_Iic`, `Multiset.countPerms`, `fwdDiff_choose`. No Lehmer code, major index, excedance, Foata map, Rothe diagram or q-multinomial at either pin.
- Cross-roadmap citations resolved: 13 rows above; all cited roadmaps are on main. Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no change outside the three folders of the pull request.
- Elaboration: `Suggested.lean` elaborates with 42 `sorry` warnings and nothing else; its two `variable` blocks (`α`, `n` for words; `N`, `X` for the twelvefold way) occur in the type of every declaration under them, so no hypothesis is lost, and each of the 69 declarations was read beside its README statement. One-tactic probe on a copy: 7 statements tried, 3 close (R02, C05), `alphaDescent_eq_sum_betaDescent`, `qMultinomial_one`, `card_descentSet_perm` do not.
- Automatic checks: the pull-request number (N01) and the `letI` (N02) are real and are format notes.
- Downstream use: descent set and standardization of words for RiffleShufflesAndFiniteFieldPolynomials §1.1 (Downstream consumers), 3 clauses: word `Fin n → α` over a linear order → Conventions; `descentSet` → §1.1 and `Suggested.lean`; `standardize` as inverse stable sort → §1.1, Mathlib `Tuple.sort`. That roadmap's copy at this head is identical.
- Downstream use: Theorem 1.6.3 (Summary, third headline), 5 clauses: ab-index → `uWord`, `abIndex`, §4.2; substitution → `cdSubst`; uniqueness → EulerianPosetsAndCdIndex §3.2; existence → min-max trees of §4.2 (prose); `E_n` → ClassicalArithmeticCompletion §§2.4, 2.29, in Lean the count of alternating permutations.
- Downstream use: Proposition 1.7.1 (Summary, fifth headline), 3 clauses: words of content M → §0.3 `wordsOfContent`; inversions → Tau Ceti `Finset.inversions`; q-multinomial → §5.1 on Tau Ceti `gaussianBinomial`. Written and elaborated in the file.

Overlap check: read RiffleShufflesAndFiniteFieldPolynomials, StirlingLahAndBellNumbers, EulerianPosetsAndCdIndex, SymbolicMethodAndCombinatorialClasses, EulerAndNorlundPolynomials, and SymmetricFunctions and PartitionFunctionAsymptotics besides; the descent set and standardization of words: owner PermutationStatistics §1.1 at this head, RiffleShufflesAndFiniteFieldPolynomials §1.1 (which defines them on main) cites it in the same pull request; permutations by cycles: StirlingLahAndBellNumbers §3.1, not restated; cd-index uniqueness: EulerianPosetsAndCdIndex §3.2, cited; nothing else shared.

Source independence: 13 passages compared with 1 source (EC1), none shared in wording; largest share EC1, 19 of 19 Source lines; contents compared with EC1 Chapter 1: six of seven layers follow §§1.1–1.9 in order (R01).

Research link: §2.3 is Foata's bijection (Foata 1968; Foata–Schützenberger 1978 for the joint symmetry) and §4.2 the cd-index of `S_n` by min-max trees (Hetyei–Reiner 1998), the boolean case of the cd-index of Eulerian posets (Bayer–Klapper, Stanley) that EulerianPosetsAndCdIndex plans; rests on EC1's Notes, pp. 106–107, and the README.

## Not verifiable

- Foata, *On the Netto inversion number of a sequence* (1968): the publisher's page refuses the fetch; the README cites it without a locator.
- Ehrenborg–Readdy (1998) and Hetyei–Reiner (1998): not fetched; C01 rests on EC1's Notes, p. 107.
- The page numbers of the printed second edition of EC1: only the author's version of 15 July 2011 was read, which is the version the README says its pages refer to.
- Ownership against the board's packages: none is listed for this subject.

Automatic checks set aside as false positives: the report that the code-font names `Equiv.Perm.ContainsPattern` and `Finset.sum_subset_eq_iff` occur nowhere; both are declared in SymbolicMethodAndCombinatorialClasses' `Suggested.lean`, which is where the README places them.

## Source issues

- **Misprint** in EC1 at §1.6.3, the paragraph after Theorem 1.6.3, p. 61: the source says the Fibonacci number `F_n` of distinct terms of `Φ_n` is the number of cd-monomials of degree n; it should be degree n − 1 (`Φ_3 = c² + d` has degree 2 and `F_3 = 2` terms); affects nothing.

## For the human reviewers

- Scope: the roadmap is the unowned part of one textbook chapter (EC1, Chapter 1), and the description announces a series over EC1 Chapters 1–4 and EC2 Chapters 5–7; every locator is into that book (`TauCetiRoadmap/PermutationStatistics/README.md`, lines 8 and 1079).
- Licence: `rotheDiagram` in `Suggested.lean` agrees in name, binders and body with `EnumerativeCombinatorics/Permutation/RotheDiagram.lean` of AxiomMath/EnumerativeCombinatorics at 21382f1 (Apache-2.0, header "Copyright (c) 2026 Colin Defant"); `card_rotheDiagram` and `inversionTable` share names. The README credits the repository.
- Licence: EC1 was read in the copy on its author's page; the README's page numbers are those of that copy, not of the printed edition.
