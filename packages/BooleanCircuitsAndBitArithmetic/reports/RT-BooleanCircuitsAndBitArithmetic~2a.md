<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41747#issuecomment-7930053707 -->
Red team round 2 pass a (claude) of ad53ade

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: circuit complexity, mathematics with theorems. Savage (Addison-Wesley 1998, per the manifest; author's chapter files read) and Batcher (AFIPS Conf. Proc. 32, 1968; author's copy read) carry the notions, 5.1, 2.5 asymptotically and 8.3–8.4. Decision 1 meets the test for 3.1, 3.5, 6.1, 6.2, 9.1 and, through Sort/Reorder.lean, 8.2 (forms opened). Headline 10.3, read/write traces from an initial content, is "Proved here": the cited OpenAI files have the lookup form only (10.4), and no refereed source is cited.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 15 passages compared with 3 sources (Savage, Chapters 2, 3 and 6; Batcher; 17 files of OAI26lib), none shared; largest share OAI26lib, cited in 24 of the 36 section citations; contents compared with the file tree of OAI26lib and with the section list of Savage's Chapter 2: independent (Layers 1, 5, 6 and 2 meet Savage's 2.2, 2.4, 2.7–2.10 and 2.12 in another order; Layers 3, 4 and 7–10 have no counterpart).

**Research link:** Circuit size and depth, the counting bound and the ripple adder are those of Savage (1998, Chapter 2); the bitonic networks are Batcher's (1968). The README's Summary names the planned roadmaps on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups that take circuits, sorting and lookup from here. Rests on the README and the two sources as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: headline 10.3 (read/write memory traces) is marked "Proved here" and has neither a refereed source nor a form in the cited OpenAI files. No finding. The three findings of round 1 are repaired and the repairs introduce no error. Two small corrections and three format notes, none blocking. Every count, Check and Lean statement was recomputed again and is true as stated; this round also opened all seventeen cited files of the OpenAI development and the Chapter 3 and Chapter 6 files of Savage, which the first round of this pass had not read.

## The findings of round 1, one by one

- **Pass a, F01 (P2), the option and disjoint-union codes of 7.3 — repaired.** The second and third bullets of 7.3 now read "codes y by (1, e(y)) and ⊥ by (0, 0^w)", with "at most c + w + 2 gates", and "y ↦ ((1, e(y)), (0, 0^(w′))) and y′ ↦ ((0, 0^w), (1, e′(y′)))" on w + w′ + 2 bits with "at most c + c′ + w + w′ + 7 gates", for w, w′ ≥ 1: the codes, hypotheses and bounds of the filed text, board issue 40689, §7(b)(iv). Recomputed: option test = ∨-tree (w − 1) + 3 gates; union = (c + w + 2) + (c′ + w′ + 2) + 3. The variants kept beside them hold too (tag code: at most c + c′ + |w − w′| + 3; at w = w′ = 0 at most c + c′ + 3). The new Check is right: of the 16 words on 4 bits exactly (1,0,0,0), (1,1,0,0), (0,0,1,0), (0,0,1,1) pass.
- **Pass a, F02 and pass b, F01 (P2), 8.2 applied to a set chosen per input — repaired.** The opening of Layer 8 fixes T first and says "one circuit serves every such Y on which T computes the strict test"; 8.1 and 8.2 read "built from T (and c) alone … for every coded linearly ordered set Y on which T computes the strict test"; in `packages/BooleanCircuitsAndBitArithmetic/Suggested.lean`, `exists_circuit_network_apply` has `∃ C` before `∀ (Y : Type*) [LinearOrder Y] (code …)`, and its elaborated type agrees. The route of 9.2 names the sets ("The 2^h records of one input have distinct positions, so on them this circuit computes the strict test"), and 9.3 says the same. Tested on the witness of the finding: (0,0,0,0) and (0,0,0,1) give 0 both ways, while the records of either input δ = (0,0) or δ = (1,0) are linearly ordered by the test, and the circuit, built from the test alone, is the same for both. The restated 8.2 is true as typed: at e = 0 the code set has at most one element; for w = 0 the circuit has no input; a comparator (i, i) raises `wireDepth` and costs no gate, so both bounds hold.
- **Pass a, C01 and pass b, C01 (consumers) — repaired.** "these are planned uses, and nothing is stated here about the contents of those roadmaps"; NEXPNotSubsetPPoly now stands in the last entry and the Scope paragraph says "constructs circuits of its own in its Layer 1" (checked at its open head: `Gate` with `op : Bool → Bool → Bool`). The Summary says "are planned to take".
- **Pass a, C02 (gate count of the record test) — repaired.** "one gate for each of the two flag tests [f < f′] and [f = f′], and four gates to combine the five signals": k + (2w_k − 1) + (4h − 3) + 2 + 4 = k + 2w_k + 4h + 2.
- **Pass a, N01 — repaired** ("one gate x₀ ⊕ x₁, which is its output"). **Pass a, N02 and pass b, C04 — repaired** ("The padding records are sources and cost no gate").
- **Pass b, C02 (Savage, Section 6.8) — repaired.** The sentence now says Theorem 6.8.2 "gives another merging network … with the comparator count and depth of 8.3 on the same number of wires". Opened: savage1998, Chapter 6 file, lines 1930–1936 and 2020–2026: 2n inputs, n = 2^k, size n(log n + 1) = (k + 1)·2^k, depth k + 1; with h = k + 1 these are h·2^(h−1) and h.
- **Pass b, C03 — repaired** with F01 of pass a. **Pass b, N01 — repaired** ("no published source is cited for the statement or the count"). **Pass b, N02 — repaired** (the citations in 8.3, 3.3 and Scope name ComparisonSortingAndSelection and PropositionalSatisfiability in full). **Pass b, N03 — repaired** (S(h) is defined in the opening of Layer 9; S(0), …, S(4) = 0, 1, 5, 19, 63).

