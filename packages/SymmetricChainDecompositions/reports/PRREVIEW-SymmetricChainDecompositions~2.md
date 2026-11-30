# Review of SymmetricChainDecompositions (pull request #3316 at a1b4636)

**Verdict:** accepted

**Summary.** Accepted: no finding. The four findings of the previous review are repaired, every stated theorem, Check and worked example was recomputed and is true, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections (the relation to the divisor antichain bound of *Arithmetic dynamics, Part II* on main is not stated; one clause of the scope list overstates what is used) and three format notes, none blocking. None of the four cited texts could be read from a legal place, so the locators and the wording were not compared with any source; that is left to the human reviewers.

## C01 — Section 3.2 generalises a headline that *Arithmetic dynamics, Part II* already has on main, and the README does not say so

A reader of the two roadmaps finds the same bound twice and cannot tell which is the general statement. On main, `TauCetiRoadmap/ArithmeticDynamicsPartII/README.md` §5.10 "Divisor antichain bounds" (line 651) bounds the set `M_x(n)` of divisors of `n` that are at most `x` and maximal for divisibility by the number of divisors `d` with `Ω(d) = ⌊Ω(n)/2⌋`; its `Suggested.lean` states this as the first half of `central_rank_bound` (line 214), with the count named `divisorRank` (line 198, the same filter as the right-hand side of 3.2), and its proof route (line 659) builds a symmetric chain decomposition of the product of exponent chains. `M_x(n)` is an antichain of divisors, so that bound is the instance `s = M_x(n)` of 3.2, and the rank symmetry of its §5.9 is 1.3 for divisors.

The statements differ (one antichain there, every antichain here), so nothing has to be removed. A sentence in *Place in Tau Ceti* or in *Scope and ownership* would do: 3.2 is the statement for an arbitrary antichain of divisors; *Arithmetic dynamics, Part II*, §5.10 states the case of the maximal divisors below a cutoff, with the same middle-level count (its §5.9), and keeps that statement.

## C02 — The scope list says that the Lubell–Yamamoto–Meshalkin inequality and the Kruskal–Katona theorem "are used here", and neither is

The first item under *Outside this roadmap* (line 190) reads "which are in Mathlib and are used here". No layer and no line of the supplier contracts uses the LYM inequality or Kruskal–Katona, and `IsAntichain.sperner` is recovered in 2.5 (as the contracts say), not used. "which are in Mathlib; Sperner's theorem is recovered in 2.5" would be exact.

## N01 — Three of the four keyed references are cited without a place in the paper

[dBTK51], [GK76] and [Han66] are cited at 1.4, 2.3, 2.4, 3.2, 4.2 and 4.3 by key alone; a theorem number or a page (the complement property and the three-values step in [Han66], the strong Sperner statement in [GK76]) would let a reader check each claim.

## N02 — The formal-conjectures file is cited without a commit

The comparison in the Conventions (line 41) is with a file that changes; naming the commit read would fix what "the definitions of `M n`" refers to.

## N03 — The Check of 2.5 uses `n` without saying that it is `Fintype.card α`

One clause would do ("with `n = Fintype.card α`").

## Verified sound

Earlier findings, against this head:

