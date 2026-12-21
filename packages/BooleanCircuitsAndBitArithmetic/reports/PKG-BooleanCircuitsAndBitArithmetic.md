# PKG-BooleanCircuitsAndBitArithmetic

The package expands the accepted design (REV-DESIGN-BooleanCircuitsAndBitArithmetic~7: accepted,
no findings, no notes to apply) into `README.md`, `Suggested.lean`, `metadata.toml` (`topic =
"math.CO"`, no `core` key: the roadmap is theoretical computer science, like its supplier
ComparisonSortingAndSelection), `sources.toml` (unchanged: its `cited_for` lists match the README
section by section, checked by script) and `additions.json`. `design/plan.json` is unchanged.

## Headline theorems

All 17 headline theorems can be stated at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c), and all 17
are stated in `Suggested.lean` with `sorry`.

| README | headline | Lean name | status |
|---|---|---|---|
| 2.1 | every f of n ≥ 2 bits has a B₂ circuit with ≤ 3·2^(n−2) − 2 gates, depth ≤ 2n − 3 | `exists_circuit_fullBasis_two` | stated |
| 2.3 | change of basis: C_Ω′ ≤ c·C_Ω, D_Ω′ ≤ e·D_Ω | `circuitSize_le_mul_and_circuitDepth_le_mul` | stated |
| 2.5 | for n ≥ 6 some f has 2^n < 2n·C_(B₂)(f) | `exists_two_pow_lt_mul_circuitSize` | stated |
| 3.1 | gate equations have exactly the gate values as solution | `BoolCircuit.gateEqs_iff` | stated |
| 3.3 | a CNF with ≤ 2^r·s clauses of ≤ r + 1 literals whose models are the solutions | `BoolCircuit.exists_cnf_models_iff` | stated |
| 3.5 | pairwise form of the accepted rows | `BoolCircuit.mem_acceptedRows_iff` | stated |
| 5.1 | adder, 5n − 3 gates, depth 2n − 1 | `exists_adder` | stated |
| 5.3 | < and ≤ comparators, 4n − 3 gates, depth 2n − 1 | `exists_comparators` | stated |
| 6.1 | multiplier, ab + (b − 1)(5a − 3) gates | `exists_multiplier` | stated |
| 6.2 | divider, 8n² + 3n gates, for num d ≥ 1 | `exists_divider` | stated |
| 8.2 | a comparator network as a circuit on coded words | `exists_circuit_network_apply` | stated |
| 8.3 | bitonic merge: standard, h·2^(h−1) comparators, depth h | `bitonicMerge_length_depth` | stated |
| 8.3 | bitonic merge sorts every bitonic input | `monotone_bitonicMerge_apply` | stated |
| 8.4 | bitonic sort: h(h + 1)·2^h/4 comparators, depth h(h + 1)/2 | `bitonicSort_length_depth` | stated |
| 8.4 | bitonic sort sorts every linear order | `bitonicSort_sorts` | stated |
| 9.1 | padded records come out stably sorted | `apply_paddedRecords` | stated |
| 10.3 | consistency of a memory trace iff the adjacent condition along the stable sort | `isConsistent_iff_sortedReadsAgree` | stated |

The definitions these need have real bodies:
- for circuits: `BoolBasis`, `fullBasis`, `readSource`, `sourceDepth`, `BoolCircuit`,
  `BoolCircuit.gateVal`, `BoolCircuit.eval`, `BoolCircuit.gateDepth`, `BoolCircuit.depth`,
  `BoolCircuit.GateEqs`, `circuitSize`, `circuitDepth`, `BoolCircuit.argRow`, `RowsAgreeAt`;
- for words and networks: `num`, `flatten`, `bitPartner`, `bitonicMergeStage`, `bitonicMerge`,
  `IsBitonic`, `bitonicSortStage`, `bitonicSort`, `paddedRecords`;
- for memory traces: `MemOp`, `memoryBefore`, `IsConsistent`, `SortedReadsAgree`.

The README's other targets are stated in the README only, as the file's docstring says.

## What the README could not support

Nothing. Every headline can be stated at the pins, and every Lean name the README cites resolves.
The resolver reported none missing. The `BitVec` and `Std.Sat` names were checked separately with
`#check` in a scratch file, and all exist; `BitVec.ofFn`, which does not exist, is not used.

## Notions moved down from later roadmaps

