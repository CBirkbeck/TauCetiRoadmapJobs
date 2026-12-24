<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44765#issuecomment-8040977201 -->
Red team round 1 pass a (claude) of 8c87b61

Verdict: needs_changes

**Source independence:** 14 passages compared with 4 sources (Shende et al. 6, Barenco et al. 3, Pippenger 3, Kannan 2), none shared beyond statements of a dozen words that the mathematics forces; largest share OAI26lib, 15 of 31 source citations in the layers (29 declaration names); contents compared with OAI26lib (the files of its Lookup folder) and with Shende et al. (its Sections 2–3): independent, Layers 3, 4 and 8 have no counterpart in the first and the order of Layers 1–7 is forced by the *Needs* lines (2.2 → 3.x → 4.3; 2.1 → 5.1 → 5.3 → 5.7 → 6.2 → 7.3).

**Research link:** Layer 4 is the generation theorem of Shende, Prasad, Markov and Hayes (2003); Layer 3 the borrowed-bit constructions of Barenco et al. (1995); Layer 5 the Beneš network as in Pippenger (1992) and Kannan (2005); Layers 6–7 are the lookup tables of the OpenAI formal library (2026). Rests on the README's sources, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the tables of Layers 6–7, carried only by the OpenAI library. Others pass: permutation groups, switching networks; Shende et al. (IEEE Trans. CAD 22(6), 2003), Kannan (IEEE Trans. Computers 54(5), 2005), venues from arXiv listings; Barenco et al. (Physical Review A 52, 1995); no author match.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Lean statement of the tables theorem, and the README sentence it mirrors, let the address choose which controlled permutations are applied, and in that form the theorem needs no scratch

   An implementer who proves `exists_table_sequence` as typed has not proved 7.3, and for small parameters can prove it without Layers 6 and 7 at all. In 6.1 a word is a product of gate families, and a gate family of the controlled kind is the same permutation ctl(q) at every address: the address selects scratch moves only (the formal library the README locates this in has the same shape: Lookup/Compile.lean, Gate, whose second kind is one controlled permutation for all addresses). The Lean conclusion instead gives every address a free `sel : Fin L → Bool` over all the steps, controlled ones included; so does the Summary's Tables bullet ("the ordered product of a subsequence of it") and the sentence "Read as in 6.1 …" in the first bullet of 7.3 (line 551), and 7.4 (line 566) with `exists_fixed_sequence`.

   In that form the scratch, the bound on the addresses and the decoder are idle whenever (m + 1)(2m + 1) ≥ 2^(n−1): take a rearrangeable network N of 5.3, list its switches layer by layer as constant controlled permutations ctl(s ↦ (u v)), at most (2n − 1)·2^(n−1) ≤ L steps, and pad with identities. Every permutation of X is then the ordered product of a subsequence, each step is a setting of one layer, and no scratch move is used. Computed for n = 2, m = 1 (L = 18): the six single switches of the network ({0,1},{2,3}), ({0,2},{1,3}), ({0,1},{2,3}) on four points give all 24 permutations as subsequence products, so the conclusion of `exists_table_sequence` holds with |S| = 1 (not divisible by 4) and |A| = 24 (more than 2^m = 2): neither `hS` nor `hA` is needed. The regime is n ≤ 3 for m = 1, n ≤ 4 for m = 2, n ≤ 7 for m = 5, n ≤ 8 for m = 8. In 7.4 the controlled permutations are not even tied to a layer, so the sequence may simply list the at most |ℱ|·2^|I| target permutations as constant controlled permutations whenever that number is at most L; the Check of 7.4 (I = {1}, ℱ = {NOT}, m = 1, L = 6) is such a case and passes with the one step ctl(s ↦ NOT), so it cannot tell the theorem from this sequence.

   The smallest repair keeps every hypothesis and adds the missing clause: a step that an address skips is a scratch move. In `exists_table_sequence`, replace the last conjunct by

       ∀ a, ∃ sel : Fin ((2 * n - 1) * (m + 1) * (2 * m + 1)) → Bool,
         (∀ j, sel j = false → ∃ g : Perm S, h j = g.prodCongr (Equiv.refl X)) ∧
         Equiv.prodCongrRight (fun _ => π a) = (List.ofFn fun j => if sel j then h j else 1).prod

   and the same in `exists_fixed_sequence`. Tested on the instance above: with |S| = 1 every scratch move is the identity, so the product is the product of all the steps, the same for every address, and two distinct π_a refute the statement; `hS` is now needed. In the README, say in the Summary's Tables bullet and in the "Read as in 6.1" sentence of 7.3 that the address chooses only among the scratch moves, the controlled permutations being applied at every address. For 7.4 the sentence with arbitrary subsequences is the form of the filed text (§8(c), board issue 41520) and stays; state beside it the word form that the route proves (the family (id × g_s) is a word of that length in the sense of 6.1), as the target from which the filed sentence follows.

