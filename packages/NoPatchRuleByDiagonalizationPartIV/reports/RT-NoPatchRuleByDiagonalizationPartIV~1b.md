<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42655#issuecomment-7951439339 -->
Red team round 1 pass b (claude) of 0c389ab

Verdict: needs_changes

**Source independence:** 14 passages compared with 1 source (the docstrings and statements of D/DSLLogic, DSLArithmetic, SoupCalculus, DSLGrid, DSLLift, BoundCore and Scale against 1.3, 1.6, 1.7, 2.4, 3.2, 3.4, 4.3, 4.5, 6.4, 7.1, 7.2, 7.3, 7.4 and 8.1), none shared beyond one four-word phrase ("a fast weighted enumeration", OAI26lib D/DSLGrid.lean line 349 of its text); largest share OAI26lib, 37 of 37 section locators; contents compared with OAI26lib (a set of files, no table of contents): independent, the layers cut across the files (D/DSL.lean feeds Layers 1–3, D/DSLRealize.lean Layers 5 and 6, D/DSLLift.lean opens with what is 7.4 here) and the order inside Layers 1 and 3 is the one the needs lines 1.3 → 1.4 → 1.7 → 1.8 and 3.1 → 3.2 → 3.3 → 3.4 → 3.5 force. D/DSLRealize.lean and D/Bound.lean were not read (below).

**Research link:** the README's Summary places the roadmap in the diagonal argument against the patch rule of the OpenAI Math Release formal library (OpenAI, 2026), whose stated end goals, given named inputs, concern divisor classes on surfaces over finite fields and rank and Ш of abelian varieties over function fields; this rests on the README and on OAI26lib alone, and no refereed article is named.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met by it, every headline being a declaration of github.com/openai/math at commit 25d68c0 (Codec.Fast.slab, JointPairs.lift, JointPairs.realize, BoundCore.lt_of_dom read; Makes.realize not readable). Field: mathematics (Boolean circuits, combinatorics of maps); passes on its own.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Grids as panels (6.5) and the area identities 6.5(a) are stated a second time by NoPatchRuleByDiagonalizationPartII §§5.2 and 1.1 at its open head, which names this roadmap as the consumer of its 5.2, so the object has two owners and three sentences here say of that roadmap what is no longer so

   An implementer who reads both texts finds the same theorem planned twice, each roadmap saying it is the owner: 6.5 here says that the statement "belongs with the disc theory of port maps of NoPatchRuleByDiagonalizationPartII, whose plan includes it; that part comes after this one in the order of the roadmaps, so the statement is made here, and that part is to cite it" (README line 631; repeated in Downstream consumers, line 791, and in Scope and ownership, line 803). That was written when NoPatchRuleByDiagonalizationPartII had no text. It is now an open pull request that adds its folder (pull request 7944, head 43e69c7), and at that head:

   - its §5.2 "Grids are panels" defines the same grid G(n, m), with the same ports, partners, stubs and terminals (0, j), j < b ≤ m + 1, and proves the same three clauses (connected; a disk along ((0, 0), 0), …, ((0, b − 1), 0); a panel with b terminals), with the same locator (D/DSLGrid.lean: turn, grid, connected, cell_glue, row_sweep, area_prefix, start, disk, terminal, terminal_iff, panel) and the same row-sweep route; its `Suggested.lean` states it as `grid_isPanel`;
   - its §1.1(a) and (c) are the three identities of 6.5(a) (concatenation, reversal, negation), with the same locator in D/DiskBasic.lean;
   - its Downstream consumers say "NoPatchRuleByDiagonalizationPartIV the grids (5.2)", and none of its supplier sections names this roadmap.

   So that roadmap does not cite 6.5 and is not written to; it owns the statement, as the filed text of this roadmap also has it (filed text of board issue 40748, "Owned elsewhere: … Part II §7 (grids are panels)" and §6(c), "a panel by Part II §7"). The carrying of that filed citation as 6.5 of this roadmap was right while the cited text did not exist; the text now exists under the id 5.2, and the filed citation can follow it there.

   The smallest repair is in this package, and I tested it: with the needs line of 6.3 reading `*Needs:* 6.1; NoPatchRuleByDiagonalizationPartII §5.2; NoPatchRuleByDiagonalization §§3.2 and 3.4; Mathlib …`, the dependency check reports `moved: NoPatchRuleByDiagonalizationPartIV moved in the merge order from #548 to #550, right after its last supplier NoPatchRuleByDiagonalizationPartII` and `0 problem(s)`: no UPWARD and no CYCLE line, since NoPatchRuleByDiagonalizationPartII takes nothing from this roadmap. Concretely: keep the id 6.5 (later parts and the record of the planned statement refer to it) but let it carry the citation instead of the statement, "the grid G(n, m) with its terminals is a panel with b terminals: NoPatchRuleByDiagonalizationPartII §5.2, whose area identities are its §1.1", with `*Needs:* NoPatchRuleByDiagonalizationPartII §§1.1 and 5.2`; its two Checks may stay as Checks on the cited statement. Then correct the three sentences (6.5, Downstream consumers, Scope and ownership) to say that NoPatchRuleByDiagonalizationPartII states grids as panels and this roadmap cites it, add the supplier under `## Exact supplier contracts` (§5.2: G(n, m) with terminals (0, j), j < b ≤ m + 1, is connected, a disk along its first b top stubs and a panel with b terminals; §1.1: not needed once the proof of 6.5 is not written here), and move "6.5" out of the list of what `Suggested.lean` does not state.

   If the maintainers prefer this roadmap to remain the owner (it is the earlier of the two in the merge order as it stands), nothing in the statement of 6.5 needs to change, but then the three sentences must still stop saying that the other roadmap "is to cite it" as if that were its plan: at its head it states the theorem itself, and the duplication is repaired there, by a citation of 6.5 and of 6.5(a) from its §§5.2 and 1.1. Either way one of the two texts must change before both merge; the change here is the one that agrees with both filed texts and touches no open pull request.

