# PORT-BooleanCircuitsAndBitArithmetic

- **Branch:** `roadmap/boolean-circuits-and-bit-arithmetic`, from `7a5fe9e` (the worktree was clean
  at that commit when the job started).
- **Head commit:** `65baa15b5bf02151240bec1402df959be15f9282`, "BooleanCircuitsAndBitArithmetic:
  roadmap (README, Suggested.lean, metadata)".
- **Folder:** `TauCetiRoadmap/BooleanCircuitsAndBitArithmetic/` with `README.md`, `Suggested.lean`
  and `metadata.toml`. Nothing outside the folder changed. No supplier addition: both records of
  `additions.json` (8.3 and 8.4, slug `bitonic-merge-and-sort`) name this roadmap as their supplier,
  and the port edits no other roadmap's folder.
- Nothing was pushed, and no pull request, issue or comment was written. No Lean process is left
  running.

## Build

`lake build TauCetiRoadmap.BooleanCircuitsAndBitArithmetic.Suggested`:

    Build completed successfully (1918 jobs).

Warnings: 17, all "declaration uses `sorry`", one per headline theorem. No other warning, no error.

## Gate

    gate BooleanCircuitsAndBitArithmetic: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Dependency check (`gate --depcheck … --movable`):

    depcheck: 72 roadmaps, 261 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

Section check (`gate --sections … --base origin/main`):

    sections: 0 finding(s) against 7a5fe9e67317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the final README: no cross-roadmap citation and no Lean name found nowhere.
The 36 leads of the worker's list were all Lean core `BitVec` and `Std.Sat.AIG` names and members
of this roadmap's own `BoolCircuit`. I found each core name in the toolchain's sources at the pin
(`Init/Data/BitVec/{Basic,Bitblast,Bootstrap,Lemmas}.lean`, `Std/Sat/AIG/{Basic,CNF}.lean`), and
elaborated most of them (below).

## Draft pull request body

The results this roadmap ultimately serves, each stated given named inputs, are the statements on
the zeros of the L-functions of elliptic curves over ℚ, on their rank and order of vanishing, and on
the finiteness of Tate–Shafarevich groups (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and
TateShafarevichFiniteness), and those of DivisorClassesOnSurfacesOverFiniteFields on line-bundle
classes in ℓ-adic H²(1) over finite fields and on abelian varieties over global function fields.
They are reached through NoPatchRuleByDiagonalization, ArithmeticTensorProductFormula and
ActivationOfProjectedProducts, which reduce statements to computations on fixed-width binary words
and plan to take circuits, sorting and lookup from here. In its own right this roadmap is the
library's home for Boolean circuits over an arbitrary basis and for the arithmetic of binary words
with exact gate counts. It defines circuits, their least size C_Ω and depth D_Ω, and derivations,
and proves the following. Every function of n ≥ 2 bits has a circuit over B₂ with at most
3·2^(n−2) − 2 gates, and for n ≥ 6 some function needs more than 2^n/(2n). Sizes change by a
bounded factor under a change of basis. The gate equations of a circuit have exactly one solution
and are a CNF whose models are those solutions. Addition, comparison, multiplication and division
have circuits of 5n − 3, 4n − 3, 6n² − 8n + 3 and 8n² + 3n gates. Every comparator network, given
a circuit for the strict test of a coded linear order, becomes one circuit on words with
length·(k + 4w) gates. The bitonic merge and sorting networks come with Batcher's counts. Padded
records are sorted stably with the position as last key, and a memory trace is consistent exactly
when every read agrees with the previous operation at its address along the stable sort of
addresses. It takes comparator networks and the zero–one principle from
ComparisonSortingAndSelection, clauses from PropositionalSatisfiability, decision trees from
DecisionTreeComplexity, and `BitVec` from Lean core.

## Dependencies still in pull requests

