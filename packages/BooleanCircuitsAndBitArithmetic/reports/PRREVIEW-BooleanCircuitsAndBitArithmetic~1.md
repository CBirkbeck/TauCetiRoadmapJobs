# Review of BooleanCircuitsAndBitArithmetic (pull request #7729 at 65baa15)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement recomputed in the adversarial pass holds: the truth-table and counting bounds, change of basis, the equations a circuit's gates impose on its wire values (with their clauses and pairwise form), the arithmetic counts, networks realised as circuits, the bitonic networks, stable sorting and memory traces. The sampled locators in Savage, Batcher and the openai/math files say what the README says, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections to the pull request's description and one format note, none blocking. The human reviewers decide two things: where the bitonic networks belong (the filed text asked for them in ComparisonSortingAndSelection), and which roadmap owns Boolean circuits, this one or NEXPNotSubsetPPoly.

## C01 — The description's dependency paragraph lists no dependency and calls every other roadmap the README names a consumer

The paragraph opening "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; …)" gives no list, so a reader cannot see the three suppliers. Its last sentence, "everything else named in the README is a consumer, not a prerequisite", is wrong for SatisfiabilityComplexity, AlgebraicCircuitsAndValiantsClasses, BooleanFunctionAnalysis, ArithmeticTensorPricesPartII and NEXPNotSubsetPPoly: the README names these only as comparisons under Scope and ownership. It would read: "Dependencies: ComparisonSortingAndSelection §§4.1, 4.2 and 4.5, PropositionalSatisfiability §1.1 and DecisionTreeComplexity §1.1, all on main; the Lean imports none of them. The other roadmaps the README names are planned consumers or are compared under Scope and ownership."

## C02 — The description gives the division count without its hypothesis on the divisor

"Addition, comparison, multiplication and division have circuits of 5n − 3, 4n − 3, 6n² − 8n + 3 and 8n² + 3n gates." In 6.2 (README line 781) and in `exists_divider`, the circuit with 8n² + 3n gates is correct only on inputs with num d ≥ 1: at d = 0 it outputs (2^n − 1, x). The total map with Lean core's convention x/0 = 0 takes 8n² + 5n − 1. The sentence would read "… and division with remainder by a nonzero divisor have circuits of …", as the README's Summary says (line 28).

## N01 — Headline 10.3 cites no source, though a refereed one states it

The memory-trace equivalence of 10.3 (line 1336) is marked "Proved here". It is the one headline with neither a published source nor an openai/math form. The equivalence with initial content 0 is in Ben-Sasson, Chiesa, Genkin and Tromer, *Fast reductions from RAMs to delegatable succinct constraint satisfaction problems*, ITCS 2013 (ACM, pp. 401–414). The full version of 18 August 2012 on the authors' pages, Section 7 (Definitions 7.2–7.4 and Claim 7.8, pp. 35–38), orders memory accesses by address and then by time; each load must agree with the preceding access to its address, or read 0 when it is the first access there. Citing it, with the general initial content μ₀ as the roadmap's extension, would give the headline a refereed source.

## Verified sound

