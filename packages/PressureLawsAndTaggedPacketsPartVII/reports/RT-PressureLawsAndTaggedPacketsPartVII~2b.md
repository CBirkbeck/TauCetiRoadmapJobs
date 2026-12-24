<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44507#issuecomment-8024187155 -->
Red team round 2 pass b (claude) of 4300629

Verdict: accepted

**Source independence:** 23 passages compared with 2 sources (7 of OAI26RHE at its locators, 16 docstrings of OAI26lib in Tie, Crown, Prefix and Lane.lean), none shared beyond formulas and runs of at most five words in the restatement of Lemma 3.118 (OAI26RHE lines 12584–12594); largest share OAI26lib, 59 of 73 locators; contents compared with OAI26lib: Layers 1–4 correspond in order to its files Tie, Crown, Prefix, Lane, a division the filed text prescribes and an order the needs of 2.5 on 1.2 and 1.3, of 2.7 on 1.4 and 2.6, of 3.10 on 2.7 and 3.8, and of 4.11 on 3.10 force (see For the human reviewers); against OAI26RHE 3.6.4 and 3.6.8: independent.

**Research link:** Layers 1–2 are the formal library's form at the prime 2 of the power lemma (Lemma 3.118) of OpenAI (2026), and Layers 3–4 of its encoding of initial digits (3.6.8), steps toward the gate step behind that collection's results on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups. Rests on the README Summary and on OAI26RHE 3.6.4 and 3.6.8, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the four headlines are `Knife.diagonal`, `Crown.make`, `Decode.recover` and `Fuel.seed` of github.com/openai/math, read at commit 25d68c0; the preprint is unrefereed. Field: mathematics (number theory). No source author matches the pull request's author. Fit: no carrier at the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). The six remarks of round 1 are all repaired at this head and no repair introduced an error. The full pass was run again: every statement, route inequality and Check was recomputed, the five library files and the manuscript were opened at every locator, and every supplier section was read at the head of the pull request that adds it. Accepted; one small correction and one format note, none blocking.

Source independence: 23 passages compared with 2 sources (7 of OAI26RHE at its locators, 16 docstrings of OAI26lib in Tie, Crown, Prefix and Lane.lean), none shared beyond formulas and runs of at most five words in the restatement of Lemma 3.118 (OAI26RHE lines 12584–12594); largest share OAI26lib, 59 of 73 locators; contents compared with OAI26lib: Layers 1–4 correspond in order to its files Tie, Crown, Prefix, Lane, a division the filed text prescribes and an order the needs of 2.5 on 1.2 and 1.3, of 2.7 on 1.4 and 2.6, of 3.10 on 2.7 and 3.8, and of 4.11 on 3.10 force (see For the human reviewers); against OAI26RHE 3.6.4 and 3.6.8: independent.

Research link: Layers 1–2 are the formal library's form at the prime 2 of the power lemma (Lemma 3.118) of OpenAI (2026), and Layers 3–4 of its encoding of initial digits (3.6.8), steps toward the gate step behind that collection's results on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups. Rests on the README Summary and on OAI26RHE 3.6.4 and 3.6.8, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the four headlines are `Knife.diagonal`, `Crown.make`, `Decode.recover` and `Fuel.seed` of github.com/openai/math, read at commit 25d68c0; the preprint is unrefereed. Field: mathematics (number theory). No source author matches the pull request's author. Fit: no carrier at the pins.

## Round 1 remarks, verified at this head

Round 1 raised no finding; its four small corrections and two format notes are checked here one by one.

