<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45734#issuecomment-8081142139 -->
Red team round 1 pass a (claude) of b0a9fcd

Verdict: needs_changes

**Source independence:** 21 passages compared with 3 sources (7 of OAI26TSF, 1 of OAI26BSD, 13 files of OAI26lib, against the Comparison section and the routes of 1.6, 1.7, 2.12, 3.14, 4.18–4.20 and 5.24), none shared beyond titles quoted as names; largest share OAI26lib, 33 of 52 locators; contents compared with OAI26TSF Section 9 (9.1–9.5): independent; OAI26lib has no table of contents, and 19 of its 32 files were not read.

**Research link:** 5.24(c) is the formal counterpart of Theorem 9.27 of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (preprint, 2026), cited by Proposition 3.43 of OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (preprint, 2026); rests on both texts as read and on the README's Summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is carried by the OpenAI mathematics collection (openai/math, unrefereed; 5.24(c) is its fullAudience, read at commit 25d68c0). Field: mathematics (number theory), from the two preprints as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check "The error budget" of 5.23 asserts 10^(−12) + 6·10^(−30) ≤ s, which is false at every dial

   A reader who checks the budget of 5.23(d) and (e) from this Check is given a chain whose last step fails, and an implementer who copies it into a proof of s² + 6s^5 ≤ s is stuck. The Check (README line 731) reads "With s ≤ 10^(−6), s² + 6s^5 ≤ 10^(−12) + 6·10^(−30) ≤ s". The first step is true for s ≤ 10^(−6); the second asks s ≥ 10^(−12)(1 + 6·10^(−18)), and the dial gives s ≤ H^(−10000) with H ≥ 10^6 (Conventions, (D1) and (D3)), so s ≤ 10^(−60000): at s = 10^(−60000) the middle term is about 10^(−12) and the right side is 10^(−60000). The inequality the route uses, s² + 6s^5 ≤ s, is true (it is s + 6s^4 ≤ 1); only the displayed chain is wrong, because it bounds the left side by constants instead of by a multiple of s. The smallest repair: "With s ≤ 10^(−6), s² + 6s^5 = s·(s + 6s^4) ≤ s·(10^(−6) + 6·10^(−24)) ≤ s, and ε^16 + 6s^5 ≤ s^16 + 6s^5 ≤ s". Tested at s = 10^(−60000): s·(10^(−60000) + 6·10^(−240000)) ≤ s holds; at s = 10^(−6): 10^(−12) + 6·10^(−30) ≤ 10^(−6) holds.

One finding (P2), one small correction and one format note. The statements, routes and the other Checks survived the pass below; the supplier citations of all 24 sections were opened at the suppliers' heads.

## C01 — Clause (f) of 3.14 is about the supplier of a play, defined in 3.13, and neither the Needs line nor the Dependencies entry of 3.14 lists 3.13

3.14(f) reads "for every key k other than a table mark, the supplier of k (3.13) is steady at dust" (README line 469), and its route distinguishes the supplier's values at nil keys, demands and masks, which are the definition in 3.13. The Needs line of 3.14 (line 482) lists §§1.1, 1.6, 1.7 and 2.12 of this roadmap, and the Dependencies entry of Layer 3 (line 530) the same four. The build order read from those lines lets 3.14 be stated before the supplier exists. No cycle arises (3.13 needs nothing of 3.14, and 3.15, 4.18–4.20 already list both). Add 3.13 to both places ("§§1.1, 1.6, 1.7, 2.12 and 3.13"), or say that clause (f) alone needs it, as the Dependencies entry already does for clause (g).

## N01 — Three Checks cite supplier sections that their sections' Needs lines do not list and do not mark as used by the Check only

The first Check of 1.1 uses the listening fee of SimultaneousArithmeticRealizationPartII §6.21(a); the third Check of 1.3 cites ActivationOfProjectedProductsPartII §3.12(c) and ActivationOfProjectedProducts §1.1(d); the first Check of 1.7 uses the cap of SimultaneousArithmeticRealizationPartII §6.18(a). Each of these roadmaps is already a supplier of the section's layer through other sections, so no edge of the merge order is lost; a line "the Check alone uses …" after the Needs line would make the lists complete.

## The adversarial pass