**Summary.** One finding (P2), three small corrections and one format note. The mathematics of the eight layers was recomputed and holds; every supplier citation resolves and states what is used; the dependency and section checks are clean. The finding is that the Lean form of the tables theorem (and the sentence of the README it mirrors) lets the address choose which controlled permutations are applied, which the roadmap's own definition of a word forbids, and in that form the theorem holds without any scratch for small parameters.

Source independence: 14 passages compared with 4 sources (Shende et al. 6, Barenco et al. 3, Pippenger 3, Kannan 2), none shared beyond statements of a dozen words that the mathematics forces; largest share OAI26lib, 15 of 31 source citations in the layers (29 declaration names); contents compared with OAI26lib (the files of its Lookup folder) and with Shende et al. (its Sections 2–3): independent, Layers 3, 4 and 8 have no counterpart in the first and the order of Layers 1–7 is forced by the *Needs* lines (2.2 → 3.x → 4.3; 2.1 → 5.1 → 5.3 → 5.7 → 6.2 → 7.3).

Research link: Layer 4 is the generation theorem of Shende, Prasad, Markov and Hayes (2003); Layer 3 the borrowed-bit constructions of Barenco et al. (1995); Layer 5 the Beneš network as in Pippenger (1992) and Kannan (2005); Layers 6–7 are the lookup tables of the OpenAI formal library (2026). Rests on the README's sources, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the tables of Layers 6–7, carried only by the OpenAI library. Others pass: permutation groups, switching networks; Shende et al. (IEEE Trans. CAD 22(6), 2003), Kannan (IEEE Trans. Computers 54(5), 2005), venues from arXiv listings; Barenco et al. (Physical Review A 52, 1995); no author match.

## C01 — Two clauses of the filed Check of §6 were left out as "not repeated"; both are true

The filed Check of §6 (board issue 41520) says that no word of fewer than 8 Toffoli gates on the six bits is the C⁴-NOT and none of fewer than 4 on the five bits is the C³-NOT; the second Check of 3.3 (line 226) keeps only "the count 8 is attained". I ran the search (meet in the middle over the 60 Toffoli gates of six bits, lengths up to 7; over the 30 of five bits, lengths up to 3): no such word exists in either case, and the same search finds the known words at lengths 8 and 4. The two clauses can be restored as filed.

## C02 — Two hypotheses of the generation statements exclude only cases in which the conclusion holds

`closure_gates_eq_top` assumes `1 ≤ Fintype.card W`, but for W empty `Bits W` is one point and its permutation group is trivial, so the closure is ⊤. `mem_closure_gates_of_actsWithin_compl_singleton` assumes `2 ≤ Fintype.card W`, but for W = {w} a permutation acting within ∅ is the identity (P_∅ = {1}, 1.1), which lies in every submonoid. Both hypotheses may go, or the docstrings may say that they only mirror the README's n ≥ 1.

## C03 — `Submonoid.exists_list_of_mem_closure` is not in the file the supplier contract gives for it