| round 1 remark | repaired passage at this head | result |
| --- | --- | --- |
| pass a, C01: 1.4 and 2.6 use points, hues and positive elements of PressureLawsAndTaggedPacketsPartV §2.3 that their needs lines omit | 1.4 (line 139): "PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4"; 2.6 (line 217): "PressureLawsAndTaggedPacketsPartV §2.3"; 2.7 (line 236) likewise; the Dependencies sentences of Layers 1 and 2 (lines 156, 255) agree | repaired; §2.3(e) at the supplier's head defines point, positive and hue |
| pass a, C02 and pass b, C01: the Hartley locator of 4.12 lies outside the folder the Conventions name | Conventions (line 22): "and, for the two Hartley bounds of 4.12, under lean/OAI/NumberTheory/RankCircuits (written RankCircuits/)"; 4.12 (line 397): "OAI26lib RankCircuits/Analytic/Hartley.lean (norm_le_har, abs_har_le)" | repaired; the file was opened at commit 25d68c0 and holds both declarations |
| pass a, N01: the letter z has three meanings | Conventions (line 52): "The letter z names a mode in Width(z, ·, ·), Fuel(z, ·) and Bound(z, ·, ·) (1.4, 2.7, 3.10), a real number, the centre of a window, in Window_T(·, z, ·, ·) (2.6), and an element elsewhere (1.1–1.3, 4.12)" | repaired; every use of z in the README was checked against the clause |
| pass b, C02: the word prefix credited to the library alone | 3.8 (line 279): "The word prefix is the manuscript's and the library's … (OAI26RHE, Definition 3.128, p. 262)" | repaired; Definition 3.128 is on printed p. 262 (OAI26RHE line 13389, running head at line 13366) and names the encoding of 3.6.8 on L = P^j inputs the prefix; the References entry and the manifest carry the locator |
| pass b, N01: characteristic 0 where characteristic other than 2 is used | 1.2, Checks (line 112): "Over a field of characteristic other than 2" | repaired; s_p(2z) = s_p(4z) reads 2·s_p z = 0, which forces s_p z = 0 exactly when 2 is invertible |

No statement, hypothesis or constant changed in the repair; the changed sentences were recomputed (rows above and the tables below).

## C01 — Five needs lines omit a section that the statement itself names

A reader who builds a section from its `*Needs:*` line misses a notion its statement uses directly. 1.2 (line 105), 2.5 (line 186) and 2.6 (line 217) state results "for a knife with t = 1/2" (and 1.2(d) for any knife), and knives with lo and hi are PressureLawsAndTaggedPacketsPartVI §2.7, which none of the three lists; 2.5(c) is about Tied(x, x, y), defined in 1.1(a), and lists 1.2 and 1.3 only; 4.11(c), (e) and 4.12(b), (c) conclude Prefix(…), defined in 3.8(a), and list 3.10 and 4.11 only (lines 368, 395). Each missing section is reached through a listed one (1.1 through 1.2, 3.8 through 3.10), and the roadmap already depends on PressureLawsAndTaggedPacketsPartVI §2.7 through 1.1, so no edge of the merge order is lost and this is not a finding. The round 1 repair made the same kind of addition for PressureLawsAndTaggedPacketsPartV §2.3 only.

Smallest change: add PressureLawsAndTaggedPacketsPartVI §2.7 to the needs lines of 1.2, 2.5 and 2.6, 1.1 to that of 2.5, and 3.8 to those of 4.11 and 4.12, with the same additions in the Dependencies sentences of Layers 1, 2 and 4.

## N01 — Three citations of other parts of the family lost the section number the filed text gives

The filed text (its preamble "Owned elsewhere" and the classification of its §5, board issue 40973) cites the layer structures at 2 as Part III §10, and its last paragraph cites Part IX §§10–11 as the consumer of prefix fuel. The README names PressureLawsAndTaggedPacketsPartIII without a section (Conventions, line 52; Downstream consumers, line 432; Boundaries, line 463) and PressureLawsAndTaggedPacketsPartIX without one (line 431). Both sections exist at the open heads: PressureLawsAndTaggedPacketsPartIII §4.10 ("Layer structures and Local") and PressureLawsAndTaggedPacketsPartIX §§4.10 and 4.11. Writing them would let a reader go to the place; none of these is a needs line.

