<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43522#issuecomment-7989003683 -->
Review (claude) of 4d349f1

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (the statements and proofs at the manuscript locators above, and the docstrings of Shares, Sharing, Tokens, Vocabulary and Perturb), none shared beyond three quoted section titles; largest share OAI26lib, 11 of 17 locators; contents compared with OAI26lib (the file list of its folder Sharp/Gate): the 11 sections lie over 7 files in the files' import order, the four layers and their names are the roadmap's own and are those of the filed text, so no one-to-one mapping; compared with the manuscript's 3.6.5–3.6.16: independent.

**Research link:** Layers 3 and 4 are the formal counterparts of the token lemma (Lemma 3.121) and the perturbation lemma (Lemma 3.138) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed preprint), prerequisites of its gate step; rests on the README's comparison paragraphs and OAI26RHE 3.6.5, 3.6.14, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: all four headlines are declarations of github.com/openai/math (Sharp/Gate, read; no `sorry`), sourced only by that repository and an unrefereed preprint. Field: mathematics (number theory). No source author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. Every statement of the eleven sections was recomputed (all inequalities of the routes, all 31 Checks), compared with the filed text clause by clause, and compared with the declarations of the formal library and the pages of the manuscript at their locators; nothing false, weakened or unsourced was found. There are seven small corrections and one format note, none blocking; the most important for the next stage is that the four suppliers PressureLawsAndTaggedPacketsPartV–PartVIII are still filed targets without a README, so their section numbers are expectations (C01), which a human must take into account when ordering this roadmap.

No previous review exists and no maintainer note was left for this roadmap.

## C01 — The numbering of Parts V–VIII is stated as a fact, and their citations carry no section sign, although none of the four has a README yet

A reader of the Conventions ("The other parts number section N of Layer k as k.N, as here", line 21) and of the supplier contracts takes `PressureLawsAndTaggedPacketsPartV 2.4`, `PressureLawsAndTaggedPacketsPartVI 3.11` and so on for sections that can be opened. They cannot: Parts V, VI, VII and VIII are packages on the board that hold a filed text and a triage only; none is on main, in an open pull request or in the merge order. I resolved every such citation against the filed texts of those four parts instead (their layer lines give Part V: §§3–5 in Layer 2, §§8–9 in Layer 4; Part VI: §§1–6, 7–8, 9–13; Part VII: §§5–7 in Layer 2, §§8–10 in Layer 3, §§11–13 in Layer 4; Part VIII: §§1–2, 3–5, 6–8), and each cited section states what is used here (list under "Verified sound"). So the ids are right as expectations, and nothing is unowned.

Two small changes make the text say this. In the Conventions, say that the ids of Parts V–VIII are the ones their filed sections are expected to take (section N of Layer k as k.N). And on the `*Needs:*` lines and in the Dependencies paragraphs write these citations with the sign (`PressureLawsAndTaggedPacketsPartV §2.4`, `PressureLawsAndTaggedPacketsPartVI §§3.11 and 3.12`) as soon as the four parts exist as roadmaps: I confirmed on a copy that the section check reads the unsigned form of a roadmap it knows (an unsigned citation of a nonexistent section of PressureLawsAndTaggedPackets is reported as unresolved), and that it reports the Part V–VIII citations as unresolved names once one of them is signed, so today the check simply does not see these edges. The package stage should re-resolve all of them against the READMEs of Parts V–VIII as they then stand.

## C02 — The Summary states the lane theorem without four of its hypotheses

The Summary's last headline (line 12) reads as if a prefix fuel and a valid layout sufficed. Theorem 4.11(d) also asks that G be live, that Scale(m, L, a) hold, that 32 ≤ A ≤ g, and that Vocabulary(A, m, L, address, R(address)) hold for every address with t_A ≥ A; without the last the boosts of 4.11(b) do not exist. Add these to the sentence ("in a live game, for Scale(m, L, a), 32 ≤ A ≤ g and a response table R giving a vocabulary at every address with t_A ≥ A, …").

## C03 — Four `*Needs:*` lines omit a section their statement or route uses

An implementer scheduling by the needs lines would miss these edges, which today are reached only through other sections. Fuel(focus σ, C) is a hypothesis of 1.2(e), 1.3(b) and 3.9(d)–(e), but PressureLawsAndTaggedPacketsPartVI 3.12 is not on the needs lines of 1.2 (line 74), 1.3 (line 96) or 3.9 (line 265). The route of 4.11(b) bounds the slot inputs by allowance(A, t_τ, i or thin_τ), defined in 2.6(a), and 2.6 is not on the needs line of 4.11 (line 328). Add the two items (and to the matching Dependencies paragraphs).

