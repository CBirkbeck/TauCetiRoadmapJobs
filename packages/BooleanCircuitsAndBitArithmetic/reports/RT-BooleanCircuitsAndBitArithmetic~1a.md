<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41747#issuecomment-7926316696 -->
Red team round 1 pass a (claude) of e219f87

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Field: theoretical computer science (circuit complexity), mathematics with theorems. Savage (Addison-Wesley, 1998) and Batcher (AFIPS Conf. Proc. 32, 1968), read from the authors' pages, state the definitions, the ripple adder, the asymptotic counting bound and the bitonic counts. Headlines 2.1, 3.5, 5.3, 6.1, 6.2, 9.1 are "Proved here" with OpenAI-development forms (decision 1, only DSL.lean opened); headlines 8.2 and 10.3 cite no source of either kind.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 13 passages compared with 3 sources, none shared; largest share OAI26lib, 24 of 35 locators (a code repository with no table of contents); contents compared with savage1998 Chapter 2: independent (its Sections 2.2, 2.4, 2.7–2.10, 2.12 meet Layers 1, 5, 6 and 2 in another order; Layers 3, 4, 7–10 have no counterpart).

**Research link:** Layer 1 and 2.5 are the circuit-size notions and counting bound of Savage (1998, Ch. 2); 8.3–8.4 are Batcher's (1968) bitonic networks. The README's Summary names the conditional statements on elliptic L-functions and divisor classes it is written for; rests on the README and on those two sources.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The option code and the disjoint-union code of 7.3 are not the codes the filed text states

   A consumer that imports "the option code" or "the code of a disjoint union" from this roadmap gets a different set of words from the one the filed text specifies. The filed text of board issue 40689, §7(b)(iv), codes Y ∪ {⊥} by y ↦ (1, e(y)) and ⊥ ↦ (0, 0^w), and the disjoint union by the pairs of two such option codes with exactly one flag set, on w + w′ + 2 bits. In `packages/BooleanCircuitsAndBitArithmetic/README.md`, the second and third bullets of 7.3 (lines 905–908) instead code Y ∪ {⊥} by (0, e(y)) and ⊥ ↦ (1, 0, …, 0), and the union on 1 + max(w, w′) bits by a tag bit and a padded code. The README's own locator paragraph (lines 910–916) records that the cited development has flag 1 on the elements and the union on 2 + w + w′ bits, that is, the filed codes. The package report lists §7 as "reworded" and no earlier report carries a `corrected:` row for it, so this is a filed statement replaced by another form.

   The bounds survive on the filed codes, which I recomputed: for the option, (flag ∧ test) ∨ (¬flag ∧ no payload bit set) costs c + (w − 1) + 3 = c + w + 2 gates; for the union, the two option tests, one exclusive or of the flags and two conjunctions cost (c + w + 2) + (c′ + w′ + 2) + 3 = c + c′ + w + w′ + 7. The smallest repair is to state the two filed codes in those bullets with these bounds; the tag-bit variants may stay beside them as further codes with the same bounds (they also hold: c + w + 2, and at most c + c′ + max(w, w′) + 5).

2. **F02** (P2) The routes of 9.2 and 9.3 apply 8.2 to a test that is not the strict test of a linear order on a fixed set of codes

   An implementer who follows the route of 9.2 (line 1189) cannot apply 8.2 or `exists_circuit_network_apply` as stated. The record test of 9.2 reads only the flag, the key and the position (that is what gives k + 2w_k + 4h + 2 gates), and the compare–exchange then acts on records of L + w_d bits. Section 8.2 (lines 963–971 and 998–1004) asks for a set Y of codes with a linear order whose strict test is the given circuit on Y × Y, and the opening of Layer 8 itself notes that such a test forces the code to be injective. On the set of all records the test is not that: for N = 2, w_k = w_d = 1, h = 1, the words (0, 0, 0, 0) and (0, 0, 0, 1) (flag, key, position, datum) are distinct and the test is 0 in both directions. It is a strict linear order only on a set in which the position determines the datum, and that set depends on the input δ; 8.2 then gives, for each δ, some circuit, with nothing saying it is the same circuit. The same holds in 9.3, where 8.1 "for the numeral order on all of {0,1}^w" is used with a comparison on L bits and an exchange on L + w_d bits, and so in 10.1, which rests on 9.3.

   The bounds of 9.2, 9.3 and 10.1 are correct (I recomputed them: 6·33 = 198 and 5·33 = 165 at N = 4, w_k = w_d = 1; Z₁ = 185, Z₂ = 205 at M = Q = 2), because the circuit of the route of 8.2 is built from the test circuit, w and c alone. The repair is to say so where it is used: add to 8.1 and 8.2 that the circuit depends only on the test circuit, w and the network, and computes the map on every coded linear order on which that circuit is the strict test; and in the route of 9.2 name the sets (the records whose datum is δ_j at position j, for the given input) to which it is applied. On the instance above this gives one circuit for δ = (0, 0) and δ = (1, 0) alike. The Lean statement of 8.2 would then choose C before Y and the code; as typed today it is true but does not yield 9.2.

