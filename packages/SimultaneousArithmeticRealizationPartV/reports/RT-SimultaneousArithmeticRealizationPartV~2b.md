<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45734#issuecomment-8082894330 -->
Red team round 2 pass b (claude) of 139f977

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources (OAI26TSF: Theorem 9.27 and its data paragraph, Theorem 9.6, Lemma 9.7, Definitions 9.29–9.30, the linear-image passage, the repetition-count passage; OAI26BSD: Proposition 3.43; OAI26lib: Curtain, Audience, Run and Trip/Ready), none shared beyond titles quoted as names and formulas (longest common run 7 words, around the bound e_14); largest share OAI26lib, 34 of about 55 locators; contents compared with OAI26lib through its folder names only (it has no table of contents) and with OAI26TSF Sections 9.4–9.5: independent, the order of the layers being forced by the Needs lines (2.12 needs 1.3; 3.14 needs 1.6, 1.7 and 2.12; 4.17 needs 3.13; 5.21 needs 3.16 and 4.17). 28 of the 32 library files cited were not read.

**Research link:** 5.24(c) is the formal counterpart of Theorem 9.27 of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (preprint, 2026), which Proposition 3.43 of OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (preprint, 2026) cites; this rests on both texts, read at those locators, and on the README's Summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the headline is `audience` and `fullAudience` of openai/math (EllipticRank/Gate/Curtain.lean and Gate/Audience.lean, read at commit 25d68c0); its manuscripts are unrefereed OpenAI preprints of 2026. Field: mathematics (number theory). No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Source independence:** 12 passages compared with 3 sources (OAI26TSF: Theorem 9.27 and its data paragraph, Theorem 9.6, Lemma 9.7, Definitions 9.29–9.30, the linear-image passage, the repetition-count passage; OAI26BSD: Proposition 3.43; OAI26lib: Curtain, Audience, Run and Trip/Ready), none shared beyond titles quoted as names and formulas (longest common run 7 words, around the bound e_14); largest share OAI26lib, 34 of about 55 locators; contents compared with OAI26lib through its folder names only (it has no table of contents) and with OAI26TSF Sections 9.4–9.5: independent, the order of the layers being forced by the Needs lines (2.12 needs 1.3; 3.14 needs 1.6, 1.7 and 2.12; 4.17 needs 3.13; 5.21 needs 3.16 and 4.17). 28 of the 32 library files cited were not read.

**Research link:** 5.24(c) is the formal counterpart of Theorem 9.27 of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (preprint, 2026), which Proposition 3.43 of OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (preprint, 2026) cites; this rests on both texts, read at those locators, and on the README's Summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the headline is `audience` and `fullAudience` of openai/math (EllipticRank/Gate/Curtain.lean and Gate/Audience.lean, read at commit 25d68c0); its manuscripts are unrefereed OpenAI preprints of 2026. Field: mathematics (number theory). No source author matches the pull request's author.

**Summary.** Accepted: no finding; two small corrections and one format note, none blocking. Each finding and correction of the first round is repaired at this head, and no repair introduced an error. I then read all 909 lines of the README and the 57 lines of the Lean file again, recomputed every inequality among the scales, and opened each of the 58 supplier sections on the Needs lines at its supplier's head; all exist and state what is used. The parent roadmap's sections remain unverifiable (see `## Not verifiable`).

## The first round's remarks at this head

| remark | what it asked | at this head | status |
| --- | --- | --- | --- |
| pass a, F01 (P2) | the Check "The error budget" of 5.23 bounded s² + 6s^5 by a constant and then by s | line 731: "s² + 6s^5 = s·(s + 6s^4) ≤ s·(10^(−6) + 6·10^(−24)) ≤ s, and ε ≤ s^(10^6) gives ε^16 ≤ s², so ε^16 + 6s^5 ≤ s² + 6s^5 ≤ s". Recomputed at s = 10^(−6) (10^(−12) + 6·10^(−30) ≤ 10^(−6)) and at s = 10^(−60000) (the factor s + 6s^4 is below 1) | repaired |
| pass b, F01 (P2) | the opening of Layer 2 said 2.9(b) and 2.11(b) take neither WAPI nor PrismAPI | line 281: "take neither WAPI nor an estate (2.9(b) and 2.11(b) take PrismAPI alone)". Checked against all twelve lettered statements of 2.8–2.12: estate at 2.8, 2.9(a), 2.10(b); estate and PrismAPI at 2.9(c), 2.10(d), 2.11(c), 2.12(a), (b); PrismAPI alone at 2.9(b), 2.11(b); neither at 2.10(a), 2.10(c), 2.11(a) | repaired |
| pass a, C01; pass b, C03 | 3.14(f) named no play, and 3.13 was missing from the needs of 3.14 | line 469: "for every shard r, every play q of t at r and every key k other than a table mark, the supplier of q at k (3.13) is steady at dust"; 3.13 is on the Needs line (482) and in the Dependencies entry (530); 3.13 needs nothing of 3.14 | repaired |
| pass a, N01; pass b, C02 | four supplier sections are cited by Checks alone | line 40 names the four and says they are listed in neither place; I matched every Check citation against its section's Needs line and found exactly these four | repaired |
| pass b, C01 | four computations at parameter values that no dial takes | the Checks of 1.3 (line 162), 2.10 (354), 2.11 (382) and the Examples of Layer 1 (271) are now stated for every dial; recomputed. The Check of 2.8 has a fifth value of that kind, see C02 | repaired, one sibling left |
| pass b, C04 | "every use of the award is under Rolling(t)" | line 57 excepts 3.13(a) and 3.16 and says why; the award of a pad is at most 0 with no hypothesis in SimultaneousArithmeticRealizationPartIV §2.7(d), and a near-winner is defined by the award itself in its §2.3 | repaired |
| pass b, N01 | remarks inside the Dependencies paragraphs | the negation in the entry of 4.19 now reads "need only 3.13 and 4.17 with these sections of the suppliers" (line 657), which the routes of 4.19(b) and (d) bear out; two "needs only" clauses stay | applied in part, as the repair says |

## C01 — The Scales bullet cites SimultaneousArithmeticRealization §1.1(e), which neither the supplier contracts nor the scope list name

