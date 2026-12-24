<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44363#issuecomment-8020612355 -->
Review (claude) of b2adf85

Verdict: needs_changes

**Source independence:** 9 passages compared with 5 sources (the citations of 3.2, 4.1, 4.2, 4.3's outline, 4.4, 5.3, 5.4, 5.6 and the definition note of 5.2), none shared beyond a statement of under a dozen words (longest run: 8 words, SPMH03 line 395, the statement of Corollary 13); largest share OAI26lib, 16 of 42 source mentions; contents compared with its ten files and with the sections of SPMH03: independent (its files spread over Layers 1, 2, 5, 6, 7, and Layers 3, 4, 8 have no counterpart).

**Research link:** Generation by NOT, CNOT and Toffoli gates is Shende, Prasad, Markov and Hayes (2003); Toffoli words with borrowed bits are Barenco et al. (1995); rearrangeable networks of depth 2 log N − 1 are the Beneš network as in Pippenger (1992) and Kannan (2005); the tables serve the OpenAI formal proofs. README Summary and the texts read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets … are carried by one of two formal Lean developments"): it meets the published-mathematics test for the tables headline and the notions of decoder and gate family, carried only by the openai/math library. Other tests pass: combinatorial group theory; Shende et al., IEEE Trans. CAD 22(6) 2003, and Barenco et al., Phys. Rev. A 52 (1995), venues as the arXiv listings give them, arXiv copies read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second Check of 6.1 says a family is no word of length 1, and for an empty data set X it is one

   A reader who takes the Check as a test of the definition of a word gets a statement that the definition does not satisfy in the one degenerate case the section admits. Section 6.1 opens with "S a set (scratch) and X a set (data)", with no nonemptiness, and its second Check (README line 480) says that for `A = {a, b}` the family with `P_a = g_a × id_X` and `P_b = g_b × id_X`, where `g_a ≠ g_b` and both differ from 1, is no word of length 1. For `X = ∅` the set `S × X` is empty, `Sym(S × X)` is trivial, so `P_a = P_b = 1`, and the family with every member 1 is a selected move with `A′ = ∅` (the first bullet of 6.1 says so), hence a word of length 1. The roadmap itself records the same degeneracy in 2.3, where `g ↦ g × id_X` is injective only "when X is nonempty"; the argument the Check gives ("a selected move takes at most one value other than 1") uses exactly that injectivity.

   The smallest change: add "for X nonempty" to the Check ("For `A = {a, b}` and X nonempty, the family …"), and the same two words to the matching test of 6.1 in `design/plan.json`. With X nonempty I checked the claim: `g_a × id_X ≠ g_b × id_X`, both differ from 1 and neither keeps the first coordinate, so the family is neither a selected move nor a controlled permutation.

**Summary.** The design is mathematically sound in every stated result I recomputed, carries the filed text without departure, and its suppliers, library names and source locators all resolve. One Check (in 6.1) asserts something that fails when the data set is empty, which is a false sentence and so one finding (P2), repaired by two words. There are two small corrections and three format notes, none blocking. This lane does not elaborate Lean, and a design has no `Suggested.lean`.

## C01 — The second Check of 4.1 counts 3·24 permutations acting within a set of two bits; there are 67

"Every one of the 3·24 permutations of `Bits({1, 2, 3})` acting within a set of two bits is even" (README line 251) reads as a count of permutations. Enumerating the three groups `P_I`, `|I| = 2`, gives 72 pairs (I, g) and 67 distinct permutations: two of the groups meet in the group of order 2 of the common bit, and all three in the identity (72 − 3·2 + 1 = 67). All 67 are even, so the Check's content stands. Say "the 24 permutations acting within each of the three sets of two bits (67 in all)", in the README and in the test of 4.1 in `design/plan.json`.

## C02 — The second Check of 3.3 says the count 8(k − 3) "is wrong below k = 5" and then shows it holds at k = 4

The first clause (README line 223) is true at k = 3 only (the count is 0 and the empty word is the identity). At k = 4 the same Check exhibits a word of 8 = 8(4 − 3) Toffoli gates with b borrowed, which I recomputed on all 64 strings; so the count is attained at k = 4 and only the construction of the route misses it (it gives 10). A reader concludes from the first clause that the first bullet of 3.3 fails at k = 4, and it does not. Say "The construction does not give 8(k − 3) below k = 5: at k = 3 that count is 0 …; at k = 4 it gives 10, while the count 8 is attained by another word …".

## N01 — "the planned ExtractionOfGaussianFlags family" in the Summary (line 3) describes a state of the board; name the family without "planned"

## N02 — The third bullet of 8.1 compares with the count of 5.5, which the `*Needs:*` line of 8.1 does not list; add §5.5, or say in the bullet that the count is quoted for comparison only, as is done for ComparisonSortingAndSelection §4.3

## N03 — The Dependencies paragraph of Layer 5 omits that 5.5, 5.7 and 5.8 use 5.2, which their `*Needs:*` lines list

## Questions for the author

- The count `N·log N − N + 1` of 5.5 is, as far as I know, Waksman's (J. ACM 15, 1968), and the design's report says no legal copy was found. I could not read it either, so I ask only: would a locator-only citation (recorded as uncertified) serve the reader better than "Written here"? Nothing depends on the answer.

## Adversarial table

Every value below was computed for this review (exhaustively over all bit strings unless said) or derived by hand as shown.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, product witness | W = {1,2}, g = NOT of 1, h = CNOT of 2 by 1 | gh(00) = 10, hg(00) = 11 | as stated | none |
| 1.3 direction of σ♯ and conjugation | σ = (1 2 3); general identity at bits σ(e(i)) and σ(u) | σ♯(e_1) = e_2; x ∘ σ gives e_3; both sides give g(x∘σ∘e)(i); the wrong rule gives (σ⁻¹∘e)_* | as stated | none |
| 1.4 descent | toggle x ↦ x + x(2)e_1 on {1,2}; s = ∅ | to {2}: identity; to {1}: 00 ↦ 00, 01 ↦ 11 differ; s = ∅ always descends with action 1 | as stated | none |
| 2.2 gates; control reading the target | x ↦ x + x(u)e_u | both strings go to the one with 0 at u, not injective | as stated | none |
| 2.3 conjugation | S = ℤ/3, g(s) = s + 1 | (s,x) ↦ (g s, x) ↦ (g s, q(g s)x) ↦ (s, q(g s)x): q(1) at s = 0 | ctl(q∘g) | none |
| 3.1 doubling | 100 random pairs f, g on five bits, both alternations; f = g = 1 | all 32 strings agree with T_(t,fg) each time | true | none |
| 3.2 ladder | m = 3,…,7 on 2m − 1 bits | 4, 8, 12, 16, 20 gates; equals the C^m-NOT on all states; L_2 alone also adds v_1v_2 to c_1 | true | none |
| 3.3 one borrowed bit | k = 3,…,9, both alternations; (AB)² at k = 4 | 4, 10, 16, 24, 32, 40, 48 gates against 8(k−3) = 0, 8, 16, 24, 32, 40, 48; all states correct; (AB)² has 8 gates and is the C⁴-NOT on 64 strings | true for k ≥ 5; k = 3, 4 as stated | C02 (wording of the Check) |
| 4.1 parity | C^k-NOT for n = 1,…,5, k = 0,…,n−1; all perms within two of three bits; I = W | sign −1 exactly at k = n − 1; 67 distinct perms (72 pairs), all even; exchange on {1,2} is (01 10), odd | true | C01 (the count) |
| 4.2 affine group | n = 2; Toffoli on three bits; n = 1 | 4·6 = 24 = 4!; 6 fixed points, not a power of 2; no CNOT and GL_1(𝔽₂) trivial | true | none |
| 4.3 generation | n = 1,…,5 (stabiliser chains); the route's g, h | orders 2, 24, 40320, 16!/2, 32!/2; gh: 0 ↦ e_3 ↦ e_1 ↦ 0 with two transpositions, (gh)² = (0 e_1 e_3); C^(n−2)-NOT moves p, p+e_t, p+e_w, p+e_w+e_t | true; route complete | none |
| 4.4 one borrowed bit | transposition (0000 0001) | extension = (00000 00010)(00001 00011), even | true | none |
| 4.5 counting | n = 1,…,6 | b = 1, 4, 12, 28, 55, 96; bounds 8.903, 20.089, 44.697; closed form 3.819, 9.029, 20.486 | as stated | none |
| 5.1 halving | Y = 𝔽₂, p(y,b) = (b,y), l = r = id; l = 0 | c(y,b) = (b+y, b): identity on b = 0, swap on b = 1; with l = 0 need y + r(b) = b for both y | as stated | none |
| 5.3 networks of depth 2n − 1 | 2,…,8 points, least n, all settings multiplied out | depth 1,3,3,5,5,5,5; switches 1,3,6,9,12,15,20; realised 2,6,24,120,720,5040,40320 permutations; three points: ({1,2}),({1,3}),({1,2}) | rearrangeable | none |
| 5.4, 5.5 bit strings and counts | n = 1,2,3, plain and normalised, all settings | switches 1,6,20 and 1,5,17; realised 2, 24, 40320 in both forms; formulas give 56 and 49 at n = 4 | true | none |
| 5.6 lower bound | N = 2,4,8,16 | ⌈log N!⌉ = 1, 5, 16, 45 | as stated | none |
| 5.7 additive factorisation | cyclic group of order 4; L = 0 | no homomorphism from 𝔽₂ hits an element of order 4; products in an exponent-2 abelian group are homomorphisms | true; hypothesis needed | none |
| 5.8 partitions | fibres {1,2},{3,4}, π = (1 3)(2 4); M checked as a homomorphism by hand | π respects, does not keep; M(ρ)(1) = 3, M(ρ)(2) = 4; κ(M(ρ)⁻¹π x) = κ(x) | true | none |
| 6.1 words | X = ∅; X nonempty | X = ∅: P_a = P_b = 1, a word of length 1; X nonempty: not one | Check false at X = ∅ | R01 |
| 6.2 compilation | (m+1)(2m+1) at m = 1,2,3; r = 0; S = ∅ | 6, 15, 28; empty sum 0 ≠ δ_a; vacuous | true | none |
| 7.1 decoders | (m, \|K\|) = (1,4), (2,4), (2,8), (3,8), (3,16), every scratch state and address pair; m = 0 | (M2) holds at 8, 64, 256, 4096, 32768 pairs; 𝔽₄ has 3 nonzero elements < 4 nodes for m = 3; m = 0 forces \|A\| ≤ 1 | true | none |
| 7.2, 7.3, 7.4 | m = 0,…,3; n = 1; I = {1}, ℱ = {NOT}, m = 1 | 2^(m(m+1)) = 1, 4, 64, 4096; 2^(m+1) ≥ m + 2; length (2−1)·2·3 = 6; \|A\| = 2 ≤ 2 | as stated | none |
| 8.1 sorting networks | (0,1),(2,3),(0,2),(1,3),(1,2); h = 2,3,4 | 32 settings realise all 24 permutations; 5, 19, 63 against 5, 17, 49; difference 2^(h−2)(h²−5h+8) − 2 = 0, 2, 14 | true | N02 |
| 8.2 circuits | NOT, CNOT, Toffoli; exchange of two bits | 1, 1, 2 gates over B₂; three CNOTs, bound 6, zero gates suffice | true | none |

## Verified sound

- **Principles.** No route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no algorithm (routing and synthesis are excluded in the scope), no copied passage, no gap: `design/plan.json` has `gaps: []` and no `gap:` prerequisite. The plan's 8 layers, 31 targets and their prerequisites agree with the README's `*Needs:*` lines.
- **Sampled sources (15 targets), all locators read in the texts.** Bar95: Lemma 7.2 on printed p. 18 (line 698), the remark after its proof (lines 739–744), Lemma 7.3 on p. 19 (line 745), Corollary 7.4 on p. 20 (line 779), hypotheses as the README gives them. SPMH03: Lemma 7 and Lemma 8 on p. 7 (lines 257, 270), Lemma 11 on p. 8 (line 371), Corollary 13 on p. 9 (line 395), Lemmas 19 and 20 on p. 11, Lemma 21 on p. 12, Theorem 22 on p. 13, Theorem 31 on p. 16 (line 950, stated for n = 3 and n > 4), Theorem 33 on p. 17 (line 991), Corollary 34 on p. 18 (line 1008). Pip92: Section 1 on p. 1 (lines 44–66), Theorem 2.1 on pp. 2–3 (line 86), Theorem 2.2 on p. 3 (line 119), Section 3 (line 126). Kan05: Section II (lines 104–144). OAI26lib at the recorded commit: Bisect.lean (`toggle`, `pairing`, `route`, `factors`), Compile.lean (`dirty`, `Gate`, `query`, `layer`, `compile`, `lookup`), Local.lean (`localize`, `move`, `Pres`, `lock`, `small_menu`), Factors.lean (`Factors`, `toggle`, `factors_bucket`), Sequence.lean (`Steps`, `Click`, `Mask`); none of the five files contains `sorry`, `admit` or `axiom`. The sections 2.2, 5.5 and 8.2 cite no source ("Written here") and were checked by computation instead. The author flagged no locator as unverified.
- **Library declarations opened at the pins (26 of Mathlib, 7 of Tau Ceti).** Mathlib: `Equiv.Perm` (`Logic/Equiv/Defs.lean`), `ZMod` (`Data/ZMod/Defs.lean`), `Equiv.prodCongr`, `Equiv.prodCongrRight` (`Logic/Equiv/Prod.lean`), `Equiv.Perm.sign`, `sign_prodCongrRight`, `sign_permCongr`, `closure_isSwap` (`GroupTheory/Perm/Sign.lean`), `alternatingGroup`, `card_alternatingGroup` (needs `Nontrivial`), `Equiv.Perm.closure_three_cycles_eq_alternating` (`GroupTheory/SpecificGroups/Alternating.lean`), `Nat.card_perm` (`Data/Finite/Perm.lean`), `Finset.all_card_le_biUnion_card_iff_existsInjective'` (`Combinatorics/Hall/Finite.lean`), `Matrix.TransvectionStruct`, `Matrix.diagonal_transvection_induction_of_det_ne_zero` (`LinearAlgebra/Matrix/Transvection.lean`), `Matrix.toLin'` (`LinearAlgebra/Matrix/ToLin.lean`), `Lagrange.basis`, `Lagrange.eq_interpolate` (`LinearAlgebra/Lagrange.lean`), `Module.Projective.exists_dual_eq_one` (`LinearAlgebra/Dual/Lemmas.lean`), `GaloisField`, `GaloisField.card` (for n ≠ 0; `FieldTheory/Finite/GaloisField.lean`), `CharP`, `Equiv.swap`, `Subgroup.closure`, `Nat.clog`, `Real.logb`. Tau Ceti: `TauCeti.ComparatorNetwork`, `TauCeti.comparator`, `TauCeti.comparator_eq_ite`, `TauCeti.ComparatorNetwork.apply` (a left fold, comparators in list order), `Sorts`, `sorts_of_sorts_bool` (`Combinatorics/ComparatorNetwork/Basic.lean`), `clog_factorial_le_length` (`ComparisonTree.lean`). All exist with the statements the contracts describe.
- **Cross-roadmap citations resolved (4 roadmaps).** FiniteTwoTransitiveGroups §2.3 (on main): its last bullet states that `AGL_d(2)` is 3-transitive on `2^d` points, which is what 4.3 uses. ComparisonSortingAndSelection §§4.1, 4.2, 4.3, 4.5 (on main): networks and their output, the zero–one principle, the bound ⌈log₂ n!⌉, and the count (k² − k + 4)·2^(k−2) − 1 for k ≥ 2 with the Check 0, 1, 5, 19, 63. BooleanCircuitsAndBitArithmetic §§1.1, 1.3, 1.4, 7.1 and Layers 8–10 (open pull request 7729 adding that roadmap, earlier in the merge order): B_r in its Conventions, circuits, composition (sizes add, depths add at most), juxtaposition. GraphConnectivityAndFlows §6.9 (on main): the k-regular bipartite statement, named in the scope only. The consumers ExtractionOfGaussianFlagsPartV and PartVI are packages on the board; TateShafarevichFiniteness, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing exist.
- **Duplication audit.** Searches of main and the open heads for Toffoli, rearrangeable, Beneš, Waksman, reversible gates or circuits, borrowed bits, and Barenco found one neighbour, QuantumCircuitsAndFaultTolerance §2.4, which states the two-qubit gate count for unitaries (Barenco et al. §8), a different object. The pinned Mathlib and Tau Ceti have no Toffoli gate, rearrangeable network or Beneš network. No overlap fact was listed against this roadmap (no dropped id, no revision-only id, no second copy, no other pull request changing it).
- Overlap check: read BooleanCircuitsAndBitArithmetic, ComparisonSortingAndSelection, QuantumCircuitsAndFaultTolerance; nothing shared (comparator networks: ComparisonSortingAndSelection; circuits, lookup and networks on words: BooleanCircuitsAndBitArithmetic; both are cited, neither restated).
- **Supplier-order audit.** Dependency check output: `candidate: ControlledPermutationNetworks is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)`; `depcheck: 109 roadmaps, 496 edges, 0 problem(s)`. Section check output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic`; `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line). Every `*Needs:*` line read; all cross-roadmap items are written with the full name and a sign.
- **Completeness.** Every section has hypotheses, a locator or "Written here", a `*Needs:*` line, and Checks that could fail (direction witnesses, non-examples, computed counts). The organisation is the roadmap's own: Layers 3 and 4 reorder the filed sections so that the generation theorem can use the borrowed-bit words, and no layer follows a source's sections. No LaTeX delimiters, no machine paths, no pull-request numbers in the README.
- **Headline theorems.** Generation (4.1, 4.3, 4.4), rearrangeable networks (5.3–5.6), borrowed bits (3.2, 3.3), tables (7.3); each Summary statement matches its section with the same hypotheses. A design has no `Suggested.lean`; nothing to probe for padding.
- Downstream use: tables of permutations (7.3), 7 clauses: addresses, scratch, data with their bounds → statement of 7.3; controlled permutation and scratch move → 2.3; word of gate families and "ordered product of a subsequence" → 6.1; setting groups of a network → 5.2, 5.3; additive factorisation → 5.7, 5.8; decoder → 6.2, 7.1, 7.2; compilation and length → 6.2.
- Downstream use: fixed sequence for a finite set of bit permutations (7.4, what ExtractionOfGaussianFlagsPartV takes), 6 clauses: Bits and Sym → Conventions; descent and the action g_s → 1.4; extension → 1.1; scratch moves and controlled permutations of Bits(D) × Bits(I) → 2.3; the sequence and its subsequences → 6.1; the length → 7.3.
- Downstream use: generation (4.3), 4 clauses: gates of W → 2.2; evenness → 4.1; affine words → 4.2 with FiniteTwoTransitiveGroups §2.3; the C^(n−2)-NOT as a Toffoli word → 3.3; `alternatingGroup` and its generation by 3-cycles → Mathlib.
- Source independence: 9 passages compared with 5 sources (the citations of 3.2, 4.1, 4.2, 4.3's outline, 4.4, 5.3, 5.4, 5.6 and the definition note of 5.2), none shared beyond a statement of under a dozen words (longest run: 8 words, SPMH03 line 395, the statement of Corollary 13); largest share OAI26lib, 16 of 42 source mentions; contents compared with its ten files and with the sections of SPMH03: independent (its files spread over Layers 1, 2, 5, 6, 7, and Layers 3, 4, 8 have no counterpart).
- Research link: Generation by NOT, CNOT and Toffoli gates is Shende, Prasad, Markov and Hayes (2003); Toffoli words with borrowed bits are Barenco et al. (1995); rearrangeable networks of depth 2 log N − 1 are the Beneš network as in Pippenger (1992) and Kannan (2005); the tables serve the OpenAI formal proofs. README Summary and the texts read.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets … are carried by one of two formal Lean developments"): it meets the published-mathematics test for the tables headline and the notions of decoder and gate family, carried only by the openai/math library. Other tests pass: combinatorial group theory; Shende et al., IEEE Trans. CAD 22(6) 2003, and Barenco et al., Phys. Rev. A 52 (1995), venues as the arXiv listings give them, arXiv copies read.
- Filed text: 9 sections compared, with the scope, conventions and exclusions paragraphs; departures: none. §§1–2 are 1.1–1.4 and 2.1–2.3; §3(a)–(d) are 4.1, 4.3, 4.4, 4.5; §4 is 5.1; §5 is 5.2–5.8; §6 is 3.1–3.3; §7 is 6.1–6.2; §8 is 7.2–7.4; §9 is 8.1–8.2, each with the filed hypotheses and constants. The filed status of §3(b) of board issue 41520 (an outline of the source's proof) is carried with the outline and strengthened by a complete route, which I checked step by step; that is an addition, not a weakening. The filed citations BooleanCircuitsAndBitArithmetic §§1(b), 2(a) follow that text to its present ids §§1.1, 1.3, 1.4. The filed Check of §6 also claimed two minimality results by exhaustive search; the design keeps only what its author recomputed, and a Check is not a filed statement.

## Not verifiable

- The stabiliser-chain orders for n = 4, 5 in 4.3 were recomputed with a randomised chain, which gives a lower bound dividing the order; together with 4.1 (the group lies in the alternating group) the values 16!/2 and 32!/2 follow.
- The first Check of 5.8 (every map κ on at most four points) and the first Check of 6.2 (the compiled word acting as φ(δ_a)) were not recomputed; the statements they test were verified by hand, and (M2) for the decoders they use was recomputed.
- Five OAI26lib files cited outside the sample (Gate.lean, Partition.lean, Line.lean, H.lean, Rep.lean) were not opened.
- The journal versions of SPMH03, Bar95 and Kan05 were not compared with the arXiv numbering; the README cites the arXiv versions and says so.
- Elaboration: not available in this lane, and not needed for a design.
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in Bar95 at the proof of Corollary 7.4, printed p. 20: the source splits the controls as m1 = ⌈n/2⌉ and m2 = n − m1 − 1, which at n = 7 gives m2 = 2 and 18 Toffoli gates; it should split as m = 3 at n = 7, giving the stated 16; affects the proof.
- **Gap** in SPMH03 at Theorem 33, printed p. 17: the proof uses the T|C|T form for every n > 3, while Theorem 31 (p. 16) provides it only for n = 3 and n > 4; it should treat n = 4 separately; affects the proof.
- **Gap** in SPMH03 at Lemma 20, printed p. 11: the Toffoli word for the standard pair of transpositions is taken from Barenco et al., Corollary 7.4, which is stated for n ≥ 7; it should give the word for the smaller numbers of wires as well; affects the proof.

## For the human reviewers

- Pip92 is a departmental technical report read from an operator-held copy (`sources.toml`, `licence_class = "operator-local"`); its web host is not classed. It supports 5.3 and 5.6, which the README also proves in full.
- The count `N·log N − N + 1` of 5.5 carries no citation; its classical source (Waksman, J. ACM 15, 1968) could not be read legally. A locator-only citation or a waiver is yours to decide.
- The sources service accepted the four further OAI26lib files I opened as an author's page of the openai/math repository (Apache License 2.0 per the manifest); the manifest was left unchanged.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b2adf85c37d25092b680ff9c6e893c71bc936f75", "job": "REV-DESIGN-ControlledPermutationNetworks", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
