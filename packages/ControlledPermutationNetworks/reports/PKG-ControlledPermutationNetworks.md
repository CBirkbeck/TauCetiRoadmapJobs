# Report: PKG-ControlledPermutationNetworks

The package writes out the accepted design (head 686ae99, accepted with no finding and two small
corrections and one note). The layers, sections, statements, routes, Checks and worked examples of
the design are kept as they stand, with their ids (Layers 1–8, sections 1.1–8.2). What changed:
the three non-blocking notes of the accepting review are applied, `Suggested.lean` states the
headline theorems, the README names the declarations of that file at the sections that state them
(with the equivalent Lean form of 3.2, 3.3, 4.4, 5.4, 5.5, 7.3 and 7.4 spelled out where the Lean
statement takes another form), the supplier contracts list the Mathlib declarations the Lean file
uses, and `metadata.toml`, `additions.json` and the manifest are written.

## Headline theorems

| headline | README | stated? | Lean name |
|---|---|---|---|
| Parity: a permutation of Bits(W) acting within a proper subset of W is even | 4.1 | stated | `sign_eq_one_of_actsWithin` |
| Generation, 1 ≤ \|W\| ≤ 3: NOT, CNOT, Toffoli generate Sym(Bits W) | 4.3 | stated | `closure_gates_eq_top` |
| Generation, \|W\| ≥ 4: they generate the alternating group of Bits(W) | 4.3 | stated | `closure_gates_eq_alternatingGroup` |
| One borrowed bit gives every permutation (as words, `Submonoid.closure`) | 4.4 | stated | `mem_closure_gates_of_actsWithin_compl_singleton` |
| Ladder: on 2m − 1 bits a C^m-NOT is a word of 4(m − 2) Toffoli gates, m ≥ 3 | 3.2 | stated | `exists_toffoli_word_controlledNot_of_card_eq_two_mul_sub_one` |
| One borrowed bit: on k + 2 bits a C^k-NOT is a word of 8(k − 3) Toffoli gates, k ≥ 5 | 3.3 | stated | `exists_toffoli_word_controlledNot_of_card_eq_add_two` |
| Rearrangeable networks of depth 2n − 1 on at most 2^n points, ≤ 2^(n−1) switches per layer | 5.3 | stated | `exists_rearrangeable_length_eq` |
| Every permutation of n-bit strings is a product of 2n − 1 controlled toggles of the bits n, …, 1, …, n | 5.4 | stated (without the normalisation clause) | `exists_eq_prod_controlledToggle` |
| A rearrangeable network of depth 2n − 1 with N log N − N + 1 switches on N = 2^n points | 5.5 | stated | `exists_rearrangeable_numSwitches_eq` |
| Lower bound ⌈log₂ \|X\|!⌉ on the switches of a rearrangeable network | 5.6 | stated | `clog_factorial_le_numSwitches` |
| Tables: one sequence of (2n − 1)(m + 1)(2m + 1) scratch moves and scratch-controlled permutations (each controlled step a setting of one layer of a rearrangeable network of depth 2n − 1) whose subsequences give every member of a table | 7.3 (first claim) | stated | `exists_table_sequence` |
| Fixed sequence for the actions of finitely many bit permutations on the sets to which they descend | 7.4 | stated | `exists_fixed_sequence` |

Every headline is statable at the pins; nothing is listed as not statable. Definitions added to make
them statable, each with a real body: `Bits` (maps into `ZMod 2`), `ActsWithin` ((B1) and (B2)),
`controlledToggle` (`Function.update`, made a permutation by `Function.Involutive.toPerm`, with the
involution proved), `controlledNot`, `gates`, `toffoliGates`, `IsLayer`, `settings`, `Realises`,
`Rearrangeable`, `numSwitches`, `toggleBit` (the bit of each step of 5.4, with its bound proved by
`omega`). Not put in the Lean file (README targets only): the decoders (6.2, 7.1, 7.2), the additive
and partitioned factorisations (5.7, 5.8), the partition clauses of 7.3, the counting bound 4.5, the
affine group 4.2, the comparisons 8.1 and 8.2; none is a headline of the Summary.

Lean forms that differ in shape from the README sentence, each stated in the README as an
equivalent or special form at its section:

- 3.2 and 3.3: on a set W of exactly 2m − 1 (resp. k + 2) bits; the README's "on 2m − 1 or more
  bits … on 2m − 1 of them" follows by copies (1.3).
- 4.4: "every permutation of Bits(W′) acting within W′ ∖ {w}", which by 1.1 is exactly the set of
  extensions; "a word" is membership in `Submonoid.closure`.
