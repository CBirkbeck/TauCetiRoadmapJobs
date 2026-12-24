<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44765#issuecomment-8043799748 -->
Red team round 2 pass a (claude) of 743b937

Verdict: accepted

**Source independence:** 15 passages compared with 5 sources (Shende et al. 6, Barenco et al. 3, Pippenger 3, Kannan 1, OAI26lib 2 docstrings), none shared beyond statements of a dozen words that the mathematics forces; largest share OAI26lib, 15 of 31 source citations in the layers; contents compared with OAI26lib (the ten files cited, nine of them in its Lookup folder): independent — Layers 3, 4 and 8 have no counterpart there, one file serves several layers (Bisect.lean for 2.1, 5.1 and 5.7; Compile.lean for 2.3, 6.1, 6.2 and 7.3), and the order of the layers is forced by the needs lines (2.2 → 3.3 → 4.3; 2.1 → 5.1 → 5.3 → 5.7 → 6.2 → 7.1 → 7.3 → 7.4).

**Research link:** Layer 4 is the generation theorem of Shende, Prasad, Markov and Hayes (2003); Layer 3 the borrowed-bit constructions of Barenco et al. (1995); Layer 5 the Beneš network as in Pippenger (1992) and Kannan (2005); Layers 6–7 are the lookup tables of the OpenAI formal library (2026). Rests on the README's sources, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the tables of Layers 6–7, carried only by the OpenAI library. Others pass: permutation groups, switching networks; Shende et al. (IEEE Trans. CAD 22(6), 2003), Kannan (IEEE Trans. Computers 54(5), 2005), venues from arXiv listings; Barenco et al. (Physical Review A 52, 1995); no author match.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2); one small correction and one format note, none blocking. Every finding and correction of round 1 is repaired at this head and no repair introduced an error. The full pass was run again: all 696 lines of the README and all 254 lines of `Suggested.lean` were read, the statements instantiated at their boundary cases, the computed Checks recomputed by script (values in the tables below), every source locator opened, every supplier section and pinned declaration opened, and the filed text compared section by section.

Source independence: 15 passages compared with 5 sources (Shende et al. 6, Barenco et al. 3, Pippenger 3, Kannan 1, OAI26lib 2 docstrings), none shared beyond statements of a dozen words that the mathematics forces; largest share OAI26lib, 15 of 31 source citations in the layers; contents compared with OAI26lib (the ten files cited, nine of them in its Lookup folder): independent — Layers 3, 4 and 8 have no counterpart there, one file serves several layers (Bisect.lean for 2.1, 5.1 and 5.7; Compile.lean for 2.3, 6.1, 6.2 and 7.3), and the order of the layers is forced by the needs lines (2.2 → 3.3 → 4.3; 2.1 → 5.1 → 5.3 → 5.7 → 6.2 → 7.1 → 7.3 → 7.4).

Research link: Layer 4 is the generation theorem of Shende, Prasad, Markov and Hayes (2003); Layer 3 the borrowed-bit constructions of Barenco et al. (1995); Layer 5 the Beneš network as in Pippenger (1992) and Kannan (2005); Layers 6–7 are the lookup tables of the OpenAI formal library (2026). Rests on the README's sources, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the tables of Layers 6–7, carried only by the OpenAI library. Others pass: permutation groups, switching networks; Shende et al. (IEEE Trans. CAD 22(6), 2003), Kannan (IEEE Trans. Computers 54(5), 2005), venues from arXiv listings; Barenco et al. (Physical Review A 52, 1995); no author match.

## Round 1: each earlier remark at this head