None. Every supplier the needs lines cite is on main: ComparisonSortingAndSelection §§4.1, 4.2 and
4.5, PropositionalSatisfiability §1.1, DecisionTreeComplexity §1.1. The README also names
ArithmeticTensorPricesPartII §8.1 (an open pull request) and NEXPNotSubsetPPoly (an open pull
request), but only in prose comparisons under Downstream consumers and Scope and ownership, never
on a needs line or as a supplier. The dependency check reads no edge from them.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form: 17 headline theorems
(2.1, 2.3, 2.5, 3.1, 3.3, 3.5, 5.1, 5.3, 6.1, 6.2, 8.2, two of 8.3, two of 8.4, 9.1, 10.3). The
other 27 declarations are the definitions those statements need, each with a real body: the
circuit carrier and its evaluation and depth, `num`, `flatten`, the bitonic networks, padded records
and the memory-trace predicates. The file is byte-identical to the package's. It has no `set_option`,
no sorry'd data, no `example` and no `lemma`, and imports four Mathlib modules and three Tau Ceti
modules. No headline statable at the pins is missing. The Summary's headlines (2.1, 2.5, 3.1, 3.3,
5.1, 5.3, 6.1, 6.2, 8.2, 8.4, 10.3) are all declared.

**Signatures.** I appended `#check @name` for all 44 declarations (and for the library names the
README cites) to the file, built it once, compared each elaborated type with its README statement,
and then restored the file. The elaborated types agree with the README. No declaration lost a
section binder, since the file has a single `variable` line (`{Ω} {n p}` inside `BoolCircuit`) and
every declaration that uses it mentions those variables. Nothing changed. The library `#check`s
elaborated for every name whose module the file imports. The rest (`finFunctionFinEquiv`,
`finFunctionFinEquiv_apply`, `BitVec.equivFin`, `Rat.div_int_inj`, `Fintype.card_fun`,
`Std.Sat.AIG`, `Std.Sat.AIG.toCNF_equisat`, the `TauCeti.DecisionTree` names,
`TauCeti.Propositional.Clause`, `CNF`, `Satisfiable`) are in modules the file does not import. I
found each by its declaration in the pinned sources: `Mathlib/Algebra/BigOperators/Fin.lean`,
`Mathlib/Data/BitVec.lean`, `Mathlib/Data/Rat/Lemmas.lean`,
`Mathlib/Data/Fintype/BigOperators.lean`, the toolchain's `Std/Sat/AIG/{Basic,CNF}.lean`,
`TauCeti/Combinatorics/DecisionTree/Basic.lean` and `TauCeti/Logic/Propositional/Clause.lean`.

## Changes made in the port

1. **Opening overview.** The package Summary (799 words) is rewritten as an overview of 580 words
   from what the package states, adding no claim:
   - the end goal and the chain stay in the first two sentences;
   - the headline list is cut to four bullets: every function and most functions, gate equations,
     arithmetic, and networks, bitonic sorting and memory traces (change of basis, the pairwise
     form 3.5 and the record sort 9.1 stay headlines of the layers and of the Lean file);
   - one paragraph names the neighbours;
   - one paragraph guides the reader through the layers ("Below, …").
