<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45734#issuecomment-8082790552 -->
Red team round 2 pass a (claude) of 139f977

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (OAI26TSF: Theorem 9.27, its data paragraph, Lemma 9.7, Definition 5.24, Definitions 9.29–9.30, the linear-image passage, the repetition-count passage; OAI26BSD Proposition 3.43; OAI26lib Gate/Curtain.lean against the route of 5.24), none shared (longest common run 6 words, "satisfy the hypotheses of Theorem 9.9"); largest share OAI26lib, the Locators line of all 24 sections; contents compared with OAI26TSF Section 9: independent; OAI26lib has no table of contents and 31 of its 32 cited files were not read in this pass.

**Research link:** 5.24(c) is the formal counterpart of Theorem 9.27 of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (preprint, 2026), which Proposition 3.43 of OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (preprint, 2026) cites; rests on both texts as read and on the README's Summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is carried by the OpenAI mathematics collection (openai/math, unrefereed; 5.24(b) is its `audience`, read at commit 25d68c0). Field: mathematics (number theory), from the two preprints as read. No source author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and one format note, neither blocking. All eight remarks of the first round are repaired at this head and no repair introduced an error. The second full pass, with every statement recomputed and all 58 distinct supplier sections of the Needs lines opened at their heads, found no false statement, no missing hypothesis and no departure from the filed text.

## The first round, remark by remark

| earlier remark | state at this head | witness |
| --- | --- | --- |
| pass a, F01 (P2): the Check "The error budget" of 5.23 ended in a constant ≤ s | repaired | The Check now reads "s² + 6s^5 = s·(s + 6s^4) ≤ s·(10^(−6) + 6·10^(−24)) ≤ s, and ε ≤ s^(10^6) gives ε^16 ≤ s², so ε^16 + 6s^5 ≤ s² + 6s^5 ≤ s". At s = 10^(−60000): s·(10^(−60000) + 6·10^(−240000)) ≤ s holds; ε^16 = s^(1.6·10^7) ≤ s². |
| pass b, F01 (P2): the opening of Layer 2 said 2.9(b) and 2.11(b) take neither instance | repaired | "take neither WAPI nor an estate (2.9(b) and 2.11(b) take PrismAPI alone)". Against the twelve lettered statements of 2.8–2.12: estate only 2.8, 2.9(a), 2.10(b); estate and PrismAPI 2.9(c), 2.10(d), 2.11(c), 2.12(a), 2.12(b); PrismAPI alone 2.9(b), 2.11(b); nothing 2.10(a), 2.10(c), 2.11(a). The sentence is true of all twelve. |
| pass a, C01 and pass b, C03: 3.14(f) named no play and 3.13 was not among the needs of 3.14 | repaired | "for every shard r, every play q of t at r and every key k other than a table mark, the supplier of q at k (3.13) is steady at dust"; "§§1.1, 1.6, 1.7, 2.12 and 3.13" on the Needs line and "3.14 needs 1.1, 1.6, 1.7, 2.12 and 3.13" in the Dependencies of Layer 3. 3.13 needs nothing of 3.14: no cycle (the section check below agrees). |
| pass a, N01 and pass b, C02: four supplier sections cited by Checks alone | repaired | The Conventions bullet on Needs lines now says that a section cited only by a Check is listed in neither place, and names the four (SimultaneousArithmeticRealizationPartII §6.21 in 1.1, ActivationOfProjectedProductsPartII §3.12 and ActivationOfProjectedProducts §1.1 in 1.3, SimultaneousArithmeticRealizationPartII §6.18 in 1.7). I opened all four: each states what its Check uses. |
| pass b, C01: four computations at parameter values no dial takes | repaired | 1.3: "At every dial … 20N·ε² ≤ 20H·H^(−2·10^10) ≤ 1"; 2.10: "for every N ≥ 10^6 (D2) is at most (1/4 + 2·10^(−6))·N^10"; 2.11: "For every s ≤ 10^(−6) (D3)"; Examples of Layer 1: "for every H ≥ 10^6". Each recomputed in the table below. |
| pass b, C04: "every use is under Rolling(t)" | repaired | "except 3.13(a) and 3.16, which hold for either value: a near-winner is defined by the award itself, the value of a demand's coupon is the award of its bill, and the award of a pad is at most 0 with no hypothesis". Checked at the supplier: near-winner is "award(q) ≤ merit(x) + dust^64" (SimultaneousArithmeticRealizationPartIV §2.3) and award(padded) ≤ 0 is stated with no hypothesis (its §2.7(d)). |
| pass b, N01: remarks inside the Dependencies paragraphs | repaired in part, as the repair says | The negation of 4.19 is now "its clauses (b) and (d) need only 3.13 and 4.17 with these sections of the suppliers"; the two "needs only" clauses of 3.14(g) and 5.24(d) stay. All three are true of the routes; see N01 below for the one loose phrase. |
| pass b, question on 1.3(f), "for every real k" | settled, no change needed | The secant bound of ActivationOfProjectedProducts §4.10(d) reads "If Bid_τ(v′, s∗A + T, x) and T is valid at v′ for the step, then q_step(v′, T) ≤ x − s·charge + bonus(v′)" with no condition on s, and its route bounds the price by the bill at the clock cons(s, κ), a price being the infimum of its bills (its §3.7(b)). 1.3(f) is that statement at s = k. |

## C01 — The Conventions say that "T1 given cited" marks a route through a cited section of weaker status, and several sections marked plain T1 have such a route

A reader who uses the status labels to see which statements rest on outlined (T2) material is told by the bullet "Sources and status" that the label "T1 given cited" is written "when a cited section on the route has a weaker status". The label is in fact written only on the clauses this part adds (3.14(g), 5.24(d), 5.24(e)), and there it does not always follow that rule either. Three instances, each opened at the supplier's head: 1.4 is "T1" and its route is matching and the ramp bound of SimultaneousArithmeticRealizationPartIV §4.13(c) and (d), whose status there is "(c), (d) T2"; 4.19 is "T1" and its clauses (a) and (b) rest on the same §4.13(c); 3.14(b) is "T1" and is clause (g), itself "T1 given PressureLawsAndTaggedPacketsPartIV §2.3(a)" (T2 there). Conversely 5.24(d) is "T1 given the cited" although both sections on its route, SimultaneousFeasibilityOfPricesPartIV §5.20 and SimultaneousFeasibilityOfPricesPartII §5.17(e), are T1 at their heads.

No statement and no filed status is wrong: the filed text defines T1 as "complete from earlier sections, the cited sections and Mathlib", whatever the status of what is cited, and the 24 sections carry their filed statuses. Only the added half-sentence misdescribes them. The smallest change is to that half-sentence, for example: «a T1 route is complete given the sections it cites, whatever their status; on the clauses added beyond the family's numbering the cited sections are named ("T1 given …")». The statuses themselves should not change.

