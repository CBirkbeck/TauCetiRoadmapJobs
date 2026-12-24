<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44765#issuecomment-8041014380 -->
Red team round 1 pass b (claude) of 8c87b61

Verdict: accepted

**Source independence:** 14 passages compared with 5 sources, none shared; largest share OAI26lib, about 27 of 57 locators; contents compared with OAI26lib (the files of its Lookup folder) and with the section list of SPMH03: independent

**Research link:** Layer 4 states the generation theorem of Shende, Prasad, Markov and Hayes (2003) and Layer 3 the borrowed-bit constructions of Barenco et al. (1995); Layer 5 is the Beneš network as in Kannan (2005) and Pippenger (1992); Layers 6–7 are the lookup tables of the OpenAI formal library; README sources and the texts read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the tables of Layers 6–7, carried only by openai/math (Lookup). Field: combinatorics and group theory of permutations. Generation, borrowed bits and networks: IEEE Trans. CAD 22(6) 2003, Phys. Rev. A 52 1995, IEEE Trans. Computers 54(5) 2005, venues as the arXiv listings give them.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Two small corrections and two format notes, none blocking. Every
statement of the README and every declaration of `Suggested.lean` was read; the degenerate cases were
computed by hand and the gate counts, switch counts and bounds recomputed by machine (tables below).
All supplier sections, pinned declarations and source locators that could be opened were opened and
hold, with one wrong file pointer (C01).

## C01 — The supplier contract places `Submonoid.exists_list_of_mem_closure` in a file that does not contain it

An implementer who opens the file named in the Mathlib contracts ("From Mathlib", the bullet that
begins with `Function.update`, README line 665) does not find the lemma that turns membership of
`Submonoid.closure` into a word, which 4.4 relies on to read the Lean statement
`mem_closure_gates_of_actsWithin_compl_singleton` as "is a word in the gates". At the pin,
`Mathlib/Algebra/Group/Submonoid/Basic.lean` declares `Submonoid.closure` but not
`exists_list_of_mem_closure`; the lemma is `Submonoid.exists_list_of_mem_closure` in
`Mathlib/Algebra/Group/Submonoid/Membership.lean`. The smallest change: name
`Mathlib/Algebra/Group/Submonoid/Membership.lean` for `Submonoid.exists_list_of_mem_closure` and keep
`Basic.lean` for `Submonoid.closure`.

## C02 — The remark in 7.1 that interpolation along a line "is the device of local decoding of Reed–Muller codes" is a statement about the literature with no source

The filed text (§8, board issue 41520) does not make this statement, and the README gives no locator
for it, so a reader cannot tell which result of coding theory is meant or check the attribution; no
roadmap on main or among the open ones states local decoding of Reed–Muller codes (searched by
object). The remark is correct as general knowledge and touches no stated result. The smallest
change: add a locator to a text that states it, or reword the clause so that it attributes nothing
(for example "the interpolation along a line is written here").

## N01 — Four Checks use a section their `*Needs:*` line does not list, without the mark "used by the Check only"

The Check of 6.2 uses the decoders of 7.2 (which needs 6.2 through 7.1, so it cannot be listed); the
Check of 1.2 uses σ♯ of 1.3; the Check of 5.6 compares with 5.5; the Check of 8.2 uses the three-CNOT
word of 5.1. Would add "(used by the Check only)" beside each, so that a reader does not take them
for build dependencies.

## N02 — The Check of 7.1 for m = 0 writes ρ_0, while 6.2 indexes a decoder's maps ρ_1, …, ρ_r

The route of 7.1 indexes nodes t_0, …, t_m and maps ρ_i with the same i; 6.2 defines ρ_1, …, ρ_r.
Would say once in 7.1 that the m + 1 maps are indexed by the nodes 0, …, m.

## Questions for the author

- 5.5 gives the count N·log N − N + 1 as "Written here". The count is commonly attributed to
  Waksman (1968); Kannan's introduction cites Waksman only for the depth 2 log N − 1 (Kan05 line 44).
  I did not open Waksman's paper, so this is a question, not a required change: is a locator for the
  count wanted?

