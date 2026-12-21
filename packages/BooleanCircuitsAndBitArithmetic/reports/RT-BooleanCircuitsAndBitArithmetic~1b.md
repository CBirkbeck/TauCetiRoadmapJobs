<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41747#issuecomment-7926490279 -->
Red team round 1 pass b (claude) of e219f87

Verdict: needs_changes

**Source independence:** 11 passages compared with 3 sources, none shared; largest share OAI26lib, 27 of 52 citations; contents compared with the file tree of OAI26lib and with the section list of Savage's Chapter 2: independent.

**Research link:** Circuit size and depth, the counting bound and the ripple adder are Savage (1998, Chapter 2); the bitonic networks are Batcher (1968). The README's Summary names the roadmaps on elliptic L-functions, ranks and Tate–Shafarevich groups that take circuits, sorting and lookup from here. Rests on the README and on the two sources as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the headlines 3.5, 8.2, 9.1 and 10.3, whose forms are in openai/math. Field: circuit complexity. Other headlines: Savage, Addison-Wesley 1998 (author's page read); Batcher, AFIPS Proceedings 32, 1968. No source is the pull request author's. Suppliers are on main.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The realisation theorem 8.2 gives a circuit for one coded order at a time, but 9.2, 9.3 and 10.1 need one circuit that serves the records of every input

   An implementer who proves 8.2 as stated, in the README (Layer 8 opening and 8.2, lines 963–1006)
   and in `exists_circuit_network_apply` of `Suggested.lean` (lines 267–275), cannot derive the gate
   counts of 9.2 and 9.3 from it, nor those of 10.1, which rest on 9.3. In 8.2 the set Y, its order and
   its code are fixed first and the circuit is produced afterwards (in Lean, `Y`, `code` and `hT` stand
   before `∃ C`), so the circuit may depend on them. The route of 9.2 (lines 1189–1191) applies 8.2 "on
   records of L + w_d bits" with a test of k + 2w_k + 4h + 2 gates that reads the flag, the key and the
   position and never the data. That test is the strict test of the record order only on a set of
   records with pairwise distinct positions; on the set of all records it is the strict test of no
   linear order. Witness: u = (0, κ, 0, δ) with δ = 0 and v = (0, κ, 0, δ) with δ = 1 have different
   codes, and the test returns 0 at (u, v) and at (v, u). Both occur as the record at position 0, for
   the inputs δ_0 = 0 and δ_0 = 1. So no single Y contains the records of all inputs and has this test
   as its strict test, and 8.2 applied to the records of one input gives a circuit for that input
   only. The same holds in 9.3, where the test is the numeral comparison of the first L of the
   L + w_d bits. Comparing the data as well (the order of 9.1) would give a test valid on all records,
   but it costs about 4w_d more gates per comparator, and the stated counts
   S·(k + 2w_k + 4h + 2 + 4(L + w_d)) and S·(8L + 4w_d − 3) would no longer follow.

   The statement that is true and that the route of 8.2 proves is the uniform one: the circuit is
   built from the test circuit and the network alone. The smallest repair is to say so in 8.2 and in
   the Lean signature: for every circuit T on 2w bits with at most k gates and depth at most e and
   every network c on N wires there is one circuit C with the stated counts such that, for every
   linearly ordered Y coded on w bits on which T computes the strict test, C computes
   y ↦ apply c y on Y^N. In Lean the binders `{Y} [LinearOrder Y] (code)` and the hypothesis `hT` move
   behind `∃ C` and the two bounds. The route of 9.2 and 9.3 then takes for Y the 2^h records of the
   input at hand, ordered by flag, key and position (9.1: positions are distinct). On the witness
   above, the inputs δ_0 = 0 and δ_0 = 1 give two different sets Y and the same circuit C, as the
   counts require. 8.1 needs the same sentence for its one compare–exchange. The headline in the
   Summary (lines 44–46) and the module docstring keep their wording.

**Summary.** One finding (P2), four small corrections and three format notes. Every count, Check
and worked example that I recomputed agrees with the README; the Lean statements are true as typed
with one exception of quantifier order (R01), which is also where the proof plans of 9.2, 9.3 and
10.1 use more than 8.2 states.

## C01 — NEXPNotSubsetPPoly is listed among the consumers, but at its head it takes nothing from this roadmap

