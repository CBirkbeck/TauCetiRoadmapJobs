# Review of PressureLawsAndTaggedPacketsPartVII (pull request #8434 at 5d7b690)
**Verdict:** accepted

**Summary.** Accepted. I recomputed the routes, constants and Checks of all twelve sections and they hold. Every locator I checked in the manuscript and its formal library is where the README says, and every supplier citation resolves to a section of Parts I, V or VI that states what is used. There is one small correction, to the pull-request description, which implies that `Suggested.lean` states something when it declares nothing; there are no format notes. One fact is left for the human reviewers: the four layers correspond one to one to the four files of the formal library.

## C01 — The description says the Lean file states definitions and theorems, while `Suggested.lean` declares nothing

A reader of the description expects headline statements in the Lean file, and does not learn that none of the four headline theorems can be stated at the pins. The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti". At this head, `Suggested.lean` holds only its module docstring and an empty namespace. Its docstring explains that neither library has stages, games or fuel. A suggested wording: "`Suggested.lean` states no declaration: none of the four headline theorems is statable at the pins, which have no stages or games, and its docstring names each one and what it lacks."

## Verified sound

| statement | instances tried | values computed (README side / other side) | result | change |
| --- | --- | --- | --- | --- |
| Conventions: knives, Bound witness | (1/2, 0.1), (0.6, 0.1) at r = 1; ℚ(i) | lo, hi = 0.4, 0.6 and lo + hi = 1.2; abs(σ(1+i)) = 1.414 ≤ e; N((1+i)/2) = 1/2, not integral | holds | none |
| 1.1 tie, Near, (b)–(d) | d = (1/2, 0.1), r_p = 1, a = 0.3, b = 0.7; r = 0, r < 0 | select(x,y) = 0, select(y,x) = s_p(yx), tie 0; Near(0,0) true; lo(r) > hi(r) for r < 0; library Knife.near, tie_port same hypotheses | holds | none |
| 1.1 Check "Why t = 1/2" | (0.6, 0.1), (0.4, 0.1), r = 1 | lo, hi = 0.5, 0.7: b = 0.6 in band; lo, hi = 0.3, 0.5: a = 0.6 gives b = 0.4 in band; (1−t+η) ≥ t+η iff t ≤ 1/2 | holds | none |
| 1.2 transport, differences, scalars | (d) a = b = 2; (c) bilinearity | Tied(2x, 2y, 4z); a linear law would force 2·s_p z = 0, false in char ≠ 2; tie(x−x′,y)+tie(x′,y−y′) = tie(x,y)−tie(x′,y′) | holds | none |
| 1.3 diagonal lemma (headline) | Step 1 identity; ℤ, ϖ = 2, k = 1; ϖ = 4, k = 0 | tie(x,x) = tie(u,u)+tie(v,v)+2tie(u,v); 16 ∈ 8ℤ, 4 ∈ 4ℤ; 2 ∈ ℤ, 4 ∈ 4ℤ, 2 ∉ 4ℤ; library Knife.diagonal: twice, strict, V.On z | holds; Lean: not statable (no stages) | none |
| 1.4 ties in a live game | C = 1, g = 32; C = 1, g = 2; pair rule | 35 ≤ 64 = 2Cg; C(g−1) = 1 < 2 fails; 2/e ≈ 0.736 ≤ 1; library Game.tie width a + b + 2Cg | holds | none |
| 2.5 layers, Pure, Pure.tie | B_n = A; B_n = {0}; ℤ₃; exact level l | four laws hold for both; twice fails at n = 0, u = 1 (2 ∉ 3ℤ₃); exact level Ll forced; P = B_Ln, V = B_(2Ln+1), W = B_(Ln+1) | holds | none |
| 2.6 rows, log bound, doubling | η = 1/8, r = 1, a = 3/8, 5/8; knife (1/2, 0.45) | abs(log 0.75) = 0.288, log 1.25 = 0.223 ≤ 0.5; log 10 = 2.303 > 1.8; 4η + ε − 8ηL ≤ ε − 4ηL iff L ≥ 1 | holds | none |
| 2.7 power lemma at 2 (headline) | L = 1, 2, 4, 8 | costs 4, 8, 16, 32·e^(−g); widths w, 2w+2Cg, 4w+6Cg, 8w+14Cg; doublings 7 ≤ 8, 13 ≤ 16, 25 ≤ 32; ties 3, 8 | holds; Lean: not statable | none |
| 3.8 prefix relation, of_rows, quiet | L = 4, m = 2, tint (1,1,ϖ,ϖ); L = 0 | c_i·tint_i² = 1, ϖ, ϖ², ϖ³; empty family, y = 0 ∈ T(0, r_o); 4e^(−256) ≤ e^(−128) | holds | none |
| 3.9 decoding, recovery (headline 3.9(c)) | ℤ₂ with ϖ = 2, 4, 1; L = 2 sums | step holds for 2, fails n = 1 (ϖ = 4), n = 0 (ϖ = 1); 4 + 2·4 = 12 level 2, 4 + 2·1 = 6 level 1; L(n+1)+j ≥ Ln+1+i as i < L | holds; Lean: not statable | none |
| 3.10 prefix code, (a), (b) | g = 32, C = 1, W = 0, L = 1, 2, 4 | log cost −254.6 (L = 1), t = 267.09 and −262.93 (L = 4); slack 544, 588.48; 4L^(−7)e^(−8g) ≤ e^(−4g) | holds | none |
| 4.11 integral signals, prefix fuel, (c)–(e) | ℚ(√2), (√2−1)^n; ℚ(i), ϖ = 1+i; L = 4, m = 2; (m, L) = (1, 4) | conjugate abs (1+√2)^n unbounded; 1.414 ≤ e^0.347; exponents (0,1,0,1); Scale fails, 4 > 2; library Fuel.integral uses only m ≤ L, dyadic | holds | none |
| 4.12 seed transaction (headline 4.12(b)) | ε = 1, e^(−1), e^10; L = 4, ε = 10^(−3); z = 1 + i | g_ε = 32, 33, 22; e^(−128) ≈ 2.6·10^(−56); 42.29 ≤ 898.7; e^(−33) ≈ 4.7·10^(−15); har 2 and 0, (4+0)/2 = 2 | holds; Lean: not statable | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, ports, points, rates |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | P·Q ⊆ V |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge, Le ports; s_p(1) = 0 |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | forms, All ⇒ Hardy, 1.5(d) expansion |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | 2.7(b) rate r_p, 2.7(c) regimes |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | ideal ports |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ⊤ All |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge(0) closed under differences |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | form property |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | selector in the tie |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | ports closed under horizontal cuts |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | 1.2(b) port of all slices |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | split, Lt/Gt products, location, slab criterion |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | selector form property |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | selector |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages of watches |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | two tasks under Get, c + 1 ≤ a, b |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | Cuts_d |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | 3.11(a) products, differences, monotone |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | 3.12(c) width a + b + Cg |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues 2.3(e) |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ports |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | 1.3(d) closure of "lies on" |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | knives |
| 2.6 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, hues |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ports |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge(0) scalar, 1.3(a) |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks, windows, Like |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | knives |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | composition, finite families, positive watch values |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | knife (1/2, e^(−g)) |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | widths |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ideal ⇒ scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | closure of "lies on" |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | T(m, r) scalar ports, Like sums |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hue |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | sums of elements lying on a port |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like |
| 3.10 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | finite families, weakening |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | 4.8(b) wide mode |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Bound scaling, n ≤ e^(b−a) |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel, C ≥ 1 |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale |
| 4.11 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Get |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | 4.8(b) admissible, 4.8(c) tint |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Width: finite range |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel |
| 4.12 | PressureLawsAndTaggedPackets §1.10 | yes | yes | cube bounds abs(σ(y)) |
| 4.12 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale, Cube |
| 4.12 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | weakening in the cost |

