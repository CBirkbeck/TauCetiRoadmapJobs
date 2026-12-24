<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44507#issuecomment-8024151437 -->
Red team round 2 pass a (claude) of 4300629

Verdict: accepted

**Source independence:** 9 passages of the manuscript (Definitions 3.116, 3.117 and 3.128, Lemma 3.118, Example 3.119, the paragraphs "Selecting frequencies above the mean", "Exact divisibility", "Multiplying the order at a prime P" and "Encoding the initial digits") and the docstrings of 4 library files compared with 2 sources, none shared beyond formulas and what a statement forces (longest common run about 8 words, in the restatement of Lemma 3.118); largest share OAI26lib, 13 of 26 locator lines (about 60 declaration names); contents compared with OAI26lib: Layers 1–4 correspond in order to its files Tie, Crown, Prefix and Lane, a division the filed text (Scope paragraph, board issue 40973) prescribes and an order the needs of 2.5 on 1.2 and 1.3, of 2.7 on 1.4 and 2.6, of 3.8 on 2.5 and 2.6 and of 4.11 on 3.10 force (see For the human reviewers); against OAI26RHE 3.6.4 and 3.6.8: independent.

**Research link:** Layers 1–2 are the formal library's form at the prime 2 of the power lemma (Lemma 3.118) of OpenAI (2026), Layers 3–4 of its encoding of initial digits (3.6.8, Definition 3.128); they feed the gate step behind that collection's statements on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups. Rests on the README Summary and on OAI26RHE pp. 246–262, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the four headlines are declarations of github.com/openai/math read at commit 25d68c0 (`Knife.diagonal`, `Crown.make`, `Decode.recover`, `Fuel.seed`); the preprint is unrefereed. Field: mathematics (number theory). No source author matches the pull request's author. Fit: no carrier at the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections, none blocking. The six remarks of the first round (four small corrections, two format notes, no finding) are all repaired at this head and no repair introduced an error. The full pass was run again: every statement, route inequality and Check was recomputed, every supplier section was reopened at the supplier's current head (the head of PressureLawsAndTaggedPacketsPartV has moved since the first round; its cited sections are unchanged), the four library files behind Layers 1–4 were read against the statements, and the manuscript locators were reopened.

Source independence: 9 passages of the manuscript (Definitions 3.116, 3.117 and 3.128, Lemma 3.118, Example 3.119, the paragraphs "Selecting frequencies above the mean", "Exact divisibility", "Multiplying the order at a prime P" and "Encoding the initial digits") and the docstrings of 4 library files compared with 2 sources, none shared beyond formulas and what a statement forces (longest common run about 8 words, in the restatement of Lemma 3.118); largest share OAI26lib, 13 of 26 locator lines (about 60 declaration names); contents compared with OAI26lib: Layers 1–4 correspond in order to its files Tie, Crown, Prefix and Lane, a division the filed text (Scope paragraph, board issue 40973) prescribes and an order the needs of 2.5 on 1.2 and 1.3, of 2.7 on 1.4 and 2.6, of 3.8 on 2.5 and 2.6 and of 4.11 on 3.10 force (see For the human reviewers); against OAI26RHE 3.6.4 and 3.6.8: independent.
Research link: Layers 1–2 are the formal library's form at the prime 2 of the power lemma (Lemma 3.118) of OpenAI (2026), Layers 3–4 of its encoding of initial digits (3.6.8, Definition 3.128); they feed the gate step behind that collection's statements on zeros of elliptic L-functions, ranks and Tate–Shafarevich groups. Rests on the README Summary and on OAI26RHE pp. 246–262, read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the four headlines are declarations of github.com/openai/math read at commit 25d68c0 (`Knife.diagonal`, `Crown.make`, `Decode.recover`, `Fuel.seed`); the preprint is unrefereed. Field: mathematics (number theory). No source author matches the pull request's author. Fit: no carrier at the pins.

## Earlier remarks, verified at this head

