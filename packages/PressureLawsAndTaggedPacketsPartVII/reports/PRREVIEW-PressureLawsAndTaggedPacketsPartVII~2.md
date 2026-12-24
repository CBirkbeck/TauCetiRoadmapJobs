# Review of PressureLawsAndTaggedPacketsPartVII (pull request #8434 at 5d7b690)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and an independent recomputation of the routes, constants and Checks of all twelve sections found no false or unsupported statement. Every sampled locator in the manuscript and in its formal library is where the README says, and every supplier citation resolves to a section of Parts I, V or VI that states what is used. There are two small corrections, both to the pull-request description, and no format notes. One fact is left for the human reviewers: the four layers correspond one to one to four files of the formal library.

## C01 — The description says the Lean file states definitions and theorems, while `Suggested.lean` declares nothing

This is the previous review's C01, not repaired: the description still reads "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti", and under Validation "the targeted Lake build succeeds with `sorry` as the only warning". At this head `Suggested.lean` holds its module docstring and an empty namespace, and elaborates with no warning at all, so a reader expects headline statements in Lean and does not learn that none of the four is statable at the pins.

A wording that would be right: "`Suggested.lean` states no declaration: none of the four headline theorems is statable at the pins, which have no stages or games; its docstring names each one and what it lacks. The file elaborates with no warning."

## C02 — The description says t = 1/2 is "the only centre where they localise"; the README shows only that the proof of localisation fails elsewhere

In the summary block, under "Approach and generality", the sentence "Ties sit at t = 1/2, the only centre where they localise" reads as a theorem that ties do not localise at other centres. The README does not state that: the Check "Why t = 1/2" of 1.1 (line 83) computes, for the knives (0.6, 0.1) and (0.4, 0.1), a leg that is not near while the other leg falls in the band [lo, hi], and concludes that "no law of the selector makes the tie" vanish there. That is the failure of the route of 1.1(c), not a non-vanishing statement.

A wording the README supports: "Ties sit at t = 1/2, where lo(r) + hi(r) = r makes them localise; at other centres the argument fails."

## Verified sound