`Suggested.lean` declares nothing (its module docstring names the four headlines as not statable), so the table of Lean declarations is empty: 0 declarations, section and variable context none. The table below has one row per bold README target; "values" are what I computed on each side.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions (D1)–(D5) | H = 10^6 (the least value (D1) allows); M = 10^6 with 1/s = M^(0.001) | (D3): s^k·H^j ≤ H^(j − 10000k) ≤ 1 for k ≥ j/10^4; ε ≤ s^(10^6) ≤ H^(−10^10). (D4): 2M/s ≤ 2·M^1.001 ≤ M² since M^0.999 ≥ 2; M² ≤ M^10000 ≤ 1/ε | hold | none |
| Conventions, arm | q = (1 − s^10)v | arm·q = 2 − 2s^10 ≥ 1; with arm = 1/v: 1 − s^10 < 1 | holds, wrong variant excluded | none |
| Conventions, fee scales | dyefee/ε against pagefee | ε^99999/E(r) ≤ ε^10000/E(r) | holds | none |
| 1.1(a) | data processing of PartIV §1.1(d) with x := y_h, y := σ·T x_h, f := 0 | 0 ≤ H(z_h) − H(y_h) + 0 | holds | none |
| 1.1(c) | e(p) = vol(a); the shape with no slots | H(z_h) ≤ vol(a) = e(p), gain ≤ 0; vol = 0 forces e = 0 | holds | none |
| 1.1(d) | R strictly larger than the three roots | hinge (u, w, f, σ), z = x_w + σ·T_f x_u, entropy unchanged by added roots | holds | none |
| 1.1 Check (null pile) | e = 0 | H(z) ≤ H(y) + H(T x) ≤ 0 + 0 + s^8·vol(a) | holds | none |
| 1.2(a), (b) | x = 0; ψ = 0; (b) from (a) | x = 0: H(z∘ψ) ≤ H(z∘ψ) + s^8·vol(c). (b): (z, w − Tu) + T(x, u) = (z + Tx, w) | hold | none |
| 1.3(d) at (0, 1, arm) and (−1, −1, −1) | q = (1 − s^10)v | 1 ≤ arm·q = 2 − 2s^10; −1 ≤ −(1 − q) − q = −1 | hold | none |
| 1.3(e) | bid of (d) plus arm·C_h | H(z_h) ≤ e(p) + arm·fuel + arm·p_τ(C_h), so gain ≤ arm·credit | holds | none |
| 1.3(g) | (f) at k = 1 | open price of pair@(−1) ≤ (−2e − fuel) + fuel − credit; rebate: H_open ≥ 2e + credit ≥ 2e | holds | none |
| 1.3(h) | row i ≥ 1, q ≤ (1 + s^10)v ≤ 2ε² | rise(i − 1)(1 − q) − arm·q ≥ rise(i) + 5 − 20N·ε² − 4 ≥ rise(i); open price ≤ 2·ramp − arm·fuel + arm·fuel − arm·credit ≤ 2·ramp − gain | holds; rise(i) = 5i fails (5i ≤ 5i − 5 − …) | none |
| 1.3(i) | extension of the bid of (g) by pair@0 | p_τ(C_h) ≤ H(pair) − 2e − fuel, credit ≤ H(pair) − 2e | holds | none |
| 1.4 | full pile | 2·vol(a) ≤ e(q) ≤ vol(a × a) = 2·vol(a) | holds | none |
| 1.5(a) | n = 0; I empty | data processing with the covering pair (x_y, fog_W), perturbation (0, n), f = test_θ: ≤ [e(p) + H(fog_W + n)] − [e(p) + Σe_j] + ask_θ(p). n = 0: ask ≤ ask | holds | none |
| 1.5(c) | I empty; signs ±1 | Σ_j (e_j + δ) = Σe_j + #I·δ; then (a) with n = σ·T_f fog_W: ask + #I·δ. I empty: H(x_y∘test) ≤ ask | holds | none |
| 1.5(d) | 1.2(b) with x = x_h, u = fog_W, z = y_h, w = fog_W′ | (z_h, fog_W′) = (y_h + σT x_h, fog_W′); second summand (y_h, fog_W′ − σT fog_W), bounded by (c) at −σ: total 2·ask + #I·δ + s^8·vol(dst_θ) | holds | none |
| 1.6(b) | merit = score − dust^8·ramp (PartIV §2.3) | merit(stretch x) ≥ merit(p) − 2L·dust^48 + dust^8·g/2 and ≤ merit(p) + dust^64, so dust^8·g ≤ 2·dust^64 + 4L·dust^48; at H = 10^6, L ≤ H: 2·10^(−288) + 4·10^(−186) ≤ 1 after scaling by H^16 | holds | none |
| 1.6(c) | #I = vol(dst) = H² | H^(−62) + H^(−79998) ≤ H^(−48) | holds | none |
| 1.7(a)–(c) | fountain; triangle of PartIV §1.1(e) with z := x_z, x := T x_u, y := T x_w | H(Tx_u + Tx_w) ≤ (e + δ) + (e + δ) − e = e + 2·dust^8; defect/E ≤ 2·dust^8 + 2·vol/N ≤ dust^4 + vol/G^100 since dust^4 ≤ 1/2 and N ≥ 2G^100 | holds | none |
| 2.8 | #slots = 1/ε, n = 1, W = ε^101, λ = 2 | #pages·pagefee ≤ (2E(r)/(nW))·#slots·ε^10000/E(r) = 2·ε^9898 ≤ ε^16; with fee ε^100: 2·ε^(−2) | holds, wrong variant excluded | none |
| 2.9(a)–(c) | ℤ/4; w = N^10, width = nG | classes 0, 1, 2, 3 ↦ 0, 1, 2, −1; N^10 + nG ≤ H^10 + H² ≤ 2H^10 ≤ H^(10^10) ≤ 1/ε; 2·#D ≤ 2/s ≤ 1/ε | hold | none |
| 2.10(a) | i = 2N − 1, b = 1, N = 10^6; b = N^10 | room = N^10/4 + (2N − 1)N^8 + 1 ≈ 0.25·10^60 + 2·10^54 ≤ 0.75·10^60; trim ≤ s^5/4 + 2N·s^6 ≤ (3/4)s^5 as 4Ns ≤ 1; (1 + 1/ε)·bulk ≤ e^(face + N/2 + 2·log(1/ε)) ≤ e^(N^10); room(N^10, 0) = (5/4)N^10 > face | holds; b ≤ 1 needed | none |
| 2.10(c), (d) | n = 0, −1; one glyph; empty family | sides e^face + bulk/ε ≤ e^(N^10), trims ≤ s^5, fee dyefee/ε ≤ pagefee, so Manuscript at (N^10, s^5); 2.8 at λ = 1: H ≤ e(p) + ε^16 ≤ β + ε^16 | hold | none |
| 2.11(a)–(c) | 𝒯 = 0; identity scalar | each term of (b): Draft(edge, e^face, 0) ≤ glyph; of (c): Draft(edge + 2ε, e^(face + N/2), dyefee) = glyph; counts ≤ M and ≤ M² ≤ 1/ε; brick share (1 + s^8)·ε·s^20 ≤ ε | hold | none |
| 2.12(a) | row i ≥ 1; row 0 | e^(room(b, i))·(1 + e^(N^6 − N^8)) ≤ e^(room(b, i) + ε^16) since N^8 − N^6 ≥ 16·log(1/ε); trim(i − 1) + 2ε ≤ trim(i) since 2ε ≤ s^6; at b′ = b the left side exceeds the right | holds, wrong variant excluded | none |
| 2.12(b) | protection of PartIV §3.9(e) with ht(q) ≤ ht(p.x), knob b + ε^16 ≤ 1 | H(pair) ≤ 2e(q) + ε^16 ≤ 2e(p.x) + 2ε^8 + ε^16; gain ≤ (2/ε²)(2ε^8 + ε^16) = 4ε^6 + 2ε^14 ≤ 5ε^6 ≤ H^(−64) | holds | none |
| 3.13(a)–(c) | no demands and no items; a supplier with `all` at table marks | vol Pair ≤ G³ ≤ M_I; cost at mask(u) ≤ G^4 + 1/N ≤ M_I^4; \|award\| ≤ M_I³ ≤ M_I^5; rate vol Pair = 2·vol S ≠ vol S | hold, wrong variant excluded | none |
| 3.14(a)–(g) | null pile at volume M_I and at H² | s^8·M_I·H ≤ H^(−80000)·H² ≤ 1; (c): the two kinds of admissible origin are 1.1(c) and 2.12(b); (d): scope H² gives the three hypotheses of 1.6(c); (f): dust^8, dust^64 ≤ dust | hold | C01 |
| 3.15 | no demands | PartIV §3.11(c), (d) under WAPI and Rolling; fountain has e = vol Pair, ht = 0 | holds | none |
| 3.16 | M_I = 2 in the slot count | 1 + M_I ≤ M_I^5; score = award ≤ merit + dust^64 ≤ −ht + L·e − 2L·toll + dust | holds | none |
| 4.17(a)–(e) | a table with an entry 2; d = d′ | fix = 0, issue (note, 0); fee \|d − d′\|·leak = 0 | hold | none |
| 4.18(a), (b) | nil key; sign +1 | hinge (left z, right w, f, −1): z_h = note_w − T_f note_z, H ≤ e + dust; table marks: PartII §6.21(d) gives vol S + dust with no further hypothesis | holds | none |
| 4.19(a)–(d) | empty list | score(p) ≤ S_d + c gives L·e − 2L·toll − S_d − c ≤ ht(p) ≤ spent; empty list: Pay(·, ·, ·, 0) iff spent ≥ 0 | hold | none |
| 4.20(a), (b) | the sixteen clauses of SimultaneousFeasibilityOfPricesPartIII §2.6 one by one | (13): \|d\|·leak ≤ \|d\|·dust, leak ≤ H^(1 − 10^10 − 200000); (14): (d, d′) = (0, −1), fee leak; (16) for every frame, more than the clause asks | holds | none |
| 5.21(a), (b) | one-slot context | read at depth u adds u·rate(k) | holds | none |
| 5.22 | start{y}, G = 0 | p(y@(−1)) = −e(y); rebate: e(y) ≤ H(horn) + H·leak | holds | none |
| 5.23(a)–(e) | s = 10^(−60000) and s = 10^(−6) in the budget | s² + 6s^5 ≤ s iff s + 6s^4 ≤ 1: true; the displayed chain of the Check: 10^(−12) ≤ 10^(−60000) false | statements hold; Check false | R01 |
| 5.24(a) | E′ = E; E(m′) = ∅ | contract of SimultaneousFeasibilityOfPrices §1.7(h): only Prices mentions E, through p ∈ convexHull(E(m)); `convexHull_mono` | holds | none |
| 5.24(b)–(e) | a theater with no house | (d): PartIV of the prices family §5.20 then PartII §5.17(e), both for every environment and palette; (e): PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d) | hold (given the cited) | none |

