# FIX-RT-ControlledPermutationNetworks~2

This round repairs red-team round 2 (passes a and b) of `ControlledPermutationNetworks`. Both passes were "accepted" with no finding. Together they raise two small corrections and two format notes. Each gets its own section below.

Files changed: `packages/ControlledPermutationNetworks/README.md` and `packages/ControlledPermutationNetworks/Suggested.lean`. These are unchanged: `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` (still `{"additions": []}`).

## RT-ControlledPermutationNetworks~2a/C01 (small correction) — applied

Old → new. Four docstrings end with a sentence: the hypothesis is the README's n ≥ 1 (or |I| ≥ 1) and excludes only a true case, with the n = 0 (or I = ∅) witness.
- `exists_rearrangeable_length_eq`, `exists_eq_prod_controlledToggle`, `exists_table_sequence` (`1 ≤ n`).
- `exists_fixed_sequence` (`1 ≤ |I|`).

The hypotheses themselves are unchanged.

Verification at the excluded value:
- 5.3. If n = 0, then |X| ≤ 1, so `Perm X` is trivial. The empty network has length `2 * 0 - 1 = 0`, and it realises 1, the empty product.
- 5.4. `Bits (Fin 0)` is one point, so π = 1, which is the product over `Fin 0`.
- I proved these two cases in a scratch file as `example`s. Both elaborate without `sorry`.
- 7.3. If n = 0, then |X| ≤ 1, so every π_a = 1. The empty network and the empty sequence serve: the sequence has length 0, and every conjunct quantifies over `Fin 0`.
- 7.4. If I = ∅, then `Bits I` is one point, so every p = 1. The length `(2·0 − 1)(m + 1)(2m + 1)` is 0.

The README is unchanged for this item. There, 2n − 1 at n = 0 is −1, not the 0 of ℕ subtraction. So the n = 0 case is an artefact of the Lean forms. This differs from 4.3 and 4.4, where n = 0 is meaningful.

Pattern. I checked every other hypothesis of the twelve theorems:
- `hn` of `exists_rearrangeable_numSwitches_eq` is needed. At n = 0 the right side is `0 - 1 + 1 = 1`, but the network has no switch.
- `hm : 3 ≤ m` of 3.2 is needed. At m = 2 the length is 0 and the empty word is 1, not a Toffoli gate.
- `hk : 5 ≤ k` of 3.3 is needed at k = 3, where the length is 0. At k = 4 the statement holds through (AB)². The bound is the range of the construction, which the second Check of 3.3 records.
- `hI : I ≠ univ` of 4.1 and `h3`, `h4` of 4.3 are needed.
- `h1` and `h2` already carry the sentence.

## RT-ControlledPermutationNetworks~2a/N01 (format note) — applied

Old → new.
- 3.1, first Check: five bits and 100 random pairs of three-bit functions → "all 64 strings of six bits, for 200 random pairs f, g of functions of the four bits other than b and t, in both alternations", the filed §6 Check (a).
- 3.3, first Check: adds "in both alternations of 3.1".

I ran both computations with my own script.
- 3.1: on six bits, 200 of 200 random pairs are correct on all 64 states in both alternations. The 100-pair, five-bit run also holds, 100 of 100.
- 3.3: correct on all 2^(k+2) states for k = 3, …, 9 in both alternations.
  - Split (k_1, k_2): (2,1), (3,1), (3,2), (4,2), (4,3), (5,3), (5,4).
  - Gate counts: 4, 10, 16, 24, 32, 40, 48.

`design/plan.json` still describes the test of 3.1 as five bits and 100 pairs. It stays as the accepted design has it.

## RT-ControlledPermutationNetworks~2b/C01 (small correction) — applied

Old → new.
- Hypotheses `Fintype.card W = 2 * m - 1` and `= k + 2` → `2 * m - 1 ≤ Fintype.card W` and `k + 2 ≤ Fintype.card W`.
- Names `…_of_card_eq_two_mul_sub_one`, `…_of_card_eq_add_two` → `…_of_two_mul_sub_one_le_card`, `…_of_add_two_le_card`.
- The third bullets of 3.2, 3.3 and the docstrings say "at least".

