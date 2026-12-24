# Review of ControlledPermutationNetworks (pull request #8661 at 1ff1d5c)
**Verdict:** accepted

**Summary.** Accepted: every statement, Check and Lean signature I recomputed holds, the sampled locators match the texts, and each cited supplier section states what is used. The head is the one the previous review read, so its two small corrections and its format note stand unchanged and are repeated below; none blocks. They are the Layer 3 docstrings, which promise a localisation their statements do not carry, one sentence of the Summary that reverses the direction of supply with BooleanCircuitsAndBitArithmetic, and the length of the opening overview. One question is left for a human: whether the `core = true` key fits a roadmap whose two nearest neighbours leave it out.

## C01 — The docstrings of the two Layer 3 theorems say that the word uses only the target, the controls and m − 2 (or one) further bits, but the statements do not say this

An implementer who proves these declarations is not asked for the localisation, while a reader of the docstring, and of the README bullets that name the declarations, is told that it is part of the target.

`exists_toffoli_word_controlledNot_of_two_mul_sub_one_le_card` (`Suggested.lean`, lines 89–98) concludes only that every gate of `l` lies in `toffoliGates W` and that `l.prod = controlledNot u C`; for `Fintype.card W > 2 * m - 1` the gates may sit on any bits of `W`. The same holds for `exists_toffoli_word_controlledNot_of_add_two_le_card` (lines 100–109). The third bullets of README 3.2 and 3.3 (lines 200 and 217) name these declarations for the form "on its target, its m controls and m − 2 further bits". Nothing is lost mathematically: the case `|W| = 2m − 1` (respectively `k + 2`) of the statement is the localised form, and 1.3 carries it to a larger set.

Either repair would do. Add the clause to both statements: a set `D` of m − 2 bits (one bit in the second theorem), disjoint from `u` and the controls, with every gate of `l` satisfying `ActsWithin` on `{u} ∪ C ∪ D`. Or say in both docstrings and both README bullets that the localisation is the case `|W| = 2m − 1` (respectively `k + 2`) of the statement.

## C02 — The Summary says BooleanCircuitsAndBitArithmetic "receives words of gates as circuits", which reads as if that roadmap consumed this one

It is a supplier: 8.2 cites its §§1.1, 1.3 and 1.4, the supplier contracts list it, and it merges first. The sentence is the last of the third paragraph of the Summary (line 14). Would "and the words of gates are read as circuits of BooleanCircuitsAndBitArithmetic" do?

## N01 — The opening overview, before `## How to read the build`, runs to 641 words; the house style allows about 500 for a long roadmap. The headline bullets or the first paragraph could be shortened.

## Questions for the author

- The normalised count n·2^n − 2^n + 1 of 5.5 looks like the switch count of Waksman's permutation network (A. Waksman, *A permutation network*, J. ACM 15, 1968). Is 5.5 that network, and would you want to cite it? I did not check: the paper is behind the publisher's paywall and I found no open copy.

## Verified sound

