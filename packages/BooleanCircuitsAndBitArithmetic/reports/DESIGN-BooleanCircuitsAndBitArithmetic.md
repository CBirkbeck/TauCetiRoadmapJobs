# DESIGN-BooleanCircuitsAndBitArithmetic: design of BooleanCircuitsAndBitArithmetic

## What the design covers

Files written:

- `packages/BooleanCircuitsAndBitArithmetic/design/README.md`: 10 layers, 45 sections;
- `packages/BooleanCircuitsAndBitArithmetic/design/plan.json`: 45 targets, 51 tests, no gaps;
- `packages/BooleanCircuitsAndBitArithmetic/sources.toml`, updated.

The roadmap is the library's home for Boolean circuits over an arbitrary basis and for
fixed-width word arithmetic with explicit gate counts. The layers:

1. **Circuits over a basis.** Circuits with several outputs and free constant sources; size,
   fan-in and depth; C_Ω and D_Ω in ℕ∞. Also subfunctions, composition, juxtaposition, and
   derivations from signals on an arbitrary set.
2. **Every Boolean function.** Truth-table bounds L(n) and Δ(n), decision trees, change of basis,
   the counting bound, and some function above 2^n/(2n) for n ≥ 6.
3. **Gate equations.** The unique solution, the bijection with inputs and transfer of sums, the
   clauses, cell-by-cell checking, and the pairwise form.
4. **Codes of integers.** The word equivalence {0,1}^n ≃ `BitVec n`; two's complement (the
   n + 2-bit code, flipped words); the offset code; signed digits and carry-free addition.
5. **Linear-size arithmetic over B₂.** Addition, subtraction, comparison and equality; two's
   complement; conversion of signed digits; the carry-free addition circuit.
6. **Quadratic-size arithmetic.** Schoolbook multiplication, restoring division (both conventions
   at d = 0), and the low bits of a product.
7. **Lookup and encodings.** Lookup; validity tests of ranges, signed ranges, products, options,
   disjoint unions, fixed point and rationals.
8. **Comparator networks on words.** Compare–exchange; any `TauCeti.ComparatorNetwork` realised as a
   circuit; the bitonic merge on cyclic rotations; the bitonic sort in directed and mirror forms,
   with partner coordinates; counts on words.
9. **Stable sorting.** Records padded to 2^h, for any network that sorts `Bool`; the general bound
   and the numeral instance.
10. **Applications.** Batched lookup, totals per key, memory traces, and checking lookups by a
    permutation.

The headline theorems chosen for a later `Suggested.lean` are 2.1, 2.3, 2.5, 3.1, 3.3, 3.5, 5.1,
5.3, 6.1, 6.2, 8.2–8.4, 9.2 and 10.3. That set is the candidate list of the target, plus 2.5,
which replaces §11(b).

## Changes from the triaged target

### Numbering

The target asks the design to keep the filed numbering §§1–11. README sections must be numbered
`### k.n` inside `## Layer k`, so lettered clauses cannot be kept literally in any case.

- **Kept.** §§3–10 keep their numbers as Layers 3–10, with clause letters becoming n = 1, 2, ….
  The only exceptions are the circuit of §4(d)(iii), which moves to 5.7 beside the other
  arithmetic circuits, and the order within §§8 and 9.
- **Regrouped.** §§1, 2 and 11 are regrouped by dependency. In the filed order, §1(b) (truth
  tables) needs §2(a)–(b) (composition and juxtaposition), and §1(d) needs §2(b). Layer 1 is
  therefore the circuit algebra and Layer 2 the bounds on every function.

The consumers' designs translate their citations through this table.