## C04 — The convention on junk values says counts 0 occur only in 3.7(b)–(c), but they also occur in 2.6 and 3.7(d)

The filed text says this of the quantities of its §4 (radius, precision, Center); the design widened it to "2.4–2.6" (line 27). In 2.6(b) the gap inequality evaluates shape(n_j) at n_j = 0 (the Check's allocation (1, 1, 0) does), 2.6(c) is stated for every k ∈ ℕ, and 3.7(d) asks a width cost(A, t, thin, n(s)_j) also where n(s)_j = 0, where bonus(0) uses log 0 = 0. I checked that each statement is true there: shape(0) = 0; thin, cost(A, t, thin, 0) = −t − A·t²/10 ≤ −t = tokError(0, A, t, thin); not thin, both are 0; and in 3.7(d) the difference is 0, which has every width. Only the sentence is off: say "of 2.4" as filed, or name 2.6(b)–(c) and 3.7(d) among the places where a count may be 0.

## C05 — In the first Check of 1.2, "any β ≥ 10^29·C·ρ − c" must also be nonnegative

For c > 10^29·C·ρ the bound is negative, and a negative β is not allowed by 1.2(a); for instance c = 10^29·C·ρ + 1 and β = −1 satisfy the Check's wording and not the definition. The conclusion (constant children are allowed at every budget) is right: write "any β ≥ max(0, 10^29·C·ρ − c)" (line 78).

## C06 — Section 3.6.14 of the manuscript runs to page 280, and two of the facts cited from it stand there

In the comparison paragraph of 4.11 (line 324) the proof is located in "3.6.14 (pp. 278–279)". The bounds quoted for the two ranges (slot errors at most e^(Ct) and token errors at most e^(Cmt) in Far, slot errors at most e^(−A₂g/2) in Top) are at the foot of p. 279 and the top of p. 280 (OAI26RHE lines 14276–14281), and the section ends on p. 280 where 3.6.15 begins. Write "pp. 278–280". Definitions 3.139 (p. 278) and 3.140 (p. 279) are located correctly.

## C07 — The convention on formal statements promises Lean statements whose carriers belong to Parts V and VI

The Conventions (line 31) say that the companion Lean file states the sharing theorem 2.5(c), the product of live games 3.9(a), the vocabulary theorem 3.9(d) and the token lemma 3.8(b), "the parts of the stage calculus they need" being restated there as simple definitions. Those statements need games and live games, stages with hues and tracks, modes, widths and Fuel (which is defined through the digit supply of Part V): the objects of PressureLawsAndTaggedPacketsPartV 2.3, 2.4, 4.8 and PressureLawsAndTaggedPacketsPartVI 1.6, 3.11, 3.12, not a few simple definitions, and a second declaration of them here would give those objects two owners. The arithmetic headlines (2.4(b), 2.4(d), 2.5(a), 2.6(b), 2.6(e)) are statable against Mathlib with the real-valued definitions of 2.4(a) and 2.6(a). For the package stage: state those, and name the token lemma, the vocabulary theorem and the lane theorem in the module docstring as not statable at the pins, with the missing carriers; and reword the convention so that it describes the plan, not a file (there is no Lean file at this stage).

## N01 — The reference entry for the library reads as a map from files to sections

"Restated: Gate/Correction.lean (1.1–1.3), Gate/Shares.lean (2.4), …" (line 420) repeats what the Locator lines already give; "Cited:" with the file list would do, and would not suggest that the plan is the library's file list.

## Adversarial table

Values are my own computations; "PV", "PVI", "PVII", "PVIII" abbreviate the four supplier parts, read in their filed texts.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) | g = 32, C = 1 | three selectors at g + 2 = 34: e^(−34) ≤ 0.01; S = Σa + 34; s_1 + s_2: S + 1; s_0 + (…): S + 2; d: S + 3 = Σa + 37 ≤ Σa + 64; general 2C + 3 ≤ Cg ⇔ C(g − 2) ≥ 3 | holds | none |
| 1.1(b) | g = 32, C = 1 | each term Σa − β + 2·34 = Σa − β + 68; sum of three: + 2 → Σa − β + 70 ≤ Σa − β + 128; pairing 34, 34 → 33, then 33 ≤ 34 → 32 | holds | none |
| 1.1(c) | g = 32, C = 1; x = 0 | PVI §13(b): a + C(g + 7)·6 = a + 234 ≤ a + 320; 42C ≤ 4Cg ⇔ g ≥ 10.5 | holds | none |
| 1.2(c) | ρ = 32, C = 1 | reads at 10^14ρ: + 10·10^14 = 10^15·Cρ; batch 3 ≤ e^(9·10^13·32 − 1); 10^25ρ ≤ B_j − 1 = α_j + 10^26ρ − 1; d₀: ΣB − β + 4·10^14Cρ; word of length 2: + 2C(10^14ρ + 3); total Σα − β + (3·10^26 + 6·10^14)Cρ + 6C ≤ c − 10^29Cρ + … ≤ c − 10^12ρ (margin ≈ 9.97·10^28·Cρ) | holds | none |
| 1.2(d) | K = ℚ, wide and focus | −1/2 ∈ ℤ[1/2], abs 1/2 ≤ e^0; −1/2 ∉ ℤ | focus needed, as stated | none |
| 1.2(e) | ρ = 32 | pages ≤ e^(10^12ρ) ≤ e^(10^13ρ − 2ρ); sum of ≤ e^(10^12ρ) signals of width c − 10^12ρ has width c | holds | none |
| 1.2 Check 1 | c = 10^29Cρ + 1, β = −1 | satisfies the Check's wording, violates β ≥ 0 | wording slip | C05 |
| 1.3(b) | ρ = 32 | folio at ρ + 1 = 33; pair of 2ρ = 64 → 63; chain needs 63 ≥ ρ + 1 = 33; result Get(32) | holds | none |
| 1.3 Check | x positive, x² = 1 | e_o(x³) − 3·sel(x, 1) = e_o(x) − 3e_o(x) = −2e_o(x); (−2)^(−1) returns e_o, 1/2 returns −e_o | pins the sign | none |
| 2.4(b) | s = (1/2, 1/2, 0), k = 2; s = (0.95, 0.05, 0), k = 2; k = 101 | f = 0, ρ′ = 1, n = (1, 1, 0); second: 0.05 ≥ 1/50, n = (1, 1, 0), 1 ≤ 50·0.05·2 = 5, abs(1 − 1.9) = 0.9; (k − 2)/50 ≥ k/100 ⇔ k ≥ 4; n_l − s_l·k ∈ (−2.9, 4] | holds | none |
| 2.4(a) | k = 0, k = 1; (1, 0, 1) for (1/2, 1/2, 0) | k = 0: n = 0 allowed; k = 1: n_j ≤ 0.99 forces total 0; (1, 0, 1): n_2 = 1 > 50·0·2 | Checks true | none |
| 2.4(d) | t = 32 | third: 50·e^(−3200) < 1; fourth: 200/n_j·(n_j/50) = 4, and 10^5/k + 200/n_j ≤ 10^5/n_j ⇔ n_j/k ≤ 0.998; fifth: e^(−95t) ≤ 10^(−5)k^98, e^(−5t)/(10^5k²) = (ρ_k/1000)·(1/(100k)) ≤ (ρ_k/1000)(s_j/2), 1.002·0.99 = 0.99198 | holds | none |
| 2.5(a) | t = 32, k = 1 | h = 100002, δ = 10^(−3)e^(−160), 2h/δ ≈ 2.0·10^8·e^160 ≈ e^179.1 ≤ e^640; general 2000hk·e^(5t) + 1 ≤ 4·10^9·k·e^(5t) | holds | none |
| 2.5(c) | t = 32, k = 1; n = 1 | g = 320: e^(−320) ≤ e^(−32)/2; 1/k − 1/(k + 1) ≥ 1/(2k²); #S ≤ e^(20(t + log k)) ≤ e^(90(t + log k)); base cost 0 | holds | none |
| 2.6(b) | (34, 33, 33) of 100; (1, 1, 0) of 2 | 100 − (5.831 + 2·5.745)/2 = 91.34 ≤ 94.99; 0.5 + 0.5 + 0 + 0.0014 ≤ 2 − 0.7071 = 1.2929; 1.003·√0.99 = 0.99797 | holds | none |
| 2.6(c) | A = t = 1000; k = 0 and 1 | thin: 1 − 10^9 ≤ e^(−1000)/2 − 1000 − 10^8; not thin: 100001 ≤ 500000; k = 0 thin: −t − At²/10 ≤ −t | holds | C04 (wording) |
| 2.6(d) | C = 1, A = t = e^(10^6) | not thin: 10^31(t + log k) ≤ 2·10^31·t√k ≤ At√k/1000 needs A ≥ 2·10^34; thin, log k ≥ 10t: 10^32·k^(1/4) ≤ e^(−t)√k/1000 ⇔ k^(1/4) ≥ 10^35e^t, and k^(1/4) ≥ e^(2.5t); thin, log k < 10t: 1.1·10^32·Ct ≤ 10^(−4)At ⇔ A ≥ 1.1·10^36·C; log 0.99 = −0.01005 | holds | none |
| 2.6(e) | (1, 1, 0) of 2, not thin | α = (At/2, At/2, 0), β = 0: At + 10^31C(t + 0.693) ≤ 1.2929·At | holds | none |
| 2.6(f) | Center(1, a) | abs(a) ≤ 100002 < 10^6 | holds | none |
| 3.7(b) | t = 32 | 1.001·e^(−160) ≤ e^(−128) | holds | none |
| 3.7(c)–(d) | n(s)_j = 0 with s_j = 0 | child v, count 0: Sound at (0, a + 0); difference 0 has width −β; Spare from 2.4(d) third law | holds | none |
| 3.8(a) | k = 1; k = 2 with s = (1/2, 1/2, 0) | leaf: u = e^a ∈ [1/A, A]; children counts (1, 1, 0), Center(1, a − log 2): abs(a − log 2) ≤ 2 + 5·10^4 ≤ 100002 | holds | none |
| 3.8(b) | v ∈ {0, 1}; back′ = (y + 1)/2 | 1 − 2v ∈ {1, −1}; back(1) = 0, back(−1) = 1; width of −2(x − v): allowance + 1; y − v = (−2)^(−1)(y′ − (1 − 2v)) by expansion; back′ exchanges the bits | holds | none |
| 3.9(a) | empty family; one factor; push twice | empty type, one state, no watch, Step vacuous; push(push(w, f), f′).e(x) = w.e(x ∘ f′ ∘ f) | holds | none |
| 3.9(d)–(e) | address with t_A < A; Arch K empty | (e) asks nothing there, any R serves; no address exists | holds | none |
| 4.10(e) | L = 1; L = 2, g = 32, C = 1 | z_l + Bg; v_d + 64 and v_d + 2e^(−32) | Checks true | none |
| 4.11(a) | C_f = 1, W = 0 | β = 17, B_f = 17000; L·z_l + 17L(g + log L) ≤ L·z_l + 17000L(g + log L) | holds | none |
| 4.11(b) | one token, slot u | x_false(u) − β_τ = c_u·noise: bound e^(−At²) or e^(100t) = allowance(A, t, thin_τ); x_true(u) − β_τ = c_u(goal − centre): e^(−At²) = allowance(A, t, true); window at o: 0 ≤ radius(t_τ, m) | holds | none |
| 4.11(c) | both values of special | r(msg ω) + Σ c_τ(y_τ − β_τ)(ω) = Σ c_τ y_τ(ω) by Σ c_τ bit_τ = r | holds | none |
| 4.11(d) | n_K = L = 1 | e^(−g−1) + e^(−g)/2 = 0.868·e^(−g) ≤ 0.9·e^(−g); general 0.4 + 0.5 | holds | none |
| 4.11 Check (multipliers) | m = 1, L = 2 | tint = (1, ϖ), n = (0, 0); general n = j for j < m, n = j − m for j ≥ m, both ≤ L | holds | none |
| Summary, lane headline | against 4.11(d) | four hypotheses absent | incomplete | C02 |