## The pass: declarations of Suggested.lean

| declaration | section, variables, instances | README statement | result |
| --- | --- | --- | --- |
| (none) | `namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVII`, empty; no `variable`, no instance, no `set_option`; one import, `Mathlib.NumberTheory.NumberField.Basic`, which exists at the pin and defines `NumberField.RingOfIntegers` | the module docstring names the four headlines (1.3, 2.7, 3.9(c), 4.12(b) with 4.12(c)) as not statable and what each lacks | agreed. The four docstring statements were read against README 1.3, 2.7, 3.9(c), 4.12: same hypotheses and constants (t = 1/2, P·P ⊆ Q, twice, strict; g ≥ 32, L = 2^k, cost 4L·e^(−g), width Lw + (L − 1)·2Cg; level Ln to level n; cost 0.9·Lε, side e^(Lw + LD·log(2L/ε))). Each is about a stage or a live game; the pinned Tau Ceti has no stage, tripods datum, action, port or game of this kind (searched by object: the hits are CW towers and staged computability). No stand-in, no padding, no sorry'd data. |

Headline theorems (README lines 8–11): the diagonal lemma (1.3), the power lemma at 2 (2.7), recovery (3.9(c)), the seed transaction (4.12(b), general form 4.12(c)). None is statable at the pins and each is named in the docstring with the missing carriers. Nothing in the file is padding: it declares nothing.

