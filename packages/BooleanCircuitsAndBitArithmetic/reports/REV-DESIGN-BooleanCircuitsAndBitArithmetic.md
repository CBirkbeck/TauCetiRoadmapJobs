<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41223#issuecomment-7910056968 -->
Review (claude) of 922a6ae

Verdict: needs_changes

**Source independence:** 10 passages compared with 3 sources (1.1, 1.2, 1.3, 2.5, 3.3, 5.1 with savage1998; 8.3, 8.5 with batcher1968; 1.5 and 3.5 with the docstrings of OAI26lib), one shared run of seven words (N01), none longer; largest share savage1998 and OAI26lib, 8 each of 20 locators; contents compared with savage1998 Chapter 2: independent.

**Research link:** Layers 1, 2, 5 and 6 are the circuit model, ripple adder and counting bound of Savage 1998 (Chapter 2), Layer 8 Batcher's 1968 bitonic sorter; 1.5, 3.5 and Layers 9–10 are forms used by the openai/math development and ArithmeticTensorPricesPartII §8.1. Rests on the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for 3.5 and Layers 9–10, whose forms are in openai/math (read). Other tests pass: theoretical computer science; circuits, adder, counting bound in Savage (Addison-Wesley 1998, publisher from the manifest); bitonic sorter in Batcher (AFIPS Conf. Proc. 32, 1968, running heads read); the explicit constants are proved here.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The Summary states the pairwise form and the adder and comparison bounds without the hypotheses their sections carry, and each is false without them

   A reader who takes the headline theorems from the Summary, as the package stage will when it writes the acceptance statements, gets three statements that fail at the smallest instance.

   The Summary's bullet on gate equations (lines 21–24) says that, for one output, a row is accepted exactly when it agrees with an accepted row in every pair of columns. Section 3.5 assumes `n + s ≥ 1`, and its own second Check (line 441) shows why: for the circuit with no input, no gate and output 0 the table is empty, the empty row agrees vacuously on every pair of columns, and it is not accepted. The Summary's bullet on arithmetic (lines 25–28) gives `5n − 3` gates and depth `2n − 1` for addition and `4n − 3` gates for comparison with no condition on n; at n = 0 these are −3, −1 and −3, and no circuit has a negative number of gates. Sections 5.1 and 5.3 say `n ≥ 1`.

   The smallest change: in the gate-equations bullet add "for a circuit with at least one input or gate", and in the arithmetic bullet add "for n ≥ 1". With these the Check at `n + s = 0` and the value n = 0 are excluded and the bullets say what 3.5, 5.1 and 5.3 say.

2. **F02** (P2) The bound for the order of rationals in 7.4 has no range for a and b, and at b = 0 it is negative

   In the bullet on rationals of 7.4 (lines 778–782) neither a nor b is quantified; the "a, b ≥ 0" of the fixed-point bullet above it is the only range in the section. At b = 0 the stated bound `2(W·b + (b − 1)(5W − 3)) + 4W − 3` with W = a + 1 equals `−6a − 3`, so the sentence "the order has a circuit with at most that many gates" is false (the set of rationals is empty there, since no r has 1 ≤ r < 1, but a circuit still has at least 0 gates). The route also needs b ≥ 1 on its own account: it multiplies by a word of length b with 6.1, which is stated for lengths at least 1.

   For b ≥ 1 and a ≥ 0 I checked the bound: `|p·r′| < 2^a·2^b = 2^(W−1)`, so the W low bits of the product of the sign-extended p (W bits) by r′ (b bits) are the two's-complement word of p·r′; each product is 6.1 with lengths (W, b), `W·b + (b − 1)(5W − 3)` gates; the signed comparison is `4W − 3` (5.5). The smallest change is to open the bullet with "For a ≥ 0 and b ≥ 1".