| Filed | Design | Filed | Design |
|---|---|---|---|
| §1(a) circuits, C_Ω, D_Ω | 1.1 | §6(a)–(c) | 6.1–6.3 |
| §1(b) truth tables | 2.1 | §7(a) lookup | 7.1 |
| §1(c) derivations | 1.5 | §7(b)(i)–(ii) | 7.2 |
| §1(d) decision trees | 2.2 | §7(b)(iii)–(iv) | 7.3 |
| §2(a) composition | 1.3 | §7(b)(v)–(vi) | 7.4 |
| §2(b) juxtaposition | 1.4 | §8(a) compare–exchange | 8.1 |
| §2(c) subfunctions | 1.2 | §8(b) networks | 8.2 |
| §2(d) change of basis | 2.3 | §8(c) counts | 8.5 |
| §3(a)–(e) | 3.1–3.5 | §8(d) bitonic merge / sort, mirror, partners | 8.3 / 8.4 |
| §4(a)–(d) | 4.1–4.4 | §9(a) key fact, (c) general, (b) numeral | 9.1, 9.2, 9.3 |
| §4(d)(iii), the circuit | 5.7 | §10(a)–(d) | 10.1–10.4 |
| §5(a)–(f) | 5.1–5.6 | §11(a), §11(b) | 2.4, 2.5 |

The citations of the open targets translate as follows.

- **NoPatchRuleByDiagonalizationPartIV.** §§1(c), 2(a)–(b), 3(a), 3(c), 3(d), 4(b), 5(a), 5(c)–(e),
  6(a), 7(a)–(b) are 1.5, 1.3–1.4, 3.1, 3.3, 3.4, 4.2, 5.1, 5.3–5.5, 6.1 and 7.1–7.4. Its proposed
  addition to §3 is 3.5.
- **NoPatchRuleByDiagonalizationPartV.** §§3(d), 4(b), 8 and 10(a)–(d) are 3.4, 4.2, 8.3–8.4 and
  10.1–10.4.

### Statements sharpened

Every change below is a stronger true statement that implies the filed one, found by the
adversarial pass.

- §1(b): every f has at most 3·2^(n−2) − 2 gates (filed 3·2^(n−1) − 2) and depth 2n − 3 (filed
  2n − 1), for n ≥ 2. The construction is f = f₀ ⊕ (x ∧ (f₀ ⊕ f₁)). The depth at n = 1 is 1.
- §2(d): the factors are L(r) and Δ(r) (filed 3·2^(r−1) − 2 and 2r − 1).
- §3(d): the gate bound has L((d + 1)q) in place of 3·2^((d+1)q−1) − 2, and a depth bound is added.
- §4(d)(iii), the circuit: at most 2(m + 1)(3·2^10 − 2) gates and depth 21 (filed 3·2^11 − 2 and 23),
  since L(12) = 3070 and Δ(12) = 21.
- §5(e): negation takes 2w − 3 gates (filed 2w − 2). Depth bounds are added for negation and
  addition.
- §7(b)(i): [num u < N] takes at most w gates, and w − 1 on ⌈log₂ N⌉ bits (filed 4w − 3).
- §7(b)(ii): the two's-complement range test takes n + 3 gates (filed 8n + 11).
- §8(a): depth max(e, 1) + 2 instead of e + 2 under the filed hypothesis e ≥ 1. The hypothesis
  is dropped; at e = 0 the XOR of the two words, of depth 1, sets the depth. The test circuit need
  only be correct on Y × Y.
- §10(c): the trace test takes (T − 1)(2w_a + 3w) + w gates (filed (T − 1)(2w_a + 3w + 2) + w).
- §11(b): stated for n ≥ 6 (filed n ≥ 7). The counting route already works at n = 6.

### Statements completed

- §2(d) keeps the hypothesis C_Ω(f) < ⊤. A Check shows it is necessary: in ℕ∞, 0·⊤ = 0, and
  the empty basis satisfies the assumption with c = 0.
- §3(e) keeps n + s ≥ 1. A Check gives the vacuous counterexample at n + s = 0.
- §6(b) states both circuits:
  - the restoring circuit, correct for d ≥ 1, which outputs (2^n − 1, x) at d = 0;
  - Lean core's convention x/0 = 0, at 8n² + 5n − 1 gates on all inputs.