## N01 — "with these sections of the suppliers" in two Dependencies remarks takes in sections the clauses do not use

In the Dependencies of Layer 4, 4.18(b) and 4.19(b), (d) are said to need only 3.13 and 4.17 (and 1.1) "with these sections of the suppliers"; the list before it includes PressureLawsAndTaggedPackets §2.1 and PressureLawsAndTaggedPacketsPartIII §3.7, which 4.18(b) and 4.19(b) do not take, and 4.19(d) takes only the first. "with the sections of SimultaneousArithmeticRealizationPartII and PartIV named above" (and, for 4.19(d), §2.1) would say it exactly.

## The adversarial pass

`packages/SimultaneousArithmeticRealizationPartV/Suggested.lean` declares nothing: a module docstring, one import (`Mathlib.Basic.Real.Basic`, which exists at the pinned Mathlib) and an empty namespace. The table of Lean declarations is therefore empty (0 declarations; no section, variable or instance context), and there was no signature to elaborate. The table below has one row per bold README target or group; the values are my own.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions (D1)–(D5) | H = 10^6; 1/s = M^(1/1000), M = 10^6 | s^k·H^j ≤ H^(j − 10000k) ≤ 1 for k ≥ j/10^4; ε ≤ s^(10^6) ≤ H^(−10^10); 2M/s ≤ 2·M^1.001 ≤ M²; N ≥ G^10000 ≥ 2G^100 | hold | none |
| Conventions, arm | q = (1 − s^10)v | arm·q = 2 − 2s^10 ≥ 1; with arm = 1/v it is 1 − s^10 < 1 | holds, wrong variant excluded | none |
| Conventions, fee scales | dyefee/ε against pagefee | ε^99999/E(r) ≤ ε^10000/E(r) | holds | none |
| 1.1(a) | data processing with f = 0 | 0 − 0 ≤ H(y + σT x) − H(y), so gain ≥ 0 | holds | none |
| 1.1(c), (d) | e(p) = vol(a); the shape with no slots; R larger than the three roots | H(z_h) ≤ vol(a) = e(p), gain ≤ 0; vol = 0 gives e = 0; entropy unchanged by added roots (PartII §3.6(c)) | hold | none |
| 1.1 Checks | null pile | H(z) ≤ 0 + (0 + s^8·vol a) by subadditivity and listening | holds | none |
| 1.2(a), (b) | x = 0; ψ = 0; (b) from (a) | H(z∘ψ) ≤ 0 + H(z∘ψ) + s^8·vol c; (z, w − Tu) + T(x, u) = (z + Tx, w) | hold | none |
| 1.3(d) at (0, 1, arm), (−1, −1, −1) | q = (1 − s^10)v | 1 ≤ 2 − 2s^10; −1 ≤ −(1 − q) − q = −1 | hold | none |
| 1.3(e), (f), (g) | (d) at (0, 1, arm) stitched with arm∗C_h; (f) at k = 1 | H(z_h) ≤ e + arm·fuel + arm·p_τ(C_h); open price of pair@(−1) ≤ (−2e − fuel) + fuel − credit; rebate (PartII §3.6(d)): H_open ≥ 2e + credit | hold | none |
| 1.3(h) and its Check | row i ≥ 1, q ≤ (1 + s^10)v ≤ 2ε² | rise(i − 1)(1 − q) − arm·q ≥ rise(i) + 5 − 20N·ε² − 4 ≥ rise(i); price ≤ 2·ramp − arm·fuel + arm·fuel − arm·credit ≤ 2·ramp − gain; with rise(i) = 5i: 5i ≤ 5(i − 1)(1 − q) − arm·q fails | holds, wrong variant excluded | none |
| 1.3(i) | bid of (g) extended by pair@0 | p_τ(C_h) ≤ H(pair) − 2e − fuel, so credit ≤ H(pair) − 2e | holds | none |
| 1.4 | full pile; matching at the open frame | ht(q) ≤ 2ht(p); e(q) = H_open ≥ 2e; ramp(q) ≤ p(run(pair_h)) ≤ 2·ramp − gain; full: 2·vol a ≤ e(q) ≤ vol(a × a) | holds | none |
| 1.5(a) | n = 0; I empty | H(test(x_y, fog + n)) − ask ≤ [e(p) + H(fog + n)] − [e(p) + Σe_j]; n = 0: ask ≤ ask | holds | none |
| 1.5(b), (c) | I empty; U = roots W ∪ {root f} | Σ_j (e_j + δ) = Σe_j + #I·δ; U is disjoint from {root y} ∪ roots W′ under the stated hypotheses; second bound ask + #I·δ | hold | none |
| 1.5(d) | 1.2(b) at x = x_h, u = fog_W, z = y_h, w = fog_W′ | ask + (ask + #I·δ, by (c) at −σ) + s^8·vol(dst_θ) | holds | none |
| 1.6(a), (b) | merit = score − dust^8·ramp | toll(stretch x) ≤ toll(p) + dust^48/2; merit(stretch x) ≥ merit(p) − 2L·dust^48 + dust^8·g/2 and ≤ merit(p) + dust^64; so dust^8·g ≤ 2·dust^64 + 4L·dust^48; ×H^16 at H = 10^6, L ≤ H: 2·10^(−288) + 4·10^(−186) ≤ 1 | holds | none |
| 1.6(c) | #I = vol(dst) = H² | H^(−62) + H^(−79998) ≤ H^(−48), margin H^14/2 | holds | none |
| 1.7(a)–(c) | fountain; triangle with X = T x_u, Z = −x_z, Y = −T x_w | H(Tx_u + Tx_w) ≤ (e + δ) + (e + δ) − e; defect/E ≤ 2·dust^8 + 2·vol/N ≤ dust^4 + vol/G^100 | holds | none |
| 2.8 | #slots = 1/ε, n = 1, W = ε^101, λ = 2 | #pages·pagefee ≤ (2E(r)/(nW))·(1/ε)·ε^10000/E(r) = 2·ε^9898 ≤ ε^16; with fee ε^100·D/Z: 2·ε^(−2) | holds, wrong variant excluded | none |
| 2.9(a)–(c) | ℤ/4; w = N^10, width = nG | 0, 1, 2, 3 ↦ 0, 1, 2, −1; \|−1\| ≤ 1, 3 > 1, 3 ≤ 4; N^10 + nG ≤ 2H^10 ≤ H^(10^10) ≤ 1/ε; 2·#D ≤ 2/s ≤ 1/ε; output of the dye property: trim + 2ε, side·e^(N/2), fee ε^100000·D/Z = dyefee(r) | hold | none |
| 2.10(a) | i = 2N − 1, b = 1; b = N^10 | room ≤ N^10/4 + 2N^9 ≤ (1/4 + 2·10^(−6))·N^10; trim ≤ s^5/4 + 2N·s^6 ≤ (3/4)s^5 as 4Ns ≤ 1; (1 + 1/ε)·bulk ≤ e^(face + N/2 + 2·log(1/ε)) ≤ e^(N^10); room(N^10, 0) = (5/4)N^10 > face | holds; b ≤ 1 needed | none |
| 2.10(c), (d) | n = 0, −1; one glyph | sides e^face + bulk/ε ≤ e^(N^10), trim ≤ s^5, fee dyefee/ε ≤ pagefee: Manuscript at (N^10, s^5); 2.8 at λ = 1: H ≤ e(p) + ε^16 ≤ β + ε^16 | hold | none |
| 2.11(a)–(c) | 𝒯 = 0; identity scalar | term of (b): Draft(edge, e^face, 0), below a glyph; term of (c): Draft(edge + 2ε, e^(face + N/2), dyefee) = a glyph exactly; at most M and M² ≤ 1/ε terms; share (1 + s^8)·ε·s^20 ≤ ε | hold | none |
| 2.12(a) | row i ≥ 1; row 0 | e^(room(b, i)) + e^(room(b, i − 1) + N/2) ≤ e^(room(b, i))·(1 + e^(N^6 − N^8)) ≤ e^(room(b + ε^16, i)) as N^8 − N^6 ≥ 16·log(1/ε); trim(i − 1) + 2ε ≤ trim(i − 1) + s^6 ≤ trim(i) | holds; b′ = b fails | none |
| 2.12(b) | protection with ht(q) ≤ ht(p.x), knob b + ε^16 ≤ 1 | H(pair) ≤ 2e(q) + ε^16 ≤ 2e(p.x) + 2ε^8 + ε^16; gain ≤ (2/ε²)(2ε^8 + ε^16) = 4ε^6 + 2ε^14 ≤ 5ε^6 ≤ H^(−64) | holds | none |
| 3.13(a)–(c) | no demands and no items; `all` at a table mark | vol Pair ≤ G³ ≤ M_I; cost at mask(u) ≤ G^4 + 1/N ≤ M_I^4; \|award\| ≤ M_I³ ≤ M_I^5; rate vol Pair = 2·vol S ≠ vol S | hold, wrong variant excluded | none |
| 3.14(a)–(g) | null pile at volume M_I; nil key, demand, mask(u), mask(none) | s^8·M_I·H ≤ H^(−80000)·H² ≤ 1; the two admissible origins are 1.1(c) and 2.12(b); scope H² gives the three hypotheses of 1.6(c); dust^8, dust^64, 0 ≤ dust | hold | none |
| 3.15 | no demands | SimultaneousArithmeticRealizationPartIV §3.11(c), (d) under WAPI and Rolling; fountain: e = vol Pair, ht = 0 | holds | none |
| 3.16 | M_I = 2 | 1 + M_I ≤ M_I^5; a catalog context of at most M^5 slots fits every menu (key slots become seeds); award ≤ merit + dust^64 ≤ −ht + L·e − 2L·toll + dust | holds | none |
| 4.17(a)–(e) | a table with an entry 2; d = d′ | fix = 0, issue (note, 0); fee \|d − d′\|·leak = 0 | hold | none |
| 4.18(a), (b) | nil key; sign +1 | hinge (left z, right w, f, −1): z_h = note_w − T_f note_z, H ≤ e + dust; table marks: vol S + dust (PartII §6.21(d)) = rate(k) + dust | holds | none |
| 4.19(a)–(d) | empty list | L·e(p) − 2L·toll(p) − S_d − c ≤ ht(p) ≤ spent(τ_F) = Σ ht − Σ wt·earned; empty list: Pay(·, ·, ·, 0) iff spent ≥ 0, which (a) gives at every frame | hold | none |
| 4.20(a), (b) | the sixteen clauses of SimultaneousFeasibilityOfPricesPartIII §2.6 one by one | (13): fee \|t\|·leak ≤ \|t\|·dust, leak ≤ H^(1 − 10^10 − 200000); (14): (d, d′) = (0, −1), fee leak; (15) asks keys only, as 4.18 states; (16) asks traces good for y + side, which are frames | holds | none |
| 5.21(a), (b) | one-slot context | start price of a roster has the term Σ s_i·rate(d_i) (ActivationOfProjectedProducts §5.13(a)): u·rate(k) | holds | none |
| 5.22 | start{y}, G = 0 | p(y@(−1)) = −e(y); rebate at f = y, A = G: e(y) ≤ H_F(horn) + H·leak | holds | none |
| 5.23(a)–(e) | s = 10^(−6) and s = 10^(−60000) | s² + 6s^5 = s(s + 6s^4) ≤ s; ε^16 ≤ s²; render bound 4·vol S + H(ŷ′ + response) + 6s^5, quiet: H(response) ≤ s² | hold | none |
| 5.24(a) | E′ = E; E(m′) = ∅ | only Prices mentions E, through p ∈ convexHull(E(m)); `convexHull_mono`; the set {menu(m′)} has no table, so no contract | holds | none |
| 5.24(b)–(e) | a theater with no house | (b) is the library's `audience` step by step (play, Meets, readiness, bank, relax, chorus, voice); (d): §5.20 then §5.17(e), both for every environment and palette; (e): PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d) | hold (given the cited) | none |
| Scope: Shannon counterparts | the pairing "respectively" | data processing ↔ the second statement (submodularity, B trivial), triangle ↔ the triangle form of the first statement, as SimultaneousArithmeticRealizationPartIV §1.1 pairs them and as §1.4 of EntropyAndSourceCoding states them at the head of PressureLawsAndTaggedPacketsPartV | holds | none |

Headline theorems, from the README: the realization theorem (5.24(c), with (b) and (e)); ready expeditions have contracts (5.24(d)); absorption (1.6(c) with 1.7(c)); readiness (4.20). None is statable at the pins: neither pinned library has theaters, piles, traces, palettes, expeditions or the classes WAPI and PrismAPI, whose owners are roadmaps still in pull requests. Each is named in the module docstring with the carriers it lacks, and nothing is stated in its place. No padding: the file has no declaration.

## Supplier citations

Every supplier named on a Needs line is earlier in the merge order and is an open pull request that adds its roadmap. I opened each of the 58 distinct sections at its head and read the clauses used; the note gives what the section states.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealizationPartII §2.5 | yes | yes | (a) piles, e, ht ≥ 0; (b) the null pile, e = ht = 0; (d) rolling = traffic and e ≤ vol |
| 1.1 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged by added roots, independent parts, feet known from each other; (d) the rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 1.1 | SimultaneousArithmeticRealizationPartII §4.11 | yes | yes | (a) refinery of height 0, motors; (b) T_w live where f and w are, additive up to ≡, 0 on row 0, the beam of the previous row elsewhere; (c) strokes, the rule c ≤ d(1 − q) + e·q, v ≤ 2q ≤ 4v |
| 1.1 | SimultaneousArithmeticRealizationPartII §6.18 | yes | yes | frames and tracks; (a) H(x) ≤ vol a, subadditivity, H(e∘x) ≤ H(x); (b) listening, x ⊲_d s gives H(x) ≤ H(s) + d |
| 1.1 | SimultaneousArithmeticRealizationPartIV §1.1 | yes | yes | (a) covering signals; (d) data processing; (e) the triangle, each at a clean start with s ∩ t = ∅ |
| 1.1 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 1.1 | ActivationOfProjectedProducts §4.11 | yes | yes | (a) entropy at a foot, H ≥ 0, a bid bounds H; (b) extension rule; (c) monotone, subadditive, 0 on constants |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.18 | yes | yes | frames and tracks; (a) H(x) ≤ vol a, subadditivity, H(e∘x) ≤ H(x); (b) listening, x ⊲_d s gives H(x) ≤ H(s) + d |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.21 | yes | yes | (a) go(x) ⊲ x at s^8·vol a, go(e∘x) ≡ e∘go(x), go on pairs; (b) bands; (d) H(graph x) ≤ H(x) + s^5 and H(graph x − go(graph y)) ≤ vol S + dust |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | grids, shapes, Hom, volumes, contexts, tables, catalogs |
| 1.3 | ActivationOfProjectedProducts §3.7 | yes | yes | (d) homogeneity p(r∗X) = r·p(X) for r ≥ 0; prices are limits of bills, bounded below by their infimum |
| 1.3 | ActivationOfProjectedProducts §3.8 | yes | yes | (a) bids, stitching of bids; (d) known from, appended at fee 0 at equal depths; (e) feet known from each other |
| 1.3 | ActivationOfProjectedProducts §4.9 | yes | yes | (b) roots(s, d) with value d·Σ e; (c) liveness on start(s); (d) independent parts add |
| 1.3 | ActivationOfProjectedProducts §4.10 | yes | yes | (d) readiness of (A, B), the step, and the secant bound q_step(T) ≤ x − s·charge + bonus, with no sign condition on s |
| 1.3 | ActivationOfProjectedProducts §4.11 | yes | yes | (a) entropy at a foot, H ≥ 0, a bid bounds H; (b) extension rule; (c) monotone, subadditive, 0 on constants |
| 1.3 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged by added roots, independent parts, feet known from each other; (d) the rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 1.3 | SimultaneousArithmeticRealizationPartII §4.11 | yes | yes | (a) refinery of height 0, motors; (b) T_w live where f and w are, additive up to ≡, 0 on row 0, the beam of the previous row elsewhere; (c) strokes, the rule c ≤ d(1 − q) + e·q, v ≤ 2q ≤ 4v |
| 1.3 | SimultaneousArithmeticRealizationPartIV §1.2 | yes | yes | (a) rise(i) = 5(2N − i), 0 ≤ ramp ≤ 10N·e; (b) dbl(r), stretch, E(dbl r) = 2E(r); (c) vol Pair(r) = 2·vol S(r) ≤ G³ |
| 1.3 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.12 | yes | yes | (b) displays, H₀ = ent·D/Z, pairing over disjoint roots and push |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 1.4 | SimultaneousFeasibilityOfPricesPartIII §1.2 | yes | yes | (b) thawing: H_τ(X; f) ≤ the entropy at the clean start of roots(τ) |
| 1.4 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged by added roots, independent parts, feet known from each other; (d) the rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 1.4 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | decks, push, prod, the independent sum, map along homomorphisms |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | decks, push, prod, the independent sum, map along homomorphisms |
| 1.5 | SimultaneousArithmeticRealizationPartIV §1.1 | yes | yes | (a) covering signals; (d) data processing; (e) the triangle, each at a clean start with s ∩ t = ∅ |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.3 | yes | yes | receipts, ask, toll, score, merit, award = sSup with junk 0, near-winner: award ≤ merit + dust^64; (d) award(lift) ≤ award under rolling |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.7 | yes | yes | (b) bills, haze, receipt; (c) suppliers and invoices; (d) pads: 2·toll = e, award ≤ 0 with no hypothesis |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.12 | yes | yes | (b) displays, H₀ = ent·D/Z, pairing over disjoint roots and push |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 1.5 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged by added roots, independent parts, feet known from each other; (d) the rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.18 | yes | yes | frames and tracks; (a) H(x) ≤ vol a, subadditivity, H(e∘x) ≤ H(x); (b) listening, x ⊲_d s gives H(x) ≤ H(s) + d |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.21 | yes | yes | (a) go(x) ⊲ x at s^8·vol a, go(e∘x) ≡ e∘go(x), go on pairs; (b) bands; (d) H(graph x) ≤ H(x) + s^5 and H(graph x − go(graph y)) ≤ vol S + dust |
| 1.5 | ActivationOfProjectedProducts §4.11 | yes | yes | (a) entropy at a foot, H ≥ 0, a bid bounds H; (b) extension rule; (c) monotone, subadditive, 0 on constants |
| 1.6 | SimultaneousArithmeticRealizationPartIV §1.2 | yes | yes | (a) rise(i) = 5(2N − i), 0 ≤ ramp ≤ 10N·e; (b) dbl(r), stretch, E(dbl r) = 2E(r); (c) vol Pair(r) = 2·vol S(r) ≤ G³ |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.3 | yes | yes | receipts, ask, toll, score, merit, award = sSup with junk 0, near-winner: award ≤ merit + dust^64; (d) award(lift) ≤ award under rolling |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.7 | yes | yes | (b) bills, haze, receipt; (c) suppliers and invoices; (d) pads: 2·toll = e, award ≤ 0 with no hypothesis |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.3 | yes | yes | (a) lifts, repeat(r, f) : r → f × r; (b) E(s) = size(u)·E(r) |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.5 | yes | yes | (a) piles, e, ht ≥ 0; (b) the null pile, e = ht = 0; (d) rolling = traffic and e ≤ vol |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | decks, push, prod, the independent sum, map along homomorphisms |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes | rank and ent with their laws; (f) the defect ent(x + x) − ent(x) |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.11 | yes | yes | (a) refinery of height 0, motors; (b) T_w live where f and w are, additive up to ≡, 0 on row 0, the beam of the previous row elsewhere; (c) strokes, the rule c ≤ d(1 − q) + e·q, v ≤ 2q ≤ 4v |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.12 | yes | yes | (b) H(f) ≤ H(T_w f) + 2·vol(a)/N at the frame enlarged by the motor, under the activation inequality and vol a ≤ H² |
| 1.7 | SimultaneousArithmeticRealizationPartIV §1.1 | yes | yes | (a) covering signals; (d) data processing; (e) the triangle, each at a clean start with s ∩ t = ∅ |
| 1.7 | SimultaneousArithmeticRealizationPartIV §2.6 | yes | yes | flat: δ(deck x)/E(r) ≤ dust^4 + vol(a)/G^100 |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.12 | yes | yes | (b) displays, H₀ = ent·D/Z, pairing over disjoint roots and push |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 1.7 | ActivationOfProjectedProductsPartII §4.15 | yes | yes | (c) the activation inequality of a letter environment |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.7 | yes | yes | (a) fits; (b) clear letters and flakes; (c) costumes, monotone, giving Fit |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.9 | yes | yes | shades; (a) 0, negation, sums with sides and fees adding, monotone in trim, side and fee; (b) under PrismAPI a clear letter is shaded with fee 0 |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.12 | yes | yes | (c) minting with rate ≥ H − #I·fee and height ≤ the root heights, one fee, sides and trims by index; (d) clear letters and flakes along seats, with traffic |
| 2.8 | SimultaneousArithmeticRealizationPartIII §3.13 | yes | yes | (a) starters, initial supply; (b) room(b, i) = N^10/4 + i·N^8 + b, trim(i) = s^5/4 + i·s^6, the side inequality with N^6 and ε^16; (c) least absolute residues |
| 2.8 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 2.8 | SimultaneousArithmeticRealizationPartII §2.5 | yes | yes | (a) piles, e, ht ≥ 0; (b) the null pile, e = ht = 0; (d) rolling = traffic and e ≤ vol |
| 2.8 | SimultaneousArithmeticRealizationPartII §6.18 | yes | yes | frames and tracks; (a) H(x) ≤ vol a, subadditivity, H(e∘x) ≤ H(x); (b) listening, x ⊲_d s gives H(x) ≤ H(s) + d |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | kits, hot labs and estates under the world rules, traffic |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.7 | yes | yes | (a) fits; (b) clear letters and flakes; (c) costumes, monotone, giving Fit |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.8 | yes | yes | grazing: q_∗ ≤ δ·(p + q)_∗ |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.9 | yes | yes | shades; (a) 0, negation, sums with sides and fees adding, monotone in trim, side and fee; (b) under PrismAPI a clear letter is shaded with fee 0 |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.11 | yes | yes | (b) the dye property: #A ≤ 1/ε, side·e^width ≤ e^(1/ε), output trim + 2ε, side·e^(N/2), fee ε^100000·D/Z, for J a rectangle; (c) from an estate under WAPI and PrismAPI |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.12 | yes | yes | (c) minting with rate ≥ H − #I·fee and height ≤ the root heights, one fee, sides and trims by index; (d) clear letters and flakes along seats, with traffic |
| 2.9 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 2.9 | ActivationOfProjectedProductsPartII §4.16 | yes | yes | (d) beam_J(x, y) = proj_J(x·ȳ), typed, live, additive up to ≡ |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms and PrismAPI (fine prisms and local fractions) |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | kits, hot labs and estates under the world rules, traffic |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.7 | yes | yes | (a) fits; (b) clear letters and flakes; (c) costumes, monotone, giving Fit |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.9 | yes | yes | shades; (a) 0, negation, sums with sides and fees adding, monotone in trim, side and fee; (b) under PrismAPI a clear letter is shaded with fee 0 |
| 2.10 | SimultaneousArithmeticRealizationPartIII §3.13 | yes | yes | (a) starters, initial supply; (b) room(b, i) = N^10/4 + i·N^8 + b, trim(i) = s^5/4 + i·s^6, the side inequality with N^6 and ε^16; (c) least absolute residues |
| 2.10 | SimultaneousArithmeticRealizationPartIV §3.9 | yes | yes | entries with knob in [0, 1], loss, top; (a) tuned to A; (c) loss ≤ 1/N and b + ε^16 ≤ 1; (e) protection e(x_q) ≤ e(x_p) + ε^8 |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.14 | yes | yes | (a) pump of height 0, mics; (b) O tuned, live, equivariant, for every table; (c) for a signed cell table f@d + w@e ⇝ (O f)@d at fee \|d − e\|·leak, leak ≤ s^5 |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.16 | yes | yes | (b) coordinates of slotMul(σ)∘f; with 5.14(b) the two formulas of 2.11(a) |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.21 | yes | yes | (a) go(x) ⊲ x at s^8·vol a, go(e∘x) ≡ e∘go(x), go on pairs; (b) bands; (d) H(graph x) ≤ H(x) + s^5 and H(graph x − go(graph y)) ≤ vol S + dust |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.22 | yes | yes | duets; (a) the render bound 4·vol S + H(y + response(x)) + 6s^5; (b) quiet lyrics, H(response) ≤ s² |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.8 | yes | yes | grazing: q_∗ ≤ δ·(p + q)_∗ |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.12 | yes | yes | (c) minting with rate ≥ H − #I·fee and height ≤ the root heights, one fee, sides and trims by index; (d) clear letters and flakes along seats, with traffic |
| 2.12 | SimultaneousArithmeticRealizationPartIII §2.12 | yes | yes | (c) minting with rate ≥ H − #I·fee and height ≤ the root heights, one fee, sides and trims by index; (d) clear letters and flakes along seats, with traffic |
| 2.12 | SimultaneousArithmeticRealizationPartIII §3.13 | yes | yes | (a) starters, initial supply; (b) room(b, i) = N^10/4 + i·N^8 + b, trim(i) = s^5/4 + i·s^6, the side inequality with N^6 and ε^16; (c) least absolute residues |
| 2.12 | SimultaneousArithmeticRealizationPartIV §1.2 | yes | yes | (a) rise(i) = 5(2N − i), 0 ≤ ramp ≤ 10N·e; (b) dbl(r), stretch, E(dbl r) = 2E(r); (c) vol Pair(r) = 2·vol S(r) ≤ G³ |
| 2.12 | SimultaneousArithmeticRealizationPartIV §3.9 | yes | yes | entries with knob in [0, 1], loss, top; (a) tuned to A; (c) loss ≤ 1/N and b + ε^16 ≤ 1; (e) protection e(x_q) ≤ e(x_p) + ε^8 |
| 2.12 | SimultaneousArithmeticRealizationPartII §2.5 | yes | yes | (a) piles, e, ht ≥ 0; (b) the null pile, e = ht = 0; (d) rolling = traffic and e ≤ vol |
| 2.12 | SimultaneousArithmeticRealizationPartII §4.11 | yes | yes | (a) refinery of height 0, motors; (b) T_w live where f and w are, additive up to ≡, 0 on row 0, the beam of the previous row elsewhere; (c) strokes, the rule c ≤ d(1 − q) + e·q, v ≤ 2q ≤ 4v |
| 3.13 | SimultaneousArithmeticRealizationPartIV §1.2 | yes | yes | (a) rise(i) = 5(2N − i), 0 ≤ ramp ≤ 10N·e; (b) dbl(r), stretch, E(dbl r) = 2E(r); (c) vol Pair(r) = 2·vol S(r) ≤ G³ |
| 3.13 | SimultaneousArithmeticRealizationPartIV §2.7 | yes | yes | (b) bills, haze, receipt; (c) suppliers and invoices; (d) pads: 2·toll = e, award ≤ 0 with no hypothesis |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.9 | yes | yes | entries with knob in [0, 1], loss, top; (a) tuned to A; (c) loss ≤ 1/N and b + ε^16 ≤ 1; (e) protection e(x_q) ≤ e(x_p) + ε^8 |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.10 | yes | yes | admissible origins, scopes, Social, honors; (d) the ledger under WAPI, Rolling and Social; (e) \|award\| ≤ M_I³, ht ≤ M_I⁴ in scope M_I |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.11 | yes | yes | mask supplies and plays; (a) the bill of a demand is in scope M_I; (c), (d) existence under WAPI and Rolling |
| 3.13 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 3.13 | SimultaneousArithmeticRealizationPartII §2.5 | yes | yes | (a) piles, e, ht ≥ 0; (b) the null pile, e = ht = 0; (d) rolling = traffic and e ≤ vol |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.10 | yes | yes | admissible origins, scopes, Social, honors; (d) the ledger under WAPI, Rolling and Social; (e) \|award\| ≤ M_I³, ht ≤ M_I⁴ in scope M_I |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.11 | yes | yes | mask supplies and plays; (a) the bill of a demand is in scope M_I; (c), (d) existence under WAPI and Rolling |
| 3.14 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 3.14 | SimultaneousArithmeticRealizationPartII §2.5 | yes | yes | (a) piles, e, ht ≥ 0; (b) the null pile, e = ht = 0; (d) rolling = traffic and e ≤ vol |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.18 | yes | yes | frames and tracks; (a) H(x) ≤ vol a, subadditivity, H(e∘x) ≤ H(x); (b) listening, x ⊲_d s gives H(x) ≤ H(s) + d |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.21 | yes | yes | (a) go(x) ⊲ x at s^8·vol a, go(e∘x) ≡ e∘go(x), go on pairs; (b) bands; (d) H(graph x) ≤ H(x) + s^5 and H(graph x − go(graph y)) ≤ vol S + dust |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | kits, hot labs and estates under the world rules, traffic |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | (a) under WAPI every kit with an estate has traffic |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules (i)–(ix), the tag rule, and WAPI as their conjunction |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms and PrismAPI (fine prisms and local fractions) |
| 3.15 | SimultaneousArithmeticRealizationPartIV §3.11 | yes | yes | mask supplies and plays; (a) the bill of a demand is in scope M_I; (c), (d) existence under WAPI and Rolling |
| 3.15 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 3.15 | SimultaneousArithmeticRealizationPartIII §3.16 | yes | yes | (b) under WAPI and PrismAPI a house gives every item an initial supply |
| 3.15 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules (i)–(ix), the tag rule, and WAPI as their conjunction |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms and PrismAPI (fine prisms and local fractions) |
| 3.16 | SimultaneousArithmeticRealizationPartIV §2.3 | yes | yes | receipts, ask, toll, score, merit, award = sSup with junk 0, near-winner: award ≤ merit + dust^64; (d) award(lift) ≤ award under rolling |
| 3.16 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 3.16 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | (a) rolls; (b) coupons, pads, ask; (c) palettes: rates and costs in [0, M^4], accepted coupons with at most M noise keys and \|S\| ≤ M^5 |
| 3.16 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (a) menus, fits (at most M^5 slots, key slots tokens of the menu or seeds); (c) p ∈ convexHull(E(m)); (h) the contract |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §2.5 | yes | yes | expeditions, spent, fresh lots, Pay |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.10 | yes | yes | (b) tuned signals, closed under +, homomorphisms, products and permutations of roots |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.13 | yes | yes | machine(t, r) with Typed = tuned, the refinery as fuel and the translator; it works, Forward and Active |
| 4.17 | SimultaneousArithmeticRealizationPartII §5.14 | yes | yes | (a) pump of height 0, mics; (b) O tuned, live, equivariant, for every table; (c) for a signed cell table f@d + w@e ⇝ (O f)@d at fee \|d − e\|·leak, leak ≤ s^5 |
| 4.17 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 4.17 | ActivationOfProjectedProducts §3.8 | yes | yes | (a) bids, stitching of bids; (d) known from, appended at fee 0 at equal depths; (e) feet known from each other |
| 4.17 | ActivationOfProjectedProducts §5.12 | yes | yes | (a) permutations of roots; (c) seats; (d) batches off every finite root set, permutations fixing a finite set |
| 4.18 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged by added roots, independent parts, feet known from each other; (d) the rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 4.18 | SimultaneousArithmeticRealizationPartII §6.21 | yes | yes | (a) go(x) ⊲ x at s^8·vol a, go(e∘x) ≡ e∘go(x), go on pairs; (b) bands; (d) H(graph x) ≤ H(x) + s^5 and H(graph x − go(graph y)) ≤ vol S + dust |
| 4.18 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules (i)–(ix), the tag rule, and WAPI as their conjunction |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms and PrismAPI (fine prisms and local fractions) |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §2.5 | yes | yes | expeditions, spent, fresh lots, Pay |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.3 | yes | yes | receipts, ask, toll, score, merit, award = sSup with junk 0, near-winner: award ≤ merit + dust^64; (d) award(lift) ≤ award under rolling |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.7 | yes | yes | (b) bills, haze, receipt; (c) suppliers and invoices; (d) pads: 2·toll = e, award ≤ 0 with no hypothesis |
| 4.19 | SimultaneousArithmeticRealizationPartIV §3.10 | yes | yes | admissible origins, scopes, Social, honors; (d) the ledger under WAPI, Rolling and Social; (e) \|award\| ≤ M_I³, ht ≤ M_I⁴ in scope M_I |
| 4.19 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 4.19 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged by added roots, independent parts, feet known from each other; (d) the rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 4.19 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | (a) rolls; (b) coupons, pads, ask; (c) palettes: rates and costs in [0, M^4], accepted coupons with at most M noise keys and \|S\| ≤ M^5 |
| 4.19 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules (i)–(ix), the tag rule, and WAPI as their conjunction |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms and PrismAPI (fine prisms and local fractions) |
| 4.20 | SimultaneousFeasibilityOfPricesPartIII §2.6 | yes | yes | the sixteen clauses, set against the route of 4.20 one by one |
| 4.20 | SimultaneousArithmeticRealizationPartII §4.13 | yes | yes | machine(t, r) with Typed = tuned, the refinery as fuel and the translator; it works, Forward and Active |
| 4.20 | SimultaneousArithmeticRealizationPartII §5.14 | yes | yes | (a) pump of height 0, mics; (b) O tuned, live, equivariant, for every table; (c) for a signed cell table f@d + w@e ⇝ (O f)@d at fee \|d − e\|·leak, leak ≤ s^5 |
| 4.20 | SimultaneousArithmeticRealizationPartIV §4.13 | yes | yes | (a) notes cover, e(x) ≤ vol(a) for every theater; (b) fountain and twin; (c) matched piles with height and fee bounds; (d) runs, ramp(p) ≤ p_τ(run); (e) screens and ask_θ; (f) pages; (g) rolling iff traffic |
| 4.20 | ActivationOfProjectedProductsPartII §4.15 | yes | yes | (c) the activation inequality of a letter environment |
| 4.20 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules (i)–(ix), the tag rule, and WAPI as their conjunction |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms and PrismAPI (fine prisms and local fractions) |
| 5.21 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes | yes | Reads, Quote with the cold bound p_τ(y@(−1) + G) ≤ −e(y) + H·leak, extra(m) = {p : Quote(m, p)} |
| 5.21 | ActivationOfProjectedProducts §4.9 | yes | yes | (b) roots(s, d) with value d·Σ e; (c) liveness on start(s); (d) independent parts add |
| 5.21 | ActivationOfProjectedProducts §5.13 | yes | yes | (a) start price of a roster with the term Σ s_i·rate(d_i); (b) entropy ent_c(f)·D/Z; (c) a seat read at depth t adds t·rate |
| 5.22 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes | yes | Reads, Quote with the cold bound p_τ(y@(−1) + G) ≤ −e(y) + H·leak, extra(m) = {p : Quote(m, p)} |
| 5.22 | SimultaneousArithmeticRealizationPartII §3.6 | yes | yes | (c) wings, H₀ unchanged by added roots, independent parts, feet known from each other; (d) the rebate 0 ≤ p(f@(−1) + A) + H; (e) reads of rosters |
| 5.22 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (a) menus, fits (at most M^5 slots, key slots tokens of the menu or seeds); (c) p ∈ convexHull(E(m)); (h) the contract |
| 5.22 | ActivationOfProjectedProducts §4.11 | yes | yes | (a) entropy at a foot, H ≥ 0, a bid bounds H; (b) extension rule; (c) monotone, subadditive, 0 on constants |
| 5.22 | ActivationOfProjectedProducts §5.13 | yes | yes | (a) start price of a roster with the term Σ s_i·rate(d_i); (b) entropy ent_c(f)·D/Z; (c) a seat read at depth t adds t·rate |
| 5.23 | SimultaneousArithmeticRealizationPartII §5.17 | yes | yes | (b) the festival: vol S ≤ ρ + L·vol S + s under rate(pump) ≤ H(w) + H·leak |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.21 | yes | yes | (a) go(x) ⊲ x at s^8·vol a, go(e∘x) ≡ e∘go(x), go on pairs; (b) bands; (d) H(graph x) ≤ H(x) + s^5 and H(graph x − go(graph y)) ≤ vol S + dust |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.22 | yes | yes | duets; (a) the render bound 4·vol S + H(y + response(x)) + 6s^5; (b) quiet lyrics, H(response) ≤ s² |
| 5.23 | ActivationOfProjectedProductsPartII §4.15 | yes | yes | (c) the activation inequality of a letter environment |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules (i)–(ix), the tag rule, and WAPI as their conjunction |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms and PrismAPI (fine prisms and local fractions) |
| 5.24 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | (a) menus, fits (at most M^5 slots, key slots tokens of the menu or seeds); (c) p ∈ convexHull(E(m)); (h) the contract |
| 5.24 | SimultaneousFeasibilityOfPrices §3.12 | yes | yes | (e) wallet banks |
| 5.24 | SimultaneousFeasibilityOfPrices §3.13 | yes | yes | the inventory theorem, recalled without a status of its own |
| 5.24 | SimultaneousFeasibilityOfPricesPartII §5.17 | yes | yes | (e) for every palette, extra and wallet bank the contract holds |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.6 | yes | yes | the sixteen clauses, set against the route of 4.20 one by one |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes | yes | Reads, Quote with the cold bound p_τ(y@(−1) + G) ≤ −e(y) + H·leak, extra(m) = {p : Quote(m, p)} |
| 5.24 | SimultaneousFeasibilityOfPricesPartIV §5.20 | yes | yes | every ready expedition has a wallet bank for its extra laws, for every environment and palette |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules (i)–(ix), the tag rule, and WAPI as their conjunction |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms and PrismAPI (fine prisms and local fractions) |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | PrismAPI holds |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (c) WAPI under PrismAPI; (d) WAPI holds |

160 citations, 58 distinct sections of 13 suppliers; none missing, none written as if supplied. The sections of the parent SimultaneousArithmeticRealization stand in the Dependencies paragraphs and not on Needs lines (the Conventions say so) and have no row; see "Not verifiable".

Dependency check, as run:

```
depcheck: 141 roadmaps, 709 edges, 0 problem(s)
```

Section check, as run (the pull-request numbers and commit ids of the heads left out):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProducts; SimultaneousArithmeticRealizationPartII; SimultaneousArithmeticRealizationPartIV; SimultaneousFeasibilityOfPrices; PressureLawsAndTaggedPacketsPartV; SimultaneousFeasibilityOfPricesPartIII; ActivationOfProjectedProductsPartII; PressureLawsAndTaggedPacketsPartIV; SimultaneousArithmeticRealizationPartIII; PressureLawsAndTaggedPacketsPartIII; PressureLawsAndTaggedPackets; SimultaneousFeasibilityOfPricesPartII; SimultaneousFeasibilityOfPricesPartIV
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. The pull request changes only the package folder (README, Lean file, `additions.json`, `metadata.toml`, `sources.toml` and three reports); `additions.json` is empty and the README has no gap.

## Verified sound

- Declarations read: 0. The Lean file is its docstring, one import that exists at the pin and an empty namespace; no `lemma`, no `set_option`, no `sorry`, no stand-in.
- Targets read: 24 sections (77 lettered clauses), the Conventions, the Comparison, the consumers, the scope and the supplier contracts, every line; 39 rows of computed values above.
- Checks tested: 47 (the 43 Checks of the sections and the 4 witnesses of the Conventions). 46 hold; the second Check of 5.23 could not be evaluated (below). None is vacuous: each evaluates the section's inequality at an extreme of the scale or names the variant it excludes (arm = 1/v, rise(i) = 5i, a fee at ε^100, the knob b′ = b, `all` at a table mark, the sign +1).
- Sibling citations checked: 160 Needs-line citations (table above), all found and all stating what is used. Also opened: the four sections cited by Checks alone; SimultaneousArithmeticRealizationPartIV §2.3 for the junk value of the award; the section 1.4 that PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding; ActivationOfProjectedProductsPartV §3.14(d); the terms set apart in "Words with other meanings" at SimultaneousFeasibilityOfPrices §4.17, SimultaneousFeasibilityOfPricesPartII §2.7, SimultaneousArithmeticRealizationPartIII §1.2 and ActivationOfProjectedProductsPartIV. Parts II–IV of this family and Parts II–IV of SimultaneousFeasibilityOfPrices name this roadmap in prose, as the consumers section says.
- Pinned declarations: `convexHull_mono` (`Mathlib/Analysis/Convex/Hull.lean`), `ZMod.valMinAbs` (`Mathlib/Data/ZMod/ValMinAbs.lean`), `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`) exist at the pin.
- Locators verified: 12. OAI26TSF Definition 5.24 (p. 80, OAI26TSF line 3977, where "ordinary" is set against internally finite lists of nonstandard length); Theorem 9.6 (p. 228, line 11361); Lemma 9.7 with the loss 2LC + δ_9 (p. 231, lines 11498–11508); Theorem 9.9 (p. 238, line 11824); Theorem 9.27 with its data (p. 260, lines 12961–12977: n between e_99 and e_101, M = exp(d^0.001), d + g coordinates with 1 ≤ g ≤ 10·log d, at most M places of total weight at most e_14); Definitions 9.29 and 9.30, the passage on a linear image with v·n^(−0.8), and the start of Section 9.5 (p. 262, lines 13043–13072); the passage on one repetition count with |S| ≤ M^5 (pp. 270–271, lines 13491–13513); OAI26BSD Proposition 3.43 (p. 63, OAI26BSD line 3077), whose proof cites Theorem 9.27 (line 3084); OAI26lib Gate/Curtain.lean (relax, audience; OAI26lib lines 20–45): `audience` takes the two instances and the hypothesis that every bank gives its contract, as 5.24(b) says.
- Ownership: no roadmap on main or open states hinges, steadiness, loot, duo decks, publishing, ink, seals, posters, the trip, choruses or the composition 5.24(d); the file declares no name that could clash. No overlap with an open pull request was reported or found.
- Policy: no pull-request number, process word, machine path or extraction line in the README or the Lean file; every section has its Locators line.
- Filed text: 25 sections compared (the filed text of board issue 41551), with its Scope, Deep terms, statuses, Owned-elsewhere, Known-mathematics and Notation paragraphs; departures: none. The route of the filed section 14(b) cites a section of Part II for the traffic of an estate; the package cites the statement where it stands, PressureLawsAndTaggedPacketsPartIV §2.3(a), as the earlier reports record. Beyond the filed text the package states 3.14(g), 4.18(b), 4.19(d), 4.20(b), 5.24(d) and 5.24(e), each beside the filed clause and each recomputed above. The Summary names the filed end goals (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) in its own words.

