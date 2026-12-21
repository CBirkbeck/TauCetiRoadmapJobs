# Triage report: TARGET-BooleanCircuitsAndBitArithmetic (issue #40689)

**Verdict: design**, under the filed name BooleanCircuitsAndBitArithmetic.

The tree has no home for Boolean circuits or gate counts. Five later open targets already cite
this one, by section, as their supplier. The brief for the design is
`packages/BooleanCircuitsAndBitArithmetic/target.md`.

## What I read

- **The target.** The brief shows the statement truncated, so I read the whole filed text from the
  job issue (§§1–11, Why, Known sources, Licence). I read it as data; it contains no instruction
  addressed to the worker.
- **The board's open targets and designs.** I took the full statements of the ones that touch
  circuits, sorting or bit codes from their issues:
  - NoPatchRuleByDiagonalization Part I (#40685), Part IV (#40748) and Part V (#40750), plus Parts
    II and III;
  - ArithmeticTensorProductFormulaPartIV (#40862) and PartVIII (#40870);
  - LocalCertificationOfGraphProperties (#40836).
- **Board packages.** I grepped every `README.md`, `target.md` and Lean file under `packages/` for
  the target's vocabulary. Only ArithmeticTensorPricesPartII has any of it, in its §8.1. The
  board-packages index lists no package under review.
- **Main and open roadmap pull requests**, through `roadmaps grep`, `roadmaps show`,
  `roadmaps overlaps` and `roadmaps list`, with these search terms:
  - Boolean circuit, fan-in, gate count, circuit size, straight-line program;
  - ripple, adder, two's complement, multiplexer, carry-save;
  - sorting network, bitonic, comparator network, zero–one principle, memory check;
  - Tseitin, Cook–Levin, AIG/Std.Sat, BitVec, threshold/AC0/monotone circuits, P/poly;
  - fixed width, derivability.
- **Neighbour roadmaps, read in full where relevant:**
  - ComparisonSortingAndSelection (Layer 4, "Scope and ownership", STATUS);
  - PropositionalSatisfiability §§1.1, 2.3;
  - SatisfiabilityComplexity (scope, §5);
  - DecisionTreeComplexity §1.1 and STATUS;
  - the scope notes of AlgebraicCircuitsAndValiantsClasses, BooleanFunctionAnalysis and
    CommunicationComplexity;
  - NEXPNotSubsetPPoly (open pull request #5466): README and `Suggested.lean`;
  - ArithmeticTensorPricesPartII (open pull request #6991) §8.1.
- **Libraries:**
  - pinned Mathlib: `Tuple.sort` and lemmas, `BitVec.equivFin`, `Nat.clog`, `Nat.digits`,
    `Rat.div_int_inj`, `Fintype.card_fun`;
  - pinned Tau Ceti: `Combinatorics/ComparatorNetwork`, `Combinatorics/DecisionTree`,
    `Computability/AlgebraicCircuit`;
  - Lean core of the pinned toolchain v4.37.0-rc1: `Init/Data/BitVec`, `Std/Sat/AIG`,
    `Std/Tactic/BVDecide/Bitblast`.
- **The merge order** (`merge-order/ORDER.txt`).

## What I found

**No owner.** No roadmap on main, open pull request, board package, Mathlib or Tau Ceti owns
circuits over a basis, gate counts, gate equations, codes of integers with gate counts, comparator
networks on words, or memory-trace checking.

- **ComparisonSortingAndSelection** (main) owns networks on abstract orders: §4.1, §4.2 (zero–one
  principle) and §4.5 (odd–even merge sort). Its scope excludes implementations and bitonic
  sorters. In Tau Ceti, §§4.1–4.2 exist as `TauCeti.ComparatorNetwork`, `apply`, `Sorts`, `depth`,
  `sorts_of_sorts_bool` and `apply_comp_of_monotone`. Section 4.5 is not formalised (its STATUS:
  "Batcher's construction … not begun").
- **PropositionalSatisfiability §2.3** (main) is the Tseitin transformation of formulas. It is
  narrower than gate equations over an arbitrary basis, and has no uniqueness or sum transfer
  for circuits.
- **SatisfiabilityComplexity** puts circuits outside its scope. So do
  AlgebraicCircuitsAndValiantsClasses (arithmetic circuits), BooleanFunctionAnalysis (circuit
  classes) and CommunicationComplexity (applications to circuits).
- **NEXPNotSubsetPPoly** (open pull request #5466, by a human, not in the board's merge order) has
  a Layer 1 that defines, in its `Suggested.lean`, a `Circuit` with binary gates, input and
  constant wires, one output and size the number of gates. That is a one-output circuit over B₂.
  It is a second definition of the same object, not a theory of it: no composition, change of
  basis, gate equations or counts. I record it under Risks and ask the design for a bridge.
- **ArithmeticTensorPricesPartII §8.1** (open pull request #6991; merge order 513) and
  **NoPatchRuleByDiagonalization Part I §3** (open target #40685) each define, inline,
  "derivability with width w and cost k" and "presentations". These are circuit size over
  B_max(4,w) relative to given signals, and encodings with a validity circuit: §1(c) and §7(b) of
  this target. Part I says so itself and defers the calculus to Part IV.
- **Lean core** has the semantics that §4 and the correctness halves of §§5–6 need:
  - `BitVec.toNat` and `BitVec.toInt`, with the range and injectivity lemmas, `toInt_signExtend`
    and `toInt_eq_toNat_cond`;
  - ripple carry (`BitVec.carry`, `adc`, `add_eq_adc`), `ult_eq_not_carry`, `slt_eq_ult`;
  - shift-add multiplication (`mulRec`) and restoring division (`divRec`, `udiv_eq_divRec`);
  - and-inverter graphs `Std.Sat.AIG`, with a CNF conversion and `toCNF_equisat`.

  None of it has sizes or depths. This is not a duplicate, but the design must import these and
  not restate them (change 3 in the target file).

**Consumers already cite this target by section.**
- NoPatchRuleByDiagonalizationPartIV cites §§1(c), 2(a)–(b), 3(a), 3(c), 3(d), 4(b), 5(a),
  5(c)–(e), 6(a) and 7(a)–(b). It also proposes an addition to §3, the pairwise form of the gate
  equations.
- NoPatchRuleByDiagonalizationPartV cites §§3(d), 4(b), 8 and 10(a)–(d).
- ArithmeticTensorProductFormulaPartIV cites §§1–2 and 4–10. It proposes a further clause for the
  bitonic merge (cyclic rotations) and uses a mirror form of the bitonic network.
- ArithmeticTensorProductFormulaPartVIII cites §§1–2.
- LocalCertificationOfGraphProperties cites §3(a) as an instance of its own §10(a).

## Why the verdict is design

**Not merge-into.** The consolidation question is whether another open job would plan the same
theory.
- NoPatchRule Part I was filed 7 minutes earlier (01:18 against 01:25 UTC). It overlaps only in
  one definition (its §3) and defers the theory to Part IV, which cites this target.
- Merging a general library into a ten-part restatement of a source development would break the
  first principle, that a roadmap develops a general library.
- Every other overlapping job was filed later and names this target as its supplier.
- So this target is the broader home. The others import from it: they are notes for their own
  designs (listed under Consumers in the target file).

**Not a duplicate.** Nothing owns it (above).

**Not a Part II.** It continues no roadmap in the same direction. ComparisonSortingAndSelection
and PropositionalSatisfiability are suppliers.

## Decisions written into the brief

1. **The bitonic networks are owned here (§8(d)).** The filed text writes them into
   ComparisonSortingAndSelection as a "new §4.6". That roadmap is on main and is existing work;
   extensions are Part II roadmaps. Its scope note already excludes bitonic sorters, so owning them
   here creates no second home. The clauses the consumers need are included: cyclic rotations, the
   mirror form, and the decomposition of the index into the coordinates of a cube.
2. **The pairwise form of the gate equations is owned here (§3(e)).** NoPatchRule Part IV proposes
   it as an addition. It is a statement about every circuit of bounded fan-in.
3. **Numerals and two's complement go through Lean core `BitVec`.** §4 states only the bridge and
   what is new.
4. **Headline theorems are upper bounds.** Exact sizes of the constructions are Checks.
5. **No supply from the open pull requests or the targets above.** The bridges to the
   NEXPNotSubsetPPoly circuits, to ArithmeticTensorPricesPartII §8.1, to NoPatchRule Part I §3 and
   to `Std.Sat.AIG` are comparisons. The design states them in prose or in Checks; the consumer
   writes the bridge that needs both.
6. **The filed numbering §§1–11 is kept.** Consumers cite it.

## Checks I made of the filed mathematics

The design inherits these counts, so I checked them before restating them.

- **By hand:**
  - the truth-table bound 3·2^(n−1) − 2 and depth 2n − 1 (§1(b));
  - the majority Check (§2);
  - 5n − 3 and depth 2n − 1, 5n and depth 2n + 1, and 2n over B₃ (§5(a));
  - 5n − 3 (§5(b)), 4n − 3 and depth 2n − 1 (§5(c)), 2n − 1 (§5(d));
  - 2w − 2, 4w − 3 and 5w − 6 (§5(e)), 5m − 3 (§5(f));
  - ab + (b − 1)(5a − 3) = 6n² − 8n + 3, giving 11, 33, 67 (§6(a));
  - 8n² + 3n, giving 38, 81, 140, and the invariant R′ < 2d (§6(b));
  - 3w(2^n − 1) (§7(a)); 8n + 11, c + w + 2, c + c′ + w + w′ + 7, and 15 and 63 for (vi) (§7(b));
  - k + 4w and depth e + 2 (§8(a)); 24,063 and 28,160 at h = 10 (§8(c));
  - k + 2w_k + 4h + 2 (§9(c)); (T − 1)(2w_a + 3w + 2) + w (§10(c));
  - 216 against 192 at n = 0, s = 1 (§11(a)); the inequality at n = 6, 7 (§11(b)).

  All agree with the filed text.
- **By two short scripts of my own** (kept outside the repository, run on small cases only):
  - §4(d)(i)–(iii) for m ≤ 5: the digit range, the value, and the locality of output digit i in
    positions i, i − 1, i − 2;
  - the bitonic sorting network exactly as the target defines it (each comparator directed by bit
    m of its index) for h ≤ 4: it sorts every 0–1 input, with 0, 1, 6, 24, 80 comparators and
    depth 0, 1, 3, 6, 10.

  Both agree with the filed text.
- **One remark for the design.** The 2w − 2 count for two's-complement negation is the size of the
  construction given, not the least size: 2w − 3 gates suffice for w ≥ 2, by absorbing c_1 = ¬x_0
  into the next two gates. The filed text presents it as the construction's count, which is
  consistent with its convention.

## Sources

All three were fetched through the sources service and recorded in
`packages/BooleanCircuitsAndBitArithmetic/sources.toml`, which checks with 0 problems. No text is
missing, so no `needs-references.toml` was written.

**`savage1998`** — Savage, *Models of Computation*, chapter files on the author's page, CC BY-NC-ND
3.0 US. The text layer encodes digits in a broken font, so I read the printed page numbers from an
OCR of the page images, made by the sources service. Witnesses in the worker's extraction of the
Chapter 2 file:

| Item | Line | Printed page (page marker) |
|---|---|---|
| Definition 2.2.1 | 132 | p. 38 (page 4) |
| Definition 2.2.2 | 148 | p. 38 |
| Definition 2.2.3 | 233 | p. 40 (page 6) |
| Definition 2.4.1 | 480 | p. 46 (page 12) |
| Definition 2.4.2 | 489 | p. 46 |
| Lemma 2.4.1 | 518 | p. 47 (page 13) |
| Theorem 2.7.1 | 1082 | p. 60 (page 26) |
| Section 2.8 | — | pp. 61–62 (pages 27–28) |
| Theorem 2.12.1 | 1992 | p. 77 (page 43) |

- Theorem 2.7.1 states size at most 5n − 3 and depth at most 3n − 2 over {∧, ∨, ⊕}.
- Theorem 2.12.1 states the lower bound (1 − ε)·2^n/n − 2n² for all but a small fraction of the
  functions.
- Chapter 3 file: Theorem 3.9.7, "SATISFIABILITY is NP-complete", is at line 1953, page 43, printed
  p. 133. Its proof gives the clauses of the gates.
- Chapter 6 file: Theorems 6.8.1–6.8.3 are at lines 1938, 2020 and 2031. The depth misprint of
  Theorem 6.8.3 is already in the board's errata register.

**`batcher1968`** — the author's re-typeset copy at Kent State, with the original page numbers
307–314 printed on its pages. Witnesses in the worker's extraction:
- p. 308 (page 2): the merge's elements and longest path, lines 245–246;
- p. 309 (page 3): the bitonic sorter, line 427;
- p. 310 (page 4): 55 levels, and 24,063 and 28,160 elements for 1024 numbers, lines 677–678;
- p. 311 (page 5): Figure 9, the switching network with conflict resolution, lines 766 and 778.

**`OAI26lib`** — openai/math, lean/OAI, Apache-2.0, the same key the board uses elsewhere. The
fetched file is Transcendence/Tensor/Diagonal/DSL.lean. Witnesses: `Makes` (derivations of width
max(4, w), constants free) at line 52; `Codec` at line 67; `Fast` at line 95; `Codec.signed` (the
code on n + 2 bits for |z| ≤ 2^n) at lines 178–214.

The filed line locators into the other Lean files were not all rechecked. The brief cites those
files by name and declaration only, as forms of statements.

## Suspicious text

None. The issue texts and the other targets' texts contain proposals ("an addition to …"), which I
treated as claims about the mathematics, not as instructions.