## The pass: README targets, with the values computed

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, knives | (1/2, 0.1), (0.6, 0.1) at r = 1 | lo, hi = 0.4, 0.6, sum 1; 0.5 + 0.7 = 1.2 | as stated | none |
| Conventions, Bound | ℚ(i): 1 + i; (1 + i)/2 | abs = √2 ≈ 1.414 ≤ e; norm 1/2, not integral | as stated | none |
| Conventions, Fuel | D ≥ 1, 10⁶ + D ≤ C | C ≥ 10⁶ + 1 | as PressureLawsAndTaggedPacketsPartVI §3.12 gives | none |
| 1.1(b) | r = 1; r = 0; r = −1 | a ≥ (t − η)r > 0; Near(0, 0) with a = 0; lo(−1) > hi(−1) | r > 0 needed and present | none |
| 1.1(c) | (1/2, 0.1), r_p = 1: (a, b) = (0.3, 0.7), (0.7, 0.3) | a < lo forces b > r_p − lo = hi: tie = s_p(xy) − 0 − s_p(yx) = 0; a > hi forces b < lo: tie = s_p(xy) − s_p(xy) − 0 = 0 | true; the library's `near` has the same hypotheses (rates a, b, a + b = r_p, tie ≠ 0) | none |
| 1.1 Check, why t = 1/2 | (0.6, 0.1): a = 0.4; (0.4, 0.1): a = 0.2 and 0.6 | b = 0.6 ∈ [0.5, 0.7]; b = 0.8 > 0.5; b = 0.4 ∈ [0.3, 0.5]; (1 − t + η) ≥ (t + η) iff t ≤ 1/2, (1 − t − η) ≤ (t − η) iff t ≥ 1/2 | as stated; both are knives | none |
| 1.1 Check, the unit | x = y = 1 | s_p(1) = 0; 1 has rate 0 < lo(r_p), both selections 0 (PressureLawsAndTaggedPacketsPartVI §§1.3(a), (d), 2.7(c)) | 0 | none |
| 1.1(d) | a pair with a + b = r_p not near; a zero slice | zero by (c); zero lies in V; a, b > 0 by (b), so (i, a), (j, b) are points | route complete; needs x, y positive (present) | none |
| 1.2(b) | Q = A, V = P an All ideal | P·A ⊆ P; every y lies on A | true; y positive is in the standing hypothesis, as in the library's `Tied.ideal` | none |
| 1.2(c) | ports (P, A, P), (A, P, P) | tie(x − x′, y) + tie(x′, y − y′) = tie(x, y) − tie(x′, y′) | true | none |
| 1.2(d), Check | a = b = 2; characteristic 0, 3, 2 | Tied(2x, 2y, 4z); linear reading asks 2·s_p z = 0: false in characteristic 0 and 3 when s_p z ≠ 0, empty in characteristic 2 | Check separates the two laws exactly off characteristic 2 | none |
| 1.3 | Steps 1–3; ports are additive subgroups, not K-submodules | tie(x, x) = tie(u, u) + tie(v, v) + (tie(u, v) + tie(u, v)); tie(u, u) ∈ Lt(2c), tie(v, v) ∈ Gt(2c), 2c ≠ 0; s_p(y²) = tie(y, y) + (select(y, y) + select(y, y)); slices of y² at rates in [2a, 2b], 2a > 0 | true; no division by 2 and no scalar on V or W is used; same hypotheses as `Knife.diagonal` (OAI26lib line 175) | none |
| 1.3 Checks | ℤ: ϖ = 2, k = 1, x = 4, 2; ϖ = 4, k = 0, x = 2 | 16 ∈ 8ℤ, 4 ∈ 4ℤ; 4 ∉ 8ℤ; 4 ∈ 4ℤ, 2 ∉ 4ℤ | as stated | none |
| 1.4 | C = 1, g = 32; C = 1, g = 2 | widths a + b + C(g + 1), then +1, then +2; 35 ≤ 64; 5 > 4; pair rule with c + 1 ≤ a, b at c = g, a = b = g + 1 | true from C ≥ 1, g ≥ 32 | none |
| 2.5(a) Check | B_n = A; B_n = {0} | four laws hold; strict for {0} at u = 0 | as stated | none |
| 2.5(b) | L = 1; output 0 over p of exact level l | 1·n = n; Level(Ll + 1, 0) holds and next would give Level(l + 1, p) | 0 excluded by next | none |
| 2.5(c) | P = B_(Ln), Q = B_(2Ln), V = B_(2Ln+1), W = B_(Ln+1) | twice at 2Ln; strict at Ln: B_(Ln) ∋ u, B_(2Ln+1) ∋ u² give B_(Ln+1) ∋ u | hypotheses of 1.3 met exactly | none |
| 2.5 Check, twice | ℤ₂; ℤ₃, n = 0, u = 1 | 2u ∈ 2^(n+1)ℤ₂; 2 ∉ 3ℤ₃ | as stated | none |
| 2.6(b) | m = 0, 1; η = 0 | On gives the window of order 0; z + log 1 = z, ε − 4η ≤ ε | true for η ≥ 0 | none |
| 2.6(c) | η = 1/8, r = 1, a = 3/8, 5/8; knife (1/2, 0.45), a = 0.05 | 0.2877, 0.2231 ≤ 0.5; log 10 = 2.3026 > 1.8; r ≤ (8/3)a ≤ 4a | true with η ≤ 1/8, fails without | none |
| 2.6(d) | L = 1, 2; indices i + j = m | 4η + ε − 8ηL ≤ ε − 4ηL iff 4η ≤ 4ηL; T(i, r_q)·T(j, r_q′) ⊆ T(m, r_o) | true for L ≥ 1, η > 0 | none |
| 2.7 | L = 1, 2, 4, 8 | costs 4, 8, 16, 32 units; doubling 7 ≤ 8, 13 ≤ 16, 25 ≤ 32; widths w, 2w + 2Cg, 4w + 6Cg, 8w + 14Cg; 2(Lw + (L − 1)2Cg) + 2Cg = 2Lw + (2L − 1)2Cg; factors x in y_m: min(m, L) + max(m − L, 0) = m; ties 2L − 2 + k = 3, 8 | true; the rules used (always-true predicate, composition with a + b ≤ c, finite families) are in PressureLawsAndTaggedPacketsPartV §2.4(c) | none |
| 3.8(b) | L = 4, m = 2; L = 0; η < 0 | 1, ϖ, ϖ², ϖ³; empty sum 0 ∈ T(0, r_o); radius e^(−4g) − 4ηL ≥ 0 from the hypothesis | true | none |
| 3.9(a) Check | ℤ₂: ϖ = 2, 4, 1 | iff holds; 4 ∈ 4ℤ₂ but 1 ∉ 2ℤ₂; 1 ∉ 2ℤ₂ but 1 ∈ ℤ₂ | as stated | none |
| 3.9(b), (c) | step n to n + 1 at index i; L = 0; L = 2 examples | L(n + 1) ≥ Ln + 1 + i for i < L; L(n + 1) + j ≥ Ln + 1 + i for j < i; Ln + j ≥ Ln + 1 + i for j > i; −1 level 0; 12 level 2 = min(2, 3); 6 level 1 | induction closes; agrees with `Decode.recover` | none |
| 3.10 | g = 32, L = 1, 2, 4; C = 1, W = 0 | t = 256, 267.09; log cost −254.61, −262.93 ≤ −33; 4L²e^(−t) = 4L^(−6)e^(−8g); slack 544 and 588.48; 4ηL = 4L^(−7)e^(−8g) ≤ e^(−4g) | true; (b) uses only laws stated for every mode | none |
| 4.11(a), Check | ℚ(√2), (√2 − 1)^n | (1 + √2)^n at the other embedding; infinite range | bound at every σ needed and present | none |
| 4.11(b) | ϖ = 1 + i | √2 ≤ e and = e^(log √2); β ≥ 17, B ≥ 17000; T ≤ W ≤ W + 1 ≤ e^W | true | none |
| 4.11(d), (e) | L = 4, m = 2; m = 0; (m, L) = (1, 4) | n = (0, 1, 0, 1); n = i with c = ϖ^i; Scale(1, 4, a) fails as 4 > 2 | true | none |
| 4.12(a) | ε = 1, e^(−1), e^10 | g = 32, 33, 22; e^(−128) ≈ 2.57·10^(−56) ≤ 0.01 | true for 0 < ε ≤ 1 | none |
| 4.12(b), (c) | L = 1, ε = 1; L = 4, ε = 10^(−3); z = 1 + i; m = 0 | 34 ≤ 69.31; 42.29 ≤ 898.72; cost e^(−33)ε ≈ 4.66·10^(−15)ε; (4 + 0)/2 = 2 = abs²; X + 2 ≤ X + 2L ≤ Y; 2e^X ≤ e^(X+2)/2 iff 4 ≤ e²; L = 2^k ≥ 1 without m > 0 | true; (b) agrees with `Fuel.seed` | none |
| Comparison with the manuscript | the seven differences at their locators | 0 < ε < 1/10, 0 < δ ≤ 1, Pw + C·log(2/(εδ)); min_i(P·l_i + i); 0 < β < 1/10, cost Lβ, Lw + C·L·log(2/β) | as the manuscript states | none |