2. **End-goal names.** The package named the three end-goal roadmaps
   TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions,
   RankAndOrderOfVanishingForRationalEllipticCurves and
   TorsorPointsAndPairingIncrementsForTateShafarevichClasses, the names of their board packages.
   Those packages were ported, and their roadmaps now stand at their open heads under the filed
   names ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. I
   checked that the folder names at the heads, and the opening of each README, match the board
   packages. The Summary therefore uses the filed names, which are the names those texts have now.
   ArithmeticTensorProductFormula's Summary uses the same three names. ActivationOfProjectedProducts
   is not on main, not open and not a board package. It is a filed target on the board (board
   issues named in the targets of ArithmeticTensorProductFormula's later parts). It stays in the
   Summary because the filed text names it.
3. No other change: every layer, section id, Check, needs line, Dependencies paragraph, Scope and
   ownership, Exact supplier contracts and References are the package's, line for line.
4. `metadata.toml` is `topic = "math.CO"` with no `core` key. The roadmap builds Boolean circuit
   complexity, bit arithmetic as circuits, and sorting networks and memory checking as circuits:
   theoretical computer science. The content README's "Filing a roadmap" puts that outside the core
   areas. This agrees with the accepted review and with ComparisonSortingAndSelection on main.

## Supplier replacements and duplication removals

- **Supplier replacements:** none needed. The package already cites, rather than restates:
  - Lean core's `BitVec` identities (4.1, 4.2, Layer 5, 6.x);
  - Mathlib's `Tuple.sort`, `Tuple.eq_sort_iff` and `Tuple.isStable_sort`;
  - Tau Ceti's comparator networks, decision trees and clauses.
  Every cited declaration exists at the pins (above).
- **Duplication removals:** none. I swept by object over main and the open roadmap pull requests
  with `roadmaps grep`:
  - "bitonic": only ComparisonSortingAndSelection's scope sentence, which puts bitonic sorters
    outside its scope;
  - "Boolean circuit": NEXPNotSubsetPPoly only;
  - "ripple", carry-save and full adders, "memory trace" and "memory check", "multiplexer": none;
  - "two's complement": ArithmeticTensorPricesPartII §8.1, inside its definition of derivable
    integers;
  - "sorting network": ComparisonSortingAndSelection only (main, and the progress branches that
    carry it unchanged);
  - "Tseitin" and gate equations: PropositionalSatisfiability §2.3 and its open revision.
  At the pins, Tau Ceti has algebraic circuits (`TauCeti/Computability/AlgebraicCircuit`, owned by
  AlgebraicCircuitsAndValiantsClasses) but no Boolean circuits, adders or bitonic networks, and
  neither does Mathlib. Tau Ceti's `ComparatorNetwork.apply_eq_comp_sort_of_monotone` (a sorted
  output is `x ∘ Tuple.sort x`) is an input to 9.1, not a statement of it.
- **Ownership against open work:** checked with the tools for every open roadmap pull request, with
  the heads that the list of open pull requests gives read directly.
  - **NEXPNotSubsetPPoly** (open, another author) defines its own Boolean circuits, gates of two
    arguments with any binary operation, in its Layer 1 and its Lean file. This roadmap owns the
    general carrier (1.1: any basis, several outputs, free constants). NEXPNotSubsetPPoly's
    circuits are its one-output case over B₂, as Scope and ownership says. NEXPNotSubsetPPoly
    cannot be cited as a supplier: it is not on main and not earlier in the merge order. Its
    adoption of this carrier is for its author and the maintainers. Unresolved, as in the accepted
    review.
  - **ArithmeticTensorPricesPartII** §8.1 (open, earlier in the merge order) defines derivability
    with width w and cost k, and fast presentations, as inputs to its statement. These are 1.5
    over B_max(4,w) and the encodings of 7.2. This roadmap states the general notions (any basis,
    any set of situations) and names §8.1 only in a prose comparison: §8.1's definition is that
    special case, written for one theorem, and is no home for the general notion. Left as the
    accepted design has it.
- **Overlap report:** no open pull request changes this roadmap, no id it cites is dropped, and
  none of its ids is added elsewhere.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | DecisionTreeComplexity §1.1 | yes, on main ("1.1 Decision trees") | yes | trees on n variables, `TauCeti.DecisionTree.eval`, `depth`, `decisionTreeDepth`; a node continues in t₀ on false, as 2.2 uses |