| statement | instances tried | values: README / computed | result |
|---|---|---|---|
| 1.1 acting within a set | W={1,2}; I={1}, ∅, W; exchange of bits; I of two bits in three | four fix bit 2, two act within {1} / 4, 2; P_∅=1, P_W=24; exchange within W only; 24=4! | holds |
| 1.2 finite width | toggle of bit 0 by bit 5; x↦x+1; σ exchanging 2j, 2j+1 | in P_{0,5}; not in FW / changes bit 0 only, reads bit 5; (B1) fails at every bit outside finite I | holds |
| 1.3 copies, σ♯ | all 6 σ, 6 injections of two bits into three, 24 g; σ=(1 2 3) | identity holds; σ♯(e₁)=e₂ / 864 cases equal; e₁∘σ⁻¹=e₂, x∘σ would give e₃ | holds |
| 2.1 toggles | Y={0,1} | four toggles = the four permutations keeping y / 4 of 24 keep y, equal to the toggles, all involutions | holds |
| 2.3 conjugation | S={0,1,2}, g(s)=s+1 | applies q(1) at s=0 / (0,x)→(1,x)→(1,q(1)x)→(0,q(1)x) | holds |
| 3.1 doubling | 200 random f, g on six bits, both alternations; by hand | T_(t,f·g) / all 400 words equal; t gains g(b+f)+g·b=f·g | holds |
| 3.2 ladder (headline) | m=3,…,7 on 2m−1 bits; every L_k; L₂ at m=3 | 4,8,12,16,20 gates / same, word = C^m-NOT on all states; L_k claim holds; L₂≠C³-NOT | holds |
| 3.3 one borrowed bit (headline) | k=3,…,9, both alternations; exhaustive searches | 4,10,16,24,32,40,48; minima 8 and 4 / same; 0 of 219,661×3,661² products of ≤7 gates; (AB)²=C⁴-NOT; none ≤3 at k=3 | holds |
| 4.1 parity (headline) | C^k-NOT, n=1..5; two-bit sets of three bits | odd iff k=n−1; 67 even / signs +…+,−; 67 permutations, all even | holds |
| 4.3 generation (headline) | closures n=1,2,3; g, h on four bits | 2, 24, 40320; (gh)²=(0 e₁ e₃) / orders 2, 24, 40320; gh: 0→e₃→e₁→0, square 0→e₁→e₃→0 | holds |
| 4.4 borrowed bit (headline) | transposition (0000 0001) on four bits | odd; extension even / C³-NOT sign −1; extension (00000 00010)(00001 00011) | holds |
| 4.5 counting | n=1,…,6 | b=1,4,12,28,55,96; 8.90, 20.09, 44.70; 3.82, 9.03, 20.49 / 8.903, 20.089, 44.697; 3.819, 9.029, 20.486; b ≤ n³ | holds |
| 5.2 switches, layers | {{1,2},{3,4}}; {1,2},{2,3} | 4 settings; order 6 / 4; 6 | holds |
| 5.3 depth 2n−1 (headline) | route networks on 2–8 points | depths 1,3,3,5,5,5,5; switches 1,3,6,9,12,15,20 / same; 2–7 points realise 2, 6, 24, 120, 720, 5040 | holds |
| 5.4 2n−1 toggles (headline) | n=2, 3, with and without normalisation; `toggleBit` | all permutations / 24 and 40320 from 6, 5, 20, 17 switches; bits n−1,…,0,…,n−1 | holds |
| 5.5 switch counts (headline) | n=1,…,4 | 1,6,20,56 and 1,5,17,49 / (2n−1)2^(n−1), n2^n−2^n+1 give the same; 17 switches realise 40320 | holds |
| 5.6 lower bound (headline) | N=2,4,8,16 | 1,5,16,45 / ⌈log₂N!⌉ = 1,5,16,45 | holds |
| 5.7 additive factorisations | three addresses on four points, L=3; C₄ | φ_i additive, φ(δ_a) product = π_a / all 64 pairs v, w additive, products equal; exponent 2 excludes order 4 | holds |
| 5.8 partitions | all 288 maps κ on 1–4 points, n=2; (1 3)(2 4) | six groups, product = fibre-respecting / abelian, squares 1, respect fibres, product exact; first claim exact; respects, not keeps | holds |
| 6.2 compilation | decoders for m=1,2,3 over 4, 8, 16 elements, Klein four-group on four points | lengths 6, 15, 28; φ(δ_a), scratch restored / 6, 15, 28; every address, state and point | holds |
| 7.1 decoder (M2) | (m,\|K\|)=(1,4),(2,4),(2,8),(3,8),(3,16) | 8, 64, 256, 4096, 32768 pairs / every pair sums to δ_a, same counts | holds |
| 7.3 tables (headline) | m=0; n=1; \|S\|=1; six transpositions on four points | length (2n−1)(m+1)(2m+1); 24 subsequence products / 2n−1; (m+1)(2m+1); no word; 24 | holds |
| 7.4 fixed sequence (headline) | I={1}, ℱ={NOT}, m=1 | 6 steps, \|D\|=2 / (2−1)·2·3=6; 1·2 ≤ 2; constant controls give one action | holds |
| 8.1 sorting networks | five comparators on four wires; h=2,…,6 | 24 permutations; 5,19,63 against 5,17,49 / 24; 5,19,63,191,543 against 5,17,49,129,321 | holds |
| 8.2 circuits | exchange of two bits as three CNOTs | bound 6, route 3, need 0 / 2r=6; three ⊕ gates; outputs as sources | holds |
| Lean 3.2, 3.3 (C01) | \|W\|=2m−1 against larger W | docstring: gates on target, controls, m−2 bits / statement: any Toffoli gates of W | weaker wording only |
| Summary, line 14 (C02) | direction of the edge | "receives" / 8.2 Needs cites its §§1.1, 1.3, 1.4; it is earlier in the merge order | reversed wording |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FiniteTwoTransitiveGroups §2.3 | yes, main | yes: last bullet, AGL_d(2) 3-transitive on 2^d points | used for d=n ≥ 2; that bullet rests on PrimitiveGroupSocles §3.1 |
| 8.1 | ComparisonSortingAndSelection §4.1 | yes, main | yes: networks, comparator as min and max, output, first-Check network | |
| 8.1 | ComparisonSortingAndSelection §4.2 | yes, main | yes: sorting `Bool` gives every linear order | |
| 8.1 | ComparisonSortingAndSelection §4.5 | yes, main | yes: standard, (k²−k+4)·2^(k−2)−1 comparators for k ≥ 2 | |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.1 | yes, open head 9cb6560 | yes: circuits, size, depth, outputs as sources; B_r in its Conventions | |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.3 | yes, open head 9cb6560 | yes: sizes add, depths add at most | |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.4 | yes, open head 9cb6560 | yes: juxtaposition on the same inputs | |