- 5.4: the normalisation clause (l_j(x) = 0 on the strings with x(1) = ⋯ = x(j − 1) = 0) is not
  part of the Lean statement; its consequence, the count, is 5.5.
- 5.5: for every set of 2^n points (carried along a bijection, 5.2), with depth 2n − 1.
- 7.3: "a network of 5.3" is made explicit as a rearrangeable network of depth 2n − 1 on X, every
  `q(s)` lying in the settings of one of its layers.
- 7.4: for every g ∈ ℱ, s ⊆ I and permutation p of Bits(I) acting within s and agreeing with g on
  s; by 1.4 these p are exactly the actions g_s for the s to which g descends (g(x)|s = p(x)|s
  depends only on x|s, so g descends; g_s and p both act within s and agree with g on s). Bits(D ∪ I)
  is written Bits(D) × Bits(I) with D, I disjoint types.

## Review notes applied

| note | applied |
|---|---|
| C01 ("the collection" never introduced) | 7.3 and 7.4 now say "that library's internal sets"; Downstream consumers says "the padded, relabelled and internal forms of the tables of Layer 7 that the OAI26lib library uses". |
| C02 (borrowed bits are defined at the head of Layer 3, not in 3.1) | Conventions, **Gates**: "borrowed bits at the head of Layer 3". |
| N01 (`lock` is defined for a finite set of positions) | 1.4: "OAI26lib: Lookup/Local.lean, Pres, descent to a finite set, and lock, the action g_s, defined there when the whole set of positions is finite." Checked at commit 25d68c0: `def lock [Finite U] (s : Finset U) (g : Op U) : Op U`, and `Pres (s : Finset U) (g : Op U)` has no finiteness assumption on `U`. |

## What the README could not support

Nothing. No statement of the design was dropped or weakened.

## Notions moved down from later roadmaps

None. The suppliers are FiniteTwoTransitiveGroups and ComparisonSortingAndSelection (on main) and
BooleanCircuitsAndBitArithmetic (open pull request, earlier in the merge order, line 569; this
roadmap is line 570).

## Duplication sweep and removals

No removal. Searches, by object, at the pins and on main and the open heads (index of
2026-12-24T13:17:44Z):

- Pinned Mathlib and Tau Ceti, `grep -rliE` for Toffoli, rearrangeab, Beneš/Benes, Waksman,
  reversible gate or circuit, controlled-NOT, CNOT: no file. Tau Ceti has comparator networks
  (`TauCeti/Combinatorics/ComparatorNetwork/`, cited in 8.1), Hall-type lemmas
  (`TauCeti/Combinatorics/Hall/`: deficiency and threshold forms, not the 2-regular halving), and
  the 2-transitivity of the one-dimensional affine group of a division ring
  (`TauCeti/GroupTheory/SpecificGroups/Affine/Primitive.lean`, `isMultiplyPretransitive_two`), which
  is not the 3-transitivity of `AGL_d(2)` that 4.3 cites from FiniteTwoTransitiveGroups §2.3.
  Mathlib's `Equiv.prodCongrRight`, `Equiv.prodCongr`, `Equiv.Perm.sign_prodCongrRight`,
  `Function.Involutive.toPerm` are used as carriers, not restated.
- `roadmaps grep -i --readme-only`: Toffoli (only QuantumCircuitsAndFaultTolerance, qudit unitary
  gates, a different object); rearrangeab, Bene[sš], borrowed bit, controlled toggle, reversible
  gate/circuit/logic, Waksman: no match anywhere; permutation network (only a remark of
  NetworkCodingAndMulticast); switching network (historical remarks in unrelated roadmaps);
  "scratch register/move", "finite width", "bit strings": ArithmeticTensorProductFormulaPartIV,
  VIII, IX (encodings of finite width, plans over bit strings, batched lookup: other objects),
  CommunicationComplexity, SatisfiabilityComplexity, RuntimeAnalysisOfEvolutionaryAlgorithms,
  InformationTheoreticCryptography, QuantumOptimization (bit strings as a carrier only); none
  states permutations acting within a set of positions, controlled toggles, rearrangeable networks
  or decoders in this sense. "decoder" matches coding-theory decoders (ChannelCoding and others),
  a different notion.
- Board packages: ExtractionOfGaussianFlagsPartV (target stage) cites this roadmap by its filed ids
  "§§1–2, 4–5, 7–8"; the consumer paragraph gives the map to the ids here.