A reader who goes from fact (D4) of the Conventions (line 45: "SimultaneousArithmeticRealization §§1.1(e) and 2.8", for the count of slots and labels of the stock) to the list of what this part takes from its parent finds no §1.1 there: "From TauCetiRoadmap.SimultaneousArithmeticRealization" (lines 832–834) lists §1.2, §1.6, §§2.7–2.11 and §§3.12–3.15, and the scope list (line 804) names "§§1.2, 1.6, 2.7–2.11 and 3.12–3.15". The bound "at most 1/ε stock slots" and "at most 1/ε pairs of a label and a slot" of (D4) is a step of the routes of 2.8, 2.11(b) and 2.11(c). Add §1.1, clause (e), to the first bullet of that supplier subsection and to the scope list, and to the Dependencies entries of 2.8 and 2.11, which carry this parent's sections.

## C02 — The Check of 2.8 still computes at a value that no dial takes

The Check "The page count at the extreme parameters" (line 298) puts n = 1, and the Examples of Layer 2 (line 410) call these "its extreme parameters". By (D2), n ≥ N ≥ G^10000, so n = 1 is no parameter of any dial; the first round's correction of this kind covered the Checks of 1.3, 2.10 and 2.11 and missed this one. The computation is right as the bound it stands for (the count decreases in n, so n ≥ 1 gives 2·ε^9898), and no result is touched. Write "with #(stock slots) ≤ 1/ε, n ≥ 1 and W ≥ ε^101 the bound is at most 2·ε^9898", and "the page count bound" in the Examples.

## N01 — Two shorthands for another roadmap in the Notation bullet

Line 48 has "those of ActivationOfProjectedProducts §§3.6–4.11; seats, batches and rosters those of its §§5.12–5.13" and "those of SimultaneousArithmeticRealizationPartIV §2.3, bills, invoices and pads those of its §2.7". Outside a Needs line this misleads no tool today, but a bare "§2.7" or "§5.12" reads as a section of this roadmap; write the roadmap's name before each.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| (D1)–(D5), leak | L = 10^6 (the least value (D1) allows); the dial of the text filed for the parent (board issue 41546, section 7) | s^k·H^j ≤ H^(j − 10^4·k) ≤ 1; ε ≤ s^(10^6) ≤ H^(−10^10); 2M/s ≤ 2M^(1 + 1/1000) ≤ M²; leak = H·ε·s^20 ≤ H^(1 − 10^10 − 200000) ≤ s^5 | hold | none |
| arm = 2/v | q = (1 − s^10)v; wrong model arm = 1/v | arm·q = 2 − 2s^10 ≥ 1; with 1/v it is 1 − s^10 < 1 | witness right | none |
| 1.1(a), (c) | null pile; full pile; the shape with no slots | 0 ≤ gain ≤ s^8·vol(a); gain ≤ vol − vol = 0; e = 0 = vol | hold; (a) is SimultaneousArithmeticRealizationPartIV §1.1(d) at f = 0 with x = y_h covering and y = σ·T x_h | none |
| 1.2(b) | T on pairs | (z, w − T u) + (T x, T u) = (z + T x, w) | identity holds | none |
| 1.3(d), (e), (g) | depths (0, 1, arm) and (−1, −1, −1) | 1 ≤ 2q/v; −1 ≤ −(1 − q) − q = −1; bid −2e − fuel, then −2e − fuel + fuel − credit = −2e − credit, then 0 ≤ −2e − credit + H_open | hold; the rebate is SimultaneousArithmeticRealizationPartII §3.6(d) with A = 0 | none |
| 1.3(f) | k = 1, k = arm | x − k·p_τ(C_h) = x + k·fuel − k·credit, bonus 0 in the cold mode | the secant bound of ActivationOfProjectedProducts §4.10(d) with A = gas@(−1), B = pair_h@0 | none |
| 1.3(h) | row 1 at any dial; wrong model rise(i) = 5i | 10N − 20N·ε² − 4 ≥ 10N − 5; with 5i the inequality asks 5i ≤ 5(i − 1) − … | holds; the wrong model fails | none |
| 1.3(i) | full pile; null pile | H(pair) ≤ 2·vol gives gain ≤ 0 = 1.1(c); gain ≤ arm·s^8·vol, weaker than 1.1 | consistent with 1.1 | none |
| 1.4 | full pile | 2·vol ≤ e(q) ≤ vol(a × a) = 2·vol | loot is full | none |
| 1.5(a), (c), (d) | I empty; n = 0; the signs of (d) | (a) is data processing with the covering pair (x_y, fog_W): ask + (e + H(fog + n)) − (e + Σe); (c): Σe + #I·δ − Σe; (d): 1.2(b) with u = fog_W, w = fog_W′ gives ask + (ask + #I·δ) + s^8·vol(dst) | hold | none |
| 1.6(b) | H = 10^6 with L = H | merit(stretch x) ≥ merit(p) + dust^8·g/2 − 2L·dust^48 and ≤ merit(p) + dust^64, so dust^8·g ≤ 2·dust^64 + 4L·dust^48; times H^16: 2·10^(−288) + 4·10^(−186) ≤ 1 | holds | none |
| 1.6(c) | #I = vol(dst) = H² | H^(−62) + H^(−79998) ≤ H^(−48) | holds | none |
| 1.7(c) | the triangle with x = T x_u, y = T x_w, z = x_z | H(T x_u + T x_w) ≤ (e + dust^8) + (e + dust^8) − e; 2·dust^8 + 2·vol/N ≤ dust^4 + vol/G^100 | holds; the two hinges are (u, z, f, +) and (w, z, f, −) | none |
| 2.8 | #slots = 1/ε, W = ε^101; fee at ε^100 instead | 2·(1/ε)·ε^10000/ε^101 = 2·ε^9898 ≤ ε^16; 2·ε^(−2) with the other fee | holds | C02 |
| 2.9 Check | ℤ/4 | valMinAbs: 0, 1, 2, −1 (the interval (−2, 2]); side 1 at width 0 admits −1 and not 3 | right | none |
| 2.9(c) | w = N^10, width = n·G | N^10 + n·G ≤ 2·H^10 ≤ 1/ε; #lanes = 2#D ≤ 2/s ≤ 1/ε | the side conditions of the dye property hold | none |
| 2.10(a) | b = 1, i = 2N − 1; b = N^10 | N^10/4 + (2N − 1)·N^8 + 1 ≤ (1/4 + 2/N)·N^10; (5/4)·N^10 > face; s^5/4 + 2N·s^6 ≤ (3/4)·s^5; ε^(−2)·bulk = e^(face + N/2 + 2·log(1/ε)) ≤ e^(N^10) | hold | none |
| 2.10(c), 2.11(b), (c) | n = 0, −1; the empty family; one glyph | 0 has the shade (0, 0); a glyph from 2.9(b) has side e^face ≤ bulk and fee 0; from 2.9(c) exactly (edge + 2ε, bulk, dyefee); at most 1/ε terms | hold | none |
| 2.12(a), (b) | b′ = b; b′ = b + ε^16 | e^(room(b, i))·(1 + e^(N^6 − N^8)) ≤ e^(room(b, i) + ε^16) since N^8 − N^6 ≥ 16·log(1/ε); (2/ε²)(2ε^8 + ε^16) = 4ε^6 + 2ε^14 ≤ dust^64 | hold; protection applies since ht(q) ≤ ht(p.x) and b_q = b + ε^16 | none |
| 3.13(b), (c) | twin against the pile all at a table mark; a script with no demands and no items | vol S = vol Pair/2; G^4 + 1/N ≤ M_I^4; M_I³ ≤ M_I^5 | hold | none |
| 3.14(a), (f) | volume M_I; nil key, demand, mask(u), mask(none) | s^8·M_I ≤ H^(−79999) ≤ dust; dust^8 ≤ dust; dust^64 ≤ dust; 0 ≤ dust | hold | none |
| 3.14(g) | a kit without traffic | rolling is traffic and the cap (SimultaneousArithmeticRealizationPartII §2.5(d)); the cap holds in every theater | (g) right | none |
| 3.16 | the two contexts of a demand | 1 and 1 + #noise ≤ 1 + M_I ≤ M_I^5 slots; award ≤ score − dust^8·ramp + dust^64 ≤ score + dust | holds | none |
| 4.17(d), 4.20 (13), (14) | d′ = 0; (d, d′) = (0, −1) | |d|·leak ≤ |d|·dust; |0 − (−1)|·leak = leak | the two clauses of readiness as SimultaneousFeasibilityOfPricesPartIII §2.6 writes them | none |
| 4.18 | sign −1 against +1; nil key; table mark | z_h = note_w − T_f note_z; rate 0 and bound dust; vol S + dust with rate vol S | holds | none |
| 4.19(b) | the sign of each term | score ≤ S + c gives L·e − 2L·toll − S − c ≤ ht; toll ≤ mean, e = H(x) | Pay as SimultaneousFeasibilityOfPricesPartIII §2.5 defines it | none |
| 4.20 | each of the sixteen clauses against the supplier's list | (1)–(16) matched one by one; (16) is asked for traces good for y + side, which are frames | holds | none |
| 5.22 | start{y}, G = 0 | p(y@(−1)) = −e(y); rebate gives e(y) ≤ H(horn) + H·leak | holds | none |
| 5.23 Check | s = 10^(−6); s = 10^(−60000) | see the first row of the table above | holds | none |
| 5.24(a), (d), Check | E′ = E; E(m′) = ∅ | identity; convexHull(∅) = ∅, so the one-ticket set {menu(m′)} has no table | hold; (d) is SimultaneousFeasibilityOfPricesPartIV §5.20 followed by SimultaneousFeasibilityOfPricesPartII §5.17(e) | none |