The list of downstream consumers opens with "Each entry says what the roadmap takes from this one"
(lines 1368–1369), and its entry for NEXPNotSubsetPPoly (lines 1381–1383) says that roadmap takes
the circuits of 1.1 and the change of basis 2.3. The open roadmap of that name does not mention
this roadmap: its Layer 1 defines finite Boolean circuits, their evaluation and size itself, and
its Lean file declares `Wire`, `Gate` and `Circuit` with gates of two input wires and an arbitrary
operation `Bool → Bool → Bool`. A reader takes the entry for a citation that exists. It belongs in
the last entry of the list, with the roadmaps "that meet these objects without citing this one".

In Scope and ownership (lines 1414–1422), "NEXPNotSubsetPPoly is to take them from 1.1 instead of
constructing them in its Layer 1" says what another roadmap will do; that is not this text's to
say. A sentence of fact would serve: that roadmap builds its own circuit carrier, and its circuits
are those of 1.1 with one output. "That roadmap fixes no basis" holds for its README only: its Lean
file fixes gates of all sixteen binary operations, which is B₂ with each unary function written as
a binary one that ignores an argument, at the same sizes. The question of which of the two owns
the carrier is under `## For the human reviewers`.

## C02 — Savage's Section 6.8 does not treat "the same networks" as 8.3 and 8.4

In the source paragraph of 8.4 (lines 1080–1081) the README says that Savage, Section 6.8, "treats
the same networks through a merging network on even and odd subsequences". Savage's merging circuit
(Theorem 6.8.2; savage1998, Chapter 6 file, lines 1974–2026) merges two sorted sequences by merging
the even-indexed elements of one with the odd-indexed elements of the other and then comparing
adjacent outputs. Its counts agree with 8.3: (k + 1)·2^k comparators and depth k + 1 on 2^(k+1)
inputs. As a network on the same wires it is another one: the merge of 8.3 leaves the input
(0, 1, 0, 1), two sorted halves, unchanged (I ran it), while Savage's network sorts it. Savage's
figure obtains the correspondence by permuting the inputs of one sequence. Would "networks of the
same size and depth, obtained from these by permuting the inputs of one sequence" do?

## C03 — The filed option code and disjoint-union code survive only inside the source parenthesis of 7.3

The filed text (board issue 40689, §7(b)(iv)) codes Y ∪ {⊥} by y ↦ (1, e(y)) and ⊥ ↦ (0, 0^w), and
the disjoint union by the pairs of such codes with exactly one flag set, on w + w′ + 2 bits. The
bullets of 7.3 (lines 905–908) state the bounds for two other codes: the flag reversed, and a tag
with zero padding on 1 + max(w, w′) bits. The filed codes appear in the parenthesis as the
constructions of the cited development, with the sentence "The three bounds above hold for these
codes as well" (lines 910–913). The bounds are right for both pairs of codes (c + w + 2; two option
tests, an exclusive or and two conjunctions give c + c′ + w + w′ + 7; the tag code needs at most
c + c′ + |w − w′| + 3). So the filed statement is carried, and I count no departure. But a consumer
that uses the filed codes (the encodings of 7.2–7.4 are what the first consumer takes) finds its
codes defined only by a declaration name of an unrefereed development, and the payload at ⊥ of
the first one is not stated. A bullet of its own for the filed codes, with ⊥ ↦ (0, 0^w), would
make 7.3 self-contained. The package report's row for §7 reads "reworded" and does not record the
change of code.

## C04 — "The padding records are constants" in the route of 9.2 is not so for the padding the section uses

The second bullet of 9.1 (lines 1157–1158), which 9.2 uses for a general order, pads with the
records (1, κ_0, i, 0). Their key κ_0 is an input, not a constant (the route of 9.2, line 1191).
The count is unaffected, since inputs and constants are both free sources. "The padding records
are sources and cost no gate" is accurate.

## N01 — "Proved here" is defined as a claim about the whole literature

Conventions, lines 98–100: "'Proved here' means that no published source states the statement or
the count". That is a universal negative which no locator supports. The filed text says only that
no source is cited for these statements. "Proved here: no source is cited for the statement; the
route is written in the section" claims what the text can show.

## N02 — "its §4.1" and "its §4.5" in 8.3 and in Scope and ownership read as this roadmap's sections