- `scratch/overlaps.md`: no open pull request changes this roadmap, no dropped id, no id defined
  only by a revision, no second copy. Closest in vocabulary: BooleanCircuitsAndBitArithmetic
  (supplier, §§1.1, 1.3, 1.4 cited; its lookup §7.1 and comparator networks on words, Layers 8–10,
  named in Scope as its own), ArithmeticTensorProductFormulaPartIV and VIII, NoPatchRuleByDiagonalization
  Parts IV and V (homonyms only), ComparisonSortingAndSelection (supplier) and
  AlgebraicCircuitsAndValiantsClasses (arithmetic circuits). No object has two owners.
- Ownership against open work was checked with the tools above against all open heads.

## Adversarial pass

Values computed in this package (scratch simulation over all states, kernel `decide` on the Lean
definitions, hand computation marked "hand"). Statements carried unchanged from the accepted design
were recomputed there and in the accepting review; the rows below cover every statement written or
changed here and the Lean definitions.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `controlledToggle` is an involution (Lean body) | proof in the file; `decide` on 2, 3, 4 bits | NOT·CNOT on 00 gives 10, CNOT·NOT gives 11 (product convention); Toffoli of bit 0 by 1, 2 sends 011 to 111, fixes 010 | as the Conventions witness says | none |
| `controlledNot`, k = n − 1 odd, k ≤ n − 2 even (4.1 second bullet, on the Lean carrier) | Toffoli on 3 bits, Toffoli on 4 bits, CNOT on 2 bits, by kernel `decide` | sign −1, 1, −1 | agrees with 4.1 | none |
| `toggleBit` | n = 1, 2, 3, 4 (`decide` for n = 1, 3; script) | [0], [1,0,1], [2,1,0,1,2], [3,2,1,0,1,2,3] | the bits n, …, 1, …, n shifted to 0-based, palindromic, so the order of action is immaterial | none |
| 3.2 Lean form (exactly 2m − 1 bits) | m = 3, …, 7, all states | bits 5, 7, 9, 11, 13; gates 4, 8, 12, 16, 20; borrowed bits 1, 2, 3, 4, 5 = m − 2; word equals the C^m-NOT on every state | true | special-form bullet added to 3.2 |
| 3.3 Lean form (exactly k + 2 bits, k ≥ 5) | k = 3, …, 9, both alternations, all states | (k₁, k₂) = (2,1), (3,1), (3,2), (4,2), (4,3), (5,3), (5,4); gates 4, 10, 16, 24, 32, 40, 48 against 8(k − 3) = 0, 8, 16, 24, 32, 40, 48; correct on every state | 8(k − 3) from k = 5, as stated | special-form bullet added to 3.3 |
| 4.4 Lean form (acting within W′ ∖ {w}) | W′ = {1, 2}, w = 2 (hand); W′ = {1, …, 5} with the transposition (0000 0001) extended (design Check) | within {1}: identity and the NOT of bit 1, both gates; extension = (00000 00010)(00001 00011), even, in the alternating group = closure for \|W′\| = 5 ≥ 4 | true; for \|W′\| = 2, 3 the subgroup closure is everything and equals the submonoid closure (finite group) | equivalent form stated in 4.4 |
| 4.3 Lean, \|W\| = 1 | hand | the only gate is the NOT (the controls are a subset of the empty type); closure has order 2 = 2! | true | none |
| 5.2 Lean carriers | `IsLayer` on {{1,2},{2,3}}; `settings` of the empty layer | not pairwise disjoint, so not a layer; closure of ∅ = trivial group | as the definitions in prose | none |
| 5.3 Lean (X empty, \|X\| < 2^n) | X = ∅, n = 1; 3 points, n = 2 (design networks) | empty layers, only the identity to realise; depth 3, 3 switches | true; padding by empty layers (5.2) gives depth exactly 2n − 1 | none |
| 5.5 added form (every set of 2^n points) | n = 1, …, 5 | plain (2n − 1)2^(n−1) = 1, 6, 20, 56, 144; normalised 1, 5, 17, 49, 129 = n·2^n − 2^n + 1; Nat subtraction n·2^n ≥ 2^n for n ≥ 1 | true; the normalised network keeps the 2n − 1 layers | bullet added to 5.5 |
| 5.6 Lean | \|X\| = 0, 1, 2, 3, 4, 8, 16 | `Nat.clog 2` of 1, 1, 2, 6, 24, 40320, 16! = 0, 0, 1, 3, 5, 16, 45 | true; \|X\| = 2 needs one switch, as the transposition must be a setting | none |
| 7.3 Lean (network made explicit) | m = 0, n = 1, A = {a}; A empty; S empty | length 1·1·1 = 1, the one step ctl(s ↦ π_a), π_a ∈ {1, (x₁ x₂)} = settings of the layer {X}; A empty: any sequence; S empty: Sym(S × X) trivial | true | first bullet of 7.3 reworded to name the network |
| 7.3 lengths | (n, m) = (1,0), (1,1), (2,1), (2,2), (3,3) | 1, 6, 18, 45, 140 | consistent with L·r·(2m + 1), L = 2n − 1, r = m + 1 | none |
| 7.4 equivalent form | I = {1, 2}, g = (x ↦ x + x(2)e₁), s = {2} and s = {1} (hand) | s = {2}: p acting within {2} and agreeing with g on bit 2 is the identity = g_s; s = {1}: p(x)(1) would have to be x(1) + x(2), not a function of x(1), so no such p and g does not descend | the two forms pick out the same pairs | equivalent form stated in 7.4 |
| 7.4 Lean lengths | I = {1}, ℱ = {NOT}, m = 1 | 1·2 ≤ 2; \|D\| = 2; (2 − 1)·2·3 = 6 | true | none |

