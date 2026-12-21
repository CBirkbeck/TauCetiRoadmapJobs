<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41747#issuecomment-7930142473 -->
Red team round 2 pass b (claude) of ad53ade

Verdict: accepted

**Source independence:** 19 passages compared with 3 sources, none shared; largest share OAI26lib, 30 of 40 locators (a code repository with no table of contents); contents compared with savage1998 Chapter 2: independent (its Sections 2.2, 2.4, 2.7–2.10 and 2.12 meet Layers 1, 5, 6 and 2 in another order; Layers 3, 4 and 7–10 have no counterpart).

**Research link:** Circuit size and depth, the counting bound and the ripple adder are Savage (1998, Chapter 2); the bitonic networks are Batcher (1968). The README's Summary names the roadmaps on elliptic L-functions, ranks and Tate–Shafarevich groups that are planned to take circuits, sorting and lookup from here. Rests on the README and on the two sources as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the headlines 3.5, 8.2, 9.1 and 10.3, whose forms are in openai/math. Field: circuit complexity. Other headlines: Savage, Addison-Wesley 1998 (author's page read); Batcher, AFIPS Proceedings 32, 1968. No source is the pull request author's. Suppliers are on main.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and four format notes, none blocking. Every finding of
round 1 is repaired at this head, and the repairs introduced no false statement. The full pass was
run again: every count, Check and Lean statement was recomputed, the two minimality claims round 1
left unverified were settled by exhaustive search, every cited library name was opened at the pins,
and the descriptions of the cited Lean development were read against sixteen of its files.

## Round 1 findings at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a, F01 (P2): the option and disjoint-union codes of 7.3 are not the filed ones | repaired | 7.3, second and third bullets: "codes y by (1, e(y)) and ⊥ by (0, 0^w)", "at most c + w + 2 gates"; "y ↦ ((1, e(y)), (0, 0^(w′))) and y′ ↦ ((0, 0^w), (1, e′(y′)))", "at most c + c′ + w + w′ + 7 gates". Recomputed: (w − 1) + 3 + c and (c + w + 2) + (c′ + w′ + 2) + 3. The complemented-flag and tag codes stand beside them; the tag test costs c + c′ + \|w − w′\| + 3, within the stated bound. |
| pass a, F02 and pass b, F01 (P2): 8.2 gives one circuit per coded order, 9.2–9.3 need one for all inputs | repaired | Layer 8 opening: "one circuit serves every such Y on which T computes the strict test"; 8.2: "built from T and c alone … for every coded linearly ordered set Y on which T computes the strict test"; `exists_circuit_network_apply` now has `Y`, the order, `code` and the hypothesis on `T` after `∃ C` and the two bounds; 9.2 route: "The 2^h records of one input have distinct positions, so on them this circuit computes the strict test"; 9.3: "8.2 applies to it on the records of each input as in 9.2". Tested on the instance of the finding (N = 2, w_k = w_d = 1): the records (0,0,0,δ₀), (0,0,1,0) of each input are strictly ordered by the test, and the circuit is the same for δ = (0,0) and (1,0). |
| pass a, C01 and pass b, C01: consumers stated as fact | repaired | Downstream consumers: "these are planned uses, and nothing is stated here about the contents of those roadmaps"; NEXPNotSubsetPPoly is in the last entry, among roadmaps that do not cite this one; Scope: "constructs circuits of its own in its Layer 1". Read against that roadmap's README at its open head: Layer 1 needs Mathlib only. |
| pass a, C02: four gates accounted where six are needed | repaired | 9.2 route: "one gate for each of the two flag tests [f < f′] and [f = f′], and four gates to combine the five signals"; k + (2w_k − 1) + (4h − 3) + 2 + 4 = k + 2w_k + 4h + 2. |
| pass a, N01 | repaired | 3.5, first Check: "one gate x₀ ⊕ x₁, which is its output". |
| pass a, N02 and pass b, C04 | repaired | 9.2 route: "The padding records are sources and cost no gate." |
| pass b, C02: Savage's Section 6.8 and "the same networks" | repaired (see C02 below for a residue) | 8.4: "another merging network for two sorted sequences … with the comparator count and depth of 8.3 on the same number of wires". Checked in Savage's Chapter 6 file (lines 1930–1936 and 2020–2026): C(k) = (k + 1)·2^k and D(k) = k + 1 on 2^(k+1) wires, which is h·2^(h−1) and h at h = k + 1. |
| pass b, C03 | repaired | with F01 of pass a. |
| pass b, N01 | repaired | Conventions: "'Proved here' means that no published source is cited for the statement or the count". |
| pass b, N02 | repaired | 8.3 and Scope now write "ComparisonSortingAndSelection §4.1", "ComparisonSortingAndSelection §4.5", "PropositionalSatisfiability §2.3" in full. One instance of the same pattern remains in another place (N01 below). |
| pass b, N03 | repaired | Layer 9 opening defines S(h) before 9.2 uses it. |