Under "From Mathlib" (line 665) it stands after `Mathlib/Algebra/Group/Submonoid/Basic.lean`; at the pin it is in `Mathlib/Algebra/Group/Submonoid/Membership.lean` (`Submonoid.closure` itself is in `Basic.lean`).

## N01 — Forward references inside Checks are not marked on the *Needs* lines

The Check of 6.2 computes with the decoders of 7.2, the Check of 1.2 uses the relabelling σ♯ of 1.3, and the Layer 1 example uses the Toffoli gate of 2.2; none creates a cycle. Marking them "(Check only)" on the *Needs* lines would say so.

## Adversarial table

Values computed for this review (scripts over all states, or by hand as shown).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, product order | W = {1,2}, g NOT of 1, h CNOT of 2 by 1 | gh: 00 → 00 → 10; hg: 00 → 10 → 11 | as stated | none |
| 1.1 Check, (B1) alone | W = {1,2} | 4 permutations fix bit 2 (2 per fibre of bit 2); 2 act within {1} | as stated | none |
| 1.3 conjugation, direction of σ♯ | σ = (1 2 3) | e_1 ∘ σ^(−1) = e_2; e_1 ∘ σ = e_3; both sides at σ(e(i)) give g(x∘σ∘e)(i) | as stated | none |
| 1.4, 7.4 equivalence | p ∈ P_s agreeing with g on s | g(x)\|s = p(x)\|s depends on x\|s only ⇒ g descends, p = g_s | equivalent | none |
| 2.3 conjugation | S = ℤ/3, g(s) = s + 1 | (s,x) → (s+1,x) → (s+1, q(s+1)x) → (s, q(s+1)x) = ctl(q∘g) | as stated | none |
| 3.1 doubling | symbolic, both alternations | t gains g(b+f) + gb = fg; b gains 2f = 0 | as stated | none |
| 3.2 ladder | m = 3,…,6, all 2^(2m−1) states | L_(m−1)L_(m−2) adds v_1⋯v_m to t, restores c_j; lengths 4, 8, 12, 16 | as stated | none |
| 3.3 counts | k = 3,…,9 | (k_1,k_2) = (2,1),(3,1),(3,2),(4,2),(4,3),(5,3),(5,4); gates 4, 10, 16, 24, 32, 40, 48; 8(k−3) = 0, 8, 16, … | equal from k = 5 | none |
| 3.3 Check, (AB)² | all 64 states | t gains v_1v_2v_3v_4, b restored; 8 gates | as stated | C01 |
| 4.1 | n = 1 (NOT), W = {1,2} exchange; 3·24 − 3·2 + 1 | transposition; transposition of 01, 10; P_I ∩ P_J = P_(I∩J), 67 | as stated | none |
| 4.3 route, n ≥ 4 | g = (0 e_1)(e_2 e_1+e_2), h = (0 e_3)(e_4 e_3+e_4) | gh = (0 e_3 e_1)(e_2 e_1+e_2)(e_4 e_3+e_4); (gh)² = (0 e_1 e_3) | as stated | none |
| 4.3 Lean, boundary | card W = 0; = 1; = 3; = 4 | trivial group = ⊤; NOT generates S_2; Toffoli odd; all gates even (k ≤ 2 = n − 2) | true | C02 |
| 4.4 Lean | card W = 1; 2; 4 | π = 1; whole S_4 by 4.3; even by 4.1 | true | C02 |
| 4.5 | n = 1,…,6 | b = 1, 4, 12, 28, 55, 96; bounds 8.90, 20.09, 44.70; closed form 3.82, 9.03, 20.49 | as stated | none |
| 5.1 Checks | Y = 𝔽₂, p(y,b) = (b,y), l = r = id | c(y,b) = (b+y, b); with l = 0 need y + r(b) = b for both y | as stated | none |
| 5.3 counts | 2,…,8 points | depth 1,3,3,5,5,5,5; switches 1,3,6,9,12,15,20 (halves at n − 1) | as stated | none |
| 5.4 / 5.5 normalisation | n = 3 | 17 switches; products of settings: 40,320 permutations | as stated | none |
| 5.5 counts and Lean | n = 1,…,4; n = 0 | (1,1), (6,5), (20,17), (56,49); at n = 0 truncation gives 1, so `hn` is needed | as stated | none |
| 5.6 | N = 2, 4, 8, 16; X empty | 1, 5, 16, 45; clog 2 1 = 0 ≤ 0 | as stated | none |
| 5.6 Lean, role of `IsLayer` | {1,2},{2,3} | group of order 6 > 2², so the layer condition is needed and present | true | none |
| 5.8, M a homomorphism | symbolic | M(ρ′)M(ρ)(x) = ν^(−1)_(ρ′ρκx)(ν_(κx)(x)) | as stated | none |
| 6.2 compilation | symbolic; S empty; A, S nonempty | Q_i(a)(s,x) = (s, φ(ρ_i(μ_(i,a)s))x); lengths 6, 15, 28 | as stated | none |
| 7.1 (M2), (M1) | symbolic; m = 0; (m,\|K\|) pairs | Σ_i λ(w_i χ_b(β(a) + t_i y)) = δ_a(b); 8, 256, 32,768, 64, 4,096 pairs | as stated | none |
| 7.2 | m = 0,…,3 | 2^(m+1) ≥ m + 2; 2^(m(m+1)) = 1, 4, 64, 4096 | as stated | none |
| 7.3 Lean and "Read as in 6.1" | n = 2, m = 1, \|S\| = 1, \|A\| = 24 | 6 single switches give 24 of 24 permutations as subsequence products; L = 18 | holds without `hA`, `hS` | R01 |
| 7.3 repaired form | same instance | all scratch moves trivial, product constant in a | fails, as it should | R01 |
| 7.4 Check | I = {1}, ℱ = {NOT}, m = 1 | L = 6; one constant controlled step gives both targets | Check passes for the trivial sequence | R01 |
| 8.1 | h = 2, 3, 4; x = π^(−1) | 5, 19, 63 against 5, 17, 49; x∘ρ = id ⇒ ρ = π | as stated | none |
| 8.2 | exchange of two bits | 3 CNOT gates, bound 6, route 3, least 0 | as stated | none |

