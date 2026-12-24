<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44765#issuecomment-8044300217 -->
Red team round 2 pass b (claude) of 743b937

Verdict: accepted

**Source independence:** 19 passages compared with 5 sources, none shared beyond statements of under a dozen words that the mathematics forces (longest common run 8 words, SPMH03 line 395); largest share OAI26lib, 21 of 45 locators; contents compared with OAI26lib (its ten cited files) and with the section list of SPMH03: independent.

**Research link:** Layer 4 states the generation theorem of Shende, Prasad, Markov and Hayes (2003) and Layer 3 the borrowed-bit constructions of Barenco et al. (1995); Layer 5 is the Beneš network as in Pippenger (1992) and Kannan (2005); Layers 6–7 are the lookup tables of the OpenAI formal library (2026). Rests on the README's sources, all read here.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the tables of Layers 6–7, carried only by openai/math (Lookup). Field: combinatorics and group theory of permutations. Generation, borrowed bits and networks: IEEE Trans. CAD 22(6) 2003, Phys. Rev. A 52 1995, IEEE Trans. Computers 54(5) 2005, venues as the arXiv listings give them.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2); one small correction and one format note, neither blocking. Every finding and remark of round 1 is repaired at this head, and no repair introduced an error: the repaired statements, the new Checks and the restored exhaustive-search clauses were recomputed here. The whole README and the whole `Suggested.lean` were read again; the Checks were recomputed by script or by hand (tables below); all supplier sections, pinned declarations and source locators were opened and hold.

Source independence: 19 passages compared with 5 sources, none shared beyond statements of under a dozen words that the mathematics forces (longest common run 8 words, SPMH03 line 395); largest share OAI26lib, 21 of 45 locators; contents compared with OAI26lib (its ten cited files) and with the section list of SPMH03: independent.

Research link: Layer 4 states the generation theorem of Shende, Prasad, Markov and Hayes (2003) and Layer 3 the borrowed-bit constructions of Barenco et al. (1995); Layer 5 is the Beneš network as in Pippenger (1992) and Kannan (2005); Layers 6–7 are the lookup tables of the OpenAI formal library (2026). Rests on the README's sources, all read here.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the tables of Layers 6–7, carried only by openai/math (Lookup). Field: combinatorics and group theory of permutations. Generation, borrowed bits and networks: IEEE Trans. CAD 22(6) 2003, Phys. Rev. A 52 1995, IEEE Trans. Computers 54(5) 2005, venues as the arXiv listings give them.

## Round 1, finding by finding

**Pass a, F01 (P2): the tables theorem let an address omit controlled permutations — repaired.** In `Suggested.lean`, `exists_table_sequence` and `exists_fixed_sequence` now carry, for each address's selection, the conjunct `∀ j, sel j = false → ∃ g, h j = g.prodCongr (Equiv.refl _)` (lines 225 and 248–249). The README says the same in the Summary ("a subsequence of it that omits only permutations of the scratch alone"), in the second bullet of 6.1 (the two-way form), in the first bullet of 7.3 ("a subsequence that omits only scratch moves") and in 7.4 (the refined form beside the filed one). Witness recomputed: with n = 2, m = 1 the six transpositions of the network ({1,2},{3,4}), ({1,3},{2,4}), ({1,2},{3,4}) give 24 of 24 permutations as subsequence products, so the old form held with one scratch state; in the new form a one-point scratch makes every scratch move the identity, the product is the same at every address, and two different π_a refute it. No new error: the added clause is equivalent to "is a word in the sense of 6.1" (a step some address omits is a scratch move and is a selected move with A′ the addresses that take it; a step no address omits is a controlled permutation or a selected move with A′ = A), and the route of 6.2 delivers it (only the μ steps depend on the address). The three new Checks (6.1 second, 7.3 third, 7.4 second) were recomputed and hold; the six-step word of the Layer 7 example was run on all 4·2 states for both addresses (weights ω², ω at the nodes 1, ω) and gives (s, π_a(x)).

**Pass a, C01: two clauses of the filed Check on shortest words left out — repaired.** The second Check of 3.3 now ends with both clauses. Recomputed here independently: on five bits (30 Toffoli gates, balls of sizes 1, 31, 736, 15,696) the C³-NOT is no word of length ≤ 3 and is one of length 4; on six bits (60 gates, balls 1, 61, 2,791, 117,091) no product of a word of length ≤ 4 with one of length ≤ 3 is the C⁴-NOT (7,025,460 products tried), and (AB)² of length 8 is.