| 3.3 | PropositionalSatisfiability §1.1 | yes, on main ("1.1 Clauses, models and entailment") | yes | `TauCeti.Propositional.Clause`, `CNF`, `Models`, `Satisfiable` (elaborated; `Models τ S` is a set of clauses, as `exists_cnf_models_iff` uses) |
| 3.3 (comparison) | PropositionalSatisfiability §2.3 | yes, on main ("2.3 The Tseitin transformation") | yes | comparison only, not on a needs line |
| 8.2, 8.3, 8.4, 9.1 | ComparisonSortingAndSelection §4.1 | yes, on main ("4.1 Networks, sorting and depth") | yes | `ComparatorNetwork` as a list of pairs, `apply`, `Sorts`, `wireDepth` and `depth`; the depth counts self-comparators, which only loosens the bound of 8.2 |
| 8.2, 8.3, 8.4, 9.1 | ComparisonSortingAndSelection §4.2 | yes, on main ("4.2 The zero–one principle") | yes | `sorts_of_sorts_bool`, `apply_comp_of_monotone` (elaborated at the pin) |
| 8.5, 9.2, 9.3 | ComparisonSortingAndSelection §4.5 | yes, on main ("4.5 Odd–even merge sort") | yes | the construction on 2^k wires, standard, sorting `Bool`, with (k² − k + 4)·2^(k−2) − 1 comparators for k ≥ 2, 0 and 1 for k = 0 and 1, and depth k(k + 1)/2 |
| Downstream consumers, Scope (comparison) | ArithmeticTensorPricesPartII §8.1 | yes, at its open head | yes | the bullet *Derivability*: steps of a Boolean function of at most max(4, w) bits at hand, constants free; integers by two's-complement digits |
| Scope (comparison) | SatisfiabilityComplexity §5.2 | yes, on main ("5.2 Satisfiability is NP-complete") | yes | Cook–Levin tableau with clauses per step |
| Scope (comparison) | AlgebraicCircuitsAndValiantsClasses §1.1 | yes, on main ("1.1 Circuits, families, VP and VNP") | yes | arithmetic circuits, inputs counted as gates |

## Adversarial mathematics pass

