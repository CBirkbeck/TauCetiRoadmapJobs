<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42655#issuecomment-7954096701 -->
Red team round 2 pass b (claude) of ee9eeb7

Verdict: accepted

**Source independence:** 12 passages compared with 1 source (OAI26lib, 8 of its files: the two repaired passages, the fastness convention, 1.6, 1.7, 1.8(b), 2.4(a), 4.5, the openings of Layers 6 and 7, the route of 7.2, the relation of 8.1), none shared beyond two four-word phrases; largest share OAI26lib, 36 of 36 section locators; contents compared with OAI26lib's files and the section headings of DSLLogic.lean: independent (Layers 1 and 2 each draw on two files, Layers 5 and 6 divide one, the selector of 1.3 and the lookup of 1.8 are regrouped, and the order 1.1 → 1.2 → 1.3 → 1.4 → 1.7 → 1.8 is forced by the needs lines). DSLRealize.lean could not be read.

**Research link:** the calculus, the slab theorem and pairwise lifting feed the diagonal argument against the patch rule of the OpenAI formal library (OpenAI, 2026), whose stated end goals, given named inputs, concern divisor classes on surfaces over finite fields and rank and Ш over global function fields; rests on the README's Summary and on OAI26lib, no refereed article being named.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math at 25d68c0, unrefereed), which carries 5.2, 6.4, 7.2, 7.3 and 8.1(b); `slab`, `lift`, `realize`, `lt_of_dom` read. Field: mathematics (Boolean circuits). The source's publisher differs from the pull request's author. Lowest rung: Mathlib alone.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and one format note, none blocking. The three round-1 findings are repaired at this head and no repair introduced an error. The full pass was run again: every statement, cost, Check and Lean signature tested holds on the instances tried (tables below). No new finding (no S-numbered remark).

## Round 1 findings at this head

| earlier remark | state | witness at this head |
|---|---|---|
| pass a F01 and pass b F01 (P2): grids as panels stated a second time as 6.5 | repaired | No heading 6.5 remains and the string "6.5" occurs nowhere in `README.md` or `Suggested.lean`. 6.3 reads "take the grid G(n, m) of NoPatchRuleByDiagonalizationPartII §5.2 … a panel with b terminals by that section", and its needs line is "6.1; NoPatchRuleByDiagonalizationPartII §5.2; NoPatchRuleByDiagonalization §§2.1, 3.2 and 3.4; Mathlib `finsum`, `finprod`". The Scope and the contract "From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII" cite §5.2. I read §5.2 at that roadmap's head 43e69c7: same grid, ports 0 up, 1 right, 2 down, 3 left, terminal j at (0, j) for j < b ≤ m + 1, connected, a disk along the first b top stubs, a panel; it cites nothing of this roadmap, so no cycle. `additions.json` is empty and no gap token remains. |
| pass a F02 (P2): two passages followed two header comments of the formal library | repaired | The opening of Layer 3 now reads "Sums, differences and products are exact modulo 2^n, so the rules of 3.2 compute on z\|n and ask nothing about the size of the integers involved; a bound enters only where all the digits of a result are recovered from its lowest n + 2 (3.1), as in 3.3". The Remark of 8.2 states two sufficient conditions as implications from 8.1. I put both beside the header comments (OAI26lib DSLArithmetic.lean lines 13–16 and Bound.lean lines 13–21 of their extractions): the longest shared run is 2 words in each, and neither follows the comment's clauses. Both new passages are true (rows of the pass table). |
| pass a C01: the reason given for \|γ\| ≤ 1 in the Check of 6.4 | repaired | "The construction reads γ(a) as the weight s(κ_a(0)) of one state … without a bound on γ the statement fails: … γ the constant M = 2^((w+10)·1296) + 1". Recomputed: at most (2^(w+10))^1296 choices of states, each contributing −1, 0 or 1, so the value is below M; the other hypotheses hold at cost 0. |
| pass a C02: unnamed gates in the computed realisation | repaired | 6.2 names the gates ¬(d₀ ∧ d₁), d₀ ∧ ¬d₁, d₁ ∧ ¬d₀. Recomputed on the codes 00, 10, 01 and on 11 (pass table). |
| pass a N01: a Check of 5.3 resting on the example of 6.2 | repaired | The Check stands under 6.2 as "The condition on ∗"; 5.3 has no Check and no forward use. |
| pass a N02: the lettered shorthand of the Numbering bullet | repaired | "A section is cited by the id of its heading (1.3, 6.4, 8.2), and no heading carries a letter"; the key §N(x) ↦ N.m agrees with the filed sections for all eight N (checked letter by letter). |
| pass b N01: two forms of the restated panel | repaired | `PortMap.IsPanel` is, token for token, the `IsPanel` of NoPatchRuleByDiagonalizationPartII's `Suggested.lean` at 43e69c7 (`∀ i, ∃! v, terminal v = some i`, a stub at port 0 of every vertex with a terminal, a disk along every such r). |