**Pass a, C02: hypotheses that exclude only true cases — repaired** (second option taken). The docstrings of `closure_gates_eq_top` and `mem_closure_gates_of_actsWithin_compl_singleton` and one sentence each in 4.3 and 4.4 say so. Both sentences are true: for W empty `Bits W` is one point; for W′ = {w}, P_∅ = {1}.

**Pass a, C03 and pass b, C01: wrong file for `Submonoid.exists_list_of_mem_closure` — repaired.** The contract now reads "`Mathlib/Algebra/Group/Submonoid/Membership.lean`: `Submonoid.exists_list_of_mem_closure`"; the declaration is in that file at the pin.

**Pass a, N01 and pass b, N01: Check-only uses not marked — repaired.** The `*Needs:*` lines of 1.2, 5.1, 5.4, 5.6, 8.1 and 8.2 carry "(for the Check only)"; the Check of 6.2 says that it takes the decoders of 7.2 as test data; the Layer 1 example and the Check of 1.2 are written with formulas. The section check reports no cycle.

**Pass b, C02: unsourced remark on Reed–Muller codes — repaired.** The route of 7.1 now reads "(Written here. OAI26lib: Lookup/Line.lean, recover, …)".

**Pass b, N02: indexing of the decoder in 7.1 — repaired.** The route says that the m + 1 maps and permutations "are indexed here by the nodes, i = 0, …, m, where 6.2 writes 1, …, r".

No new findings in this round (S-numbering unused).

## C01 — The Lean forms of 3.2 and 3.3 are stated only for a set of exactly 2m − 1 (resp. k + 2) bits, while the second bullet of 3.2 and the source give "2m − 1 or more"

A consumer with a longer register cannot apply `exists_toffoli_word_controlledNot_of_card_eq_two_mul_sub_one` or `exists_toffoli_word_controlledNot_of_card_eq_add_two` as typed and has to transport the word along an injection (1.3) first. The README is consistent with the Lean (the third bullets of 3.2 and 3.3 state the exact-size forms and name these declarations), so nothing stated is wrong; but the second bullet of 3.2 ("on 2m − 1 or more bits") and Barenco et al., Lemma 7.2 (3 ≤ m ≤ ⌈n/2⌉, that is 2m − 1 ≤ n) are the more general statement, and it costs nothing: with `2 * m - 1 ≤ Fintype.card W` (resp. `k + 2 ≤ Fintype.card W`) the same conclusion holds, since m − 2 (resp. one) bits other than the target and the controls still exist and the word equals the gate, which restores every other bit. The hypotheses would read with `≤` in place of `=`, and the third bullets would follow; or the choice of the exact size may be kept and said to be a choice.

## N01 — In the route of 8.2, "with §1.4" stands bare inside a citation of BooleanCircuitsAndBitArithmetic

"(BooleanCircuitsAndBitArithmetic §1.3, with §1.4 for the bits a step passes unchanged)": this roadmap has its own 1.4, so "BooleanCircuitsAndBitArithmetic §§1.3 and 1.4" would read unambiguously. The `*Needs:*` line and the Dependencies paragraph already cite it in full.

## The pass: declarations of `Suggested.lean`

Context: no `variable`, `include` or `set_option`; every binder is in the declaration's own signature. The elaborated types of the 24 declarations at this head were compared with the README one by one; none lost a binder, and the only change from round 1 is the added conjunct in the last two theorems.