| earlier remark | repaired passage at this head | state |
| --- | --- | --- |
| 1a/C01: 2.6 and 1.4 use points, hues and positive elements of PressureLawsAndTaggedPacketsPartV §2.3 that their needs lines do not list | 1.4 (line 139): "PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4"; 2.6 (line 217): "PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3 and 1.6"; 2.7 (line 236) likewise "§§2.3 and 2.4"; the Dependencies paragraphs of Layers 1 and 2 (lines 156, 255) agree | repaired; §2.3(e) at the supplier's head defines point, positive and hue as used; no new edge, no cycle |
| 1a/C02 and 1b/C01: the Hartley locator of 4.12 lies outside the folder the Conventions name | Conventions (line 22): "and, for the two Hartley bounds of 4.12, under lean/OAI/NumberTheory/RankCircuits (written RankCircuits/)"; 4.12 (line 397): "OAI26lib RankCircuits/Analytic/Hartley.lean (norm_le_har, abs_har_le)" | repaired; both names are the ones `Fuel.seed` calls (OAI26lib, Lane.lean, lines 125 and 133 of the text read) |
| 1a/N01: the letter z carries three meanings | Conventions (line 52): "The letter z names a mode in Width(z, ·, ·), Fuel(z, ·) and Bound(z, ·, ·) (1.4, 2.7, 3.10), a real number, the centre of a window, in Window_T(·, z, ·, ·) (2.6), and an element elsewhere (1.1–1.3, 4.12)." | repaired; every occurrence of z checked against the clause (3.8 has no z: its centre is log r_o − log L) |
| 1b/C02: "the word prefix is the library's" | 3.8 (line 279): "The word prefix is the manuscript's and the library's … the manuscript gives that name to its encoding of the initial digits of L = P^j inputs (OAI26RHE, Definition 3.128, p. 262)." | repaired; Definition 3.128 opened (OAI26RHE line 13389, running head 262 at line 13366): it names the encoding of 3.6.8 on L = P^j inputs the prefix. The filed sentence is thereby `corrected: RT-PressureLawsAndTaggedPacketsPartVII~1b/C02`, which the repair's report records; checked, and no departure |
| 1b/N01: "characteristic 0" in the Check of 1.2 | line 112: "Over a field of characteristic other than 2" | repaired; s_p(2z) = s_p(4z) gives 2·s_p z = 0, which forces s_p z = 0 exactly when 2 is invertible (characteristic 3: 2 = −1, so s_p z = 0; characteristic 2: both sides 0) |

No repair changed a statement, a constant or a hypothesis; the References entry and the manifest gained only the locator of Definition 3.128.

## C01 — Three sections state their results with objects of earlier sections that their needs lines do not list

An implementer who builds a section from its `*Needs:*` line misses the definition its statement is written in. 2.5(c) (line 179) assumes "Tied(x, x, y)" for "a knife with t = 1/2": Tied is defined in 1.1(a), and the needs line of 2.5 (line 186) lists 1.2 and 1.3 only. 4.11(c) and (e) (lines 355, 359) and 4.12(b) and (c) (lines 386, 388) conclude "Prefix(m, g, ϖ, …)", defined in 3.8(a), while their needs lines (lines 368, 395) list 3.10 and 4.11 respectively and not 3.8. This is the kind of slip the first round corrected for PressureLawsAndTaggedPacketsPartV §2.3; the same reading of every needs line against the statement, for this roadmap's own sections, finds these three. No edge is lost in the order (1.2 needs 1.1; 3.10 needs 3.8; 4.12 needs 4.11) and no cycle arises, so it is not a finding. Smallest change: add 1.1 to the needs line of 2.5, and 3.8 to those of 4.11 and 4.12, with the same additions in the Dependencies paragraphs of Layers 2 and 4 (lines 255, 414).

## C02 — The tie depends on the set of axes and the spindle that PressureLawsAndTaggedPacketsPartVI fixes, and the Conventions here never say so