**Summary.** Possibly out of scope: headline targets 8.2 and 10.3 are marked "Proved here" and cite neither a refereed source nor the OpenAI development. Two findings (both P2), two small corrections and two format notes. Every count, Check and Lean statement was recomputed and found true as stated; the findings are a departure from the filed text in 7.3 and a proof route in Layer 9 that uses 8.2 beyond what 8.2 states.

## C01 — The list of downstream consumers states as fact what roadmaps that exist nowhere, or do not cite this one, "take"

The section opens "Each entry says what the roadmap takes from this one" (line 1368). NoPatchRuleByDiagonalizationPartIV and PartV, ArithmeticTensorProductFormulaPartIV and PartVIII, LocalCertificationOfGraphProperties and (in the Summary) ActivationOfProjectedProducts are neither on main, nor open pull requests, nor packages on the board, and no roadmap on main or at an open head cites BooleanCircuitsAndBitArithmetic at all. NEXPNotSubsetPPoly, at the head of its open pull request, builds its circuits in its own Layer 1 with the needs line "Mathlib lists, finite types and Boolean functions". A reader cannot check any of these entries. Say that these are planned uses (and, for NEXPNotSubsetPPoly, that its circuits are the one-output case of 1.1, as the Scope section already explains), rather than what those roadmaps take.

## C02 — The route of 9.2 accounts for four gates where its bound needs six

The route (lines 1189–1191) lists the key test (k), the equality of keys (2w_k − 1), the comparison of positions (4h − 3) "and four gates for the flags", which sums to k + 2w_k + 4h, two short of the stated k + 2w_k + 4h + 2. The stated bound is the right one: [f′ < f] and [f′ = f] take one gate each and combining the five signals takes four. Write "one gate for each of the two flag tests and four gates to combine".

## N01 — The first Check of 3.5 does not say which source is the output

The table 𝒯 at line 526 is computed for the output being the gate x₀ ⊕ x₁; say so.

## N02 — "The padding records are constants" (9.2, line 1191) fits the numeral instance only

In the general form of 9.1 the padding key is κ_0, an input wire; it costs no gate either way.