Headline theorems, from the README: the realization theorem (5.24(c), with (b) and (e)); ready expeditions have contracts (5.24(d)); absorption (1.6(c) with 1.7(c)); readiness (4.20). None is statable at the pins: the pinned Mathlib and Tau Ceti have no structure for theaters, expeditions, palettes, piles or hinges and no class for the world rules or the prism statement (searched by object). Each is named in the module docstring with what it lacks. No padding: the file has no declaration.

## Supplier citations

Every supplier named on a Needs line is earlier in the merge order and is an open pull request that adds its roadmap; each was read at its head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealizationPartII §2.5 | yes | yes | (a) piles, e, ht ≥ 0; (b) null pile, e = ht = 0; (d) rolling = traffic and e ≤ vol |
| 1.1 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged under added roots, independent parts, feet known from each other; (d) rebate; (e) reads of rosters |
| 1.1 | SimultaneousArithmeticRealizationPartII §4.11 | yes | yes | (a) refinery of height 0, motors; (b) T live where f and w are, additive up to ≡, row 0 is 0; (c) strokes and the depth rule c ≤ d(1 − q) + e·q, v ≤ 2q ≤ 4v |
| 1.1 | SimultaneousArithmeticRealizationPartII §6.18 | yes | yes | frames, tracks, (a) H(x) ≤ vol a and subadditivity, (b) listening |
| 1.1 | SimultaneousArithmeticRealizationPartIV §1.1 | yes | yes | (a) covering pairs; (d) data processing; (e) triangle, with the hypotheses 1.1, 1.5 and 1.7 use |
| 1.1 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 1.1 | ActivationOfProjectedProducts §4.11 | yes | yes | (b) extension rule; (c) monotonicity, subadditivity, constants have entropy 0 |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.18 | yes | yes | frames, tracks, (a) H(x) ≤ vol a and subadditivity, (b) listening |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.21 | yes | yes | (a) go(x) ⊲ x at s^8·vol a, go(e∘x) ≡ e∘go(x); (d) H(graph) ≤ H + s^5 and H(graph x − go graph y) ≤ vol S + dust, no further hypothesis |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | shapes and Hom |
| 1.3 | ActivationOfProjectedProducts §3.7 | yes | yes | (d) homogeneity p(r∗X) = r·p(X) |
| 1.3 | ActivationOfProjectedProducts §3.8 | yes | yes | (a) bids and stitching; (d) known from; (e) feet |
| 1.3 | ActivationOfProjectedProducts §4.9 | yes | yes | (b) start prices; (d) independent parts |
| 1.3 | ActivationOfProjectedProducts §4.10 | yes | yes | (d) ready pairs, the step and the secant bound |
| 1.3 | ActivationOfProjectedProducts §4.11 | yes | yes | (b) extension rule; (c) monotonicity, subadditivity, constants have entropy 0 |
| 1.3 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged under added roots, independent parts, feet known from each other; (d) rebate; (e) reads of rosters |
| 1.3 | SimultaneousArithmeticRealizationPartII §4.11 | yes | yes | (a) refinery of height 0, motors; (b) T live where f and w are, additive up to ≡, row 0 is 0; (c) strokes and the depth rule c ≤ d(1 − q) + e·q, v ≤ 2q ≤ 4v |
| 1.3 | SimultaneousArithmeticRealizationPartIV §1.2 | yes | yes | (a) rise(i) = 5(2N − i); (b) dbl(r), stretch, E doubles, e, ht halved, ramp(stretch x) ≤ ramp(x)/2; (c) vol Pair(r) ≤ G³ |
| 1.3 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.12 | yes | yes | (b) displays, pairing and push; H₀ = ent·D/Z |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 1.4 | SimultaneousFeasibilityOfPricesPartIII §1.2 | yes | yes | (b), (c) thawing to the start trace |
| 1.4 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged under added roots, independent parts, feet known from each other; (d) rebate; (e) reads of rosters |
| 1.4 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | decks, push, prod, independent sum, map |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | decks, push, prod, independent sum, map |
| 1.5 | SimultaneousArithmeticRealizationPartIV §1.1 | yes | yes | (a) covering pairs; (d) data processing; (e) triangle, with the hypotheses 1.1, 1.5 and 1.7 use |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.3 | yes | yes | receipts, ask, toll, score, merit = score − dust^8·ramp, award, near-winner; (d) award(lift) ≤ award under rolling |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.7 | yes | yes | (b) bills with test_θ ∈ Hom, haze, receipt; (c) invoices; (d) pads, award ≤ 0 |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.12 | yes | yes | (b) displays, pairing and push; H₀ = ent·D/Z |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 1.5 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged under added roots, independent parts, feet known from each other; (d) rebate; (e) reads of rosters |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.18 | yes | yes | frames, tracks, (a) H(x) ≤ vol a and subadditivity, (b) listening |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.21 | yes | yes | (a) go(x) ⊲ x at s^8·vol a, go(e∘x) ≡ e∘go(x); (d) H(graph) ≤ H + s^5 and H(graph x − go graph y) ≤ vol S + dust, no further hypothesis |
| 1.5 | ActivationOfProjectedProducts §4.11 | yes | yes | (b) extension rule; (c) monotonicity, subadditivity, constants have entropy 0 |
| 1.6 | SimultaneousArithmeticRealizationPartIV §1.2 | yes | yes | (a) rise(i) = 5(2N − i); (b) dbl(r), stretch, E doubles, e, ht halved, ramp(stretch x) ≤ ramp(x)/2; (c) vol Pair(r) ≤ G³ |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.3 | yes | yes | receipts, ask, toll, score, merit = score − dust^8·ramp, award, near-winner; (d) award(lift) ≤ award under rolling |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.7 | yes | yes | (b) bills with test_θ ∈ Hom, haze, receipt; (c) invoices; (d) pads, award ≤ 0 |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.3 | yes | yes | (a) repeat(r, f) : r → f × r; (b) E(s) = size(u)·E(r) |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.5 | yes | yes | (a) piles, e, ht ≥ 0; (b) null pile, e = ht = 0; (d) rolling = traffic and e ≤ vol |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | decks, push, prod, independent sum, map |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes | ent with its laws; (f) the defect |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.11 | yes | yes | (a) refinery of height 0, motors; (b) T live where f and w are, additive up to ≡, row 0 is 0; (c) strokes and the depth rule c ≤ d(1 − q) + e·q, v ≤ 2q ≤ 4v |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.12 | yes | yes | (b) H(f) ≤ H(T_w f) + 2·vol(a)/N under the activation inequality, vol a ≤ H² |
| 1.7 | SimultaneousArithmeticRealizationPartIV §1.1 | yes | yes | (a) covering pairs; (d) data processing; (e) triangle, with the hypotheses 1.1, 1.5 and 1.7 use |
| 1.7 | SimultaneousArithmeticRealizationPartIV §2.6 | yes | yes | flat: δ(deck x)/E(r) ≤ dust^4 + vol(a)/G^100, δ being ent(x + x) − ent(x) of PressureLawsAndTaggedPacketsPartV §1.2(f) |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.12 | yes | yes | (b) displays, pairing and push; H₀ = ent·D/Z |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 1.7 | ActivationOfProjectedProductsPartII §4.15 | yes | yes | (c) the activation inequality of a studio |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.7 | yes | yes | (a) fits; (b) clear letters, flakes; (c) costumes, monotone, give Fit |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.9 | yes | yes | shades; (a) 0, negation, sums with sides and fees adding; (b) clear letters shaded with fee 0 under PrismAPI |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.12 | yes | yes | (c) minting, rate ≥ H − #I·fee, height ≤ sum of root heights; (d) clear letters and flakes along seats, flakes of multiplier pads |
| 2.8 | SimultaneousArithmeticRealizationPartIII §3.13 | yes | yes | (a) initial supply; (b) room, trim and the side inequality with N^6 and ε^16; (c) residues |
| 2.8 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 2.8 | SimultaneousArithmeticRealizationPartII §2.5 | yes | yes | (a) piles, e, ht ≥ 0; (b) null pile, e = ht = 0; (d) rolling = traffic and e ≤ vol |
| 2.8 | SimultaneousArithmeticRealizationPartII §6.18 | yes | yes | frames, tracks, (a) H(x) ≤ vol a and subadditivity, (b) listening |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | kits, estates under WAPI, traffic |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.7 | yes | yes | (a) fits; (b) clear letters, flakes; (c) costumes, monotone, give Fit |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.8 | yes | yes | grazing: q_∗ ≤ δ·(p + q)_∗ |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.9 | yes | yes | shades; (a) 0, negation, sums with sides and fees adding; (b) clear letters shaded with fee 0 under PrismAPI |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.11 | yes | yes | (b) dye property with #A ≤ 1/ε, side·e^width ≤ e^(1/ε), output trim + 2ε, side·e^(N/2), fee ε^100000·D/Z; (c) from an estate under WAPI and PrismAPI. It asks J to be a rectangle, which a site is in the parent |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.12 | yes | yes | (c) minting, rate ≥ H − #I·fee, height ≤ sum of root heights; (d) clear letters and flakes along seats, flakes of multiplier pads |
| 2.9 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 2.9 | ActivationOfProjectedProductsPartII §4.16 | yes | yes | (d) beams |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the definition of PrismAPI |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | kits, estates under WAPI, traffic |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.7 | yes | yes | (a) fits; (b) clear letters, flakes; (c) costumes, monotone, give Fit |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.9 | yes | yes | shades; (a) 0, negation, sums with sides and fees adding; (b) clear letters shaded with fee 0 under PrismAPI |
| 2.10 | SimultaneousArithmeticRealizationPartIII §3.13 | yes | yes | (a) initial supply; (b) room, trim and the side inequality with N^6 and ε^16; (c) residues |
| 2.10 | SimultaneousArithmeticRealizationPartIV §3.9 | yes | yes | entries with knob in [0, 1], top; (a) tuned; (c) loss ≤ 1/N and b + ε^16 ≤ 1; (e) protection |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.14 | yes | yes | (a) pump of height 0; (b) O tuned, live, equivariant; (c) fee |d − e|·leak for a signed cell table, leak ≤ s^5 |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.16 | yes | yes | (b) ears of σ∘f; with 5.14(b) the two coordinate formulas of 2.11(a) |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.21 | yes | yes | (a) go(x) ⊲ x at s^8·vol a, go(e∘x) ≡ e∘go(x); (d) H(graph) ≤ H + s^5 and H(graph x − go graph y) ≤ vol S + dust, no further hypothesis |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.22 | yes | yes | duets on S × S; (a) render bound 4·vol S + H(y + response) + 6s^5; (b) six quiet lyrics, mask lyric response |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.8 | yes | yes | grazing: q_∗ ≤ δ·(p + q)_∗ |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.12 | yes | yes | (c) minting, rate ≥ H − #I·fee, height ≤ sum of root heights; (d) clear letters and flakes along seats, flakes of multiplier pads |
| 2.12 | SimultaneousArithmeticRealizationPartIII §2.12 | yes | yes | (c) minting, rate ≥ H − #I·fee, height ≤ sum of root heights; (d) clear letters and flakes along seats, flakes of multiplier pads |
| 2.12 | SimultaneousArithmeticRealizationPartIII §3.13 | yes | yes | (a) initial supply; (b) room, trim and the side inequality with N^6 and ε^16; (c) residues |
| 2.12 | SimultaneousArithmeticRealizationPartIV §1.2 | yes | yes | (a) rise(i) = 5(2N − i); (b) dbl(r), stretch, E doubles, e, ht halved, ramp(stretch x) ≤ ramp(x)/2; (c) vol Pair(r) ≤ G³ |
| 2.12 | SimultaneousArithmeticRealizationPartIV §3.9 | yes | yes | entries with knob in [0, 1], top; (a) tuned; (c) loss ≤ 1/N and b + ε^16 ≤ 1; (e) protection |
| 2.12 | SimultaneousArithmeticRealizationPartII §2.5 | yes | yes | (a) piles, e, ht ≥ 0; (b) null pile, e = ht = 0; (d) rolling = traffic and e ≤ vol |
| 2.12 | SimultaneousArithmeticRealizationPartII §4.11 | yes | yes | (a) refinery of height 0, motors; (b) T live where f and w are, additive up to ≡, row 0 is 0; (c) strokes and the depth rule c ≤ d(1 − q) + e·q, v ≤ 2q ≤ 4v |
| 3.13 | SimultaneousArithmeticRealizationPartIV §1.2 | yes | yes | (a) rise(i) = 5(2N − i); (b) dbl(r), stretch, E doubles, e, ht halved, ramp(stretch x) ≤ ramp(x)/2; (c) vol Pair(r) ≤ G³ |
| 3.13 | SimultaneousArithmeticRealizationPartIV §2.7 | yes | yes | (b) bills with test_θ ∈ Hom, haze, receipt; (c) invoices; (d) pads, award ≤ 0 |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.9 | yes | yes | entries with knob in [0, 1], top; (a) tuned; (c) loss ≤ 1/N and b + ε^16 ≤ 1; (e) protection |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.10 | yes | yes | admissible origins, scopes, Social, honors; (d) ledger under WAPI, Rolling, Social; (e) |award| ≤ M_I³, ht ≤ M_I⁴ |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.11 | yes | yes | mask supplies, plays; (a) scope M_I; (c), (d) existence under WAPI and Rolling |
| 3.13 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 3.13 | SimultaneousArithmeticRealizationPartII §2.5 | yes | yes | (a) piles, e, ht ≥ 0; (b) null pile, e = ht = 0; (d) rolling = traffic and e ≤ vol |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.10 | yes | yes | admissible origins, scopes, Social, honors; (d) ledger under WAPI, Rolling, Social; (e) |award| ≤ M_I³, ht ≤ M_I⁴ |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.11 | yes | yes | mask supplies, plays; (a) scope M_I; (c), (d) existence under WAPI and Rolling |
| 3.14 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 3.14 | SimultaneousArithmeticRealizationPartII §2.5 | yes | yes | (a) piles, e, ht ≥ 0; (b) null pile, e = ht = 0; (d) rolling = traffic and e ≤ vol |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.18 | yes | yes | frames, tracks, (a) H(x) ≤ vol a and subadditivity, (b) listening |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.21 | yes | yes | (a) go(x) ⊲ x at s^8·vol a, go(e∘x) ≡ e∘go(x); (d) H(graph) ≤ H + s^5 and H(graph x − go graph y) ≤ vol S + dust, no further hypothesis |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | kits, estates under WAPI, traffic |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | (a) under WAPI every kit with an estate has traffic |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules; WAPI is named there as their conjunction with the tag rule |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the definition of PrismAPI |
| 3.15 | SimultaneousArithmeticRealizationPartIV §3.11 | yes | yes | mask supplies, plays; (a) scope M_I; (c), (d) existence under WAPI and Rolling |
| 3.15 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 3.15 | SimultaneousArithmeticRealizationPartIII §3.16 | yes | yes | (b) a house gives every item an initial supply, under WAPI and PrismAPI |
| 3.15 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules; WAPI is named there as their conjunction with the tag rule |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the definition of PrismAPI |
| 3.16 | SimultaneousArithmeticRealizationPartIV §2.3 | yes | yes | receipts, ask, toll, score, merit = score − dust^8·ramp, award, near-winner; (d) award(lift) ≤ award under rolling |
| 3.16 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 3.16 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | rolls, coupons, pads, palettes |
| 3.16 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (a) menus, fits (≤ M^5 slots, keys tokens of m or seeds); (c) p ∈ convexHull(E(m)); (h) contract |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §2.5 | yes | yes | expeditions, spent, fresh lots, Pay; its Check on the empty list of coupons asks the machine to work |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.10 | yes | yes | (b) tuned signals closed under products and homomorphisms |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.13 | yes | yes | machine works; Forward(a, dust), Active(a, fee(vol a)) for vol a ≤ H, the second under the activation inequality |
| 4.17 | SimultaneousArithmeticRealizationPartII §5.14 | yes | yes | (a) pump of height 0; (b) O tuned, live, equivariant; (c) fee |d − e|·leak for a signed cell table, leak ≤ s^5 |
| 4.17 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 4.17 | ActivationOfProjectedProducts §3.8 | yes | yes | (a) bids and stitching; (d) known from; (e) feet |
| 4.17 | ActivationOfProjectedProducts §5.12 | yes | yes | (c) seats; (d) batches off every finite root set |
| 4.18 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged under added roots, independent parts, feet known from each other; (d) rebate; (e) reads of rosters |
| 4.18 | SimultaneousArithmeticRealizationPartII §6.21 | yes | yes | (a) go(x) ⊲ x at s^8·vol a, go(e∘x) ≡ e∘go(x); (d) H(graph) ≤ H + s^5 and H(graph x − go graph y) ≤ vol S + dust, no further hypothesis |
| 4.18 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules; WAPI is named there as their conjunction with the tag rule |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the definition of PrismAPI |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §2.5 | yes | yes | expeditions, spent, fresh lots, Pay; its Check on the empty list of coupons asks the machine to work |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.3 | yes | yes | receipts, ask, toll, score, merit = score − dust^8·ramp, award, near-winner; (d) award(lift) ≤ award under rolling |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.7 | yes | yes | (b) bills with test_θ ∈ Hom, haze, receipt; (c) invoices; (d) pads, award ≤ 0 |
| 4.19 | SimultaneousArithmeticRealizationPartIV §3.10 | yes | yes | admissible origins, scopes, Social, honors; (d) ledger under WAPI, Rolling, Social; (e) |award| ≤ M_I³, ht ≤ M_I⁴ |
| 4.19 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 4.19 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged under added roots, independent parts, feet known from each other; (d) rebate; (e) reads of rosters |
| 4.19 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | rolls, coupons, pads, palettes |
| 4.19 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules; WAPI is named there as their conjunction with the tag rule |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the definition of PrismAPI |
| 4.20 | SimultaneousFeasibilityOfPricesPartIII §2.6 | yes | yes | the sixteen clauses, compared one by one with the route of 4.20 |
| 4.20 | SimultaneousArithmeticRealizationPartII §4.13 | yes | yes | machine works; Forward(a, dust), Active(a, fee(vol a)) for vol a ≤ H, the second under the activation inequality |
| 4.20 | SimultaneousArithmeticRealizationPartII §5.14 | yes | yes | (a) pump of height 0; (b) O tuned, live, equivariant; (c) fee |d − e|·leak for a signed cell table, leak ≤ s^5 |
| 4.20 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, cap; (b) fountain, twin; (c) matched piles with height and fee bounds; (d) runs; (e) screens and ask; (f) pages; (g) rolling iff traffic |
| 4.20 | ActivationOfProjectedProductsPartII §4.15 | yes | yes | (c) the activation inequality of a studio |
| 4.20 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules; WAPI is named there as their conjunction with the tag rule |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the definition of PrismAPI |
| 5.21 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes | yes | Reads, Quote with the cold bound p_τ(y@(−1) + G) ≤ −e(y) + H·leak, extra(m) |
| 5.21 | ActivationOfProjectedProducts §4.9 | yes | yes | (b) start prices; (d) independent parts |
| 5.21 | ActivationOfProjectedProducts §5.13 | yes | yes | (a) start price of a roster; (c) a seat read at depth t adds t·rate |
| 5.22 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes | yes | Reads, Quote with the cold bound p_τ(y@(−1) + G) ≤ −e(y) + H·leak, extra(m) |
| 5.22 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged under added roots, independent parts, feet known from each other; (d) rebate; (e) reads of rosters |
| 5.22 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (a) menus, fits (≤ M^5 slots, keys tokens of m or seeds); (c) p ∈ convexHull(E(m)); (h) contract |
| 5.22 | ActivationOfProjectedProducts §4.11 | yes | yes | (b) extension rule; (c) monotonicity, subadditivity, constants have entropy 0 |
| 5.22 | ActivationOfProjectedProducts §5.13 | yes | yes | (a) start price of a roster; (c) a seat read at depth t adds t·rate |
| 5.23 | SimultaneousArithmeticRealizationPartII §5.17 | yes | yes | (b) vol S ≤ ρ + L·vol S + s with the hypothesis rate(pump) ≤ H(w) + H·leak |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.21 | yes | yes | (a) go(x) ⊲ x at s^8·vol a, go(e∘x) ≡ e∘go(x); (d) H(graph) ≤ H + s^5 and H(graph x − go graph y) ≤ vol S + dust, no further hypothesis |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.22 | yes | yes | duets on S × S; (a) render bound 4·vol S + H(y + response) + 6s^5; (b) six quiet lyrics, mask lyric response |
| 5.23 | ActivationOfProjectedProductsPartII §4.15 | yes | yes | (c) the activation inequality of a studio |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules; WAPI is named there as their conjunction with the tag rule |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the definition of PrismAPI |
| 5.24 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (a) menus, fits (≤ M^5 slots, keys tokens of m or seeds); (c) p ∈ convexHull(E(m)); (h) contract |
| 5.24 | SimultaneousFeasibilityOfPrices §3.12 | yes | yes | (e) wallet bank |
| 5.24 | SimultaneousFeasibilityOfPrices §3.13 | yes | yes | the inventory theorem, recalled without a status of its own; proved as the next row |
| 5.24 | SimultaneousFeasibilityOfPricesPartII §5.17 | yes | yes | (e) for every palette, extra and wallet bank the contract holds; its Check on an empty extra agrees with the Check of 5.24 |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.6 | yes | yes | the sixteen clauses, compared one by one with the route of 4.20 |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes | yes | Reads, Quote with the cold bound p_τ(y@(−1) + G) ≤ −e(y) + H·leak, extra(m) |
| 5.24 | SimultaneousFeasibilityOfPricesPartIV §5.20 | yes | yes | every ready expedition has a wallet bank for its extra laws, for every environment |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules; WAPI is named there as their conjunction with the tag rule |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | the definition of PrismAPI |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | PrismAPI holds (status T2) |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (d) WAPI holds, T1 from (c) and 3.8 |