## The pass: declarations of `Suggested.lean`

Context: no `variable` or `include` block; every binder is in the declaration's own signature. The
elaborated signatures the worker produced were compared with the README statements one by one; none
lost a binder. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder.

| declaration | README | instances tried, values on each side | result | change |
|---|---|---|---|---|
| `Bits` | Conventions | `W → ZMod 2`; W empty gives one string | matches | none |
| `ActsWithin` | 1.1 | I = ∅: (B1) forces f = id, so P_∅ = {1}; I = univ: both clauses empty, every map; W = {1,2}, toggle x ↦ x + x(2)e_1 with I = {1}: (B1) holds, (B2) fails at 00, 01 | matches (B1), (B2) | none |
| `controlledToggle` | 2.2 | body real; control typed on `{v // v ≠ u}`, so the wrong model x ↦ x + x(u)e_u (not injective: 0·, 1· both go to 0 at u) is not expressible | matches | none |
| `controlledNot` | 2.2 | C = ∅: empty product 1, the NOT; card 1, 2: CNOT, Toffoli | matches | none |
| `gates`, `toffoliGates` | 2.2 | card ≤ 2 and card = 2; n = 1: 1 gate; n = 2: 4; n = 3: 12 | matches | none |
| `exists_toffoli_word_controlledNot_of_card_eq_two_mul_sub_one` | 3.2, third bullet | m = 3, 4, 5, 6 on 5, 7, 9, 11 bits: ladder word of 4, 8, 12, 16 gates equals the C^m-NOT on all states (machine); `2 * m - 1`, `m - 2` not truncated for m ≥ 3 | true | none |
| `exists_toffoli_word_controlledNot_of_card_eq_add_two` | 3.3, third bullet | k = 5, 6, 7, 8: 16, 24, 32, 40 gates, both alternations, all states (machine); k = 3, 4 give 4, 10 ≠ 0, 8, and `hk : 5 ≤ k` excludes them | true | none |
| `sign_eq_one_of_actsWithin` | 4.1 | W = {1,2}, I = univ: bit exchange is a transposition, excluded by `hI`; W empty: `I ≠ univ` unsatisfiable; n = 1, I = ∅: g = 1 | true | none |
| `closure_gates_eq_top` | 4.3 | n = 1: NOT generates Sym of 2 points; n = 2: affine group of order 4·6 = 24 = 4!; n = 3: Toffoli is a transposition, affine group 2-transitive; n = 0 excluded by `h1` (no gates, group trivial, statement would still hold) | true | none |
| `closure_gates_eq_alternatingGroup` | 4.3 | n = 4: every gate acts within ≤ 3 < 4 bits, even; gh = (0 e_3 e_1)(e_2, e_1+e_2)(e_4, e_3+e_4) recomputed, (gh)² = (0 e_1 e_3) | true | none |
| `mem_closure_gates_of_actsWithin_compl_singleton` | 4.4 | card 2: all 24 permutations are words; card 5: extension of the transposition 0000 ↔ 0001 is (00000 00010)(00001 00011), even; `Submonoid.closure` suffices since gates are involutions | true | none |
| `IsLayer`, `settings`, `Realises`, `Rearrangeable`, `numSwitches` | 5.2 | {{1,2},{3,4}}: 4 settings; {{1,2},{2,3}} fails `PairwiseDisjoint`, its closure has order 6; `Rearrangeable` carries `IsLayer`, without which 5.6 would fail | match | none |
| `exists_rearrangeable_length_eq` | 5.3 | X empty or one point, n = 1: one empty layer; sizes 2..8 at least n: depths 1,3,3,5,5,5,5 and 1,3,6,9,12,15,20 switches recomputed by hand from the recursion | true | none |
| `toggleBit` | 5.4 | n = 2: i = 0,1,2 ↦ 1,0,1; n = 3: 2,1,0,1,2; n = 1: 0; n = 0: `Fin 0` | matches n,…,2,1,2,…,n | none |
| `exists_eq_prod_controlledToggle` | 5.4 | n = 1: identity or NOT with constant control; n = 2: 6 switches realise all 24 (machine); `List.ofFn` product has index 0 leftmost, acting last | true | none |
| `exists_rearrangeable_numSwitches_eq` | 5.5 | n = 1: 2 − 2 + 1 = 1; n = 2: 5 switches, 32 settings, 24 permutations (machine); n = 3: 17 switches realise 40,320 (machine); `n * 2 ^ n - 2 ^ n + 1` not truncated | true | none |
| `clog_factorial_le_numSwitches` | 5.6 | X empty: clog 1 = 0; N = 2, 4, 8, 16: 1, 5, 16, 45 | true | none |
| `exists_table_sequence` | 7.3 | m = 0: |A| ≤ 1, length 2n − 1; S empty: 0 divisible, `Perm (S × X)` trivial; n = 1: length (m+1)(2m+1) | true; network and sequence chosen after π, as in the README | none |
| `exists_fixed_sequence` | 7.4 | I one bit, ℱ = {NOT}, m = 1: 2 ≤ 2, |D| = 2, length 6; ℱ empty: vacuous; equivalence with the descent form checked in both directions through 1.4 | true | none |