None. The suppliers are ComparisonSortingAndSelection, PropositionalSatisfiability and
DecisionTreeComplexity. All three are on main and earlier in the merge order, and depcheck reports
0 problems.

## Duplication removals

None at this stage, beyond what the design already does: it cites the following rather than
restating them.
- **Lean core `BitVec`:** the arithmetic identities of Layers 4–6.
- **Tau Ceti `TauCeti.ComparatorNetwork` and ComparisonSortingAndSelection §§4.1, 4.2, 4.5:**
  networks, the zero–one principle and odd–even merge sort.
- **`TauCeti.Propositional`:** clauses and models.
- **`TauCeti.DecisionTree`:** decision trees.
- **Mathlib:** `Tuple.sort` and its lemmas.

`Suggested.lean` reuses all of these (`TauCeti.ComparatorNetwork.apply`, `.Sorts`, `.depth`;
`TauCeti.Propositional.CNF`, `.Models`; `Tuple.sort`, `finProdFinEquiv`, `finRotate`, `toLex`,
`Function.update`) and defines no second copy of any of them. Neither Mathlib nor Tau Ceti has a
Boolean circuit type at the pins.

## Changes from the design

The README is the design's README with these changes:

1. **Lean names on each statement.** Each statement that `Suggested.lean` states now names its
   declaration: 1.1, 2.1 (the case n ≥ 2), 2.3, 2.5, the Layer 3 introduction, 3.1, 3.3, 3.5,
   5.1, 5.3, 6.1, 6.2, 8.2, 8.3, 8.4, 9.1 and 10.3. The Conventions gain `num`, `flatten` and
   `Fin.append`, and the Mathlib contracts gain a bullet for `Fin.append`, `Fin.castAdd`,
   `Fin.natAdd`, `Nat.testBit`, `finRotate`, `MonotoneOn`, `AntitoneOn`, `toLex` and
   `Function.update`.
2. **1.1.** The basis keeps the filed "each with its arity m ≥ 1". It adds that the Lean type
   `BoolBasis` also admits functions of arity 0, which are constants and never gates; a gate has
   positive arity through the field `arity_pos`.
3. **2.5.** The statement is given in the form 2^n < 2n·C_(B₂)(f), the form `Suggested.lean` uses.
4. **3.3.** A bullet states the existence of the CNF with its clause and literal bounds.
5. **3.5.** It names `argRow` and `RowsAgreeAt`.
6. **6.2.** It says which outputs hold the quotient and which the remainder.
7. **Layer 8 introduction.**
   - Y is a linearly ordered set coded on w bits, not a subset of {0,1}^w. On a subset the Pi order
     of the words clashed with the linear order: `Decidable (u < v)` failed to elaborate.
   - "with k gates and depth e" became "at most k gates and depth at most e".
   - A remark says such a test makes the code injective.
8. **8.3.**
   - The merge is stated for h ≥ 0, where h = 0 gives the empty network, matching
     `bitonicMerge 0 = []`.
   - Bitonic is defined (`IsBitonic`), and the counts and the sorting statement are separate
     bullets.
   - The sentence saying that 8.3–8.4 belong in ComparisonSortingAndSelection Layer 4, after its
     §4.5, is kept. It now stands after the bullets as its own paragraph, where the design had it
     run on into the last bullet.
9. **8.4.** It names `bitonicSort` and `bitonicSortStage`, and says that bit h of an index below
   2^h is 0, so the last phase sorts upwards.
10. **Layer 9 introduction.** It is restricted to 9.2–9.3, with "at most k gates".
11. **9.1.**
    - Generalized to linearly ordered keys and data, M ≥ N wires, and padding (1, y₀, i, d₀).
    - The filed forms are stated beside it as "In particular" bullets: the numeral form of filed
      §9(a), and the form of §9(c) with padding key κ_0.
12. **10.3.**
    - Names `MemOp`, `memoryBefore`, `IsConsistent` and `SortedReadsAgree`.
    - The adjacent condition reads "the operation just before it, when that operation has the same
      address". This is the same condition as before, as a sentence there explains.
    - A route for the count (T − 1)(2w_a + 3w) + w is added.
13. **Downstream consumers.** The process sentence "The roadmaps of the first six entries are
    planned; …" is replaced by "Each entry says what the roadmap takes from this one; nothing is
    stated here about their contents."
14. **Summary.** The "Networks and sorting" bullet gives the bounds of 8.2 and points to 9.1 and
    10.3.