| declaration | README | context and instances tried, values on each side | result | change |
|---|---|---|---|---|
| `Bits` | Conventions | `W → ZMod 2`; W empty: one string | matches | none |
| `ActsWithin` | 1.1 | I = ∅: (B1) forces the identity; I = univ: every map; W = {1,2}, x ↦ x + x(2)e_1, I = {1}: (B1) holds, (B2) fails at 00, 01 (images 00, 11) | matches | none |
| `controlledToggle` | 2.2 | real body; control typed on `{v // v ≠ u}`, so the non-injective x ↦ x + x(u)e_u is not expressible | matches | none |
| `controlledNot` | 2.2 | C = ∅: empty product 1, the NOT; cards 1, 2: CNOT, Toffoli; sign of the C^k-NOT on n bits is −1 exactly at k = n − 1 (n = 1..5, computed) | matches | none |
| `gates`, `toffoliGates` | 2.2 | card ≤ 2 and card = 2; n = 1, 2, 3, 4: 1, 4, 12, 28 gates | matches | none |
| `exists_toffoli_word_controlledNot_of_card_eq_two_mul_sub_one` | 3.2, third bullet | `[Fintype W] [DecidableEq W]`, m ≥ 3; ladder word on 2m − 1 bits for m = 3..6: lengths 4, 8, 12, 16, equal to the C^m-NOT on all states | true | C01 |
| `exists_toffoli_word_controlledNot_of_card_eq_add_two` | 3.3, third bullet | k ≥ 5; (k_1, k_2) = (3,2), (4,2), (4,3), (5,3), (5,4) for k = 5..9: 2·4(k_1−2) + 2·4(k_2−1) = 16, 24, 32, 40, 48 = 8(k−3); borrowed bits available: k_2 + 1 ≥ k_1 − 2 and k_1 ≥ k_2 − 1 | true | C01 |
| `sign_eq_one_of_actsWithin` | 4.1 | `I ≠ Set.univ`; W empty: hypothesis unsatisfiable; 3 bits: the 67 permutations acting within some pair of bits (24 + 24 + 24 − 3·2 + 1) are all even (computed); W = {1,2}, I = univ: bit exchange is a transposition, excluded | true | none |
| `closure_gates_eq_top` | 4.3 | n = 1, 2, 3: groups of orders 2, 24, 40,320 generated (computed); n = 0 excluded, true there | true | none |
| `closure_gates_eq_alternatingGroup` | 4.3 | n = 4: all 28 gates even (computed); gh moves 0 → e_3 → e_1 → 0 and exchanges e_2, e_1+e_2 and e_4, e_3+e_4; (gh)² = (0 e_1 e_3) (computed) | true | none |
| `mem_closure_gates_of_actsWithin_compl_singleton` | 4.4 | card 2, 3: whole group by 4.3; card ≥ 4: even by 4.1; card 1 excluded, true there; `Submonoid.closure` suffices, the gates being involutions | true | none |
| `IsLayer`, `settings`, `Realises`, `Rearrangeable`, `numSwitches` | 5.2 | {{1,2},{3,4}}: 4 settings; {{1,2},{2,3}} is no layer (closure of order 6); `Realises` multiplies g_1 ⋯ g_L in list order; `Rearrangeable` carries `IsLayer`, needed for 5.6 | match | none |
| `exists_rearrangeable_length_eq` | 5.3 | X empty or a point, n = 1: one empty layer; sizes 2..8 with least n: depths 1, 3, 3, 5, 5, 5, 5, switches 1, 3, 6, 9, 12, 15, 20 (recursion recomputed) | true | none |
| `toggleBit` | 5.4 | i = 0, …, 2n − 2 ↦ n−1, …, 1, 0, 1, …, n−1; i = n − 1 ↦ 0; no truncation under i < 2n − 1 | matches | none |
| `exists_eq_prod_controlledToggle` | 5.4 | n = 1: one toggle of bit 0 by a constant; n = 2: three layers along bits 2, 1, 2 realise 24 of 24 (computed); `List.ofFn` puts step 0 leftmost, the last to act, and the order is a palindrome | true | none |
| `exists_rearrangeable_numSwitches_eq` | 5.5 | n = 1, 2, 3, 4: 1, 5, 17, 49 = n·2^n − 2^n + 1; n = 3: the 17 switches realise all 40,320 (computed); `hn` keeps the subtraction exact | true | none |
| `clog_factorial_le_numSwitches` | 5.6 | X empty: clog 2 1 = 0; N = 2, 4, 8, 16: 1, 5, 16, 45 against 1, 5, 17, 49 | true | none |
| `exists_table_sequence` | 7.3 | `[Fintype A] [Fintype S] [Fintype X] [DecidableEq X]`; S empty: group trivial; m = 0: 2n − 1 controlled steps, ≤ 1 address; card S = 1, n = 2, m = 1, two distinct π_a: conclusion fails, `hS` fails (1 not divisible by 4) | true; needs `hS` | none |
| `exists_fixed_sequence` | 7.4 | ℱ empty: all steps 1; I = {1}, ℱ = {NOT}, m = 1: 6 steps, addresses (NOT, ∅), (NOT, {1}) with p = 1, NOT; the one-step constant sequence fails the added conjunct | true | none |