| statement | instances tried | values computed (README / recomputed) | result | change |
|---|---|---|---|---|
| 1.2 Subfunctions | identify y with x in x ⊕ y; Savage Def. 2.4.2, Lemma 2.4.1 | C(x ⊕ x) = 0 < 1 = C(x ⊕ y); definition on p. 46, lemma on p. 47 (extraction page + 34) | holds; locators exact | none |
| 1.4 Juxtaposition | (x ∧ y, x ∧ y); one component without circuit | C = 1 < 1 + 1; D(f, f′) = max: ≥ by deleting outputs, both sides ⊤ when one is | holds | none |
| 2.1 Truth tables (headline) | n = 2, …, 6 and 12; selector expansion | L = 1, 4, 10, 22, 46; Δ = 1, 3, 5, 7, 9; L(12) = 3070, Δ(12) = 21; selectors 1, 5, 13 | holds; Lean bound untruncated for n ≥ 2 | none |
| 2.3 Change of basis (headline) | empty Ω with c = e = 0; ⊕, ⊕̄ over {∧, ∨, ¬}; majority of three | 0·⊤ = 0 shows `hf` needed; ⊕: C = 4, D = 3; ⊕̄ = (x∧y) ∨ ¬(x∨y), 4 gates; majority: 4 gates | holds | none |
| 2.5 Large size (headline) | n = 5, 6, 7, 8; Savage Thm. 2.12.1 | log₂ of bound 34.34 > 32, 59.55 < 64, 113.74 < 128; n = 8: 4(n+s+1) = 100 ≤ 128 | holds; Savage p. 77 as described | none |
| 3.1 Unique solution (headline) | v = ¬v, v = v; uniqueness from `gateEqs_iff` | no solution and two solutions; ∃! v derived from `gateEqs_iff` in a probe, elaborates | holds | none |
| 3.3 Clauses (headline) | one ∧ gate; constant outputs; a gate reading x twice | 4 clauses with the models of 3 Tseitin clauses; output 0 adds the empty clause; repeated argument gives a tautology, ≤ r + 1 literals | holds; Savage Thm. 3.9.7 p. 133 equisatisfiability only | none |
| 3.5 Pairwise form (headline) | ⊕ gate, q = 2; n + s = 0 | row (1, 1, (1,0)) fails the pair (x₁, y₁); empty row passes vacuously; every defining condition reads ≤ 2 columns | holds; DSLLift `lift` is this form | none |
| 4.1 Words | (1, 1, 0) | num 3; `finFunctionFinEquiv`, `BitVec.equivFin` at the pin; no (Fin n → Bool) ≃ BitVec n in core or Mathlib | holds, no duplicate | none |
| 4.3 Offset code | m = 0, 1, 2 | w = 0, 2, 3; 0 ≤ z + m ≤ 2m < 2^w; 2^(w−1) < 2m + 1; Int.lean `Signed.equiv` is z ↦ z + m | holds | none |
| 4.4 Signed digits | z = ±2^m; (1,1)+(1,0); (1,0)+(0,1); m = 0 | d_m = ±1, other digits 0; z = (0,0,1), value 4; z = (1,−1,1), value 3; case split gives z_i ∈ {−1,0,1} | holds; Series.lean `exists_digits` form | none |
| 5.1 Addition (headline) | n = 1, 2, 4; Savage Thm. 2.7.1 | 2, 7, 17 gates; last carry depth 1, 3, 7 = 2n − 1; Savage: 5n − 3, depth 3n − 2 over {∧, ∨, ⊕} | holds; p. 60 | none |
| 5.3 Comparison (headline) | n = 1, 4; the ≤ variant | ¬x₀ ∧ y₀, 1 gate; 13 gates, depth 7; ≤ starts with ¬x₀ ∨ y₀; Nat.lean `Cost.ltN`: 16n binary gates | holds | none |
| 5.4 Equality | n = 3, 4 | 5 gates, depth 3; 7 gates, depth 3 = 1 + ⌈log₂ 4⌉ | holds | none |
| 5.6 Signed digits to two's complement | m = 1, 2, 3 | toInt(d, β) = num d − β·2^m = num p − num q; 5m − 3 gates from 5.2 | holds | none |
| 6.1 Multiplication (headline) | n = 1, …, 4; b = 1 | 1, 11, 33, 67 = 6n² − 8n + 3; b = 1 leaves the top bit constant | holds | none |
| 6.2 Division (headline) | n = 2, 3, 4; d = 0 | 8n + 3 per step: 38, 81, 140; d = 0 gives (2^n − 1, x); masked total 8n² + 5n − 1 | holds; see C02 | none |
| 6.3 Low bits of a product | w = 2: 3·3 and 2·2 | 9 mod 4 = 1 = (−1)²; 4 mod 4 = 0 while 4 is out of range; DSLArithmetic `Low.mul`: 3n² steps | holds | none |
| 7.2 Validity tests | N = 5, w = 3; N = 3, w = 2; signed n = 0, 1 | [u < 5] 2 gates; ¬(u₁ ∧ u₀); signed test n + 3 gates (⊕̄, ¬u_(n+1) ∧ u_n, ∧ with ¬∨-tree, ∨) | holds | none |
| 7.4 Fixed point and rationals | (a, b) = (1,1), (1,2), (2,1), (2,2); b = 0 | 15, 63, 21, 81 gates; 3, 7, 7, 15 rationals; b = 0 gives −6a − 3; abs(p·r′) < 2^(W−1) | holds | none |
| 8.2 Networks as circuits (headline) | (0,1),(1,2),(0,1), w = k = e = 1; added (1,1) | 15 gates, depth ≤ 3·3; bound 20 with (1,1); `wireDepth` counts (i,i); Reorder `act_cost` 2^h·1024(1+k+width) | holds | none |
| 8.3 Bitonic merge (headline) | h = 0, 2; (1,0,0,1), (1,0,1,0) | length h·2^(h−1), depth h (perfect matchings); outputs (0,0,1,1), (0,1,0,1); `IsBitonic` equals rotation of up–down | holds; Batcher p. 309 | none |
| 8.4 Bitonic sort (headline) | h = 0, …, 4 and 10; partners of i = 5 | 0, 1, 6, 24, 80; depth 0, 1, 3, 6, 10; 28,160 at h = 10; partners 4, 7, 1 | holds; Batcher p. 310 | none |
| 9.1 Padded records (headline) | keys (1, 0, 1), data (a, b, c); the order (1, 2, 0) | σ = (1, 0, 2), data (b, a, c); (1, 2, 0) sorts keys, not stable; Reorder `route_data` pads with copies | holds | none |
| 10.3 Memory traces (headline) | write(a,1), write(b,2), read(a,1); unstable order; circuit count | consistent; unstable order sees 0; per j ≥ 1, 2w_a + 3w − 1 gates, plus joins: (T − 1)(2w_a + 3w) + w | holds | N01 |