The full new names are `exists_toffoli_word_controlledNot_of_two_mul_sub_one_le_card` and `exists_toffoli_word_controlledNot_of_add_two_le_card`.

Verification. The correction is right, and filed §6(b) itself says "on 2m − 1 or more bits". The Lean form now matches the filed statement.
- 3.2. If |W| ≥ 2m − 1, there are |W| − 1 − m ≥ m − 2 bits that are neither the target nor a control. The Toffoli gates of W on the 2m − 1 bits used neither read nor change the other bits. So the word equals the C^m-NOT of W.
- 3.3. The construction uses only the target, the controls and one further bit.

Computed, correct on all states:
- 3.2: m = 3 on 6 and on 7 bits; m = 4 on 8 bits; m = 5 on 11 bits.
- 3.3: k = 5 on 8 and on 9 bits; k = 6 on 9 bits; both alternations.

The new names follow the convention `_of_<hypothesis>`.
- No other file of the board cites the old names, and neither does the content checkout.
- The plan names no Lean declarations.
- The Summary's "Borrowed bits" bullet keeps its exact-size statement. That is a case of the new form.

## RT-ControlledPermutationNetworks~2b/N01 (format note) — applied

Old → new.
- Route of 8.2, old: "(BooleanCircuitsAndBitArithmetic §1.3, with §1.4 for the bits a step passes unchanged)".
- New: "(BooleanCircuitsAndBitArithmetic §§1.3 and 1.4, the second for the bits a step passes unchanged)".

Pattern. A script scanned every citation of another roadmap for a later bare `§` id. It found one more place, under Scope and ownership: "(its §7.1)" and "(its Layers 8–10)". Both now name BooleanCircuitsAndBitArithmetic, because this roadmap has its own 7.1.

## Not findings

- Pass a asks the author whether 5.5 should have a locator for the count N log N − N + 1 (Waksman). This is not a finding. I did not open Waksman's paper, so 5.5 stays "Written here".
- Both passes list source issues: SPMH03, Theorem 33 at n = 4 and Lemma 20 at n = 4, 5, 6; Bar95, the split of Corollary 7.4 at n = 7. The README already accounts for each:
  - 4.3 gives its own route, which "needs no such case". It also records the n = 4 and n = 5, 6 gaps of the source's outline.
  - 3.3 uses its own split k_1 = ⌈(k + 1)/2⌉, which is (3, 2) at k = 5 (n = 7), and cites Corollary 7.4 only for the statement.

## Checks

**Elaboration.** `lake env lean packages/ControlledPermutationNetworks/Suggested.lean`, run from the content checkout, gives no errors. It gives 12 warnings "declaration uses `sorry`", one per theorem, at lines 93, 104, 115, 123, 130, 141, 175, 193, 200, 208, 226 and 250. The file has no `TauCeti.*` import.

**Signatures.** I put `#check @name` for all 24 declarations in one scratch copy of the file and elaborated it once. The copy also held the two n = 0 `example`s above.
- 22 elaborated types are as in `signatures.md`. Their source text changed only in docstrings.
- The two renamed theorems differ only in `hW`, now `2 * m - 1 ≤ Fintype.card W` and `k + 2 ≤ Fintype.card W`. This agrees with the third bullets of 3.2 and 3.3.
- No binder was lost. The file has no `variable` line.

**Dependency check:**

    depcheck: 121 roadmaps, 551 edges, 0 problem(s)

There is no UPWARD, CYCLE or moved line.

**Section check:**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560)
    sections: 0 finding(s) against 721a307d2d76 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Full gate on a scratch copy** of the README, `Suggested.lean` and `metadata.toml`. Every count is 0 except `git=1`, which only says that the scratch copy is not a git repository.

    gate ControlledPermutationNetworks: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

The brief listed no gate failures.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.2 | BooleanCircuitsAndBitArithmetic §1.1 | yes, at the head 9cb6560 of its open pull request | yes | bases, circuits, size and depth; the citation is unchanged |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.3 | yes, at that head | yes | composition: sizes add, depths add at most |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.4 | yes, at that head | yes | juxtaposition on the same inputs, size s + s′, depth max(d, d′) |
| Scope and ownership | BooleanCircuitsAndBitArithmetic §7.1 | yes, at that head | yes | lookup by an address, named as owned there (no needs edge) |
| Scope and ownership | BooleanCircuitsAndBitArithmetic Layers 8–10 | yes, at that head | yes | comparator networks on words, stable sorting, batched lookup (no needs edge) |

