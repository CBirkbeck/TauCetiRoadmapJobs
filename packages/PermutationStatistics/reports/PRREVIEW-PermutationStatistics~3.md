# Review of PermutationStatistics (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** Needs changes: the folder is line for line the one the previous review read, so its three findings stand, and each was checked again at this head. The scope and layer order are still those of Chapter 1 of *Enumerative Combinatorics* with that book as the only located source (R01), three targets are still theorems of the pinned libraries (R02), and the generating function of periodic descent sets is still statable and absent from `Suggested.lean` (R03); no stated result is false. Four small corrections and four format notes remain, none blocking; one earlier correction is settled by the roadmaps this pull request now adds. The humans who approve have a scope question and two licence facts to read.

## R01 (P2) — The scope and the layer order are those of Chapter 1 of Stanley's book, which is also the only source with a locator

A roadmap's organisation has to come from what its targets need, and it may not define itself as a source's chapter. The Summary still says the roadmap builds "the classical enumerative theory of the first chapter of Stanley's *Enumerative Combinatorics*, except its finite-field section" (line 8), the scope section owns "the partition generating functions of Stanley's §1.8 not listed below" and excludes "the book's exercises", and every `*Source:*` line cites EC1 alone (Foata 1968 and Ehrenborg–Readdy stand in the References without a locator and are cited by no section).

Set beside the book's contents (EC1, Chapter 1, §§1.1–1.9) the pairs are: Layer 0 ↔ §§1.1–1.2; Layer 2 ↔ §1.4; Layer 3 ↔ §1.5; Layer 4 ↔ §1.6; Layer 5 ↔ §§1.7–1.8; Layer 6 ↔ §1.9, in the same order; inside them 2.1–2.4 run in the order of §1.4, 4.1–4.2 in the order of §§1.6.1–1.6.3, 5.1–5.3 in the order of §§1.7–1.8, 6.1–6.2 in the order of §1.9. Only Layer 1 is the roadmap's own grouping. The `*Needs:*` lines force Layer 1 before Layer 2, 2.1 and Layer 3 before Layer 4, and 5.2 before 6.1; they do not force the rest: 5.1 needs only §0.3 and §1.2, yet stands after Layer 4. Three items are needed by no target and by no consumer: 0.1 (convergence of sums and products of power series), the count of solutions of `x_0 + ⋯ + x_(k−1) ≤ n` in 0.2, and 6.2 (finite differences on ℤ). The roadmaps this pull request now adds confirm it: SieveMethodsAndRookTheory, MatricesOverFiniteFields, PPartitionsAndBinomialPosets and TableauCombinatorics cite §§1.1, 1.2, 2.1 and 5.1 here and nothing of 0.1, the `≤ n` count or 6.2.

The smallest reorganisation that makes the plan the roadmap's own: (a) state the scope by its objects and delete the three sentences that define it by the book; (b) give 0.1, the `≤ n` count and 6.2 a consumer in a `*Needs:*` line, or move each to the roadmap whose subject it is (the criterion of 6.2 extends SymbolicMethodAndCombinatorialClasses §2.3 from ℕ to ℤ and would be an added section at the end of that layer); (c) place 5.1 with the inversion material it generalises (it is 1.2 for multiset words, and it is what the four consumers above read together with 1.1, 1.2 and 2.1), so that Layer 5 is partitions only, and say in one sentence why partitions and orbit counts belong in a roadmap of permutation statistics, or split them off; (d) support the main results from further sources. Two that the previous review read: D. Foata and M.-P. Schützenberger, *Théorie géométrique des polynômes eulériens* (Lecture Notes in Math. 138, 1970; arXiv:math/0508232), Chapitre I §3, Définition 1.8 and Lemme 1.9, p. 7, for the fundamental bijection of 1.4 and its records, and Chapitre IV §1, Théorème 4.1, p. 32, for the exponential generating function of 2.2; R. P. Stanley, *A survey of alternating permutations* (arXiv:0912.4240), Theorem 3.2 for the flip classes of 4.1 and §6, Theorem 6.1, for the cd-index of `S_n` by min-max trees (4.2).

## R02 (P2) — Three targets are theorems of the pinned libraries, and one of them is a headline of the Summary

A new roadmap cites what the pins prove; a target that restates it asks an implementer for nothing and makes the Summary claim as its own a result the library has.