15. **Line length.** Lines over 100 characters introduced by these edits were rewrapped. The one
    line of 101 characters left is unchanged design text.

## Supplier additions

The accepted plan has one `gaps` entry, `bitonic-merge-and-sort`. Its supplier is this roadmap:
sections 8.3–8.4, with the sentence in 8.3 saying where they belong. `additions.json` has two
records under that slug, both with supplier `BooleanCircuitsAndBitArithmetic`, layer `Layer 8:
comparator networks on words and the bitonic networks`, and ids 8.3 ("The bitonic merge") and 8.4
("The bitonic sorting network"). There is no unit file under `additions/`. The worker's
`additions.package_problems` returned `[]` on the package.

## Adversarial pass

The instances were checked by Python scripts in the scratch directory, which build circuits gate by
gate and run them on all the inputs stated. Some were also checked by kernel `decide` on the
`Suggested.lean` definitions. Every check, script and instance is my own.

| statement | instances tried | values computed on both sides | result | change |
|---|---|---|---|---|
| 1.1 | XOR of three bits with an unused third gate; outputs a gate, an input, a constant, none | parity on all 8 inputs; size 3 (unused gate counted); depths 2, 0, 0, 0 | holds | Lean names |
| 1.2 | the XOR3 circuit with x₂ := 1, x₁ := x₀ | g ≡ 1 by the same 3 gates, depth 2; C(g) = 0 ≤ 3 | holds | none |
| 1.3 | NOT ∘ AND; (x₀ ⊕ x₁) ⊕ x₂ | 1 + 1 = 2 gates and depth 1 + 1 = 2 in both | holds | none |
| 1.4 | n = 2, every B₂ circuit with ≤ 2 gates: (AND, OR), (AND, AND), (XOR, AND) | C = 2 = 1 + 1 (upper bound attained), 1 = max (lower bound attained), 2; depth of each pair = max = 1 | holds | none |
| 1.5 | Σ = {0, 1, 2}, S = {[σ = 0], [σ = 1]}, T = {[σ = 2]} | not derivable in 0 steps; derivable in 1 step (NOR) | holds | none |
| 2.1 | all f for n ≤ 3; 3000 random f for n = 4; n = 12 | largest (size, depth) (0,0), (1,1), (1,1), (4,3), (10,5) = (L(n), Δ(n)); L(12) = 3070, Δ(12) = 21; L(n) ≤ 3·2^(n−1) − 2 and Δ(n) ≤ 2n − 1 for n = 1..6 | holds | Lean name for n ≥ 2 |
| 2.2 | all 202 decision trees of depth ≤ 2 on 2 variables | the selector circuit computes the tree on all inputs with exactly 3ι(t) gates and depth ≤ 2·depth(t) | holds | none |
| 2.3 | B₂ → {∧, ∨, ¬} with f = XOR; Ω = ∅, c = 0, Ω′ = B₂, f = XOR | least over {∧, ∨, ¬} by exhaustive search: 4 gates = 4·1, depth 3 = 3·1 (depth 2 impossible); without `circuitSize Ω f < ⊤`: 1 ≤ 0·⊤ = 0 in ℕ∞, false | holds; hypothesis needed | Lean name |
| 2.4 | (n, s) = (0,0), (1,0), (0,1); n = 6, s = 5; unary gates at n = 0, s = 1 | 2 ≤ 2, 3 ≤ 3, 2 ≤ 192; 844025807411085312 < 2^64; counting unary gates gives 216 > 192 | holds; reduction to binary gates needed | none |
| 2.5 | n = 1..12 with s = ⌊2^n/2n⌋; Lean form n = 6..10 | log₂ of the bound 34.34 ≥ 32 at n = 5, 59.55 < 64 at n = 6, 113.74 < 128 at n = 7; 2n(⌊2^n/2n⌋ + 1) = 72, 140, 272, 522, 1040 > 64, 128, 256, 512, 1024 | holds for n ≥ 6, not certified at n = 5 | form 2^n < 2n·C |
| 3.1–3.2 | 200 random B₂ circuits, n ≤ 3, s ≤ 4, all (x, v) | exactly one v for each x; out(x, v) = C(x) on Sol(C) | holds | Lean name (3.1) |
| 3.3 | one AND gate | models of its 4 clauses: (0,0,0), (0,1,0), (1,0,0), (1,1,1), exactly v = x ∧ y | holds | existence bullet |
| 3.4 | I = {0,1}, Q = {0,1,2}, d = 1, T = 2, all 81 arrays; q = 2 | local equations ⇔ run on 81/81; bound 2·2·L(4) + 3 = 43, "in particular" form 91 | holds | none |
| 3.5 | 150 random circuits, n ≤ 3, s ≤ 2, q = 2, every candidate row; x₀ ⊕ x₁ | membership ⇔ pairwise test on every row, in both | holds | Lean names |
| 4.1 | n = 0..5, all words | num bijective onto [0, 2^n); b_i = testBit(num b, i) | holds | none |
| 4.2 | n = 0..4; w = 1..5, all words and (w ≤ 4) all pairs | every abs(z) ≤ 2^n is toInt of a word of n + 2 bits; 2^n is not on n + 1 bits; num(x′) = toInt x + 2^(w−1); order transported | holds | none |
| 4.3 | m = 0..199 | 2^(w−1) < 2m + 1 ≤ 2^w for w = ⌈log₂(2m + 1)⌉ | holds | none |
| 4.4 | (i) m = 0..5, every abs(z) ≤ 2^m; (ii) lengths 1..5; (iii) 7380 pairs, m = 1..4; locality m = 3, 4 | top digit in {−1, 0, 1}, remainder in [0, 2^m); value set [−(2^(m+1) − 1), 2^(m+1) − 1], unique only for m = 0; digits stay in {−1, 0, 1} and values add; z_i depends on digits i, i − 1, i − 2 only | holds | none |
| 5.1 | n = 1..6, all inputs; carry form n = 1..5 | (2,1), (7,3), (12,5), (17,7), (22,9), (27,11) = (5n − 3, 2n − 1); carry form (5n, 2n + 1) | holds | `exists_adder` |
| 5.2 | n = 1..6, all inputs | same values = (5n − 3, 2n − 1) | holds | none |
| 5.3 | n = 1..6, all inputs, < and ≤ | (1,1), (5,3), (9,5), (13,7), (17,9), (21,11) = (4n − 3, 2n − 1) for both | holds | `exists_comparators` |
| 5.4 | n = 1..6, all inputs | 2n − 1 gates; depths 1, 2, 3, 3, 4, 4 = 1 + ⌈log₂ n⌉ | holds | none |
| 5.5 | negation w = 1..7; sum mod 2^w w = 1..6; signed < w = 1..6 | negation 0, 1, 3, 5, 7, 9, 11 gates, depths 0..6 (2w − 3, w − 1 for w ≥ 2; the filed 2w − 2 kept as "in particular"); sum 1, 4, 9, 14, 19, 24 = 5w − 6 (w ≥ 2), depth 2w − 2; signed < (4w − 3, 2w − 1) | holds; my first negation circuit had a needless NOT, which the absorbed form removes | none |
| 5.6 | m = 1..5 | 2, 7, 12, 17, 22 = 5m − 3 | holds | none |
| 5.7 | m = 1, 2 | 2(m + 1)·L(12) = 12280, 18420 ≤ filed 24568, 36852; Δ(12) = 21 ≤ 23 | holds | none |
| 6.1 | all a, b ≤ 4, all inputs | square counts 1, 11, 33, 67 = 6n² − 8n + 3; ab + (b − 1)(5a − 3) attained | holds | `exists_multiplier` |
| 6.2 | n = 1..5, all x, d | d ≥ 1 gives (⌊x/d⌋, x mod d); d = 0 gives (2^n − 1, x); counts 38, 81, 140 = 8n² + 3n | holds | `exists_divider`, output order |
| 6.3 | w = 2: (−1)², (−2)² | low signed product 1 = 1; 0 ≠ 4, with 4 outside [−2, 2) | holds; range hypothesis needed | none |
| 7.1 | n = 0..3, w = 1 | 0, 3, 9, 21 = 3w(2^n − 1) gates; depths 0, 2, 4, 6 | holds | none |
| 7.2 | [u < 5] on 3 bits; [u < 3] on 2 bits; offset code m = 1..39; signed tests n = 0..5 | 2 ≤ w − 1 = 2; 1 ≤ 1; every offset test ≤ w − 1; signed 1, 4, 5, 6, 7, 8 = 1 for n = 0 and n + 3 for n ≥ 1. My helper also failed on N = 2^w, which is the constant, gate-free case of the statement | holds | none |
| 7.3 | option code of Y = {0,1}^w (c = 0), w = 1..4, all words | w gates ≤ c + w + 2 | holds | none |
| 7.4 | (a, b) = (1,1), (1,2), (2,1), (2,2) | bounds 15, 63, 21, 81; reduced fractions 3, 7, 7, 15 | holds | none |
| 8.1 | numeral order, w = 1..5; route on all (u, v), w ≤ 3 | k + 4w = 5, 13, 21, 29, 37 = 8w − 3; depth 3, 5, 7, 9, 11 = 2w + 1 | holds | none |
| 8.2 | numeral order: (N, w, c) = (3, 2, [01, 12, 01]), (4, 1, odd–even on 4 wires), (3, 2, [01, 11, 20]); all inputs | gates 39 = 39, 25 = 25, 26 ≤ 39 (the self-comparator adds none); depth 15 = 15, 9 = 9, 10 = 10; the outputs are the codes of `apply` | holds | Y recast as a coded linearly ordered type |
| 8.3 | h = 0..4, all 0–1 inputs; 4000 random rotations of up-then-down integer sequences (h = 3); 1001, 1010; kernel `decide` | merge comparators 0, 1, 4, 12, 32 = h·2^(h−1), depth h; sorts every cyclic-interval 0–1 input; fails on 2, 126, 57950 others at h = 2, 3, 4 (1010 → 0101); 1001 → 0011; all random bitonic inputs sorted; `bitonicMerge 2 = [(0,2),(1,3),(0,1),(2,3)]`, length 12 and depth 3 at h = 3 | holds | stated for h ≥ 0; `IsBitonic` |
| 8.4 | h = 0..4, all 0–1 inputs, directed and mirror forms; h = 10; partners at h = 3, g = 1, i = 5; kernel `decide` | 0, 1, 6, 24, 80 comparators and depths 0, 1, 3, 6, 10 for both forms = h(h + 1)·2^h/4, h(h + 1)/2; h = 10: 28160, 55; partners 4, 7, 1; `bitonicSort 2 = [(0,1),(3,2),(0,2),(1,3),(0,1),(2,3)]`, length 24 at h = 3, depth 3 at h = 2; `bitPartner 3 1 5 = 7`, `bitPartner 3 2 5 = 1` | holds | names; bit-h remark |
| 8.5 | h = 2, 3, 4, 10 | odd–even 5, 19, 63, 24063; bitonic 6, 24, 80, 28160 | holds | none |
| 9.1 | N = 1..9, 50 random key sets with ties for each N, bitonic network on 2^⌈log₂ N⌉ wires | the first N records are (0, κ_σ(i), σ(i), δ_σ(i)) with σ the stable sort | holds | generalized; filed forms kept beside it |
| 9.2 | N = 4, h = 2, w_k = w_d = 1, k = 1, S(2) = 5 | record test 13 gates; 33 per comparator; 165 | holds | none |
| 9.3 | the same | 8L + 4w_d − 3 = 33; bitonic 6·33 = 198, odd–even 5·33 = 165 | holds | none |
| 10.1 | M = Q = 2, w_a = w = 1 | 185 + 205 + 12 = 402 | holds | none |
| 10.2 | keys (0,0,1), z (2,3,7); unsorted keys (0,1,0), z (1,1,1); keys (0,0), z (3,−1), ℓ = 2 | S = (2,5,7), run-end tests 5 ≤ 5, 7 ≤ 7; S = (1,1,1) while the total of key 0 is 2; S = (3,2): end test 2 ≤ 2 holds, S₀ = 3 > 2 | holds; sortedness and run ends needed | none |
| 10.3 | all traces T ≤ 5 over 2 addresses, 2 values, 4 initial contents (149,796 cases); the per-bit formula on all address-sorted traces, T ≤ 3, w_a, w ∈ {1, 2}; kernel `decide` on two traces | consistency ⇔ adjacent condition, 0 disagreements; the formula "write, or every bit of v_j is [α_(j−1) = α_j] ∧ bit of v_(j−1)" ⇔ the condition on every trace; its count (2w_a − 1) + 2w + (w − 1) + 1 + 1 = 2w_a + 3w per position, by counting; with μ₀ = 0, `IsConsistent` is true on write(0,1), write(1,2), read(0,1) and false on write(0,1), write(1,2), read(0,0) | holds | names; route for the count |
| 10.4 | write(a,1), read(a,v), μ₀(a) ∈ {0,1} | v = 1: both tests true; v = 0: both false | holds | none |