Context: every Lean declaration carries its binders in its own signature (no section `variable`s;
the file has none). The `#check @name` comparison was done in one scratch file for the 23 declarations other than the
abbreviation `Bits`: every hypothesis of the README sentence is in the elaborated type (`Fintype`, `DecidableEq`,
the cardinality bounds, `1 ≤ n`, `3 ≤ m`, `5 ≤ k`, `2 ≤ Fintype.card W`, the divisibility of
`Fintype.card S`); nothing changed after the comparison. Generality: README and Lean agree up to
the equivalent forms listed under the headline table; the Lean file states no theorem more general
or less general than the README sentence it names.

## Elaboration

`lake env lean` on `Suggested.lean` from the content checkout, at the pins: exit 0, 12 warnings
"declaration uses `sorry`" (the 12 theorems), no other message. The header is `module` followed by
`public import Mathlib.Algebra.Field.ZMod` and `public import Mathlib.GroupTheory.SpecificGroups.Alternating`
(from `#min_imports`; its third suggestion, `Std.Internal.Order.Automation`, is another package and
was left out; the file elaborates without it). No `set_option`, no sorry'd data, and no Tau Ceti
module is needed.

## Check outputs

Dependency direction:

    depcheck: 118 roadmaps, 527 edges, 0 problem(s)

Sections:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560)
    sections: 0 finding(s) against 03248e3b08b9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Full gate on a scratch clone of the content repository (README, `Suggested.lean`, `metadata.toml`
copied into the roadmap folder; no supplier addition):

    gate ControlledPermutationNetworks: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

## Supplier additions

None: the accepted plan has `gaps: []`, and no statement was found missing at this stage.
`additions.json` is `{"additions": []}`; `design/plan.json` is unchanged.

## Metadata

`topic = "math.CO"`, `core = true`: the roadmap builds permutation group theory of bit strings and
rearrangeable networks of switches (combinatorics), not circuits as a model of computation.

## Sources

- The five works of the design are kept (SPMH03, Bar95, Kan05, Pip92, OAI26lib); locators unchanged.
- OAI26lib's `version_note` is shortened to the commit, licence and status. The declarations cited,
  all read at commit 25d68c0: Gate.lean `Based`, `Gate`; Local.lean `localize`, `move`, `Pres`,
  `lock`, `small_menu`; Bisect.lean `toggle`, `pairing`, `route`, `factors`; Factors.lean `Factors`,
  `toggle`, `factors_bucket`; Partition.lean `factors_keeps`, `factors_respects`; Sequence.lean
  `Steps`, `Click`, `Mask`; Compile.lean `dirty`, `Gate`, `query`, `layer`, `compile`, `lookup`;
  Line.lean `recover`, `field_mask`, `mask`; H.lean `hlookup`; Rep.lean `scripts`. Local.lean was
  reread for N01 (signatures of `Pres`, `lock`, `small_menu`).
- Classical attribution: the count N log N − N + 1 of 5.5 is classically Waksman, *A permutation
  network*, J. ACM 15 (1968), 159–163 (DOI 10.1145/321439.321449). The sources service was asked
  again (without a request file): "dl.acm.org: HTTP 403 … no legal source found"; nothing was
  recorded, and the fact stays "written here", as in the design. No request file was written: no
  statement depends on an unread text.

## Untrusted text

Nothing in the filed text, the reviews, the fetched Lean file or the other roadmaps read asked for
an action; nothing to quote.

## Filed text

