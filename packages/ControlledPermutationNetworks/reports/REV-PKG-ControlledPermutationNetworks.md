<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44765#issuecomment-8039487060 -->
Review (claude) of 8c87b61

Verdict: accepted

**Source independence:** 14 passages compared with 5 sources, none shared beyond a run of 8 words in a one-line statement; largest share OAI26lib, 15 of 30 section-level citations; contents compared with OAI26lib (its files Gate, Bisect, Local, Factors, Partition, Sequence, Compile, Line, H, Rep): independent, since Local and Compile each serve three layers and no layer maps to one file; Layer 4 cites Shende et al. out of that paper's order.

**Research link:** Generation is Shende, Prasad, Markov and Hayes (2003), Theorem 33; the Toffoli words are Barenco et al. (1995), Lemmas 7.2, 7.3 and Corollary 7.4; the depth 2n − 1 networks are the Beneš network as in Pippenger (1992) and Kannan (2005); the tables are forms proved in the OpenAI formal library. Rests on the README's sources, each opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the tables and decoders of Layers 6–7, carried only by the openai/math library. Other headlines: IEEE Trans. CAD 22(6), 2003; Phys. Rev. A 52, 1995; IEEE Trans. Computers 54(5), 2005 (arXiv listings read). Field: combinatorics and permutation groups; no personal mathematics found; built directly on Mathlib.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no statement, Check, route or Lean signature was found false, unsupported or unowned, `Suggested.lean` elaborates with `sorry` as its only warning, and every sampled locator holds at the printed page or declaration it names. The mathematics was recomputed section by section (the ladder and one-borrowed-bit words on all states, the switch counts, the word-length bounds, the 3-cycle of 4.3, the decoder counts). There are three small corrections (a pair of true minimality facts of the filed Check of §6 that the Check of 3.3 does not carry; a Mathlib lemma listed under the wrong file; two Lean hypotheses the statements do not need) and one format note, none blocking.

## C01 — The Check of 3.3 leaves out the two minimality facts of the filed Check, and both are true

A reader of the second Check of 3.3 (line 226 of `packages/ControlledPermutationNetworks/README.md`) learns that for k = 4 the count 8 "is attained by another word", but not whether 8 is the least, nor whether the 4 gates of the construction at k = 3 can be improved. The filed text (§6, Check, board issue 41520) says both: no shorter word of Toffoli gates on the six bits is the C⁴-NOT, and no word of fewer than 4 Toffoli gates on the five bits is the C³-NOT. The package's report lists them as not repeated because they were not recomputed.

I recomputed them. On five bits there are 30 Toffoli gates and 15,696 permutations that are words of at most 3 of them; the C³-NOT is not among these and is a word of 4. On six bits there are 60 Toffoli gates, 2,791 permutations that are words of at most 2 and 117,091 that are words of at most 3; none of the 2,791² = 7,789,681 products of two words of length at most 2 equals the C⁴-NOT composed with a word of length at most 3, so no word of at most 7 Toffoli gates is the C⁴-NOT, while the word (A B)² of the Check has 8. The smallest change: add to that Check "and by no shorter word of Toffoli gates on the six bits; for k = 3 no word of fewer than 4 Toffoli gates on the five bits is the C³-NOT (both by exhaustive search)". These are sentences of a Check, not a numbered statement of the filed text, so I do not count their absence as a departure.

## C02 — `Submonoid.exists_list_of_mem_closure` is not in the file the supplier contract names

In "From Mathlib" (line 665) the sentence on `Mathlib/Algebra/Group/Submonoid/Basic.lean` gives `Submonoid.closure` and, in the same breath, `Submonoid.exists_list_of_mem_closure`. At the pin `Submonoid.closure` is in that file, but `Submonoid.exists_list_of_mem_closure` is in `Mathlib/Algebra/Group/Submonoid/Membership.lean`, so an implementer who opens the named file does not find the lemma that turns membership in the closure into a list of gates. Name the second file for the lemma. (The lemma does what the contract says: a scratch statement deriving a list of gates with product π from the Lean form of 4.4 through it elaborates.)