The Check "Why t = 1/2" of 1.1 (line 83) says that in the band the selector "is fixed by slope cuts on the spindle", the only occurrence of the word in the README; neither the Conventions (lines 45–46, "K is a field and R a stage over K", "A knife is d = (t, η) …") nor the list of what is taken from Part VI (lines 37–44) says that a set J of axes and a spindle ι ∈ J are fixed. PressureLawsAndTaggedPacketsPartVI fixes both in its Conventions ("A spindle ι ∈ J is fixed; Hardy ports, blades, forms (1.5), the selector (2.7) … depend on it") and states its results for every J and ι, the family using J = {0, …, 6} with ι = 6; the filed text said it in its recall of forms ((R2), board issue 40973: the spindle axis is axis 6 of the seven axes). So "Hardy", "form", select_(N,p), hence the tie, Tied and every statement of Layers 1–4, are relative to that choice, and a reader of this README alone cannot tell. Nothing stated is false: each statement holds for every J and ι by the cited sections. Smallest change: one sentence in the Conventions bullet on stages, for example "The set J of axes of the stages and the spindle ι ∈ J on which Hardy ports, forms and the selector depend are those fixed in PressureLawsAndTaggedPacketsPartVI (Conventions); the family uses J = {0, …, 6} and ι = 6."

## The pass: declarations of Suggested.lean

| declaration | section and context | README statement | result |
| --- | --- | --- | --- |
| (none) | `namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVII`, empty; no `variable`, instance or `set_option`; one import, `Mathlib.NumberTheory.NumberField.Basic`, which exists at the pin and defines `NumberField.RingOfIntegers` | the module docstring names the four headlines (1.3, 2.7, 3.9(c), 4.12(b) with 4.12(c)) as not statable and what each lacks | agreed. Each headline mentions a stage or a live game; the pinned Tau Ceti has neither (searched for tripods, stages, Hartley: the only hits are CW towers and unrelated files), and PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 are README targets of an open roadmap. The four docstring statements were compared with README 1.3, 2.7, 3.9(c), 4.12: same hypotheses and constants (g ≥ 32, L = 2^k, cost 4L·e^(−g), width Lw + (L − 1)·2Cg; cost 0.9·Lε, side e^(Lw + LD·log(2L/ε))). No stand-in, no padding, no sorry'd data. |

Headline theorems (README lines 8–11): the diagonal lemma (1.3), the power lemma at 2 (2.7), recovery (3.9(c)), the seed transaction (4.12(b), general form 4.12(c)). None is statable at the pins; each is named in the docstring with the missing carriers. The statable arithmetic (2.6(c), 4.12(a)) is not a headline and is rightly absent.

