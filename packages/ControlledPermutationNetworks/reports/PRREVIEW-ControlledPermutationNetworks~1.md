# Review of ControlledPermutationNetworks (pull request #8661 at 1ff1d5c)
**Verdict:** accepted

**Summary.** Accepted. Every statement, Check and Lean signature I computed holds. The sampled locators match the texts, and each cited supplier section states what is used. There are two small corrections and one format note, none blocking. The Layer 3 Lean docstrings claim a localisation that their statements do not carry. One sentence of the Summary reverses the direction of supply with BooleanCircuitsAndBitArithmetic. The format note is about the length of the opening overview. Nothing is left for a human to decide beyond final approval.

## C01 — The docstrings of the two Layer 3 theorems say that the word uses only the target, the controls and m − 2 (or one) further bits, but the statements do not say this

As written, an implementer who proves these declarations is not asked for the localisation. A reader of the docstring, however, is told that it is part of the target.

`exists_toffoli_word_controlledNot_of_two_mul_sub_one_le_card` (`Suggested.lean`, lines 89–98) concludes only that every gate of `l` lies in `toffoliGates W` and that `l.prod = controlledNot u C`. When `Fintype.card W = 2m − 1` every gate automatically lies on those bits, but for a larger `W` the statement lets the gates use any bits of `W`. The same holds for `exists_toffoli_word_controlledNot_of_add_two_le_card` (lines 100–109) with its one further bit. README 3.2 and 3.3 name these declarations for the localised form ("on its target, its m controls and m − 2 further bits").

Two repairs would work:
- Add the clause to both statements: there is a set `D` of m − 2 bits (one bit for the second theorem), disjoint from `u` and the controls, such that every gate of `l` satisfies `ActsWithin` on `{u} ∪ C ∪ D`.
- Or say in both docstrings, and in the two README bullets, that the localisation is the case `|W| = 2m − 1` (respectively `k + 2`) of the statement.

## C02 — The Summary says BooleanCircuitsAndBitArithmetic "receives words of gates as circuits", which reads as if that roadmap consumed this one

It is a supplier: 8.2 cites its §§1.1, 1.3 and 1.4, and the merge order places it first. The sentence is in the third paragraph of the Summary (line 14). Would "and the words of gates are read as circuits of BooleanCircuitsAndBitArithmetic (8.2)" do?

## N01 — The opening overview, before `## How to read the build`, runs to about 640 words; the house style allows roughly 500 for a long roadmap. The headline bullets or the closing paragraph could be shortened.

## Questions for the author

- The normalised count n·2^n − 2^n + 1 of 5.5 looks like the switch count of Waksman's permutation network (A. Waksman, *A permutation network*, J. ACM 15, 1968). Is 5.5 that network, and would you want to cite it? I did not check: the paper is behind the publisher's paywall and I found no open copy.

## Verified sound