New text the repair added, each checked: the Check "The order of the terminals" of 6.3 (recomputed by hand, pass table), the second half of the Check "The condition on ∗" of 6.2, the contract for NoPatchRuleByDiagonalizationPartII §5.2 and the Scope bullet on it. None is false.

## C01 — The route of 6.2 does not say what holds the fourth bit of a column word at 0 when j ≥ b

In the route of 6.2 (line 580) the word of column j has "the output λ_j (0 if j ≥ b)", and membership in C_ij is given by four conditions, none of which mentions that bit. Read as "the bit is written as 0 in κ_a(j)", nothing constrains it for j ≥ b, and each such column then has two consistent words: in the section's own computed example (b = 1, eight columns) every consistent row assignment would have 2^7 column assignments, against the Check's "each with exactly one", and the third clause of 6.1 (every consistent (u, v) is some (ρ_a, κ_a)) would fail. The statement is right under the other reading, in which every bit of the word has a reference and this one refers to the constant 0, so that the row of that constant forces it through the second condition. Would read correctly as "the output λ_j, or for j ≥ b a bit whose reference is the constant 0".

## N01 — One line of the module docstring of `Suggested.lean` (line 40, "image tests and padding … the statements above.") has 149 characters; break it at 100 like its neighbours.

## The pass: declarations of `Suggested.lean`

All 38 declarations were read against the worker's record of their elaborated types; I ran no Lean. File context: `noncomputable section`, `open Classical`, namespace `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIV`; no `set_option`, no `lemma`, no `sorry` in a definition; Mathlib imports only.

| declarations | section and variable context | instance arguments in the elaborated type | README |
|---|---|---|---|
| `Derivable`, `IntDerivable` | `variable {X : Type*}` | none needed | Conventions; NoPatchRuleByDiagonalization §1.4 |
| `Presentation`, `.bitSet`, `.Fast` | `{Y : Type*} (c : Presentation Y)`; `Index : Type` with a `Fintype` field made an instance | `Fast : {Y} → Presentation Y → ℕ → ℕ → Prop` | Conventions |
| `EquationSystem.Ref`, `.read`, `EquationSystem`, `.value` | explicit binders | none | 5.1 |
| `EquationSystem.exists_of_derivable` | explicit `{X I J : Type*}` | none (I, J arbitrary types) | 5.2, second form |
| `PortMap`, `.Connected`, `.IsFlow`, `wedge`, `area` | `{V : Type*} (G : PortMap V)` | none needed | NoPatchRuleByDiagonalization §2.1 |
| `totalArea`, `PortMap.IsDisk`, `PortMap.IsPanel` | `[Fintype V]` | `[Fintype V]` present on all three | §2.1 there |
| `LocalRule`, `.Small`, `Slab`, `.value`, `.Within` | `{b : ℕ} (S : Slab b)`; `Fintype` fields made instances | carried by the structures | §§3.2, 3.4 there |
| `exists_slab` | explicit | none | 6.4 |
| `AgreesPairwise`, `Presentation.row`, `.exists_helpers_agreesPairwise_iff`, `.request`, `.exists_permissions` | `{Ξ : Type*} (c : Presentation Ξ)` | `c` explicit in each | 7.1, 7.2, 7.3 |
| `Grade`, `.value`, `.Precedes`, `.value_lt_value`, `Scale`, `.B`, `.N`, `Grade.scaleValue`, `.scaleValue_lt_scaleValue` | explicit | none | 8.1 |