Headline theorems of the Summary (generation with parity and the borrowed bit; rearrangeable networks with the toggle form, the count and the lower bound; borrowed bits; tables): all statable at the pins, all stated, each named in the module docstring. Padding probe: none of the 12 theorems follows from one library lemma or restates a definition; each of the 12 definitions is used by a theorem.

## The pass: README targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, product order | W = {1,2}, g NOT of 1, h CNOT of 2 by 1 | gh(00) = 10, hg(00) = 11 | as stated | none |
| 1.1 | W = {1,2}, (B1) alone for I = {1} | 2·2 = 4 permutations fix bit 2; 2 act within {1} | as stated | none |
| 1.2 | W = ℕ: x ↦ x + x(5)e_0; x ↦ x + 1; σ♯ for σ = Π(2j 2j+1) | first in P_({0,5}); the others change bits outside every finite I | as stated | none |
| 1.3 | σ = (1 2 3) | e_1 ∘ σ^(−1) = e_2, e_1 ∘ σ = e_3; both sides of the conjugation at σ(e(i)) give g(x∘σ∘e)(i) | as stated | none |
| 1.4 | x ↦ x + x(2)e_1 on {1,2}; g onto ⇒ induced map onto ⇒ injective | descends to {2} (identity), not to {1}: 00, 01 ↦ 00, 11 | as stated | none |
| 2.1, 2.2, 2.3 | Y = {0,1}; W = {1,2} toggles of bit 2; S = ℤ/3, g(s) = s + 1 | 4 toggles; group 𝔽₂²; conjugate applies q(1) on {0} × X | as stated | none |
| 3.1 | f = g = 1; symbolic, both alternations | T_(t,b)T_(b,1)T_(t,b)T_(b,1) = NOT of t (computed); t gains g(b+f) + gb = fg | as stated | none |
| 3.2 | m = 3..6; m = 3 without L_1 | 4, 8, 12, 16 gates, correct on all states; L_2 alone also adds v_1v_2 to c_1 | as stated | none |
| 3.3 | k = 3, 4; (AB)² on 64 strings; shortest words | 4 and 10 gates; (AB)² = C⁴-NOT; none shorter than 8 on six bits, than 4 on five (searches above) | as stated | none |
| 4.1 | n = 1..5; 3 bits | C^k-NOT odd exactly at k = n − 1; 67 permutations, all even | as stated | none |
| 4.2 | n = 2; Toffoli on 3 bits | 4·6 = 24 = 4!; 6 fixed points, not a power of 2 | as stated | none |
| 4.3 | n = 1, 2, 3; route for n ≥ 4 | orders 2, 24, 40,320; (gh)² a 3-cycle; C^(n−2)-NOT a Toffoli word by 3.3 for n − 2 ≥ 3 | as stated | none |
| 4.4 | transposition 0000 ↔ 0001 extended to five bits | (00000 00010)(00001 00011), even | as stated | none |
| 4.5 | n = 1..6 | b = 1, 4, 12, 28, 55, 96 ≤ n³; bounds 8.90, 20.09, 44.70; closed form 3.82, 9.03, 20.49 | as stated | none |
| 5.1 | Y = 𝔽₂, p(y,b) = (b,y), l = r = id; l = 0 | c(y,b) = (b+y, b); with l = 0, y + r(b) = b for both y is impossible | as stated | none |
| 5.2 | two layers above | orders 4 and 6 | as stated | none |
| 5.3 | sizes 2..8; three points | table above; ({1,2}), ({1,3}), ({1,2}) | as stated | none |
| 5.4, 5.5 | n = 2, 3 | 6 and 5 switches realise 24; 20 and 17, the 17 realise 40,320; Σ 2^(n−j) = 2^(n−1) − 1 | as stated | none |
| 5.6 | N = 2, 4, 8, 16 | 1, 5, 16, 45 | as stated | none |
| 5.7 | cyclic group of order 4 | no homomorphism from 𝔽₂ onto an element of order 4 | as stated | none |
| 5.8 | M a homomorphism, symbolic; fibres {1,2}, {3,4} | M(ρ′)M(ρ)(x) = ν^(−1)_(ρ′ρκx)(ν_(κx)(x)); (1 3)(2 4) respects, does not keep | as stated | none |
| 6.1 | S a point, A = {a,b}, P_a = id × g, P_b = 1; X empty | every word constant in a; no word; trivial group | as stated | none |
| 6.2 | symbolic; A, S nonempty, r = 0; S empty | Q_i(a)(s,x) = (s, φ(ρ_i(μ_(i,a)s))x); empty sum 0 ≠ δ_a; vacuous | as stated | none |
| 7.1 | (m, \|K\|) = (1,4), (2,4); m = 0 | (M2) at 8 and 64 pairs (computed; weights ω², ω and 1, 1, 1); ρ_0 constant 1 | as stated | none |
| 7.2 | m = 0..3 | 2^(m+1) ≥ m + 2; divisors 1, 2², 2⁶, 2¹² | as stated | none |
| 7.3 | m = 0; n = 1; one-point scratch | lengths 2n − 1 and (m+1)(2m+1); no word for π_a ≠ π_b; 24 subsequence products of six transpositions | as stated | none |
| 7.4 | I = {1}, ℱ = {NOT}, m = 1 | L = 6; constant step meets the subsequence form, fails the refined one (its product is NOT at both addresses) | as stated | none |
| 8.1 | five comparators on four wires; h = 2, 3, 4 | 24 of 24 realised; odd–even merge sort built: 5, 19, 63 comparators = (h²−h+4)·2^(h−2) − 1, against 5, 17, 49 and 5, 16, 45 | as stated | none |
| 8.2 | exchange of two bits | 3 CNOT gates; bound 6; least 0 | as stated | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FiniteTwoTransitiveGroups §2.3 | yes, on main | yes | last bullet: for K = ZMod 2, AGL_d(2) is 3-transitive on 2^d points; n = 1 is treated apart in 4.3 |
| 8.1 | ComparisonSortingAndSelection §4.1 | yes, on main | yes | networks, comparators applied in list order, `Sorts` as monotone output, the first Check network |
| 8.1 | ComparisonSortingAndSelection §4.2 | yes, on main | yes | a network that sorts `Bool` sorts every linear order |
| 8.1 | ComparisonSortingAndSelection §4.5 | yes, on main | yes | (k² − k + 4)·2^(k−2) − 1 comparators for k ≥ 2, a standard network |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.1 | yes, at the head of its open pull request | yes | circuits over a basis, size, depth; B_r in its Conventions |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.3 | yes, at the head of its open pull request | yes | sizes add, depths add at most |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.4 | yes, at the head of its open pull request | yes | juxtaposition on the same inputs |