| statement | instances tried | values: README / computed | result |
|---|---|---|---|
| 1.3 copies, σ♯ | W={1,2,3}, σ=(1 2 3); identity at bit σ(e(i)) | σ♯(e₁)=e₂ / e₁∘σ⁻¹=e₂, x↦x∘σ gives e₃; both sides g(x∘σ∘e)(i) | holds |
| 2.2 controlled toggles | control reading the target; 3-bit Toffoli; toggles of bit 2 on {1,2} | not a permutation; moves 2 of 8; four toggles ≅ 𝔽₂² / same | holds |
| 2.3 conjugation | S={0,1,2}, g(s)=s+1 | applies q(1) at s=0 / (0,x)→(1,x)→(1,q(1)x)→(0,q(1)x) | holds |
| 3.1 doubling | 200 random f,g on six bits, both alternations; f=g=1 | T_(t,f·g) / equal on all 64 strings, 400 words; 2 CNOT + 2 NOT = NOT of t | holds |
| 3.2 ladder | m=3,…,7 on 2m−1 bits | 4,8,12,16,20 gates / same counts, word = C^m-NOT on every state | holds |
| 3.3 one borrowed bit | k=3,…,9, both alternations | 4,10,16,24,32,40,48; k=5: (k₁,k₂)=(3,2) / same, every state | holds |
| 3.3 minimality Checks | k=4 word (AB)²; Toffoli words of length ≤7 on 6 bits; ≤3 on 5 bits | (AB)²=C⁴-NOT, none shorter / equal; 0 hits ≤7, hit at 8; k=3 none ≤3 | holds |
| 4.1 parity (headline) | C^k-NOT signs n=1..5; two-bit sets of 3 bits; I=W on 2 bits | odd iff k=n−1; 67 even / signs +,…,+,−; 72−6+1=67, all +1; swap odd | holds |
| 4.3 generation (headline) | closures n=1,2,3; (gh)² for n≥4; W=∅ | 2, 24, 40320; 3-cycle (0 e₁ e₃) / computed 2, 24, 40320; (gh)²=(0 e₁ e₃); ∅ gives ⊤ | holds |
| 4.4 borrowed bit (headline) | transposition (0000 0001) on 4 bits | odd; extension even / sign −1; extension (00000 00010)(00001 00011), sign +1 | holds |
| 4.5 counting | n=1,…,6 | b=1,4,12,28,55,96; 8.90/20.09/44.70; 3.82/9.03/20.49 / 8.903, 20.089, 44.697; 3.819, 9.029, 20.486 | holds |
| 5.3 depth 2n−1 (headline) | route networks on 2–8 points; 3-point example; n=0 junk | depths 1,3,3,5,5,5,5; switches 1,3,6,9,12,15,20 / same; 2–7 points rearrangeable; 6 perms; 2·0−1=0 | holds |
| 5.4 2n−1 toggles (headline) | n=1,2,3; `toggleBit 3` | rearrangeable, normalised / toggle layers give 24, 40320, also normalised; bits 2,1,0,1,2 | holds |
| 5.5 switch counts (headline) | n=1,…,4 | 1,6,20,56 and 1,5,17,49 / (2n−1)2^(n−1), n2^n−2^n+1 give same; n=3 normalised realises 40320 | holds |
| 5.6 lower bound (headline) | N=2,4,8,16 | 1,5,16,45 / ⌈log₂N!⌉ = 1,5,16,45 | holds |
| 6.1 words | A={a,b}, X empty and nonempty; S one point | no word of length 1; no word of any length / g↦g×id injective; products address-independent | holds |
| 7.1 decoder (M2) | (m,\|K\|)=(1,4),(2,8),(2,4),(3,8),(3,16); m=0 | 8, 256, 64, 4096, 32768 pairs / every pair gives δ_a, same counts; ρ₀≡1 | holds |
| 7.3 tables (headline) | m=0; n=1; \|S\|=1; n=2, m=1; Lean n=0, S=∅ | lengths (2n−1)(m+1)(2m+1)=18 / 18; Beneš on 4 points gives 24; S=∅ trivial | holds |
| 7.4 fixed sequence (headline) | I={1}, ℱ={NOT}, m=1; I=∅ | 6 steps, actions 1 and NOT / (2−1)·2·3=6; NOT descends to ∅ and {1}; length 0 | holds |
| 8.1 sorting networks | 4-wire sorter as switches; Batcher h=2,3,4 | rearrangeable; 5,19,63 vs 5,17,49 / 24 perms; (h²−h+4)2^(h−2)−1 = 5,19,63 | holds |
| 8.2 circuits | exchange of two bits as three CNOTs | bounds 6, route 3, need 0 / k·r=6; three ⊕ gates; outputs as sources | holds |
| Lean 3.2/3.3 (C01) | \|W\|=2m−1 against larger W | docstring: gates on target, controls, m−2 bits / statement: any Toffoli gates of W | weaker for \|W\|>2m−1 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FiniteTwoTransitiveGroups §2.3 | yes, main | yes: last bullet, AGL_d(2) 3-transitive on 2^d points | used for d=n; 2-transitivity for n=2,3 |
| 8.1 | ComparisonSortingAndSelection §4.1 | yes, main | yes: networks, comparators, output, first-Check network | |
| 8.1 | ComparisonSortingAndSelection §4.2 | yes, main | yes: sorting `Bool` gives every linear order | |
| 8.1 | ComparisonSortingAndSelection §4.5 | yes, main | yes: standard, (k²−k+4)·2^(k−2)−1 comparators | |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.1 | yes, head 9cb6560 | yes: circuits, size, depth, outputs as sources; B_r in its Conventions | |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.3 | yes | yes: sizes add, depths add | |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.4 | yes | yes: juxtaposition | |