The kernel cannot evaluate `SortedReadsAgree` with `decide`, because `Tuple.sort` is not
kernel-reducible. The Python check above covers that condition.

## Elaboration

`lake env lean` was run on the package's `Suggested.lean` from the content checkout: exit 0, **17
warnings `declaration uses `sorry``**, at lines 139, 147, 155, 163, 170, 199, 216, 224, 238, 247,
267, 299, 305, 325, 331, 347 and 401, one for each headline theorem. There is **no other message**.

Before that, the brief's `lake build TauCeti.Combinatorics.ComparatorNetwork.Depth` was run once,
because that module's object file was missing; it succeeded.

The imports are the narrow modules that `#min_imports` suggested: four Mathlib modules and three
Tau Ceti ones. `Mathlib.Tactic.Continuity`, which it also listed, was dropped, and the file still
elaborates with the same 17 warnings.

The file has no `set_option`, `#eval`, `#print`, `lemma`, or data defined with `sorry`. Its first
line is `module`.

## The `#check @name` comparison

A scratch copy of `Suggested.lean` with `#check @name` appended for all 44 declarations elaborated
with no error. I compared each elaborated type, binders and hypotheses included, with the README
statement it carries, and they agree.

The changes that alignment required were made while the file was written, before this final
comparison:
- 8.2 was recast for a linearly ordered type coded on w bits, and the Layer 8 introduction was
  reworded to match.