## Not verifiable

- The parent SimultaneousArithmeticRealization has no README on main, in an open pull request or in the merge order (its board package holds a filed text only). Its sections (§§1.2, 1.6, 2.7–2.11, 3.12–3.15, with 4.16 and 4.17 in prose) are cited in the Conventions, the routes, the Dependencies paragraphs and the supplier contracts and cannot be resolved; what depends on its definitions (Direct, Voice and its clauses, Limit, Quality, Meets, palettes of casts, the dial's inequalities) was checked for consistency with this README only. An earlier repair answered the remark on this as not actionable in the package; the reason given (admitting the parent and placing it in the order is not a repair's to decide) still describes what I found, and I do not raise it again. It is put to the human reviewers.
- OAI26lib beyond Gate/Curtain.lean: I read only that file, the one the manifest keys. The other 31 files named on Locators lines, and the sentences on how the library's terms use the house in 3.14, 4.18, 4.19 and 4.20, were not compared with the library in this pass (the first round's pass a reports having read 13 of them).
- The second Check of 5.23 (the clause graph at the zero table) and the route of 5.23(e) for keeps and keepsSlot rest on the parent's definitions of IsGraph and Voice.
- The planned consumers (InterpolationAtRetainedPlaces with its parts, RestrictionToSynchronizedIntervalsPartVIII) have no README; they are board packages only.