| earlier remark | state at this head | witness |
|---|---|---|
| pass a, F01 (P2): the Lean form of 7.3 and 7.4 let an address skip controlled permutations | repaired | `exists_table_sequence` and `exists_fixed_sequence` now carry the conjunct "`∀ j, sel j = false → ∃ g, h j = g.prodCongr (Equiv.refl _)`"; the Summary's Tables bullet reads "a subsequence of it that omits only permutations of the scratch alone", 7.3 "a subsequence that omits only scratch moves", and 7.4 keeps the filed sentence with the refined form beside it as the target it follows from. Tested again on the instance of the finding: with a scratch of one point every scratch move is 1, the product is the same at every address, and two different π_a refute the conclusion, so `hS` is used; the free-subsequence reading still gives 24 of 24 permutations from six transpositions (recomputed), which the third Check of 7.3 now records. |
| pass a, C01: two clauses of the filed Check of §6 left out | repaired | second Check of 3.3: "no word of fewer than 8 Toffoli gates on the six bits is the C⁴-NOT (exhaustive search). For k = 3 no word of fewer than 4 Toffoli gates on the five bits is the C³-NOT". Recomputed here: the ball of radius 3 in the 60 Toffoli gates of six bits has 117,091 elements; no product of an element of the ball of radius 4 with one of radius 3 is the C⁴-NOT (7,025,460 products tested); on five bits the C³-NOT is not in the ball of radius 3 of the 30 gates. |
| pass a, C02: `1 ≤ card W` and `2 ≤ card W` exclude only true cases | repaired (second option) | docstrings of `closure_gates_eq_top` and `mem_closure_gates_of_actsWithin_compl_singleton` and one sentence each in 4.3 and 4.4 ("excludes only a case in which the first statement holds"). |
| pass a, C03 and pass b, C01: wrong file for `Submonoid.exists_list_of_mem_closure` | repaired | the contract now gives `Mathlib/Algebra/Group/Submonoid/Membership.lean`; the declaration is there at the pin, and `Submonoid.closure` in `Basic.lean`. |
| pass a, N01 and pass b, N01: Checks using sections not on the needs lines | repaired | needs lines of 1.2, 5.1, 5.4, 5.6, 8.1 and 8.2 carry "(for the Check only)"; the Check of 6.2 says that it takes the decoders of 7.2 as test data and that 6.2 does not need 7.2; the Layer 1 example writes the Toffoli gate as a formula. The section check reports no cycle. |
| pass b, C02: unsourced remark on Reed–Muller codes in 7.1 | repaired | the clause is gone; the route of 7.1 ends "(Written here. OAI26lib: Lookup/Line.lean, recover, …)". |
| pass b, N02: ρ_0 against ρ_1, …, ρ_r | repaired | route of 7.1: "indexed here by the nodes, i = 0, …, m, where 6.2 writes 1, …, r". |

The added texts were checked as new text: the two-way form of words in 6.1 (both directions, below), its second Check, the third Check of 7.3, the refined form and second Check of 7.4, the sentences on n = 0 in 4.3 and 4.4. None is false.

## C01 — Four more hypotheses of the Lean statements exclude only cases in which the conclusion holds, and their docstrings do not say so

After round 1 the docstrings of the two generation statements say that their lower bound on `card W` only mirrors the README's n ≥ 1. The same is true, and unsaid, of `hn` in `exists_rearrangeable_length_eq`, `exists_eq_prod_controlledToggle` and `exists_table_sequence`, and of `hI` in `exists_fixed_sequence`, so an implementer may look for the place where the hypothesis is used. At n = 0 the length `2 * n - 1` is 0 by truncation and X has at most one point: the empty list is rearrangeable, `Fin 0 → …` is the empty sequence, the empty product is 1, and every permutation in sight is 1 (`Bits (Fin 0)` is one point; with `I` empty, ℱ ⊆ {1} and p = 1). By contrast `hn` in `exists_rearrangeable_numSwitches_eq` is needed: at n = 0 the right side `0 * 1 - 1 + 1` is 1, while a network on one point has no switch.