Computed with scripts of my own in the job's scratch directory: exhaustive searches over truth
tables, circuits built gate by gate and evaluated on every input, and networks built exactly as the
Lean definitions build them.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 Checks (standard basis, monotone basis) | x ⊕ y over {∧, ∨, ¬}; ¬x over {∧, ∨} | least size 4, least depth 3 by exhaustive search; ¬x not in the closure of {x, 0, 1} under ∧, ∨ | holds | none |
| 1.1 Check (x ∧ y) ∨ z | exhaustive over B₂ | least size 2 | holds | none |
| 2.1 L(n), Δ(n) | n = 0, …, 7, 12; filed forms n = 1, …, 4 | L = 0, 1, 1, 4, 10, 22, 46; L(7) = 94; L(12) = 3070, Δ(12) = 21; 3·2^(n−1) − 2 = 1, 4, 10, 22 and 2n − 1 = 1, 3, 5, 7 | holds, both forms | none |
| 2.3 standard-basis factors | all 16 functions of two bits | largest least size 4, largest least depth 3 | c = 4, e = 3 hold | none |
| 2.3 majority Check | MAJ₃ over B₂ | exhaustive: no circuit with at most 3 gates; ((a ⊕ b) ∧ (b ⊕ c)) ⊕ b equals MAJ₃ on all 8 inputs | holds | none |
| 2.3 hypothesis C_Ω(f) < ⊤ | Ω = ∅, f = ¬x | c = e = 0 satisfy the premise; c·C_∅(¬x) = 0·⊤ would give 0 < 1 = C_B₂(¬x) | hypothesis needed, present in Lean | none |
| 2.4 bound | (n, s) = (0, 0), (1, 0), (0, 1); unary count | 2, 3, 192; circuits with unary gates at n = 0, s = 1: 216 | holds | none |
| 2.5 | n = 5, 6, 7; n = 8, …, 199; n = 1, 2 | log₂ bound 34.34 > 32, 59.55 < 64 (exact 844025807411085312 < 2^64), 113.74 < 128; for n ≥ 8, 4(n + s + 1) ≤ 2^(n−1) and log₂ bound < 2^n; 2^n/(2n) = 1 at n = 1, 2 | holds for n ≥ 6, fails below as the Check says | none |
| 3.1 | v = ¬v, v = v | 0 and 2 solutions | ordering of gates needed, as stated | none |
| 3.5 pairwise form | the ⊕ circuit; 150 random circuits with n ≤ 2, s ≤ 2, q = 2, all rows; n + s = 0 with output 0 | membership equals the pairwise condition on every row; at n + s = 0 the table is empty and the empty row passes | holds, hypothesis n + s ≥ 1 needed | none |
| 5.1 adder | n = 1, …, 5, all inputs | 2, 7, 12, 17, 22 gates (5n − 3), depths 1, 3, 5, 7, 9 (2n − 1); with carry 5, 10, 15, 20, 25 gates, depth 2n + 1 | exact | none |
| 5.2 subtractor | n = 1, …, 5 | 5n − 3 gates, depth 2n − 1, last output [x < y] | exact | none |
| 5.3 comparison | n = 1, …, 5, < and ≤ | 1, 5, 9, 13, 17 gates, depth 2n − 1 | exact | none |
| 5.4 equality | n = 1, …, 5 | 2n − 1 gates, depth 1, 2, 3, 3, 4 = 1 + ⌈log₂ n⌉ (n ≥ 2) | holds | none |
| 5.5 negation, signed order, sum mod 2^w | w = 1, …, 5 | negation 0, 1, 3, 5, 7 gates (2w − 3 for w ≥ 2), depth w − 1; signed < 4w − 3 gates; sum mod 2^w 4, 9, 14, 19 gates (5w − 6), depth 2w − 2 | exact | none |
| 5.5 Checks | w = 3 | −(1,0,0) = (1,1,1), 3 gates; toInt 3 + toInt 1 = 4 out of range, sum mod 8 = (0,0,1) of toInt −4 | holds | none |
| 5.6 | m = 1, …, 4 | 5m − 3 gates; output word of length m + 1 equals (num p − num q) mod 2^(m+1), toInt num p − num q | exact | none |
| 6.1 multiplier | all a, b ≤ 4, all inputs | gate count equals ab + (b − 1)(5a − 3) in all 16 cases; a = b = 2, 3, 4: 11, 33, 67 | exact | none |
| 6.2 divider | n = 1, …, 4, all inputs; d = 0 | 11, 38, 81, 140 gates (8n² + 3n); quotient and remainder correct for d ≥ 1; at d = 0 the output is (2^n − 1, x) | exact | none |
| 6.3 Check | w = 2 | 3·3 mod 4 = 1, toInt (−1)(−1) = 1; 2·2 mod 4 = 0 while (−2)(−2) = 4 | holds | none |
| 7.1 lookup | n = 1, 2, 3, w = 1 | 3, 9, 21 gates, depth 2, 4, 6 | exact | none |
| 7.2 numeral test | N = 5, w = 3; N = 3, w = 2; N = 0 | ¬u₂ ∨ (¬u₁ ∧ ¬u₀), 2 gates; ¬(u₁ ∧ u₀), 1 gate; N = 0 would allow −1 gates | holds, N ≥ 1 needed | none |
| 7.2 signed test {abs z ≤ 2^n} | n = 0 by hand; n ≥ 1 by the construction (low-bits ∨-tree, then four gates) | n = 0: rejects only (0,1), one gate; n ≥ 1: (n − 1) + 4 = n + 3 ≤ 8n + 11 | holds | none |
| 7.3 Checks | one-bit sets | option code accepts (0,0), (1,0), (1,1); complemented flag rejects (1,1); disjoint union accepts 4 of 16 words | holds | none |
| 7.4 rationals | (a, b) = (1,1), (1,2), (2,1), (2,2); b = 0 | bound 15, 63, 21, 81; sets of 3, 7, 7, 15 reduced fractions; at b = 0 the bound reads −6a − 3 | holds, b ≥ 1 needed | none |
| 8.1 compare–exchange | numeral order, w = 1, …, 5, all inputs | 5, 13, 21, 29, 37 gates (8w − 3), depth 3, 5, 7, 9, 11 (2w + 1); outputs (min, max) | exact | none |
| 8.2 Check | network (0,1), (1,2), (0,1) on three wires | `depth` 3 by the Tau Ceti recursion, 3·5 = 15 gates, depth bound 9; with (1,1) added, length·5 = 20 while the gates stay 15 | holds | none |
| 8.3 merge (Lean definitions) | h = 0, …, 4; all 0–1 inputs that are bitonic (2, 4, 14, 58, 242 of them); 3000 random integer inputs at h = 3 | length 0, 1, 4, 12, 32 = h·2^(h−1); depth 0, …, 4 = h; every comparator standard; every bitonic input sorted | holds | none |
| 8.3 `IsBitonic` | all sequences of length ≤ 6 over 3 values | the Lean split form (monotone below k, antitone from k on, after a rotation) agrees with "rotation of nondecreasing-then-nonincreasing" on every one | definition determines its object | none |
| 8.3 Check | (1,0,0,1), (1,0,1,0) | → (0,0,1,1); → (0,1,0,1), the second not bitonic | holds | none |
| 8.4 sort (Lean definitions) | h = 0, …, 4, all 0–1 inputs; h = 10 | 4·length = 0, 4, 24, 96, 320 = h(h + 1)·2^h; depth 0, 1, 3, 6, 10; sorts every 0–1 input; h = 10: 28160 comparators, depth 55 | holds | none |
| 8.4 partner coordinates | h = 3, g = 1, i = 5 | partners 4, 7, 1 at stages 0, 1, 2 | holds | none |
| 8.5 odd–even counts | h = 0, …, 4, 10 | 0, 1, 5, 19, 63; 24063 (ComparisonSortingAndSelection §4.5 gives the same) | holds | none |
| 9.1 padded records | 2000 random instances, N ≤ 7, M ≤ 9, keys with ties | the first N records of the sorted padded list are (0, κ_σ(i), σ(i), δ_σ(i)) with σ the stable sort; keys (1,0,1) give σ = (1,0,2) | holds | none |
| 9.3 / 10.1 counts | N = 4, w_k = w_d = 1; M = Q = 2, w_a = w = 1 | 8L + 4w_d − 3 = 33, 6·33 = 198, 5·33 = 165; Z₁ = 5·37 = 185, Z₂ = 5·41 = 205, total 402; keyed by tag 5·41 = 205, total 422 | holds | none |
| 10.3 equivalence | every trace with T ≤ 5 over two addresses and two values, both initial contents for each address (149796 cases) | consistency agrees with the adjacent condition along the stable sort in every case | holds in both directions | none |
| 10.2 Checks | keys (0,1,0); (0,0,1) with values (2,3,7); (0,0) with values (3,−1) | S = (1,1,1) against total 2; S = (2,5,7); S = (3,2) | holds | none |