Lines 1045–1046 and 1404–1407 cite ComparisonSortingAndSelection by "its §4.5", "its §4.1" and
"after §4.5". This roadmap has a §4.1 of its own (words and numerals), so a reader, or a tool
that reads section signs, takes the wrong section. Write `ComparisonSortingAndSelection §4.1` and
`ComparisonSortingAndSelection §4.5` in full.

## N03 — 9.2 uses S(h) before 9.3 defines it

9.2 (line 1184) calls the comparator count "the number S(h) of 9.3", and 9.3 needs 9.2. Moving the
three values of S(h) into the opening of Layer 9, beside the definition of S, removes the forward
reference.

## Adversarial pass

Instances tried and the values on each side. "Lean" names the declaration of `Suggested.lean`.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Checks | x ⊕ y over {∧, ∨, ¬}, exhaustive search; (x ∧ y) ∨ z over B₂ | least size 4, not reachable at depth 2, reachable at depth 3; least size 2 | agree | none |
| 1.2–1.4 | x ⊕ x; ¬ ∘ ¬; (x ∧ y, x ∧ y) | 0 < 1; 0 < 2; 1 < 2 | agree | none |
| 1.5 | Σ = {(0,0), (1,1)}; p = 0; S empty | x ⊕ y is 0 on Σ; empty T derivable in 0 steps | agree | none |
| 2.1, Lean `exists_circuit_fullBasis_two` | n = 0, …, 6, 12; n = 2 in ℕ subtraction | L = 0, 1, 1, 4, 10, 22, 46, 3070; Δ = 0, 1, 1, 3, 5, 7, 9, 21; 3·2^0 − 2 = 1, 2·2 − 3 = 1; recurrences 2L + 2 and Δ + 2 reproduce the closed forms; selectors give 1, 5, 13 | agree | none |
| 2.2 | tree querying x₀ | bound 3 gates, depth 2; true size 0 | agree | none |
| 2.3, Lean `circuitSize_le_mul_and_circuitDepth_le_mul` | Ω = ∅ with c = e = 0; c = 0 with finite size; arity-0 members of Ω; all 16 binary functions over {∧, ∨, ¬}; majority over B₂ | 0·⊤ = 0 in ℕ∞, so the hypothesis is needed; c = 0 forces every gate to be a source, size 0; arity 0 is a constant, 0 gates; largest least size 4, all at depth ≤ 3; majority has least size 4 | agree | none |
| 2.4 | (n, s) = (0, 0), (1, 0), (0, 1); unary gates | 2, 3, 192; (64 + 8)·3 = 216 | agree | none |
| 2.5, Lean `exists_two_pow_lt_mul_circuitSize` | n = 5, 6, 7, 8, 9; n = 1, 2 | log₂ of the bound 34.34 > 32, 59.55 < 64, 113.74 < 128; 4(n + s + 1) = 100 ≤ 128, 152 ≤ 256, and 68 > 64 at n = 7; 16^5·12^10·13 = 844025807411085312 < 2^64; L(1) = L(2) = 1 = 2^n/(2n) | agree | none |
| 3.1, Lean `BoolCircuit.gateEqs_iff` | v = ¬v, v = v; s = 0 | 0 and 2 solutions; one empty solution | agree | none |
| 3.3, Lean `BoolCircuit.exists_cnf_models_iff` | one ∧ gate; repeated argument; constant output; s = 0 | 4 clauses, same 4 models as the 3 merged clauses; a tautological clause is allowed; empty clause for output 0; φ empty | agree | none |
| 3.4 | T·#I = 1; time-0 arguments; Q of 3 elements on 2 bits | L((d+1)q) gates and depth Δ, no conjunction; fewer bits, covered by monotone L; word 11 rejected | agree | none |
| 3.5, Lean `BoolCircuit.mem_acceptedRows_iff` | 1,240 random circuits with (n, s, q) from (1,0,1) to (2,2,3), every row; x₀ ⊕ x₁ with q = 2; n + s = 0 | 0 disagreements; row (1, 1, (1,0)) fails on the pair (x₁, y₁); empty row passes vacuously | agree | none |
| 4.2 | w = 3, word (1, 0, 1); n = 0 | num 5, toInt −3, flipped num 1 = −3 + 4; lengths 2 and 1 | agree | none |
| 4.3 | m = 0, 2 | w = 0, 3 | agree | none |
| 4.4 | (ii) m = 0, …, 4; (iii) all pairs, m ≤ 5; the two sums of the Checks | values exactly [−(2^(m+1) − 1), 2^(m+1) − 1], unique only at m = 0; all digits in {−1, 0, 1} and values add; (0, 0, 1) and (1, −1, 1) | agree | none |
| 5.1–5.4, Lean `exists_adder`, `exists_comparators` | n = 1, 2, 4; carry-in; B₃ | 2, 7, 17 gates, depth 1, 3, 7; carries at depth 3 + 2(i − 1), so 2n + 1; 2n gates, depth n; borrow chain 1 + 4(n − 1) = 13 at n = 4; equality 5 and 7 gates, depth 3 | agree | none |
| 5.5 | w = 1, 2, 3 | negation 0, 1, 3 gates (s₁ = x₁ ⊕ x₀, c₂ = ¬x₁ ∧ ¬x₀), depth w − 1; sum 1, 4, 9; 3 + 1 ↦ −4 | agree | none |
| 5.6, 5.7 | borrow as top bit; 12 input bits | toInt(d, β) = d − β·2^m; 2(m + 1)·3070, depth 21 | agree | none |
| 6.1, Lean `exists_multiplier` | n = 1, …, 4; b = 1; a = 1 | 1, 11, 33, 67; a gates; b + 2(b − 1) | agree | none |
| 6.2, Lean `exists_divider` | n = 2, 3, 4; d = 0 | 8n + 3 per step: 38, 81, 140; outputs (2^n − 1, x); mask adds 2n − 1 | agree | none |
| 6.3 | w = 2 | 9 mod 4 = 1; 4 mod 4 = 0 | agree | none |
| 7.1 | n = 0, 1, 2, 3, w = 1 | 0, 3, 9, 21 gates, depth 0, 2, 4, 6 | agree | none |
| 7.2 | [num u < N] for N = 1, 3, 5, 2^(w−1), odd N; signed test n = 0, 1 | w − j − 1 gates with j the lowest set bit of N (first two steps are one gate of B₂), 1 gate at N = 2^(w−1), w gates only at w = 1; 1 and 3 gates | agree | none |
| 7.3 | both option codes and both union codes | c + w + 2; c + c′ + w + w′ + 7; c + c′ + \|w − w′\| + 3 | agree | C03 |
| 7.4 | (a, b) = (1,1), (1,2), (2,1), (2,2); b = 0 | 15, 63, 21, 81 gates; 3, 7, 7, 15 rationals; −6a − 3 | agree | none |
| Layer 8 opening, 8.1 | w = 1 numeral order; w = 0 | [u < v] = 0, 1, 0, 0; 5 gates, depth 3; w = 0 forces at most one element | agree | none |
| 8.2, Lean `exists_circuit_network_apply` | network (0,1), (1,2), (0,1) with w = 1; comparator (1, 1); empty network; records with equal position and different data | 15 gates, depth ≤ 9; (1, 1) raises the wire depth and adds no gate; 0 gates; test 0 both ways on two distinct codes | false use in 9.2, 9.3 | R01 |
| 8.3, Lean `bitonicMerge`, `IsBitonic`, `bitonicMerge_length_depth`, `monotone_bitonicMerge_apply` | h = 0, …, 4 on all bitonic 0–1 inputs; h = 2, 3 on all bitonic inputs with ties over 5 and 4 values; (1,0,0,1), (1,0,1,0) | lengths 0, 1, 4, 12, 32, depths 0, …, 4, standard, all sorted; (0,0,1,1) and (0,1,0,1); (1,0,1,0) not bitonic | agree | none |
| 8.4, Lean `bitonicSort`, `bitonicSort_length_depth`, `bitonicSort_sorts` | h = 0, …, 4, all 0–1 inputs, directed and mirror forms; i = 5, h = 3 | 0, 1, 6, 24, 80 comparators, depth 0, 1, 3, 6, 10, all sorted, mirror form standard; partners 4, 7, 1 | agree | none |
| 8.5 | h = 2, 3, 4, 10 | 5, 19, 63, 24063 and 6, 24, 80, 28160; depth 55 | agree | none |
| 9.1, Lean `paddedRecords`, `apply_paddedRecords` | keys (1, 0, 1); N = M; N = 0 | σ = (1, 0, 2), and (1, 2, 0) is not stable; no padding; vacuous | agree | none |
| 9.2, 9.3 | test cost; N = 4, w_k = w_d = 1; h = 0 | k + (2w_k − 1) + (4h − 3) + 2 + 4; difference S·(2w_k − 2); 198 and 165; S = 0 | counts agree; derivation from 8.2 fails | R01 |
| 10.1 | M = Q = 2, w_a = w = 1; table (1, 0), queries (0, 1) | 185 + 205 + 12 = 402, and 422 for the variant; order (1, 2, 0, 3) | agree | none |
| 10.2 | keys (0,1,0); (0,0,1); (0,0) | S = (1,1,1) against total 2; (2,5,7); (3,2) | agree | none |
| 10.3, Lean `memoryBefore`, `IsConsistent`, `SortedReadsAgree`, `isConsistent_iff_sortedReadsAgree` | all 74,898 traces with T ≤ 5 over two addresses and two values, from two initial contents; gate count | 0 disagreements; (T − 1)(2w_a + 3w − 1) + w + (T − 1) | agree | none |
| 10.4 | one write, one read; read first along π | consistent from 0 and from 1; excluded by the order test | agree | none |