In 1.2 (lines 270–271) the README asks to prove `inv(⇑σ) = (TauCeti.permCoxeterSystem n).length σ` and `Σ_σ q^inv(⇑σ) = [n]_q!`, and the Summary lists the second as a headline. Checked again at this head, on a copy of the file: `card_inversions_eq_length` closes by `rw [Finset.inversions_univ, TauCeti.permCoxeterSystem_length_eq_card_inversion]` (`TauCeti/Data/Finset/Inversions.lean`, `TauCeti/GroupTheory/Perm/Coxeter.lean`), and `sum_pow_card_inversions` closes by one `simp only` with those two lemmas, `TauCeti.sum_pow_permCoxeterSystem_length` (`TauCeti/GroupTheory/Perm/Poincare.lean`) and `TauCeti.qFactorial_eq_prod_Icc` (`TauCeti/Algebra/Ring/QPochhammer/Basic.lean`), once `TauCeti.GroupTheory.Perm.Poincare` is imported. In 0.2 (line 166) the count of submultisets, `∏_(a ∈ M.toFinset) (Multiset.count a M + 1)`, is Mathlib's `Multiset.card_Iic` (`Mathlib/Data/Multiset/Interval.lean`), word for word.

Repair: in 1.2 replace the two bullets by a sentence that these are Tau Ceti's theorems (the Conventions already say so for the first) and remove `card_inversions_eq_length` and `sum_pow_card_inversions` from `Suggested.lean`; in the Summary say that the inversion generating function is Tau Ceti's and that the roadmap adds the inversion table and the major-index side; in 0.2 drop the submultiset count from "Prove" and list `Multiset.card_Iic` in the Mathlib contract. The roadmaps of this pull request that cite §1.2 use inversions and `inv(w⁻¹) = inv(w)`, which stay.

## R03 (P2) — The generating function of periodic descent sets, a headline of the Summary, is statable at the pins and absent from `Suggested.lean`

The Summary's fourth headline (lines 33–35) is Stanley's (1.59), proved in 4.1. `Suggested.lean` has nothing of it, and its docstring names as given "in prose only" the binary-tree constructions and the multivariate product, not this identity, so a reader takes the file to cover every statable headline. It is statable with the file's own `betaDescent`; this elaborates when appended to the file at this head:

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

The References (lines 1087–1089) cite Ehrenborg and Readdy, *Coproducts and the cd-index*, for "the cd-index of the symmetric group", with an HTML comment marked UNVERIFIED. The Notes to Chapter 1 of EC1 (p. 107) attribute the min-max tree approach of 4.2 to G. Hetyei and E. Reiner, *Permutation trees and variation statistics*, European J. Combin. 19 (1998), 847–866, and `Φ_n` to Foata and Schützenberger; Ehrenborg–Readdy is not cited there for any of this. Replace the entry by Hetyei–Reiner and delete the comment.

## C02 — Two section numbers of EC1 are off by one

The Source line of 4.2 (line 698) gives "EC1 §1.6.2 pp. 57–61": the pages are right, but min-max trees and the cd-index are §1.6.3; §1.6.2 is flip equivalence. The Source line of 4.1 (line 649) gives "§1.6.1 pp. 55–57" for material of which the flips and Proposition 1.6.2 are in §1.6.2. Write §§1.6.1–1.6.2 in 4.1 and §1.6.3 in 4.2.

## C03 — SymbolicMethodAndCombinatorialClasses §6.2 does not state the Catalan count for every pattern of length 3