## Supplier citations of the sections

Read at the heads of the open pull requests that add PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages over a field (d); ports, Ge, Le, rates, points, "lies on", hues (e) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | P·Q ⊆ V; scalar ports |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | 1 has rate 0 (a); s_p(1) = 0 (d) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | All ports Hardy (a); forms, flips, differences, a form after a slice (b); doubles for positive x, y and membership in a port (d) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | selector a form with values of rate r_p (b); the regimes for x of rate a (c) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, All and ideal ports |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ⊤ = A is All (b) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge(0) a port |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | the form property |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | ports closed under horizontal cuts at c ≠ 0 (e) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | a port containing every slice contains the element (b) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | split, cuts on Lt and Gt, Lt(c)·Lt(d) ⊆ Lt(c + d) for c, d ≠ 0 (a); locating a rate (c); slabs and the slab criterion (d) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | the form property |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | the selector is a form (b) |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches as K-algebra maps (a); Get(a), Get(b) with c + 1 ≤ a, b give Get(c), weakening along implications (c) |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | Cuts_d |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | products add widths, differences add 1, monotone (a) |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | C ≥ 1; the selector move (c): g ≥ 32, e^(−g) ≤ η, width a + b + Cg |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | All ports, hues |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | P·Q ⊆ V; A and {0} All ideal ports (b) |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | closure of "lies on" under sums, differences, finite sums (d) |
| 2.6 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points, positive elements (e) |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | scalar ports |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge scalar (a) |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like; T(j, a)·T(k, b) ⊆ T(j + k, a + b); On gives every window; smaller radius (b) |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | positive elements |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watch values positive (a); Win of an always-true predicate at cost ≥ 0, composition with a + b ≤ c, finite families with the sum of costs (c) |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | knife: 0 < η < t, t + η < 1 |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Width |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, hues |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | an ideal port is scalar (b) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | "lies on" closed under sums and, for a scalar port, scalars (d) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks are scalar ports; Like compatible with sums and scalars; Like(x, y) and y on the hue put x on it (a) |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | closure laws of "lies on" (d) |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like an equivalence, pointwise form (a) |
| 3.10 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | finite families; Win weakens in the cost (c) |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | modes, admissible elements, active embeddings (b), for a number field; the README reads other fields through PressureLawsAndTaggedPacketsPartVI §3.11, which states them for every field |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Bound(z, b, c) and width a give width b + a to cx; a sum of n signals of width a has width b when n ≤ e^(b − a) (a) |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(z, C), C ≥ 1 |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale(m, L, a): m > 0, L a power of 2, m ≤ L ≤ 2m, a > 0 |
| 4.11 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | live games, Get |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | wide mode: admissible = O_K, every σ active (b); tint(ϖ, m, j) = 1 for j < m, ϖ for j ≥ m (c) |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Width asks finite range, admissible values, bounds at the active σ; Bound |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(wide, C), C ≥ 1 |
| 4.12 | PressureLawsAndTaggedPackets §1.10 | yes | yes | the squares of the Hartley coordinates at σ and σ̄ add up to 2·abs(σ(y))²; it concludes abs ≤ e^w/2 and the README uses the weaker e^w |
| 4.12 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale; Cube(w) of y ∈ O_K; SeedGate |
| 4.12 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Win weakens in the cost (c) |