The declarations of `Suggested.lean` not named above (`BoolBasis`, `fullBasis`, `readSource`,
`sourceDepth`, `BoolCircuit` and its `gateVal`, `eval`, `gateDepth`, `depth`, `GateEqs`,
`circuitSize`, `circuitDepth`, `BoolCircuit.argRow`, `RowsAgreeAt`, `num`, `flatten`, `bitPartner`,
`bitonicMergeStage`, `bitonicSortStage`, `MemOp`) are definitions with real bodies. None has a
section variable beyond `{Ω} {n p}` in the namespace `BoolCircuit`, and each carries its binders in
its own signature. I read each against its README sentence: `gateDepth` is 1 + the largest
argument depth with sources at 0; `depth` is 0 for p = 0; `flatten` puts word j at bits j·w to
j·w + w − 1 (`finProdFinEquiv` sends (j, i) to i + w·j); `bitPartner` reduces modulo 2^h, which
changes nothing for j < h; bit h of an index below 2^h is 0 in `bitonicSortStage`.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | DecisionTreeComplexity §1.1 | yes, on main | yes | trees, output, depth and D(f); `t₀` on false as the README says |
| 3.3 | PropositionalSatisfiability §1.1 | yes, on main | yes | clauses, CNF, models, satisfiability |
| 8.2 | ComparisonSortingAndSelection §§4.1 and 4.2 | yes, on main | yes | comparator (i, j) puts the minimum on i; wire depth; zero–one principle |
| 8.3 | ComparisonSortingAndSelection §§4.1 and 4.2 | yes, on main | yes | standard networks; monotone maps commute |
| 8.4 | ComparisonSortingAndSelection §§4.1 and 4.2 | yes, on main | yes | |
| 8.5 | ComparisonSortingAndSelection §4.5 | yes, on main | yes | (k² − k + 4)·2^(k−2) − 1 comparators for k ≥ 2 and depth k(k + 1)/2 |
| 9.1 | ComparisonSortingAndSelection §§4.1 and 4.2 | yes, on main | yes | |
| 9.2 | ComparisonSortingAndSelection §4.5 | yes, on main | yes | values 0 and 1 at k = 0, 1 |
| 9.3 | ComparisonSortingAndSelection §4.5 | yes, on main | yes | |