## Verified sound

- **Principles.** No route-specific shortcut (the restriction to the prime 2 and one embedding is the filed scope, said in the Scope section with what is left out); no roadmap re-planned; no upward or cyclic supply; no copied passage; no algorithm; the design has no Lean file, so no `sorry`'d data and no `set_option`.
- **Sources, all eleven sampled sections.** OAI26lib: every declaration named on the eleven Locator lines exists in its file at commit 25d68c0 (Correction.lean: triform, triform_diff, read6, Allows, Watch.Reads.fix, correct_one, Width.half, correct_folio, Correct, Game.correct; Shares.lean 14 names; Sharing.lean 3; Reserve.lean 19; Tokens.lean 18 with allowance; Vocabulary.lean 10; Perturb.lean 16; Layout.lean tokError), and the seven restated files and Layout.lean contain no `sorry`, `admit` or `axiom`. Statements compared with the Lean signatures: Allocation (four clauses), precision, radius, Center, pay, centers, Through, share, Sound (three clauses), grow_sign, Game.grow, Watch.push, Game.product, Request, Vocabulary, vocabulary, responses, Supply, Upshot, Front, frontWidth, Sized, targetWidth, front, boost, perturb, triform, triform_diff, Allows, correct_one, correct_folio, Correct, Game.correct: all agree with the README, hypotheses and constants included. OAI26RHE: 3.6.5, Definition 3.120 and Lemma 3.121 on p. 250; Lemma 3.122 on p. 251; the proof of the token lemma on p. 254; 3.6.8 on p. 257; Lemma 3.138 on p. 276; 3.6.14 and Definition 3.139 on p. 278; Definition 3.140 on p. 279; 3.6.15 on p. 280; 3.6.16 on p. 282; the README's descriptions of these passages (the two versions and two cases, the bit identity, the grid, the polynomial at each node, the Taylor step, Far and Top, the bridge datum, the specialisation, the three claims of 3.6.15, the energy bound) match the text. One page range is short (C06). No locator was flagged by the author as unverified.
- **Supplier citations.** PressureLawsAndTaggedPackets §2.9 (Scale, Cube) and §2.10 (designs, with M, I, b_i, w_i, prec_i, centres, goals, pad, v) read at the head of its open pull request: both state what 4.10–4.11 use. Parts V–VIII read in their filed texts (C01): Part V §4(c) has the chaining rule (c + 1 ≤ a), pairs, batches (n ≤ e^(a−b)) and finite families of Win; §8(c) has Supplies, tokError, tint, addresses, response tables, admissible noise, Feed with its normal and special bounds, and validity with the prefix, tokens, budget, booster and output clauses in the form used; Part VI §3(d), §6, §11(a) (sum of two: a + 1; #s ≤ e^(b−a); constants; integer signals), §12 (C ≥ 1) and §12(c) (a + b + Cg), §13(b) (a + C(g + |u| + 1)|u|); Part VII §5(b), §8(a), §11(b)–(d) (β = 16C + W + 1, B = 1000β, the bound exp(Lw + βL(g + log L)), the multipliers); Part VIII §1(a), (b), (d), (f), §3(a) (a resolution is a real ρ ≥ 32), §5(a), (c) (size 10^25ρ, cut words of length 6), §6(a) (length 2), §7(a) (Spare, Replaces, Funded), §8(a)–(c) (at most e^(10^12ρ) pages, Eval and its laws, Get(ρ + 1) in characteristic 0).
- **Library names at the pin.** `Real.log_le_sub_one_of_pos` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean), `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean), `Nat.floor_le` and `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean), `NumberField.RingOfIntegers` (Mathlib/NumberTheory/NumberField/Basic.lean), `Module.finrank` (Mathlib/LinearAlgebra/Dimension/Finrank.lean): all present. The README has no backticked name of its own.
- **Duplication audit.** A search by object (token lemma, triform, response table, width potential, product of games, perturbation gate) over the roadmaps on main and the open roadmap pull requests finds no match; the pinned Tau Ceti has none of these objects; the plan has no gaps and no supplier addition. No open pull request changes this roadmap, drops an id it cites, or defines one only in a revision.

Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartVIII (scope sections; no list of roadmaps on main or by results was non-empty); nothing shared: designs, Scale and Cube are owned by PressureLawsAndTaggedPackets and cited here; the tiles, slots and stages of ArithmeticTensorProductFormulaPartVII are objects of a protocol calculus with other definitions.
- **Supplier order.** Dependency check, output: `candidate: PressureLawsAndTaggedPacketsPartIX is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)` and `depcheck: 91 roadmaps, 373 edges, 0 problem(s)`. Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd)` and `sections: 0 finding(s) against 0c62a49cb2cf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)` (the pull-request number is written out in words here). No UPWARD or CYCLE line. Neither check sees the edges to Parts V–VIII (C01). No needs line names Part X, XI or XII; the needs of the eleven sections are acyclic (1.1 → 1.2 → 1.3; 2.4 → 2.5, 2.6; 3.7 → 3.8 → 3.9; 4.10 → 4.11).
- **Completeness.** Every section has its hypotheses, a status, a locator and a needs line; every layer its Examples and Dependencies. All 31 Checks were evaluated: all true except the wording of one (C05), and each separates the definition from a named wrong variant or pins a constant. The layers are named by their mathematics; their order is forced within each layer's chain above, and Layers 1 and 2 are independent of each other.
- **Headline theorems.** From the Summary: the correction theorem 1.3(b), the payment theorem 2.6(e), the token lemma 3.8(b) with the vocabulary and response-table theorems 3.9(d)–(e), the lane theorem 4.11(d). There is no Lean file at the design stage; what the package can state is under C07. This lane does not elaborate Lean, and nothing was elaborated.

Downstream use: the lane theorem 4.11(d) (named by the consumer PressureLawsAndTaggedPacketsPartX for its perturbation game), 12 clauses: number field → Mathlib; live game, Win → Part V §4; design → PressureLawsAndTaggedPackets §2.10; layout and validity → Part V §8(c); input → 4.10(c); Scale → PressureLawsAndTaggedPackets §2.9; prefix fuel and B_f → Part VII §11(b); 32 ≤ A ≤ g → stated; Vocabulary → 3.9(c); targetWidth → 4.10(e); Cube → PressureLawsAndTaggedPackets §2.9; Upshot with μ_w, X_w → 4.10(b)–(c).

Downstream use: the response table 3.9(e) (consumer: the constants of the gate step), 6 clauses: characteristic 0 → stated; Fuel(focus σ, C) for all σ → Part VI §12; reserve → 2.6(a); 1 ≤ m ≤ L ≤ 2m → stated; response table and address → Part V §8(c); Vocabulary → 3.9(c).

Downstream use: the token lemma 3.8(b) (the filed text's subject), 9 clauses: characteristic 0, live game → Part V §4; Fuel → Part VI §12; reserve(C) ≤ A ≤ t → 2.6(a); m, L → stated; flags → stated; bit → Conventions and 3.8; slots → Layer 3 opening; allowance → 2.6(a); width and tokError → Part VI §11 and Part V §8(c); Sound → 3.7(a).

Filed text: 11 sections compared, with the scope, conventions, classification and status paragraphs (board issue 40990); departures: none. Each of §§1–11 is carried with every clause, constant, quantifier and status (T1 throughout; §11(d) "proved in the collection's Lean development"); the citations of Part I §8 follow that text to PressureLawsAndTaggedPackets §§2.9 and 2.10, where it now stands; the end goal of "Why it matters for the library" opens the Summary. Beyond the filed text the design adds the Checks, the sentence that an embedding forces characteristic 0, the universe remark for products, PressureLawsAndTaggedPacketsPartVI 2.7 and a few further supplier sections on needs lines, and "a Witt vector" in the list of what no section uses; all are true.

Source independence: 14 passages compared with 2 sources (the statements and proofs at the manuscript locators above, and the docstrings of Shares, Sharing, Tokens, Vocabulary and Perturb), none shared beyond three quoted section titles; largest share OAI26lib, 11 of 17 locators; contents compared with OAI26lib (the file list of its folder Sharp/Gate): the 11 sections lie over 7 files in the files' import order, the four layers and their names are the roadmap's own and are those of the filed text, so no one-to-one mapping; compared with the manuscript's 3.6.5–3.6.16: independent.

Research link: Layers 3 and 4 are the formal counterparts of the token lemma (Lemma 3.121) and the perturbation lemma (Lemma 3.138) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed preprint), prerequisites of its gate step; rests on the README's comparison paragraphs and OAI26RHE 3.6.5, 3.6.14, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: all four headlines are declarations of github.com/openai/math (Sharp/Gate, read; no `sorry`), sourced only by that repository and an unrefereed preprint. Field: mathematics (number theory). No source author matches the pull request's author.

## Not verifiable

- The READMEs of PressureLawsAndTaggedPacketsPartV, PartVI, PartVII and PartVIII: they do not exist yet. Their filed texts were read instead (C01).
- That the formal library builds: it was read as text, as the README says; "proved in the collection's Lean development" rests on the declarations having proof terms and the files containing no `sorry`, `admit` or `axiom`. The proofs use the library's own tactics, which were not examined.
- Elaboration: not available in this lane, and the design has no Lean file.
- Ownership against the open pull requests was checked by search over their READMEs and Lean files at their heads, not by reading each roadmap.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Order: the suppliers PressureLawsAndTaggedPacketsPartV–PartVIII are board packages with a filed text and no design; the dependency check places this roadmap after PressureLawsAndTaggedPackets only. It should enter the merge order after those four.
- Licence: the design restates, statement by statement, a formal library under Apache-2.0 (github.com/openai/math, lean/LICENSE; the filed text notes an unfilled copyright placeholder) and keeps its predicate names (Allows, Correct, Sound, Vocabulary, Upshot).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4d349f1ccab2dda278f07484aa8a3eaa1daba0d1", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartIX", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