Downstream use: the seed transaction 4.12(b) (Part X's seed gate, per the Downstream consumers), 11 clauses: K a number field → Mathlib `NumberField`; ϖ ∈ O_K → Mathlib `NumberField.RingOfIntegers`; prefix fuel (C, W), constant B → 4.11(b), with Fuel → PressureLawsAndTaggedPacketsPartVI §3.12; live game → PressureLawsAndTaggedPacketsPartV §2.4(a)–(b); Scale → PressureLawsAndTaggedPackets §2.9; 0 < ε ≤ 1 and D ≥ B → reals; O_K-valued x_i, p_i → 4.11 preamble; Cube(w) → PressureLawsAndTaggedPackets §2.9, with Arch K and har_σ → its Conventions; Win → PressureLawsAndTaggedPacketsPartV §2.4(a); Prefix at g_ε with multipliers 1 → 3.8(a), 4.12(a); every watch of the scope → PressureLawsAndTaggedPacketsPartV §2.4(a).

Downstream use: the integral prefix code 4.11(c) with the multipliers 4.11(d) (PressureLawsAndTaggedPacketsPartIX §4.11(a)), 10 clauses: prefix fuel → 4.11(b); live game → PressureLawsAndTaggedPacketsPartV §2.4; Scale → PressureLawsAndTaggedPackets §2.9; g ≥ 32 → real; bounds at σ ∈ Arch K → PressureLawsAndTaggedPackets Conventions; multipliers with n ≤ L → 4.11(c) hypothesis; tint → PressureLawsAndTaggedPacketsPartV §4.8(c) and 4.11(d); Get(g + 1) → PressureLawsAndTaggedPacketsPartV §2.4(a); output bound with β(C, W) → 3.10; Prefix → 3.8(a). Part IX's contract for 4.11(c) matches it clause by clause.

Downstream use: decoding a prefix relation 3.9(d) (PressureLawsAndTaggedPacketsPartX), 8 clauses: layers → 2.5(a); hue → PressureLawsAndTaggedPacketsPartV §2.3(e); Decode → 3.9(a); Prefix → 3.8(a); congruence mod h → PressureLawsAndTaggedPacketsPartVI §1.6(a); Level → 2.5(a); Pure in the specialize clause → 2.5(b); conclusion → 3.9(b)–(c).

- Source locators checked against the text: 12 sampled sections. OAI26RHE: Definitions 3.116 and 3.117 and Lemma 3.118 (p. 246); Example 3.119 (p. 247); "Selecting frequencies above the mean" (pp. 247–249); "Exact divisibility" (p. 249); 3.6.8, "Multiplying the order at a prime P" (p. 259) and "Encoding the initial digits" (pp. 259–260); Definition 3.128 (p. 262). OAI26lib at 25d68c0: Tie, Crown, Prefix, Lane and Analytic/Hartley.lean, every declaration named in the 12 Locators lines found.
- Library declarations elaborated by `#check` at the pin: Mathlib `NumberField.Embeddings.finite_of_norm_le` (NumberTheory/NumberField/InfinitePlace/Embeddings.lean), `Real.log_le_sub_one_of_pos` and `Real.log_zero` (Analysis/SpecialFunctions/Log/Basic.lean), `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean), `AddValuation.map_add_of_distinct_val` (RingTheory/Valuation/Basic.lean), `NumberField.RingOfIntegers`, `Filter.atTop`, `Filter.Eventually`. The pinned Tau Ceti has no stage, knife or game carrier (only unrelated private `Stage` structures).
- Cross-roadmap citations resolved: 53 Needs citations (table above), plus the citations in prose of PressureLawsAndTaggedPacketsPartV §§2.5 and 4.9, PressureLawsAndTaggedPacketsPartIII §4.10, PressureLawsAndTaggedPacketsPartVIII 1.2(a), PressureLawsAndTaggedPacketsPartIX §§4.10–4.11, RankAndOrderOfVanishing §4.1, PDE §7.3, DispersiveHarmonicAnalysis §2.2, EntropyAndSourceCoding §2.1 and TypeTwoComputability §0.2, each found at main or at its open head.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 111 roadmaps, 506 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 962782003c3a`. The README has no gap wording; nothing changes outside the folder; `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Elaboration: `lake env lean` on `Suggested.lean` printed nothing, since the file has no declarations and so no `sorry`. No `#check` comparison was possible. The docstring's claim that nothing is statable holds: no carrier for stages, games or fuel exists at the pins or in a `Suggested.lean` on main.
- Filed text: 13 sections compared (§§1–13 with the preamble, (R1)–(R5) and "Why it matters for the library", board issue 40973); departures: none. The citations follow the texts to their current ids (Part I §8 → PressureLawsAndTaggedPackets §2.9; Part V §§3, 4, 8 → its 2.3, 2.4, 4.8; RankAndOrderOfVanishing §5 → §4.1). The classification of §8 is carried as the first red-team round corrected it ("the manuscript's and the library's"), which Definition 3.128 bears out. Beyond the filed text, I checked the routes of 3.10(b), 4.11(e) and 4.12(c), and the Checks and witnesses.
- Overlap check: read PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartXI (open, by vocabulary); no roadmap on main is close by vocabulary; PressureLawsAndTaggedPacketsPartVI is closest by results. Nothing is shared: Parts V, VI, VIII, IX and XII cite this roadmap for the tie, the power lemma at 2, Pure, the prefix relation, prefix fuel or the seed transaction, and none of them owns any of these.

Source independence: 21 passages compared with 2 sources: OAI26RHE at its nine locators, OAI26lib at the statements and docstrings of Tie, Crown, Prefix, Lane and Hartley, set against README passages of 1.1, 1.3, 2.5, 2.6, 2.7, 3.8, 3.9, the comparison and the Lean docstring. Nothing is shared beyond formulas, declaration names and runs of at most seven words in the restatement of Lemma 3.118 ("on P, the field and the basis"). Largest share: OAI26lib, 12 of 12 Locators lines (OAI26RHE in 7). Contents compared with OAI26RHE 3.6.4–3.6.9: independent. Layers 1–4 match OAI26lib's files Tie, Crown, Prefix and Lane in order, an order that the needs force (2.5 on 1.2–1.3, 2.7 on 1.4, 3.8 on 2.5–2.6, 3.10 on 2.7, 4.11 on 3.10); see the human reviewers.

Research link: Layers 1–2 are the formal library's form at the prime 2 of the power lemma (Lemma 3.118) of OpenAI (2026, unrefereed), Layers 3–4 that of its encoding of initial digits (3.6.8); they feed the seed and perturbation gates behind that collection's results on elliptic L-functions. Rests on the README Summary and OAI26RHE pp. 246–262, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics and of importance and fit: all four headlines are proved declarations of github.com/openai/math at 25d68c0 (`Knife.diagonal`, `Crown.make`, `Decode.recover`, `Fuel.seed`), from its unrefereed manuscript, which builds on its tensor geometry. Field: number theory. No cited author or owner matches the pull request's author.

## Not verifiable

- Whether the formal assembly behind TateShafarevichFiniteness, which the Summary names as an end goal, uses this family's packet estimates. The filed text says it does; the roadmap on main does not mention the family, and I did not trace that assembly in OAI26lib.

## Source issues

- none

## For the human reviewers

- Layers 1–4 match OAI26lib's files Gate/Tie, Crown, Prefix and Lane.lean one to one, in order and in scope. The needs force the order, and the filed text (board issue 40973) fixes this division and the numbering §§1–13 that other parts cite.