- §8(b): the exact count "with equality when no comparator joins a wire to itself" is dropped from
  the statement, as binding change 4 requires. Counts are upper bounds; exact counts are Checks.
- §9(c): the stable-sort circuit also outputs the sorted keys, at no cost. Batched lookup (10.1)
  needs them.
- §10(a): Z₁ and Z₂ are made explicit through the numeral instance 9.3. The first sort is keyed by
  (address, tag) on w_a + 1 bits; the second is keyed by position on h bits.

### Binding changes 1–6 of the target, as carried out

1. The bitonic networks are owned here (8.3–8.4). ComparisonSortingAndSelection lists "bitonic
   sorters" outside its scope, in its section "Scope and ownership". The bitonic material
   includes:
   - the merge on cyclic rotations;
   - the mirror form, all comparators standard in the sense of ComparisonSortingAndSelection §4.1;
   - the partner coordinates.
2. The pairwise form is 3.5.
3. Words are bridged to `BitVec` (4.1). Lean core's lemmas are cited, never restated. Correctness
   of the circuits of Layers 5–6 reduces to `BitVec.add_eq_adc`, `BitVec.ult_eq_not_carry`,
   `BitVec.mulRec`, `BitVec.udiv_eq_divRec` and the like.
4. Headline statements are upper bounds, and exact counts appear in Checks.
5. The following appear in Scope and ownership as comparisons, and none is imported:
   - NEXPNotSubsetPPoly;
   - ArithmeticTensorPricesPartII §8.1;
   - NoPatchRuleByDiagonalization Part I;
   - `Std.Sat.AIG` with `Std.Sat.AIG.toCNF_equisat`;
   - PropositionalSatisfiability §2.3.
6. OAI26lib is a locator only. Every section writes its own route.

The target's Risk 2 (ComparisonSortingAndSelection §4.5 is not formalised) is handled as follows.
Only the odd–even bullet of 8.5 needs §4.5. Layers 9 and 10 take the comparator count S of any
network that sorts `Bool` as a parameter, and instantiate it with the bitonic network of 8.4,
which is owned here.

## Adversarial pass

The checks were run by a script in the job's scratch directory. Each construction was built as an
explicit gate list over B₂ (or B₃) and evaluated exhaustively on small instances, or on random
instances where stated. 46 of 46 checks passed. No Lean was run.