## Questions for the author

- none

Source independence: 9 passages compared with 3 sources (OAI26TSF: Theorem 9.27, its data paragraph, Lemma 9.7, Definition 5.24, Definitions 9.29–9.30, the linear-image passage, the repetition-count passage; OAI26BSD Proposition 3.43; OAI26lib Gate/Curtain.lean against the route of 5.24), none shared (longest common run 6 words, "satisfy the hypotheses of Theorem 9.9"); largest share OAI26lib, the Locators line of all 24 sections; contents compared with OAI26TSF Section 9: independent; OAI26lib has no table of contents and 31 of its 32 cited files were not read in this pass.

Research link: 5.24(c) is the formal counterpart of Theorem 9.27 of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (preprint, 2026), which Proposition 3.43 of OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (preprint, 2026) cites; rests on both texts as read and on the README's Summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is carried by the OpenAI mathematics collection (openai/math, unrefereed; 5.24(b) is its `audience`, read at commit 25d68c0). Field: mathematics (number theory), from the two preprints as read. No source author matches the pull request's author.

## Source issues

- none

## For the human reviewers

- Supplier: SimultaneousArithmeticRealization, whose §§1.2–3.15 Layers 2–5 use, is not on main, not an open pull request and not in the merge order; the README cites it in Dependencies paragraphs only. Whether this part waits for it is yours to decide.
- Licence: all three sources are files of the repository openai/math at commit 25d68c0, recorded as Apache-2.0 with the copyright line not filled in, machine-written and unrefereed (`sources.toml`). The README restates the library's statements in its own words; `Suggested.lean` declares nothing.
- Arrangement: Layers 1–5 group the library's Gate subfolders (Hinge; Tag; Cash and Run; Trip; Encore and Curtain), as the filed sections do; the library has no ordered contents, and the Needs lines force the order of the layers (2.12 needs 1.3; 3.14 needs 1.6, 1.7, 2.12; 4.17 needs 3.13; 5.21 needs 3.16, 4.17).
- Not tested: 31 of the 32 files of OAI26lib, the source with the largest share of locators, were not read in this pass; wording and routes were compared with Gate/Curtain.lean alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "139f97789d82f66cfa8145e8b4a664010380b1d1", "job": "RT-SimultaneousArithmeticRealizationPartV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