**Summary.** The design needs changes, but only small ones: two statements are false at a degenerate parameter because a range hypothesis is missing (the Summary's versions of 3.5, 5.1 and 5.3, and the rational order of 7.4). Every other statement I recomputed holds, the fifteen sampled targets agree with their sources, and every cited library declaration and supplier section exists where it is cited. There are five small corrections and three format notes, none blocking.

## C01 — The comparison with NEXPNotSubsetPPoly says more than that roadmap states

Scope and ownership (lines 1109–1110) says that a one-output circuit over B₂ "is the circuit that NEXPNotSubsetPPoly plans, with the same value and size". That roadmap's Conventions define a Boolean circuit as a finite acyclic circuit with a designated output whose size is its number of gates, and its Layer 1 asks to "define and check finite Boolean circuits"; it names no basis, and its Checks (the identity needs no gate, negation needs one, constants are representable on zero inputs) are satisfied by 1.1 over any basis containing negation. So the sentence attributes a choice (B₂) the other text does not make. It would be accurate to say that 1.1 with one output, over a basis containing negation, satisfies the Checks of that roadmap's Layer 1, and that the basis is not fixed there.

## C02 — The consumers named in "Downstream consumers" and in the scope cannot be read anywhere, and two sentences state facts about them

NoPatchRuleByDiagonalization (Parts I, IV, V), ArithmeticTensorProductFormulaPartIV and PartVIII and LocalCertificationOfGraphProperties are not on main, not among the open roadmap pull requests, and have no package on the board (only ArithmeticTensorProductFormula itself has one). The lines 1071–1083 and 1111–1113 nevertheless say what these roadmaps contain ("its triangular systems over a well-founded relation", "the derivability with width w and cost k of … Part I, is 1.5 over B_max(4,w)") and give "the roadmap that uses both" the bridge. A reader cannot check any of it. Say that these are planned roadmaps and what each is expected to take from this one, and keep the one comparison that can be read: ArithmeticTensorPricesPartII §8.1, whose derivability (a step adds a Boolean function of at most max(4, w) bits at hand, constants free) I compared with 1.5 and found to be the case Ω = B_max(4,w).

## C03 — Layers 9 and 10 are marked "Proved here" although the Lean development the README uses as a locator has forms of them

The Conventions define "Proved here" as "no source states the statement or the count". The openai/math library, cited elsewhere as OAI26lib, has in lean/OAI/NumberTheory/HeckeWeil/Flats the files Sort/Reorder.lean (reordering by `Tuple.sort` of keys, and a statement that original entries preceding all padding by key come out in sorted order), Sort/Batch.lean (forward fill from the last available entry and delivery from an earlier equal key) and Deploy/LoadTag.lean (a test of permutation-call records with an "increasing" condition and consistent values across ties). I read their declaration headers only. These are forms of 9.1, 10.1 and 10.4. Either add them as locators, as 3.5 and 8.4 do for their files (and to the manifest), or word the convention as "no refereed source".

## C04 — The codes of 7.3 are not the constructions `Codec.option` and `Codec.sum` it points to

7.3 codes `Y ∪ {⊥}` with flag 0 for an element and 1 for ⊥, and the disjoint union on `1 + max(w, w′)` bits by a tag and zero padding, and then cites "the constructions Codec.prod, Codec.option and Codec.sum" (lines 767–768). In Tensor/Diagonal/DSL.lean the option code has flag `isSome` (1 for an element), and `Codec.sum` is the restriction of the product of the two option codes, on `2 + w + w′` bits. The gate counts of 7.3 are for the README's codes (I recounted them: at most `c + w + 2` and at most `c + c′ + |w − w′| + 4`, within the stated bounds), so nothing is false; but a consumer that identifies its presentations with 7.3 gets other words. Say that the library codes the same sets differently, or state the counts for its codes.

## C05 — 8.3 and 9.1 list §8.2 as a need, though neither statement nor route uses circuits

The bitonic merge (8.3) and the key fact (9.1) are statements about comparator networks on a linear order; their routes use `TauCeti.ComparatorNetwork.apply_comp_of_monotone`, the zero–one principle and `Tuple.eq_sort_iff`. Section 8.2 (networks realised as circuits over B₂, which needs 8.1, 5.3 and the adder chain) enters neither. As written, the bitonic networks are scheduled behind Layers 4 and 5 for no reason. Drop §8.2 from the two needs lines and from the Dependencies sentences of Layers 8 and 9 (8.4 then stands on 8.3 and the supplier alone; 9.1 on the libraries and ComparisonSortingAndSelection §4.2). In the same way 2.5 uses 2.1 only in its second Check.

## N01 — In 8.3 the description of Batcher's definition shares a run of seven words with the source ("split anywhere and the two parts interchanged", batcher1968 line 366); "and remains so under every cyclic rotation" says the same in the README's own terms.

## N02 — "Later:" in Downstream consumers (line 1082) is a process word, and "toolchain v4.37.0-rc1" in the supplier contracts (line 1136) dates the text; the pin is recorded by the repository.

## N03 — 3.3 writes the variables as `x_1, …, x_n` while 1.1 indexes inputs by i < n; and 1.1 could say in a clause that its depth (largest depth of an output) differs from Savage's Definition 2.2.3 (longest path in the circuit) on circuits with unused gates, the least depth being the same.

## Verified sound

**Sources, the seeded sample (15 targets) and every locator of the README.** Printed pages were read from running heads.

- 1.1: Savage, Definitions 2.2.1 and 2.2.2 on p. 38 (savage1998 lines 132, 148), 2.2.3 on p. 40 (line 233): straight-line programs with input, output and computation steps, basis, fan-in, size, depth, C_Ω and D_Ω. The README's differences (constants free) are stated. OAI26lib DSL.lean `Makes` (line 52): steps of arity at most `max 4 w`, constants available free. Agrees.
- 1.2: Definition 2.4.2 (p. 46, line 489) and Lemma 2.4.1 (p. 47, line 518). Agrees; the README's repetition of outputs is its own extension and is not attributed.
- 1.3: Definition 2.4.1 and the two inequalities after it (p. 46, lines 480–487). Agrees.
- 2.2, 3.4, 4.4, 5.6, 6.1, 6.3, 7.1, 9.1: "Proved here"; no locator to check (for 9.1 see C03). Statements recomputed (table below).
- 3.3: Savage, Theorem 3.9.7 and its proof, p. 133 (chapter 3 file, line 1953 and the table of clauses after it): clauses per step for the standard basis and equisatisfiability. Agrees. PropositionalSatisfiability §§1.1 and 2.3 on main read; the three clauses of an `and` in §2.3 are those of the Check.
- 7.2: OAI26lib DSL.lean `Codec` (line 67) and `Fast` (line 95). Agrees.
- 8.2: no source; Tau Ceti declarations opened (below).
- 8.4: Batcher p. 309 (batcher1968 lines 363–370, 425–431: definition, `p·2^(p−1)` elements in p levels) and p. 310 (lines 548–565: `(p² + p)·2^(p−2)` elements, `p(p + 1)/2` levels; line 677: 24,063 and 28,160 elements and 55 levels for 1024 numbers). Savage §6.8 read (Theorems 6.8.1–6.8.3). OAI26lib Shared/Batcher.lean: `merge`, `sort`, `pulse`, `sort_bits`, `sort_monotone`, `partner`, `partner_local`, `partner_cross`, `phaseDirection`, `Layer.minSel` all present.
- Further locators: Theorem 2.7.1, p. 60 (line 1082: size `5n − 3`, depth `3n − 2` over {∧, ∨, ⊕}); Section 2.8, pp. 61–62 (line 1146); Theorem 2.12.1, p. 77 (line 1992: fraction at least `1 − 2^(−(ε/2)·2^n)` of size at least `(2^n/n)(1 − ε) − 2n²`, standard basis); Batcher p. 311, Figure 9 (line 778); DSL.lean `Codec.signed` (line 191, index `Fin (n+2)`, bits of z with `|z| ≤ 2^n`), `weaken`, `trans`, `union`; DSLLift.lean `JointPairs` (line 139) and `lift` (line 205). All agree. No locator was flagged by the author as unverified.

**Adversarial pass.** Values computed by me (by hand, or by a short script for the rows marked s).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Check, ⊕ over {∧,∨,¬} (s) | all circuits of ≤ 4 gates; all formulas of depth ≤ 3 | least size 4 (also for its complement), least depth 3; 14 of 16 functions at depth ≤ 2 | holds | none |
| 1.1 zero size and depth | p = 0; unused gates | outputs are sources in both cases | holds | none |
| 1.2, 1.3 Checks | x ⊕ x; ¬∘¬ | C = 0 < 1; C = 0 < 2 | hold | none |
| 2.1 L, Δ | n = 2, 3, 4, 7, 12; recursion | L = 1, 4, 10, 94, 3070; Δ = 1, 3, 5, 11, 21; `2L(n−1)+2 = L(n)`, `Δ(n−1)+2 = Δ(n)` | holds | none |
| 2.2 decision trees | leaf; one node; t₀ on false | 0 gates; 3 gates, depth 2; `sel(x_i, f₀, f₁)` picks f₀ at 0, as `DecisionTree.eval` | holds | none |
| 2.3 change of basis (s) | 16 functions over {∧,∨,¬}; Ω = ∅ | sizes ≤ 4, depths ≤ 3 with one circuit each; `0·⊤ = 0` | holds with `C_Ω(f) < ⊤` | none |
| 2.4, 2.5 (s) | (n,s) = (0,0), (1,0), (0,1); n = 5…39 | 2, 3, 192; log₂ of bound 34.34 > 32, 59.55 < 64, 113.74 < 128, 217.3 < 256; below `2^n` for 6 ≤ n < 40 | holds from n = 6 | none |
| 3.1–3.3 | one ∧ gate; constant argument; repeated argument | four clauses as in the Check; clause dropped or shortened; tautological clause, models unchanged | holds | none |
| 3.4 | non-code in an argument cell | rejected by that cell's own check, since `e(δ(…))` is a code | holds | none |
| 3.5 | ⊕ gate, q = 2; output constant 0; n + s = 0 | row (1,1,(1,0)) fails the pair (x₁, y₁); empty table rejects all; empty row passes vacuously | holds with n + s ≥ 1 | Summary: R01 |
| 4.2 | w = 3, (1,0,1); n = 0 | toInt −3, flipped num 1 = −3 + 4; lengths 1 give 0, −1 only | holds | none |
| 4.4(iii) | x = (1,1), y = (1,0); (1,0) + (0,1); all sign cases of (t_i, u_i) | z = (0,0,1); z = (1,−1,1); t_i = 1 forces s_(i−1) ≥ 1, which excludes u_i = 1 | holds | none |
| 5.1–5.3 | n = 1, 2; carry-in; n = 0 | 2 and 7 gates, depth 1 and 3; 5n, depth 2n + 1; comparison 1 gate at n = 1; −3 at n = 0 | hold for n ≥ 1 | Summary: R01 |
| 5.5, 5.6 | w = 1, 2, 3; borrow as top bit | negation 0, 1, 3 gates; sum mod 4 in 4 gates; `low − 2^m·b = num p − num q` | hold | none |
| 6.1 | (a,b) = (1,1), (2,2), (3,3), (4,4); b = 1 | 1, 11, 33, 67; running sum has a + j bits, each addition a bits | holds | none |
| 6.2 | per step; d = 0 | at most `(5n + 2) + 3n + 1` gates per step; outputs `(2^n − 1, x)`; mask adds `2n − 1` | holds | none |
| 6.3 | w = 2 | 3·3 = 1 mod 4, toInt 1; 2·2 = 0 mod 4, 4 out of range | holds | none |
| 7.1 | n = 0, 1 | 0 gates; one selector, 3w gates, depth 2 | holds | none |
| 7.2 | N = 5, w = 3; N = 2^(w−1); w = 1; n = 0, 1 | 2 gates; 1 gate; 1 gate; signed test 1 gate and 4 = n + 3 gates | holds | none |
| 7.4 rationals | b = 0; b ≥ 1 | bound `−6a − 3`; bound as stated | false at b = 0 | R02 |
| 8.1 | numeral order, w = 1 | 5 gates, depth 3; `a = 1` gives min = v | holds | none |
| 8.2 | comparator (i,i); depth | no gate; depth adds `max(e,1) + 2` per `wireDepth` step | holds | none |
| 8.3 (s) | all cyclic intervals of ones, h ≤ 4; 2000 random rotations of up–down sequences per h | all sorted; `h·2^(h−1)` comparators; (1,0,1,0) ↦ (0,1,0,1) | holds | none |
| 8.4 (s) | both forms, all 0–1 inputs, h ≤ 4; i = 5, g = 1 | sorted; 0, 1, 6, 24, 80 comparators, depth 0, 1, 3, 6, 10; mirror form standard, directed form not; partners 4, 7, 1 | holds | none |
| 8.5 | h = 2, 10 | 5 and 6; 24,063 and 28,160; depth 55 | holds | none |
| 9.1–9.3 | keys (1,0,1); N = 1; w_k = 1, N = 4, w_d = 1 | σ = (1,0,2); h = 0 costs no gate; record test `k + 2w_k + 4h + 2` exactly; 6·33 = 198 | hold | none |
| 10.1 | record widths | `L = w_a + h + 2` and `2h + 1`, as in Z₁, Z₂ | holds | none |
| 10.2–10.4 | keys (0,1,0); the three-operation trace; pair count | S = (1,1,1) against total 2; unstable order reads 0; `2w_a + 3w − 1` per pair plus one conjunction, w for the first | hold | none |

**Library declarations opened at the pins.** Tau Ceti: `TauCeti.ComparatorNetwork`, `comparator` (minimum on the first wire, nothing when the wires agree), `apply`, `apply_append`, `Sorts`, `sorts_of_sorts_bool`, `apply_comp_of_monotone` (Combinatorics/ComparatorNetwork/Basic.lean), `wireDepth`, `depth` (…/Depth.lean); `TauCeti.DecisionTree` with `eval`, `depth`, `decisionTreeDepth`, `decisionTreeDepth_le_iff` (Combinatorics/DecisionTree/Basic.lean); `TauCeti.Propositional.Clause`, `CNF`, `Models`, `Satisfiable` (Logic/Propositional/Clause.lean). Mathlib: `Tuple.sort`, `Tuple.monotone_sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort`, `IsStable`, `finTwoEquiv`, `finFunctionFinEquiv`, `finFunctionFinEquiv_apply`, `BitVec.equivFin`, `finProdFinEquiv`, `Nat.clog_le_iff_le_pow`, `Nat.le_pow_clog`, `Rat.div_int_inj`, `Fintype.card_fun`, `Equiv.sum_comp`. Lean core at the toolchain of the pin: all 29 `BitVec` names of the contracts, the three `Int` lemmas and `Std.Sat.AIG.toCNF_equisat` exist (Init/Data/BitVec/Bitblast.lean, Lemmas.lean, Bootstrap.lean, Basic.lean; Std/Sat/AIG/CNF.lean). The pinned Tau Ceti and Mathlib have no Boolean circuit type and no bitonic network; Tau Ceti's `Circuit` is the arithmetic one.

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 8.2, 8.3, 8.4 | ComparisonSortingAndSelection §4.1 | yes, on main | yes | networks, `apply`, `wireDepth`, `depth`, `IsStandard`; (i, i) does nothing |
| 8.2, 8.3, 8.4 | ComparisonSortingAndSelection §4.2 | yes, on main | yes | monotone maps commute; zero–one principle; threshold maps in its route |
| 8.5 | ComparisonSortingAndSelection §4.5 | yes, on main | yes | `(k² − k + 4)·2^(k−2) − 1` comparators for k ≥ 2, depth `k(k+1)/2`, sorts `Bool` |
| 3.3 | PropositionalSatisfiability §1.1 | yes, on main and at its open revision | yes | clauses, CNF, models, satisfiability |
| 3.3 (comparison) | PropositionalSatisfiability §2.3 | yes, on main and at its open revision | yes | Tseitin clauses and `models_tseitin_iff` |
| 2.2 | DecisionTreeComplexity §1.1 | yes, on main | yes | trees, `eval`, `depth`, D(f) |

**Dependency check.**

    candidate: BooleanCircuitsAndBitArithmetic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 63 roadmaps, 224 edges, 0 problem(s)

**Section check.**

    sections: 0 finding(s) against c63af7579f3d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. No supplier gap and no supplier addition.

**Duplication and ownership.** Searched the roadmaps on main and the open pull requests by object (Boolean circuit, straight-line program, circuit size, ripple and carry-lookahead adders, bitonic, stable sort, circuit satisfiability, signed digits, two's complement). ComparisonSortingAndSelection excludes bitonic sorters in its scope, so 8.3–8.4 have one owner. The only other text that plans Boolean circuits is the open roadmap NEXPNotSubsetPPoly, Layer 1, which names no basis, no sources and no sections; this roadmap is the owner of the carrier because it is the general definition (any basis, several outputs) and that Layer 1 has nothing a citation could rest on (see C01 and the note to the human reviewers). ArithmeticTensorPricesPartII §8.1 defines derivability inline as part of one theorem's hypotheses; 1.5 is its general form and nothing is imported. Moved down, as the target decided: the pairwise form 3.5 and the bitonic networks 8.3–8.4.

Overlap check: read NEXPNotSubsetPPoly, DecisionTreeComplexityPartII, PropositionalSatisfiability, ArithmeticTensorPricesPartII, QuantumCircuitsAndFaultTolerance, ComparisonSortingAndSelection, SatisfiabilityComplexity, AlgebraicCircuitsAndValiantsClasses; shared objects: one-output Boolean circuits with NEXPNotSubsetPPoly Layer 1 (owner: this roadmap, 1.1); comparator networks and the odd–even merge sort (owner: ComparisonSortingAndSelection §§4.1, 4.2, 4.5); clauses and the Tseitin transformation (owner: PropositionalSatisfiability §§1.1, 2.3); decision trees (owner: DecisionTreeComplexity §1.1).

**Completeness and organisation.** Every section has a needs line and every layer its Dependencies; every Check I evaluated is true and can fail for a wrong variant. The layers are not a source's chapters: Savage's Chapter 2 runs programs, normal forms, reductions, specialised circuits, prefix computations, addition, subtraction, multiplication, division, symmetric functions, lower bounds, upper bounds; here the bounds for every function are Layer 2, gate equations (his Chapter 3) Layer 3, and Layers 5–6 keep the order addition, subtraction, multiplication, division only because 5.2 needs 5.1, 6.1 needs 5.1 and 6.2 needs 5.2.

**Headline theorems.** From the Summary: 2.1, 2.5, 2.3, 3.1, 3.3, 3.5, 5.1, 5.3, 6.1, 6.2, 8.2, 8.3, 8.4, 9.2, 10.3. A design has no `Suggested.lean`; this lane does not elaborate, and nothing was elaborated. For the package stage: all of these need the circuit type of 1.1, a definition with a real body on `Fin n → Bool`, so each is statable once that definition is written.

Downstream use: derivability with width w and cost k (ArithmeticTensorPricesPartII §8.1; OAI26lib `Makes`), 4 clauses: signals on a set Σ → 1.5; steps of arity at most max(4, w) → 1.5 with Ω = B_max(4,w), Conventions; constants free → 1.1; laws weaken, trans, union → 1.5 Laws.
Downstream use: the pairwise form for a test derived from code bits (OAI26lib `lift`), 4 clauses: circuit and its argument table → 3.5; nonempty set of columns → hypothesis n + s ≥ 1; q ≥ max(4, w) → q ≥ r; rows restricted to valid codes → follows from 3.5, since a table restricted to a set X of inputs is contained in the full one.
Downstream use: the bitonic sort with partner coordinates (OAI26lib Shared/Batcher.lean `sort_monotone`, `partner_local`, `partner_cross`), 3 clauses: network on `2^h` wires sorting every linear order → 8.4 with ComparisonSortingAndSelection §4.2; merge on cyclic intervals of ones → 8.3; partner of i = 2^g·σ + ρ → 8.4, second bullet.

Source independence: 10 passages compared with 3 sources (1.1, 1.2, 1.3, 2.5, 3.3, 5.1 with savage1998; 8.3, 8.5 with batcher1968; 1.5 and 3.5 with the docstrings of OAI26lib), one shared run of seven words (N01), none longer; largest share savage1998 and OAI26lib, 8 each of 20 locators; contents compared with savage1998 Chapter 2: independent.

Research link: Layers 1, 2, 5 and 6 are the circuit model, ripple adder and counting bound of Savage 1998 (Chapter 2), Layer 8 Batcher's 1968 bitonic sorter; 1.5, 3.5 and Layers 9–10 are forms used by the openai/math development and ArithmeticTensorPricesPartII §8.1. Rests on the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for 3.5 and Layers 9–10, whose forms are in openai/math (read). Other tests pass: theoretical computer science; circuits, adder, counting bound in Savage (Addison-Wesley 1998, publisher from the manifest); bitonic sorter in Batcher (AFIPS Conf. Proc. 32, 1968, running heads read); the explicit constants are proved here.

## Not verifiable

- The consumers named in C02 have no readable text; their citations of this roadmap were not checked.
- The publisher of Savage's book is not printed on the chapter files; it is taken from the manifest.
- The licence statement of Savage's electronic version (in the manifest's version note) was not opened.
- The files HeckeWeil/Flats/Sort/Reorder.lean, Sort/Batch.lean and Deploy/LoadTag.lean of openai/math were read at the level of their declarations and docstrings only.
- No Lean was elaborated: this lane does not elaborate, and the design has no Lean file.

Automatic checks set aside as false positives: the 28 Lean names reported as occurring nowhere in the pinned Mathlib and Tau Ceti are Lean core declarations; each exists in the toolchain of the pin.

## Source issues

- none

## For the human reviewers

- Ownership: the open roadmap NEXPNotSubsetPPoly, Layer 1, also plans "finite Boolean circuits, their evaluation, size", with no basis fixed. This design owns the general carrier (1.1) and only compares; the other roadmap would need to cite it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "922a6ae52b9eb98e0d093fd9fa2102a20cbf3b31", "job": "REV-DESIGN-BooleanCircuitsAndBitArithmetic", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