## The adversarial pass: values computed

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 Checks | x ⊕ y over {∧, ∨, ¬}; (x ∧ y) ∨ z | enumeration of 3-gate circuits (one NOT at an input, in the middle, at the output) finds none; depth-2 candidates x, y, ¬x, ¬y, x∧y, x∨y give none; C = 4, D = 3 | holds | none |
| 2.1 `exists_circuit_fullBasis_two` | n = 2, 3, 4, 12 | L = 1, 4, 10, 3070 from L(n) = 2L(n−1) + 2; Δ = 1, 3, 5, 21 | holds | none |
| 2.3 `circuitSize_le_mul_and_circuitDepth_le_mul` | Ω = ∅, c = e = 0, f = ¬x; e = 0 < c; an ω of arity 0 in Ω | 0·⊤ = 0 < 1 without the hypothesis, excluded by C_Ω(f) < ⊤; e = 0 forces projections, D = 0; arity 0 needs a 0-gate circuit | holds | none |
| 2.3 Check, majority | ((a⊕b)∧(b⊕c))⊕b | a = b gives b; a ≠ b gives c | holds | none |
| 2.4 | (n, s) = (0, 0), (1, 0), (0, 1) | 2, 3, 192; with unary gates (64 + 8)·3 = 216 | holds | none |
| 2.5 `exists_two_pow_lt_mul_circuitSize` | n = 5, 6, 7, 8 | log₂ of the bound 34.34 > 32; 59.55 < 64; 113.74 < 128; n = 8: 4(n+s+1) = 100 ≤ 128, log₂ 26 < 32 | holds for n ≥ 6 | none |
| 3.1 `gateEqs_iff` | v = ¬v, v = v | 0 and 2 solutions; excluded by l < k | holds | none |
| 3.3 `exists_cnf_models_iff` | one ∧ gate; constant and repeated arguments | 4 clauses ≡ 3 Tseitin clauses; a constant argument drops the literal or the clause, a repeated one shortens it: counts stay ≤ 2^r·s, r + 1 | holds | none |
| 3.4 | T·#I = 0; (d+1)q = 2 | constant 1; L(2) = 1 | holds | none |
| 3.5 `mem_acceptedRows_iff` | x₀ ⊕ x₁ with q = 2; n + s = 0 with output 0; output a constant, an input, a gate | 𝒯 = {(1,0,(1,0)), (0,1,(0,1))}, row (1,1,(1,0)) fails on the pair x₁, y₁; empty row passes vacuously; converse proved by induction on k in each of the three output cases | holds | N01 |
| 4.2 | w = 3, (1,0,1); n = 0 | num 5, toInt −3, flip gives num 1 = −3 + 4; length 1 has toInt 0, −1 | holds | none |
| 4.4 (iii) | (1,1)+(1,0); (1,0)+(0,1); all sign cases of u_i + t_i | z = (0,0,1) = 4; z = (1,−1,1) = 3; u_i = −1 forces t_i ≥ 0, u_i = 1 forces t_i ≤ 0 | holds | none |
| 5.1 `exists_adder` | n = 1, 2, 4 | (2, 1), (7, 3), (17, 7) = (5n − 3, 2n − 1) | holds | none |
| 5.3 `exists_comparators` | n = 1, 4; < and ≤ | 1 gate; 1 + 4·3 = 13, depth 7 | holds | none |
| 5.5 | w = 1, 2, 3 | negation 0, 1, 3 gates (2w − 3); sum 1, 4, 9 gates (5w − 6) | holds | none |
| 5.6 | borrow as top bit | toInt = (p − q mod 2^m) − 2^m·β = num p − num q | holds | none |
| 6.1 `exists_multiplier` | n = 1..4; b = 1 | 1, 11, 33, 67; ab gates | holds | none |
| 6.2 `exists_divider` | n = 2, 3, 4; d = 0 | (8n + 3)·n = 38, 81, 140; output (2^n − 1, x) | holds | none |
| 7.2 | N = 1 (w = 0, 1, 3), N = 3, 5; n = 0, 1 signed | 0, 1, 2 gates; 1; 2; 1 and 4 gates | holds | none |
| 7.3 | option and union, filed and README codes | c + w + 2; c + c′ + w + w′ + 7 on the filed codes | bounds hold; codes differ from the filed ones | R01 |
| 7.4 | (a, b) = (1,1), (1,2), (2,1), (2,2); b = 0 | 15, 63, 21, 81 gates; 3, 7, 7, 15 rationals; −6a − 3 | holds | none |
| 8.1, 8.2 `exists_circuit_network_apply` | w = 0; w = 1 numeral; comparators (i, i) and (i, j) with i > j | Y subsingleton; 5 gates, depth 3; self-comparator raises `wireDepth` and adds no gate | holds as stated | R02 (its use in 9.2) |
| 8.3 `bitonicMerge_length_depth`, `monotone_bitonicMerge_apply` | h = 0, 1, 2; (1,0,0,1), (0,1,0,0), (1,0,1,0) | 0, 1, 4 comparators, depth 0, 1, 2; sorted, sorted, (0,1,0,1) for the non-bitonic input | holds | none |
| 8.4 `bitonicSort_length_depth`, `bitonicSort_sorts` | h = 0..4; phase 1 and 2 directions; i = 5, g = 1 | 0, 1, 6, 24, 80 and 0, 1, 3, 6, 10; blocks alternate by bit m; partners 4, 7, 1 | holds | none |
| 8.5 | h = 2, 3, 4, 10 | 5, 19, 63, 24063 and 6, 24, 80, 28160; depth 55 | holds | none |
| 9.1 `apply_paddedRecords` | keys (1, 0, 1) | σ = (1, 0, 2), `Tuple.sort` stable by `Tuple.eq_sort_iff` at the pin | holds | none |
| 9.2, 9.3 | N = 4, w_k = w_d = 1 | difference S·(2w_k − 2) = 0; 198 and 165 | bounds hold | R02, C02 |
| 10.1 | M = Q = 2, w_a = w = 1 | 185 + 205 + 12 = 402; alternative 205 | holds | none |
| 10.2 | keys (0,1,0); (0,0,1); (0,0) with (3, −1) | S = (1,1,1); (2,5,7); (3,2) | holds | none |
| 10.3 `isConsistent_iff_sortedReadsAgree` | write(a,1), write(b,2), read(a,1); a read after a read; w = 0, w_a = 0 | both directions by induction along the run of one address; count (T−1)(2w_a + 3w − 1) + w + (T − 1) | holds | none |
| 10.4 | one write, one read | the record before a read has its address, since a write at it precedes | holds | none |