| statement | instances tried | values computed (README side / other side) | result | change |
| --- | --- | --- | --- | --- |
| Conventions: knives, Bound, Fuel | (1/2, 0.1), (0.6, 0.1), (0.4, 0.1) at r = 1; ℚ(i); Fuel | lo + hi = 1.0, 1.2, 0.8; abs(1 + i) = 1.414 ≤ 2.718; N((1 + i)/2) = 1/2; 10⁶ + D ≤ C with D ≥ 1 gives C ≥ 10⁶ + 1 | holds | none |
| 1.1 tie, Near, (b)–(d) | d = (1/2, 0.1), r = 1, a = 0.3, b = 0.7; a = 0.7, b = 0.3; r ≤ 0; unit | select pair (0, s_p(yx)) and (s_p(xy), 0), tie 0 both ways; lo(−1) = −0.4 > hi(−1) = −0.6; tie(1, 1) = 0 − 0 − 0; library near, tie_port same hypotheses | holds | none |
| 1.1 Check "Why t = 1/2" | (0.6, 0.1): a = 0.4; (0.4, 0.1): a = 0.6 | b = 0.6 ∈ [0.5, 0.7]; b = 0.4 ∈ [0.3, 0.5]; (1 − t + η) ≥ t + η iff t ≤ 1/2, (1 − t − η) ≤ t − η iff t ≥ 1/2 | holds | none (C02 is about the description) |
| 1.2 (a)–(d) | (c) by bilinearity; (d) a = b = 2 | tie(x − x′, y) + tie(x′, y − y′) = tie(x, y) − tie(x′, y′); Tied(2x, 2y, 4z), a linear law forces s_p(2z) = 0 | holds | none |
| 1.3 diagonal lemma (headline) | Step 1 identity; c ≠ 0 of either sign; ℤ with ϖ = 2, k = 1 and ϖ = 4, k = 0 | tie(x, x) = tie(u, u) + tie(v, v) + 2tie(u, v); Lt(c)·Lt(c) ⊆ Lt(2c), 2c ≠ 0; 16 ∈ 8ℤ, 4 ∈ 4ℤ; 4 ∉ 8ℤ; 2² ∈ 4ℤ, 2 ∉ 4ℤ; library diagonal: V, W arbitrary ports | holds; not statable in Lean (no stages) | none |
| 1.4 ties in a live game | C = 1, g = 32; C = 1, g = 2; pair rule | width a + b + C(g + 1) + 2: 35 ≤ 64; C(g − 1) = 1 < 2; 2e^(−(g+1)) = 0.736e^(−g) ≤ e^(−g); library Game.tie: a + b + 2Cg | holds | none |
| 2.5 layers, Pure, (c) | B_n = A; B_n = {0}; ℤ₃; L = 1; L = 0 | all four laws hold in both; 2·1 ∉ 3ℤ₃; Pure(1, p, p): 1·n = n; (c): P, Q, V, W = B_(Ln), B_(2Ln), B_(2Ln+1), B_(Ln+1) match twice at 2Ln, strict at Ln | holds | none |
| 2.6 rows, (b)–(d) | η = 1/8, r = 1, a = 3/8, 5/8; knife (1/2, 0.45); L = 1 | abs(log 0.75) = 0.2877, log 1.25 = 0.2231 ≤ 0.5; log 10 = 2.3026 > 1.8; 4η + ε − 8ηL ≤ ε − 4ηL iff L ≥ 1; radii ε − 4η, ε − 8η, ε − 16η | holds | none |
| 2.7 power lemma at 2 (headline) | L = 1, 2, 4, 8; indices at L = 2 | costs 4, 8, 16, 32 e^(−g); widths w, 2w + 2Cg, 4w + 6Cg, 8w + 14Cg (2A + 2Cg checked); 7 ≤ 8, 13 ≤ 16, 25 ≤ 32; (0,0), (1,0), (1,1); ties 3, 8 | holds; not statable | none |
| 3.8 prefix relation, (b), (c) | L = 4, m = 2, tint (1, 1, ϖ, ϖ); L = 0; L = 1, g = 32 | c_i·tint_i² = 1, ϖ, ϖ², ϖ³; empty sum 0 ∈ T(m, r_o); centre log r_o − log L + log L = log r_o; 4e^(−256) ≤ e^(−128) | holds | none |
| 3.9 decoding, recovery (headline 3.9(c)) | ℤ₂, ϖ = 2, 4, 1; sums at L = 2; step inequalities | ϖ = 4 fails at n = 1, ϖ = 1 at n = 0; 1 + 2(−1) = −1 level 0; 4 + 8 = 12 level 2; 4 + 2 = 6 level 1; L(n + 1) + j ≥ Ln + 1 + i and Ln + j ≥ Ln + 1 + i for j > i | holds; not statable | none |
| 3.10 prefix code (a), (b) | g = 32, C = 1, W = 0, L = 1, 2, 4 | t = 256, 267.09; log cost −254.61, −262.93 ≤ −33; slack 544, 588.48 ≥ log L; 4L^(−7)e^(−8g) ≤ e^(−4g); b − a = 16C(g + log L) + LW(g + log L − 1) + L(g + log L) | holds | none |
| 4.11 (a)–(e) | ℚ(√2), (√2 − 1)^n; ℚ(i), ϖ = 1 + i; L = 4, m = 2; (m, L) = (1, 4); m = 0 | conjugate abs (1 + √2)^n unbounded; 1.414 ≤ e^0.3466; n = (0, 1, 0, 1); 4 > 2·1; abs(σϖ^n) ≤ e^(nW) ≤ e^(LW); β ≥ 17, B ≥ 17000 | holds | none |
| 4.12 seed transaction (headline 4.12(b), (c)) | ε = 1, e^(−1), e^10; L = 4, ε = 10^(−3); z = 1 + i | g_ε = 32, 33, 22; e^(−128) = 2.6·10^(−56); 42.29 ≤ 898.7; e^(−33) = 4.7·10^(−15); har = 2 and 0, (4 + 0)/2 = 2; log 4 = 1.386 ≤ 2 gives 2e^X ≤ e^Y/2 | holds; not statable | none |
| Comparison with the manuscript | items 1–7 against Lemma 3.118, Example 3.119, 3.6.8 | ε < 1/10, δ ≤ 1, width Pw + C log(2/(εδ)); cost Lβ, width Lw + C·L·log(2/β), level min_i(P·l_i + i): as the manuscript has them; radius drop 4ηL from L to 2L | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, ports, rates, points, "lies on" (2.3(d), (e)) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | P·Q ⊆ V |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge, Le ports; 1 of rate 0; s_p(1) = 0 |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | All ⇒ Hardy; forms closed under slice, difference, flip; doubles 1.5(d) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | 2.7(b) rate r_p; 2.7(c) the two exact regimes |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | ideal ports |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ⊤ is All |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge(0) a port |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | form property |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | selector in the tie |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | ports closed under horizontal cuts |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | 1.2(b): port of all slices |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | split, Lt/Gt products for c, d ≠ 0, location, slab criterion |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | form property for the selector |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | selector a form |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages of watches |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Get(a), Get(b), c + 1 ≤ a, b give Get(c) of both |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | Cuts_d |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | 3.11(a): products, differences, monotone; modes of any field |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | 3.12(c): width a + b + Cg, g ≥ 32, e^(−g) ≤ η |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, 2.3(e) |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ports, ⊤ and ⊥ |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | 1.3(d): closure of "lies on" |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | knives |
| 2.6 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, hues |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ports |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge(0) scalar, 1.3(a) |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks All, product law, On ⇒ Window, smaller radius |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | knives |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | always-true predicate, composition a + b ≤ c, finite families, positive watch values |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | (1/2, e^(−g)) is a knife |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | widths |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ideal ⇒ scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | closure of "lies on" |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | T(m, r) scalar ports; Like and sums |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hue |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | sums and differences of elements lying on a port |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like symmetric, transitive; s_p x − s_p y ∈ h |
| 3.10 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | finite families, weakening in the cost |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | 4.8(b): wide mode |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Bound scaling; n ≤ e^(b − a) |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel, C ≥ 1 |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale(m, L, a): m ≤ L, L a power of 2 |
| 4.11 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Get |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | 4.8(b) admissible, active; 4.8(c) tint |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Width: finite range, admissible values |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(wide, C) |
| 4.12 | PressureLawsAndTaggedPackets §1.10 | yes | yes | squares of har at σ and σ̄ sum to 2abs(σ(y))² |
| 4.12 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale, Cube |
| 4.12 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | weakening in the cost |