No repair introduced an error; no bound changed.

## C01 — The itemised count of the record test in the route of 9.2 has no meaning at h = 0 or w_k = 0, which the section allows

Layer 9 opens with N ≥ 1 and h = ⌈log₂ N⌉, so N = 1 gives h = 0, and it puts no lower bound on w_k. The route of 9.2 (line 1220) then lists "a comparison of positions (5.3, 4h − 3 gates)" and "an equality of keys (5.4, 2w_k − 1 gates)": at h = 0 the first is −3 gates and at w_k = 0 the second is −1, and 5.3 and 5.4 are stated for n ≥ 1 only. The bound of 9.2 itself survives both cases, which I computed: at h = 0 a network on one wire has only comparators (0, 0), for which 8.2 uses no gate, and S(0) = 0; at w_k = 0 the equality is the constant 1 and one combining gate disappears, k + (4h − 3) + 2 + 3 = k + 4h + 2. The filed text (board issue 40689, §9(c)) has the qualifiers: "w_k ≥ 1", "for h ≥ 1 the test … has k + 2w_k + 4h + 2 gates" and "For N = 1 and h = 0 no comparator is used". Putting "for h ≥ 1 and w_k ≥ 1" before the count in the route, and the sentence on N = 1, makes the route true at every instance the layer admits.

## C02 — The Dependencies paragraphs of Layers 2, 3 and 8 leave out the other roadmaps that the needs lines of the same sections cite

A reader who takes the layer's dependency paragraph as the list of what a section rests on is told too little. The paragraph of Layer 8 (line 1161) says "8.3 needs only ComparisonSortingAndSelection §§4.1 and 4.2", so it does list other roadmaps, and that of Layer 9 lists them for every section; but "8.2 needs 1.3, 1.4 and 8.1", "8.4 needs 8.3" and "8.5 needs 8.2 and 8.4" omit ComparisonSortingAndSelection §§4.1 and 4.2 (8.2, 8.4) and §4.5 (8.5), which their needs lines (lines 1041, 1122, 1144) cite. Likewise "2.2 needs 1.1 and 1.4" (line 385) omits DecisionTreeComplexity §1.1, and "3.3 needs 3.1 and 3.2" (line 540) omits PropositionalSatisfiability §1.1. The needs lines are right and the merge order is read from them (the dependency check counts the edges), so nothing is lost but the agreement of the two lists. Add the cited sections to these five sentences, written as in Layer 9.