The dependency check: `depcheck: 69 roadmaps, 250 edges, 0 problem(s)`. The sections check:
`sections: 0 finding(s)`. No citation of a roadmap later in the merge order, and no gap.

The package adds nothing to another roadmap: the bitonic merge and sort are sections 8.3 and 8.4 of
this roadmap, each with the sentence saying where it belongs.

## Headline theorems and padding

Headlines of the Summary: 2.1, 2.5, 2.3, 3.1, 3.3, 3.5, 5.1, 5.3, 6.1, 6.2, 8.2, 8.3, 8.4, 9.1,
10.3. Each is stated in `Suggested.lean`; none is forced through a stand-in. No declaration follows
by one tactic or one library lemma: `gateEqs_iff` needs an induction on the gate index, the two
count theorems an induction on h. No `set_option`, no `lemma`, no sorry'd data, no pull-request
number in the README or a docstring.

## Verified sound

- Declarations read: 44 of 44 (20 theorems or definitions with content, compared with the
  elaborated types). Targets read: 45 sections of the README, all of them.
- Checks tested: every Check of the README, 73 bullets by my count, by hand or by computation; none false
  and none vacuous.
- Library declarations: every Tau Ceti, Mathlib and Lean core name of the supplier contracts
  opened at the pins: 9 Tau Ceti comparator-network names, 5 decision-tree names, 4 propositional
  names, 15 Mathlib names (the others are used by the Lean file itself) and 33 Lean core names at
  the toolchain of the pin. All exist with the stated meaning. `Tuple.sort` is stable by `Tuple.eq_sort_iff`; `comparator_self` confirms that
  (i, i) does nothing.