- Downstream use: 7.3 tables, 9 clauses: A, \|A\| ≤ 2^m → hypothesis; S with 2^(m(m+1)) ∣ \|S\| → hypothesis; X, \|X\| ≤ 2^n, n ≥ 1 → hypothesis; rearrangeable network of depth 2n−1 → 5.2, 5.3; additive factorisation → 5.7; decoder → 7.2, 7.1, Mathlib `GaloisField`, `Lagrange.eq_interpolate`, `Module.Projective.exists_dual_eq_one`; compilation → 6.2; subsequence form → 6.1; scratch moves and controlled permutations → 2.3, Mathlib `Equiv.prodCongr`, `Equiv.prodCongrRight`.
- Downstream use: 7.4 fixed sequence, 6 clauses: I, ℱ, the bound on m → hypotheses; D of m(m+1) bits → hypothesis; descent and g_s → 1.4; extension → 1.1; addresses ℱ × subsets → 7.3; refined form → 6.1. Downstream use: 4.3 generation, 8 clauses: gates → 2.2; parity → 4.1; affine words → 4.2, Mathlib `Matrix.diagonal_transvection_induction_of_det_ne_zero`; C^(n−2)-NOT as a Toffoli word → 3.3; 3-transitivity → FiniteTwoTransitiveGroups §2.3; 3-cycles → Mathlib `Equiv.Perm.closure_three_cycles_eq_alternating`; transpositions → `Equiv.Perm.closure_isSwap`; alternating group → `alternatingGroup`.
- Source locators checked against the text: 34. Bar95: Lemmas 7.2 (with the remark after it) and 7.3, Corollary 7.4, printed pp. 18–20. SPMH03: Lemmas 7, 8, 11, Corollary 13, Lemmas 19–21, Theorems 22, 31, 33, Corollary 34, pp. 7–18. Pip92: §1, Theorems 2.1 and 2.2, §3. Kan05: Section II. OAI26lib at commit 25d68c0: 17 declarations in Bisect, Local, Compile, Sequence, Line and H.
- Library declarations opened at the pins: 31 Mathlib, checked with `#check`, with every file path in the supplier contracts confirmed. 7 Tau Ceti, in `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean` and `ComparisonTree.lean`. Venues read from the arXiv listings of SPMH03, Bar95 and Kan05.
- Cross-roadmap citations resolved: the 7 above, plus GraphConnectivityAndFlows §6.9, BooleanCircuitsAndBitArithmetic §7.1 and its Layers 8–10, and ComparisonSortingAndSelection §4.3. The Downstream consumers section agrees with the filed target ExtractionOfGaussianFlagsPartV on the board. The end-goal roadmaps exist: TateShafarevichFiniteness on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing as open roadmaps.
- Automatic checks, my own run: the gate passes all checks with the supplier-gap check at 0. Dependency check: `depcheck: 121 roadmaps, 551 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e25c69a8b1cb`, with BooleanCircuitsAndBitArithmetic read at #7729, head 9cb6560.
- Elaboration: `lake env lean` gives 12 `sorry` warnings and no errors. The one-tactic probe (`rfl`/`decide`/`infer_instance`/`omega`/`simp`/`trivial`) fails on all 12 theorems. The elaborated signatures match the README statements, with no lost binders; the only gap between the two is C01.
- Filed text: board issue 41520, 9 numbered sections compared, plus the scope, notation and exclusion paragraphs. Departures: none. The citations of BooleanCircuitsAndBitArithmetic follow its renumbered sections (§1(b) → §1.1, §2(a) → §§1.3–1.4, §7(a) → §7.1). FiniteTwoTransitiveGroups §2.3 is an addition beyond the filed text and is verified above.
- Overlap check: read BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVIII, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartV, ComparisonSortingAndSelection and AlgebraicCircuitsAndValiantsClasses. Two objects are shared: comparator networks, owned by ComparisonSortingAndSelection, and Boolean circuits, owned by BooleanCircuitsAndBitArithmetic; this roadmap cites both owners. The searches for Toffoli, CNOT, rearrangeable, Beneš and borrowed bits find no second owner.

Source independence: 18 passages compared with 5 sources (Bar95 3, SPMH03 7, Pip92 3, Kan05 2, OAI26lib 3). Nothing is shared beyond a 7-word run in the one-line statement of Corollary 13 (SPMH03 lines 395–396). Largest share: OAI26lib, 15 of 31 source mentions in the layers. Contents compared with OAI26lib's ten files, which spread over Layers 1, 2, 5, 6 and 7 with no counterpart for Layers 3, 4 and 8, and with SPMH03, whose Lemmas 11, 7, Theorem 33, Corollary 13 and Lemma 8 Layer 4 takes in another order: independent.

Research link: Layer 4 is the generation theorem of Shende, Prasad, Markov and Hayes (2003). Layer 3 is the Toffoli constructions of Barenco et al. (1995). Layer 5 is the Beneš network as in Kannan (2005) and Pippenger (1992). Layers 6–7 state the lookup tables of the OpenAI formal library used in its proofs. Rests on the README and the texts read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the tables and decoders of Layers 6–7, carried by openai/math (`lookup`, `small_menu`, `Mask`). Other headlines: IEEE Trans. CAD 22(6), 2003; Phys. Rev. A 52, 1995; IEEE Trans. Computers 54(5), 2005 (arXiv listings). Field: permutation groups, combinatorics; no author match.

## Not verifiable

- OAI26lib files Gate.lean, Factors.lean, Partition.lean and Rep.lean (cited in 1.1, 1.2, 5.7, 5.8 and 7.4, all outside the sample): not opened.
- Checks not recomputed: the stabiliser-chain orders of 4.3 for n = 4, 5; the rearrangeability on 8 points in 5.3; the maps on at most four points in 5.8; the compiled words of 6.2. I verified the decoder identity (M2) itself, under 7.1.

## Source issues

- **Gap** in Bar95 at Corollary 7.4, p. 20: the source says to split m₁ = ⌈n/2⌉, m₂ = n − m₁ − 1, which at n = 7 gives m₂ = 2, outside Lemma 7.2, and 18 gates; it should be m₁ = m₂ = 3 at n = 7, giving 16 = 8(n − 5); affects the proof.
- **Gap** in SPMH03 at Theorem 33, p. 17: the source says the case n > 3 follows from Theorem 31, which is stated only for n = 3 and n > 4; it should be a separate argument for n = 4, for instance from Theorem 22; affects the proof.
- **Gap** in SPMH03 at Lemma 20, p. 11: the source says the pair κ₀ costs 8(n − 5) Toffoli gates by Bar95 Corollary 7.4, stated only for n ≥ 7; it should be one Toffoli gate for n = 4 and other Toffoli words for n = 5, 6; affects the proof.

## For the human reviewers

- none