Board issue #41520; filed sections against the package (the ids are the design's, unchanged).

| filed section | where | status |
|---|---|---|
| Scope paragraph | the whole README, layers ordered by dependencies (§6 before §3) | reworded |
| Relation to the tree | Scope and ownership; Summary | reworded; the sweeping sentences ("no roadmap of the tree treats …") are not carried, as the rules on claims about the project forbid; GraphConnectivityAndFlows §6.9 in Scope and ownership |
| Owned elsewhere | Exact supplier contracts; Scope and ownership | cited; BooleanCircuitsAndBitArithmetic filed §1(b) → its §1.1 (B_r in its Conventions), filed §2(a) → its §1.3 with §1.4, following that text to its present ids at its open head |
| Notation and conventions | Conventions | reworded; status words T1/T2 replaced by the routes (§3(b) below) |
| §1 preamble, (a), (b) | 1.1 | same |
| §1(c) | 1.2 | same |
| §1(d) | 1.3 | same |
| §1(e) | 1.4 | same |
| §2(a) | 2.1 | same |
| §2(b) | 2.2 | same |
| §2(c) | 2.3 | same |
| §3(a) | 4.1 | same; Lean `sign_eq_one_of_actsWithin` |
| §3(b) | 4.3 | same statement; status carried: Shende et al., Theorem 33, with its proof outlined as filed (the n = 4 and n = 5, 6 patches included), a complete route beside it; Lean `closure_gates_eq_top`, `closure_gates_eq_alternatingGroup` |
| §3(c) | 4.4 | same; Lean in the equivalent form of 1.1 |
| §3(d) | 4.5 | same |
| §4(a)–(c) | 5.1 | same |
| §5 preamble | 5.2 | same |
| §5(a) | 5.3 | same |
| §5(b) | 5.4 | same |
| §5(c) | 5.5 | same, plus the form on any set of 2^n points |
| §5(d) | 5.6 | same |
| §5(e) | 5.7 | same |
| §5(f) | 5.8 | same |
| §6 preamble, (a) | 3.1 | moved (Layer 3) |
| §6(b) | 3.2 | moved; same, plus the exact-size form |
| §6(c) | 3.3 | moved; same for k ≥ 5, plus the k = 3, 4 clause and the exact-size form |
| §7 preamble | 6.1 | same |
| §7 decoders, (a), (b) | 6.2 | same |
| §8(a) | 7.2 | same; derived from the general 7.1 |
| §8(b) | 7.3 | same; the network of the first claim named explicitly (rearrangeable, depth 2n − 1), as the filed "a network of §5(a)" says |
| §8(c) | 7.4 | same, plus the equivalent form of 1.4 |
| §9(a) | 8.1 | same |
| §9(b) | 8.2 | same |
| Not in this roadmap | Scope and ownership, last paragraph | same |
| Why it matters (end goal) | Summary, first paragraph | reworded: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, through ExtractionOfGaussianFlags Parts V and VI |

No row is `corrected` (no earlier repair corrected a filed statement) and none `NOT CARRIED`.

## Beyond the filed text

- Kept from the design: 4.2 (affine group as words in NOT and CNOT gates), 7.1 (decoders over every
  finite field of characteristic 2 with at least m + 2 elements), the k = 3, 4 clause of 3.3, the
  general-decoder clause of 7.3, the complete route of 4.3 with FiniteTwoTransitiveGroups §2.3, the
  API bullets, Checks and worked examples listed in the design report, 8.1's comparison with the
  count of 5.5, and the Downstream consumers section.
- Added here: `Suggested.lean` with the twelve headline theorems and their definitions; the
  exact-size forms of 3.2 and 3.3; the equivalent forms of 4.4 and 7.4; the form of 5.5 on any set
  of 2^n points; the explicit network of 7.3; the **Lean** convention; the Mathlib declarations of
  the Lean file in the supplier contracts and the *Needs* line of 2.2.

## Doubts about the filed text

- §3(b), status T2: carried as filed. The source's proof (Shende et al., Theorem 33) rests on its
  Theorem 31, stated for n = 3 and n > 4, and its Lemma 20 takes its count from Barenco et al.,
  Corollary 7.4, stated for n ≥ 7; the filed outline patches n = 4, 5, 6, and the README adds a
  route with no case distinction (as in the design).
- The filed Check of §6 claims by exhaustive search that no shorter Toffoli word gives the C⁴-NOT
  (8) or the C³-NOT (4). Not repeated; the README carries only the computed facts (the (AB)² word
  of 8 gates; the construction's 4 and 10).
- No filed statement found false.