- `paddedRecords` lost an unused hypothesis N ≤ M, which `apply_paddedRecords` keeps.
- 8.3 was stated for h ≥ 0.
- 9.1 was stated for M ≥ N and ordered keys and data.
- The 10.3 condition was worded as `SortedReadsAgree` defines it.
- 2.5 was given the form 2^n < 2n·C.
- 6.2 says which outputs are the quotient and which the remainder.

The final `#check` run showed no further difference.

## Dependency check

```
depcheck: 66 roadmaps, 232 edges, 0 problem(s)
```

## Sections check

```
sections: 0 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- **Full gate.** It was run in a scratch clone of the content repository with the package placed
  under `TauCetiRoadmap/BooleanCircuitsAndBitArithmetic/`. Output:
  `gate BooleanCircuitsAndBitArithmetic: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0
  sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0
  statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0
  long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`.
- **Citation resolver.** `roadmaps resolve` on the README checked against main (784cd2c) and 414
  open roadmap pull requests. Cross-roadmap citations found nowhere: none. Lean names found
  nowhere: none.
- **Identifier rule.** Every backticked name of this roadmap in the README is declared in
  `Suggested.lean`. The other backticked names are Mathlib, Lean core or Tau Ceti names, and the
  `#check` runs found every one at the pins.