- Downstream use: 7.3 tables, 9 clauses: A, \|A\| ≤ 2^m → hypothesis; S, 2^(m(m+1)) ∣ \|S\| → hypothesis; X, \|X\| ≤ 2^n, n ≥ 1 → hypothesis; rearrangeable network → 5.2, 5.3; additive factorisation → 5.7; decoder → 7.1, 7.2, Mathlib `GaloisField`, `Lagrange.eq_interpolate`, `Module.Projective.exists_dual_eq_one`; compilation → 6.2; subsequence form → 6.1; scratch moves, controlled permutations → 2.3, Mathlib `Equiv.prodCongr`, `Equiv.prodCongrRight`. In Lean: `exists_table_sequence`, elaborates.
- Downstream use: 7.4 fixed sequence, 6 clauses: I, ℱ, m → hypotheses; D of m(m+1) bits → hypothesis; descent and g_s → 1.4; extension → 1.1; addresses ℱ × subsets → 7.3; refined form → 6.1. In Lean: `exists_fixed_sequence`. Downstream use: 4.3 generation, 8 clauses: gates → 2.2; parity → 4.1; affine words → 4.2; C^(n−2)-NOT as a Toffoli word → 3.3; 3-transitivity → FiniteTwoTransitiveGroups §2.3; 3-cycles → Mathlib `Equiv.Perm.closure_three_cycles_eq_alternating`; transpositions → `Equiv.Perm.closure_isSwap`; alternating group → `alternatingGroup`.
- Earlier review: it had no finding; its C01, C02 and N01 are not repaired, the folder being unchanged (0 changed lines), and are carried above.
- Source locators checked against the text: 19 in the four papers, and 26 declarations of OAI26lib. Bar95: Lemmas 7.2 (with the remark after it), 7.3, Corollary 7.4, printed pp. 18–20 (lines 698–791). SPMH03: Lemmas 7, 8, 11, 19, 20, 21, Corollary 13, Theorems 22, 31, 33, Corollary 34, pp. 7–18. Pip92: §1, Theorems 2.1, 2.2, pp. 1–3. Kan05: Section II. OAI26lib at commit 25d68c0: Gate, Local, Bisect, Factors, Partition, Sequence, Compile.
- Library declarations opened at the pins: 28 Mathlib names of the supplier contracts, each found in the file the contract gives; 7 Tau Ceti names in `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean` and `ComparisonTree.lean`. No declaration on Toffoli gates or rearrangeable networks in either library.
- Cross-roadmap citations resolved: the 7 above, plus GraphConnectivityAndFlows §6.9, ComparisonSortingAndSelection §4.3, BooleanCircuitsAndBitArithmetic §7.1 and its Layers 8–10. The consumers ExtractionOfGaussianFlagsPartV and PartVI are packages on the board; TateShafarevichFiniteness is on main, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmaps.
- Automatic checks, my own run: dependency check `depcheck: 123 roadmaps, 561 edges, 0 problem(s)`; section check `sections: 0 finding(s)`, BooleanCircuitsAndBitArithmetic read at its open head 9cb6560; no change outside the folder.
- Elaboration: `lake env lean` gives 12 `sorry` warnings and no error. The one-tactic probe (`rfl`, `simp`, `decide`, `omega`, `trivial`, `infer_instance`, `simp_all`) closes none of the 12 theorems. The 24 elaborated signatures match the README statements, with no lost binder; the only gap is C01.
- Filed text: board issue 41520, 9 sections compared, with the scope, notation and exclusion paragraphs; departures: none. The four filed layers are eight here, §6 placed before §3 because 4.3 uses 3.3. The citations of BooleanCircuitsAndBitArithmetic follow its sections as numbered now (§1(b) → §1.1, §2(a) → §§1.3–1.4, §7(a) → §7.1). Beyond the filed text and verified above: a complete route for 4.3 beside the outline of the source's proof, FiniteTwoTransitiveGroups §2.3, 7.1 for any field of characteristic 2, the refined forms of 6.1 and 7.4.
- Overlap check: read BooleanCircuitsAndBitArithmetic, ComparisonSortingAndSelection and QuantumCircuitsAndFaultTolerance (found by searching for Toffoli gates); searched the open roadmaps and main for Toffoli, CNOT, rearrangeable, Beneš and borrowed bits. Shared: comparator networks, owner ComparisonSortingAndSelection; Boolean circuits, owner BooleanCircuitsAndBitArithmetic; both cited. QuantumCircuitsAndFaultTolerance names a generalised Toffoli gate among unitary gates, which this roadmap excludes. Not read again this round: the four ArithmeticTensorProductFormula and NoPatchRuleByDiagonalization Parts and AlgebraicCircuitsAndValiantsClasses.

