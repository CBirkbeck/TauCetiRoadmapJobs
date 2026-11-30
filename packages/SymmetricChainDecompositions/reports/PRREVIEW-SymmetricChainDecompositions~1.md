# Review of SymmetricChainDecompositions (pull request #3316 at d44b84f)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. One sentence of mathematics is false (the claim, made in 2.2 and again in the Check of 4.2, that the opposite hook orientation loses Hansel's complement property: it does not), `Suggested.lean` does not elaborate at two theorems, an instance and a definition in it carry admitted proofs, and the pull request edits the top-level README. Every stated theorem I recomputed is true. There are six small corrections and four format notes, none blocking; the cited papers and books could not be read legally, which is left to the human reviewers.

## R01 (P1) — `Suggested.lean` does not elaborate: the middle level in the two statements of 1.2 has no type for its bound variable

The file is the roadmap's acceptance test, and at this head it fails before any later statement is checked. In `card_le_card_middle_of_isAntichain` (line 39) and `card_parts_eq_card_middle` (line 45) the right-hand side is `#{x | grade ℕ x = R / 2}`; nothing fixes the type of `x`, so Lean reports a stuck instance problem `GradeOrder ℕ ?m` at both lines.

Writing `#{x : α | grade ℕ x = R / 2}` in both places, as 1.3 and 1.4 already do, repairs it: on a copy with only that change the file elaborates, with `sorry` warnings and one further warning (see C01).

## R02 (P2) — The opposite hook orientation also has Hansel's complement property, so the reason given for pinning the orientation is false

Section 2.2 (line 84) says that the opposite orientation gives "a symmetric chain decomposition, but one without Hansel's complement property", and the Check of 4.2 (line 119) speaks of "its failure for the opposite hook orientation". An implementer who believes this will look for a failure that is not there, and the Check as worded cannot be carried out.

For the Boolean lattice the two recursions were computed for `n = 0, …, 7`. The stated one sends a chain `c₀ ⊂ ⋯ ⊂ c_m` to `c₀, …, c_m, c_m ∪ {n}` and `c₀ ∪ {n}, …, c_{m−1} ∪ {n}`; the opposite one to `c₀, c₀ ∪ {n}, …, c_m ∪ {n}` and `c₁, …, c_m`. Both give symmetric chain decompositions with 1, 1, 2, 3, 6, 10, 20, 35 parts, and the numbers of consecutive triples `A ⊂ B ⊂ C` are 0, 0, 1, 2, 6, 12, 29, 58 in each; the set `A ∪ (C \ B)` lies in a part with two fewer elements in every one of them, for both orientations. The reason is complementation: the opposite recursion produces the complements of the chains of the stated one, and the property is self-dual, since with `B = A + x`, `C = B + y` the complement of `A + y` is `Cᶜ + x`.

Smallest change: in 2.2 say that the orientation is fixed so that 2.3 defines one decomposition, and delete the clause about the opposite orientation; in the Check of 4.2 delete the last sentence. A negative control that does fail, if one is wanted: in `Finset (Fin 4)` the parts `∅ ⊂ a ⊂ ab ⊂ abc ⊂ abcd`, `b ⊂ bc ⊂ bcd`, `c ⊂ cd ⊂ acd`, `d ⊂ ad ⊂ abd`, `{ac}`, `{bd}` form a symmetric chain decomposition of total rank 4, and the triple `a ⊂ ab ⊂ abc` gives `ac`, which lies in a part with one element, not three.

## R03 (P2) — The grading instance and the indicator isomorphism are declared with admitted proofs in their bodies

The file may contain `sorry` only as the proof of a theorem; `instGradeOrderPiFin` (lines 79–80) admits both laws of `GradeOrder`, and `finsetOrderIsoPiFinTwo` (lines 109–111) admits all three proof fields. The instance is global, so every statement about products of chains elaborates against a structure whose laws nobody has stated as targets.

For the isomorphism the smallest change is to remove it from the Lean file: no theorem there uses it, and 2.5 of the README keeps it as a target. The instance is needed by `exists_isSymmetricChainDecomposition_pi`, so its two laws should be proved in place; both are short. Strict monotonicity closes in three lines with `Pi.lt_def` and `Finset.sum_lt_sum` (checked at the pin). The covering law follows from Mathlib's `Pi.covBy_iff` (`Mathlib/Order/Cover.lean`, line 737: `a ⋖ b` exactly when one coordinate is covered and the others agree) and `Nat.covBy_iff_add_one_eq` (`Mathlib/Order/SuccPred/Nat.lean`, line 71). The data of both declarations is real, and the instance does resolve on `β → Fin 2` and on the exponent vectors of 3.1 (checked).

## R04 (P2) — The pull request adds a line to the top-level `README.md`