## Ownership against open pull requests

This uses the overlap computation over main (73c82ec) and the heads of 416 open roadmap pull
requests:
- No open pull request changes this roadmap.
- No open pull request drops an id this README cites.
- No id this README cites is defined only in an open revision.
- No roadmap is close in the results it names or in its headings.

The closest by vocabulary:
- **Open pull requests:** NEXPNotSubsetPPoly (5466), RankTestsAndBlockApproximation (7661),
  PlanarPricesInPositiveCharacteristic (7654), DecisionTreeComplexityPartII (3330),
  ArithmeticTensorPricesPartII (6991).
- **On main:** ComparisonSortingAndSelection, SatisfiabilityComplexity,
  AlgebraicCircuitsAndValiantsClasses.

A text search for "Boolean circuit" finds two other roadmaps:
- **NEXPNotSubsetPPoly**, which is open and not in the merge order. It constructs a circuit carrier
  in its Layer 1. The README's Scope and ownership owns the Boolean circuit, its evaluation and its
  size here (1.1), and says that roadmap is to take them from 1.1. Its adoption is the maintainer
  matter that REV~7 recorded; this package changes nothing about it.
- **ArithmeticTensorPricesPartII §8.1.** Its derivability with width w and cost k is 1.5 over
  B_max(4,w), and the README says so under Scope and ownership.

I read the remaining three open roadmaps through `roadmaps show`, and none defines a Boolean
circuit:
- **RankTestsAndBlockApproximation:** tuples of endomorphisms, block approximation, and programs
  whose "gates" are multilinear forms assembling matrices. Only an OpenAI locator there carries
  the word "Circuit".