- R01 (the two statements of 1.2 did not elaborate): repaired. Lines 40 and 46 read `#{x : α | grade ℕ x = R / 2}`; the file elaborates.
- R02 (false claim about the opposite hook orientation): repaired. 2.2 now says "The orientation is fixed as stated … so that 2.3 defines one decomposition"; the Check of 4.2 carries the hand-built decomposition of `Finset (Fin 4)`, recomputed below.
- R03 (admitted proofs in an instance and a definition): repaired. `instGradeOrderPiFin` proves both laws (lines 79–94); the indicator isomorphism is no longer in the Lean file and stays as target 2.5.
- R04 (edit of the top-level README): repaired. The change outside the roadmap folder is empty.
- C01–C06, N01–N04: repaired, except that C04 is repaired in part (citations at each claim; page or theorem locators only for [St13], see N01).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 definition and Check | `Finset (Fin 2)`, both partitions; empty `α`; one point of grade 5, `R = 10` | `0+2 = 2`, `1+1 = 2`; second partition `0+1 = 1`; empty: vacuous, 0 parts; `5+5 = 10` | true | none |
| 1.1 API (grade ≤ R, one middle element per part) | part from grade `r` to `R − r` | `2r ≤ R` gives `r ≤ ⌊R/2⌋ ≤ R − r`; top grade `R − r ≤ R` | true | none |
| 1.2 Sperner, number of parts | products `()`, `(0)`, `(2,2)`, `(1,2)`, `(3,1,2)`, `(2,0,3,1)`, `(1,1,1,1,1)`, `(4,3,2)` | parts 1, 1, 3, 2, 6, 6, 10, 11; middle levels 1, 1, 3, 2, 6, 6, 10, 11 | true | none |
| 1.3 symmetry, unimodality | `(4,3,2)`; `k > R` | levels `1,3,6,9,11,11,9,6,3,1`; for `k > R` level `k` empty, level `0` not: `k ≤ R` needed | true | none |
| 1.4 strong Sperner | `(2,2)`, `(1,1,1)`, `(3,1)`, `(2,1,1)`, `k = 0..R+3`, largest family by exhaustion | `(2,2)`: 0,3,5,7,8,9,9,9 against bound 0,3,5,7,8,9,10,11; `(2,1,1)`: 0,4,7,10,11,12,12,12 against 0,4,7,10,11,12,13,14 | true; equality for `k ≤ R+1` | none |
| 1.4 proof outline | `(4,3,2)`, `j = 1..10` | parts with ≥ `j` elements `11,11,9,9,6,6,3,3,1,1`; levels `(R+1−j)/2`: the same | true | none |
| 1.4 Check | `Finset (Fin 1)`, `k = 1, 2` | bound `1`, `1+1 = 2` | true | none |
| 2.1 grading instance | `Fin 2 → Fin 2`; exponent vectors over `m.primeFactors` | both resolve; grade is the sum by `rfl` | sound | none |
| 2.2 hooks and Check | `m = 2, k = 1`; `m = 1, k = 2`; general element `(c_i, h)` | `4 + 2 = 6` both; `(c_i,h)` lies in `H_h` if `i ≤ m−h`, else in `H_{m−i}` only; ends sum to `2g₀+m+k` | true | none |
| 2.3 construction and Check | `t = (2,2)` and the eight products above | parts `{00,10,20,21,22}`, `{01,11,12}`, `{02}` as stated; all eight are symmetric chain decompositions | true | none |
| 2.4 headline (products of chains) | as 1.2 and 1.4 | antichain bound equals the middle level in every case | true | none |
| 2.5 Check | `IsAntichain.sperner` at `Combinatorics/SetFamily/LYM.lean` 235 | bound `C(card α, card α / 2)`, relation `⊆` | true | N03 |
| 3.2 headline (divisors) and Check | `m = 1, 12, 30, 36, 64, 0`, largest antichain by exhaustion | 1, 2, 3, 3, 1 against level sizes 1, 2, 3, 3, 1; `m = 0`: `0 ≤ 0`; `{2,3}`, `{4,6}` antichains | true | C01 |
| 4.1 definition and Check | antichains counted for `n = 0..4` | 2, 3, 6, 20, 168 | true | none |
| 4.2 complement property | Boolean decomposition, `n = 0..8` | parts 1,1,2,3,6,10,20,35,70; triples 0,0,1,2,6,12,29,58,130; failures 0 | true | none |
| 4.2 Check (negative control) | the six stated parts in `Finset (Fin 4)` | 16 distinct sets, sizes 5,3,3,3,1,1, symmetric about 4; only `a ⊂ ab ⊂ abc` fails (`ac` in a part of 1, not 3) | true | none |
| 4.2 proof outline | triple inside the shorter new part | image has the rank of `c_{i+1}`, `i+1 ≤ m−2`, below the top of its part, so it stays in the shorter hook | true | none |
| 4.3 Hansel bounds | `n = 0..4` | `2≤2≤3`, `2≤3≤3`, `4≤6≤9`, `8≤20≤27`, `64≤168≤729` | true | none |
| Scope, first item | supplier contracts and layers searched for LYM, Kruskal–Katona | no use; Sperner recovered only | overstated | C02 |