Declarations of `Suggested.lean` (24: 1 abbrev, 11 defs, 12 theorems), each read with its binders; none uses a section variable (the file has no `variable` line), and the elaborated types the worker lists agree with the source text. `Bits`, `ActsWithin`, `controlledToggle`, `controlledNot`, `gates`, `toffoliGates`, `IsLayer`, `settings`, `Realises`, `Rearrangeable`, `numSwitches`, `toggleBit` have real bodies and each is used by a theorem. The 12 theorems are the headline theorems of the Summary; none follows from the library by one lemma and none restates a definition. `toggleBit n i` gives n−1, …, 1, 0, 1, …, n−1 for i = 0, …, 2n−2, the README's order.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FiniteTwoTransitiveGroups §2.3 | yes, on main | yes: last bullet, AGL_d(2) is 3-transitive on 2^d points | 2-transitivity for n = 2, 3 follows on at least three points |
| 8.1 | ComparisonSortingAndSelection §4.1 | yes, on main | yes: networks, comparators, the first Check network | Tau Ceti `TauCeti.ComparatorNetwork`, `TauCeti.comparator_eq_ite` (strict `<`, as the contract says) |
| 8.1 | ComparisonSortingAndSelection §4.2 | yes, on main | yes: zero–one principle | `TauCeti.ComparatorNetwork.sorts_of_sorts_bool` at the pin |
| 8.1 | ComparisonSortingAndSelection §4.5 | yes, on main | yes: (k² − k + 4)·2^(k−2) − 1 comparators for k ≥ 2 | §4.3 is named for comparison only and exists |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.1 | yes, open head | yes: circuits over a basis, size, depth; B_r in its Conventions | earlier in the merge order |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.3 | yes, open head | yes: sizes add, depths add at most | |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.4 | yes, open head | yes: juxtaposition on the same inputs | |