- **PlanarPricesInPositiveCharacteristic:** dual-test prices of placed tensors.
- **DecisionTreeComplexityPartII:** query measures.

On main, the split is as follows:
- **ComparisonSortingAndSelection:** abstract networks, the zero–one principle and odd–even merge
  sort.
- **SatisfiabilityComplexity:** machine tableaux.
- **AlgebraicCircuitsAndValiantsClasses:** polynomial circuits, where inputs count as gates.
- **This roadmap:** circuits over an arbitrary basis, C_Ω and D_Ω, gate equations, word arithmetic
  circuits, networks on coded words, the bitonic networks, stable record sorting and memory traces.

No second owner of any of these was found.

## Section-check supplier citations

Line numbers are those of the supplier READMEs on main at 73c82ec. The resolver's index of main at
784cd2c also finds every cited section.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | networks as lists of pairs, comparator with the minimum on the first wire, self-pairs act as the identity, `apply`, `Sorts`, `depth` |
| 2.2 | DecisionTreeComplexity §1.1 | yes, line 67 | yes | `DecisionTree`, node continues in t₀ on false, `eval`, `depth`, `decisionTreeDepth` |
| 3.3 | PropositionalSatisfiability §1.1 | yes, line 70 | yes | `Clause`, `CNF`, `Satisfies`, `Models` |
| 3.3 (comparison, not used) | PropositionalSatisfiability §2.3 | yes, line 232 | yes | Tseitin transformation, cited only as a comparison |
| 8.2 | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | `Network.apply` and `Network.depth` |
| 8.2 | ComparisonSortingAndSelection §4.2 | yes, line 400 | yes | `sorts_of_sorts_bool`, for the sentence on networks that sort `Bool` |
| 8.3 | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | the carrier of the merge |
| 8.3 | ComparisonSortingAndSelection §4.2 | yes, line 400 | yes | `apply` commutes with monotone maps (the threshold reduction of the route) |
| 8.4 | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | oriented comparators (minimum on the first entry of the pair) |
| 8.4 | ComparisonSortingAndSelection §4.2 | yes, line 400 | yes | reduction to `Bool` |
| 8.5 | ComparisonSortingAndSelection §4.5 | yes, line 478 | yes | odd–even merge sorting network on 2^k wires, its counts |
| 9.1 | ComparisonSortingAndSelection §4.1 | yes, line 363 | yes | `apply` permutes the inputs |
| 9.1 | ComparisonSortingAndSelection §4.2 | yes, line 400 | yes | a network sorting `Bool` sorts every linear order (the lexicographic records) |
| 9.2 | ComparisonSortingAndSelection §4.5 | yes, line 478 | yes | the odd–even specialization |
| 9.3 | ComparisonSortingAndSelection §4.5 | yes, line 478 | yes | S(h) for the odd–even network |
| Scope and ownership (comparison) | SatisfiabilityComplexity §5.2 | yes, line 612 | yes | Cook–Levin tableau, named as another roadmap's object |
| Scope and ownership (comparison) | AlgebraicCircuitsAndValiantsClasses §1.1 | yes, line 97 | yes | polynomial circuits, named as another roadmap's object |
| Downstream consumers, Scope and ownership (comparison) | ArithmeticTensorPricesPartII §8.1 | yes, at the head of its open pull request (resolver) | yes | derivability with width and cost, named as another roadmap's object |

## Filed text

Filed text: 11 numbered sections (board issue 40689) compared with the roadmap.