## N01 — The partner bullet of 8.4 says which coordinate changes, not that the other is kept

Line 1102: "changes ρ if j < g and changes bit j − g of σ if j ≥ g". With the definition of 8.3 (the partner differs from i in bit j alone) this gives what the filed text states (σ kept for j < g; ρ kept for j ≥ g), so nothing is lost; saying "and keeps σ" and "and keeps ρ and the other bits of σ" would spare the reader the step. At h = 3, g = 1, i = 5: 4 = 2·2 + 0, 7 = 2·3 + 1, 1 = 2·0 + 1.

## N02 — The needs line of 7.4 omits the sections its route uses for keeping low bits and assembling the circuit

The route keeps "the W low bits" of each product (deleting outputs, 1.2), runs two products side by side (1.4) and feeds them to the comparison (1.3); the needs line reads "§§4.2, 5.5 and 6.1".

## N03 — One line of the module docstring of `Suggested.lean` is 162 characters long

Line 36 (the bullet on 8.2–8.4); break it after "(8.2);".

## The adversarial pass: values computed

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Checks | ⊕ over {∧, ∨, ¬}, exhaustive search by gate count; depth 2 by hand | reachable with 0–3 gates: 4, 8, 14, 14 functions of two bits, ⊕ not among them; 16 with 4; depth-1 functions x, y, ¬x, ¬y, x∧y, x∨y: no ∧ or ∨ of two gives {01, 10} | C = 4, D = 3 | none |
| 2.1 `exists_circuit_fullBasis_two` | n = 2, 3, 4, 12; n = 0, 1 in prose | L = 1, 4, 10, 3070; Δ = 1, 3, 5, 21; L(n) = 2L(n−1) + 2, Δ(n) = Δ(n−1) + 2; selectors give 1, 5, 13 | holds | none |
| 2.3 `circuitSize_le_mul_and_circuitDepth_le_mul` | Ω = ∅, c = e = 0, f = ¬x; c = 0 with a circuit; standard basis | 0·⊤ = 0 in ℕ∞ against C_(B₂)(¬x) = 1: `hf` needed; c = 0 forces every ω constant or a projection, so C_Ω′ = 0; XNOR = (x∧y) ∨ ¬(x∨y), 4 gates, depth 3 | holds | none |
| 2.3 Check, majority | exhaustive search over B₂, three inputs | reachable with 0–3 gates: 5, 38, 152, 232 functions, majority not among them; ((a⊕b)∧(b⊕c))⊕b = b if a = b, = c otherwise | 4 is exact | none |
| 2.4, 2.5 `exists_two_pow_lt_mul_circuitSize` | (n, s) = (0,0), (1,0), (0,1), (5,3), (6,5), (7,9), n = 8, 9 | 2, 3, 192 (216 with unary gates = (64 + 8)·3); log₂ bound 34.34 > 32, 59.55 < 64, 113.74 < 128; 4(n+s+1) = 100 ≤ 128, 152 ≤ 256 | holds for n ≥ 6 | none |
| 3.1, 3.3 | v = ¬v, v = v; gate x∧y; gate ω(x, x); no input, no gate | 0 and 2 solutions; four clauses as printed, same models as the three merged ones; a clause {x, ¬x, v} has 3 ≤ r + 1 literals; constant output 0 adds the empty clause | holds | none |
| 3.4 | T·#I = 0, 1; (d+1)q = 2 | constant 1; L(2) = 1 ≤ 3·2 − 2; tree of T·#I − 1 ∧ gates, depth ⌈log₂⌉ | holds | none |
| 3.5 `mem_acceptedRows_iff` | proof by induction on k re-derived; ⊕ gate, q = 2; n + s = 0 | argument entry = x_i via columns (i, k); = ω_l(y_l) via columns (l, k); output via column (l, l) or (i, i); row (1,1,(1,0)) fails on columns x₁, y₁; with no column and output 0 the right side is vacuous | holds; `hns` needed | none |
| 4.2, 4.3, 4.4 | w = 3 word (1,0,1); n = 0; m = 0, 2; z = ±2^m; (1,1)+(1,0), (1,0)+(0,1); all cases of the rule | num 5, toInt −3, flip gives 1 = −3 + 4; lengths 0 and 3; d_m = ∓1; s = 2t + u in all five cases, t = 1 only if s_(i−1) ≥ 1 and then u ≠ 1; z = (0,0,1) = 4, (1,−1,1) = 3 | holds | none |
| 5.1–5.6 Lean and prose | n = 1, 2, 4; w = 1, 2, 3 | adder 2, 7, 17 gates, depth 1, 3, 7; with carry 5n, depth 2n + 1; comparison 1, 5, 13; negation 2w − 3 = 1, 3, depth w − 1; mod-2^w sum 5w − 6 = 4 at w = 2; 3 + 1 = (0,0,1), toInt −4 | hold | none |
| 6.1, 6.2, 6.3 | n = 1..4; d = 0, n = 2, x = 2; w = 2 | 1, 11, 33, 67; step 5(n+1) − 3 + 1 + 3n = 8n + 3, total 38, 81, 140; q = 3, ρ = x at d = 0; 3·3 = 1 mod 4, 2·2 = 0 mod 4 | hold | none |
| 7.2 | N = 1 (w = 0, 1, 3), 3, 5, 2^w; N = 0; n = 0, 1 | lowest set bit t: at most w − t gates, w − t − 1 when t ≤ w − 2; N = 5: ¬u₂ ∨ (¬u₁∧¬u₀), 2 gates; signed test (u_(n+1) ≡ u_n) ∨ NOR(u_(n+1), ∨ low bits): n + 2 ≤ n + 3; n = 0: ¬(u₁ ∧ ¬u₀) | holds | none |
| 7.4 | (a, b) = (1,1), (1,2), (2,1), (2,2); b = 0 | 15, 63, 21, 81; 3, 7, 7, 15 rationals; −6a − 3 | holds | none |
| 8.1, 8.2 | numeral order w = 1..5; network (0,1),(1,2),(0,1) and an added (1,1) | 8w − 3 = 5, …, 37, depth 2w + 1; 15 gates, depth ≤ 9; 20 against 15 | hold | none |
| 8.3 `bitonicMerge`, `IsBitonic`, both theorems | the Lean lists evaluated with the pinned `comparator` (minimum on `p.1`) and `wireDepth`; h = 0..4; all bitonic inputs with values in {0,1,2} (h ≤ 3) and {0,1} (h = 4) | standard; 0, 1, 4, 12, 32 comparators; depth h; 3, 9, 67, 787, 242 bitonic inputs, all sorted; (1,0,0,1) ↦ (0,0,1,1), (1,0,1,0) ↦ (0,1,0,1) | hold | none |
| 8.4 `bitonicSort`, both theorems; mirror form | h = 0..4, all 0–1 inputs; partners of 5 | 0, 1, 6, 24, 80 comparators, depth 0, 1, 3, 6, 10, both forms, all inputs sorted; mirror form standard; partners 4, 7, 1 | hold | none |
| 8.5, Layer 9 opening | h = 2, 3, 4, 10 | 5, 19, 63, 24063; 6, 24, 80, 28160; depth 55 | hold | none |
| 9.1 `apply_paddedRecords` | keys (1,0,1); N = 0; argument re-derived | records distinct by position, so the sorted arrangement is unique; σ = (1,0,2), (1,2,0) not stable | holds | none |
| 9.2, 9.3 | N = 4, w_k = w_d = 1; N = 1; w_k = 0 | 33 per comparator, 198 and 165; difference of the bounds S·(2w_k − 2); h = 0 and w_k = 0 as in C01 | bounds hold | C01 |
| 10.1 | M = Q = 2, w_a = w = 1; addresses (1,0), (0,1) | Z₁ = 5·37, Z₂ = 5·41, 12: 402; variant 422; sorted positions (1,2,0,3) | holds | none |
| 10.2 | keys (0,1,0); (0,0,1), z = (2,3,7); (0,0), z = (3,−1) | S = (1,1,1) against total 2; S = (2,5,7); S = (3,2) | holds | none |
| 10.3 `isConsistent_iff_sortedReadsAgree` | both directions re-derived along a run of one address; T = 0; count at w = 0 | invariant "value of every operation = content after it" gives each condition from the other; (2w_a − 1) + 2w + (w − 1) + 1 + 1 per position, w at j = 0 | holds | none |
| 10.4 | tag version; one write and one read | increasing in (address, tag, position) forces the unique sorting permutation; the first record along it is a write; read of 1 consistent from 0 and 1, read of 0 from neither | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | DecisionTreeComplexity §1.1 | yes, on main | yes | trees, output, depth, least depth; pinned `TauCeti.DecisionTree` continues in `t₀` on false |
| 3.3 | PropositionalSatisfiability §1.1 | yes, on main | yes | clauses as finite sets of literals, `CNF`, `Models`, `Satisfiable` |
| 3.3 (comparison) | PropositionalSatisfiability §2.3 | yes, on main | yes | Tseitin transformation |
| Conventions, 8.2, 8.3, 8.4, 9.1 | ComparisonSortingAndSelection §4.1 | yes, on main | yes | pinned `comparator` puts the minimum on the first wire; `comparator_self`; `wireDepth` raised by every comparator |
| 8.2, 8.3, 8.4, 9.1 | ComparisonSortingAndSelection §4.2 | yes, on main | yes | `apply_comp_of_monotone`, `sorts_of_sorts_bool` |
| 8.5, 9.2, 9.3, Layer 9 opening | ComparisonSortingAndSelection §4.5 | yes, on main | yes | standard, sorts `Bool`, (k² − k + 4)·2^(k−2) − 1 comparators for k ≥ 2, 0 and 1 for k = 0, 1, depth k(k + 1)/2 |
| Scope (comparison) | SatisfiabilityComplexity §5.2 | yes, on main | yes | tableau of a machine run |
| Scope (comparison) | AlgebraicCircuitsAndValiantsClasses §1.1 | yes, on main | yes | arithmetic circuits |
| Scope, consumers (comparison) | ArithmeticTensorPricesPartII §8.1 | yes, at its open head | yes | derivability with width w and cost k, steps of at most max(4, w) bits, constants at hand |