The scope section gives that roadmap "the Catalan count of each pattern of length 3 (6.2)". Its §6.2 proves the count for `231`, derives `132`, `213` and `312` by symmetry as a prose corollary, and has `123` and `321` only as numerical values in a Check (this pull request's change to that roadmap touches §2.1 only). So the count of the `2 1 0`-avoiders in 3.3 is this roadmap's own statement and no duplicate; the scope sentence should say "of `231` and its symmetry class".

## C04 — Two statements of `Suggested.lean` hold by unfolding

`majorIndex_eq_sum_descentSubset` closes by `simp [majorIndex, descentSubset]` and `standardize_perm` by `simp [standardize]` (both run again at this head), so neither asks an implementer for anything. If they are kept as checks that the definitions say what the Conventions say, mark them so in their docstrings; otherwise they can stay in the README alone.

## N01 — A Mathlib pull-request number in the Conventions

Line 105 names "Mathlib PR #43780"; the number dates the text. "A q-binomial coefficient proposed for Mathlib (`qBinomial`, with `qNat` and `qFactorial`)" says the same.

## N02 — `letI` in the statement of `card_orbits_surjective_both`

The action is installed by `letI := bothAction N X` inside the signature; an instance argument written out (`@MulAction.orbitRel.Quotient _ _ _ (bothAction N X)`) or a local instance before the theorem keeps the statement free of tactic-style binders.

## N03 — Two dependency lines

The Dependencies of Layer 3 list Layer 2, which no section of Layer 3 uses. In 5.3 the second identity speaks of the Durfee square without citing PartitionFunctionAsymptotics §2.1, where it is defined.

## N04 — Two consumers added by this pull request are not in the list of downstream consumers

TableauCombinatorics §§5.1 and 5.3 take descents and the major index of words from §1.1, and MatricesOverFiniteFields §1.3 takes the q-multinomial coefficient from §5.1; the Downstream consumers name neither as a reader (MatricesOverFiniteFields appears only as the owner of Stanley's §1.10). One line each would complete the list.

## Previous findings

- R01 — not repaired: line 8 still reads "the classical enumerative theory of the first chapter of Stanley's *Enumerative Combinatorics*, except its finite-field section"; layers, Source lines and References unchanged.
- R02 — not repaired: lines 270–271 still ask to prove `inv(⇑σ) = (TauCeti.permCoxeterSystem n).length σ` and `Σ q^inv = [n]_q!`; line 166 the submultiset count; both Lean declarations still present.
- R03 — not repaired: `Suggested.lean` has no statement of (1.59), and its docstring does not name it among what is "given in prose only".
- Earlier small correction on three roadmaps named as owners that existed nowhere — settled without a change here: SieveMethodsAndRookTheory §1.4, MatricesOverFiniteFields and PPartitionsAndBinomialPosets §1.3 and Layer 2 are added by this pull request and state what the scope section says.
- The other earlier small corrections (C01, C02, and the two now numbered C03, C04) and format notes N01–N03 — unchanged text, written again above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 `Σ q^inv = [n]_q!` and inversions = Coxeter length | n = 0, 2, 3 | 1 = 1; `1 + q`; `1 + 2q + 2q² + q³ = (1+q)(1+q+q²)`; both close from pinned lemmas on a copy | true, library's | R02 |
| 0.2 submultiset count | `{0,0,1}`; empty multiset | 3·2 = 6 submultisets; empty product 1 = one submultiset; `Multiset.card_Iic` elaborates as the statement | true, Mathlib's | R02 |
| 4.1 (1.59), Lean form of R03 | k = 1; k = 2 to x⁴; m = 0; m = k | `e^x · e^(−x) = 1`; x²: 1/2 − 1/2; x⁴: 5/24 − 1/4 + 1/24 = 0 with β_4({2}) = 5; filter empty, β = 1 | true; elaborates | R03 |
| 1.1 `majorIndex_eq_sum_descentSubset`, `standardize_perm` | word `1 0`; identity | descent at 0, subset {1}, maj = 1; sort of identity is identity; both close by `simp` | true by unfolding | C04 |
| 2.1 `α_n`, `β_n` as SieveMethodsAndRookTheory §1.4 uses them | n = 3, S = {1} | α = 3 = C(1,0)·C(3,1); β({1}) = 2 (213, 312), β(∅) = 1, sum 3 | true | none |

The rows of the previous review, of `ee30c80`, stand for every other statement: the folder is unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | SieveMethodsAndRookTheory §1.4 | at this head | yes | (2.16), (2.17), (2.20), (2.21) stated there; unimodal sequences in its Layer 4 |
| Scope and ownership | MatricesOverFiniteFields | at this head | yes | subspaces, flags, matrices over finite fields (Layers 1–3) |
| Scope and ownership, Downstream consumers | PPartitionsAndBinomialPosets | at this head | yes | §1.3 has `β(S) = β_n(S)` for the boolean algebra (EC1 Cor. 3.13.2); Layer 2 the P-partition theory |
| 4.2 | EulerianPosetsAndCdIndex §3.2 | at this head | yes | heading unchanged by this pull request's revision (new §§1.2, 2.5–2.6, 3.5) |
| 6.1, scope | ExponentialFormulaAndLabelledStructures §§2.1, 2.4 | at this head | yes | §2.4 (permutations weighted by cycles) is added by this pull request |
| 2.1, 3.3, 6.2 | SymbolicMethodAndCombinatorialClasses §§1.1, 6.2, 2.3 | at this head | yes | this pull request changes §2.1 there only; see C03 |

- Change since the previous review: 0 lines in the folder; the pins are unchanged; outside it the pull request now touches 22 further roadmap folders, all its own, and no other file.
- Library declarations opened again at the pins: `Finset.inversions_univ`, `TauCeti.permCoxeterSystem_length_eq_card_inversion`, `TauCeti.sum_pow_permCoxeterSystem_length`, `TauCeti.qFactorial_eq_prod_Icc`, Mathlib `Multiset.card_Iic`.
- Elaboration: `Suggested.lean` elaborates with 42 `sorry` warnings and nothing else. On a copy with four of them replaced by the one-tactic proofs of R02 and C04, the statement of R03 and `Multiset.card_Iic` appended: 39 `sorry` warnings, no error.
- Cross-roadmap citations resolved: the six rows above; citations of this roadmap from the pull request's other folders (§§1.1, 1.2, 2.1, 5.1) all name sections that exist.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: the pull-request number in the README (N01) and the `letI` in a signature (N02) are real and are format notes; the bare `import Mathlib` is noted and not raised.
- Source locators: none re-read; no passage changed, and the previous review read every Source line against EC1.
- The pull request's title and description against this head: the row for PermutationStatistics (EC1 §§1.1–1.9 and its list of layers) and the sentence on RiffleShufflesAndFiniteFieldPolynomials agree with the folder; nothing to correct for this folder.

Overlap check: read RiffleShufflesAndFiniteFieldPolynomials, StirlingLahAndBellNumbers, EulerianPosetsAndCdIndex, SymbolicMethodAndCombinatorialClasses, EulerAndNorlundPolynomials, and this pull request's SieveMethodsAndRookTheory, MatricesOverFiniteFields, PPartitionsAndBinomialPosets and TableauCombinatorics; descent set and standardization of words: owner PermutationStatistics §1.1, cited by the others; q-multinomial coefficients: owner PermutationStatistics §5.1, cited; determinant formulas for `β_n(S)`: SieveMethodsAndRookTheory §1.4; cd-index uniqueness: EulerianPosetsAndCdIndex §3.2, cited; nothing else shared.

Source independence: changed passages only: none changed, so no passage was compared anew; as in the previous review, 13 passages compared with 1 source (EC1), none shared in wording; largest share EC1, every Source line; contents compared with EC1 Chapter 1: six of seven layers follow §§1.1–1.9 in order (R01).

Research link: §2.3 is Foata's bijection (Foata 1968; Foata–Schützenberger 1978 for the joint symmetry) and §4.2 the cd-index of `S_n` by min-max trees (Hetyei–Reiner 1998), the boolean case of the cd-index of Eulerian posets (Bayer–Klapper, Stanley) that EulerianPosetsAndCdIndex plans; rests on EC1's Notes, pp. 106–107, and the README.

## Not verifiable

- Foata, *On the Netto inversion number of a sequence* (1968): not readable from a legal place in the previous review; the README cites it without a locator.
- Ehrenborg–Readdy (1998) and Hetyei–Reiner (1998): not fetched; C01 rests on EC1's Notes, p. 107.
- The page numbers of the printed second edition of EC1: only the author's version of 15 July 2011 was read, which is the version the README says its pages refer to.
- Ownership against the board's packages: none is listed for this subject.

Automatic checks set aside as false positives: the report that the code-font names `Equiv.Perm.ContainsPattern` and `Finset.sum_subset_eq_iff` occur nowhere; both are declared in SymbolicMethodAndCombinatorialClasses' `Suggested.lean`, which is where the README places them.

## Source issues

- **Misprint** in EC1 at §1.6.3, the paragraph after Theorem 1.6.3, p. 61: the source says the Fibonacci number `F_n` of distinct terms of `Φ_n` is the number of cd-monomials of degree n; it should be degree n − 1 (`Φ_3 = c² + d` has degree 2 and `F_3 = 2` terms); affects nothing.

## For the human reviewers

- Scope: the roadmap is the unowned part of one textbook chapter (EC1, Chapter 1); the description announces ten roadmaps over EC1 Chapters 1–4 and EC2 Chapters 5–7 and says the maintainer suggested the topic; every locator is into that book (`TauCetiRoadmap/PermutationStatistics/README.md`, line 8 and the References).
- Licence: `rotheDiagram` in `Suggested.lean` agrees in name, binders and body with `EnumerativeCombinatorics/Permutation/RotheDiagram.lean` of AxiomMath/EnumerativeCombinatorics at 21382f1 (Apache-2.0, header "Copyright (c) 2026 Colin Defant"); `card_rotheDiagram` and `inversionTable` share names. The README credits the repository.
- Licence: EC1 was read in the copy on its author's page; the README's page numbers are those of that copy, not of the printed edition.