Headline theorems of the README (Summary): parity; generation for n ≤ 3 and n ≥ 4; one borrowed bit;
networks of depth 2n − 1; 2n − 1 controlled toggles; the count N log N − N + 1; the lower bound; the
ladder with m − 2 borrowed bits; one borrowed bit with 8(k − 3) gates; tables. All twelve are stated
in `Suggested.lean`; none is forced through a stand-in. One-tactic probe: no declaration follows
from the definitions or from one library lemma (4.4 needs 4.1 and 4.3; 7.4 needs 7.3 and 1.4; 5.6
needs the order 2^|Λ| of a setting group). No padding found.

## The pass: README targets

| statement | instances tried, values computed | result | change |
|---|---|---|---|
| Conventions, product witness | g∘h: 00 ↦ 00 ↦ 10; h∘g: 00 ↦ 10 ↦ 11 | holds | none |
| 1.1 | Check 2: four permutations fix bit 2, two act within {1}; inverse argument reread | holds | none |
| 1.2 | W infinite: x ↦ x + 1 fails (B1) off every finite I; pairwise swap σ♯ sends e_(2j) to e_(2j+1) | holds | none |
| 1.3 | σ = (1 2 3): σ♯(e_1) = e_2, x∘σ gives e_3; conjugation identity evaluated at σ(e(i)) and off σ(e(I)) | holds | none |
| 1.4 | toggle x ↦ x + x(2)e_1: descends to {2}, not to {1} (00, 01 ↦ 00, 11); surjective-hence-injective step uses s finite | holds | none |
| 2.1, 2.2, 2.3 | Y = {0,1}: 4 toggles; W = {1,2}: 4 toggles of bit 2; g(s) = s + 1 mod 3: conjugate applies q(1) on {0} × X | hold | none |
| 3.1 | both alternations by hand: t gains g(b+f) + gb = fg; f = g = 1 | holds | none |
| 3.2 | m = 3..6 machine; L_2 alone leaves v_1v_2 on c_1 | holds | none |
| 3.3 | k = 3..8: 4, 10, 16, 24, 32, 40; k_2 + 1 ≥ k_1 − 2 and k_1 ≥ k_2 − 1 for all k ≥ 3; (AB)² of 8 gates is the C⁴-NOT on 64 strings (machine and by hand: B adds v_3v_4 to t and v_2v_3v_4 to b) | holds | none |
| 4.1 | sign(ḡ)^(2^|J|) with |J| ≥ 1; 3·24 − 3·2 + 1 = 67; pairwise intersections are P_{common bit} of order 2 | holds | none |
| 4.2 | n = 1: no CNOT, GL_1(𝔽₂) trivial; n = 2: 24; Toffoli fixes 6 of 8, not a power of 2 | holds | none |
| 4.3 | as above; n = 5: k = 3, one borrowed bit, 4 gates; source's Theorem 31 read: n = 3 and n > 4 | holds | none |
| 4.4, 4.5 | b = 28, 55, 96; bounds 8.90, 20.09, 44.70 and 3.82, 9.03, 20.49 (machine); b ≤ n² + n²(n−1) = n³ | hold | none |
| 5.1 | Y = 𝔽₂, p(y,b) = (b,y), l = r = id: c(y,0) = (y,0), c(y,1) = (y+1,1); fixed point forces l(y_0) = r(y_0) | holds | none |
| 5.2–5.6 | as in the Lean table; Σ_(j=2..n) 2^(n−j) = 2^(n−1) − 1; counts 1, 6, 20, 56 and 1, 5, 17, 49 | hold | none |
| 5.7 | cyclic group of order 4: no homomorphism from 𝔽₂^A onto an element of order 4; L = 0 for |X| ≤ 1 | holds | none |
| 5.8 | fibres {1,2}, {3,4}: (1 3)(2 4) = M(ρ); a fibre-respecting bijection maps each fibre onto a fibre, so ω is kept | holds | none |
| 6.1, 6.2 | A = {a}, S a point: (0,1)-decoder; r ≥ 1 when A, S nonempty; lengths 6, 15, 28 | hold | none |
| 7.1, 7.2 | m = 0, K = 𝔽₂: ρ constant 1, |A| ≤ 1; pairs 4·2, 64·4, 4096·8 = 8, 256, 32,768 and 16·4, 512·8 = 64, 4,096; |K| = 4 has 3 nonzero nodes < 4 for m = 3; 2^(m+1) ≥ m + 2 | hold | none |
| 7.3, 7.4 | as in the Lean table; 2(2n − 1) groups in the fibre-respecting case | hold | none |
| 8.1 | comparator with i > j or i = j still returns x or x∘(i j); x = π⁻¹ sorted to id gives ρ = π; counts 5, 19, 63 against 5, 17, 49 and 5, 16, 45 | holds | none |
| 8.2 | one step: ≤ k gates of depth 1; Toffoli: ∧ then ⊕, 2 gates; swap: 3 CNOTs, bound 6 | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | FiniteTwoTransitiveGroups §2.3 | yes, on main | yes | last bullet: AGL_d(2) is 3-transitive on 2^d points; 4.3 treats n = 1 apart |
| 8.1 | ComparisonSortingAndSelection §4.1 | yes, on main | yes | comparator networks, output; first Check network (0,1),(2,3),(0,2),(1,3),(1,2) |
| 8.1 | ComparisonSortingAndSelection §4.2 | yes, on main | yes | `sorts_of_sorts_bool` |
| 8.1 | ComparisonSortingAndSelection §4.5 | yes, on main | yes | standard network on 2^k wires with (k² − k + 4)·2^(k−2) − 1 comparators for k ≥ 2 |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.1 | yes, at its open head | yes | circuits over a basis, size, depth; B_r in its Conventions |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.3 | yes, at its open head | yes | composition: sizes add, depth at most the sum |
| 8.2 | BooleanCircuitsAndBitArithmetic §1.4 | yes, at its open head | yes | juxtaposition on the same inputs: sizes add, depth the maximum |