## The pass: README targets, with the values computed

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, knives | (1/2, 0.1), (0.6, 0.1), r = 1 | lo, hi = 0.4, 0.6, sum 1; 0.5 + 0.7 = 1.2 | as stated | none |
| Conventions, Bound | ℚ(i): 1 + i; (1 + i)/2 | abs √2 ≈ 1.414 ≤ e; norm 1/2, not integral | as stated | none |
| Conventions, Fuel gives C ≥ 10⁶ + 1 | D ≥ 1, 10⁶ + D ≤ C | C ≥ 10⁶ + 1 | agrees with PressureLawsAndTaggedPacketsPartVI §3.12 | none |
| Summary: the tie vanishes off near pairs | slices at rates a, b: a + b ≠ r; a + b = r with a < lo | value has rates r and a + b, hence 0; 1.1(c) gives 0 | true at t = 1/2, as the sentence says | none |
| 1.1(b) | r = 1, 0, −1 with (1/2, 0.1) | a ≥ 0.4 > 0; Near(0, 0) with a = 0; lo(−1) = −0.4 > hi(−1) = −0.6 | r > 0 needed and present | none |
| 1.1(c) | (a, b) = (0.3, 0.7), (0.7, 0.3) at (1/2, 0.1) | 0.3 < 0.4, 0.7 > 0.6: tie = s_p(xy) − 0 − s_p(yx) = 0; symmetric case s_p(xy) − s_p(xy) − 0 = 0 | true; matches `Knife.near` | none |
| 1.1 Check, why t = 1/2 | (0.6, 0.1): a = 0.4; (0.4, 0.1): a = 0.2, 0.6 | b = 0.6 ∈ [0.5, 0.7]; b = 0.8 > 0.5; b = 0.4 ∈ [0.3, 0.5]; (1 − t + η) ≥ (t + η) iff t ≤ 1/2, (1 − t − η) ≤ (t − η) iff t ≥ 1/2 | as stated; both are knives | none |
| 1.1 Check, unit | x = y = 1 | s_p(1) = 0; rate 0 < lo(r_p): both selections 0 | 0 | none |
| 1.1(d) | pair with zero value; joined pair with nonzero value | 0 ∈ V; Near(r_p, a) and, by symmetry, Near(r_p, b), a, b > 0, so (i, a), (j, b) are points | route complete; expansion needs x, y positive (present) | none |
| 1.2(b), (c) | Q = A, V = P; ports (P, A, P) and (A, P, P) | P·A ⊆ P; tie(x − x′, y) + tie(x′, y − y′) = tie(x, y) − tie(x′, y′) | true; x − x′ positive as Ge(0) is a port | none |
| 1.2(d) and Check | a = b = 2; characteristic 0, 3, 2 | Tied(2x, 2y, 4z); linear law gives 2·s_p z = 0 | Check separates exactly off characteristic 2 | none |
| 1.3 | Steps 1–3 | tie(x, x) = tie(u, u) + tie(v, v) + 2tie(u, v); Lt(c)·Lt(c) ⊆ Lt(2c), 2c ≠ 0; s_p(y²) = tie(y, y) + 2select(y, y); rate of a nonzero slice of y² in [2a, 2b], 2a > 0 | true; no division by 2; matches `split_diag` and `Knife.diagonal` | none |
| 1.3 Checks | ℤ: ϖ = 2, k = 1, x = 4, 2; ϖ = 4, k = 0, x = 2 | 16 ∈ 8ℤ, 4 ∈ 4ℤ; 4 ∉ 8ℤ; 2 ∈ ℤ, 4 ∈ 4ℤ, 2 ∉ 4ℤ | as stated | none |
| 1.4 | C = 1, g = 32; C = 1, g = 2 | C(g + 1) + 2 = 35 ≤ 64; 5 > 4; e^(−(g+1)) ≤ e^(−g) ≤ η; pair rule with c = g, a = b = g + 1 | true; matches `Game.tie` | none |
| 2.5(a) Check | B_n = A; B_n = {0} | four laws hold (strict at {0}: u = 0) | as stated | none |
| 2.5(b) | Pure(1, p, p); output 0 over p of exact level l | 1·n = n; Level(Ll + 1, 0) holds and next would give Level(l + 1, p) | zero output excluded | none |
| 2.5(c) | P = B_(Ln), Q = B_(2Ln), V = B_(2Ln+1), W = B_(Ln+1) | twice at 2Ln; strict at Ln | hypotheses of 1.3 met; matches `Pure.tie` | none |
| 2.5 Check, twice | ℤ₂, ℤ₃ | 2u ∈ 2^(n+1)ℤ₂; 2 ∉ 3ℤ₃ | as stated | none |
| 2.6(b) | m = 0, 1; η = 0 | window of order 0 from On; ε − 4η ≤ ε | true for η ≥ 0 | none |
| 2.6(c) | η = 1/8, r = 1, a = 3/8, 5/8; (1/2, 0.45), a = 0.05 | abs(log 0.75) = 0.2877, log 1.25 = 0.2231 ≤ 0.5; log 10 = 2.3026 > 1.8; r ≤ (8/3)a ≤ 4a | true with η ≤ 1/8; control correct | none |
| 2.6(d) | L = 1, 2 | 4η + ε − 8ηL ≤ ε − 4ηL iff 4η ≤ 4ηL; new radius ε − 4η·2L about z + log 2L; m = 0 forces i = j = 0 | true for L ≥ 1, η > 0; matches `Row.double` | none |
| 2.7 | L = 1, 2, 4, 8 | costs 4, 8, 16, 32 units of e^(−g); 7 ≤ 8, 13 ≤ 16, 25 ≤ 32; 2(Lw + (L − 1)2Cg) + 2Cg = 2Lw + (2L − 1)2Cg; indices (min(m, L), m − L): (0, 0), (1, 0), (1, 1) at L = 1; ties 2L − 2 + k = 3, 8 | true; matches `Crown.make` | none |
| 3.8(b), (c) | L = 4, m = 2, tint (1, 1, ϖ, ϖ), c = (1, ϖ, 1, ϖ); L = 1, g = 32, η = e^(−256) | products 1, ϖ, ϖ², ϖ³; 4e^(−256) ≤ e^(−128); radius at own centre 0 ≤ e^(−4g) − 4ηL | true; matches `Prefix.of_rows`, `Prefix.quiet` | none |
| 3.9(a) Check | ℤ₂: ϖ = 2, 4, 1 | 2u ∈ 2^(n+1)ℤ₂ iff u ∈ 2^nℤ₂; 4 ∈ 4ℤ₂ and 1 ∉ 2ℤ₂; 1 ∉ 2ℤ₂ and 1 ∈ ℤ₂ | clause pins the order of ϖ | none |
| 3.9(b), (c) | n → n + 1; j < i, j > i; L = 2 examples | L(n + 1) ≥ Ln + 1 + i for i < L; L(n + 1) + j ≥ Ln + 1 + i; Ln + j ≥ Ln + 1 + i; 1 − 2 = −1 level 0 = min(0, 1); 4 + 8 = 12 level 2 = min(2, 3); 4 + 2 = 6 level 1 < 2 | true; matches `Decode.recover` | none |
| 3.10 | g = 32; L = 1, 4; C = 1, W = 0 | t = 256, 267.09; log cost −254.61, −262.93 ≤ −33; 4L²e^(−t) = 4L^(−6)e^(−8g); slack 16C·G + LW(G − 1) + LG = 544 at L = 1, 588.48 at L = 2 (G = g + log L); 4ηL = 4L^(−7)e^(−8g) ≤ e^(−4g) | true; (a) matches `Crown.code`; (b) uses only laws stated for every mode | none |
| 4.11(a) and Check | ℚ(√2), n ↦ (√2 − 1)^n | ≤ 1 at one embedding, (1 + √2)^n at the other | bound at every σ needed; `finite_of_norm_le` at the pin has exactly the set used | none |
| 4.11(b) | C ≥ 1, W ≥ 0; ϖ = 1 + i | β ≥ 17, B ≥ 17000; √2 ≤ e; W = max(T, 0) ≤ W + 1 ≤ e^W | true; matches `Crown.fuel`, `Fuel.big` | none |
| 4.11(c)–(e) | i < m, i ≥ m; m = 0; (m, L) = (1, 4) | n = i; n = i − m; with m = 0, t_i^0 = 1 and n = i; 4 > 2·1 so Scale fails and (e) applies | true; matches `Fuel.integral`, `Fuel.tint_factor` | none |
| 4.12(a) | ε = 1, e^(−1), e^10 | g = 32, 33, 22; e^(−128)ε⁴ ≤ ε/100 | true for 0 < ε ≤ 1 only | none |
| 4.12(b), (c) | L = 1, ε = 1; L = 4, ε = 10^(−3); z = 1 + i | 34 ≤ 69.31; 42.29 ≤ 898.72; cost e^(−33)ε ≈ 4.66·10^(−15)ε ≤ 0.9Lε; har = 2 and 0, (4 + 0)/2 = 2 = abs²; β(G) + 2 ≤ 100β·log − 2β + 2 ≤ D·log; 2e^X ≤ e^(X+2)/2 iff 4 ≤ e² | true; L ≥ 1 from L = 2^k in (c); matches `Fuel.seed` | none |
| Comparison with the manuscript | the seven differences at their locators | 0 < ε < 1/10, 0 < δ ≤ 1, width Pw + C·log(2/(εδ)); 0 < β < 1/10, cost Lβ, width Lw + C·L·log(2/β); level min_i(P·l_i + i) | as the manuscript states | none |