- Locators verified: Savage, Definitions 2.2.1–2.2.3, 2.4.1–2.4.2, Lemma 2.4.1, Theorems 2.7.1,
  2.12.1 and 3.9.7, Sections 2.8 and 6.8; their pages agree with the position of each statement
  in its chapter file (the printed digits are garbled in the text I read); Batcher, pp. 308–311;
  in OAI26lib, 67 cited declaration names were searched in the 17 named files and all are there
  (`Coeff` is used in Stamp/Series.lean and defined in another file), and the definitions of Makes, Fast, Codec.option, Codec.sum, Codec.signed, the merge
  and sort of Shared/Batcher.lean, packet, key and route_data, and verify_iff were read against
  the README's descriptions.
- Sibling citations checked: 9 (table above). Comparisons checked: ArithmeticTensorPricesPartII
  §8.1 defines derivability with width w and cost k as said; NEXPNotSubsetPPoly as in C01.
- Filed text: 11 sections compared; departures: none (the codes of §7(b)(iv) are carried in the
  parenthesis of 7.3, see C03; the filed addition to ComparisonSortingAndSelection is stated as
  8.3–8.4 here and its scope edits are not carried, see `## For the human reviewers`).

Source independence: 11 passages compared with 3 sources, none shared; largest share OAI26lib, 27 of 52 citations; contents compared with the file tree of OAI26lib and with the section list of Savage's Chapter 2: independent.

Research link: Circuit size and depth, the counting bound and the ripple adder are Savage (1998, Chapter 2); the bitonic networks are Batcher (1968). The README's Summary names the roadmaps on elliptic L-functions, ranks and Tate–Shafarevich groups that take circuits, sorting and lookup from here. Rests on the README and on the two sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the headlines 3.5, 8.2, 9.1 and 10.3, whose forms are in openai/math. Field: circuit complexity. Other headlines: Savage, Addison-Wesley 1998 (author's page read); Batcher, AFIPS Proceedings 32, 1968. No source is the pull request author's. Suppliers are on main.

## Not verifiable

- The uptake by the consumers named in the Summary and in the list of downstream consumers
  (NoPatchRuleByDiagonalization and its Parts IV and V, ArithmeticTensorProductFormulaPartIV and
  PartVIII, LocalCertificationOfGraphProperties, ActivationOfProjectedProducts): none has a README
  on main or at an open head that I could read, so what each takes was not checked.
- The descriptions of the OAI26lib files other than those listed above (the gate constants 16n,
  2048, 65536 and 1024·w, the fields of WirePlan, Program, HostCargo): names checked, statements
  not compared line by line.
- The printed depth formula of Savage, Theorem 6.8.3, which the manifest says is misprinted: its
  display is broken in the text I read.
- Nothing was elaborated in this pass; the Lean comparison rests on the elaborated types supplied
  with the package and on reading.

## Source issues

- none

## For the human reviewers

- **Ownership.** NEXPNotSubsetPPoly, an open roadmap by another author, defines Boolean circuits in its Layer 1 and its Lean file; this README (lines 1414–1422) claims the carrier for 1.1. Two open texts build one object.
- **Filed addition.** Board issue 40689, §8, asks for a new §4.6 in ComparisonSortingAndSelection and edits to its scope sentence; that roadmap's scope on main still excludes bitonic sorters. The package states the networks as 8.3–8.4 here instead.
- **Licence.** The manifest records OAI26lib, files of the repository openai/math (Apache-2.0 by its `lean/LICENSE`, as the manifest says), under the licence class `author-page`. No declaration of `Suggested.lean` agrees in name, binders and statement with that development.
- **Not tested.** OAI26lib has the largest share of the citations; its 17 cited files were searched for the cited names, but only the declarations listed under `## Verified sound` were compared with the README's descriptions.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e219f8742a33330a69c643b86f526acf6f3b3328", "job": "RT-BooleanCircuitsAndBitArithmetic~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