The hypotheses are the filed n ≥ 1 and |I| ≥ 1 and may stay. Would add to each of the four docstrings the sentence the two generation statements now have (the hypothesis is the README's standing n ≥ 1 and excludes only a true case), or drop the hypotheses; either is enough.

## N01 — The first Check of 3.1 describes a smaller computation than the filed Check of §6

The filed Check of §6(a) (board issue 41520) reports 200 random pairs f, g of functions of four further bits (six bits) and, for (c), both alternations; the README reports 100 pairs of functions of three bits on five bits, and for 3.3 does not say "in both alternations". Both alternations of 3.3 hold for k = 3, …, 9 (recomputed). Would state the computation that was run.

## Questions for the author

- 5.5 has no source locator ("Written here"), like 2.2, 8.1 and 8.2. The count N·log N − N + 1 is usually attributed to Waksman (J. ACM 15, 1968); Kannan's introduction cites Waksman only for the depth. I could not open Waksman's paper, so this stays a question, as in round 1: is a locator for the count wanted?

## The pass: declarations of `Suggested.lean`

The file has no `variable`, `include` or `section` line other than the public section, so every binder stands in its own signature; the elaborated types agree with the source text for all 24 declarations (the two changed theorems differ from round 1 only by the added conjunct). Instances in scope are those written: `[Fintype W] [DecidableEq W]` wherever `Perm.sign`, `alternatingGroup` or cardinalities of `Bits W` occur.

| declaration | README | instances tried | values computed | result |
|---|---|---|---|---|
| `Bits` | Conventions | W empty | one point | as stated |
| `ActsWithin` | 1.1 | I = ∅; I = univ; W = {1,2}, exchange; toggle x + x(2)e_1 on {1} | only the identity; every map; within {1,2} only; (B1) holds, (B2) fails | (B1), (B2) as in the README |
| `controlledToggle` | 2.2 | f reading the target is not expressible (f is a function on `{v // v ≠ u}`) | involution: bit u gains 2f = 0 | real body |
| `controlledNot` | 2.2 | C = ∅; card C = 1, 2 | NOT (empty product 1); CNOT; Toffoli | as stated |
| `gates`, `toffoliGates` | 2.2 | card W = 1, 2, 3 | 1, 4, 12 gates; 0, 0, 3 Toffoli gates | as stated |
| `exists_toffoli_word_…_two_mul_sub_one` | 3.2 | m = 3, …, 7, all 2^(2m−1) states | L_(m−1)L_(m−2) equals the C^m-NOT with 4, 8, 12, 16, 20 gates; L_(m−1) alone does not | true; `2 * m - 1`, `m - 2` not truncated for m ≥ 3 |
| `exists_toffoli_word_…_add_two` | 3.3 | k = 3, …, 9, both alternations | (k_1, k_2) = (2,1), (3,1), (3,2), (4,2), (4,3), (5,3), (5,4); 4, 10, 16, 24, 32, 40, 48 gates; 8(k − 3) = 0, 8, 16, 24, 32, 40, 48 | the construction gives 8(k − 3) from k = 5; a lower bound on k is needed (at k = 3 the count is 0 and the least length is 4; at k = 4 the count 8 is attained by another word) |
| `sign_eq_one_of_actsWithin` | 4.1 | W empty; W = {1,2}, I = univ, exchange | no I ≠ univ exists; transposition of 01, 10 | `hI` needed and present |
| `closure_gates_eq_top` | 4.3 | card W = 0, 1, 2, 3; 4 | orders 1, 2, 24, 40,320 (closure computed for 1, 2, 3); at 4 all gates even | true; `h3` needed |
| `closure_gates_eq_alternatingGroup` | 4.3 | card W = 3; 4 | Toffoli is a transposition; gh = (0 e_3 e_1)(e_2, e_1+e_2)(e_4, e_3+e_4), (gh)² = (0 e_1 e_3) | true; `h4` needed |
| `mem_closure_gates_of_actsWithin_compl_singleton` | 4.4 | card W = 1, 2, 4, 5 | π = 1; all of S_4; even by 4.1; gates are involutions, so submonoid and subgroup closure agree | true |
| `IsLayer`, `settings`, `Realises`, `Rearrangeable`, `numSwitches` | 5.2 | {{1,2},{2,3}}; empty network on ≤ 1 point | order 6, not 2², excluded by disjointness; rearrangeable with 0 switches | as in the README |
| `exists_rearrangeable_length_eq` | 5.3 | 2, …, 8 points; X empty; n = 0 | depth 1, 3, 3, 5, 5, 5, 5; switches 1, 3, 6, 9, 12, 15, 20; empty layers; true at n = 0 | true; C01 |
| `toggleBit` | 5.4 | n = 3 | i = 0, …, 4 gives 2, 1, 0, 1, 2 | the README's order n, …, 1, …, n |
| `exists_eq_prod_controlledToggle` | 5.4 | n = 1, 2; n = 0 | NOT or 1; 6 switches realise 24 of 24; empty product | true; C01 |
| `exists_rearrangeable_numSwitches_eq` | 5.5 | n = 1, 2, 3, 4; n = 0 | 1, 5, 17, 49; n = 2: 24 of 24, n = 3: 40,320 of 40,320 realised by the normalised network; at n = 0 right side 1, no switch | true; `hn` needed |
| `clog_factorial_le_numSwitches` | 5.6 | N = 0, 1, 2, 4, 8, 16 | 0, 0, 1, 5, 16, 45 | true |
| `exists_table_sequence` | 7.3 | S empty; \|S\| = 1 with two π_a; m = 0; n = 0 | trivial group; refuted without `hS`, as it should be; 2n − 1 constant steps; true | true; C01 |
| `exists_fixed_sequence` | 7.4 | ℱ empty; I = {1}, ℱ = {NOT}, m = 1; p ∈ P_s agreeing with g on s | vacuous; L = 6, addresses 2 ≤ 2; g descends and p = g_s | true; C01 |

Headline theorems of the Summary: parity, generation (two ranges), one borrowed bit, the ladder, one borrowed bit for C^k-NOT, networks of depth 2n − 1, 2n − 1 toggles, the switch count, the lower bound, tables, the fixed sequence. All twelve are stated; none follows from the pinned library by one lemma, restates a definition or mirrors a Check. No same-name or same-statement declaration exists in the pinned Mathlib or Tau Ceti (searched by object: Toffoli, rearrangeable, Beneš: no file).

## The pass: README targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, product order | g NOT of bit 1, h CNOT of 2 by 1 | gh: 00 → 10; hg: 00 → 11 | as stated | none |
| 1.1 and its Checks | W = {1,2} | 4 permutations fix bit 2, 2 act within {1}; P_∅ = {1} | as stated | none |
| 1.2 | W = ℕ, σ exchanging 2j, 2j+1 | σ♯(e_(2j)) = e_(2j+1), (B1) fails outside every finite I | as stated | none |
| 1.3 | σ = (1 2 3); conjugation at σ(e(i)) | e_1 ∘ σ^(−1) = e_2, e_1 ∘ σ = e_3; both sides g(x∘σ∘e)(i) | as stated | none |
| 1.4 | toggle x + x(2)e_1 | descends to {2}, not to {1} (00, 01 ↦ 00, 11) | as stated | none |
| 2.1–2.3 | Y = {0,1}; S = ℤ/3, g(s) = s + 1 | 4 toggles; conjugate applies q(1) on {0} × X | as stated | none |
| 3.1 | symbolic, both alternations; f = g = 1 | t gains g(b+f) + gb = fg, b gains 2f = 0 | as stated | N01 |
| 3.2, 3.3 | as in the table above; (AB)² on 64 strings; exhaustive bounds | C⁴-NOT in 8 gates and not fewer; C³-NOT not in fewer than 4 | as stated | none |
| 4.1 | 3·24 − 3·2 + 1 | P_I ∩ P_J = P_(I∩J), of order 2; 67 | as stated | none |
| 4.2 | two bits; Toffoli on three | 4·6 = 24; 6 fixed points, not a power of 2 | as stated | none |
| 4.3 route | as above; n ≤ 3 | C^(n−1)-NOT a transposition, affine group 2-transitive | as stated | none |
| 4.5 | n = 1, …, 6 | b = 1, 4, 12, 28, 55, 96 ≤ n³; bounds 8.90, 20.09, 44.70; closed form 3.82, 9.03, 20.49 | as stated | none |
| 5.1 | Y = 𝔽₂, p(y,b) = (b,y), l = r = id; l = 0 | c(y,b) = (b+y, b); y + r(b) = b impossible | as stated | none |
| 5.3 | counts by the recursion, halves at n − 1 | 1, 3, 6, 9, 12, 15, 20 | as stated | none |
| 5.4, 5.5 | normalisation; n = 2, 3 | Σ_(j=2..n) 2^(n−j) = 2^(n−1) − 1 unset; 5 and 17 switches realise everything | as stated | none |
| 5.6 | N = 2, 4, 8, 16 | 1, 5, 16, 45 against 1, 5, 17, 49 | as stated | none |
| 5.7 | cyclic group of order 4 | no homomorphism from 𝔽₂ onto an element of order 4 | as stated | none |
| 5.8 | fibres {1,2}, {3,4}; M | (1 3)(2 4) = M(ρ); κ(M(ρ)^(−1)π x) = κ(x) | as stated | none |
| 6.1, two-way form | step omitted by some address; step taken by all | omitted step is g × id with A′ the addresses taking it; else A′ = A or a controlled family | equivalent | none |
| 6.1 Checks | S a point; X empty | every word constant in a; Sym(S × X) trivial | as stated | none |
| 6.2 | symbolic; S empty; r = 0 | Q_i(a) = ctl(φ∘ρ_i∘μ_(i,a)); lengths 6, 15, 28 | as stated | none |
| 7.1 (M2), (M1) | (m, \|K\|) = (1,4), (2,4), (2,8), (3,8); m = 0 | (M2) at 8, 64, 256, 4,096 pairs, all hold (recomputed with λ the coordinate of 1); ρ_0 = 1 | as stated | none |
| 7.2 | m = 0, …, 3 | 2^(m+1) ≥ m + 2; 1, 2², 2⁶, 2¹² | as stated | none |
| 7.3 and Checks | n = 2, m = 1, \|S\| = 1 | 18 steps; 24 of 24 as free subsequence products | as stated | none |
| 7.4 and Checks | I = {1}, ℱ = {NOT}, m = 1 | L = 6; constant controlled step meets the filed form, fails the refined one | as stated | none |
| 8.1 | five-comparator network; h = 2, 3, 4 | 24 of 24 realised; 5, 19, 63 against 5, 17, 49; difference (h² − 5h + 8)2^(h−2) − 2 is 0 at h = 2, positive from 3 | as stated | none |
| 8.2 | exchange of two bits | 3 CNOT gates, bound 6, least 0 | as stated | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FiniteTwoTransitiveGroups §2.3 | yes, on main | yes | last bullet: for K = ZMod 2, AGL_d(2) is 3-transitive on 2^d points |
| 8.1 | ComparisonSortingAndSelection §4.1 | yes, on main | yes | networks, `comparator`, `Sorts` (monotone output), the first Check network; Tau Ceti `TauCeti.comparator_eq_ite` has the strict comparison the contract quotes |
| 8.1 | ComparisonSortingAndSelection §4.2 | yes, on main | yes | zero–one principle; `TauCeti.ComparatorNetwork.sorts_of_sorts_bool` at the pin |
| 8.1 | ComparisonSortingAndSelection §4.5 | yes, on main | yes | standard network on 2^k wires with (k² − k + 4)·2^(k−2) − 1 comparators for k ≥ 2; §4.3, named for comparison, exists and is `TauCeti.ComparatorNetwork.clog_factorial_le_length` |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.1 | yes, open head 9cb6560 | yes | circuits over a basis with n inputs and p outputs, outputs may be sources; B_r in its Conventions |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.3 | yes, open head | yes | sizes add, depths add at most |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.4 | yes, open head | yes | juxtaposition on the same inputs, depth the maximum |

GraphConnectivityAndFlows §6.9 (named under Scope and ownership, no needs edge) is on main and states the perfect matching of a k-regular bipartite multigraph. BooleanCircuitsAndBitArithmetic §7.1 and its Layers 8–10 exist as described. BooleanCircuitsAndBitArithmetic stands directly before this roadmap in the merge order; the other suppliers are on main.

## Checks run

Dependency check: `depcheck: 119 roadmaps, 535 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.

Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED), with BooleanCircuitsAndBitArithmetic read at the head 9cb6560 of the open pull request that adds it.

## Verified sound

- Declarations read: 24 of 24 (1 abbrev, 11 defs, 12 theorems). Targets read: all 31 sections of Layers 1–8, with every Check and example. Checks tested: recomputed by script or by hand as in the tables; none false.
- Locators verified in the texts: Shende et al., 11 (Lemmas 7, 8, 11, 19, 20, 21, Corollary 13, Theorems 22, 31, 33, Corollary 34, each on the printed page given, the printed number read at the foot of the page); Barenco et al., 4 (Lemma 7.2, p. 18, the remark after its proof, Lemma 7.3, p. 19, Corollary 7.4, p. 20, with the ranges n ≥ 5, 3 ≤ m ≤ ⌈n/2⌉ and n ≥ 7 as quoted); Pippenger, 4 (Section 1, p. 1; Theorem 2.1, pp. 2–3; Theorem 2.2, p. 3; Section 3); Kannan, Section II. OAI26lib: the 29 declaration names exist in the ten files given, at commit 25d68c0; the statements of Gate (Compile.lean), lookup, mask and small_menu read and as described.
- Pinned declarations of the contracts: 31 Mathlib names checked by name and file, with the hypotheses quoted in the contracts (`sign_prodCongrRight`, `sign_permCongr`, `closure_isSwap`, `card_alternatingGroup` with `[Nontrivial α]`, `GaloisField.card` with n ≠ 0, `Lagrange.eq_interpolate`, Hall's theorem for a finite index type, `diagonal_transvection_induction_of_det_ne_zero`, `Module.Projective.exists_dual_eq_one`); 7 Tau Ceti names; all present where the README puts them.
- Sibling citations checked: 7 (table above), plus the three sections named under Scope and ownership.
- Ownership against open work: main, the open heads whose files were given and the pinned libraries searched for Toffoli gates, rearrangeable and permutation networks, the Beneš network, borrowed bits and reversible gates: no other owner, and no roadmap declares a name of `TauCetiRoadmap.ControlledPermutationNetworks`. The board holds reviews of a roadmap PermutationRoutingAndRearrangeableNetworks (Clos, Slepian–Duguid, Beneš–Waksman networks); its pull request on the roadmap repository is closed and not merged (state read today), it is not on main, among the open heads or in the merge order, so it owns nothing.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no `#check` or `#eval`, no pull-request numbers, machine paths or hidden text in the README or the Lean file; `additions.json` is empty and the change touches only the package folder.
- Filed text: 9 sections compared, with the scope, conventions and exclusions paragraphs; departures: none. §1 is carried in 1.1–1.4, §2 in 2.1–2.3, §3 in 4.1–4.5, §4 in 5.1, §5 in 5.2–5.8, §6 in 3.1–3.3, §7 in 6.1–6.2, §8 in 7.2–7.4 (7.1 is an added general form from which the filed §8(a) follows), §9 in 8.1–8.2. The filed citation of BooleanCircuitsAndBitArithmetic §§1(b), 2(a) follows that text to its present numbering, §§1.1, 1.3 and 1.4. The filed status of §3(b), an outline of the source's proof, is carried with that outline and with a complete route beside it; nothing is made conditional. The end goal of the filed "Why it matters" is in the Summary.

## Not verifiable

- The printed-journal numbering of Shende et al., Barenco et al. and Kannan: the README cites the arXiv versions it names, which are the texts read.
- The Checks "computed" for 4.3 at n = 4, 5 (orders 16!/2 and 32!/2), for 5.8 (every map κ on at most four points) and for 6.2 (the compiled words for m = 2, 3) were not rerun; the theorems they illustrate were checked by their routes, and (M2) of the decoders was recomputed.
- That ExtractionOfGaussianFlagsPartV takes the sections the Downstream consumers paragraph lists: that roadmap is a filed target on the board with no roadmap text yet; its filed text names this roadmap's §§1–2, 4–5 and 7–8, which agrees with the paragraph.
- Ownership against the open pull requests whose files were not given was not checked beyond the index search, which found no cross-roadmap citation or Lean name missing.

## Source issues

- **Gap** in SPMH03 at Theorem 33, p. 17: the source says its proof uses the three-block form of Theorem 31 for every n > 3; it should treat n = 4 separately, since Theorem 31, p. 16, is stated for n = 3 and n > 4 only; affects the proof.
- **Gap** in SPMH03 at Lemma 20, p. 11: the source says the standard pair costs 8(n − 5) Toffoli gates by Barenco et al., Corollary 7.4, for all n; it should restrict that count to n ≥ 7 and treat n = 4, 5, 6 apart; affects the proof.
- **Error** in Bar95 at Corollary 7.4, p. 20: the source says its proof applies Lemma 7.2 to m_1 = ⌈n/2⌉ and m_2 = n − m_1 − 1 controls; it should split 3 and 3 at n = 7, where m_2 = 2 lies outside Lemma 7.2 and the count would be 18, not 16; affects the proof.

## For the human reviewers

- Pip92, cited for 5.1, 5.2, 5.3 and 5.6, is a departmental technical report (University of British Columbia, 1992) held locally by the operator; the journal venues of SPMH03 and Kan05 were read on their arXiv listings, not on a publisher's page.
- A roadmap PermutationRoutingAndRearrangeableNetworks, on the same networks of Layer 5, was reviewed on the board and its pull request closed without merging; this roadmap is now the only text on rearrangeable networks.
- Licence: OAI26lib is cited as Apache License 2.0 (README, References); the filed text says the licence file's copyright placeholder is not filled in. No declaration of `Suggested.lean` shares its name and statement with that library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "743b93762bc2f8de1e1f82769e30a0ba837ed9b2", "job": "RT-ControlledPermutationNetworks~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