GraphConnectivityAndFlows §6.9 (Scope and ownership, no *Needs* edge) exists on main and states the perfect matching of a k-regular bipartite multigraph. BooleanCircuitsAndBitArithmetic §7.1 and its Layers 8–10 exist as described.

## Checks run

Dependency check: `depcheck: 116 roadmaps, 524 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).

Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED), with BooleanCircuitsAndBitArithmetic read at the head of its open pull request.

## Verified sound

- Declarations read: 24 of 24. Targets read: all 31 sections of Layers 1–8, with every Check and example; the Checks and examples were recomputed or rederived (table above; the three exceptions are under Not verifiable), none false.
- Locators verified in the texts: Shende et al., 11 (Lemmas 7, 8, 11, 19, 20, 21, Corollary 13, Theorems 22, 31, 33, Corollary 34, each on the printed page given; statements of Lemmas 7, 8, 11, 20, Corollary 13, Theorems 31, 33, Corollary 34 read); Barenco et al., 4 (Lemma 7.2 p. 18, the remark after its proof, Lemma 7.3 p. 19, Corollary 7.4 p. 20, with the ranges n ≥ 5, 3 ≤ m ≤ ⌈n/2⌉ and n ≥ 7 as quoted); Pippenger, 4 (Section 1 p. 1, Theorem 2.1 pp. 2–3, Theorem 2.2 p. 3, Section 3); Kannan, Section II. OAI26lib: the 29 declaration names exist in the files given; the statements of lookup, mask, Steps and Gate read.
- Mathlib declarations of the contracts: 31 checked at the pin by name and file; one file wrong (C03). Tau Ceti: 7 checked, all present.
- Sibling citations: 7 checked (table above). Ownership against open work: searched the open roadmaps, main and the board's packages for Toffoli gates, rearrangeable and permutation networks, borrowed bits: no other owner; `TauCetiRoadmap.ControlledPermutationNetworks` names clash with none.
- Policy: no `set_option`, no `lemma`, no sorry'd data, no pull-request numbers or machine paths in the README or the Lean file; `additions.json` is empty and the change touches only the package folder.
- Filed text: 9 sections compared, with the scope, conventions and exclusions paragraphs; departures: none (the Check clauses of C01 are not numbered statements; R01 concerns a form the filed §7 and §8(b) state as the word of gate families, which the README carries).

## Not verifiable

- The printed-journal numbering of Shende et al., Barenco et al. and Kannan: the README cites the arXiv versions it names, which are the texts read.
- The Checks "computed" for 4.3 at n = 4, 5 (orders 16!/2 and 32!/2 by a stabiliser chain), for 5.8 (every map κ on at most four points) and for 6.2 (the compiled words for m = 1, 2, 3) were not rerun; the theorems they illustrate were checked by their routes.
- That ExtractionOfGaussianFlagsPartV uses the sections the Downstream consumers paragraph lists: that roadmap is a filed target on the board without a text yet.

## Source issues

- **Gap** in SPMH03 at Theorem 33, p. 17: the source says its proof uses the three-block form of Theorem 31 for every n > 3; it should treat n = 4 separately, since Theorem 31, p. 16, is stated for n = 3 and n > 4 only; affects the proof.
- **Gap** in SPMH03 at Lemma 20, p. 11: the source says the standard pair costs 8(n − 5) Toffoli gates by Barenco et al., Corollary 7.4, for all n; it should restrict that count to n ≥ 7 and treat n = 4, 5, 6 apart; affects the proof.

## For the human reviewers

- Pip92, cited for 5.1, 5.3 and 5.6, is a departmental technical report (University of British Columbia, 1992), held locally by the operator; the journal venues of SPMH03 and Kan05 were read on their arXiv listings, not on a publisher's page.
- Licence: OAI26lib is cited as Apache License 2.0 (README, References); the filed text says the licence file's copyright placeholder is not filled in. No Lean declaration here shares its name and statement with that library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8c87b61cf2ad45c1b914478e6246938e3c64634c", "job": "RT-ControlledPermutationNetworks~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