Named outside `*Needs:*` and checked as well: ComparisonSortingAndSelection §4.3 (the bound
⌈log₂ n!⌉, on main), GraphConnectivityAndFlows §6.9 (k-regular bipartite multigraphs, on main),
BooleanCircuitsAndBitArithmetic §7.1 and its Layers 8–10 (at its open head).

Dependency check:

    depcheck: 116 roadmaps, 524 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (pull request 7729 at 9cb6560)
    sections: 0 finding(s) against 574fe30fb319 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 24 of 24 (12 theorems, 12 definitions), each against its elaborated signature.
- Targets read: all sections 1.1–8.2 (31), with the Summary, Conventions, every Examples and
  Dependencies paragraph, Scope and the supplier contracts.
- Checks tested: 45 recomputed (by hand, and by machine for 3.2, 3.3, 4.5, 5.4, 5.5, 5.6, 8.1); none
  false, none vacuous. Not recomputed: the group orders 16!/2 and 32!/2 of 4.3 and the exhaustive
  run of 5.3 over all permutations of up to 8 points, which the proved statements imply.
- Pinned declarations: 34 Mathlib and 6 Tau Ceti names opened at the pins; all exist with the stated
  hypotheses, in the files named, except the file of one (C01).
- Sibling citations checked: 7 in `*Needs:*` lines and 4 elsewhere, all found and stating what is used.
- Locators verified: 11 of Shende et al. (Lemmas 7, 8, 11, 19, 20, 21, Corollary 13, Theorems 22,
  31, 33, Corollary 34, with printed pages 7–18), 4 of Barenco et al. (Lemma 7.2 and the remark
  after its proof, Lemma 7.3, Corollary 7.4, printed pages 18–20), 4 of Pippenger (Section 1,
  Theorems 2.1 and 2.2, Section 3, printed pages 1–3), 1 of Kannan (Section II), and 27 declaration
  names of the formal library in its ten cited files, read at commit 25d68c0.