Named outside `*Needs:*` lines and found: ComparisonSortingAndSelection §4.3 (on main), GraphConnectivityAndFlows §6.9 (on main), BooleanCircuitsAndBitArithmetic §7.1 and its Layers 8–10 (open head). The consumers ExtractionOfGaussianFlagsPartV and PartVI are packages on the board at the target stage, and the filed text of the first cites this roadmap; TateShafarevichFiniteness is on main, ZerosOfEllipticLFunctions is an open roadmap and RankAndOrderOfVanishing is in the merge order.

## Checks run

Dependency check: `depcheck: 119 roadmaps, 535 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).

Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED block), with BooleanCircuitsAndBitArithmetic read at the head of its open pull request.

## Verified sound

- Declarations read: 24 of 24 (1 abbrev, 11 defs, 12 theorems). Targets read: all 31 numbered sections of Layers 1–8, each with its `*Needs:*` line, every Check and every example; Checks tested: all, by the computations in the tables, none false.
- Locators verified in the texts: SPMH03, 11 (Lemmas 7, 8, 11, 19, 20, 21, Corollary 13, Theorems 22, 31, 33, Corollary 34, each on the printed page the README gives); Bar95, 4 (Lemma 7.2 beginning on p. 18 with the remark after its proof, Lemma 7.3 p. 19, Corollary 7.4 p. 20, with the ranges n ≥ 5, 3 ≤ m ≤ ⌈n/2⌉ and n ≥ 7); Pip92, 4 (Section 1 p. 1, Theorem 2.1 pp. 2–3, Theorem 2.2 p. 3, Section 3); Kan05, Section II. OAI26lib: all ten cited files read at commit 25d68c0; the 30 declaration names the README cites exist in the files given, and the statements of `Gate`, `Steps`, `Click`, `Mask`, `mask`, `lookup` (length 4n(m+1)(2m+1), the keeping case padded), `factors` (2n), `factors_keeps` (2n), `factors_respects` (4n), `lock` (finite set of positions) and `small_menu` are as the README describes them.
- Pinned declarations: 27 Mathlib names of the contracts opened in the files the README gives, all present, with the statements of `sign_prodCongrRight`, `sign_permCongr`, `closure_isSwap`, `closure_three_cycles_eq_alternating`, `card_alternatingGroup`, `Nat.card_perm`, `Finset.all_card_le_biUnion_card_iff_existsInjective'`, `Matrix.diagonal_transvection_induction_of_det_ne_zero`, `Lagrange.eq_interpolate`, `Module.Projective.exists_dual_eq_one` and `GaloisField.card` as described; 7 Tau Ceti names present (`TauCeti.comparator_eq_ite` with the strict `<` the contract states).
- Sibling citations checked: 7 (table above), and 4 further named sections. Ownership: searched main, the open roadmaps and the board's packages for Toffoli gates, rearrangeable and Beneš networks, borrowed bits, controlled toggles: no other owner (the one match, a generalized Toffoli gate on qudits in an open roadmap on quantum circuits, is another object); neither pinned library has any of these objects.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request numbers, process narrative or machine paths in the README, the Lean file or the manifest; `additions.json` is empty and the change touches only the package folder.
- Arrangement: Layers 3, 4 and 8 have no counterpart in OAI26lib; Layers 1, 2, 5, 6, 7 draw on its files in the order the `*Needs:*` lines force (2.1 → 5.1 → 5.3 → 5.7 → 6.2 → 7.3), several files per layer and several layers per file.
- Filed text: 9 sections compared (with the scope, conventions and exclusions paragraphs); departures: none. The filed §3(b) keeps its statement and its source outline, with a complete route added beside it; the filed §8(c) stays a target with the refined form beside it; the filed citations BooleanCircuitsAndBitArithmetic §§1(b), 2(a) follow that text to its present §§1.1, 1.3 and 1.4 (board issue 41520).