The dependency check prints `depcheck: 70 roadmaps, 253 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No gap, no citation of a later roadmap. The package adds nothing to another roadmap: 8.3 and 8.4 are sections of this one, each saying where it belongs.

## Headline theorems and padding

Headlines of the Summary: 2.1, 2.5, 2.3, 3.1, 3.3, 3.5, 5.1, 5.3, 6.1, 6.2, 8.2, 8.3, 8.4, 9.1, 10.3. Each is stated in `Suggested.lean` on the roadmap's own carriers; none through a stand-in. No declaration follows by one tactic or one library lemma. No `set_option`, no `lemma`, no sorry'd data, no pull-request number or process word in the README or a docstring.

## Verified sound

- Declarations read: 44 of 44, each compared with its elaborated type; no section binder lost. Targets read: all 45 sections of the README. Checks tested: every Check, by hand or by the computations of the table; none false, none vacuous.
- Library declarations opened at the pins: the 9 comparator-network names, 5 decision-tree names and 4 propositional names of Tau Ceti; `Tuple.eq_sort_iff`, `Tuple.isStable_sort`, `Tuple.monotone_sort`, `BitVec.equivFin`, `finFunctionFinEquiv_apply`, `Rat.div_int_inj`, `Nat.clog_le_iff_le_pow`, `Nat.le_pow_clog` in Mathlib; the Lean core `BitVec` and `Int` theorem names of the supplier contracts (30 searched, all found) and `Std.Sat.AIG.toCNF_equisat` in the toolchain of the pin (`BitVec.toInt_add`, `BitVec.toInt_mul` and `BitVec.toInt_signExtend` are stated with `bmod`, which gives the README's range forms). The pinned Mathlib and Tau Ceti have no Boolean circuit, circuit size or bitonic network.
- Locators verified, 30: Savage, Definitions 2.2.1–2.2.3, 2.4.1–2.4.2, Lemma 2.4.1, Theorems 2.7.1, 2.12.1 (pages 38–40, 46, 47, 60, 77 by position in the chapter file), Theorem 3.9.7 (p. 133 by position), Section 6.8 with Theorem 6.8.2; Batcher, pp. 309, 310, 311 (Figure 9); and the cited declarations in all 17 files of OAI26lib, each opened and set beside the README's description (the step forms of the two `Makes`; `WirePlan.trace_iff`; `program` with weights in ℚ and room width + n + k; `JointPairs` and `lift`; `Signed.equiv`; `exists_digits`; the constants 2n, 3n, 3n², 16n, 2048, 65536, 1024·width; `length_network ≤ h²`; `packet` padded with copies of a record; `steps_iff`; `ordered_iff`, `verify_iff`).
- Sibling citations checked: 9 (table above). Ownership by object, on main and at the open heads: "bitonic" occurs only in the scope sentence of ComparisonSortingAndSelection; Boolean circuits only in NEXPNotSubsetPPoly (for the humans, below); no second owner of word arithmetic circuits, gate equations, stable sorting by a network or memory traces.
- Filed text: 11 sections compared; departures: none (the filed qualifiers of §9(c) are the subject of C01; the filed addition to ComparisonSortingAndSelection is stated as 8.3–8.4 and its scope edits are not carried, as the package report records).

## Not verifiable

- Printed page numbers of Savage and of Batcher: the text layers do not show the running heads legibly; the pages were checked by the position of each statement in its file (Chapter 2 begins on p. 35, Chapter 3 on p. 91; Batcher's copy runs from p. 307).
- Batcher, p. 308, the odd–even formula: the display is broken in the text read; the count agrees with ComparisonSortingAndSelection §4.5 and with p. 310.
- The uptake by the planned consumers named in the Summary and under Downstream consumers: no README of theirs cites this roadmap, and several exist only as filed targets.
- No Lean was elaborated in this pass; the comparison rests on the elaborated types supplied with the package and on reading.

## Source issues

- none

Source independence: 15 passages compared with 3 sources (Savage, Chapters 2, 3 and 6; Batcher; 17 files of OAI26lib), none shared; largest share OAI26lib, cited in 24 of the 36 section citations; contents compared with the file tree of OAI26lib and with the section list of Savage's Chapter 2: independent (Layers 1, 5, 6 and 2 meet Savage's 2.2, 2.4, 2.7–2.10 and 2.12 in another order; Layers 3, 4 and 7–10 have no counterpart).

Research link: Circuit size and depth, the counting bound and the ripple adder are those of Savage (1998, Chapter 2); the bitonic networks are Batcher's (1968). The README's Summary names the planned roadmaps on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups that take circuits, sorting and lookup from here. Rests on the README and the two sources as read.

Scope: POSSIBLY OUT OF SCOPE — Field: circuit complexity, mathematics with theorems. Savage (Addison-Wesley 1998, per the manifest; author's chapter files read) and Batcher (AFIPS Conf. Proc. 32, 1968; author's copy read) carry the notions, 5.1, 2.5 asymptotically and 8.3–8.4. Decision 1 meets the test for 3.1, 3.5, 6.1, 6.2, 9.1 and, through Sort/Reorder.lean, 8.2 (forms opened). Headline 10.3, read/write traces from an initial content, is "Proved here": the cited OpenAI files have the lookup form only (10.4), and no refereed source is cited.

## For the human reviewers

- Scope: headline 10.3 (README line 1337, `isConsistent_iff_sortedReadsAgree`) carries "(Proved here.)" with no source; the OpenAI file Deploy/LoadTag.lean has only equal values at equal keys. 2.1 and 2.3 also cite no source for their bounds.
- Ownership: NEXPNotSubsetPPoly (open, another author, not in the merge order) defines Boolean circuits in its Layer 1 and Lean file; this README claims the carrier in 1.1. Two open texts build one object.
- Filed addition: board issue 40689, §8, asks for a new §4.6 in ComparisonSortingAndSelection and edits to its scope sentences; the package states the networks here as 8.3–8.4, and that roadmap still lists bitonic sorters as outside its scope.
- Licence: the manifest records OAI26lib (repository openai/math, Apache-2.0 by its lean/LICENSE as the manifest says) under the class `author-page`. No declaration of `Suggested.lean` agrees in name, binders and statement with that development.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ad53ade5861218d7e6c5f4ca71c2bc3fec1e78e4", "job": "RT-BooleanCircuitsAndBitArithmetic~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