Downstream use: the seed transaction 4.12(b) (the seed gate of PressureLawsAndTaggedPacketsPartX, per the Downstream consumers and PressureLawsAndTaggedPacketsPartV §4.9), 11 clauses: K a number field → Mathlib `NumberField`; ϖ ∈ O_K → Mathlib `NumberField.RingOfIntegers`; prefix fuel (C, W) with constant B → 4.11(b), Fuel → PressureLawsAndTaggedPacketsPartVI §3.12; live game → PressureLawsAndTaggedPacketsPartV §2.4(a)–(b); Scale → PressureLawsAndTaggedPackets §2.9; 0 < ε ≤ 1, D ≥ B → reals; O_K-valued x_i, p_i → 4.11 preamble; Cube(w) → PressureLawsAndTaggedPackets §2.9, with Arch K and har_σ → its Conventions; Win → PressureLawsAndTaggedPacketsPartV §2.4(a); Prefix at g_ε with multipliers 1 → 3.8(a), 4.12(a); every watch of the scope → PressureLawsAndTaggedPacketsPartV §2.4(a). In Lean: not statable, no carrier for games or stages at the pins; no statement could be written against them.

Downstream use: the integral prefix code 4.11(c) with the multipliers 4.11(d) (PressureLawsAndTaggedPacketsPartIX 4.11(a)), 10 clauses: prefix fuel → 4.11(b); live game → PressureLawsAndTaggedPacketsPartV §2.4; Scale → PressureLawsAndTaggedPackets §2.9; g ≥ 32 → real; bounds at σ ∈ Arch K → PressureLawsAndTaggedPackets Conventions; multipliers with n ≤ L → 4.11(c) hypothesis; tint → PressureLawsAndTaggedPacketsPartV §4.8(c) and 4.11(d); Get(g + 1) → PressureLawsAndTaggedPacketsPartV §2.4(a); output bound with β(C, W) → 3.10; Prefix → 3.8(a). Part IX's statement of prefix fuel and of the constant 1000(16C + W + 1) agrees with 4.11(b).

Downstream use: decoding a prefix relation 3.9(d) (PressureLawsAndTaggedPacketsPartX), 8 clauses: layers → 2.5(a); hue → PressureLawsAndTaggedPacketsPartV §2.3(e); Decode → 3.9(a); Prefix → 3.8(a); congruence mod h → PressureLawsAndTaggedPacketsPartVI §1.6(a); Level → 2.5(a); Pure in the specialize clause → 2.5(b); conclusion → 3.9(b)–(c).