Source independence: 23 passages compared with 5 sources (Bar95 4, SPMH03 8, Pip92 3, Kan05 2, OAI26lib 6); nothing shared beyond an 8-word run in the one-line statement of Corollary 13 (SPMH03 lines 395–396). Largest share OAI26lib, 15 of 38 source citations in the layers; contents compared with OAI26lib's ten files, which spread over Layers 1, 2, 5, 6 and 7 with no counterpart for Layers 3, 4 and 8, and with SPMH03, whose Lemmas 11, 7, Theorem 33, Corollary 13 and Lemma 8 Layer 4 takes in another order: independent.

Research link: Layer 4 is the generation theorem of Shende, Prasad, Markov and Hayes (2003); Layer 3 the Toffoli constructions of Barenco et al. (1995); Layer 5 the Beneš network as in Kannan (2005) and Pippenger (1992); Layers 6–7 state the lookup tables the OpenAI formal library uses in its proofs. Rests on the README and the texts read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the tables and decoders of Layers 6–7, carried by openai/math (`lookup`, `small_menu`, `Mask`). Other headlines: IEEE Trans. CAD 22(6), 2003; Phys. Rev. A 52, 1995; IEEE Trans. Computers 54(5), 2005 (arXiv listings). Field: permutation groups, combinatorics; no author match.

## Not verifiable

- OAI26lib files Line.lean, H.lean and Rep.lean (cited in 7.1–7.4, outside the sample): not opened this round.
- The stabiliser-chain orders 16!/2 and 32!/2 of the first Check of 4.3: not recomputed; the theorem's route was checked instead.
- The journal versions of SPMH03, Bar95 and Kan05: not compared with the arXiv copies the README cites by number.

## Source issues

- **Gap** in Bar95 at Corollary 7.4, p. 20: the source says to split m₁ = ⌈n/2⌉, m₂ = n − m₁ − 1, which at n = 7 gives m₂ = 2 and 18 Toffoli gates; it should be m₁ = m₂ = 3 at n = 7, giving 16 = 8(n − 5); affects the proof.
- **Gap** in SPMH03 at Theorem 33, p. 17: the source says the case n > 3 follows from Theorem 31, which is stated only for n = 3 and n > 4; it should be a separate argument for n = 4, for instance from Theorem 22; affects the proof.
- **Gap** in SPMH03 at Lemma 20, p. 11: the source says the pair κ₀ costs 8(n − 5) Toffoli gates by Bar95 Corollary 7.4, stated only for n ≥ 7; it should be one Toffoli gate for n = 4 and other Toffoli words for n = 5, 6; affects the proof.

## For the human reviewers

- `metadata.toml` has `core = true` under `math.CO`. ComparisonSortingAndSelection (main) and BooleanCircuitsAndBitArithmetic (open) are `math.CO` without the key. Whether gate words and switching networks are combinatorics or theoretical computer science decides it.