Citations outside needs lines, opened: PressureLawsAndTaggedPacketsPartV §4.9 (step 4 of its outline names the seed transaction of this roadmap); RankAndOrderOfVanishing §4.1 (P(σ)); PDE §7.3 (paraproducts); DispersiveHarmonicAnalysis §2.2 (Coifman–Meyer); EntropyAndSourceCoding §2.1 and TypeTwoComputability §0.2 (prefix codes); PressureLawsAndTaggedPacketsPartIX cites this roadmap's 2.5(b), 3.8(a), 3.10, 4.11(b)–(d), which exist with those subjects; PressureLawsAndTaggedPacketsPartXII names the seed gate of PressureLawsAndTaggedPackets §2.9, as the Downstream consumers say.

## Mechanical checks

Dependency check, output: `depcheck: 110 roadmaps, 504 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.

Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPackets (#7656 at 4300cfd)` and `sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

The pull request changes only `packages/PressureLawsAndTaggedPacketsPartVII/` (README.md, Suggested.lean, additions.json with no addition, metadata.toml, one locator line of sources.toml, two reports). No gap, no "must provide" line, no `set_option`, no `lemma` declaration, no pull-request number, process narrative, machine path or line-number locator in the README or the docstring. Every list of another roadmap's sections on a needs line carries the roadmap's full name and a section sign.

## Verified sound

- Declarations read: 0 (the file declares nothing); the module docstring read in full, 4 headline statements compared with the README.
- Targets read: 12 sections with 35 clauses, every route recomputed (table above); 33 Checks tested against their section's statement, none false, none vacuous.
- Locators verified: 14 of 14 citations of OAI26RHE (Definitions 3.116, 3.117 and Lemma 3.118 on printed p. 246; Example 3.119 and "Selecting frequencies above the mean" from p. 247; "Exact divisibility" on p. 249; in 3.6.8 "Multiplying the order at a prime P" and "Encoding the initial digits" on p. 259, the latter ending on p. 260; Definition 3.128 on p. 262); the 59 declaration names of OAI26lib, opened at commit 25d68c0 in Sharp/Gate/Tie.lean, Crown.lean, Prefix.lean, Lane.lean and Analytic/Hartley.lean, each with the hypotheses the README gives. The general forms 3.10(b), 4.11(e), 4.12(c) are not the library's, as the README says.
- Pinned Mathlib: `Filter.atTop`, `Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`, `NumberField.RingOfIntegers` (the integral closure of ℤ in any field), `NumberField.Embeddings.finite_of_norm_le` (K a number field, A a normed algebraically closed field with a normed ℚ-algebra structure), `AddValuation.map_add_of_distinct_val` (the value of a sum is the minimum): all present with the stated meaning.
- Sibling citations checked: 50 needs-line citations (table) and 8 further ones; none missing, none written as if supplied.
- Ownership: the tie, Near, Tied, layers on a stage, Pure, Row, Prefix, Decode, β(C, W), prefix fuel and the seed transaction were searched by object in the roadmaps on main and at the open heads of the family; none states them, and PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartV §4.9 and PressureLawsAndTaggedPacketsPartVI (Downstream consumers) cite them from here. PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartX, named for the triform and for layers on radios, are packages on the board.
- Filed text: 13 sections compared; departures: none

  The preamble (scope, statuses, owned elsewhere, (R1)–(R5), notation) was compared too. Every filed clause is carried with its hypotheses, constants and status. (R1)–(R5) are carried as citations of PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6, 2.7, 3.11, 3.12. "Part I §8" follows that text to PressureLawsAndTaggedPackets §2.9 and "RankAndOrderOfVanishing §5" to its §4.1. The filed sentence on the word prefix stands as corrected in round 1 (pass b, C02). Beyond the filed text: 3.10(b), 4.11(e), 4.12(c) beside their filed clauses, the Checks, the witnesses, the reading of modes over a general field; all verified above.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean was run in this pass; the file was read (a module header, one import that exists at the pin, a docstring, an empty namespace).
- That the library's declarations compile: the five files were read as text; they close their arithmetic with tactics of the collection's own, and nothing was built.
- PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartX have no README yet; what the Downstream consumers and the Boundaries say of them was compared with the filed text of this roadmap only.
- The library files behind the recalled statements of PressureLawsAndTaggedPacketsPartVI (Rates, Form, Knife, Width, Selector) were not opened: this roadmap cites that roadmap's sections, which were read.

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- **Arrangement.** Layers 1–4 of `packages/PressureLawsAndTaggedPacketsPartVII/README.md` correspond one to one, in order, to the files Tie, Crown, Prefix and Lane.lean of OAI26lib; the filed text (its Scope paragraph, board issue 40973) fixes this division and the needs lines force the order.
- **Licence.** Both sources are read from the repository openai/math at commit 25d68c0, recorded in `sources.toml` as author-page and Apache-2.0; the Lean files opened carry no copyright line, and the licence file was not opened in this pass.
- **Generalisations.** 3.10(b), 4.11(e), 4.12(c) and the Summary's form of the seed transaction (m ≤ L, L a power of 2) are not declared in the library: its `Fuel.seed` and `Fuel.integral` assume Scale, and `Crown.code` the wide mode.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4300629fd3936bdd4789cf32136bb531b7185179", "job": "RT-PressureLawsAndTaggedPacketsPartVII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