- Earlier findings: the previous review had no finding and one small correction, C01 (the description's sentence on the Lean file); not repaired, raised again as C01. The folder has no change since that review.
- Source locators checked against the text: the 12 sampled sections. OAI26RHE: 3.6.4 with Definitions 3.116, 3.117 and Lemma 3.118 (p. 246); Example 3.119 and "Selecting frequencies above the mean" (p. 247); "Exact divisibility" (p. 249); 3.6.8, "Multiplying the order at a prime P" and "Encoding the initial digits" (pp. 259–260); Definition 3.128 (p. 262). OAI26lib at 25d68c0: Tie.lean, Crown.lean, Prefix.lean, Lane.lean read in full and Hartley.lean at norm_le_har and abs_har_le; every declaration of the 12 Locators lines found, with the hypotheses and constants the README states (2Cg, 4L·e^(−g), 16C + W + 1, 1000·budget, 0.9·Lε, 32 − log ε).
- Library declarations elaborated by `#check` at the pin: `NumberField.Embeddings.finite_of_norm_le` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean), `Real.log_le_sub_one_of_pos` and `Real.log_zero` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean), `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean), `AddValuation.map_add_of_distinct_val` (Mathlib/RingTheory/Valuation/Basic.lean, with min), `NumberField.RingOfIntegers` (defined for every field). The pinned Tau Ceti and Mathlib have no stage, knife or game carrier of this kind (only unrelated structures named Stage).
- Cross-roadmap citations resolved: the 53 Needs citations of the table, and in prose PressureLawsAndTaggedPacketsPartV §§2.5 and 4.9, PressureLawsAndTaggedPacketsPartIII §4.10, PressureLawsAndTaggedPacketsPartVIII 1.2(a), PressureLawsAndTaggedPacketsPartIX §§4.10–4.11, RankAndOrderOfVanishing §4.1, PDE §7.3, DispersiveHarmonicAnalysis §2.2, EntropyAndSourceCoding §2.1, TypeTwoComputability §0.2, each found on main or at its open head. PressureLawsAndTaggedPacketsPartX is a package on the board with a filed text and no README yet; it is named only as a consumer.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 111 roadmaps, 506 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 962782003c3a`. No gap wording in the README; nothing changes outside the folder; `metadata.toml` has `topic = "math.NT"` and `core = true`, right for number theory.
- Elaboration: `lake env lean` on `Suggested.lean` printed nothing (no declaration, so no `sorry`); no `#check` comparison of signatures and no one-tactic probe apply. The docstring's claim that none of the four headlines is statable holds: stages and games exist in no pinned library, and stating them would need the scenes, actions and tripods of other roadmaps.
- Filed text: 13 sections compared (§§1–13 with the preamble, (R1)–(R5) and "Why it matters for the library", board issue 40973); departures: none. Citations follow the texts to their current ids (Part I §8 → PressureLawsAndTaggedPackets §2.9; Part V §§3, 4, 5, 8 → its 2.3, 2.4, 2.5, 4.8; the statement P of RankAndOrderOfVanishing → its §4.1). The classification of §8 is carried as corrected by the first red-team repair ("the manuscript's and the library's"), which Definition 3.128 bears out. Beyond the filed text: 3.10(b), 4.11(e), 4.12(c), the Checks and witnesses, the bound B ≥ 17000; all recomputed.
- Overlap check: read PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartXI (open, by vocabulary); no roadmap on main is close by vocabulary; PressureLawsAndTaggedPacketsPartVI is closest by results; nothing shared. Parts V, VI, VIII, IX and XII name this roadmap as the owner of the tie, the power lemma at 2, Pure, the prefix relation, prefix fuel and the seed transaction, and a search of all open roadmaps for Tied, Decode, the seed transaction and the power lemma at 2 found no second statement of them.

Source independence: 20 passages compared with 2 sources (OAI26RHE at its nine locators; OAI26lib at the statements and docstrings of Tie, Crown, Prefix, Lane and Hartley, against README 1.1, 1.3, 2.5, 2.6, 2.7, 3.8, 3.9, 4.12, the comparison and the Lean docstring), none shared beyond formulas, declaration names and runs of at most seven words in the restatement of Lemma 3.118; largest share OAI26lib, 12 of 12 Locators lines (OAI26RHE in 7); contents compared with OAI26RHE 3.6.4–3.6.9: independent; Layers 1–4 match OAI26lib's files Tie, Crown, Prefix, Lane in order, an order the needs force (2.5 on 1.2 and 1.3, 2.7 on 1.4, 3.8 on 2.5 and 2.6, 3.10 on 2.7, 4.11 on 3.10); see the human reviewers.

Research link: Layers 1–2 are the formal library's form at the prime 2 of the power lemma (Lemma 3.118) of OpenAI (2026, unrefereed), Layers 3–4 that of its encoding of initial digits (3.6.8); they feed the seed and perturbation gates behind that collection's results on elliptic L-functions. Rests on the README Summary and OAI26RHE pp. 246–262, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics and of importance and fit: all four headlines are proved declarations of github.com/openai/math at 25d68c0 (Knife.diagonal, Crown.make, Decode.recover, Fuel.seed), read there. Field: number theory. No cited author or owner matches the pull request's author.

## Not verifiable

- Whether the formal assembly behind TateShafarevichFiniteness, which the Summary names as an end goal, uses this family's packet estimates: the filed text says so, the roadmap on main does not mention the family, and that assembly of OAI26lib was not traced.

## Source issues

- none

## For the human reviewers

- Layers 1–4 match OAI26lib's files Gate/Tie.lean, Crown.lean, Prefix.lean and Lane.lean one to one, in order and in scope. The needs force the order, and the filed text (board issue 40973) fixes this division and the numbering §§1–13 that other parts cite.