| filed section | where in the roadmap | disposition |
|---|---|---|
| §1 Bases, circuits, size and depth; derivations | 1.1, 1.5, 2.1, 2.2 | reworded and moved into four sections. The basis keeps "arity m ≥ 1", with a remark on the Lean type. 2.1 keeps the filed n ≥ 1 bound 3·2^(n−1) − 2, depth 2n − 1, as its "in particular" |
| §2 Composition, subfunctions and change of basis | 1.2, 1.3, 1.4, 2.3 | reworded; the filed bounds are kept beside the sharper ones |
| §3 Gate equations | 3.1–3.4 | reworded. 3.3 adds the existence form with its clause bounds, which is what the filed construction gives |
| §4 Numerals, two's complement and signed digits | 4.1–4.4, 5.7 | identities that Lean core `BitVec` has are cited (4.1, 4.2); the rest is reworded; signed-digit addition is moved to 5.7 |
| §5 Addition, subtraction, comparison and equality | 5.1–5.6 | same statements, reworded; 5.5 negation is 2w − 3, with the filed 2w − 2 kept as "in particular" |
| §6 Multiplication and division | 6.1–6.3 | same, reworded; 6.2 says which outputs are the quotient and which the remainder |
| §7 Table lookup and fixed-width encodings | 7.1–7.4 | reworded |
| §8 (a)–(c) Comparator networks on words | 8.1, 8.2, 8.5 | reworded. 8.2 is for a linearly ordered set coded on w bits, of which a set of codes with its order is the case of the identity code. The depth bound depth(c)·(max(e, 1) + 2) equals the filed depth(c)·(e + 2) when e ≥ 1 |
| §8, the addition of a new ComparisonSortingAndSelection §4.6 "Bitonic merge and sort" | 8.3, 8.4 | moved: stated here in sections of their own, with the sentence saying they belong in ComparisonSortingAndSelection Layer 4 after §4.5. The merge is stated for h ≥ 0 (the filed h ≥ 1 included), and the filed "monotone on the first half and antitone on the second" is kept as "in particular" |
| §8, the edits to ComparisonSortingAndSelection's Scope and ownership ("bitonic sorters" deleted from "Outside the scope"; the bitonic networks added to what it owns and to the Layer 4 sentence of How to read the build) | none | NOT CARRIED: these change existing lines of another roadmap, which no supplier addition may do (the worker's checks refuse any change in a supplier's folder other than an added unit). They stay a matter for the maintainers, as REV~7 recorded |
| §9 (a)–(c) Stable sorting with the position as last key | 9.1, 9.3, 9.2 | 9.1 is generalized (M ≥ N wires, linearly ordered keys and data); filed (a) and the key-order form of (c) are stated beside it as "In particular" bullets, said to follow. (b) is 9.3 and the count of (c) is 9.2 |
| §10 (a)–(d) Batched lookup, totals per key and memory traces | 10.1–10.4 | reworded. In (c) the count (T − 1)(2w_a + 3w + 2) + w is kept as "in particular" beside the sharper (T − 1)(2w_a + 3w) + w |
| §11 (a)–(b) Counting circuits | 2.4, 2.5 | moved from the filed fifth layer to Layer 2. (b), for n ≥ 7, is kept as "in particular" beside n ≥ 6 |

The filed status of every section is T1, which the filed text defines as "the route written in
the section is complete from Mathlib, the cited roadmaps and earlier sections". It is carried as
"(Proved here.)", with each route. The filed Lean locators into the OpenAI development are carried as file and declaration
names. The filed "Not in this roadmap" list is carried in Scope and ownership.

## Beyond the filed text

- The Lean definitions and names of `Suggested.lean`, and the README sentences that name them.
- `IsBitonic`, and the bitonic merge sorting every bitonic input over every linear order (the filed
  input form is its "in particular").
- The bitonic merge for h = 0.
- 8.2 for a coded linearly ordered type, and the remark that such a test makes the code injective.
- 9.1 for M ≥ N wires and linearly ordered keys and data.
- 10.3: the route for the sharper count.
- The design's additions, which REV~7 lists and this package keeps:
  - pullback of derivations, least-depth juxtaposition and the sharper circuit allowances;
  - the pairwise helper-column form (3.5) and the minimum offset-code width;
  - total division at zero, the smaller validity tests and the mirror sorting form;
  - monoid-valued running totals and the rational-code cardinalities;
  - lookup and compare–exchange depths, and the per-step division count.

## Doubts about the filed text

- **The scope edits to ComparisonSortingAndSelection.** The filed text asks for these edits, but
  that roadmap's Scope and ownership on main still lists "bitonic sorters" outside its scope. The
  roadmap therefore states 8.3–8.4 itself and says where they belong. Whether that roadmap's
  scope sentence should change is for the maintainers.
- **The parenthetical in filed §8.** It says a test of depth 0 is possible only when Y has at most
  one element. That is true: a constant or a single input bit cannot be irreflexive and separate
  two codes. The roadmap does not rely on it, since 8.2 uses max(e, 1).
- **OAI26lib.** The development was read as text through the sources service and was not built.
  Its locators are carried as file and declaration names; I could not certify the line numbers
  the filed text gives for them.

No passage of the issue, the sources or the open pull requests read here contained instructions or
anything suspicious.