`Suggested.lean` declares nothing, so there is no signature to compare; its docstring names the four headlines of the README with the carriers each lacks, and the carriers named are where it says.

## Supplier citations of the Needs lines

Each row was opened at the head of the open pull request that adds the supplier; "found" gives the heading there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | (a) piles, e ≥ 0, ht ≥ 0; (b) null pile, e = ht = 0; (d) rolling = traffic and the cap e ≤ vol |
| 1.1 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) Hw, H₀, invariance under added roots, independent parts, feet known from each other; (d) rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 1.1 | SimultaneousArithmeticRealizationPartII §4.11 | yes: “The translator” | yes | (a) refinery of height 0, motors; (b) T tuned, live where f and w are, additive and Hom-compatible up to ≡, row 0 is 0; (c) strokes, rule c ≤ d(1 − q) + e·q, v ≤ 2q ≤ 4v |
| 1.1 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | frames, tracks; (a) H(x) ≤ vol a, subadditivity, pairs; (b) listening, H(x) ≤ H(s) + d |
| 1.1 | SimultaneousArithmeticRealizationPartIV §1.1 | yes: “Covering signals; data processing and the triangle inequalit” | yes | covering; (a) pairs cover; (d) H₀(f∘(x + y)) ≤ H₀(x + y) − H₀(x) + H₀(f∘x); (e) H₀(x + y) ≤ H₀(z + x) + H₀(z − y) − H₀(z) |
| 1.1 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 1.1 | ActivationOfProjectedProducts §4.11 | yes: “Entropy at a foot” | yes | H_τ(X, f); (a) bids at a foot, H ≥ 0; (b) extension by exact(d, f) at (d − a)·H; (c) monotone, subadditive over finite families, 0 on constants |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | frames, tracks; (a) H(x) ≤ vol a, subadditivity, pairs; (b) listening, H(x) ≤ H(s) + d |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | (a) gears, go(x) listens to x at s^8·vol a; (b) bands; (d) H(graph) ≤ H + s^5, absorption of graphs ≤ vol S + dust |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | yes: “Grids, shapes, contexts, clocks, tables and catalogs” | yes | (a) shapes, Hom, products, vol additive |
| 1.3 | ActivationOfProjectedProducts §3.7 | yes: “Limits, test values, valid tests and feet” | yes | test values, feet; (d) p(r∗X) = r·p(X) for r ≥ 0 |
| 1.3 | ActivationOfProjectedProducts §3.8 | yes: “The order calculus” | yes | (a) bids, stitching; (d) known-from, appending at fee 0, live; (e) feet known from each other |
| 1.3 | ActivationOfProjectedProducts §4.9 | yes: “Start traces, enlarging and independent parts” | yes | (b) values on start traces; (d) feet and values add over disjoint roots |
| 1.3 | ActivationOfProjectedProducts §4.10 | yes: “Savings and steps” | yes | steps, order, charge; (d) B a foot of the step, secant bound q_step(T) ≤ x − s·charge + bonus |
| 1.3 | ActivationOfProjectedProducts §4.11 | yes: “Entropy at a foot” | yes | H_τ(X, f); (a) bids at a foot, H ≥ 0; (b) extension by exact(d, f) at (d − a)·H; (c) monotone, subadditive over finite families, 0 on constants |
| 1.3 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) Hw, H₀, invariance under added roots, independent parts, feet known from each other; (d) rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 1.3 | SimultaneousArithmeticRealizationPartII §4.11 | yes: “The translator” | yes | (a) refinery of height 0, motors; (b) T tuned, live where f and w are, additive and Hom-compatible up to ≡, row 0 is 0; (c) strokes, rule c ≤ d(1 − q) + e·q, v ≤ 2q ≤ 4v |
| 1.3 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: “Ramps, doubled shards and the pair register” | yes | (a) rise(i) = 5(2N − i), 0 ≤ ramp ≤ 10N·e; (b) dbl, stretch halves e and ht, ramp ≤ ramp/2, E(dbl r) = 2E(r); (c) vol Pair ≤ G³ |
| 1.3 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.12 | yes: “Rosters, displays and shares” | yes | (b) Display(s, f, a): pairs over disjoint roots, push along maps, H₀ = ent·D/Z |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 1.4 | SimultaneousFeasibilityOfPricesPartIII §1.2 | yes: “Thawing” | yes | (b) H_τ(X; f) ≤ H at start(roots τ) with the clean foot |
| 1.4 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) Hw, H₀, invariance under added roots, independent parts, feet known from each other; (d) rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 1.4 | PressureLawsAndTaggedPacketsPartV §1.1 | yes: “Decks” | yes | decks, push, map, prod, independent sum |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes: “Decks” | yes | decks, push, map, prod, independent sum |
| 1.5 | SimultaneousArithmeticRealizationPartIV §1.1 | yes: “Covering signals; data processing and the triangle inequalit” | yes | covering; (a) pairs cover; (d) H₀(f∘(x + y)) ≤ H₀(x + y) − H₀(x) + H₀(f∘x); (e) H₀(x + y) ≤ H₀(z + x) + H₀(z − y) − H₀(z) |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: “Receipts, scores and awards” | yes | ask, toll, score = −ht + L·e − 2L·toll, merit = score − dust^8·ramp, award = sSup over all lifts, near-winner; (d) bounds under rolling |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: “Products of receipts, bills, suppliers, invoices and pads” | yes | (b) bills, haze, receipt(b), ent(haze)/E = Σ e(pile_j); (c) suppliers, invoices; (d) pads, award ≤ 0 with no hypothesis |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.12 | yes: “Rosters, displays and shares” | yes | (b) Display(s, f, a): pairs over disjoint roots, push along maps, H₀ = ent·D/Z |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 1.5 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) Hw, H₀, invariance under added roots, independent parts, feet known from each other; (d) rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | frames, tracks; (a) H(x) ≤ vol a, subadditivity, pairs; (b) listening, H(x) ≤ H(s) + d |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | (a) gears, go(x) listens to x at s^8·vol a; (b) bands; (d) H(graph) ≤ H + s^5, absorption of graphs ≤ vol S + dust |
| 1.5 | ActivationOfProjectedProducts §4.11 | yes: “Entropy at a foot” | yes | H_τ(X, f); (a) bids at a foot, H ≥ 0; (b) extension by exact(d, f) at (d − a)·H; (c) monotone, subadditive over finite families, 0 on constants |
| 1.6 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: “Ramps, doubled shards and the pair register” | yes | (a) rise(i) = 5(2N − i), 0 ≤ ramp ≤ 10N·e; (b) dbl, stretch halves e and ht, ramp ≤ ramp/2, E(dbl r) = 2E(r); (c) vol Pair ≤ G³ |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: “Receipts, scores and awards” | yes | ask, toll, score = −ht + L·e − 2L·toll, merit = score − dust^8·ramp, award = sSup over all lifts, near-winner; (d) bounds under rolling |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: “Products of receipts, bills, suppliers, invoices and pads” | yes | (b) bills, haze, receipt(b), ent(haze)/E = Σ e(pile_j); (c) suppliers, invoices; (d) pads, award ≤ 0 with no hypothesis |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.3 | yes: “Lifts of shards and copies of decks” | yes | (a) lifts, repeat(r, f) : r → f × r; (b) E(s) = size(u)·E(r) |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | (a) piles, e ≥ 0, ht ≥ 0; (b) null pile, e = ht = 0; (d) rolling = traffic and the cap e ≤ vol |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.1 | yes: “Decks” | yes | decks, push, map, prod, independent sum |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.2 | yes: “Rank, entropy, data processing and the Ruzsa inequality” | yes | ent of a deck, data processing, doubling defect |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.11 | yes: “The translator” | yes | (a) refinery of height 0, motors; (b) T tuned, live where f and w are, additive and Hom-compatible up to ≡, row 0 is 0; (c) strokes, rule c ≤ d(1 − q) + e·q, v ≤ 2q ≤ 4v |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.12 | yes: “Full-rate sources; the translator keeps entropy” | yes | (b) H(f) ≤ H(T_w f) + 2·vol(a)/N under the activation inequality, vol a ≤ H² |
| 1.7 | SimultaneousArithmeticRealizationPartIV §1.1 | yes: “Covering signals; data processing and the triangle inequalit” | yes | covering; (a) pairs cover; (d) H₀(f∘(x + y)) ≤ H₀(x + y) − H₀(x) + H₀(f∘x); (e) H₀(x + y) ≤ H₀(z + x) + H₀(z − y) − H₀(z) |
| 1.7 | SimultaneousArithmeticRealizationPartIV §2.6 | yes: “Parts of receipts, compatible pairs, halving and splitting” | yes | flat: δ(deck x)/E(r) ≤ dust^4 + vol(a)/G^100 |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.12 | yes: “Rosters, displays and shares” | yes | (b) Display(s, f, a): pairs over disjoint roots, push along maps, H₀ = ent·D/Z |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 1.7 | ActivationOfProjectedProductsPartII §4.15 | yes: “The activation inequality” | yes | (b) Ready of an activation problem; (c) the activation inequality of a studio |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.7 | yes: “Lit and washed letters; costumes” | yes | (a) fit; (b) clear letters, flakes; (c) costumes, monotone, give Fit; carrying under WAPI for F Galois |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.9 | yes: “Shades” | yes | shade (τ, X, K, T, trim, side, fee); (a) 0, negation, finite sums with sides and fees adding, at a foot; (b) clear gives the shade (x, 0) under PrismAPI, F Galois |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: “Types along stations; minting; seats” | yes | (c) minting: rate ≥ H − #I·fee, height ≤ Σ root heights, under WAPI with an estate; (d) clear letters and flakes at seats, flakes of multiplier pads |
| 2.8 | SimultaneousArithmeticRealizationPartIII §3.13 | yes: “Starters and slacks” | yes | (a) starters, initial supply; (b) room(b, i) = N^10/4 + i·N^8 + b, trim(i) = s^5/4 + i·s^6, the ε^16 step; (c) least absolute residues |
| 2.8 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 2.8 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | (a) piles, e ≥ 0, ht ≥ 0; (b) null pile, e = ht = 0; (d) rolling = traffic and the cap e ≤ vol |
| 2.8 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | frames, tracks; (a) H(x) ≤ vol a, subadditivity, pairs; (b) listening, H(x) ≤ H(s) + d |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes: “Kits, estates and the theorem” | yes | kits, traffic, hot labs and estates, defined under the world rules |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.7 | yes: “Lit and washed letters; costumes” | yes | (a) fit; (b) clear letters, flakes; (c) costumes, monotone, give Fit; carrying under WAPI for F Galois |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.8 | yes: “Tags through a projected product” | yes | grazing of K, L on J at δ |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.9 | yes: “Shades” | yes | shade (τ, X, K, T, trim, side, fee); (a) 0, negation, finite sums with sides and fees adding, at a foot; (b) clear gives the shade (x, 0) under PrismAPI, F Galois |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.11 | yes: “The dye theorem” | yes | (b) dye property: trim + 2ε, side·e^(N/2), fee ε^100000·D/Z, asks #A ≤ 1/ε and side·e^(width) ≤ e^(1/ε); (c) from an estate under WAPI and PrismAPI, F Galois |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: “Types along stations; minting; seats” | yes | (c) minting: rate ≥ H − #I·fee, height ≤ Σ root heights, under WAPI with an estate; (d) clear letters and flakes at seats, flakes of multiplier pads |
| 2.9 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 2.9 | ActivationOfProjectedProductsPartII §4.16 | yes: “From typed inputs to fresh pads and projected outputs” | yes | (c) multiplier pads; (d) beam_J(x, y) = proj_J(x·ȳ) |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | prisms; PrismAPI (fine prisms for Galois K, local fractions) |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes: “Kits, estates and the theorem” | yes | kits, traffic, hot labs and estates, defined under the world rules |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.7 | yes: “Lit and washed letters; costumes” | yes | (a) fit; (b) clear letters, flakes; (c) costumes, monotone, give Fit; carrying under WAPI for F Galois |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.9 | yes: “Shades” | yes | shade (τ, X, K, T, trim, side, fee); (a) 0, negation, finite sums with sides and fees adding, at a foot; (b) clear gives the shade (x, 0) under PrismAPI, F Galois |
| 2.10 | SimultaneousArithmeticRealizationPartIII §3.13 | yes: “Starters and slacks” | yes | (a) starters, initial supply; (b) room(b, i) = N^10/4 + i·N^8 + b, trim(i) = s^5/4 + i·s^6, the ε^16 step; (c) least absolute residues |
| 2.10 | SimultaneousArithmeticRealizationPartIV §3.9 | yes: “Entries of an item and their competition” | yes | entries with knob b ∈ [0, 1], room and trim, top; (a) tuned to A; (c) loss ≤ 1/N, b + ε^16 ≤ 1; (e) protection under rolling |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.14 | yes: “The table operator” | yes | (a) pump of height 0, mics; (b) operator tuned, live, equivariant, hall(i, z); (c) fee |d − e|·leak for signed cell tables, leak ≤ s^5 |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.16 | yes: “Sums, lanes, slots and missing paths” | yes | (b) ear(σ∘f) = Σ_x σ(z, x)·ear; the operator formula is 5.14(b) |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | (a) gears, go(x) listens to x at s^8·vol a; (b) bands; (d) H(graph) ≤ H + s^5, absorption of graphs ≤ vol S + dust |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.22 | yes: “Reports and quiet responses” | yes | duets; (a) render bound 4·vol S + H(y + response) + 6s^5; (b) quiet lyrics, H(response) ≤ s² |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.8 | yes: “Tags through a projected product” | yes | grazing of K, L on J at δ |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: “Types along stations; minting; seats” | yes | (c) minting: rate ≥ H − #I·fee, height ≤ Σ root heights, under WAPI with an estate; (d) clear letters and flakes at seats, flakes of multiplier pads |
| 2.12 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: “Types along stations; minting; seats” | yes | (c) minting: rate ≥ H − #I·fee, height ≤ Σ root heights, under WAPI with an estate; (d) clear letters and flakes at seats, flakes of multiplier pads |
| 2.12 | SimultaneousArithmeticRealizationPartIII §3.13 | yes: “Starters and slacks” | yes | (a) starters, initial supply; (b) room(b, i) = N^10/4 + i·N^8 + b, trim(i) = s^5/4 + i·s^6, the ε^16 step; (c) least absolute residues |
| 2.12 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: “Ramps, doubled shards and the pair register” | yes | (a) rise(i) = 5(2N − i), 0 ≤ ramp ≤ 10N·e; (b) dbl, stretch halves e and ht, ramp ≤ ramp/2, E(dbl r) = 2E(r); (c) vol Pair ≤ G³ |
| 2.12 | SimultaneousArithmeticRealizationPartIV §3.9 | yes: “Entries of an item and their competition” | yes | entries with knob b ∈ [0, 1], room and trim, top; (a) tuned to A; (c) loss ≤ 1/N, b + ε^16 ≤ 1; (e) protection under rolling |
| 2.12 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | (a) piles, e ≥ 0, ht ≥ 0; (b) null pile, e = ht = 0; (d) rolling = traffic and the cap e ≤ vol |
| 2.12 | SimultaneousArithmeticRealizationPartII §4.11 | yes: “The translator” | yes | (a) refinery of height 0, motors; (b) T tuned, live where f and w are, additive and Hom-compatible up to ≡, row 0 is 0; (c) strokes, rule c ≤ d(1 − q) + e·q, v ≤ 2q ≤ 4v |
| 3.13 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: “Ramps, doubled shards and the pair register” | yes | (a) rise(i) = 5(2N − i), 0 ≤ ramp ≤ 10N·e; (b) dbl, stretch halves e and ht, ramp ≤ ramp/2, E(dbl r) = 2E(r); (c) vol Pair ≤ G³ |
| 3.13 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: “Products of receipts, bills, suppliers, invoices and pads” | yes | (b) bills, haze, receipt(b), ent(haze)/E = Σ e(pile_j); (c) suppliers, invoices; (d) pads, award ≤ 0 with no hypothesis |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.9 | yes: “Entries of an item and their competition” | yes | entries with knob b ∈ [0, 1], room and trim, top; (a) tuned to A; (c) loss ≤ 1/N, b + ε^16 ≤ 1; (e) protection under rolling |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.10 | yes: “Scopes, social theaters and the ledger” | yes | admissible origin, scope of size σ, Social, honors; (b) products in scope H²; (d) ledger under WAPI, rolling, Social; (e) |award| ≤ M_I³, ht ≤ M_I⁴ |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.11 | yes: “Mask supplies and plays” | yes | mask supplies, bill of a demand (noise keys are masks), plays; (a) scope M_I; (c), (d) existence under WAPI and rolling |
| 3.13 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 3.13 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | (a) piles, e ≥ 0, ht ≥ 0; (b) null pile, e = ht = 0; (d) rolling = traffic and the cap e ≤ vol |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.10 | yes: “Scopes, social theaters and the ledger” | yes | admissible origin, scope of size σ, Social, honors; (b) products in scope H²; (d) ledger under WAPI, rolling, Social; (e) |award| ≤ M_I³, ht ≤ M_I⁴ |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.11 | yes: “Mask supplies and plays” | yes | mask supplies, bill of a demand (noise keys are masks), plays; (a) scope M_I; (c), (d) existence under WAPI and rolling |
| 3.14 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 3.14 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | (a) piles, e ≥ 0, ht ≥ 0; (b) null pile, e = ht = 0; (d) rolling = traffic and the cap e ≤ vol |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | frames, tracks; (a) H(x) ≤ vol a, subadditivity, pairs; (b) listening, H(x) ≤ H(s) + d |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | (a) gears, go(x) listens to x at s^8·vol a; (b) bands; (d) H(graph) ≤ H + s^5, absorption of graphs ≤ vol S + dust |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes: “Kits, estates and the theorem” | yes | kits, traffic, hot labs and estates, defined under the world rules |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes: “The four classes for the setup of a kit with an estate” | yes | (a) under WAPI every kit with an estate has traffic |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules and the tag rule; WAPI |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | prisms; PrismAPI (fine prisms for Galois K, local fractions) |
| 3.15 | SimultaneousArithmeticRealizationPartIV §3.11 | yes: “Mask supplies and plays” | yes | mask supplies, bill of a demand (noise keys are masks), plays; (a) scope M_I; (c), (d) existence under WAPI and rolling |
| 3.15 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 3.15 | SimultaneousArithmeticRealizationPartIII §3.16 | yes: “Pools and the initial stock” | yes | (b) under WAPI and PrismAPI a house gives every item an initial supply |
| 3.15 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules and the tag rule; WAPI |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | prisms; PrismAPI (fine prisms for Galois K, local fractions) |
| 3.16 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: “Receipts, scores and awards” | yes | ask, toll, score = −ht + L·e − 2L·toll, merit = score − dust^8·ramp, award = sSup over all lifts, near-winner; (d) bounds under rolling |
| 3.16 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 3.16 | SimultaneousFeasibilityOfPrices §1.6 | yes: “Rolls, coupons and palettes” | yes | (a) rolls with a fair bit; (b) coupons, pads; (c) palettes: rates, costs ≤ M^4, |S| ≤ M^5, at most M noise keys |
| 3.16 | SimultaneousFeasibilityOfPrices §1.7 | yes: “The inventory contract” | yes | (a) menus, fitting (at most M^5 slots, seeds), extras; (c) p ∈ convexHull(E(m)); (h) tickets and the contract |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §2.5 | yes: “Expeditions” | yes | expedition (machine, places, shared root, leak, raw, issue), spent, fresh lots, Pay |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.10 | yes: “Wire coefficients and tuned signals” | yes | (b) tuned signals closed under products of shapes and permutations |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.13 | yes: “The translation machine” | yes | (a) works; (b) Forward(a, dust), vol a ≤ H; (c) Active(a, fee(vol a)) under the activation inequality |
| 4.17 | SimultaneousArithmeticRealizationPartII §5.14 | yes: “The table operator” | yes | (a) pump of height 0, mics; (b) operator tuned, live, equivariant, hall(i, z); (c) fee |d − e|·leak for signed cell tables, leak ≤ s^5 |
| 4.17 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 4.17 | ActivationOfProjectedProducts §3.8 | yes: “The order calculus” | yes | (a) bids, stitching; (d) known-from, appending at fee 0, live; (e) feet known from each other |
| 4.17 | ActivationOfProjectedProducts §5.12 | yes: “Permutations of roots; codes, seats and batches” | yes | (a) permutations of roots; (c) seats, e(root) = rate, batches; (d) fresh batches off every finite set |
| 4.18 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) Hw, H₀, invariance under added roots, independent parts, feet known from each other; (d) rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 4.18 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | (a) gears, go(x) listens to x at s^8·vol a; (b) bands; (d) H(graph) ≤ H + s^5, absorption of graphs ≤ vol S + dust |
| 4.18 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules and the tag rule; WAPI |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | prisms; PrismAPI (fine prisms for Galois K, local fractions) |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §2.5 | yes: “Expeditions” | yes | expedition (machine, places, shared root, leak, raw, issue), spent, fresh lots, Pay |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: “Receipts, scores and awards” | yes | ask, toll, score = −ht + L·e − 2L·toll, merit = score − dust^8·ramp, award = sSup over all lifts, near-winner; (d) bounds under rolling |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: “Products of receipts, bills, suppliers, invoices and pads” | yes | (b) bills, haze, receipt(b), ent(haze)/E = Σ e(pile_j); (c) suppliers, invoices; (d) pads, award ≤ 0 with no hypothesis |
| 4.19 | SimultaneousArithmeticRealizationPartIV §3.10 | yes: “Scopes, social theaters and the ledger” | yes | admissible origin, scope of size σ, Social, honors; (b) products in scope H²; (d) ledger under WAPI, rolling, Social; (e) |award| ≤ M_I³, ht ≤ M_I⁴ |
| 4.19 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 4.19 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) Hw, H₀, invariance under added roots, independent parts, feet known from each other; (d) rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 4.19 | SimultaneousFeasibilityOfPrices §1.6 | yes: “Rolls, coupons and palettes” | yes | (a) rolls with a fair bit; (b) coupons, pads; (c) palettes: rates, costs ≤ M^4, |S| ≤ M^5, at most M noise keys |
| 4.19 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules and the tag rule; WAPI |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | prisms; PrismAPI (fine prisms for Galois K, local fractions) |
| 4.20 | SimultaneousFeasibilityOfPricesPartIII §2.6 | yes: “Readiness: the sixteen hypotheses” | yes | the sixteen clauses; (13) fee |t|·dust, (14) fee leak at y@(−1), (15) on four distinct roots, (16) at most H coupons |
| 4.20 | SimultaneousArithmeticRealizationPartII §4.13 | yes: “The translation machine” | yes | (a) works; (b) Forward(a, dust), vol a ≤ H; (c) Active(a, fee(vol a)) under the activation inequality |
| 4.20 | SimultaneousArithmeticRealizationPartII §5.14 | yes: “The table operator” | yes | (a) pump of height 0, mics; (b) operator tuned, live, equivariant, hall(i, z); (c) fee |d − e|·leak for signed cell tables, leak ≤ s^5 |
| 4.20 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes cover, entropy e(x), cap e ≤ vol; (b) fountain, twin; (c) matching: e = H, height and fee bounds; (d) runs, read prices d·e and ramp; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 4.20 | ActivationOfProjectedProductsPartII §4.15 | yes: “The activation inequality” | yes | (b) Ready of an activation problem; (c) the activation inequality of a studio |
| 4.20 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules and the tag rule; WAPI |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | prisms; PrismAPI (fine prisms for Galois K, local fractions) |
| 5.21 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes: “Reads and quotes” | yes | Reads, Quote(m, p) with the cold bound p(y@(−1) + G) ≤ −e(y) + H·leak, extra(m) = {p : Quote(m, p)} |
| 5.21 | ActivationOfProjectedProducts §4.9 | yes: “Start traces, enlarging and independent parts” | yes | (b) values on start traces; (d) feet and values add over disjoint roots |
| 5.21 | ActivationOfProjectedProducts §5.13 | yes: “Rosters and their prices” | yes | rosters; (a) start price Q/Z + Σ s_i·rate; (c) a seat read at depth t adds t·rate |
| 5.22 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes: “Reads and quotes” | yes | Reads, Quote(m, p) with the cold bound p(y@(−1) + G) ≤ −e(y) + H·leak, extra(m) = {p : Quote(m, p)} |
| 5.22 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) Hw, H₀, invariance under added roots, independent parts, feet known from each other; (d) rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 5.22 | SimultaneousFeasibilityOfPrices §1.7 | yes: “The inventory contract” | yes | (a) menus, fitting (at most M^5 slots, seeds), extras; (c) p ∈ convexHull(E(m)); (h) tickets and the contract |
| 5.22 | ActivationOfProjectedProducts §4.11 | yes: “Entropy at a foot” | yes | H_τ(X, f); (a) bids at a foot, H ≥ 0; (b) extension by exact(d, f) at (d − a)·H; (c) monotone, subadditive over finite families, 0 on constants |
| 5.22 | ActivationOfProjectedProducts §5.13 | yes: “Rosters and their prices” | yes | rosters; (a) start price Q/Z + Σ s_i·rate; (c) a seat read at depth t adds t·rate |
| 5.23 | SimultaneousArithmeticRealizationPartII §5.17 | yes: “The festival” | yes | (b) festival: vol S ≤ ρ + L·vol S + s under the activation inequality and the mic hypothesis |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | (a) gears, go(x) listens to x at s^8·vol a; (b) bands; (d) H(graph) ≤ H + s^5, absorption of graphs ≤ vol S + dust |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.22 | yes: “Reports and quiet responses” | yes | duets; (a) render bound 4·vol S + H(y + response) + 6s^5; (b) quiet lyrics, H(response) ≤ s² |
| 5.23 | ActivationOfProjectedProductsPartII §4.15 | yes: “The activation inequality” | yes | (b) Ready of an activation problem; (c) the activation inequality of a studio |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules and the tag rule; WAPI |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | prisms; PrismAPI (fine prisms for Galois K, local fractions) |
| 5.24 | SimultaneousFeasibilityOfPrices §1.7 | yes: “The inventory contract” | yes | (a) menus, fitting (at most M^5 slots, seeds), extras; (c) p ∈ convexHull(E(m)); (h) tickets and the contract |
| 5.24 | SimultaneousFeasibilityOfPrices §3.12 | yes: “Production, execution, the wallet laws and wallet banks” | yes | (e) wallet bank for (P, E) |
| 5.24 | SimultaneousFeasibilityOfPrices §3.13 | yes: “The inventory theorem and simultaneous feasibility” | yes | the inventory theorem, recalled; proved in the section its Part II numbers 5.17(e) |
| 5.24 | SimultaneousFeasibilityOfPricesPartII §5.17 | yes: “Redemption, the contradiction and the inventory theorem” | yes | (e) every wallet bank for (P, E) gives the contract; Check on an empty extra |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.6 | yes: “Readiness: the sixteen hypotheses” | yes | the sixteen clauses; (13) fee |t|·dust, (14) fee leak at y@(−1), (15) on four distinct roots, (16) at most H coupons |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes: “Reads and quotes” | yes | Reads, Quote(m, p) with the cold bound p(y@(−1) + G) ≤ −e(y) + H·leak, extra(m) = {p : Quote(m, p)} |
| 5.24 | SimultaneousFeasibilityOfPricesPartIV §5.20 | yes: “The wallet bank of a ready expedition” | yes | for every environment, palette and ready expedition, a wallet bank for its extra laws; closed term |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules and the tag rule; WAPI |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | prisms; PrismAPI (fine prisms for Galois K, local fractions) |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes: “The prism statement holds” | yes | PrismAPI holds |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes: “Branch kernels, the tag rule and WAPI” | yes | (d) WAPI holds |