## The pass: statements, instances and values

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `Derivable` against the library's `Makes` (OAI26lib DSL.lean lines 50–56) | stop at any k; a step with no argument; arguments among earlier steps | `Makes.stop` asks D ⊆ S ∪ constants at any k, `step` inserts one function of n ≤ max 4 w available bits and costs 1; the list form has length ≤ k, arguments in A, constants or `g.take i`, outputs in A, constants or g | same relation | none |
| 1.1 Checks | {0,1}²; width 0 on {0,1}⁵ | cost 0: x, y, 0, 1; x ∧ y: 1; parity of 4: 1; of 5: two steps, one reads ≤ 4 coordinates | hold | none |
| 1.3, 1.4, 1.7, 1.8 costs | rederived from 1.2, 1.3, 1.6 | ∀: #I·(k + 1); cover: #I·((k + l + 1) + 1); equality: len c·((k + l + 1) + 1); lookup: #I·(len c·(k + 2) + l + 2); I empty: 0 | hold | none |
| 1.5 Check | eight coordinates at width 0 | (a): 2·1 + 1 = 3; two steps read ≤ 4 + 3 = 7 coordinates | holds | none |
| 1.6 Check, 2.4 Check | Y = {0, 1, 2} on two digits | constant 1 lifts the bit 1 and accepts 11; the test ∧ lift rejects 11 | hold | none |
| 2.1, 2.2 | option and sum of points; option of one bit | codes (0), (1); (1, 0), (0, 1); option cost 0 + k + 2·len c + 1 ≤ 3k + 1; sum (3k + 1) + (3l + 1) + 1 + 1 + 1 = 3(k + l) + 5, 5 at k = l = 0; option test accepts 00, 10, 11 and rejects 01 | hold | none |
| 3.1 – 3.3 | n = 0; x = 1, y = −1 | ±1 share z₀ = 1 and differ at z₁; Σ_(j≤n) 3j = 0, 3, 9, 18, 30 ≤ 0, 3, 12, 27, 48; −x: (n + 2)(k + 1 + 2); x < y: (n + 3)(k + l + 3); 2 reads 01 = −2 on two digits and 010 on three; \|x\|: 2k + 1 + (n + 2)(k + 3); truncated difference 2(n + 2)(k + l + 3) + 1 | hold | none |
| 3.4 signed test | all words, n = 0, …, 5 | words with U ≤ 2^n or complement < 2^n: 3, 5, 9, 17, 33, 65 (recomputed); cost (3(n + 5) + 1) + 4(n + 5) + 1 = 7n + 37 | holds | none |
| 3.5 | m ≥ 2^(len c); two numberings of {0,1}² | 3(⌈log₂ m⌉ + 3) + k + 1; ν(10) = 1 < ν(01) = 2 | holds | none |
| 4.1 – 4.4 | k = 0; C empty with Σ a point, Σ empty; k = 2 | only q = 0; 0 maps and 1 map Σ → ∅; entry 8 = 2·2²; k·2^k = 0, 2, 8, 24 ≤ 1, 4, 16, 64; rules compared with the library's `single` (1 ≤ k), `dense` (card C ≤ k), `embed`, `after` (t + k), `comp` (len·l + k), `by_cases` (k + l + m + 1), `neg` ((k + 2)(k + 3)) | hold | none |
| 4.5 | E(1, 1, 0), E(1, 1, 1), zero test; the library's `evalCost`, `zeroCost` | 28; 32; 4·34 + 1 = 137; k·((k + k + 2)·(n(l + k + 2) + k + 3)) and k·((k + k + 2)·(evalCost + 2) + 1) | hold | none |
| 4.6 | the library's three bounds | load ≤ card·k; entries ≤ card·(k·2^k); exponent ≤ card·2^k; 1 + (−1) at one coordinate has load 0 | hold | none |
| `EquationSystem.exists_of_derivable` (5.2) | X empty; I empty; k = 0; derivation shorter than k; two situations with the same x | unknowns past the derivation get the constant equation; each unknown reads earlier ones, so τ is unique at every u, also off the range of x; every bit of E factors through x, so equal x give equal y | true as typed | none |
| 6.2 Check, both parts | codes 00, 10, 01 and the word 11 | d₀ ∧ ¬d₁ = 0, 1, 0; d₁ ∧ ¬d₀ = 0, 0, 1; test 1, 1, 1, 0; rows 2 + 2 + 8 = 12; k + (2 + b)k = 8 ≤ 8 at k = 2, b = 1; values 1 − 1 = 0 at x = 0 and 1 at x = 1; without ∗: 1 − 1 + 1 = 1 at x = 0; with gates d₀, d₁: −1 added at x = 1 | hold under the reading of C01 | C01 |
| 6.3 | messages against the ports of the cited grid; width; b = 2 and b = 3 on G(n, 2) | ports 0, 2 join a column and carry η(v), ports 1, 3 join a row and carry η′(h); states ≤ 2·#W ≤ 2^(w′+1); b = 3: cells of the top row have areas 0, wedge(u₀, u₁), 0, and area(u₀, u₁, u₂) = wedge(u₀, u₁) for u₂ = −u₀ − u₁, the reversed list −wedge(u₀, u₁), so 1 against −1 at u₀ = (1, 0), u₁ = (0, 1); b = 2: area(p, −p) = 0 = area(−p, p) | hold | none |
| `exists_slab` (6.4) | all b, k ≤ 60, len c ≤ k; w ≤ 4 and w > 4; one point with weight M | m = (3 + b)(k + 1): the four inequalities of the route, 0 failures (recomputed); max(4, w) + 6 ≤ w + 10; the library's statement has the same hypotheses, (b + k + 6)^4 and w + 10; M exceeds the number of choices of states | true as typed | none |
| 7.1 Check | parity on {0,1}³, row 000 | pairs met by 001, 010, 100 | holds | none |
| `exists_helpers_agreesPairwise_iff` (7.2) | the three circuits of the Check at q = 4; one-point Ξ with no column; the nonzero words of length 3 | 2048, 2048 and 16384 pairs (x, y), 0 disagreements with "R(x) and H(x) = y" (recomputed with my own program); no column: left side vacuous; 000 agrees pairwise with the codes | true as typed; the library's `lift` has the same hypotheses | none |
| `request`, `exists_permissions` (7.3) | injectivity of the address; one pair of columns; len c = 3, k = 2, q = 4 | i < (len c + k)² ≤ 2^⌈log₂⌉, so the digits fix i; `Function.extend` along an injection returns the placed bits; k ≥ 1 gives at least one pair; 25 pairs, 5 + 8 = 13 | true for every `pair` and `pos` | none |
| 7.4 | f(a) = 2a; cost rederived | (len c·q′ + k + s + 1) + len d·(p + 2) + 1; 1·0 + 1 + 2·2 + 2 = 7 | holds | none |
| `Grade.value_lt_value` (8.1(a)) | the five cases by hand; h = 0; towers (h, T) = (0, 1), (0, 5), (1, 2), (2, 3), (3, 4) with B = T^h, N = B^h; the two controls | e·T^t ≤ h·T^t < T^(t+1) ≤ T^h ≤ B, then < B^(b+1) ≤ N; 0 failures on every tower; controls 2 = 2 and 9 = 9 | true as typed | none |
| `Grade.scaleValue_lt_scaleValue` (8.1(b)) | toy scale f = 2, T = 5, N = 2^(B(2)) | 57,600 ordered pairs, 12,768 satisfy the hypothesis, 0 fail (recomputed); the relation is the library's `dom` clause for clause, with `horizon` = 10^5000 | true as typed | none |
| 8.2 and its Remark | g = g′ = (0, 0, 0, 3); scale identities | 9 = 3·3; v(0, 0, 1, i) = iT; v(0, 10⁶, 0, 1) = B(1)^(10⁶) = B(10⁶); x ≤ v(g) < v(g′) ≤ y, and 2^· is increasing | hold | none |
| Conventions | −6, 5; ⌈log₂ 5⌉, ⌈log₂ 1⌉ | digits 0, 1, 0, 1, 1, 1, … and 1, 0, 1, 0, 0, …; 3 and 0 | hold | none |