## Supplier citations

Read at the heads of the open pull requests that add the three suppliers; the cited sections of PressureLawsAndTaggedPacketsPartV are word for word those of the first round.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages (d); ports, Ge, Le, rates, points, "lies on", hues (e) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | P·Q ⊆ V; a port containing every slice |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | s_p(1) = 0 and 1 of rate 0, used by the Check; Ge, Le ports |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | All ports Hardy (a); forms, flips, differences, a form after a slice (b); doubles for positive x, y with membership in a port (d) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | selector a form with values of rate r_p (b); regimes for x of rate a (c) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, All and ideal ports |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | ⊤ is All and an ideal (b) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge(0) a port (a) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | form property |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | ports closed under horizontal cuts at c ≠ 0 |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | a port containing every slice (b) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | split, cuts on Lt and Gt, Lt(c)·Lt(d) ⊆ Lt(c + d) for c, d ≠ 0 (a); locating a rate (c); slab laws and criterion (d) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | form property with Hardy ports |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | the selector is a form (b) |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches are K-algebra maps (a); Get(a), Get(b), c + 1 ≤ a, b give Get(c) (c) |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | knives, Cuts_d |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | products add widths; a difference of two signals of width a has width a + 1; monotone (a) |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | C ≥ 1; selector move (c): g ≥ 32, e^(−g) ≤ η, width a + b + Cg, in the live game its layer fixes |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | All ports, hues |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | P·Q ⊆ V; A and {0} All ideal ports |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | closure of "lies on" under sums, differences, finite sums (d) |
| 2.6 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points, positive elements (e) |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | scalar ports |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | Ge scalar (a) |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like; T(j, a)·T(k, b) ⊆ T(j + k, a + b); Window at the points with abs(log r_p − z) ≤ ε; On gives every window; smaller radius (b) |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | positive elements |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Win of an always-true predicate at cost ≥ 0; composition with a + b ≤ c; finite families with summed costs (c); watch values positive (a) |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | knife: 0 < η < t, t + η < 1 |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Width |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, hues |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | an ideal port is scalar (b) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | "lies on" closed under sums and, for scalar ports, scalars (d) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks All and scalar; Like compatible with sums and scalars; Like(x, y) with y on the hue puts x on it (a) |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | closure laws of "lies on" |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like an equivalence, pointwise form (a) |
| 3.10 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | finite families; Win weakens in the cost |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | modes, admissible elements, active embeddings (b), for a number field; the README says so and reads other fields through PressureLawsAndTaggedPacketsPartVI §3.11, which states them for every field |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Bound(z, b, c) gives cx width b + a; n signals of width a sum to width b when n ≤ e^(b − a) |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(z, C), C ≥ 1 |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale(m, L, a): m > 0, L a power of 2, m ≤ L ≤ 2m, a > 0 |
| 4.11 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | live games, Get |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | wide mode: admissible = O_K, every σ active (b); tint(ϖ, m, j) = 1 for j < m, ϖ for j ≥ m (c) |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | Width asks finite range, admissible values, bounds at active σ; Width gives Bound of each value |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel(wide, C) |
| 4.12 | PressureLawsAndTaggedPackets §1.10 | yes | yes | the squares of the Hartley coordinates at σ and σ̄ sum to 2·abs(σ(y))²; it concludes abs ≤ e^w/2, the README uses the weaker e^w |
| 4.12 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale, Cube(w) of y ∈ O_K, SeedGate with Cube(Lw + LD·log(2L/ε)) |
| 4.12 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Win weakens in the cost (c) |