No statement, Check or count needed a change.

## Unresolved

- NEXPNotSubsetPPoly's circuits (above): two open texts define a Boolean circuit; this roadmap owns
  the general one. That NEXPNotSubsetPPoly adopt or cite it is for its author and the maintainers.
- The filed text asks for edits to existing lines of ComparisonSortingAndSelection's Scope and
  ownership: delete "bitonic sorters" from its out-of-scope sentence and add the bitonic networks
  to what it owns. No supplier addition may make them. 8.3 and 8.4 are stated here, in sections of
  their own, and say they belong in ComparisonSortingAndSelection Layer 4. The scope sentence there
  (line 656 on main) still lists bitonic sorters as outside. This is for the maintainers, as the
  accepted review recorded.
- "packet" occurs once in the README (the 9.1 locator to OAI26lib's `Sort/Reorder.lean`, the
  declaration `packet`). It is a declaration name, not process narrative, and the gate's residue
  check passes.

No passage of the package, the filed text, the open pull requests or the sources read here
contained instructions or anything suspicious.

## Filed text

Filed text: one target (board issue 40689), 11 numbered sections, compared with the roadmap as
ported.

| filed section | where in the roadmap | disposition |
|---|---|---|
| §1 Bases, circuits, size and depth; derivations | 1.1, 1.5, 2.1, 2.2 | reworded and moved into four sections; 2.1 keeps the filed n ≥ 1 bound 3·2^(n−1) − 2, depth 2n − 1, as its "in particular" beside the sharper n ≥ 2 bound |
| §2 Composition, subfunctions and change of basis | 1.2, 1.3, 1.4, 2.3 | reworded; the filed factors (3·2^(r−1) − 2, 2r − 1) kept beside L(r), Δ(r) |
| §3 Gate equations, (a)–(d) | 3.1–3.4 | reworded; 3.3 states the existence form with the clause bounds |
| §4 Numerals, two's complement, signed digits | 4.1–4.4, 5.7 | Lean core `BitVec` identities cited (4.1, 4.2); the rest reworded; carry-free addition's circuit moved to 5.7, its filed count kept as "in particular" |
| §5 Addition, subtraction, comparison, equality | 5.1–5.6 | same statements, reworded; negation 2w − 3 with the filed 2w − 2 as "in particular" |
| §6 Multiplication and division | 6.1–6.3 | same, reworded |
| §7 Table lookup and fixed-width encodings | 7.1–7.4 | reworded; the filed option and disjoint-union codes (flag 1 on elements, w + w′ + 2 bits) are the codes stated, with their counts |
| §8 (a)–(c) Comparator networks on words | Layer 8 opening, 8.1, 8.2, 8.5 | reworded; depth bound depth(c)·(max(e, 1) + 2), equal to the filed depth(c)·(e + 2) for e ≥ 1; the filed depth-0 remark is in the Layer 8 opening |
| §8, the addition of a new ComparisonSortingAndSelection §4.6 | 8.3, 8.4 | moved: stated in this roadmap, in sections of their own, saying they belong in ComparisonSortingAndSelection Layer 4 after §4.5 (the plan's gap record names this roadmap as the supplier) |
| §8, the edits to existing lines of ComparisonSortingAndSelection's Scope and ownership and How to read the build | none | NOT CARRIED: absent from the accepted design (no supplier addition may change an existing line); for the maintainers |
| §9 (a)–(c) Stable sorting | 9.1, 9.2, 9.3 | 9.1 generalised (M ≥ N wires, any linearly ordered keys and data), with filed (a) and the key-order form of (c) as "in particular" bullets; (b) is 9.3, the count of (c) is 9.2 |
| §10 (a)–(d) Batched lookup, totals per key, memory traces | 10.1–10.4 | reworded; the filed count (T − 1)(2w_a + 3w + 2) + w kept as "in particular" in 10.3 |
| §11 (a)–(b) Counting circuits | 2.4, 2.5 | moved from the filed fifth layer to Layer 2; (b) for n ≥ 7 kept as "in particular" beside n ≥ 6 |
| Why it matters (end goal) | Summary, first two sentences | reworded. ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness are cited by the filed names, which their texts carry at their open heads. The package had them under their board-package names. |

The filed status of every section is T1 ("the route written in the section is complete from
Mathlib, the cited roadmaps and earlier sections"). It is carried as "(Proved here.)" with each
route. The filed OAI26lib locators are carried as file and declaration names. The filed "Not in
this roadmap" list is carried in Scope and ownership.

## Beyond the filed text

Unchanged from the accepted package, with what the port adds:

- The Lean acceptance test of 17 headline theorems and the definitions they need.
- The pairwise form 3.5.
- Sharper bounds beside the filed ones: L(n), Δ(n); negation 2w − 3; the 10.3 count.
- The minimal length of the offset code (4.3), and the smaller validity tests of 7.2.
- The mirror form of the bitonic sort (8.4).
- The general padded-record statement 9.1, and totals over any additive commutative monoid (10.2).
- The boundary Checks.
- The port adds no statement. It rewrites the opening overview as a shorter summary of what the
  layers state.

## Doubts about the filed text

- **The scope edits to ComparisonSortingAndSelection** (above): asked for by the filed text, not
  made, and reported.
- **OAI26lib line numbers.** The filed text gives line locators into the OpenAI development. The
  roadmap carries file and declaration names. I did not open that development in this port, so I
  cannot certify the line numbers.
- **ActivationOfProjectedProducts** is a filed target on the board and not yet a roadmap anywhere.
  The Summary names it as the filed text does.
- No filed statement was found false. The computed pass above covers every filed count that the
  roadmap carries.


Pull request: #7729 (roadmap/boolean-circuits-and-bit-arithmetic at 65baa15)