Declarations of `Suggested.lean` (20 with a body of their own; context: none uses a section variable other than `{Ω} {n p}` inside `namespace BoolCircuit`, all of which their types mention): `BoolBasis`, `fullBasis`, `readSource`, `sourceDepth`, `BoolCircuit` (7 fields), `gateVal`, `eval`, `gateDepth`, `depth`, `GateEqs`, `circuitSize`, `circuitDepth`, `argRow`, `RowsAgreeAt`, `num`, `flatten`, `bitPartner`, `bitonicMergeStage`, `bitonicMerge`, `IsBitonic`, `bitonicSortStage`, `bitonicSort`, `paddedRecords`, `MemOp`, `memoryBefore`, `IsConsistent`, `SortedReadsAgree`, and the 17 theorems named in the table. Each elaborated signature was compared with its README statement; none differs in generality. No padding found: no theorem follows from one library lemma or restates a definition.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 8.2, 8.3, 8.4, 9.1 | ComparisonSortingAndSelection §4.1 | yes, on main | yes | minimum on the first wire, (i, i) does nothing, `wireDepth` raised by every comparator, standard networks |
| 8.2, 8.3, 8.4, 9.1 | ComparisonSortingAndSelection §4.2 | yes, on main | yes | monotone maps commute; `sorts_of_sorts_bool` |
| 8.5, 9.2, 9.3 | ComparisonSortingAndSelection §4.5 | yes, on main | yes | (k² − k + 4)·2^(k−2) − 1 comparators, 0 and 1 for k = 0, 1, depth k(k + 1)/2, standard, sorts `Bool` |
| 2.2 | DecisionTreeComplexity §1.1 | yes, on main | yes | trees, depth, least depth |
| 3.3 | PropositionalSatisfiability §1.1 | yes, on main | yes | clauses as finite sets of literals, `CNF`, `Models` |
| 3.3 (comparison) | PropositionalSatisfiability §2.3 | yes, on main | yes | Tseitin transformation |
| Scope (comparison) | SatisfiabilityComplexity §5.2 | yes, on main | yes | Cook–Levin |
| Scope (comparison) | AlgebraicCircuitsAndValiantsClasses §1.1 | yes, on main | yes | inputs count in the size |
| Scope, consumers (comparison) | ArithmeticTensorPricesPartII §8.1 | yes, at its open head | yes | derivability with width and cost |

Dependency check: `depcheck: 69 roadmaps, 250 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18fd259ddd45`.

## Verified sound