The roadmap list in the repository's top-level README is regenerated after a merge, and a hand edit there conflicts with every other pull request that is merged first. The change against the base has one added line in `README.md` (after line 695, the entry for this roadmap). Remove that line from the pull request; the roadmap folder is the whole change.

## C01 — `grade_pi_eq_sum` holds by `rfl` and asks an implementer for nothing

The statement (lines 82–84) unfolds the instance defined three lines above it and is already proved by `rfl`; it also has no docstring and raises the only non-`sorry` warning of the repaired file (an unused `[DecidableEq ι]`). If it is kept as a sanity check that the grade is the coordinate sum, say so in its docstring and omit the unused variable; otherwise it can go, since 2.1 of the README states the fact.

## C02 — Two hypotheses are not needed for the statements they guard

In 1.4, `k ≤ R + 1` can be dropped: for `j = 1, …, R + 1` the terms `#{x | grade ℕ x = (R + 1 − j) / 2}` count the parts with at least `j` elements, so their sum is already the number of elements of `α`, and later terms only add. The hypothesis is needed for the following sentence ("the `k` largest levels"), not for the inequality. In 3.2, `m ≠ 0` can be dropped from the Lean statement: `Nat.divisors 0` is empty, so `s` is empty and both sides are 0. Either would be kept or removed as the author prefers; if kept, a clause saying why would help.

## C03 — The Provenance paragraph calls a prototype "a cited source", but nothing cites it

The paragraph under *Scope and ownership* (line 141) describes code in which the construction "has been prototyped" and says "That code is a cited source", yet the References name no such code, so a reader cannot find it or tell what was taken from it. It is also a description of how the text came about rather than of the roadmap. Either name the code in the References (where it is, and under which licence), or remove the paragraph.

## C04 — No statement carries a locator

The References give whole papers and "Chapter 3", and no theorem in Layers 1–4 says where it is proved. A reader cannot tell which source supports the strong Sperner bound of 1.4, the complement property of 4.2 or the three-values step of 4.3, and Engel's book is cited for nothing in particular. Add the locator in parentheses at each claim (theorem or page), in particular for 1.2–1.4, 2.3, 2.4, 3.2, 4.2 and 4.3.

## C05 — The pull request has no description

A reader of the pull request must learn that it adds a new roadmap (a README of four layers and a `Suggested.lean` of 17 declarations) and consumes Mathlib only. A sentence saying so would do.

## C06 — The Check of 2.3 holds for every symmetric chain decomposition

For `t = (2, 2)` the middle level is exactly `(0,2)`, `(1,1)`, `(2,0)`, and by 1.2 any symmetric chain decomposition has three parts meeting it in these points, so the Check cannot tell the construction of 2.3 from another. One that could fail: the hooks of 2.2 applied to the chain `(0,0), (1,0), (2,0)` give the parts `{(0,0), (1,0), (2,0), (2,1), (2,2)}`, `{(0,1), (1,1), (1,2)}` and `{(0,2)}`.

## N01 — Two names in code font are declared nowhere

`dbtkDecomposition` (2.3) and `booleanDecomposition` (2.5, 4.2, 4.3) are not in `Suggested.lean`, so a reader cannot tell a proposed name from a declaration. Write them as proposed names in prose.

## N02 — The items of the layers are bold paragraphs, and none lists what it needs

Items such as "**1.1 Definition.**" are not `### 1.1` headings, so tools that count and sample targets find none, and no item has a `*Needs:*` line; the dependencies are only in *How to read the build*.

## N03 — The comparison with the formal-conjectures file is of values, not of definitions

That file's `M n` counts monotone maps `(Fin n → Bool) → Bool` with `Fintype.card`; the convention here uses `Finset (Fin n) → Bool` and `Nat.card`. "Agrees in value with" would be exact.

## N04 — The covering lemma of 2.1 is a specialisation of Mathlib's `Pi.covBy_iff`