No repair introduced a false statement. What the repairs left behind is form only: N02 and N03 below.

## C01 — Headline 8.2 is marked "Proved here" with no locator, although a file the README already cites has a form of it

The Conventions say that where the Lean development is cited beside "Proved here" it has a form of the
statement, so a reader takes the bare "(Proved here.)" of 8.2 to mean that it has none. It has one:
HeckeWeil/Flats/Sort/Reorder.lean, act_cost (OAI26lib, that file's lines 44–46) bounds the gates of a
list of passes applied with a comparison of k gates by length·2^h·1024·(1 + k + width), which is the
form of 8.2 with a looser constant. 9.2 cites the same file. Adding it to the parenthesis of 8.2
gives the headline its locator.

For headline 10.3 I found no form of the general statement (writes and reads interleaved) in the
cited files: HeckeWeil/Flats/Deploy/LoadTag.lean, verify_iff, which 10.4 cites, is the case of the
writes followed by the reads. If the development has the general form elsewhere, name it in 10.3;
if not, the present text is accurate and needs no change.

## C02 — The network that 8.4 attributes to Savage as "another merging network" is the one Savage calls Batcher's bitonic merging network

A reader who opens Section 6.8 to find a merging network other than the bitonic one finds only the
bitonic merger: Savage introduces the network of Theorem 6.8.2 under that name (Chapter 6 file,
lines 1930 and 2020) and builds his bitonic sorter from it (Theorem 6.8.3). The description in 8.4
of what it does is right, and so are the counts. The sentence would be exact as "gives the bitonic
merger in another form, as a network that merges two sorted sequences by merging the even-indexed
entries of one with the odd-indexed entries of the other, with the comparator count and depth of
8.3 …".

## N01 — "(§8.1)" and "(§5.2)" in the last entry of Downstream consumers read as this roadmap's own sections

This roadmap has a 5.2 and an 8.1. The Scope section writes the two citations in full
(ArithmeticTensorPricesPartII §8.1, SatisfiabilityComplexity §5.2); the same form here (README
lines 1430–1431) removes the ambiguity.

## N02 — "what the target filed for it asks of this one" is process wording

In the opening sentence of Downstream consumers (line 1416). "The use each plans to make of this
one" says the same without the board's vocabulary.

## N03 — One line of the module docstring of `Suggested.lean` is 163 characters long

Line 36, the bullet on 8.2–8.4; break it after "(8.2);".

## N04 — The Dependencies paragraphs name the other roadmap for some sections and not for others

Layer 9 and 8.3 list ComparisonSortingAndSelection; 2.2, 3.3, 8.2, 8.4 and 8.5 give only the
internal sections, while their `*Needs:*` lines name DecisionTreeComplexity §1.1,
PropositionalSatisfiability §1.1 and ComparisonSortingAndSelection §§4.1, 4.2 and 4.5. The
`*Needs:*` lines are right; the paragraphs would agree with them if they listed the same.

## The adversarial pass: values computed

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 bullets and Checks | x ⊕ y over {∧, ∨, ¬}; (x ∧ y) ∨ z; ¬x over {∧, ∨}; constant 1 over ∅ | exhaustive search: no circuit with 3 gates, one with 4; depth 2: an ∧ of two depth-1 functions needs both to contain {01, 10}, only 1 and x ∨ y do; an ∨ needs both inside {01, 10}, only 0 does; so C = 4, D = 3 | holds | none |
| 1.2–1.4 Checks | x ⊕ x; ¬∘¬; (x ∧ y, x ∧ y) | 0 < 1; 0 < 2; 1 < 2 | holds | none |
| 1.5 | Σ = {(0,0), (1,1)} | x ⊕ y restricts to 0, 0 steps | holds | none |
| 2.1 `exists_circuit_fullBasis_two` | n = 0, …, 6, 12 | L = 0, 1, 1, 4, 10, 22, 46, 3070 from L(n) = 2L(n − 1) + 2; Δ = 0, 1, 1, 3, 5, 7, 9, 21; selector route 1, 5, 13; Lean at n = 2: 3·1 − 2 = 1, 2·2 − 3 = 1 | holds | none |
| 2.2 | one-node tree | 3 gates against C = 0; sel(x_i, f₀, f₁) takes f₁ at x_i = 1, as `DecisionTree.eval` does | holds | none |
| 2.3 `circuitSize_le_mul_and_circuitDepth_le_mul` | Ω = ∅, c = e = 0; e = 0 < c; an element of arity 0 in Ω; c = 0 | 0·⊤ = 0 < 1 excluded by the hypothesis; e = 0 makes every ω a source, depth 0; arity 0 is never a gate; c = 0 gives 0 gates | holds | none |
| 2.3 Check, majority | exhaustive search over B₂ on three inputs | no circuit with ≤ 3 gates, one with 4; ((a⊕b)∧(b⊕c))⊕b is b if a = b, c otherwise | holds | none |
| 2.3, standard basis | the 16 functions of two variables | ⊕ and its negation 4 gates, depth 3; the others ≤ 2 gates | holds | none |
| 2.4 | (n, s) = (0, 0), (1, 0), (0, 1) | 2, 3, 16·4·3 = 192; with unary gates (64 + 8)·3 = 216 | holds | none |
| 2.5 `exists_two_pow_lt_mul_circuitSize` | n = 5, 6, 7, 8, 9 | log₂ of the bound 34.34 > 32; 59.55 < 64; 113.74 < 128; n = 8: s = 16, 4·25 = 100 ≤ 128; n = 9: s = 28, 152 ≤ 256; then 2s(n − 1) ≤ 2^n − 2^n/n | holds for n ≥ 6 | none |
| 3.1 `gateEqs_iff` | v = ¬v, v = v | 0 and 2 solutions, excluded by l < k | holds | none |
| 3.3 `exists_cnf_models_iff` | v = x ∧ y; repeated argument; r = 0 | four clauses as listed; a repeated argument gives a tautological or shorter clause, models unchanged; r = 0 forces s = 0, φ = ∅ | holds | none |
| 3.4 | T·#I = 0; (d + 1)q = 2; an unused code | constant 1; L(2) = 1; the cell's own check fails | holds | none |
| 3.5 `mem_acceptedRows_iff` | x₀ ⊕ x₁, q = 2; n + s = 0; output an input, a constant, a gate; q = 0 | 𝒯 = {(1,0,(1,0)), (0,1,(0,1))}; (1,1,(1,0)) fails on the pair x₁, y₁; empty row passes when 𝒯 = ∅; induction on k through pairs (x_i, y_k) and (y_l, y_k) in each case; q = 0 forces s = 0 | holds | none |
| 4.1 | (1, 1, 0) | num 3; `finFunctionFinEquiv_apply` is Σ f(i)·m^i | holds | none |
| 4.2 | w = 3, (1, 0, 1); n = 0 | num 5, toInt −3, flip gives 1 = −3 + 4; length 1 has 0, −1 | holds | none |
| 4.3 | m = 0, 2 | w = 0, 3; 2^(w−1) < 2m + 1 | holds | none |
| 4.4 | z = ±2^m; (1,1) + (1,0); (1,0) + (0,1) | d_m = ±1, rest 0; z = (0, 0, 1) = 4; z = (1, −1, 1) = 3; without look-back z₁ = 2 | holds | none |
| 5.1 `exists_adder` | n = 1, 2, 4; B₃ | (2, 1), (7, 3), (17, 7); 2n gates, depth n | holds | none |
| 5.2, 5.3 `exists_comparators` | n = 1, 4 | 1 gate; 1 + 4·3 = 13, depth 1 + 2·3 = 7 | holds | none |
| 5.4 | n = 3, 4 | 5, 7 gates; depth 3, 3 | holds | none |
| 5.5 | w = 1, 2, 3 | negation 0, 1, 3 gates (s₁ = x₁ ⊕ x₀, c₂ = ¬x₁ ∧ ¬x₀), depth w − 1; sum 1, 4, 9 gates, depth 2w − 2; (1,0,0) ↦ (1,1,1); 3 + 1 ↦ −4 | holds | none |
| 5.6, 5.7 | borrow as top bit; m ≥ 1 | num d + β·2^m − β·2^(m+1) = num p − num q; 3 positions × 2 strings × 2 bits = 12 | holds | none |
| 6.1 `exists_multiplier` | n = 1, …, 4; b = 1 | 1, 11, 33, 67; ab gates; the running sum has a bits above position i | holds | none |
| 6.2 `exists_divider` | n = 2, 3, 4; d = 0 | (5n + 2) + 1 + 3n = 8n + 3 per step: 38, 81, 140; (2^n − 1, x); mask 2n − 1 gates | holds | none |
| 6.3 | w = 2 | 3·3 mod 4 = 1; 2·2 mod 4 = 0 against 4 | holds | none |
| 7.1 | n = 1, 2, 3, w = 1 | 3, 9, 21 gates; depth 2, 4, 6 | holds | none |
| 7.2 | N = 1 (w = 0, 1, 3), 2, 3, 5; N = 0; signed n = 0, 1 | 0, 1, 2 gates; 0; 1; 2 (exhaustive search: no single gate computes [u < 5]); clog 0 = 0; test ¬(u_n ⊕ u_(n+1)) ∨ (¬u_(n+1) ∧ no low bit set), n + 2 gates for n ≥ 1, 1 for n = 0 | holds | none |
| 7.3 | Y = Y′ = {0, 1} | option accepts (0,0), (1,0), (1,1); union accepts 4 of 16; tag accepts 4 of 4 | holds | none |
| 7.4 | (a, b) = (1,1), (1,2), (2,1), (2,2); b = 0 | 15, 63, 21, 81; 3, 7, 7, 15 rationals; −6a − 3 | holds | none |
| 8.1, 8.2 `exists_circuit_network_apply` | w = 0; N = 0; w = 1 numeral; (i, i); i > j; T of depth 0 | Y has at most one element; empty circuit; 5 gates, depth 3; a self-comparator raises `wireDepth` and adds no gate; depth per comparator ≤ max(e, 1) + 2 above the larger input depth | holds | none |
| 8.3 `bitonicMerge_length_depth`, `monotone_bitonicMerge_apply` | h = 0, 1, 2; (1,0,0,1); (1,0,1,0) | 0, 1, 4 comparators, depth 0, 1, 2 (each stage touches every wire once); (0,0,1,1); (0,1,0,1) | holds | none |
| 8.4 `bitonicSort_length_depth`, `bitonicSort_sorts` | h = 0, …, 4; direction by bit m; i = 5, g = 1 | 0, 1, 6, 24, 80; 0, 1, 3, 6, 10; block b of phase m has bit m equal to b mod 2, so blocks alternate; partners 4, 7, 1 | holds | none |
| 8.5 | h = 2, 3, 4, 10 | 5, 19, 63, 24063; 6, 24, 80, 28160; depth 55 | holds | none |
| 9.1 `apply_paddedRecords` | keys (1, 0, 1); N = 0 | σ = (1, 0, 2); (1, 2, 0) is monotone and not stable | holds | none |
| 9.2, 9.3 | N = 4, w_k = w_d = 1; w_k = 0; h = 0 | difference S·(2w_k − 2) = 0; 6·33 = 198, 5·33 = 165; bounds stay upper bounds at w_k = 0 and h = 0 | holds | none |
| 10.1 | M = Q = 2, w_a = w = 1 | 5·37 + 5·41 + 12 = 402; variant 422; order (1, 2, 0, 3) | holds | none |
| 10.2 | (0,1,0); (0,0,1) with (2,3,7); (0,0) with (3,−1) | S = (1,1,1); (2,5,7); (3,2) | holds | none |
| 10.3 `isConsistent_iff_sortedReadsAgree` | three-operation trace; w = 0; w_a = 0 | (2w_a − 1) + 2w + (w − 1) + 1 per position, w at position 0, T − 1 conjunctions: (T − 1)(2w_a + 3w) + w | holds | none |
| 10.4 | one write, one read; a read first along π | consistent from μ₀ = 0 and 1; the order test excludes it, since a write at its address precedes | holds | none |

Declarations of `Suggested.lean`: 44 read (27 definitions and structures, 17 theorems). Each
elaborated type supplied with the package was compared with its README statement; none differs in
generality, and none lost a binder: the only section variables are `{Ω} {n p}` inside `BoolCircuit`,
which every declaration there mentions. Natural-number subtractions (`3 * 2 ^ (n - 2) - 2`,
`2 * n - 3`, `5 * n - 3`, `4 * n - 3`, `(b - 1) * (5 * a - 3)`, `h * 2 ^ (h - 1)`, `j.val - 1`) are
guarded by their hypotheses or agree with the README at the junk value. No Lean was run in this
pass, which is read-only.

Headline theorems of the Summary: 2.1, 2.5, 2.3, 3.1, 3.3, 3.5, 5.1, 5.3, 6.1, 6.2, 8.2, 8.3, 8.4,
9.1, 10.3. All fifteen are stated in `Suggested.lean`. No padding: no theorem follows from one
library lemma, restates a definition or mirrors a Check.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 8.2, 8.3, 8.4, 9.1 | ComparisonSortingAndSelection §4.1 | yes, on main | yes | minimum on the first wire, (i, i) does nothing, both wires of a comparator get one more than the larger depth, standard networks |
| 8.2, 8.3, 8.4, 9.1 | ComparisonSortingAndSelection §4.2 | yes, on main | yes | monotone maps commute; the zero–one principle |
| 8.5, 9.2, 9.3 | ComparisonSortingAndSelection §4.5 | yes, on main | yes | standard, sorts `Bool`, (k² − k + 4)·2^(k−2) − 1 comparators for k ≥ 2, 0 and 1 for k = 0, 1, depth k(k + 1)/2 |
| 2.2 | DecisionTreeComplexity §1.1 | yes, on main | yes | trees, output, depth, least depth |
| 3.3 | PropositionalSatisfiability §1.1 | yes, on main | yes | clauses, formulas, models |
| 3.3 (comparison) | PropositionalSatisfiability §2.3 | yes, on main | yes | Tseitin transformation |
| Scope (comparison) | SatisfiabilityComplexity §5.2 | yes, on main | yes | the tableau of a machine run |
| Scope (comparison) | AlgebraicCircuitsAndValiantsClasses §1.1 | yes, on main | yes | arithmetic circuits |
| Scope, consumers (comparison) | ArithmeticTensorPricesPartII §8.1 | yes, at its open head | yes | derivability with width w and cost k, steps of at most max(4, w) bits, constants free |

The package adds no unit to another roadmap: its two records name this roadmap as the place of 8.3
and 8.4, and ComparisonSortingAndSelection, whose scope sentence puts bitonic sorters outside, is
unchanged.

Dependency check: `depcheck: 70 roadmaps, 253 edges, 0 problem(s)`.
Section check: `sections: 0 finding(s) against 0d430d9398bb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Verified sound

- 44 declarations read; 45 numbered sections read, every line; every Check recomputed (table above).
- Library names at the pins: the nine comparator-network names, with `wireDepth` and `comparator`
  read in full; `DecisionTree`, its `eval` and `depth`, `decisionTreeDepth_le_iff`; `Clause`, `CNF`,
  `Models`, `Satisfiable`; in Mathlib `Tuple.eq_sort_iff`, `Tuple.isStable_sort`,
  `Tuple.monotone_sort`, `Rat.div_int_inj`, `finRotate`, `finTwoEquiv`, `finFunctionFinEquiv_apply`,
  `finProdFinEquiv`, `BitVec.equivFin`, `Fintype.card_fun`, `Nat.clog_le_iff_le_pow`,
  `Nat.le_pow_clog`, `Fin.append`; in Lean core, at the toolchain of the pin, all 29 `BitVec` names,
  the three `Int` names and `Std.Sat.AIG.toCNF_equisat`, with the statements of nineteen of them
  read (`udiv_eq_divRec` and `umod_eq_divRec` do ask a nonzero divisor, as the contracts say).
- Locators verified, 26: Savage, Definitions 2.2.3, 2.4.1, 2.4.2, Lemma 2.4.1, Theorems 2.7.1,
  2.12.1, 3.9.7 (the clause table of its proof), 6.8.2 and 6.8.3; Batcher, pp. 309, 310 and 311;
  OAI26lib: Wire/Nat (ALU.add_cost, ALU.sub_cost, Cost.ltN, 16n each), Wire/Arith (Cost.mulNat,
  Cost.qrNat, 2048 and 65536), Wire/Bus (Valid, Ready with 1024·width, the product and Option
  instances), Wire/Int (Signed, Signed.equiv), Wire/Deck (Op, Makes, input, output, weaken,
  restrict, Cost, Gates), Stamp/Series (exists_digits), Diag/Program (Eqn, Sat, program),
  Sort/Pass (Pass, network, length_network, sorted), Sort/Reorder (reorder, key, packet,
  route_data, Gates.reorder_wire), Sort/Batch (fill, deliver_batch, Gates.batch_wire),
  Deploy/LoadTag (ordered_iff, verify_iff), DSLLift (JointPairs, lift), HostCargo (Step,
  steps_iff). Each description in the README agrees with the declaration; for DSLLift, HostCargo
  and Sort/Batch I read the names and the statement heads only, not the bodies.
- Ownership: no roadmap on main, at an open head or among the board's packages states circuits over
  a basis, C_Ω and D_Ω, gate equations, circuits for word arithmetic or the bitonic networks, other
  than NEXPNotSubsetPPoly (for the humans, below). No declaration of `Suggested.lean` shares a
  fully qualified name with one of another roadmap.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no gap, no pull-request number, no machine
  path, no line of a source's extraction in the README or the Lean file; the pull request changes
  only the package folder.
- Filed text: 11 sections compared; departures: none. (§1(b), §5(e) and §11(b) are carried as the
  "in particular" clauses of the sharper 2.1, 5.5 and 2.5; §7(b)(iv) is carried as filed since the
  repair; the filed addition to ComparisonSortingAndSelection is stated as 8.3–8.4, as the accepted
  plan records, and is listed for the humans.)

## Not verifiable

- The printed page numbers of Savage's chapters: the digits of the running heads are garbled in the
  text I read. The pages cited agree with the position of each statement in its chapter file.
- A form of 10.3 for interleaved writes and reads in the Lean development (C01): one further file
  of that repository could not be fetched in this pass.
- What the roadmaps named in the Summary and under Downstream consumers will use: none that I could
  read cites this one, and ActivationOfProjectedProducts, LocalCertificationOfGraphProperties and
  the named later parts of NoPatchRuleByDiagonalization and ArithmeticTensorProductFormula are
  neither on main, nor open, nor on the board. The README states them as planned uses.
- Elaboration: nothing was built here; the comparison rests on the elaborated types supplied with
  the package and on reading.

Source independence: 19 passages compared with 3 sources, none shared; largest share OAI26lib, 30 of 40 locators (a code repository with no table of contents); contents compared with savage1998 Chapter 2: independent (its Sections 2.2, 2.4, 2.7–2.10 and 2.12 meet Layers 1, 5, 6 and 2 in another order; Layers 3, 4 and 7–10 have no counterpart).

Research link: Circuit size and depth, the counting bound and the ripple adder are Savage (1998, Chapter 2); the bitonic networks are Batcher (1968). The README's Summary names the roadmaps on elliptic L-functions, ranks and Tate–Shafarevich groups that are planned to take circuits, sorting and lookup from here. Rests on the README and on the two sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the headlines 3.5, 8.2, 9.1 and 10.3, whose forms are in openai/math. Field: circuit complexity. Other headlines: Savage, Addison-Wesley 1998 (author's page read); Batcher, AFIPS Proceedings 32, 1968. No source is the pull request author's. Suppliers are on main.

## Source issues

- none

## For the human reviewers

- Filed text: board issue 40689, §8, asks for a new §4.6 in ComparisonSortingAndSelection and edits to that roadmap's scope sentences; the package states the networks here as 8.3–8.4 (README lines 1069–1071 and 1452–1455).
- Ownership: NEXPNotSubsetPPoly (open, another author) builds Boolean circuits in its own Layer 1; this README (lines 1462–1469) describes them as the one-output circuits of 1.1. Which roadmap owns the carrier is undecided.
- Licence: `sources.toml` records OAI26lib (openai/math, machine-written, unrefereed) with licence class `author-page`; the filed text reports its LICENSE as Apache-2.0. I did not open the licence file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ad53ade5861218d7e6c5f4ca71c2bc3fec1e78e4", "job": "RT-BooleanCircuitsAndBitArithmetic~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
