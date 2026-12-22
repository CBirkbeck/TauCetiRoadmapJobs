<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42655#issuecomment-7951533838 -->
Red team round 1 pass a (claude) of 0c389ab

Verdict: needs_changes

**Source independence:** 15 passages compared with 1 source (OAI26lib, in 9 of its files), 2 following the source clause by clause (R02), the others not shared; largest share OAI26lib, 37 of 37 source locator lines (338 declaration names); contents compared with OAI26lib's files: independent (Layers 1 and 2 each draw on DSL.lean and DSLLogic.lean, Layers 5 and 6 divide DSLRealize.lean, Layer 6 joins DSLGrid.lean and DiskBasic.lean; the order 1 → 2 → 3 → 4, 1 → 5 → 6 and 1 → 7 is forced by the needs lines).

**Research link:** It supplies the cost calculus, the slab theorem and pairwise lifting to the diagonal argument of NoPatchRuleByDiagonalization (OpenAI formal library, 2026), whose planned consumers state, given named inputs, the Tate conjecture for divisors on surfaces over finite fields and finiteness of Ш over function fields; rests on the README's Summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math at 25d68c0, unrefereed; read from the file headers), which carries 5.2, 6.4, 7.2, 7.3, 8.1(b). Field: mathematics (Boolean circuits). Source author differs from the pull request's. Lowest rung: Mathlib alone.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Section 6.5 states what NoPatchRuleByDiagonalizationPartII §§1.1 and 5.2 already state, and says that Part II "is to cite" it, while Part II states it and names this roadmap as its consumer

   A reader of the two roadmaps finds grids-as-panels and the identities of the area form owned twice, each text handing the citation to the other, so an implementer cannot tell which statement to formalise and which to cite.

   How I know. NoPatchRuleByDiagonalizationPartII is an open roadmap (a new folder, read at its head 43e69c7). Its §5.2 "Grids are panels" (`TauCetiRoadmap/NoPatchRuleByDiagonalizationPartII/README.md`, line 472) defines the same grid G(n, m) with the same ports and terminals and proves the same three facts as 6.5(b) here (connected; a disk along the first b top stubs; a panel with b terminals), by the same row sweep, with the Lean statement `grid_isPanel`. Its §1.1 (line 32) states 6.5(a): concatenation in (a), reversal and negation in (c). Its Downstream consumers (line 504) say that NoPatchRuleByDiagonalizationPartIV uses "the grids (5.2)". Against this, three places here say the opposite: 6.5 ("that part is to cite it", line 631), the Downstream consumers (line 791) and the Scope (line 803); and 6.5 says Part II's "plan includes it", where Part II's text states it. The filed text has this as a citation, not a statement: its §6(c) takes the panel "by Part II §7", and its "Owned elsewhere" lists "Part II §7 (grids are panels)" (board issue 40748, "Owned elsewhere" and §6(c)); the content filed as Part II §7 is Part II §5.2 at its head. So 6.5 is also a filed citation turned into an own statement.

   The two panel predicates agree (Part II's `IsPanel` asks a unique vertex for each terminal, a stub at port 0 of each, and the disk identity along them; the one in `Suggested.lean` here asks for the list r with the same three properties), so nothing is lost by citing.

   Smallest repair: cite Part II instead of restating it.

   - In 6.3, take "the grid G(n, m) of NoPatchRuleByDiagonalizationPartII §5.2 … a panel with b terminals by that section", and write its needs as `*Needs:* 6.1; NoPatchRuleByDiagonalization §§3.2 and 3.4; NoPatchRuleByDiagonalizationPartII §5.2; Mathlib …`.
   - Replace the statement, route and locator of 6.5 by that citation (or drop the section: no later part cites it, as it has no letter), and correct the sentences that depend on it: the layer's opening line and its Dependencies, the Summary's list of layers, the two Conventions bullets that name 6.5, the Part II bullet of the Downstream consumers, the Layer 6 bullet of the Scope, a `### From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartII` entry in the supplier contracts (§5.2, used by 6.3), the line "grids as panels (README 6.5)" in the module docstring of `Suggested.lean`, and the record `grids-are-panels` of `additions.json`.
   - The second half of the first Check of 6.5 (for b = 2 the reversed list passes too, since area(p, −p) = 0 = area(−p, p)) is not in Part II; it can stay as a Check of 6.3 on the order of the terminals.

   Tested on a copy of the README with only the needs line of 6.3 changed as above: the dependency check prints a `moved:` line (this roadmap goes from place 548 to place 550 of the merge order, right after its last supplier NoPatchRuleByDiagonalizationPartII) and `0 problem(s)`; the sections check reads Part II at 43e69c7 and reports 0 findings. Part II cites nothing of this roadmap, so no cycle arises.

   The other direction (this roadmap keeps 6.5, and Part II drops its §5.2 and the two identities of its §1.1 and cites 6.5) needs a change to another pull request, which a repair of this package cannot make; it is listed for the human reviewers.

2. **F02** (P2) The Remark of 8.2 and the opening sentence of Layer 3 follow two header comments of the formal library clause by clause

   The roadmap is published under the project's licence, and these two passages are the source's expression with the words exchanged.

   How I know. The Remark of 8.2 (line 774) runs through the header comment of `D/Bound.lean` (OAI26lib Bound.lean lines 14–22 of its extraction) in the same order, five clauses out of five: upper bounds for the left side and lower bounds for the right; a single monomial for each; else 2 to the power of such a one; hints; an ordinary proof term as output. The longest run of consecutive words shared is 6, and "ordinary proof term(s)" is shared as well. The second sentence of Layer 3 (line 275) runs through the header comment of `D/DSLArithmetic.lean` (OAI26lib DSLArithmetic.lean lines 14–17) in the same order, three clauses out of three: a shared derivation of the low digits; sums without intermediate size conditions; a bound only on the result. The longest shared run there is 2 words.

   Smallest repair: write the two passages again from the mathematics. For instance:

   - 8.2: "Remark. The formal library does not prove the budget inequalities of the later parts V, IX and X one by one. Each compares two natural numbers formed from constants, T, N and B(i) with i a constant by +, ·, max, powers, truncated subtraction and integer division. It is reduced to 8.1: by recursion on the two expressions, with the rules of this section, one finds grades g and g′ with left side ≤ v(g) and v(g′) ≤ right side, or, where an exponent is not a constant, left side ≤ 2^(v(g)) and 2^(v(g′)) ≤ right side, such that g precedes g′ below 10^5000. Inequalities already known may be given to the reduction. It is a tactic of the library, not a target of this roadmap (OAI26lib, D/Bound.lean)."
   - Layer 3: "Integer-valued functions on Σ are read through their digits. Addition and multiplication are exact modulo 2^n, so 3.1 and 3.2 compute on z|n and ask nothing about the size of the numbers; 3.3 asks for one bound, on the result, to recover all the digits from the low ones."

   Both keep the content of the filed §8(b) and add no statement.

Two findings (both P2), two small corrections and two format notes. No stated result was found false: every cost, every Check that was recomputed and every Lean statement held on the instances tried (table below).

## C01 — The Check "Weights beyond 1" of 6.4 says that |γ| ≤ 1 is forced because the rules of a slab have weights in {−1, 0, 1}, and then exhibits a slab of such rules with value 2

In the second Check of 6.4 (line 620) the reason given does not give the conclusion: the value of a slab is a sum over matched choices of states, so rules with weights in {−1, 0, 1} reach any integer, as the same Check shows. What the weights of the rules force is the hypothesis of the construction (in 6.1, s(κ_a(0)) = γ(a) with |s| ≤ 1, the weight being read at one vertex). Some bound on γ is needed in the theorem itself, and an instance shows it: for a one-point α presented by no bit, b = 0, k = 0 and γ the constant M (cost 0 on every digit), a slab within size 6⁴ = 1296 and width w + 10 has at most 2^((w+10)·1296) choices of states, each of weight in {−1, 0, 1}, so no such slab has value M = 2^((w+10)·1296) + 1. Would read correctly as: "the construction reads γ(a) as the weight of one state, which is in {−1, 0, 1}; without a bound the statement fails (the instance above); larger weights are reached by enumerating more elements: …".

## C02 — The Check of 5.3 gives a computed value that depends on gates the text does not fix

The Check "The output ∗" of 5.3 (line 546) says that without the condition on ∗ the word 11 gives a fourth consistent row and the value at x = 0 becomes 1. That holds when the gates for γ_1 = [a = 1] and λ = [a = 2] are the indicators on all words (first digit and not the second; second digit and not the first): at 11 they give γ = 1 and λ = 0, so the value at 0 is 1 − 1 + 1 = 1. With the gates "the first digit" and "the second digit", which compute the same two bits on the three codes, the word 11 has γ = −1 and λ = 1, and the values become 0 at x = 0 and 1 − 1 = 0 at x = 1. Say in the Check of 6.2 which Boolean functions the three gates are.

## N01 — The Check of 5.3 uses the example of 6.2, a later section that the needs line of 5.3 cannot list (6.2 needs 5.3); mark it in the Check as used by the Check only, or move the Check to 6.2, where its example is.

## N02 — The Conventions bullet "Numbering" gives the later parts a lettered shorthand (§1(c), §6(d)) that no heading of this README carries; a citation written that way is read by no tool, so the bullet would better say that the later parts cite `NoPatchRuleByDiagonalizationPartIV §1.3`, and give the letters as the key to the filed text only.

## The pass: statements, instances and values

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `Derivable`, `IntDerivable`, `Presentation`, `bitSet`, `Fast` (Lean) | compared token by token with the same definitions of NoPatchRuleByDiagonalization's `Suggested.lean` at 665c444 and with `Makes`, `Digits`, `Codec`, `Codec.Fast` of OAI26lib DSL.lean lines 52–98 | identical bodies; the inductive `Makes` (stop at any k, a step costs 1) and the list form agree: both say "at most k steps" | same object | none |
| 1.1 Checks | {0,1}², width 0 on {0,1}⁵ | cost 0: x, y, 0, 1 only; parity of 4 = 1 step; parity of 5: one step reads ≤ 4 coordinates, two steps suffice | hold | none |
| 1.1(a) | A = ∅, k = 0, E = {constant 1} | circuits of BooleanCircuitsAndBitArithmetic §1.1 have constants as sources, so the output is a constant with 0 gates | holds | none |
| 1.2–1.4 | #I = 0; the cost recursions | ∀ over I: 0 + #I·(k + 1); empty I: cost 0 | hold | none |
| 1.5 Check | 8 coordinates at width 0 | (a): 2·1 + 1 = 3; two steps read ≤ 4 + 3 = 7 coordinates | holds | none |
| 1.7, 1.8 | costs recomputed from 1.3, 1.4, 1.6 | (b) of 1.7: #I·((k + l + 1) + 1); 1.8(a): len c·((k + l + 1) + 1), len c·((k + 1) + 1); (c): #I·(len c·(k + 2) + l + 2) | hold | none |
| 2.1 | n = 0 signed codes; option and sum of points | 0, 1, −1 ↦ 00, 10, 11; lengths 1 + len c, 2 + len c + len d | hold | none |
| 2.2 | each cost recomputed | option: 0 + k + 2·len c + 1 ≤ 3k + 1; sum: (3k + 1) + (3l + 1) + 1, then + 1 + 1 = 3(k + l) + 5; family #I·(k + 1) | hold | none |
| 3.1–3.3 | n = 0; x = 1, y = −1; all |x|, |y| < 20, n ≤ 4 | low digits of x + y + c and x·y depend on low digits only (recomputed, all cases); Σ_(j≤n) 3j = 0, 3, 9, 18, 30 ≤ 3n²; x − y = 2 reads −2 on two digits and +2 on three | hold | none |
| 3.4 signed test | n = 0, …, 5, all words | words passing "U ≤ 2^n or complement < 2^n": 3, 5, 9, 17, 33, 65 = 2^(n+1) + 1, exactly the codes; cost (3(n + 5) + 1) + 4(n + 5) + 1 = 7n + 37 | holds | none |
| 3.5 | m ≥ 2^(len c) | (⌈log₂ m⌉ + 3)·3 + k + 1 | holds | none |
| 4.1–4.4 | k = 0; C empty with Σ a point and with Σ empty; k = 2 | only q = 0 at cost 0; 0 maps Σ → ∅ for Σ a point, 1 for Σ empty; entry 8 = 2·2²; k·2^k = 0, 2, 8, 24 ≤ 1, 4, 16, 64 | hold | none |
| 4.3 negation | k = 0 | (0 + 2)(0 + 3) = 6 | holds (upper bound) | none |
| 4.5 | E(1,1,0), E(1,1,1), zero test | 28, 32, 137 | hold | none |
| 5.2 `EquationSystem.exists_of_derivable` | X empty; I empty; k = 0; derivation shorter than k; a step with no argument | unknowns beyond the derivation get t_j = 0; outputs are constants, inputs or unknowns; every unknown reads earlier ones, so the solution is unique | true as typed | none |
| 6.2, 6.4 route | all b, k ≤ 60, len c ≤ k, m = (3 + b)(k + 1) | b ≤ m + 1, k + (2 + b)k ≤ m + 1, 3 + len c + m ≤ (b + 4)(k + 2) ≤ (b + k + 6)², m + 1 ≤ (b + k + 6)²: 0 failures; max(4, w) + 6 ≤ w + 10 for w < 1000 | hold | none |
| 6.3 | stubs; weight at one vertex | symmetric messages match at stubs under the swap condition of `Slab.value`; product of weights s(κ_a(0)) = γ(a) | holds | none |
| 6.4 `exists_slab` | k = 0 (α of at most one point); α empty; b = 0; γ = 2 at one point | α empty: value 0; b = 0: Σ γ; γ = 2 outside the hypothesis (C01) | true as typed | C01 |
| 6.5 area identity | n = 0, m = 2, b = 3 by hand; the cell identity; n = 0, m = 1 with down values | total area w(p₀, p₁) = area(p₀, p₁, p₂) when p₀ + p₁ + p₂ = 0; area(u, r, d, l) = w(u, r) + w(u, d) + w(r, d) for a closed cell; two cells: w(u₁, d₁) − w(u₀, d₀) = area(u) − area(d) at u₀ = (1, 0), d₀ = (0, 1), u₁ = 0: both −1 | holds | R01 (ownership) |
| 7.1 Check | parity on {0,1}³, row 000 | witnesses 001, 010, 100 for the three pairs | holds | none |
| 7.2 `exists_helpers_agreesPairwise_iff` | the three circuits of the Check at q = 4; R constant false; k = 0 with I nonempty; derivation shorter than k | 2048, 2048 and 16384 pairs (x, y): 0 disagreements with "R(x) and H(x) = y" (recomputed) | true as typed | none |
| 7.3 `exists_permissions` | len c = 3, k = 2, q = 4; injectivity of the address | 25 pairs, ⌈log₂ 25⌉ = 5, 13 bits; i < (len c + k)² ≤ 2^⌈log₂ …⌉, so the digits fix i | true as typed | none |
| 7.4 | f(a) = 2a | 1·0 + 1 + 2·2 + 2 = 7; cost recomputed as (len c·q′ + k + s + 1) + len d·(p + 2) + 1 | holds | none |
| 8.1(a) `Grade.value_lt_value` | the five cases by hand; (h, T) = (1, 2), (2, 3), (3, 4) with B = T^h, N = B^h; the two negative controls | 0 failures; controls: values 2 = 2 and 9 = 9 | true as typed | none |
| 8.1(b) `Grade.scaleValue_lt_scaleValue` | toy scale h = f = 2, T = 5, N = 2^(B(2)) | 57,600 ordered pairs, 12,768 satisfy the hypothesis, 0 fail the conclusion (recomputed) | true as typed | none |
| 8.2 | g = g′ = (0, 0, 0, 3); B(i), N at a scale | 9 = 3·3; v(0, 0, 1, i) = iT; v(0, 10⁶, 0, 1) = B(1)^(10⁶) = B(10⁶) | holds | none |

Elaborated types: the worker's record of the 38 elaborated types was compared with the README statements for the six theorems and for `IsDisk`, `IsPanel`, `totalArea` and `request`; `[Fintype V]` is present on the three that need it, and no binder is missing. I ran no Lean.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes (head 665c444) | yes | derivability, monotonicity in w, k, A, cost 0 of inputs and constants |
| 1.1 | BooleanCircuitsAndBitArithmetic §1.5 | yes (head 9cb6560) | yes | derivations over a basis, the Circuits bullet; B_r is defined in its Conventions |
| 1.2 | BooleanCircuitsAndBitArithmetic §§1.3, 1.4 and 1.5 | yes | yes | exact gate counts; the Laws bullet |
| 1.5 | BooleanCircuitsAndBitArithmetic §1.5 | yes | yes | the Pullback bullet |
| 1.5 | NoPatchRuleByDiagonalization §1.4 | yes | yes | the word presentation |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | standard presentations |
| 2.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | |z| ≤ 2^n on n + 2 bits; repeating the top bit |
| 2.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | word presentation fast at every k ≥ #I |
| 2.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | easy functions |
| 2.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 3.1 | BooleanCircuitsAndBitArithmetic §4.2 | yes | yes | as for 2.1 |
| 3.2 | BooleanCircuitsAndBitArithmetic §5.1 | yes | yes | 2n gates over B_r, r ≥ 3, stated for n ≥ 1; n = 0 needs no gate |
| 4.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | emissions and their monotonicity |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | the zero charge at cost 0 |
| 4.4 | NoPatchRuleByDiagonalization §1.4 | yes | yes | at most k slots, amounts at most 2^k |
| 4.6 | NoPatchRuleByDiagonalization §§1.4 and 3.1 | yes | yes | e(μ) and the rows of a soup |
| 4.6 | ArithmeticTensorPricesPartII §8.1 | yes (head 571f6d5) | yes | fast soups, exponents bounded by 2^k, charges as at most k point charges |
| 5.2 | BooleanCircuitsAndBitArithmetic §3.1 | yes | yes | unique solution of the gate equations |
| 5.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | fastness |
| 6.3 | NoPatchRuleByDiagonalization §§3.2 and 3.4 | yes | yes | local rules with integer weights, smallness; slabs, size, width, value |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | "within size and width" |
| 6.5 | NoPatchRuleByDiagonalization §2.1 | yes | yes | flows, disks along any list, panels with b ≥ 0 terminals; it states no identity of the area form |
| 7.2 | BooleanCircuitsAndBitArithmetic §3.5 | yes | yes | the pairwise form with n + s ≥ 1 and q ≥ r; input columns of one bit there, q repeated bits here |
| 8.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), N |
| 8.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | the same |