## Not verifiable

- The printed-journal numbering of SPMH03, Bar95 and Kan05: the README cites the arXiv versions it names, which are the texts read.
- The Checks "computed" for 4.3 at n = 4, 5 (orders 16!/2 and 32!/2), for 5.8 (every map κ on at most four points), for 6.2 (the compiled words for m = 2, 3), for 7.1 at (2,8), (3,8), (3,16) and for 3.1 on 100 random pairs were not rerun; the statements they illustrate were checked by their routes and at the smaller instances in the tables.
- No Lean was run in this pass (the checkout is read-only here); the elaborated types compared are those produced for this head.

## Source issues

- **Gap** in SPMH03 at Theorem 33, p. 17: the source says its proof applies the three-block form of Theorem 31 to every n > 3; it should treat n = 4 separately, since Theorem 31, p. 16, is stated for n = 3 and n > 4 only; affects the proof.
- **Gap** in SPMH03 at Lemma 20, p. 11: the source says the standard pair costs 8(n − 5) Toffoli gates by Barenco et al., Corollary 7.4, with no range of n; it should restrict that count to n ≥ 7 and treat n = 4, 5, 6 apart; affects the proof.

## For the human reviewers

- Scope: the tables of Layers 6–7 are carried only by the unrefereed formal library openai/math (maintainers' decision 1 applied); Pip92 is a departmental technical report (University of British Columbia, 1992); journal venues of SPMH03, Bar95, Kan05 were read from arXiv listings, not publishers' pages.
- Licence: OAI26lib is cited as Apache License 2.0; the filed text says the licence file's copyright placeholder is unfilled. No declaration here shares name and statement with it (`Bits` is `U → Bool` there, `W → ZMod 2` here).
- No cited author or repository owner matches the pull request's author.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "743b93762bc2f8de1e1f82769e30a0ba837ed9b2", "job": "RT-ControlledPermutationNetworks~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