- Source locators checked against the text: 31 (Savage Definitions 2.2.1–2.2.3, 2.4.1–2.4.2, Lemma 2.4.1, Theorems 2.7.1, 2.12.1, 3.9.7 and Section 2.8 with printed pages; Batcher pp. 308–311; 10 openai/math files at the declarations cited).
- Library declarations opened at the pins: 24 (Tau Ceti ComparatorNetwork Basic and Depth, DecisionTree Basic, Propositional Clause; Mathlib Tuple Sort, BigOperators Fin, Rat Lemmas, BitVec; Lean core Std.Sat.AIG CNF); 62 names `#check`ed.
- Cross-roadmap citations resolved: 15 (table below), all found and stating what is used.
- Automatic checks: all passed at this head; my rerun of the gate reports OK with 0 supplier gaps; dependency check 0 problems; section check 0 findings.
- Elaboration: `Suggested.lean` gives 17 `sorry` warnings and nothing else; `#check @` of all 17 theorems and the definitions matches the README statements, no binder lost.
- One-tactic probe (`first | rfl | decide | omega | trivial | infer_instance | simp`): 0 of 17 theorems close.
- Downstream probes: 3 probe statements against the file's carriers elaborate.
- Filed text: 11 sections compared (board issue 40689); departures: none. The filed §8 addition to ComparisonSortingAndSelection is carried as 8.3–8.4 (moved); its edits to that roadmap's old lines are for the human reviewers.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 8.2 | ComparisonSortingAndSelection §4.1 | main | yes: min on p.1, (i, i) inert, wire depth, standard | realised by `TauCeti.ComparatorNetwork` |
| 8.2 | ComparisonSortingAndSelection §4.2 | main | yes: zero–one principle | `sorts_of_sorts_bool` |
| 8.3 | ComparisonSortingAndSelection §§4.1, 4.2 | main | yes: monotone maps commute, thresholds | |
| 8.4 | ComparisonSortingAndSelection §§4.1, 4.2 | main | yes | |
| 8.5 | ComparisonSortingAndSelection §4.5 | main | yes: standard, sorts `Bool`, (k² − k + 4)·2^(k−2) − 1, depth k(k+1)/2 | |
| 9.1 | ComparisonSortingAndSelection §§4.1, 4.2 | main | yes | |
| 9.2, 9.3 | ComparisonSortingAndSelection §4.5 | main | yes: S(h) | |
| 2.2 | DecisionTreeComplexity §1.1 | main | yes: trees, output, depth, D(f) | `TauCeti.decisionTreeDepth` |
| 3.3 | PropositionalSatisfiability §1.1 | main | yes: clauses, CNF, models, satisfiability | |
| 3.3 (comparison) | PropositionalSatisfiability §2.3 | main | yes: both polarities, uniqueness on subformulas | not used |
| Scope (comparison) | SatisfiabilityComplexity §5.2 | main | yes: tableau, conditions on boundedly many cells | not used |
| Scope (comparison) | AlgebraicCircuitsAndValiantsClasses §1.1 | main | yes: inputs counted in size | not used |
| Scope (comparison) | BooleanFunctionAnalysis | main | yes: excludes circuit classes | not used |
| Scope (comparison) | ArithmeticTensorPricesPartII §8.1 | open head | yes: steps of at most max(4, w) bits, constants free | not used |
| Scope (comparison) | NEXPNotSubsetPPoly Layer 1 | open head | yes: one output, size = gates, binary gates in its Lean | not used |