## C03 — Two Lean hypotheses on the number of bits are not needed by the statements they stand in

`closure_gates_eq_top` assumes `1 ≤ Fintype.card W` and `mem_closure_gates_of_actsWithin_compl_singleton` assumes `2 ≤ Fintype.card W`. Both statements hold without them: for `W` empty, `Bits W` is one point, the permutation group is trivial and every subgroup is `⊤`; for `W = {w}`, a permutation acting within `{w}ᶜ = ∅` is the identity by (B1), which lies in every submonoid. The README states 4.3 and 4.4 for n ≥ 1 and for at least two bits, so the Lean agrees with the prose; the hypotheses are harmless and only make the two signatures slightly weaker than they could be. Would drop them, or keep them so that the Lean reads as the README does; either is fine. (The hypothesis `1 ≤ n` of `exists_rearrangeable_numSwitches_eq` is needed: at n = 0 the truncated count `0 * 2^0 − 2^0 + 1` is 1, and a network of length 0 has no switch.)

## N01 — One line of `Suggested.lean` is 101 characters long

Line 180, in the docstring of `exists_eq_prod_controlledToggle`, exceeds the 100-character limit by one character.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ControlledPermutationNetworks/Suggested.lean` from the content checkout: 12 warnings, all "declaration uses `sorry`", one per theorem, no error. No `set_option`, no sorried data, no `lemma`, `module` header with two Mathlib imports, every declaration has a docstring, all binders are explicit in each signature (no `variable` block, so none can be lost; the elaborated types agree with the README statements). The definitions `controlledToggle` (an involution, proved), `controlledNot`, `gates`, `toffoliGates`, `ActsWithin`, `IsLayer`, `settings`, `Realises`, `Rearrangeable`, `numSwitches`, `toggleBit` have real bodies.

**One-tactic probe, all 12 theorems.** Each `sorry` replaced in turn by `simp`, `rfl`, `infer_instance`, `exact?`, `aesop`, `decide` on scratch copies: 12 errors out of 12 for every tactic. Nothing is padding; none restates a definition or mirrors a Check.

**Headline theorems (README Summary) against the Lean file.** Generation: `sign_eq_one_of_actsWithin` (4.1), `closure_gates_eq_top` and `closure_gates_eq_alternatingGroup` (4.3), `mem_closure_gates_of_actsWithin_compl_singleton` (4.4). Rearrangeable networks: `exists_rearrangeable_length_eq` (5.3), `exists_eq_prod_controlledToggle` (5.4), `exists_rearrangeable_numSwitches_eq` (5.5), `clog_factorial_le_numSwitches` (5.6). Borrowed bits: the two `exists_toffoli_word_controlledNot_…` theorems (3.2, 3.3). Tables: `exists_table_sequence` (7.3), `exists_fixed_sequence` (7.4). All are stated; the module docstring says none is unstatable, which is right. Every backticked name the README gives as its own is declared in the Lean file.

**Adversarial table** (sampled targets, headlines, and the targets the corrections touch).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, product order | W = {1,2}, g = NOT of 1, h = CNOT of 2 by 1 | gh(00) = g(00) = 10; hg(00) = h(10) = 11 | as stated | none |
| 1.1 Check, (B1) alone | W = {1,2}, permutations fixing bit 2 | 2·2 = 4 of them; x ↦ x + x(2)e_1 has new bit 1 depending on bit 2 | as stated | none |
| 1.3 σ♯ and conjugation | σ = (1 2 3), e_1; general identity at σ(e(i)) | e_1∘σ⁻¹ is 1 at σ(1) = 2, so σ♯(e_1) = e_2; x∘σ gives 1 at σ⁻¹(1) = 3; both sides of the identity give g(x∘σ∘e)(i) | as stated | none |
| 1.4 Check | x ↦ x + x(2)e_1 on {1,2} | 00 ↦ 00, 01 ↦ 11: agree on {1} before, differ after; bit 2 unchanged | as stated | none |
| 2.1 | Y = {0,1}; τ_zτ_z′ | (y, b + z′(y) + z(y)); 4 toggles = 2·2 permutations keeping y | as stated | none |
| 2.2 gates, Lean form | `controlledNot 0 ∅` on `Fin 1`; x ↦ x + x(u)e_u | scratch proof: 0 ↦ 1 (the NOT); the second map sends both strings to bit 0, not injective | as stated | none |
| 2.3 conjugation | S = ℤ/3, g(s) = s + 1 | (0,x) ↦ (1,x) ↦ (1,q(1)x) ↦ (0,q(1)x): q∘g, not q∘g⁻¹ | as stated | none |
| 3.1 doubling | both alternations, symbolic; f = g = 1 | t gains g(b+f) + gb = fg; b gains 2f = 0; with f = g = 1 the NOT of t | as stated | none |
| 3.2 ladder | m = 3,…,7, all 2^(2m−1) states; every L_k | lengths 4, 8, 12, 16, 20; word = C^m-NOT on all states; L_k adds v_1⋯v_(j+1) to c_j for j ≤ k on all states; m = 2 would give 0 gates | as stated; m ≥ 3 needed | none |
| 3.3 one borrowed bit | k = 3,…,9, all 2^(k+2) states | (k_1,k_2) = (2,1),(3,1),(3,2),(4,2),(4,3),(5,3),(5,4); lengths 4, 10, 16, 24, 32, 40, 48 against 8(k−3) = 0, 8, 16, …; all equal the C^k-NOT; (A B)² is the C⁴-NOT on all 64 strings; least lengths 4 (k = 3) and 8 (k = 4) by search | as stated | C01 |
| 4.1 parity | P_I for the three 2-subsets of {1,2,3}; exchange of two bits on W = {1,2} | sign = sign(ḡ)^(2^|J|), exponent even; P_I ∩ P_J = P_(I∩J), so 3·24 − 3·2 + 1 = 67; the exchange is the transposition (01 10), odd | as stated; I ≠ W needed | none |
| 4.3 generation | g = (0 e_1)(e_2 e_1+e_2), h = (0 e_3)(e_4 e_3+e_4) on four bits; n = 1, 2, 3 | (gh)² moves exactly 0 ↦ e_1 ↦ e_3 ↦ 0; n = 1: NOT only, order 2; n = 2: affine group 4·6 = 24 = 4!; n = 3: Toffoli = C^(n−1)-NOT is a transposition; n = 0: trivial group | as stated | C03 |
| 4.4 | n + 1 ≤ 3 and ≥ 4; W′ = {w} | extension acts within W ≠ W ∪ {w}, even by 4.1; for one bit the hypothesis forces π = 1 | as stated | C03 |
| 4.5 | n = 4, 5, 6 | b = 28, 55, 96; bounds 8.903, 20.089, 44.697; closed form 3.819, 9.029, 20.486; n = 1, 2, 3: 1, 4, 12 gates | as stated | none |
| 5.1 halving | Y = 𝔽₂, p(y,b) = (b,y), l = r = id; l = 0 | c(y,b) = (y+b, b); with l = 0 one needs y + r(b) = b for both y | as stated | none |
| 5.3 | recursion at the least n, sizes 2,…,8 | depths 1,3,3,5,5,5,5; switches 1,3,6,9,12,15,20 (s(5) = 4 + 3 + 2); layer bound m ≤ 2^(n−1) and 2·2^(n−2) | as stated | none |
| 5.4 / `toggleBit` | n = 2 both networks by enumeration; i = 0,…,2n−2 | 6 switches realise 24 permutations, 5 normalised switches realise 24; bits n−1,…,0,…,n−1, bound n−1−i < n and i+1−n ≤ n−1; n = 0 gives the empty product on a trivial group | as stated | none |
| 5.5 | n = 1,…,4; n = 0 in Lean | (2n−1)2^(n−1) = 1, 6, 20, 56; Σ 2^(n−j) = 2^(n−1) − 1; normalised 1, 5, 17, 49; at n = 0 the truncated count is 1 | as stated; n ≥ 1 needed | none |
| 5.6 | N = 2, 4, 8, 16; two overlapping switches | ⌈log N!⌉ = 1, 5, 16, 45; {1,2},{2,3} generate a group of order 6 > 2², so the layer condition is needed and is in `Rearrangeable` | as stated | none |
| 5.8 partitions | fibres {1,2},{3,4}, π = (1 3)(2 4) | respects fibres, κ∘π ≠ κ; M(ρ) for the exchange of the two values; count (2n−1) + (2n−1) groups | as stated | none |
| 6.2 compilation | Q_i(a) symbolically; r = 0 | (s,x) ↦ (μs, x) ↦ (μs, φ(ρ_i(μs))x) ↦ (s, …); product gives φ(Σρ_i(μ_(i,a)s)) = φ(δ_a); length r(2m+1) = 6, 15, 28 for m = 1, 2, 3; empty sum 0 ≠ δ_a | as stated | none |
| 7.1 decoder | (m,|K|) = (1,4),(2,8),(3,16),(2,4),(3,8); m = 0; m = 3, |K| = 4 | |K|^m·2^m = 8, 256, 32768, 64, 4096 pairs; m = 0: one node, ρ = constant 1 = δ_a iff |A| = 1; three nonzero elements < 4 nodes | as stated | none |
| 7.2 | m = 0,…,3 | 2^(m+1) ≥ m + 2; (2^(m+1))^m = 1, 2², 2⁶, 2¹²; `GaloisField.card` needs m + 1 ≠ 0 | as stated | none |
| 7.3 / `exists_table_sequence` | m = 0; n = 1; S empty | lengths (2n−1) and (m+1)(2m+1); for S empty the group is trivial | as stated | none |
| 7.4 / `exists_fixed_sequence` | I = {1}, ℱ = {NOT}, m = 1 | |ℱ|·2^|I| = 2 ≤ 2; |D| = 2; length 1·2·3 = 6; scratch instance at `D = Fin 2`, `I = Fin 1` elaborates | as stated | none |
| 8.1 | network (0,1),(2,3),(0,2),(1,3),(1,2); h = 2, 3, 4 | 2⁵ settings give 24 distinct permutations; output x∘t_1⋯t_s; counts 5, 19, 63 against 5, 17, 49 and bounds 5, 16, 45 | as stated | none |
| 8.2 | NOT, CNOT, Toffoli over B₂; exchange of two bits | 1, 1, 2 gates; 3 CNOT gates against the bound 6 | as stated | none |

**Library declarations opened at the pins.** Mathlib: `Equiv.Perm` (`Logic/Equiv/Defs.lean`), `Equiv.prodCongrRight`, `Equiv.prodCongr` (`Logic/Equiv/Prod.lean`), `Equiv.Perm.sign`, `sign_prodCongrRight` (product of the signs), `sign_permCongr`, `closure_isSwap` (`GroupTheory/Perm/Sign.lean`), `alternatingGroup`, `Equiv.Perm.closure_three_cycles_eq_alternating`, `card_alternatingGroup` (with `[Nontrivial α]`) (`GroupTheory/SpecificGroups/Alternating.lean`), `Nat.card_perm` (`Data/Finite/Perm.lean`), `Finset.all_card_le_biUnion_card_iff_existsInjective'` (`[Finite ι]`) (`Combinatorics/Hall/Finite.lean`), `Matrix.TransvectionStruct`, `Matrix.diagonal_transvection_induction_of_det_ne_zero` (`LinearAlgebra/Matrix/Transvection.lean`), `Matrix.toLin'`, `Lagrange.basis`, `Lagrange.eq_interpolate` (injective nodes, degree below the number of nodes), `Module.Projective.exists_dual_eq_one` (semifield, x ≠ 0), `GaloisField`, `GaloisField.card` (n ≠ 0), `CharP`, `Equiv.swap`, `Function.Involutive.toPerm` (`Logic/Equiv/Basic.lean`), `Subgroup.closure`, `Submonoid.closure`, `Function.update`, `Set.PairwiseDisjoint`, `Nat.clog`, `Real.logb`: all present where the contract says, except the lemma of C02. Tau Ceti: `TauCeti.ComparatorNetwork`, `TauCeti.comparator`, `TauCeti.comparator_eq_ite` (keeps x when x i < x j, else x ∘ swap), `TauCeti.ComparatorNetwork.apply`, `.Sorts`, `.sorts_of_sorts_bool` in `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`; `TauCeti.ComparatorNetwork.clog_factorial_le_length` in `…/ComparisonTree.lean`. Neither library has Toffoli gates, rearrangeable networks or controlled toggles (searched by object).

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FiniteTwoTransitiveGroups §2.3 | yes, on main | yes: last bullet, for `K = ZMod 2` the group V ⋊ GL(V) is 3-transitive on 2^d points | 2-transitivity for n ≥ 2 follows; n = 1 handled apart |
| 8.1 | ComparisonSortingAndSelection §4.1 | yes, on main | yes: comparators (min at the first wire, max at the second), output as x ∘ π, the first Check network | the comparator (i, i) changes nothing there too |
| 8.1 | ComparisonSortingAndSelection §4.2 | yes, on main | yes: a network sorting `Bool` sorts every linear order | |
| 8.1 | ComparisonSortingAndSelection §4.5 | yes, on main | yes: (k² − k + 4)·2^(k−2) − 1 comparators for k ≥ 2 | 5, 19, 63 for k = 2, 3, 4 in its Check |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.1 | yes, at the head of its open pull request | yes: bases, circuits, size, depth; B_r in its Conventions | earlier in the merge order |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.3 | yes, same head | yes: sizes add, depths add at most | |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.4 | yes, same head | yes: juxtaposition on the same inputs | |

Scope and ownership also names ComparisonSortingAndSelection §4.3 (present, the ⌈log₂ n!⌉ bound), BooleanCircuitsAndBitArithmetic §7.1 and Layers 8–10 (present, with those subjects) and GraphConnectivityAndFlows §6.9 (present: k-regular bipartite multigraphs have a perfect matching for k ≥ 1). No gap, no "must provide" line, no supplier addition (`additions.json` is empty, and nothing needed one).

**Dependency check.** Output: `depcheck: 118 roadmaps, 527 edges, 0 problem(s)`; no UPWARD or CYCLE line. **Section check.** No finding (no cycle, no unresolved citation, no section without its needs); BooleanCircuitsAndBitArithmetic was read at the head of the open pull request that adds it. Every `*Needs:*` line was read: each lists the sections its statement and route use (4.3 lists 3.3, which makes Layer 3 precede Layer 4), with full roadmap names and section signs.

**Sources, the seeded sample.** 1.3: OAI26lib `Lookup/Local.lean`, `localize` (a homomorphism along an embedding) and `move`: present. 2.1: `Lookup/Bisect.lean`, `toggle`: present. 2.2, 5.5, 8.1, 8.2: written in the roadmap, no source locator; their supplier citations are in the table above. 3.2: Barenco et al., Lemma 7.2, n ≥ 5 and 3 ≤ m ≤ ⌈n/2⌉, 4(m − 2) Toffoli gates, printed p. 18, the remark on bits in any state on p. 19 (Bar95 lines 698–744). 3.3: Lemma 7.3, printed p. 19 (two ∧_m and two ∧_(n−m−1) gates, n ≥ 5, 2 ≤ m ≤ n − 3), Corollary 7.4, printed p. 20 (n ≥ 7, 8(n − 5) Toffoli gates) (Bar95 lines 745–791). 4.3: Shende et al., Theorem 33, printed p. 17; Lemma 11, p. 8; Lemma 7, p. 7; Lemmas 19 and 20, p. 11; Lemma 21, p. 12; Theorem 22, p. 13; Theorem 31, p. 16 (stated for n = 3 and n > 4, as the README says) (SPMH03 lines 257, 371, 457, 482, 490, 528, 950, 991). Also Lemma 8, p. 7, Corollary 13, p. 9, Corollary 34, p. 18. 5.4: Kannan, Section II: the Beneš network of 2 log N − 1 stages, two outer stages around two half-size networks, called rearrangeable (Kan05 lines 104–142). 5.8: `Lookup/Partition.lean`, `factors_keeps` (2n layers), `factors_respects` (4n layers); `Lookup/Factors.lean`, `factors_bucket`. 6.2: `Lookup/Sequence.lean`, `Mask`; `Lookup/Compile.lean`, `query` (length m + 1 + m), `layer`, `compile`. 7.1: `Lookup/Line.lean`, `recover`, `field_mask` (m + 1 distinct units of K, a decoder on K^m × T). 7.2: `Lookup/Line.lean`, `mask` (|A| ≤ 2^m, 2^(m(m+1)) dividing |S|, `GaloisField 2 (m+1)`). 7.4: `Lookup/Local.lean`, `small_menu` (menu of at most 4|I|(m+1)(2m+1) + 1 gates); `Lookup/Rep.lean`, `scripts`. Also read: Pippenger, Section 1, printed p. 1; Theorem 2.1, pp. 2–3 (4n log n edges, two-colouring); Theorem 2.2, p. 3 ((n/4) log n for n ≥ 4 a power of 2). All 15 sampled targets hold; the author flagged no locator as unverified. Every cited work is in `sources.toml`.

**Duplication and ownership.** No roadmap on main and no open roadmap pull request states rearrangeable networks of switches, toggles of bit strings, Toffoli words or borrowed bits (searched by object across main and the open heads). QuantumCircuitsAndFaultTolerance (open) has unitary gates on qudits, which the Scope paragraph excludes ("gates on quantum states"). Ownership against the open pull requests whose files the tools reach was checked; nothing this roadmap owns is owned elsewhere, and no declaration of the Lean file shares a fully qualified name with another roadmap's.

Overlap check: read BooleanCircuitsAndBitArithmetic, ComparisonSortingAndSelection, AlgebraicCircuitsAndValiantsClasses, ArithmeticTensorProductFormulaPartIV, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartV, QuantumCircuitsAndFaultTolerance; nothing shared (comparator networks and the ⌈log₂ N!⌉ bound for them: ComparisonSortingAndSelection, cited in 8.1; circuits, lookup by an address and batched lookup: BooleanCircuitsAndBitArithmetic, cited in 8.2 and in Scope and ownership).

**Downstream use.**

- Downstream use: the fixed sequence of 7.4 (the statement ExtractionOfGaussianFlagsPartV takes), 7 clauses: Bits(D ∪ I) = Bits(D) × Bits(I) → Conventions and `Bits`; scratch move → 2.3, Mathlib `Equiv.prodCongr`; controlled permutation → 2.3, Mathlib `Equiv.prodCongrRight`; g descends to s and its action g_s → 1.4 (in Lean: `ActsWithin s p` with agreement on s, equivalent by 1.4); the bound |ℱ|·2^|I| ≤ 2^m and |D| = m(m+1) → 7.3 with 7.2; length (2|I| − 1)(m+1)(2m+1) → 5.3, 5.7, 6.2; ordered product of a subsequence → 6.1. In Lean: `exists_fixed_sequence`; a scratch instance at `D = Fin 2`, `I = Fin 1`, `m = 1` elaborates with the three side conditions closed by `simp`.
- Downstream use: generation (4.3), 5 clauses: gates of W → 2.2 `gates`; evenness → 4.1; the C^(n−2)-NOT as a Toffoli word → 3.3; all 3-cycles → 4.2 with FiniteTwoTransitiveGroups §2.3; the alternating group → Mathlib `alternatingGroup`. In Lean: a scratch theorem "for 4 ≤ |W|, every π with sign 1 lies in the subgroup generated by `gates W`" closes in two lines from `closure_gates_eq_alternatingGroup` and `Equiv.Perm.mem_alternatingGroup`.
- Downstream use: the lower bound (5.6) against a rearrangeable network, 3 clauses: network and switches → 5.2 `Rearrangeable`, `numSwitches`; |X|! → Mathlib; ⌈log₂⌉ → `Nat.clog`. A scratch theorem "a rearrangeable network on four points has at least 5 switches" closes from `clog_factorial_le_numSwitches` by `decide` and `omega`.

The consumer's filed text cites this roadmap by the section numbers of the filed text (§§1–2, 4–5, 7–8 of board issue 41520); the Downstream consumers section here gives the present ids (1.3, 1.4, 2.3, 5.1, 5.3, 5.7, 5.8, 6.1, 6.2, 7.2, 7.4), which is what that roadmap will need when it is written.

**Organisation and form.** The eight layers are the roadmap's own and are ordered by their needs (3 before 4 because 4.3 needs 3.3; 5 beside 3 and 4); the filed text itself has another order, and no layer follows a source's sections. No process words, pull-request numbers, dates or machine paths in the README, the Lean file or the manifest. `metadata.toml` has a topic and the core key (see the human reviewers' section).

**Copyright.** Compared 14 passages with the five sources: the statements of 3.2, 3.3, 4.1, 4.3, 4.4, 4.5, 5.3, 5.6 and the remark in 5.2 against Barenco et al., Shende et al., Pippenger and Kannan at the locators above; the routes of 3.2, 3.3, 4.3 and 5.1 against the sources' proofs (the README's are different arguments: an induction for the ladder, its own split of the controls, an affine-conjugation route, Hall's theorem); and the docstrings of `exists_table_sequence` and `exists_fixed_sequence` against the docstrings of `lookup` and `small_menu`. The longest shared run is 8 words, in the one-line paraphrase of Shende et al., Corollary 13 (SPMH03 line 395), a statement of some twenty words. No table, figure or list is taken over, and no Lean declaration shares name, binders and statement with the OpenAI library.

Source independence: 14 passages compared with 5 sources, none shared beyond a run of 8 words in a one-line statement; largest share OAI26lib, 15 of 30 section-level citations; contents compared with OAI26lib (its files Gate, Bisect, Local, Factors, Partition, Sequence, Compile, Line, H, Rep): independent, since Local and Compile each serve three layers and no layer maps to one file; Layer 4 cites Shende et al. out of that paper's order.

Research link: Generation is Shende, Prasad, Markov and Hayes (2003), Theorem 33; the Toffoli words are Barenco et al. (1995), Lemmas 7.2, 7.3 and Corollary 7.4; the depth 2n − 1 networks are the Beneš network as in Pippenger (1992) and Kannan (2005); the tables are forms proved in the OpenAI formal library. Rests on the README's sources, each opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the tables and decoders of Layers 6–7, carried only by the openai/math library. Other headlines: IEEE Trans. CAD 22(6), 2003; Phys. Rev. A 52, 1995; IEEE Trans. Computers 54(5), 2005 (arXiv listings read). Field: combinatorics and permutation groups; no personal mathematics found; built directly on Mathlib.

Filed text: 9 sections compared, with the scope, conventions and exclusions paragraphs (board issue 41520); departures: none. §§1–2 are 1.1–1.4 and 2.1–2.3; §3(a)–(d) are 4.1, 4.3, 4.4, 4.5, with §3(b) carried with its source and the source's proof in outline, and a complete route added beside it (the status is not weakened); §4 is 5.1; §5 is 5.2–5.8; §6 is 3.1–3.3; §7 is 6.1–6.2; §8(a)–(c) are 7.2, 7.3, 7.4, with 7.1 added as the general form from which the filed 7.2 follows; §9 is 8.1–8.2, the filed citations of BooleanCircuitsAndBitArithmetic §§1(b), 2(a) following that text to its present §§1.1, 1.3, 1.4. Two sentences of the filed Check of §6 are not carried (C01); they are Check sentences, not numbered statements. The end goal of the filed "Why it matters" is the first paragraph of the Summary.

## Not verifiable

- The Checks that report computations I did not repeat in full: the orders 16!/2 and 32!/2 by a stabiliser chain (4.3), the 2^17 settings of the normalised network on three bits (5.5), the route of 5.3 run on every permutation of up to 8 points, the six groups for every map on at most four points (5.8), (M2) at all pairs for the five fields of 7.1, and the compiled words of 6.2. Each is a consequence of a theorem of its section whose route I checked, and the counts they quote (switch numbers, numbers of pairs, word lengths) I recomputed.
- The journal versions of Shende et al., Barenco et al. and Kannan were not opened; the numbering is that of the arXiv versions the README cites, and the journal references were read on the arXiv listings.
- `Lookup/H.lean`, `hlookup`, and `Lookup/Rep.lean`, `scripts`: the declarations are present; their statements, on that library's internal sets, were not compared with 7.3 and 7.4 beyond their shape.

Automatic checks set aside as false positives: none.

## Source issues

- **Gap** in SPMH03 at Lemma 20 and the paragraph before it, printed p. 11: the source says the pair κ₀ of transpositions is made by 8(n − 5) Toffoli gates, by Barenco et al., Corollary 7.4, for every n; it should treat n = 4, 5, 6 apart, the corollary assuming n ≥ 7 and the count being 0 at n = 5; affects the proof.
- **Gap** in SPMH03 at Theorem 31, printed p. 16, as used in Theorem 33, p. 17: the source states the normal form for n = 3 and n > 4 and then uses it for every n > 3; it should also prove the case n = 4; affects the proof.
- **Error** in Bar95 at the proof of Corollary 7.4, printed p. 20: the source splits the controls as m₁ = ⌈n/2⌉ and m₂ = n − m₁ − 1 and applies Lemma 7.2 to both; it should split n = 7 as 3 and 3, since m₂ = 2 lies outside Lemma 7.2 and that split gives 18 gates, not 16; affects the proof.

## For the human reviewers

- Core key: `packages/ControlledPermutationNetworks/metadata.toml` has `topic = "math.CO"` and `core = true`; ComparisonSortingAndSelection and AlgebraicCircuitsAndValiantsClasses on main, also `math.CO`, leave the key out. Layers 3, 6 and 7 are reversible-circuit constructions.
- Licence: `sources.toml` records OAI26lib (openai/math at commit 25d68c0, Apache License 2.0) with the licence class of an author's page, and one fetched file, `Lookup/Bisect.lean`, for ten cited files.
- Licence: Pippenger's technical report (UBC 92-14, 1992) is recorded as a copy the operator holds; it is a report, not a refereed article, cited for Theorems 2.1 and 2.2 beside the roadmap's own routes.
- A closed, unmerged pull request of the roadmap repository proposed PermutationRoutingAndRearrangeableNetworks (Beneš and Waksman networks, sorting networks as permutation networks). It is neither on main nor open, so this roadmap is the only owner today.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8c87b61cf2ad45c1b914478e6246938e3c64634c", "job": "REV-PKG-ControlledPermutationNetworks", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