## Supplier citations of the sections

Read at the heads the section check names: NoPatchRuleByDiagonalization 665c444, BooleanCircuitsAndBitArithmetic 9cb6560, ArithmeticTensorPricesPartII 571f6d5, NoPatchRuleByDiagonalizationPartII 43e69c7 (unchanged since round 1).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, monotonicity in w, k, A, cost 0 of inputs and constants |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | derivations over a basis; the Circuits bullet |
| 1.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5 | yes | yes | exact gate counts; the Laws bullet (transitivity from S ∪ T, union) |
| 1.5 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | the Pullback bullet |
| 1.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | the word presentation |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | standard presentations |
| 2.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | \|z\| ≤ 2^n on n + 2 bits; the top bit repeated |
| 2.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | word presentation fast at every k ≥ #I |
| 2.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | easy functions |
| 2.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 3.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | as for 2.1 |
| 3.2 | BooleanCircuitsAndBitArithmetic §5.1 | yes | yes | over B_r, r ≥ 3, at most 2n gates with a carry bit, for n ≥ 1 |
| 4.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions and their monotonicity |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | the zero charge at cost 0 |
| 4.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | at most k slots, amounts at most 2^k |
| 4.6 | NoPatchRuleByDiagonalization §§1.4 and 3.1 | yes | yes | monotonicity; e(μ) and the rows of a soup |
| 4.6 | ArithmeticTensorPricesPartII §8.1 | yes | yes | fast soups, exponents at most 2^k, charges as at most k point charges |
| 5.2 | BooleanCircuitsAndBitArithmetic §3.1 | yes | yes | exactly one solution of the gate equations |
| 5.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 6.3 | NoPatchRuleByDiagonalizationPartII §5.2 | yes | yes | the grid, its terminals for b ≤ m + 1, connected, a disk, a panel |
| 6.3 | NoPatchRuleByDiagonalization §§2.1, 3.2 and 3.4 | yes | yes | panels with b ≥ 0 terminals; local rules and smallness; slabs, value as a closed partition function, size and width |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | within a size and a width |
| 7.2 | BooleanCircuitsAndBitArithmetic §3.5 | yes | yes | the pairwise form, n + s ≥ 1, q ≥ r |
| 8.1, 8.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), N |