The sections cited in comparisons only (BooleanCircuitsAndBitArithmetic §§3.3, 3.4, 5.3, 5.4, 5.5, 6.1, 6.3, 7.1, 7.2, 7.3 and its Layer 9; NoPatchRuleByDiagonalization §§3.5 and 4.1) exist and say what the comparisons report: 6n² − 8n + 3 in §6.1 and in §6.3; only the strict signed comparison in §5.5; payloads of at least one bit in §7.3; the two two's-complement encodings and their tests in §7.2; (GA) in §4.1.

Dependency check, on the package as it stands:

    depcheck: 73 roadmaps, 280 edges, 0 problem(s)

Sections check, on the package as it stands:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalization (#7807 at 665c444); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
    sections: 0 finding(s) against eb98a10cfc45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line.

## Verified sound

- Declarations read: 38 of 38 in `Suggested.lean` (6 theorems, the rest definitions and structures with real bodies; no `sorry` in a definition, no `set_option`, no `lemma`, imports are Mathlib modules only). Headline theorems of the README: 5.2, 6.4, 7.2, 7.3, 8.1(a), 8.1(b); all six are stated, none through a stand-in. No padding found: 8.1(b) follows from 8.1(a) by the three inequalities of its route, not by one tactic, and it is the filed form.
- Targets read: 37 of 37 sections, every line of the README (855 lines).
- Locators verified: 338 of 338 declaration names of OAI26lib given in the README are declared in the file named, at commit 25d68c0 (12 files). About 50 stated costs were compared with the statements of those declarations (DSLLogic, DSLArithmetic, DSLLift, DSLGrid: among them `Fast.option` 3k + 1, `Fast.sum` 3(k + l) + 5, `fast_fin` (⌈log₂ m⌉ + 3)·3, `fast_signed` 7n + 37, `Low.sub` k + l + 3n, the lookup cost, the image test of 7.4, `Codec.Fast.slab` with (b + k + 6)⁴ and w + 10, `JointPairs.lift`, `JointPairs.realize`, `BoundCore.dom` and `lt_of_dom`): all agree.
- Checks tested: 46 of the 49 Checks recomputed or redone by hand (table above); none false, none vacuous; two remarks (C01, C02). The three not recomputed are listed below.
- Sibling citations checked: 25 needs citations (table above) and 13 comparison citations, against the heads named.
- Library claims at the pins: `Int.testBit` in `Batteries/Data/Int.lean`, `Nat.ofBits` in `Batteries/Data/Nat/Basic.lean`, `Nat.clog` in `Mathlib/Data/Nat/Log.lean`; Tau Ceti has `Combinatorics/ComparatorNetwork` and `Computability/AlgebraicCircuit` and no Boolean circuit, derivation, presentation, port map or slab.
- Ownership: searched the roadmaps on main and the open heads for grid realisations, equation systems, pairwise lifting, the slab theorem, the order of monomials and grids as panels. One second owner found (R01); the other hits are unrelated subjects (equation systems over free groups, a smooth slab theorem, Hensel's pairwise lifting). No declaration of `Suggested.lean` has the fully qualified name of a declaration of a roadmap I could read: the restated objects of NoPatchRuleByDiagonalization are in this roadmap's namespace, with the same bodies.
- Policy: the pull request changes only this package's folder and its reports; no pull-request number, process narrative or machine path in the README or the Lean file; every section has a locator or is a definition with one.
- Filed text: 8 sections compared; departures: R01.

## Not verifiable

- The Check of 6.2 (three consistent rows among 2^12) and the Check of 5.3 (a fourth row) were not recomputed by machine: the three gates are not specified (C02). The statement of 6.2 itself was checked through its route.
- The Check of 6.5 on a basis of flows for n, m ≤ 2 was not recomputed; the identity was checked by hand on the instances in the table.
- `Suggested.lean` was not elaborated in this pass; its types were read from the worker's elaboration record.
- What Parts V, IX and X are to apply (Downstream consumers): the texts of those parts were not opened.
- The proofs of the formal library were not built or checked; only its statements were read.

## Filed text

| filed section (board issue 40748) | where | status |
|---|---|---|
| §1 (a)–(h), Check | 1.1(b), 1.2–1.8, Checks; the circuit reading of the filed Conventions is 1.1(a) | same |
| §2 (a)–(d), Check | 2.1–2.4 | same |
| §3 (a)–(e), Check | 3.1–3.5 | same |
| §4 (a)–(f), Check | 4.1–4.6 | same; Part I §5 follows to NoPatchRuleByDiagonalization §3.1 and ArithmeticTensorPricesPartII §8.1 |
| §5 (a)–(c), Check | 5.1–5.3 | same |
| §6 (a)–(d), Check | 6.1–6.4 | same, except "a panel by Part II §7", restated as 6.5 instead of cited: R01 |
| §7 (a)–(d), Check, Comparison, the addition to BCBA §3 | 7.1–7.4; the addition is cited: BooleanCircuitsAndBitArithmetic §3.5, which states it with the same hypotheses | same |
| §8 (a), (b) | 8.1(b) and the Remark of 8.2 | same; R02 asks for the Remark in other words, with the same content |

Beyond the filed text: 8.1(a) (the order in a tower, of which the filed lemma is the case at a scale), 8.2 (grade arithmetic), 6.5 (R01), further Checks, and the Lean statements.

## Source issues

- none

## Copyright, licences and scope

Source independence: 15 passages compared with 1 source (OAI26lib, in 9 of its files), 2 following the source clause by clause (R02), the others not shared; largest share OAI26lib, 37 of 37 source locator lines (338 declaration names); contents compared with OAI26lib's files: independent (Layers 1 and 2 each draw on DSL.lean and DSLLogic.lean, Layers 5 and 6 divide DSLRealize.lean, Layer 6 joins DSLGrid.lean and DiskBasic.lean; the order 1 → 2 → 3 → 4, 1 → 5 → 6 and 1 → 7 is forced by the needs lines).

Research link: It supplies the cost calculus, the slab theorem and pairwise lifting to the diagonal argument of NoPatchRuleByDiagonalization (OpenAI formal library, 2026), whose planned consumers state, given named inputs, the Tate conjecture for divisors on surfaces over finite fields and finiteness of Ш over function fields; rests on the README's Summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math at 25d68c0, unrefereed; read from the file headers), which carries 5.2, 6.4, 7.2, 7.3, 8.1(b). Field: mathematics (Boolean circuits). Source author differs from the pull request's. Lowest rung: Mathlib alone.

## For the human reviewers

- **Ownership.** Grids as panels and the area identities are stated both here (6.5) and in the open NoPatchRuleByDiagonalizationPartII (§§1.1, 5.2), each naming the other as citer. R01 asks this package to cite Part II; the converse needs a change to Part II.
- **Licence.** In `Suggested.lean`, `AgreesPairwise`, `Presentation.row`, `exists_helpers_agreesPairwise_iff`, `exists_slab` and `Grade.Precedes` agree in statement, partly in binder names, with `JointPairs`, `view`, `lift`, `Codec.Fast.slab` and `BoundCore.dom` of openai/math (Apache-2.0).
- **A statement wider than its source.** 8.1(a), the order of monomials in a tower, generalises the library's lemma `BoundCore.lt_of_dom`, stated there at a scale only; it has no other source, and its proof is the route written in 8.1.
- **Licence.** `sources.toml` records the publisher's repository file under the class `author-page`; the source is unrefereed and machine-written, as the README says.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0c389ab218512e52c35e0f8bb5846ca46e92c10b", "job": "RT-NoPatchRuleByDiagonalizationPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