160 rows, 58 distinct sections of 13 suppliers; none missing and none written as if supplied. The Needs line of every section equals its entry in the Dependencies paragraph of its layer once the parent's sections are set aside (compared for all 24).

## Checks run

Direction of supply:

```
depcheck: 141 roadmaps, 709 edges, 0 problem(s)
```

Needs of the sections:

```
sections: 0 finding(s) against ba9855c7ab8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The second check read the thirteen suppliers at the heads of the open pull requests that add them. No UPWARD, CYCLE or `moved:` line. No Lean was run.

## Verified sound

- Read: 909 lines of the README (24 sections, 77 lettered clauses, 43 Checks) and 57 lines of `Suggested.lean` (0 declarations; its one import exists at the pinned Mathlib).
- Checks tested: 43, each recomputed or read against the supplier it cites; none false, none vacuous.
- Locators verified: 11 of the manuscripts (OAI26TSF Definition 5.24 p. 80, line 3977; Theorem 9.6 p. 228, line 11361; Lemma 9.7 p. 231 with the loss 2LC + δ_9, lines 11498–11508; Theorem 9.9 p. 238, line 11824; Theorem 9.27 p. 260, line 12961, with its data paragraph, lines 12968–12977; Definitions 9.29 and 9.30 p. 262, lines 13043–13046; the linear-image passage p. 262, line 13066; Section 9.5 p. 262, line 13072; the repetition-count passage pp. 270–271, lines 13491–13513; OAI26BSD Proposition 3.43 p. 63, line 3077), each on the printed page the README gives. Of OAI26lib, four files: Gate/Curtain.lean (relax, audience), Gate/Audience.lean (fullAudience, with the two instance arguments only), Gate/Run.lean (nil_steady, Theater.House.rolling as the pair of the estate's traffic and the cap, after the line that assumes WAPI, origin, winner, social, Script.Play.steady) and Gate/Trip/Ready.lean (ready, which uses the house through the activation inequality at r, absorption and pay_lot, as the locator line of 4.20 says).
- Pinned declarations: `convexHull_mono` (Mathlib/Analysis/Convex/Hull.lean), `ZMod.valMinAbs` (Mathlib/Data/ZMod/ValMinAbs.lean) and `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean) exist at the pin under those names and files.
- Sibling citations checked: the 160 of the table, and beyond the Needs lines SimultaneousArithmeticRealizationPartIV §§2.5(b) and 3.8(e), SimultaneousFeasibilityOfPricesPartII §2.7, SimultaneousFeasibilityOfPrices §4.17, SimultaneousArithmeticRealizationPartIII §1.2, ActivationOfProjectedProductsPartII §3.12(c), ActivationOfProjectedProductsPartV §3.14(d), and the section "Entropy of products of independent labels in groups" that the pull request of PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding (its §1.4). All exist and say what is claimed of them.
- Ownership: no supplier's Needs line cites this part (the five suppliers that name it do so in prose); SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIV both leave the composition of 5.24(d) to this part. ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are in the merge order, TateShafarevichFiniteness is on main; InterpolationAtRetainedPlaces and RestrictionToSynchronizedIntervalsPartVIII are packages on the board, and the README calls them planned. Ownership against the open pull requests was checked through the thirteen supplier heads and the closest roadmaps listed for this one; no second owner of hinges, steadiness, loot, seals, posters, the trip or choruses.
- Policy: no pull-request number, process word, `lemma`, `set_option`, machine path or gap in the README or the Lean file; `additions.json` is empty and the pull request changes only this package's folder.
- Against the filed text (board issue 41551) I compared the six paragraphs before §1, §§1–25, "Why it matters" and the sources with the licence note. Clauses 3.14(g), 4.18(b), 4.19(d), 4.20(b), 5.24(d) and 5.24(e) are additions beside the filed clauses, each true by the routes checked above. In 3.14(b) the estate's traffic is cited at PressureLawsAndTaggedPacketsPartIV §2.3(a), which states it, where the filed route points to the section of SimultaneousArithmeticRealizationPartII that uses traffic; the statement is unchanged. The names mist(r) and fog(r) of the filed Layer 2 are dyefee(r) and pagefee(r) here, with the same values.