Dependency check:

    moved: NoPatchRuleByDiagonalizationPartIV moved in the merge order from #548 to #550, right after its last supplier NoPatchRuleByDiagonalizationPartII; checked as moved (the worker moves it there when it submits)
    depcheck: 80 roadmaps, 295 edges, 0 problem(s)

Sections check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalization (#7807 at 665c444); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7)
    sections: 0 finding(s) against 655598261dc1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD and no CYCLE line; the `moved:` line is the supplier edge to NoPatchRuleByDiagonalizationPartII that the round-1 repair introduced.

## Verified sound

- Declarations read: 38 of 38 (6 theorems; 32 definitions and structures with real bodies). Headline theorems of the README: 5.2, 6.4, 7.2, 7.3, 8.1(a), 8.1(b); all six are stated, none through a stand-in, and the module docstring says so. No padding: none of the six follows by one tactic or one library lemma, and 8.1(b) needs the three inequalities of its route beyond 8.1(a).
- Targets read: 36 of 36 sections, every line of the README.
- Locators verified: 302 of the 322 declaration names cited in OAI26lib were found declared in the file named (10 files at commit 25d68c0); the other 20 are in a file I could not read (below). Statements compared with the README for `Makes`, `Codec`, `Codec.Fast`, the emission rules listed in the pass table, `JointPairs`, `view`, `lift`, `count_eq`, `width`, `request`, `easy_request`, `realize`, `Codec.Fast.slab`, `BoundCore.dom`, `v_eq`, `lt_of_dom`: all agree.
- Checks tested: 45 of 48 recomputed or redone by hand (pass table); none false, none vacuous; one remark (C01). The other three were verified by argument: the low-digit Check of 3.2 (reduction modulo 2^n is a ring homomorphism) and the two exhaustive counts of 6.2 (every bit of a column word has a reference, so a consistent row assignment is a run at a code; C01).
- Sibling citations checked: 24 needs citations (table) at the four heads; of the comparison citations, BooleanCircuitsAndBitArithmetic §3.1 (its Checks), §6.1 (6n² − 8n + 3) and §7.3 (payloads of at least one bit) were reread and agree; the others rest on round 1, the heads being unchanged.
- Library claims at the pins: `Int.testBit` in `Batteries/Data/Int.lean`, imported by `Mathlib/Data/Int/Bitwise.lean`; `Nat.ofBits` in `Batteries/Data/Nat/Basic.lean`; `Nat.clog` in `Mathlib/Data/Nat/Log.lean`; Tau Ceti has `Combinatorics/ComparatorNetwork` and `Computability/AlgebraicCircuit` and no Boolean derivation, presentation, port map or slab. The one same-name library lead (`Small`) is Mathlib's universe predicate, unrelated.
- Ownership: the restated objects agree with NoPatchRuleByDiagonalization's `Suggested.lean` (`Derivable` and `Scale` compared token for token) in another namespace; grids as panels are now owned once. The planned roadmaps the README names (Parts V, IX and X, and the four of the Summary) are packages on the board, and the README calls each planned.
- Policy: the pull request changes only this package's folder; no gap, no pull-request number, no process narrative, no machine path in the README, the Lean file or the manifest.
- Filed text: 8 sections compared (§§1–8 of the filed text of board issue 40748, with its conventions, statuses, Checks, "Owned elsewhere" list and the addition written in the Needs of its §7); departures: none. The filed citation of Part II §7 is carried as the citation of NoPatchRuleByDiagonalizationPartII §5.2, where that text now is; the filed addition to BooleanCircuitsAndBitArithmetic §3 is carried as the citation of its §3.5, which states it with the same hypotheses; every status "proved in the formal library at these locators" is kept. Beyond the filed text and true: 8.1(a), the arithmetic of 8.2, the "if and only if" of padding in 7.4, three load bounds in 4.6, further Checks and the Lean statements.

## Not verifiable

- D/DSLRealize.lean of OAI26lib (20 declaration names, cited by 5.1, 5.2, 5.3, 6.1 and 6.2): the sources service returns "an unrecognised file, not a document" for it, as in round 1. The statements of those sections were checked on the mathematics; `RealizationLoom` and `Codec.Fast.loom` are confirmed through their use in D/DSLGrid.lean. This is why C01 is argued from the README's own Check, not from the file.
- No Lean was elaborated in this pass; types were read from the worker's elaboration record of this head.
- The formal library's proofs were not built; only statements were read.
- What Parts V, IX and X are to apply (Downstream consumers): those packages have no README to compare.

## Copyright, licences and scope

Source independence: 12 passages compared with 1 source (OAI26lib, 8 of its files: the two repaired passages, the fastness convention, 1.6, 1.7, 1.8(b), 2.4(a), 4.5, the openings of Layers 6 and 7, the route of 7.2, the relation of 8.1), none shared beyond two four-word phrases; largest share OAI26lib, 36 of 36 section locators; contents compared with OAI26lib's files and the section headings of DSLLogic.lean: independent (Layers 1 and 2 each draw on two files, Layers 5 and 6 divide one, the selector of 1.3 and the lookup of 1.8 are regrouped, and the order 1.1 → 1.2 → 1.3 → 1.4 → 1.7 → 1.8 is forced by the needs lines). DSLRealize.lean could not be read.

Research link: the calculus, the slab theorem and pairwise lifting feed the diagonal argument against the patch rule of the OpenAI formal library (OpenAI, 2026), whose stated end goals, given named inputs, concern divisor classes on surfaces over finite fields and rank and Ш over global function fields; rests on the README's Summary and on OAI26lib, no refereed article being named.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math at 25d68c0, unrefereed), which carries 5.2, 6.4, 7.2, 7.3 and 8.1(b); `slab`, `lift`, `realize`, `lt_of_dom` read. Field: mathematics (Boolean circuits). The source's publisher differs from the pull request's author. Lowest rung: Mathlib alone.

## Source issues

- none

## For the human reviewers

- **Licence.** OAI26lib, the only source, is an unrefereed repository under Apache-2.0 with the copyright placeholder unfilled; `sources.toml` records it under the class "author-page".
- **Licence.** In `Suggested.lean`, `AgreesPairwise`, `Presentation.row`, `exists_helpers_agreesPairwise_iff`, `exists_permissions`, `exists_slab` and `Grade.Precedes` agree in statement, partly in binder names, with `JointPairs`, `view`, `lift`, `realize`, `Codec.Fast.slab` and `BoundCore.dom` of openai/math (DSLLift.lean, DSLGrid.lean, BoundCore.lean).
- **Not tested.** D/DSLRealize.lean of OAI26lib could not be read, so the wording and the 20 locators of Layer 5 and of 6.1–6.2 were not compared with it.
- **A statement wider than its source.** 8.1(a), the order of monomials in a tower, generalises the library's `lt_of_dom`, stated there at a scale only; its proof is the route written in 8.1.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ee9eeb7c30aa044e6ffef3e0d244e629afc90464", "job": "RT-NoPatchRuleByDiagonalizationPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