Downstream use: derivability over B_max(4,w) (NoPatchRuleByDiagonalization), 5 clauses: signals → native maps Σ → Bool; basis → `fullBasis (max 4 w)` (1.1); circuit and size → `BoolCircuit`, `BoolCircuit.size`; derivation ↔ circuit → 1.5 (Circuits); coordinates ↔ `circuitSize … ≤ k` → 1.5 (Coordinates).

Downstream use: unique run of the gate equations (LocalCertificationOfGraphProperties), 3 clauses: circuit → `BoolCircuit`; equations → `BoolCircuit.GateEqs`; exactly one solution → `BoolCircuit.gateEqs_iff` (∃! probe elaborates).

Downstream use: memory trace checked along a stable sort (NoPatchRuleByDiagonalizationPartV), 5 clauses: trace → `MemOp`; contents → `memoryBefore`; consistency → `IsConsistent`; stable sort → Mathlib `Tuple.sort`; adjacent condition and equivalence → `SortedReadsAgree`, `isConsistent_iff_sortedReadsAgree`.

Overlap check: read NEXPNotSubsetPPoly, RankTestsAndBlockApproximation, PlanarPricesInPositiveCharacteristic, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII (open), ComparisonSortingAndSelection, SatisfiabilityComplexity, AlgebraicCircuitsAndValiantsClasses (main). Shared objects:
- Boolean circuits, with NEXPNotSubsetPPoly Layer 1. The owner is this roadmap: 1.1 is the general notion and NEXPNotSubsetPPoly's binary one-output circuits are its special case. The citation would have to come from that pull request; see the human reviewers.
- Width-w derivability, with ArithmeticTensorPricesPartII §8.1. That is a special case of 1.5 defined inside the setup of §8.1; it is compared here, not restated.
- Graded arithmetic of amounts, in PlanarPricesInPositiveCharacteristic. It is another form and is not restated.
- Bitonic networks. ComparisonSortingAndSelection's scope excludes them, so the owner is this roadmap.

```text
depcheck: 72 roadmaps, 261 edges, 0 problem(s)
sections: 0 finding(s) against 7a5fe9e67317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Source independence: 20 passages compared with 3 sources (Savage Chapters 2–3, Batcher, OAI26lib docstrings), none shared beyond standard terms. The largest share is OAI26lib, 25 of 37 section citations: a code repository with no table of contents, whose file tree the layers do not follow. Contents compared with savage1998 Chapter 2: independent (its Sections 2.2–2.4, 2.7–2.10 and 2.12 meet Layers 1, 2, 5 and 6 in another order; Layers 3, 4 and 7–10 have no counterpart).

Research link: Layers 1, 2, 5 and 6 are the circuit model, counting bound and arithmetic circuits of Savage (1998, Ch. 2); 8.3–8.4 are Batcher's (1968) bitonic networks; 10.3 is the memory-consistency check of RAM-to-circuit reductions (Ben-Sasson, Chiesa, Genkin, Tromer 2013, §7). The Summary names the conditional statements on elliptic L-functions it serves. Rests on the sources read and the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for headlines 3.5, 8.2 and 9.1, whose forms are in openai/math (read). Field: circuit complexity. The notions, 3.3, 5.1 and 2.5 (asymptotically) are in Savage, Addison-Wesley 1998; 8.3–8.4 in Batcher, AFIPS SJCC 1968; 10.3 in Ben-Sasson et al., ITCS 2013 (ACM). No source is the author's. Lowest rung: Lean core `BitVec`, Tau Ceti comparator networks.

## Not verifiable

- I did not open the definition of `Coeff` (OAI26lib, HeckeWeil/Flats/Stamp/Lattice.lean). The gloss in 4.4 ("which makes x an integer with abs(x) ≤ 2^m") was checked only against its use in `exists_digits`.

## Source issues

- **Misprint** in bcgt2013 (Ben-Sasson, Chiesa, Genkin, Tromer, full version of 18 August 2012) at Definition 7.2(i), p. 35: the source says the consistency clause applies when S′ and S′ are both pload instructions; it should be S and S′; affects nothing.

## For the human reviewers

- The filed text (§8, board issue 40689) asks for the bitonic networks as a new ComparisonSortingAndSelection §4.6, with "bitonic sorters" struck from that roadmap's Outside-the-scope sentence (its README line 656 on main). This roadmap states them as its own 8.3–8.4, and ComparisonSortingAndSelection still excludes them.
- NEXPNotSubsetPPoly (open pull request #5466, another author) defines its own Boolean circuits: README Layer 1, and `Circuit` and `Gate` in its Suggested.lean, with binary gates and one output. This roadmap claims ownership of circuits (Scope and ownership, line 1454) and treats those as the one-output case of 1.1.