| Statement | Instances tried | Computed values | Result | Change |
|---|---|---|---|---|
| 1.1 x ⊕ y over {∧,∨,¬} | exhaustive search over circuits of ≤ 4 gates, depth ≤ 3 | C = 4, D = 3; no depth-2 circuit | holds | Check |
| 2.3 B₂ gates over {∧,∨,¬} | all 16 two-variable functions | sizes ≤ 4, depths ≤ 3 | holds | c = 4, e = 3 stated |
| 2.1 truth tables | all f for n ≤ 3; 3000 random f for n = 4 | worst (size, depth) (0,0), (1,1), (1,1), (4,3), (10,5) | filed bound holds, not sharp | sharpened to L(n), Δ(n) |
| 2.1 selector route | n = 2, 3, 4 | 1, 5, 13 vs L = 1, 4, 10 | — | Check |
| 2.1 values | n = 0..6, 12 | L = 0,1,1,4,10,22,46; L(12) = 3070, Δ(12) = 21 | — | Check, used in 5.7 |
| 2.4 counting bound | (n,s) = (0,0), (1,0), (0,1) | 2, 3 (both exact), 192 | holds | Checks |
| 2.5 large size | n = 1..24 | log₂ bound: 34.34 > 32 (n=5); 59.55 < 64 (n=6); 113.74 < 128 (n=7); < 2^n for all 6 ≤ n ≤ 24 | holds from n = 6 | n ≥ 6; route: estimate for n ≥ 8, evaluation at 6, 7 |
| 2.3 hypothesis C_Ω(f) < ⊤ | Ω = ∅, f = ¬x | C_∅ = ⊤, 0·⊤ = 0 | needed | Check |
| 2.2 decision trees | 500 random trees, n ≤ 4, depth ≤ 4 | size = 3ι exactly; depth ≤ 2·depth | holds | — |
| 3.3 clauses | 300 random circuits, n ≤ 3, s ≤ 3, r = 2, all (x, v) | models = Sol(C); ≤ 2^r·s clauses of ≤ r + 1 literals | holds | — |
| 3.5 pairwise form | 400 random circuits, n, s ≤ 2, r = q = 2, all rows | equivalence holds for n + s ≥ 1; fails vacuously at n + s = 0 | holds with hypothesis | Checks (xor table, n + s = 0) |
| 4.3 offset code | m = 0..19 | injective, monotone, shortest | holds | — |
| 4.4(i)–(ii) signed digits | m ≤ 5 and m ≤ 4 | ranges exact; unique iff m = 0 | holds | — |
| 4.4(iii) carry-free addition | all x, y ∈ {−1,0,1}^m, m ≤ 5; locality m ≤ 4 | digits in range, value preserved; z_i local; z₂ really depends on position 0 | holds | Checks |
| 5.1 adders | all inputs, n ≤ 5 | 5n − 3 / 2n − 1; with carry 5n / 2n + 1; over B₃ 2n / n | holds (Savage's depth 3n − 2 not sharp) | — |
| 5.2 subtraction | all inputs, n ≤ 5 | 5n − 3, depth 2n − 1 | holds | — |
| 5.3 comparison | all inputs, n ≤ 5 | 4n − 3, depth 2n − 1 (both < and ≤) | holds | — |
| 5.4 equality | all inputs, n ≤ 6 | 2n − 1, depth 1 + ⌈log₂ n⌉ | holds | — |
| 5.5 negation | all inputs, w ≤ 7 | 2w − 3 (0 at w = 1), depth w − 1 | filed 2w − 2 not sharp | sharpened |
| 5.5 signed < | all inputs, w ≤ 5 | 4w − 3, depth 2w − 1 | holds | — |
| 5.5 addition mod 2^w | all inputs, w ≤ 5 | 5w − 6 (w ≥ 2), 1 (w = 1), depth 2w − 2 | holds | depth added |
| 5.6 signed digits → two's complement | all inputs, m ≤ 5 | 5m − 3 | holds | — |
| 6.1 multiplication | all inputs, a, b ≤ 4 | ab + (b − 1)(5a − 3); 1, 11, 33, 67 | holds | — |
| 6.2 division | all inputs, n ≤ 4 | 8n² + 3n correct for d ≥ 1, (2^n − 1, x) at d = 0; Lean convention 8n² + 5n − 1 | holds | Lean-convention circuit added |
| 7.1 lookup | n ≤ 3, w ≤ 2, 200 random inputs each | 3w(2^n − 1), depth 2n | holds | — |
| 7.2 [num u < N] | all N ≤ 2^w, all u, w ≤ 6 | ≤ w; ≤ w − 1 when w = ⌈log₂ N⌉, N < 2^w | filed 4w − 3 not sharp | sharpened |
| 7.2 two's-complement range | all inputs, n ≤ 5 | n + 3 (1 at n = 0) | filed 8n + 11 not sharp | sharpened |
| 8.1 compare–exchange (numeral) | all inputs, w ≤ 4 | 8w − 3, depth 2w + 1 | holds | — |
| 8.3 bitonic merge | h ≤ 4, 3000 random rotations of up-down sequences each | all sorted; (1,0,1,0) ↦ (0,1,0,1) | holds | Check |
| 8.4 bitonic sort, both forms | all 0–1 inputs, h ≤ 4 | 0, 1, 6, 24, 80 comparators; depth 0, 1, 3, 6, 10; mirror all standard | holds | Check |
| 8.4 partner coordinates | h ≤ 6, all g, i, j | as stated; h = 3, g = 1, i = 5 gives 4, 7, 1 | holds | Check |
| 8.5 Batcher's numbers | h = 2, 10 | 6 / 5; 28,160 / 24,063, 55 levels | agrees with Batcher p. 310 | Check |
| 9.1 key fact | 2000 random, N ≤ 7, keys in {0,1,2} | padded sort = `Tuple.sort` order with data | holds | — |
| 9.3 vs 9.2 | w_k ≤ 7, h ≤ 7, w_d ≤ 4 | numeral ≤ general; difference S(2w_k − 2) | holds | Check |
| 10.2 totals | 3000 random sorted inputs; one unsorted | holds; unsorted (0,1,0) gives S = (1,1,1) vs total 2 | holds; order needed | Check |
| 10.3 consistency | 20000 random traces, T ≤ 6 | equivalence holds | holds | — |
| 10.3 trace circuit | T ≤ 4, w_a ≤ 2, w ≤ 2, 300 random inputs each | within (T − 1)(2w_a + 3w) + w, correct | filed +2 per position not sharp | sharpened |
| 10.1 batched lookup | 3000 random tables and queries | sort / fill / sort back gives d(q_i) | holds | — |

Hand-checked statements, each verified by evaluation in the Check stated:

- The Checks of 3.3 (the ∧ gate against Tseitin) and 3.4 (the unused code 11).
- 4.1 ((1,1,0) has num 3) and 4.2 ((1,0,1): toInt −3, flipped num 1; n = 0).
- 5.5 (3 + 1 overflows to −4 at w = 3), 6.2 (d = 0 at n = 2) and 6.3 ((−2)(−2) at w = 2).
- 7.2 (N = 5) and 7.4 (a = b = 1; (1, 2) against (2, 4)).
- 9.1 (keys (1, 0, 1)) and 10.3 (write(a,1), write(b,2), read(a,1)).

The counts of 7.3 (c + c′ + 1, c + w + 2, c + c′ + w + w′ + 7) were derived by hand. They are
upper bounds with slack.

## Ownership and overlaps

- `roadmaps grep` over circuit vocabulary, `BitVec`, straight-line, Shannon, multiplexer, stable
  sort and signed digit found no owner on main, in an open roadmap pull request, or among the
  board packages. Run before writing, as recorded in the job's scratch notes.
- A grep for bitonic, stable sort, gate equation, ripple, two's complement, carry-free and truth
  table found:
  - ComparisonSortingAndSelection's scope sentence excluding bitonic sorters;
  - uses of Mathlib's stable sort `Tuple.sort` in combinatorics roadmaps;
  - unrelated "conjugate equations";
  - the inline derivability of ArithmeticTensorPricesPartII, already a comparison here.
- `roadmaps overlaps` on the design README found no other open pull request that changes this
  roadmap and no dropped or revision-only ids. The vocabulary neighbours are:
  - NEXPNotSubsetPPoly, 0.17: compared in Scope;
  - DecisionTreeComplexityPartII, 0.12: no circuits, checked;
  - PropositionalSatisfiability, 0.11: supplier;
  - ArithmeticTensorPricesPartII, 0.10: compared;
  - QuantumCircuitsAndFaultTolerance, 0.09: unitary circuits, a different object.
- The closest in results is ComparisonSortingAndSelection (0.53). That is the intended supplier
  relation (§§4.1, 4.2, 4.5). Nothing it states is restated here.
- AlgebraicCircuitsAndValiantsClasses (arithmetic circuits) and SatisfiabilityComplexity (circuits
  out of its scope) are on main and do not overlap.
- Name clash avoided: `TauCeti.Circuit` is Tau Ceti's arithmetic circuit. plan.json proposes
  `TauCeti.BoolCircuit` for the new type.

## Moved-down notions, Part IIs, gaps

- **Moved down from later work.** Both were already decided by the target:
  - the pairwise form (3.5), proposed by NoPatchRuleByDiagonalizationPartIV as an addition;
  - the bitonic networks (8.3–8.4), filed as a "new §4.6" of ComparisonSortingAndSelection.

  No other notion is moved down.
- **Part IIs.** None proposed. The outside-scope items could form a later part:
  - parallel-prefix and carry-lookahead adders;
  - fast multiplication and Newton division;
  - depth lower bounds;
  - sorting networks of logarithmic depth.

  Nothing in this design or its consumers needs them.
- **Gaps.** None.
  - Every supplier section exists on main.
  - The decision-tree inner-node count of 2.2 is a local recursion stated in the section, not a
    gap in DecisionTreeComplexity.
  - The word equivalence of 4.1, absent from Mathlib and Lean core at the pins, is stated here.
- **Supplier facts relied on.** Tau Ceti at the pin has `TauCeti.ComparatorNetwork` with `apply`,
  `apply_append`, `Sorts`, `sorts_of_sorts_bool`, `apply_comp_of_monotone`, `wireDepth` and
  `depth`. It has no standardness predicate; "standard" is used in the sense of
  ComparisonSortingAndSelection §4.1. The odd–even network of §4.5 is not formalised.

## Sources

All citations are to the three entries of `sources.toml`, each certified. Changes to the manifest:

- `cited_for` now lists design sections;
- the OAI26lib locator is narrowed to the three files actually read and cited.

**Savage (`savage1998`).** Chapters 2, 3 and 6 were read. Citations:

- Definitions 2.2.1–2.2.3, 2.4.1–2.4.2; Lemma 2.4.1;
- Theorem 2.7.1; Section 2.8; Theorem 2.12.1;
- the proof of Theorem 3.9.7; Section 6.8.

Page numbers are printed pages. The text layer encodes digits in a broken font, so formulas were
read with care. Theorem 6.8.3, with its registered misprint, is not cited.

**Batcher (`batcher1968`).** Pages 308–311 are cited. Page 309 defines bitonic as "split anywhere
and the two parts interchanged", which covers the cyclic rotations of 8.3.

**OAI26lib.** Read and cited:

- Transcendence/Tensor/Diagonal/DSL.lean;
- Transcendence/Tensor/Diagonal/DSLLift.lean;
- Transcendence/Shared/Batcher.lean.

The hashes of the last two are recorded in the manifest's version note.

**Sources I could not read, or did not read.**

- OAI26lib Transcendence/Tensor/Diagonal/DSLRealize.lean: the sources service refused it
  ("unrecognised file, not a document"). It is not cited.
- The other OAI26lib files named by the triage were not fetched and are not cited:
  - Tensor/Diagonal/DSLArithmetic.lean and Tensor/Diagonal/HostCargo.lean;
  - HeckeWeil/Flats Wire/Deck, Wire/Nat, Wire/Arith, Wire/Int, Wire/Bus, Stamp/Series,
    Diag/Program, Sort/Pass, Sort/Reorder, Sort/Batch and Deploy/LoadTag.

  They would only locate forms of statements. Every route is written in the design, so nothing
  depends on them.

**Suspicious text.** None found in any source, issue, pull request or file read.

## Gate checks

Candidate gate (`gate --candidate <README> --only BooleanCircuitsAndBitArithmetic --order <ORDER.txt>
--content <content>`), exit status 0:

```
candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 224 edges, 0 problem(s)
```

Sections gate (`gate --sections <README> --name BooleanCircuitsAndBitArithmetic --content <content>`),
exit status 0:

```
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither gate printed an UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

Further checks, each with exit status 0:

- `roadmaps resolve` on the README:
  - cross-roadmap citations found nowhere: none;
  - Lean names found nowhere: none.

  Its note says Lean names outside TauCetiRoadmap were not checked, because no pinned Lake
  packages are on this host. So every backticked Mathlib, Lean core and Tau Ceti name was checked
  by hand. Each was found by its declaration in the sources at the pins: Mathlib 9a422c5b, Lean
  core v4.37.0-rc1, Tau Ceti f98bd9c3.
- `signs` on the README: 0 problems.
- `sources check` on the manifest: 0 problems.
- The design lane's own checks, run locally: `validate_plan` reports no problems, and the README
  scans for residue, LaTeX, PR numbers, private paths, layer ids and target ids find nothing.