3.1, 3.2 and 3.3 cite no other roadmap. The README text of 5.3, 5.4, 7.3 and 7.4 is unchanged.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.2 Lean, `2 * m - 1 ≤ card W` | m = 3..7 on 2m − 1 bits; m = 3 on 6, 7; m = 4 on 8; m = 5 on 11; m = 2 | 4, 8, 12, 16, 20 gates, word equals the C^m-NOT on every state; same with extra bits; at m = 2 the length 0 gives 1, not the Toffoli gate | true for m ≥ 3; `hm` needed | generalised |
| 3.2 count of free bits | \|W\| = 2m − 1 + e | \|W\| − 1 − m = m − 2 + e ≥ m − 2 | the ladder fits | none |
| 3.3 Lean, `k + 2 ≤ card W` | k = 3..9 on k + 2 bits, both alternations; k = 5 on 8, 9; k = 6 on 9; k = 3, 4 | 4, 10, 16, 24, 32, 40, 48 gates; equal to the C^k-NOT on all states; k = 3: length 0, false; k = 4: true by (AB)², not by this construction | true for k ≥ 5; `hk` needed at k = 3 | generalised |
| 3.1 Check | six bits, 200 random (f, g) of four bits, both alternations; five bits, 100 pairs | 200 of 200 and 100 of 100 correct on all states | true | reworded to the filed computation |
| docstring, 5.3 at n = 0 | \|X\| = 0, 1 | `Perm X` trivial; empty list, length 0 = 2·0 − 1 in ℕ, product 1 | true (Lean `example`) | sentence added |
| docstring, 5.4 at n = 0 | `Bits (Fin 0)` | one point; `Fin (2·0 − 1)` empty; product 1 = π | true (Lean `example`) | sentence added |
| docstring, 7.3 at n = 0 | \|X\| ≤ 1, any A, S, m | every π_a = 1; `Fin (0·(m+1)(2m+1))` empty; both conjuncts vacuous; product 1 | true | sentence added |
| docstring, 7.4 at \|I\| = 0 | I = ∅, any ℱ, m, D | `Bits I` one point, p = 1; length (2·0 − 1)(m + 1)(2m + 1) = 0 in ℕ | true | sentence added |
| 8.2 route citation | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 at its head | composition and juxtaposition as used | as stated | reworded |

## Filed text

| filed section | where | status |
|---|---|---|
| §6 Check (a), (c) | 3.1 first Check; 3.3 first Check | same: the computation as filed (200 random pairs of four further bits, both alternations; (c) in both alternations) |
| §6(b) | 3.2 | same: "on 2m − 1 or more bits" is now also the generality of the Lean form and of the third bullet |
| §6(c) | 3.3 | same: the filed statement on k + 2 bits stays the first bullet; the third bullet and `exists_toffoli_word_controlledNot_of_add_two_le_card` state the form on at least k + 2 bits, from which the filed one follows |
| §5(b), §8 | 5.3, 5.4, 7.3, 7.4 | same: README unchanged; only Lean docstrings gained a sentence on the excluded case n = 0 |
| §9(b) | 8.2; Scope and ownership | same: the filed citation of BooleanCircuitsAndBitArithmetic §1 follows that text to its §§1.3 and 1.4, now written with both ids under the roadmap's name |

## Beyond the filed text

- 3.3: the form on at least k + 2 bits (Lean and third bullet).
- Docstrings: the n = 0 (or I = ∅) sentences of four theorems.

## Doubts about the filed text

None.

## For the maintainer

- These names changed: `exists_toffoli_word_controlledNot_of_card_eq_two_mul_sub_one` → `exists_toffoli_word_controlledNot_of_two_mul_sub_one_le_card`, and `exists_toffoli_word_controlledNot_of_card_eq_add_two` → `exists_toffoli_word_controlledNot_of_add_two_le_card`.
  - The new statements are more general: an equal size satisfies the new hypothesis.
  - No other roadmap or board package cites either old name.
- Ownership against open work is unchanged by this round. It adds no object.
- I found no suspicious text in the reviews or in any file I read.