**Summary.** One finding (R01, P2): grids as panels and the identities of the area form now have two owners, this roadmap's 6.5 and sections 5.2 and 1.1 of NoPatchRuleByDiagonalizationPartII, which has become an open pull request since the package was written; three sentences of the README describe that roadmap as it no longer is. One format note. Every other statement, cost, Check and Lean signature I tested holds; the values are in the tables below.

## N01 — The restated definition of a panel has another form than the same restatement in NoPatchRuleByDiagonalizationPartII

`PortMap.IsPanel` here asks for one map r with `terminal v = some i ↔ v = r i`, a stub at each `(r i, 0)` and a disk along `List.ofFn fun i => (r i, 0)` (`Suggested.lean`, the definition before `LocalRule`); the open head of NoPatchRuleByDiagonalizationPartII restates the same definition of NoPatchRuleByDiagonalization §2.1 as `∀ i, ∃! v, terminal v = some i`, a stub at every vertex with a terminal, and a disk along every such r. The two are equivalent (the map r is determined by `terminal`), so nothing is wrong; one form in both files would let a reader match them at sight.

## Verified sound

**Counts.** Declarations read: 38 of 38 in `Suggested.lean` (6 theorems, 32 definitions, structures and their fields' carriers), each against its elaborated type and its README sentence. Targets read: 37 sections of the README, every line. Locators verified: 318 of the 338 declaration names the README cites in OAI26lib were found in the file named (the other 20 are in a file that could not be read, below) (D/DSL, DSLLogic, DSLArithmetic, SoupFast, SoupCalculus, DSLGrid, DiskBasic, DSLLift, BoundCore, Scale, read at commit 25d68c0); for D/DSLLogic and D/DSLArithmetic every cost in the README's Layers 1–3 was compared with the statement of the declaration and agrees (for instance `Low.mul` at k+l+3·n·n, `Digits.natAbs` at k+(n+2)(k+3)+k+1, `Codec.fast_signed` at 7n+37, `Codec.Fast.range_embedFin` at (clog 2 m + 3)·3 + k + 1, `Bit.cover` at card I·(k+l+2), `Codec.Easy.eq` at len·(k+l+2)); likewise `Codec.Emits.neg` at (k+2)(k+3), `evalCost` and `zeroCost` (4.5), `Codec.Fast.test_image_exists` at len c·q′ + (k + s + len d·(p+2) + 2) (7.4), `JointPairs.lift` and `JointPairs.realize` (7.2, 7.3), `LoomGrid.small` at ((n+1)(m+1), w+1) (6.3), `Codec.Fast.slab` at ((b+k+6)^4, w+10) with m = (2+b+1)(k+1) (6.4), `BoundCore.dom` and `BoundCore.lt_of_dom` (8.1). The filed statuses ("proved in the collection's Lean development at these locators") are borne out wherever the file could be read. Checks tested: 31 recomputed or re-derived (table). Sibling citations checked: 24 (table).

**Restated definitions.** `Derivable`, `IntDerivable`, `Presentation`, `Presentation.bitSet`, `Presentation.Fast`, `PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, `PortMap.IsDisk`, `LocalRule`, `LocalRule.Small` and `Scale` (with `B`, `N`) agree token for token with the declarations of the same names in the `Suggested.lean` of NoPatchRuleByDiagonalization at its open head, in another namespace, so no fully qualified name is declared twice. `PortMap.IsPanel`, `Slab`, `Slab.value` and `Slab.Within` are not declared there; they agree with the prose of NoPatchRuleByDiagonalization §§2.1 and 3.4 (a matched choice of states asks, at a stub, a message equal to its own swap, as §3.2 there says; smallness bounds states and both numbers of a message by 2^w and weights by 1). The elaborated types keep `[Fintype V]` on `IsDisk` and `IsPanel`; no declaration lost a binder.

**Headline theorems and padding.** Headlines of the README: 5.2, 6.4, 7.2, 7.3, 8.1(a), 8.1(b); all six are stated, none through a stand-in, and the module docstring says so. No declaration is padding: the 32 others are the carriers the six statements need. None of the six follows in one step from the pinned library (the pinned Mathlib and Tau Ceti have no derivations, presentations, port maps or slabs: Tau Ceti has `Combinatorics/ComparatorNetwork` and `Computability/AlgebraicCircuit`, as the README says; `Int.testBit` and `Nat.ofBits` are in Batteries at the files named, `Nat.clog` in `Mathlib/Data/Nat/Log.lean`).

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `EquationSystem.exists_of_derivable` (5.2) | X empty; I empty; k = 0; a step with no argument | X empty: any system with all op constant has τ ≡ 0 unique, conclusion vacuous; I empty, X nonempty: A = ∅, bits are constants or gates; k = 0: outputs are inputs or constants, `Fin 0` unknowns, τ unique | true as typed | none |
| `exists_slab` (6.4) | b = 0; k = 0; α empty; w < 4 and w ≥ 4 | k = 0: len c = 0, α has ≤ 1 point, grid with m = 3 + b; α empty: value 0 = empty finsum; width r + 6: w = 0 gives 10 ≤ 10, w = 7 gives 13 ≤ 17; size: b, k ≤ 60, len c ≤ k, m = (3+b)(k+1): b ≤ m+1, (3+b)k ≤ m+1, 3+len c+m ≤ (b+4)(k+2) ≤ (b+k+6)², m+1 ≤ (b+k+6)² all hold (recomputed) | true | none |
| 6.2 word count and rows | bits of a column word; rows | ∗, γ₀, γ₁, λ_j, value, r arguments = r + 5 bits; rows 2 + len c + (m+1) = 3 + len c + m; Check: len c = 2, m = 7 gives 12 rows, 8 unknowns, and k = 2, b = 1 gives k + (2+b)k = 8 ≤ 8 | holds | none |
| 6.3 weight at one vertex | γ(a) = −1, (n+1)(m+1) even | product over all vertices would be (−1)^even = 1 ≠ −1 | Check true | none |
| 6.4 Check, weight 2 | α × {0,1}, b = 0 | 1 + 1 = 2 at the empty word | true | none |
| 6.5(a) | lists of length 1, 2; reversal; negation | area(x, y) = wedge(x, y); reversed −wedge; (−x, −y) gives wedge | true | none |
| 6.5(b) | n = 0, m = 0, 1, 2 by hand | m = 1: Σ cells = w(u₀, r₀) + w(u₁, r₀) = area(u₀, u₁) − area(d₀, d₁); m = 2, b = 3: total w(u₀, u₁) = area(u₀, u₁, u₂) when u₀+u₁+u₂ = 0, reversed list gives −w(u₀, u₁) | true; reversed list fails as the Check says | none |
| `AgreesPairwise`, 7.1 Check | parity on {0,1}³, row 000 | accepted rows 001, 010, 100, 111; pairs (0,1), (0,2), (1,2) met by 001, 010, 100 | Check true | none |
| `exists_helpers_agreesPairwise_iff` (7.2) | k = 0 with R a code bit, R ≡ true, R ≡ false; Ξ empty; derivation shorter than k; K empty | code bit i₀: pair (i₀, i₀) forces c(x)_{i₀} = 1; R false: no accepted t and a column exists, both sides false; short derivation: absent helper words 0, pair (l, l) forces y_l = 0; K empty with R false: left side vacuously true, right false (hypothesis needed, as the Check says); induction step re-derived from the pairs (i, l), (l, l′), (l, l) | true | none |
| 7.2 Check counts | Ξ = {0,1}³, k = 2, q = 4; Ξ = {0,1}², k = 3 | 8·2⁸ = 2048; 4·2¹² = 16384 | as stated | none |
| 7.2 Check, rows over codes | word 000 against {0,1}³ ∖ {000} | columns (i, j): the code with 1 only in the third column | true | none |
| `exists_permissions` (7.3) | injectivity of the address; len c = 3, k = 2, q = 4 | i < (len c + k)² ≤ 2^clog, so the clog digits fix i; 25 pairs, clog 2 25 = 5, n ≥ 13 | true for every `pair` and `pos` | none |
| `Grade.value_lt_value` (8.1(a)) | e = 0; h = 0; each of the five cases; the two negative controls | e = 0: 0 < e′T^t′B^b′N^n′ since T > h ≥ 0, B ≥ T^h ≥ 1, N ≥ 1; h = 0: cases 2–4 need b < 0 or t < 0 or e = 0; (h, T, B, N) = (2, 3, 2, 4): values 2 and 2; (2, 3, 9, 81) with e = 3: values 9 and 9; towers (1, 2), (2, 3), (3, 4): 0 failures | true; both controls as stated | none |
| `Grade.scaleValue_lt_scaleValue` (8.1(b)) | toy scale f = 2, T = 5, N = 2^(B(2)) | 57,600 ordered pairs, 12,768 satisfy the hypothesis, 0 fail the conclusion (recomputed); T^h ≤ T^f < 2^T, B(1)^h = B(h) ≤ B(f) < N as fT < T² < 2^(2T) | true | none |
| 1.1, 1.3, 1.5, 1.8 Checks at width 0 | parity of 4, 5, 8 bits | one step reads ≤ 4 bits; two steps read ≤ 4 + 3 = 7; costs 1, 2, 3 | true | none |
| 1.4, 1.7(b), 1.8(c) | recurrences | #I(k+1); #I((k+l+1)+1); #I(len c(k+2)+l+2) | as stated | none |
| 2.2 | option, sum, short, family | 0 + k + 2·len c + 1 ≤ 3k+1; (3k+1)+(3l+1)+1+1+1 = 3(k+l)+5; lengths ≤ costs in each case | as stated | none |
| 3.1 Check; 2.1 Check | n = 0 | codes of 0, 1, −1: 00, 10, 11; z₀ of ±1 both 1 | true | none |
| 3.2 | n = 0..4 | Σ_{j≤n} 3j = 0, 3, 9, 18, 30 ≤ 3n² = 0, 3, 12, 27, 48; x − y: k + (l+n) + 2n | as stated | none |
| 3.3 Check | x = 1, y = −1, n = 0 | x − y = 2: low digits 01 read −2; 010 has sign 0 | true | none |
| 3.4 signed test | n = 0..5 | words passing "U ≤ 2^n or complement < 2^n": 3, 5, 9, 17, 33, 65 = 2^(n+1)+1 (recomputed); cost 3(n+5)+1 + 4(n+5) + 1 = 7n+37 | true | none |
| 3.5 Check | {0,1}² | ν(10) = 1 < ν(01) = 2 | true | none |
| 4.1 Check | C empty, Σ one point / empty | 0 maps Σ → C; 1 map | true | none |
| 4.3 negation | k = 0 | (0+2)(0+3) = 6 | as stated | none |
| 4.4 Check | k = 0..3 | k·2^k = 0, 2, 8, 24; 2^(2k) = 1, 4, 16, 64; two slots of 4 give 8 | true | none |
| 4.5 Check | E(1,1,0), E(1,1,1), zero test | 28; 32; 4·34 + 1 = 137; derivation: k slots × (2k+2)(len c(l+k+2) + k + 1 + 2) | true | none |
| 7.4 Check | α = {0,1}, f(a) = 2a | 1·0 + 1 + 2·2 + 2 = 7; true cost 1 | true | none |
| 8.2 | g = g′ = (0,0,0,3); scale identities | 9 = 3·3; v(0,0,1,i) = iT; v(0,10⁶,0,1) = B(1)^(10⁶) = B(10⁶) | true | none |
| Conventions, digits | −6, 5 | −6: 0,1,0,1,1,1,…; 5: 1,0,1,0,0,… | true | none |

**Supplier citations of the needs lines.** NoPatchRuleByDiagonalization, BooleanCircuitsAndBitArithmetic and ArithmeticTensorPricesPartII were read at the heads of the open pull requests that add them.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, monotonicity, cost 0 of inputs and constants |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | derivations over a basis, the circuit bullet |
| 1.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5 | yes | yes | composition, juxtaposition with exact counts, the laws |
| 1.5 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | pullback |
| 1.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | the word presentation |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | word, bit, numeral, product, family presentations |
| 2.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | \|z\| ≤ 2^n on n + 2 bits; repeating the top bit |
| 2.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | the word presentation fast at #I |
| 2.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | easy maps |
| 2.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness, the test |
| 3.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | as for 2.1 |
| 3.2 | BooleanCircuitsAndBitArithmetic §5.1 | yes | yes | over B_r, r ≥ 3, at most 2n gates with a carry bit |
| 4.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions and their monotonicity |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | the zero emission |
| 4.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | at most k slots, amounts at most 2^k |
| 4.6 | NoPatchRuleByDiagonalization §§1.4 and 3.1 | yes | yes | monotonicity; soups, rows, e(μ) |
| 4.6 | ArithmeticTensorPricesPartII §8.1 | yes | yes | "fast with width w and cost k", clause by clause as in the contract |
| 5.2 | BooleanCircuitsAndBitArithmetic §3.1 | yes | yes | one solution of the gate equations |
| 5.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 6.3 | NoPatchRuleByDiagonalization §§3.2 and 3.4 | yes | yes | local rules, smallness; slabs, value, size and width (§3.4 is headed "Bundle values and compression" and defines slabs) |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | within a size and a width |
| 6.5 | NoPatchRuleByDiagonalization §2.1 | yes | yes | flows, disks along any list, panels for every b |
| 7.2 | BooleanCircuitsAndBitArithmetic §3.5 | yes | yes | the pairwise form, with n + s ≥ 1 and q ≥ r; the filed addition to its §3 is this section |
| 8.1, 8.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), N |

The comparisons with BooleanCircuitsAndBitArithmetic §§3.3, 3.4, 5.3–5.5, 6.1, 6.3, 7.1–7.3 and Layer 9 were each read against that text and are accurate (6n² − 8n + 3 over B₂ in 6.1 and 6.3; options and unions there for w, w′ ≥ 1; the strict signed comparison only in 5.5; the test of {z : \|z\| ≤ 2^n} on n + 2 bits and the full two's-complement encoding with constant test in 7.2).

**Dependency check.**

    depcheck: 80 roadmaps, 294 edges, 0 problem(s)

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalization (#7807 at 665c444); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
    sections: 0 finding(s) against eb98a10cfc45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Policy.** The pull request changes only the package folder; no supplier addition is made (the one planned statement is a section of this roadmap); no `gap:` token, no "must provide" line, no `lemma`, no `set_option`, no pull-request number, no machine path in the README or the Lean file; every section has a needs line and a locator.

**Ownership against open work.** Searched by object among the roadmaps on main and the 82 open heads listed for this job: derivability, presentations, emissions, panels, local rules and slabs are NoPatchRuleByDiagonalization's (cited); circuits, gate equations and the pairwise form BooleanCircuitsAndBitArithmetic's (cited); fast soups ArithmeticTensorPricesPartII's (cited); grids as panels and the area identities are also in NoPatchRuleByDiagonalizationPartII (R01). Nothing else of Layers 1–8 is stated elsewhere.

Filed text: 8 sections compared (§§1–8 of the filed text of board issue 40748, with its conventions, statuses, Checks, its "Owned elsewhere" list and the addition written in the Needs of its §7); departures: R01 (the filed citation of Part II §7, carried as this roadmap's own 6.5, now has its text at NoPatchRuleByDiagonalizationPartII §5.2). Every other filed statement is carried with its hypotheses, constants and status; 8.1(a), 8.2's arithmetic, the "if and only if" of padding in 7.4 and the bounds load v ≤ #C, load 0 = 0 are additions, each true and with its locator.

Source independence: 14 passages compared with 1 source (the docstrings and statements of D/DSLLogic, DSLArithmetic, SoupCalculus, DSLGrid, DSLLift, BoundCore and Scale against 1.3, 1.6, 1.7, 2.4, 3.2, 3.4, 4.3, 4.5, 6.4, 7.1, 7.2, 7.3, 7.4 and 8.1), none shared beyond one four-word phrase ("a fast weighted enumeration", OAI26lib D/DSLGrid.lean line 349 of its text); largest share OAI26lib, 37 of 37 section locators; contents compared with OAI26lib (a set of files, no table of contents): independent, the layers cut across the files (D/DSL.lean feeds Layers 1–3, D/DSLRealize.lean Layers 5 and 6, D/DSLLift.lean opens with what is 7.4 here) and the order inside Layers 1 and 3 is the one the needs lines 1.3 → 1.4 → 1.7 → 1.8 and 3.1 → 3.2 → 3.3 → 3.4 → 3.5 force. D/DSLRealize.lean and D/Bound.lean were not read (below).

Research link: the README's Summary places the roadmap in the diagonal argument against the patch rule of the OpenAI Math Release formal library (OpenAI, 2026), whose stated end goals, given named inputs, concern divisor classes on surfaces over finite fields and rank and Ш of abelian varieties over function fields; this rests on the README and on OAI26lib alone, and no refereed article is named.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met by it, every headline being a declaration of github.com/openai/math at commit 25d68c0 (Codec.Fast.slab, JointPairs.lift, JointPairs.realize, BoundCore.lt_of_dom read; Makes.realize not readable). Field: mathematics (Boolean circuits, combinatorics of maps); passes on its own.

## Not verifiable

- The 20 declaration names cited in D/DSLRealize.lean (5.1, 5.2, 5.3, 6.1, 6.2): the sources service could not read that file (it returned "an unrecognised file, not a document"). The statements of 5.2, 5.3 and 6.2 were checked on the mathematics instead, and the names WirePlan, trace_iff, Makes.realize and Codec.Fast.loom are confirmed indirectly (the last is used in D/DSLGrid.lean, in the proof of Codec.Fast.slab).
- D/Bound.lean, cited for the Remark of 8.2 only, was not opened.
- The exhaustive computations of the Checks of 6.2 (three consistent row assignments among 2^12), of 5.3 (the fourth assignment from the word 11), of 6.5 for n ≥ 1 and of 7.2 were not rerun; the statements they illustrate were verified by argument (table), and the instance n = 0, m = 2, b = 3 of 6.5 by hand.
- No Lean was elaborated in this pass; signatures were compared from the elaborated types supplied with the job.

## Source issues

- none

## For the human reviewers

- **Licence.** OAI26lib is an unpublished, unrefereed repository (openai/math, Apache-2.0 with the copyright placeholder unfilled); `sources.toml` records it under the class "author-page". It is the only source of the roadmap.
- **Licence.** Several declarations of `Suggested.lean` agree in binder names and statement with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal: `AgreesPairwise` with `JointPairs` and `Presentation.row` with `JointPairs.view` (DSLLift.lean), `exists_slab` with `Codec.Fast.slab` (DSLGrid.lean), `Grade.Precedes` with `BoundCore.dom` (BoundCore.lean).
- **Not tested.** D/DSLRealize.lean of OAI26lib could not be read, so the wording and locators of Layer 5 and of 6.1–6.2 were not compared with it.
- **Ownership.** Whether grids as panels are owned by this roadmap or by NoPatchRuleByDiagonalizationPartII (R01) fixes which of the two is earlier in the merge order; the repair proposed moves this roadmap after that one.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0c389ab218512e52c35e0f8bb5846ca46e92c10b", "job": "RT-NoPatchRuleByDiagonalizationPartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