- Source locators checked against the text: 0 of 2 ([St13, Proposition 4.4] and [St13, Exercise 4.6]); no cited text was readable from a legal place.
- Library declarations opened at the pin: 15, all present with the stated content (`Finset.grade_eq` `Data/Finset/Grade.lean` 172 and the `GradeMinOrder ℕ (Finset α)` instance at 166; `Pi.covBy_iff` `Order/Cover.lean`; `Fin.covBy_iff`; `Nat.covBy_iff_add_one_eq` `Order/SuccPred/Nat.lean` 71; `IsAntichain.sperner` `Combinatorics/SetFamily/LYM.lean` 235; `Finset.card_le_card_of_injOn` `Data/Finset/Card.lean` 430; `Nat.factorization_le_iff_dvd` `Data/Nat/Factorization/Defs.lean` 162; `Nat.Coprime.divisors_mul` `Data/Finset/NatDivisors.lean` 68; `cardFactors_mul` and `cardFactors_apply_prime_pow` `NumberTheory/ArithmeticFunction/Misc.lean` 294, 319; the `Ω` notation there at 266; `Finset.kruskal_katona`; the LYM inequality). Mathlib has no `GradeOrder` on a product, no symmetric chain decomposition and no Dedekind number; Tau Ceti has none of the three.
- Cross-roadmap citations resolved: 1 (*The linear algebra method in combinatorics*, on main; it states no Sperner-type result). Roadmaps searched by object (symmetric chains, Sperner bounds, antichains of divisors, Dedekind numbers): main and the open heads; one hit, C01.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line. The roadmap consumes Mathlib only.
- Elaboration: the head elaborates; 12 `sorry` warnings and no other message. Elaborated types compared with the README statements for all 16 declarations: same generality, no lost binder.
- One-tactic probe (`rfl`, `simp`, `simp` with the two definitions unfolded, `exact?`) on the 12 admitted theorems: none closes. `grade_pi_eq_sum` holds by `rfl` and its docstring says it is a sanity check.
- Headline theorems (products of chains: 2.3 and 2.4; divisors: 3.2; Hansel: both bounds of 4.3) are all stated in `Suggested.lean`; the explicit decomposition of 2.3 is a README target and the Lean file states existence.
- Overlap check: read PeckOrdersAndGaussianUnimodality (open), TopologicalCombinatorics and QuiverRepresentationsPartII (main), and ArithmeticDynamicsPartII (main, found by object). Symmetric chain decompositions and the Sperner properties of products of chains: this roadmap (the Peck roadmap says so in its scope and owns the linear-algebraic criteria and the definition of a Peck order). The antichain bound for all antichains of divisors: this roadmap; the bound for maximal divisors below a cutoff: ArithmeticDynamicsPartII §5.10 (C01). Nothing shared with the other two.

Source independence: 0 passages compared with 0 sources (no cited text could be read legally); largest share St13, 2 of 2 page or theorem locators; contents of St13, Chapter 4, not read, arrangement not compared.

Research link: the headline targets are the theorems of de Bruijn, van Ebbenhorst Tengbergen and Kruyswijk (1951), Greene and Kleitman (1976) and Hansel (1966); the divisor bound is the one used for maximal divisors in *Arithmetic dynamics, Part II*, §5.10 (Eddy, Fuchs, Litman, Martin, Tripeny, 2024). Rests on the README's references and on that roadmap's text.

## Not verifiable

- [St13, Proposition 4.4] (1.2) and [St13, §4, Exercise 4.6] (1.4): the author's version at the address the README gives was refused by the sources service (the address does not name the author), and no copy is held.
- [dBTK51] (2.3, 2.4, 3.2): no legal copy found by the sources service.
- [Han66] (4.2, 4.3): no legal copy found by the sources service.
- [GK76] (1.4): resolves only to a paywalled page.
- Anderson (1987) and Engel (1997): general references with no locator; not requested.

Automatic checks set aside as false positives: none (every check passed).

## Source issues

- none

## For the human reviewers

- Not tested: no cited text or table of contents could be read (St13, dBTK51, Han66, GK76), so no locator, wording or arrangement was compared with a source. The Stanley address in the References is on the author's MIT page.
- Scope: the sources are refereed papers of 1951, 1966 and 1976, Stanley's textbook and two monographs; the one later use found is the divisor bound in *Arithmetic dynamics, Part II*, §5.10 on main.
- Licence: formal-conjectures `FormalConjectures/Wikipedia/DedekindNumber.lean` (Apache 2.0) proves `M_eq_M'`, the same count as `dedekind_eq_card_antichains`; carrier (`Finset (Fin n) → Bool`), names and counting function differ here, so it does not look adapted.