Outside the needs lines, also opened: PressureLawsAndTaggedPacketsPartV §4.9 (step 4 of its outline names this roadmap's seed transaction; step 3 has B = 1000(16C_K + W + 1), which is 1000·β); RankAndOrderOfVanishing §4.1 (defines P(σ)); PDE §7.3 (paraproducts), DispersiveHarmonicAnalysis §2.2 (the Coifman–Meyer theorem), EntropyAndSourceCoding §2.1 and TypeTwoComputability §0.2 (prefix codes), all on main under those headings; PressureLawsAndTaggedPacketsPartVI's list of consumers describes what this roadmap takes as the Conventions here list it; PressureLawsAndTaggedPacketsPartIX at its head recalls 4.11(c) with the hypotheses stated here.

## Mechanical checks

Dependency check, output: `depcheck: 110 roadmaps, 504 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line; the three suppliers stand before this roadmap in the merge order.

Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPackets (#7656 at 4300cfd)` and `sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

The pull request changes only `packages/PressureLawsAndTaggedPacketsPartVII/` (README.md, Suggested.lean, additions.json with no addition, metadata.toml, sources.toml, two reports). No `gap:` token, no "must provide" line, no `set_option`, no `lemma`, no pull-request number, process narrative, machine path or line-number locator in the README or the docstring. Every list of another roadmap's sections on a needs line or in a Dependencies paragraph carries the roadmap's full name and a section sign.

## Verified sound

- Declarations read: 0 (the file declares nothing); module docstring read in full, 4 headline statements compared with the README.
- Targets read: 12 sections, 32 lettered clauses and 3 unlettered statements (1.3, 1.4, 2.7), all routes recomputed (table above); 33 Checks recomputed, none false, none vacuous.
- Locators verified: 14 of 14 into OAI26RHE (Definitions 3.116, 3.117, Lemma 3.118 on p. 246; Example 3.119 and "Selecting frequencies above the mean" on p. 247; "Exact divisibility" on p. 249; "Multiplying the order at a prime P" and "Encoding the initial digits" on p. 259, the latter ending on p. 260; Definition 3.128 on p. 262; printed page numbers read from the running heads); the declaration names of Sharp/Gate/Tie.lean, Crown.lean, Prefix.lean and Lane.lean, read in full at commit 25d68c0, each with the hypotheses the README gives (the general forms 3.10(b), 4.11(e), 4.12(c) are, as the README says, not the library's: `Crown.code` is in the wide mode, `Fuel.integral` and `Fuel.seed` assume Scale).
- Pinned Mathlib: `Filter.atTop`, `Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`, `NumberField.RingOfIntegers`, `NumberField.Embeddings.finite_of_norm_le` (finiteness of {x : IsIntegral ℤ x ∧ ∀ φ : K →+* A, ‖φ x‖ ≤ B}), `AddValuation.map_add_of_distinct_val` (value of the sum is the minimum): present with the stated meaning.
- Sibling citations checked: 50 needs-line citations (table) and 8 further ones; none missing, none written as if supplied.
- Ownership: no roadmap on main, open pull request or board package read states the tie, Tied, layers on a stage, Pure, Row, the prefix relation, Decode or the seed transaction; PressureLawsAndTaggedPacketsPartVI and PressureLawsAndTaggedPacketsPartIX cite them from here. PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartX, named for the triform and for layers on radios, are packages on the board.
- Filed text: 13 sections compared, with the preamble (scope, analytic input, statuses, owned elsewhere, (R1)–(R5), notation) and "Why it matters"; departures: none. (R1)–(R5) are carried as citations of PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6, 2.7, 3.11, 3.12 (the cited sections are stated for every set of axes and spindle, the filed recall for seven axes with spindle 6: C02); "Part I §8" follows that text to PressureLawsAndTaggedPackets §2.9, "RankAndOrderOfVanishing §5" to its §4.1; the filed §10, §11(c), §12(b) stay as 3.10(a), 4.11(c), 4.12(b), each beside its general form and said to follow from it; the sentence on the word prefix is `corrected: RT-PressureLawsAndTaggedPacketsPartVII~1b/C02`, checked above; the Summary names the three end goals of the filed text.

## Not verifiable

- Elaboration of `Suggested.lean`: no Lean was run; the file was read (a module header, one import that exists at the pin, a docstring, an empty namespace).
- RankCircuits/Analytic/Hartley.lean was not reopened this round; the two names cited from it are those `Fuel.seed` uses, and the identity behind them was recomputed (4.12).
- PressureLawsAndTaggedPacketsPartVIII and PressureLawsAndTaggedPacketsPartX have no README yet; what the README says they take or own was not compared with a roadmap text. No needs line cites them.
- That the library's declarations compile: the files were read as text.

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- **Arrangement.** Layers 1–4 of `packages/PressureLawsAndTaggedPacketsPartVII/README.md` coincide, in order and in scope, with the library files Tie, Crown, Prefix and Lane of OAI26lib; the filed text (Scope paragraph, board issue 40973) fixes this division and the needs lines force the order.
- **Licence.** Both sources are the unrefereed, machine-written OpenAI collection (openai/math, commit 25d68c0), recorded in `sources.toml` as author-page with an Apache-2.0 note; the Lean files read carry no copyright line. `Suggested.lean` declares nothing.
- **Generalisations.** 3.10(b), 4.11(e), 4.12(c), and the Summary's form of the seed transaction (m ≤ L, L a power of 2), are not declared by the library, whose `Crown.code` is in the wide mode and whose `Fuel.integral` and `Fuel.seed` assume Scale.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4300629fd3936bdd4789cf32136bb531b7185179", "job": "RT-PressureLawsAndTaggedPacketsPartVII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