- Ownership: no roadmap on main, no open roadmap and no board package states rearrangeable networks
  of switches, Toffoli generation or borrowed bits (searched by object); the pinned Mathlib and Tau
  Ceti have neither. Ownership against open pull requests was checked on the 100 heads supplied.
- Supplier additions: none made, none needed; no gap in the text.
- Filed text: 9 sections compared (with the scope, relation, ownership and conventions paragraphs); departures: none

## Not verifiable

- The journal versions of Shende et al., Barenco et al. and Kannan: only the arXiv copies were read;
  their journal references are those of the arXiv listings.
- The description of the form of `small_menu` and `scripts` (7.4) beyond the declarations' names and
  hypotheses: the bodies were not traced.
- The two computed Checks named above as not recomputed.

## Source issues

- **Gap** in Bar95 at Corollary 7.4, printed page 20: the source says the count 8(n − 5) follows from Lemma 7.2 applied with m1 = ⌈n/2⌉ and m2 = n − m1 − 1; it should be noted that for n = 7 this gives m2 = 2, outside Lemma 7.2, and 18 gates, while another split gives 16; affects the proof.
- **Gap** in SPMH03 at Theorem 33, printed page 17: the source says that for n > 3 a zero-fixing permutation is T|C|T-constructible exactly when even, citing Theorem 31; it should be said that Theorem 31 covers only n = 3 and n > 4, so n = 4 needs its own argument; affects the proof.
- **Gap** in SPMH03 at Lemma 20, printed page 11: the source says the pair of transpositions is T-constructible by the count of Barenco et al., Corollary 7.4; it should be noted that this corollary assumes n ≥ 7, so n = 4, 5, 6 need separate words; affects the proof.

Source independence: 14 passages compared with 5 sources, none shared; largest share OAI26lib, about 27 of 57 locators; contents compared with OAI26lib (the files of its Lookup folder) and with the section list of SPMH03: independent
Research link: Layer 4 states the generation theorem of Shende, Prasad, Markov and Hayes (2003) and Layer 3 the borrowed-bit constructions of Barenco et al. (1995); Layer 5 is the Beneš network as in Kannan (2005) and Pippenger (1992); Layers 6–7 are the lookup tables of the OpenAI formal library; README sources and the texts read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for the tables of Layers 6–7, carried only by openai/math (Lookup). Field: combinatorics and group theory of permutations. Generation, borrowed bits and networks: IEEE Trans. CAD 22(6) 2003, Phys. Rev. A 52 1995, IEEE Trans. Computers 54(5) 2005, venues as the arXiv listings give them.

## For the human reviewers

- Licence: the formal library openai/math is cited by file and declaration only; its licence file is Apache 2.0 with the copyright line not filled in (as the filed text records). No Lean line is copied; `Bits` is the one shared name, with a different body.
- Licence: Pippenger's Technical Report 92-14 was read from a copy the operator holds (`sources.toml`, Pip92); it is an unrefereed report, cited for comparison in 5.1–5.3 and 5.6.
- Scope: the venues of Shende et al., Barenco et al. and Kannan were read from the arXiv listings, not from the publishers' pages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8c87b61cf2ad45c1b914478e6246938e3c64634c", "job": "RT-ControlledPermutationNetworks~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