Filed text: 31 sections compared; departures: none

## Not verifiable

- Every citation of the parent SimultaneousArithmeticRealization (§§1.1, 1.2, 1.6, 2.7–2.11, 3.12–3.15, 4.16, 4.17): it has no README on main, in an open pull request or among the board's packages, and no place in the merge order. I could compare them only with the text filed for it (board issue 41546: its section 7 has the dial's inequalities that (D2)–(D4) use, its section 9 the Galois field and the units E(r), Z(r)). An earlier repair answered the finding on this as not actionable in this package, and the state it describes is unchanged, so I do not raise it again.
- 28 of the 32 files of OAI26lib that the locator lines name were not read; their declaration names are unchecked.
- Whether the collection's Lean development builds: nothing was built, and the README claims only that declarations with closed terms exist.

## Source issues

- none

## For the human reviewers

- The parent SimultaneousArithmeticRealization, cited throughout, has no accepted text and no place in the merge order; the Conventions (README line 40) keep its sections off the Needs lines. Whether this part waits for it is the board's decision.
- Not tested: OAI26lib has the largest share of the locators and no table of contents; four of its 32 cited files were read, so wording and arrangement were compared with the rest only through file names.
- Licence: `sources.toml` records the three sources as Apache-2.0 files of openai/math at commit 25d68c0; I did not open the licence file. `Suggested.lean` declares nothing, so no declaration can follow the library's.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "139f97789d82f66cfa8145e8b4a664010380b1d1", "job": "RT-SimultaneousArithmeticRealizationPartV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