- 44 declarations read; 45 numbered targets read; 40 Check blocks tested by recomputation (table above).
- Library names: every Tau Ceti name of the supplier contracts opened at the pin (`ComparatorNetwork/Basic.lean`, `ComparatorNetwork/Depth.lean`, `DecisionTree/Basic.lean`, `Logic/Propositional/Clause.lean`); the 28 Lean core `BitVec` and `Int` names and `Std.Sat.AIG.toCNF_equisat` found in the toolchain of the pin; `Tuple.eq_sort_iff`, `Tuple.isStable_sort`, `Rat.div_int_inj`, `finRotate`, `Nat.clog_le_iff_le_pow`, `Nat.le_pow_clog`, `finFunctionFinEquiv_apply`, `BitVec.equivFin` found in Mathlib.
- Locators verified: Savage, Definitions 2.2.1–2.2.3 (pp. 38–40), 2.4.1–2.4.2 (p. 46), Lemma 2.4.1 (p. 47), Theorem 2.7.1 (p. 60), Section 2.8 (pp. 61–62), Theorem 2.12.1 (p. 77), printed pages read from the running heads; Batcher, pp. 309, 310, 311 (Figure 9); OAI26lib, Tensor/Diagonal/DSL.lean (Makes, weaken, trans, union, Codec, Fast, Codec.prod, Codec.option, Codec.sum, Codec.signed). 12 locators in all.
- Ownership: no roadmap on main or at an open head states circuits over a basis, C_Ω, gate equations, word arithmetic circuits or the bitonic networks, except NEXPNotSubsetPPoly (below, for the humans). ComparisonSortingAndSelection puts bitonic sorters outside its scope, so 8.3–8.4 stated here, with the sentence on where they belong, has one owner. No headline theorem is missing from `Suggested.lean`.
- Filed text: 11 sections compared; departures: R01. (The filed addition of a §4.6 to ComparisonSortingAndSelection is carried as 8.3–8.4 of this roadmap, as the accepted plan records; the filed edits to that roadmap's scope sentences are not carried and are for the maintainers.)

## Not verifiable

- OAI26lib locators outside Tensor/Diagonal/DSL.lean (sixteen files): only that file's text was available to this pass.
- Savage, Theorem 3.9.7 (p. 133) and Section 6.8: the text available to this pass is Chapter 2 only. Both are cited for comparisons, not for a stated result.
- Batcher, p. 308 (odd–even counts): the extraction of that page is too broken to read the formula; the count agrees with ComparisonSortingAndSelection §4.5.
- That no 3-gate circuit over B₂ computes the majority of three bits (2.3 Check): taken as the known value 4, not enumerated here.
- No Lean was elaborated in this pass (it is read-only); the types were read from the file and from the elaborated signatures supplied with it.

## Source issues

- none

Source independence: 13 passages compared with 3 sources, none shared; largest share OAI26lib, 24 of 35 locators (a code repository with no table of contents); contents compared with savage1998 Chapter 2: independent (its Sections 2.2, 2.4, 2.7–2.10, 2.12 meet Layers 1, 5, 6 and 2 in another order; Layers 3, 4, 7–10 have no counterpart).

Research link: Layer 1 and 2.5 are the circuit-size notions and counting bound of Savage (1998, Ch. 2); 8.3–8.4 are Batcher's (1968) bitonic networks. The README's Summary names the conditional statements on elliptic L-functions and divisor classes it is written for; rests on the README and on those two sources.

Scope: POSSIBLY OUT OF SCOPE — Field: theoretical computer science (circuit complexity), mathematics with theorems. Savage (Addison-Wesley, 1998) and Batcher (AFIPS Conf. Proc. 32, 1968), read from the authors' pages, state the definitions, the ripple adder, the asymptotic counting bound and the bitonic counts. Headlines 2.1, 3.5, 5.3, 6.1, 6.2, 9.1 are "Proved here" with OpenAI-development forms (decision 1, only DSL.lean opened); headlines 8.2 and 10.3 cite no source of either kind.

## For the human reviewers

- Scope: headline targets 8.2 (networks as circuits) and 10.3 (memory traces) carry "(Proved here.)" and no refereed or OpenAI locator (README lines 1006, 1308); the published sources carry only background and 5.1, 8.3–8.4.
- Ownership: NEXPNotSubsetPPoly (open, another author) builds Boolean circuits in its Layer 1; this README (lines 1414–1422) says that roadmap "is to take them from 1.1". Which of the two owns the carrier is undecided.
- Filed text: it asks for a new §4.6 in ComparisonSortingAndSelection and edits to that roadmap's scope sentences; the package states the networks here instead (8.3–8.4).
- Not tested: sixteen of the seventeen OAI26lib files cited were not available to this pass; their declaration names and the Apache-2.0 status the filed text reports were not checked.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e219f8742a33330a69c643b86f526acf6f3b3328", "job": "RT-BooleanCircuitsAndBitArithmetic~1a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