The supplier contracts could name `Pi.covBy_iff` and `Nat.covBy_iff_add_one_eq`, from which the lemma of 2.1 follows.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 definition | `Finset (Fin 2)` both partitions of the Check; empty `α`; one point of grade 5 with `R = 10` | grades `0+2`, `1+1` give 2; second partition `0+1 = 1`, `1+2 = 3`; empty: vacuous; point: `5+5 = 10` | true | none |
| 1.2 Sperner, number of parts | part from grade `r` to `R − r` | `2r ≤ R` gives `r ≤ ⌊R/2⌋ ≤ R − r`; each part meets level `R/2` once | true | R01 (type ascription) |
| 1.3 symmetry, unimodality | `k > R` | level `k` empty, level `R − k = 0` may not be: `k ≤ R` needed; parts meeting `k` are `r ≤ min(k, R−k)` | true | none |
| 1.4 strong Sperner | `R = 3, 4`; `Finset (Fin 1)`, `k = 0, 1, 2`; `k > R + 1` | levels `1,1,0,0` and `2,1,1,0,0`; bounds `0, 1, 2`; sum over `j ≤ R+1` is `#α` | true | C02 |
| 2.2 hooks | `m = 2, k = 1`; general count | `4 + 2 = 6`; ends `g₀ + j` and `g₀ + m − j + k` sum to `R + k` | true | none |
| 2.2 and 4.2, opposite orientation | `n = 0..7`, both recursions | triples `0,0,1,2,6,12,29,58`; failures 0 and 0 | claim false | R02 |
| 2.3 Check | `t = (2,2)` | middle level is exactly the three points | true, tests nothing | C06 |
| 2.3, 2.4 headline (products of chains) | `ι` empty; `t = (2,2)` | one point, `R = 0`; parts of sizes 5, 3, 1 | true | none |
| 2.5 Check | `Finset α` | `IsAntichain.sperner` bound `C(n, n/2)` at `LYM.lean` 235 | true | none |
| 3.2 headline (divisors) | `m = 12, 30, 1, 0` | bounds 2, 3, 1; `m = 0`: `0 ≤ 0` | true | C02 |
| 4.1 definition and Check | `n = 0..3` enumerated; 4 from the literature | 2, 3, 6, 20 computed; 168 | true | none |
| 4.2 complement property | `n ≤ 7` standard recursion; hand-built SCD of `Finset (Fin 4)` | 0 failures; hand-built one fails at `a ⊂ ab ⊂ abc` | true, and not vacuous | none |
| 4.3 Hansel bounds | `n = 0..4` | `2≤2≤3`, `2≤3≤3`, `4≤6≤9`, `8≤20≤27`, `64≤168≤729` | true | none |
| grading instance | `β → Fin 2`; exponents over `m.primeFactors` | both resolve, grade is the sum by `rfl` | sound | R03 |

- Source locators checked against the text: 0 (none of the six references could be read legally; the README has no locators).
- Library declarations opened at the pin: 14 (`IsAntichain.sperner` `Combinatorics/SetFamily/LYM.lean` 235; `Finset.grade_eq` `Data/Finset/Grade.lean` 172; `Pi.covBy_iff` `Order/Cover.lean` 737; `Nat.factorization_le_iff_dvd`, `Nat.Coprime.divisors_mul`, `cardFactors_mul`, `cardFactors_apply_prime_pow`, the `Ω` notation, `Finset.kruskal_katona`, among others); Mathlib has no `GradeOrder` on products, no symmetric chain decompositions, no Dedekind numbers; Tau Ceti has none of the three.
- Cross-roadmap citations resolved: 1 (the linear algebra method in combinatorics, on main; it states no Sperner-type result).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no upward or cyclic line. The roadmap consumes Mathlib only.
- Elaboration: the head fails at lines 39 and 45; a copy with the two type ascriptions elaborates, 15 `sorry` warnings and one unused-variable warning. Elaborated types compared with the README statements: same generality; the instance drops `[DecidableEq ι]`, which it does not need.
- One-tactic probe: only `grade_pi_eq_sum` closes (`rfl`).
- Headline theorems (products of chains, divisors, both Hansel bounds) are all stated in `Suggested.lean`.
- Overlap check: read TopologicalCombinatorics, QuiverRepresentationsPartII, LinearAlgebraMethodInCombinatorics; nothing shared (Sperner's lemma on subdivisions is a different statement). No open roadmap states symmetric chains, Dedekind numbers or a Sperner property.

Source independence: 0 passages compared with 0 sources (no text could be read legally); the README has no locators, so no source has a largest share; contents of Anderson, Chapter 3, and of Engel not read, arrangement not compared.

Research link: the headline targets are the theorems of de Bruijn, van Ebbenhorst Tengbergen and Kruyswijk (1951), Greene and Kleitman (1976) and Hansel (1966); the asymptotics of Dedekind numbers (Kleitman, Korshunov) that build on Hansel are named as out of scope. Rests on the README's references and scope section only.

## Not verifiable

- de Bruijn, van Ebbenhorst Tengbergen, Kruyswijk (1951): no legal copy found by the sources service.
- Hansel (1966): no legal copy found by the sources service.
- Greene, Kleitman (1976): resolves only to a paywalled page.
- Anderson (1987) and Engel (1997): books, not held; not requested, since the README gives no locator into them.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: the sources are refereed papers of 1951, 1966 and 1976 and two monographs; the README names no later research that uses the headline theorems beyond the excluded asymptotics of Dedekind numbers.
- Licence: `README.md` line 141 describes prototype code as "a cited source" without naming it; its location and licence are unknown.
- Licence: the formal-conjectures file cited (Apache 2.0) defines `M n` on `(Fin n → Bool) → Bool`; `dedekind` here has another carrier, name and counting function, so it does not look adapted.
- Not tested: no cited text or table of contents could be read, so wording and arrangement were not compared with any source.