The sections of the parent SimultaneousArithmeticRealization that Layers 2–5 use stand in the Dependencies paragraphs, not on Needs lines (the Conventions say so), so they have no row above; see "Not verifiable".

Dependency check, as run:

```
depcheck: 140 roadmaps, 703 edges, 0 problem(s)
```

Section check, as run (the pull-request numbers and commit ids of the heads left out):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProducts; SimultaneousArithmeticRealizationPartII; SimultaneousArithmeticRealizationPartIV; SimultaneousFeasibilityOfPrices; PressureLawsAndTaggedPacketsPartV; SimultaneousFeasibilityOfPricesPartIII; ActivationOfProjectedProductsPartII; PressureLawsAndTaggedPacketsPartIV; SimultaneousArithmeticRealizationPartIII; PressureLawsAndTaggedPacketsPartIII; PressureLawsAndTaggedPackets; SimultaneousFeasibilityOfPricesPartII; SimultaneousFeasibilityOfPricesPartIV
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. The change of the pull request is the package folder and the merge-order line; `additions.json` is empty and the README has no gap.

## Verified sound

- Declarations read: 0 (the Lean file is its docstring, one import that exists at the pin, and an empty namespace; no `lemma`, no `set_option`, no `sorry`).
- Targets read: 24 sections (77 lettered clauses) and the Conventions, every line; 40 rows of computed values above.
- Checks tested: 47 (the 43 Checks of the sections and the 4 witnesses of the Conventions), of which 45 hold, one is false (R01) and one could not be evaluated (below). None is vacuous: each either evaluates the section's inequality at an extreme of the scale or names the wrong variant it excludes (arm = 1/v, rise(i) = 5i, fee ε^100, knob b′ = b, `all` at table marks, sign +1).
- Sibling citations checked: 160 Needs-line citations of 13 roadmaps (table above), all found and all stating what is used; the further sections cited only in Conventions, Scope and contracts (for example SimultaneousArithmeticRealizationPartIV §§2.5 and 3.8, ActivationOfProjectedProductsPartV §3.14(d), SimultaneousFeasibilityOfPricesPartII §2.7, PressureLawsAndTaggedPackets §1.6) exist with the cited subject. The section of EntropyAndSourceCoding named in Scope exists at the head of PressureLawsAndTaggedPacketsPartV as §1.4 with the two statements in the order the README pairs them.
- Pinned declarations: `convexHull_mono` (Mathlib/Analysis/Convex/Hull.lean), `ZMod.valMinAbs` (Mathlib/Data/ZMod/ValMinAbs.lean, values in (−n/2, n/2]), `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean).
- Locators verified: all 10 of OAI26TSF (Definition 5.24, p. 80; Theorem 9.6, p. 228; Lemma 9.7, p. 231, loss 2LC + δ_9 at OAI26TSF line 11508; Theorem 9.9, p. 238; Theorem 9.27, p. 260, with n, M, g and the retained places at lines 12968–12977; Definitions 9.29 and 9.30 and the passage on a linear image, p. 262; Section 9.5, p. 262; the passage on one repetition count, pp. 270–271, \|S\| ≤ M^5 at line 13513); OAI26BSD Proposition 3.43, p. 63, whose proof cites Theorem 9.27 (OAI26BSD line 3084); and 13 of the 32 files of OAI26lib, read at commit 25d68c0 from the authors' repository: Gate/Curtain (relax, audience), Gate/Audience (fullAudience, whose only arguments are the two instances), Gate/Run (the six declarations named in 3.14, and rolling as the pair of the estate's traffic and the cap), Gate/Trip/Ready (the sixteen fields, the house used through atSpace, absorb and pay_lot), Gate/Trip/Steady (absorb: the hinge with left z, right x and sign −), Gate/Trip/Cash (cost, pay, pay_lot through rolling and social), Gate/Hinge/Triad (the eleven declarations named in 1.1), Gate/Hinge/Toll (duoDeck, the lifted ask, squeeze with dust^48 and dust^8), Gate/Hinge/Winner, Gate/Hinge/Flat (launch, display_sum, Steady.flat), Gate/Tag/Pass (print, steady), Gate/Tag/Seal, Gate/Encore/End.
- Ownership: no roadmap on main or open states hinges, steadiness, loot, duo decks, the trip, choruses or the composition 5.24(d); SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIV leave that composition to this roadmap in their own scope sections. No overlap with an open pull request was reported or found.
- Filed text: 25 sections compared (the filed text of board issue 41551), with the Scope, Deep terms, Known mathematics, Notation and Owned-elsewhere paragraphs and the statuses of all 24 sections; departures: none. The route of the filed §14(b) cites "Part II §4(b)" for the estate's traffic, where that roadmap has joint packets; the package cites the statement at PressureLawsAndTaggedPacketsPartIV §2.3(a), where it stands, and the design's report records it. Beyond the filed text the package adds 3.14(g), 4.18(b), 4.19(d), 4.20(b), 5.24(d) and 5.24(e); each was checked above, and the claims about how the library's terms use the house in 4.18–4.20 agree with the three files.

## Not verifiable

- The parent SimultaneousArithmeticRealization has no README on main, in an open pull request or in the merge order. Its 14 cited sections (§§1.2, 1.6, 2.7–2.11, 3.12–3.15, with 1.1, 4.16 and 4.17 in prose) could be compared only with the parent's filed text on the board (its §§2, 6(g) and 7–15), where the dial inequalities, W ≥ ε^101, the definitions of items, demands, scripts, casts, Meets, Direct, Limit, Quality, Voice with its ten clauses, shows, houses and Audience agree with what this README uses. The section ids themselves cannot be resolved. The last repair marked the finding on this as not actionable in the package; its reason (admitting the parent is not a repair worker's decision) stands, and I do not raise it again. It is put to the human reviewers below.
- 19 of the 32 library files named in Locators lines were not opened (Hinge/Turn, Poster, Wind, Open, Loot, Stable; Bridge/Timer; Tag/Print, Ink, Poster; Cash/Company, Direct; RunInitial; Trip/Lineup, Direct; Encore/Soloist, Stage; Production; Ambient/Perform): their declaration names and the T2 routes of 1.3, 2.8, 2.9, 2.11, 5.21–5.23 were checked for internal consistency and against the supplier sections only.
- The second Check of 5.23 (the clause graph at the zero table) and the route of 5.23(e) for keeps and keepsSlot depend on the parent's definitions of IsGraph, Keeps and PlainSum, read only in the parent's filed text.
- That printed page numbers of the two manuscripts equal page positions was taken from the manifest's note and not rechecked.

## Questions for the author

- none

Source independence: 21 passages compared with 3 sources (7 of OAI26TSF, 1 of OAI26BSD, 13 files of OAI26lib, against the Comparison section and the routes of 1.6, 1.7, 2.12, 3.14, 4.18–4.20 and 5.24), none shared beyond titles quoted as names; largest share OAI26lib, 33 of 52 locators; contents compared with OAI26TSF Section 9 (9.1–9.5): independent; OAI26lib has no table of contents, and 19 of its 32 files were not read.

Research link: 5.24(c) is the formal counterpart of Theorem 9.27 of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (preprint, 2026), cited by Proposition 3.43 of OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (preprint, 2026); rests on both texts as read and on the README's Summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is carried by the OpenAI mathematics collection (openai/math, unrefereed; 5.24(c) is its fullAudience, read at commit 25d68c0). Field: mathematics (number theory), from the two preprints as read.

## Source issues

- none

## For the human reviewers

- Supplier: SimultaneousArithmeticRealization, whose §§1.2–3.15 Layers 2–5 use, is not on main, not an open pull request and not in the merge order; the README cites it in Dependencies paragraphs only. Whether the package waits for it is yours to decide.
- Licence: all three sources are files of the repository openai/math at commit 25d68c0, recorded as Apache-2.0, machine-written and unrefereed (`sources.toml`). The README restates the library's statements in its own words; `Suggested.lean` declares nothing.
- Arrangement: Layers 1–5 group the library's Gate subfolders (Hinge; Tag; Cash and Run; Trip; Encore and Curtain), as the filed sections do; the library has no ordered contents, and the Needs lines force the order of the layers.
- Not tested: 19 of the 32 files of OAI26lib, the source with the largest share of locators, were not read; wording and routes of 1.2–1.5, 2.8–2.11, 3.13, 3.15, 3.16, 4.17 and 5.21–5.23 were not compared with them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b0a9fcd53af542fca420590ad6d70d1373f597d8", "job": "RT-SimultaneousArithmeticRealizationPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
