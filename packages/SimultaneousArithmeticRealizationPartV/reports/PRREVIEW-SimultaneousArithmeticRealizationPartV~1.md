# Review of SimultaneousArithmeticRealizationPartV (pull request #9168 at 09c1f2f)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, and it is not about the mathematics. The realization theorem, and every section of Layers 2–5, are stated in notions of SimultaneousArithmeticRealization: scripts, theaters, houses, casts, Quality, Meets, Direct, Voice, bookings and Audience. That roadmap is not on main, has no open pull request and is not in the merge order. Its 27 citations sit in Dependencies paragraphs, which neither the section check nor the dependency check reads. The mathematics I could check holds: the fifteen sampled sections agree with the formal library at commit 25d68c0, the manuscript locators are on the pages cited, and every scale inequality and Check I recomputed is true. There are three small corrections, all to the pull request's description, and no format notes. Whether this pull request waits for its parent is for the board to decide.

## R01 (P1) — The headline and Layers 2–5 rest on SimultaneousArithmeticRealization, which this roadmap cannot consume, and the 27 citations sit where no check reads them

Re-raised: F01

**Why it matters.** Suppose this pull request merges as it stands. Then the repository has no definition of the objects that 5.24(c) is stated in: a script, its theater, a house, a booking, and Audience itself (5.24(c), line 742: "Audience (SimultaneousArithmeticRealization §3.15(e)) holds"). The same holds for the cast, Quality, Meets, Direct and Voice of 3.13–3.16 and 5.21–5.23, and for the dial inequalities (D2)–(D5) of the Conventions. Nothing orders this roadmap after the one that defines them, and nothing holds the pull request until that roadmap exists.

**How I know.**
- SimultaneousArithmeticRealization is not on main, not among the open roadmap pull requests, and not in the merge order, so it is not among the roadmaps this one may consume. On the board it has a filed text and two design reviews, and no accepted design or README.
- The README cites 14 of its sections (§§1.1, 1.2, 1.6, 2.7–2.11, 3.12–3.15, 4.16, 4.17), 66 times in all. On the prerequisite lines these come to 27 citations, in the Dependencies entries of 14 sections (2.8–2.12, 3.13, 3.14, 3.16, 4.17, 4.20 and 5.21–5.24). The Conventions bullet "Needs lines and Dependencies" (line 40) keeps them off the *Needs:* lines.
- Neither automatic check reads a Dependencies paragraph. I ran two probes on copies of the README:
  - I added "ActivationOfProjectedProductsPartII §99.9; NoSuchRoadmapXyz §2.7" to the Dependencies entry of 1.1 (line 275). The section check reported nothing, and the dependency check reported 0 problems.
  - I put "ActivationOfProjectedProductsPartII §99.9; SimultaneousArithmeticRealization §2.7" on the *Needs:* line of 1.1 (line 85). The section check reported both: the first as a section that does not exist, the second as a roadmap that does not exist.
- So the clean results of both checks on this head come from these edges going unread, not from the edges holding.

**Why the earlier reason no longer holds.** The package repair answered F01 as not actionable in the package. It argued that admitting the parent, and holding the package until then, were decisions for the board. That reason assumed the package would wait on the board. Instead it has been ported into this pull request, and the pull request does not wait:
- its merge-order paragraph lists every other supplier but not the parent;
- its description says that everything else the README names is a consumer (C01).
Holding the pull request is now in the author's hands, through the citations and the description.

**Smallest change.** No statement changes.
- Write the parent's sections that each section uses on that section's *Needs:* line, in the signed form that its Dependencies entry already uses. For example, the line of 3.13 gains "SimultaneousArithmeticRealization §§3.12, 3.13 and 3.15", and the line of 2.11 gains "SimultaneousArithmeticRealization §§1.1, 1.2, 1.6 and 3.14".
- Drop the first two sentences of the Conventions bullet "Needs lines and Dependencies".
- The section check will then hold this pull request until a pull request that adds SimultaneousArithmeticRealization is open.
- If you would rather keep the text as it is until then, mark the pull request as waiting for the parent in its description and keep it in draft.

## C01 — The description says that everything the README names, apart from roadmaps on main and the listed pull requests, is a consumer; its parent is neither

The description reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." SimultaneousArithmeticRealization is a prerequisite (R01), and it is neither on main nor in the merge order. The validation line's "the dependency gate shows 0 problem(s) for this roadmap" is true only because those 27 citations are not read.

Text that would be right: "It also needs SimultaneousArithmeticRealization, which is neither on main nor an open pull request nor in the merge order (27 citations in the Dependencies paragraphs of Layers 2–5); it cannot merge before that roadmap does."

## C02 — The description says the Lean file states definitions and theorems and builds with `sorry` warnings; it declares nothing

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti". It also says "the targeted Lake build succeeds with `sorry` as the only warning". At this head `Suggested.lean` holds only its module docstring and an empty namespace, and it elaborates with no message at all.

Text that would be right: "Suggested.lean declares nothing: none of the four headline theorems is statable at the pins, and its module docstring names the carriers each lacks; it elaborates with no warning."

## C03 — The description's sentence on the programme ends in a colon with nothing after it

The paragraph after the summary block ends "The programme it serves ends in three results that the source collection's formal assemblies reach from named inputs:", and the next paragraph begins "Roadmap folder". The three results are missing.

Would add after the colon: every zero of the completed L-function of an elliptic curve over ℚ lies on Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing at s = 1 (RankAndOrderOfVanishing); Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

## Verified sound

**Adversarial table.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 hinges | null pile; e = vol a; vol a = 0; σ = −1 | null: 0 ≤ gain ≤ 0 + 0 + s^8·vol a; full: H(z_h) ≤ vol = e so gain = 0; vol 0: e = 0 = vol, steady at 0; library pm false = negation | holds | none |
| 1.2 bending | x = 0; ψ = 0; (b) algebra | H((0, z∘ψ)) = H(z∘ψ) ≤ H(z∘ψ) + s^8·vol c; 0 ≤ s^8·vol c; (z, w − Tu) + T(x, u) = (z + Tx, w), library turn(!j) = −turn j | holds | none |
| 1.3 depths, rise | (0, 1, arm); (−1, −1, −1); i = 1; rise(i) = 5i | 2q/v ≥ 2 − 2s^10 ≥ 1; −1 ≤ −1; 10N(1 − q) − arm·q ≥ 10N − 20N·ε² − 4 ≥ 10N − 5; 5i ≤ 5(i − 1)(1 − q) − arm·q fails | holds; wrong ramp excluded | none |
| 1.5 screens | I = ∅; n = 0; sign in (d) | 0 ≤ 0; H(x_y∘test) ≤ ask, equality; second term (y_h, fog_W′ − σT fog_W) is (c) at −σ; hypotheses as Stable.lean, Timer.lean, Winner.lean | holds | none |
| 1.6(b) squeeze | merit = score − dust^8·ramp; H = 10^6, L = H | merit(stretch x) ≥ merit(p) − L·dust^48 + dust^8·g/2, so dust^8·g ≤ 2dust^64 + 2L·dust^48 ≤ 2dust^64 + 4L·dust^48; ×H^16: 2·10^(−288) + 4·10^(−186) ≤ 1 | holds (stated bound weaker than needed) | none |
| 1.6(c) noise | #I = vol dst = H² | H^(−62) + H^(−79998) ≤ 2H^(−62) ≤ H^(−48)/(H^14/2) | holds | none |
| 1.7(c) flatness | (X, Y, Z) = (−T x_u, x_z, T x_w); fountain | H(Tx_u + Tx_w) ≤ 2(e + dust^8) − e; 2H^(−8) ≤ H^(−4); 2/N ≤ G^(−100) since N ≥ G^10000; fountain defect ≤ vol − vol = 0 | holds | none |
| 2.8 publishing | #slots = 1/ε, n = 1, W = ε^101, λ = 2; fee ε^100 | 2ε^(−1)·ε^10000·ε^(−101) = 2ε^9898 ≤ ε^16; with ε^100: 2ε^(−2)/n ≥ 2ε^(−1) ≥ 2 | holds; wrong fee excluded | none |
| 2.9 ink | ℤ/4; widths 0, log 4 | valMinAbs 0, 1, 2, −1 (val ≤ n/2 else val − n, at the pin); class 3 fits side 1 only via −1; w + width ≤ 2H^10 ≤ H^(10^10) ≤ 1/ε | holds | none |
| 2.10 seals | b = 1, i = 2N − 1; b = N^10; n = 0 | room ≤ 0.250002·N^10 < 0.75·N^10; room(N^10, 0) = 1.25·N^10 > face; 4N·s ≤ 4H^(−9999); (1 + 1/ε)·bulk ≤ e^(N^10); 0 shaded at side 0, fee 0 | holds | none |
| 2.11 posters | 𝒯 = 0; identity scalar; s = 10^(−6) | playPair(o, 0, x) = 0; slotPlay = x; brick share ≤ (1 + 10^(−48))·10^(−120)·ε < ε; poster_slot takes PrismAPI only, poster_play WAPI and an estate | holds | none |
| 2.12 steady entries | b′ = b; b′ = b + ε^16; gain | b′ = b: e^room(b,i) + e^(room(b,i−1)+N^6) > e^room(b,i); ε^16 needs N^8 − N^6 ≥ 16·log(1/ε) ≤ 16N^(10^(−4)); 4ε^6 + 2ε^14 ≤ 5ε^6 ≤ H^(−64) | holds | none |
| 3.13 cast | twin vs all at table marks; no demands, no items | twin rate vol Pair/2, all gives twice; mask cost ≤ G^4 + 1/N ≤ M_I^4; \|award\| ≤ M_I³ ≤ M_I^5 | holds | none |
| 3.14 house | vol = M_I; vol = H²; (g) | s^8·M_I ≤ H^(−79999) ≤ dust; s^8·H² ≤ H^(−79998); estate traffic (PressureLawsAndTaggedPacketsPartIV §2.3(a)) plus cap gives Rolling (SimultaneousArithmeticRealizationPartIV §4.13(g)); library rolling = ⟨traffic, cap⟩ | holds | none |
| 3.16 winner bounds | M_I = 2 | contexts of 1 and 1 + M_I = 3 ≤ 32 slots, all plain; library role_small, fog_small | holds | none |
| 4.17 trip | table with entry 2; d = d′; π fixing y | fix gives 0, issue (note, 0); fee 0; library issue_typed, issue_perm, issue_raw, issue_fee, issue_live | holds | none |
| 4.18(b) | table marks without WAPI | SimultaneousArithmeticRealizationPartII §6.21(d) takes no WAPI; rate vol S(r) by Quality under Rolling; hinge (z, w, f, −1) gives note_w − T_f note_z | holds | none |
| 4.19 paying | l = ∅; length H | Pay(·, ·, Π∅, 0) iff spent ≥ 0, and spent ≥ ht(matched) ≥ 0; pay_lot asks length ≤ H; ledger under WAPI per its supplier | holds | none |
| 4.20 readiness | clause (13), \|d\| = 1; clause (14) | leak ≤ H^(1 − 10^10 − 200000) vs dust = H^(−1); (d, d′) = (0, −1) gives fee leak; library ready uses the house via atSpace, absorb, pay_lot | holds | none |
| 5.21 plain prices | one-slot plain context | read adds u·rate(k), physical price has u·rate(k); price_readout gives Direct | holds | none |
| 5.22 chorus | start{y}, G = 0 | p(y@(−1)) = −e(y); margin H·leak ≥ 0; e(y) ≤ H(horn) + H·leak | holds | none |
| 5.24(a)–(c), (e) | E′ = E; E(m′) = ∅; no house; with a house | identity; convexHull ∅ = ∅, no contract; vacuous; chain 3.15 → 3.13 → 4.20(a) → SFoPPartIV §5.20 → SFoPPartII §5.17(e) → 5.24(a); audience, fullAudience, Production.lean discharge | holds; carriers unresolved (R01) | R01 |
| 5.24(d) | quantifier order | §5.20: ∀ E, P, D ready ∃ bank for extra(D), closed term; §5.17(e): ∀ P, E, W, contract(P, E); composition takes no instance | holds | none |
| (D1)–(D4) | L = 10^6; M = 10^6, d = 10^6 | G ≥ 10^192, M_I ≥ 10^12288 ≤ H; 2M/s ≤ 2M^1.001 ≤ M²; M² ≤ M^(10^11) ≤ 1/ε; leak ≤ s^5 ≤ dust | hold | none |

- Downstream use: the realization theorem 5.24(c) and (e) (the filed headline, and the hypothesis Audience the consumers take), 8 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7, both discharged by its §§3.8 and 4.9(d); script and theater → SimultaneousArithmeticRealization §§2.8 and 3.12(d), no text (R01); house → SimultaneousArithmeticRealization §3.15(d), no text (R01); booking (shard, cast, Quality, Meets) → SimultaneousArithmeticRealization §§3.13 and 3.15(c), no text (R01); extra laws Direct and Voice → SimultaneousArithmeticRealization §§3.13(e) and 3.15(b), no text (R01); contract → SimultaneousFeasibilityOfPrices §1.7(h); proof → 3.13–3.15, 4.20, 5.21–5.23, SimultaneousFeasibilityOfPricesPartIV §5.20 and SimultaneousFeasibilityOfPricesPartII §5.17(e).
- Downstream use: 5.24(d), 6 clauses: environment → ActivationOfProjectedProducts §1.1(a); palette → SimultaneousFeasibilityOfPrices §1.6(c); expedition → SimultaneousFeasibilityOfPricesPartIII §2.5; ready → its §2.6; extra laws → its §2.7; contract → SimultaneousFeasibilityOfPrices §1.7(h); proof → SimultaneousFeasibilityOfPricesPartIV §5.20 with SimultaneousFeasibilityOfPricesPartII §5.17(e).
- Locators checked: the fifteen sampled sections against 24 library files of openai/math at 25d68c0 (Hinge/Triad, Turn, Stable, Winner, Toll, Flat; Bridge/Timer; Tag/Print, Seal, Poster, Pass; Cash/Company, Direct; Run; Trip/Lineup, Cash, Direct, Ready, Steady; Encore/Soloist; Curtain, Audience; Production, Ambient/Perform). Each statement agrees with the declarations named; the hypotheses agree too, and the added clauses 3.14(g), 4.18(b), 4.19(d), 4.20(b), 5.24(d) and 5.24(e) are weaker-hypothesis forms of what the library's terms use. Manuscript locators: OAI26TSF Definition 5.24 (p. 80), Theorem 9.6 (p. 228), Lemma 9.7 (p. 231), Theorem 9.9 (p. 238), Theorem 9.27 (p. 260), Definitions 9.29 and 9.30, "Bounding the cost of adding a linear image" and Section 9.5 (p. 262), "One repetition count for all optimizers" (p. 270); OAI26BSD Proposition 3.43 (p. 63), citing Theorem 9.27.
- Library declarations opened at the pin: `convexHull_mono` (`Mathlib/Analysis/Convex/Hull.lean`), `ZMod.valMinAbs` (`Mathlib/Data/ZMod/ValMinAbs.lean`), `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`). Neither pinned library declares a theater, hinge, pile, palette, expedition, script, WAPI or PrismAPI, so the module docstring's claim that nothing is statable holds.
- Cross-roadmap citations: 160 *Needs:* citations of 58 distinct sections of 13 suppliers, read at the heads the section check names (table below). All 68 supplier sections cited anywhere in the README exist, and every lettered clause cited is present. 27 citations of the parent cannot be resolved (R01).
- Automatic checks rerun: dependency check "depcheck: 148 roadmaps, 761 edges, 0 problem(s)", no UPWARD, CYCLE or moved line; section check "0 finding(s)"; two probes show that neither reads Dependencies paragraphs (R01).
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, no message; it declares nothing, so there is no `#check` comparison and no padding probe.
- Overlap check: read SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousArithmeticRealizationPartIV, SimultaneousFeasibilityOfPricesPartIII and SimultaneousFeasibilityOfPricesPartIV; nothing shared. The trip of a play with its readiness (SimultaneousFeasibilityOfPricesPartIII, line 643) and the composition of SimultaneousFeasibilityOfPricesPartIV §5.20 with SimultaneousFeasibilityOfPricesPartII §5.17(e) (SimultaneousFeasibilityOfPricesPartIV, line 596) are handed to this roadmap, the owner. No second copy on main, and no open pull request changes this roadmap or drops an id it cites.
- Filed text: 31 sections compared (the six preamble paragraphs and §§1–25 of board issue 41551); departures: none. Ids of other roadmaps follow the same roadmap to its present numbering (PressureLawsAndTaggedPackets §4 → §2.1, and so on); 3.14(g), 4.18(b), 4.19(d), 4.20(b), 5.24(d) and 5.24(e) are added beside the filed statements, which stay.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealizationPartII §2.5 | yes: "2.5 Piles" | yes | read: (a) piles, rate, height; (b) null pile e = ht = 0 |
| 1.1 | SimultaneousArithmeticRealizationPartII §3.6 | yes: "3.6 Lessons on entropy at a foot" | yes | heading matches the use; clauses (c), (d), (e) present |
| 1.1 | SimultaneousArithmeticRealizationPartII §4.11 | yes: "4.11 The translator" | yes | heading matches the use; clauses (a), (b), (c) present |
| 1.1 | SimultaneousArithmeticRealizationPartII §6.18 | yes: "6.18 Tracks and listening" | yes | heading matches the use; clauses (a), (b) present |
| 1.1 | SimultaneousArithmeticRealizationPartIV §1.1 | yes: "1.1 Covering signals; data processing and the triangle inequality at a clean start" | yes | heading matches the use; clauses (a), (d), (e) present |
| 1.1 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 1.1 | ActivationOfProjectedProducts §4.11 | yes: "4.11 Entropy at a foot" | yes | heading matches the use; clauses (a), (b), (c) present |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.18 | yes: "6.18 Tracks and listening" | yes | heading matches the use; clauses (a), (b) present |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.21 | yes: "6.21 Gears, bands and absorption of graphs" | yes | read: (a) listening fee s^8·vol; (d) graph absorption ≤ vol S + dust, no WAPI |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | yes: "1.1 Grids, shapes, contexts, clocks, tables and catalogs" | yes | heading matches the use |
| 1.3 | ActivationOfProjectedProducts §3.7 | yes: "3.7 Limits, test values, valid tests and feet" | yes | heading matches the use; clauses (d) present |
| 1.3 | ActivationOfProjectedProducts §3.8 | yes: "3.8 The order calculus" | yes | heading matches the use; clauses (a), (d), (e) present |
| 1.3 | ActivationOfProjectedProducts §4.9 | yes: "4.9 Start traces, enlarging and independent parts" | yes | heading matches the use; clauses (d) present |
| 1.3 | ActivationOfProjectedProducts §4.10 | yes: "4.10 Savings and steps" | yes | heading matches the use; clauses (d) present |
| 1.3 | ActivationOfProjectedProducts §4.11 | yes: "4.11 Entropy at a foot" | yes | heading matches the use; clauses (a), (b), (c) present |
| 1.3 | SimultaneousArithmeticRealizationPartII §3.6 | yes: "3.6 Lessons on entropy at a foot" | yes | heading matches the use; clauses (c), (d), (e) present |
| 1.3 | SimultaneousArithmeticRealizationPartII §4.11 | yes: "4.11 The translator" | yes | heading matches the use; clauses (a), (b), (c) present |
| 1.3 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: "1.2 Ramps, doubled shards and the pair register" | yes | read: (b) dbl(r), stretch; (c) vol Pair ≤ G³ |
| 1.3 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.12 | yes: "4.12 Rosters, displays and shares" | yes | heading matches the use; clauses (b) present |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 1.4 | SimultaneousFeasibilityOfPricesPartIII §1.2 | yes: "1.2 Thawing" | yes | read: (b) thawing to the clean start |
| 1.4 | SimultaneousArithmeticRealizationPartII §3.6 | yes: "3.6 Lessons on entropy at a foot" | yes | heading matches the use; clauses (c), (d), (e) present |
| 1.4 | PressureLawsAndTaggedPacketsPartV §1.1 | yes: "1.1 Decks" | yes | heading matches the use |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes: "1.1 Decks" | yes | heading matches the use |
| 1.5 | SimultaneousArithmeticRealizationPartIV §1.1 | yes: "1.1 Covering signals; data processing and the triangle inequality at a clean start" | yes | heading matches the use; clauses (a), (d), (e) present |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: "2.3 Receipts, scores and awards" | yes | read: merit = score − dust^8·ramp; award = sSup, 0 if unbounded; near-winner |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: "2.7 Products of receipts, bills, suppliers, invoices and pads" | yes | heading matches the use; clauses (b), (c), (d) present |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.12 | yes: "4.12 Rosters, displays and shares" | yes | heading matches the use; clauses (b) present |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 1.5 | SimultaneousArithmeticRealizationPartII §3.6 | yes: "3.6 Lessons on entropy at a foot" | yes | heading matches the use; clauses (c), (d), (e) present |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.18 | yes: "6.18 Tracks and listening" | yes | heading matches the use; clauses (a), (b) present |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.21 | yes: "6.21 Gears, bands and absorption of graphs" | yes | read: (a) listening fee s^8·vol; (d) graph absorption ≤ vol S + dust, no WAPI |
| 1.5 | ActivationOfProjectedProducts §4.11 | yes: "4.11 Entropy at a foot" | yes | heading matches the use; clauses (a), (b), (c) present |
| 1.6 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: "1.2 Ramps, doubled shards and the pair register" | yes | read: (b) dbl(r), stretch; (c) vol Pair ≤ G³ |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: "2.3 Receipts, scores and awards" | yes | read: merit = score − dust^8·ramp; award = sSup, 0 if unbounded; near-winner |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: "2.7 Products of receipts, bills, suppliers, invoices and pads" | yes | heading matches the use; clauses (b), (c), (d) present |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.3 | yes: "2.3 Lifts of shards and copies of decks" | yes | heading matches the use; clauses (a) present |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.5 | yes: "2.5 Piles" | yes | read: (a) piles, rate, height; (b) null pile e = ht = 0 |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.1 | yes: "1.1 Decks" | yes | heading matches the use |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.2 | yes: "1.2 Rank, entropy, data processing and the Ruzsa inequality" | yes | heading matches the use |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.11 | yes: "4.11 The translator" | yes | heading matches the use; clauses (a), (b), (c) present |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.12 | yes: "4.12 Full-rate sources; the translator keeps entropy" | yes | read: (b) translator keeps entropy under the activation inequality, vol ≤ H² |
| 1.7 | SimultaneousArithmeticRealizationPartIV §1.1 | yes: "1.1 Covering signals; data processing and the triangle inequality at a clean start" | yes | heading matches the use; clauses (a), (d), (e) present |
| 1.7 | SimultaneousArithmeticRealizationPartIV §2.6 | yes: "2.6 Parts of receipts, compatible pairs, halving and splitting" | yes | heading matches the use |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.12 | yes: "4.12 Rosters, displays and shares" | yes | heading matches the use; clauses (b) present |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 1.7 | ActivationOfProjectedProductsPartII §4.15 | yes: "4.15 The activation inequality" | yes | read: (c) activation inequality of an environment |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.7 | yes: "2.7 Lit and washed letters; costumes" | yes | heading matches the use; clauses (a), (b), (c) present |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.9 | yes: "2.9 Shades" | yes | heading matches the use; clauses (a), (b) present |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: "2.12 Types along stations; minting; seats" | yes | heading matches the use; clauses (c), (d) present |
| 2.8 | SimultaneousArithmeticRealizationPartIII §3.13 | yes: "3.13 Starters and slacks" | yes | heading matches the use; clauses (a), (b), (c) present |
| 2.8 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 2.8 | SimultaneousArithmeticRealizationPartII §2.5 | yes: "2.5 Piles" | yes | read: (a) piles, rate, height; (b) null pile e = ht = 0 |
| 2.8 | SimultaneousArithmeticRealizationPartII §6.18 | yes: "6.18 Tracks and listening" | yes | heading matches the use; clauses (a), (b) present |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes: "2.2 Kits, estates and the theorem" | yes | read: kits and estates (estate under WAPI per 2.3) |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.7 | yes: "2.7 Lit and washed letters; costumes" | yes | heading matches the use; clauses (a), (b), (c) present |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.8 | yes: "2.8 Tags through a projected product" | yes | heading matches the use |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.9 | yes: "2.9 Shades" | yes | heading matches the use; clauses (a), (b) present |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.11 | yes: "2.11 The dye theorem" | yes | heading matches the use; clauses (b), (c) present |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: "2.12 Types along stations; minting; seats" | yes | heading matches the use; clauses (c), (d) present |
| 2.9 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 2.9 | ActivationOfProjectedProductsPartII §4.16 | yes: "4.16 From typed inputs to fresh pads and projected outputs" | yes | heading matches the use; clauses (d) present |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "3.7 Witt prisms" | yes | heading matches the use |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes: "2.2 Kits, estates and the theorem" | yes | read: kits and estates (estate under WAPI per 2.3) |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.7 | yes: "2.7 Lit and washed letters; costumes" | yes | heading matches the use; clauses (a), (b), (c) present |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.9 | yes: "2.9 Shades" | yes | heading matches the use; clauses (a), (b) present |
| 2.10 | SimultaneousArithmeticRealizationPartIII §3.13 | yes: "3.13 Starters and slacks" | yes | heading matches the use; clauses (a), (b), (c) present |
| 2.10 | SimultaneousArithmeticRealizationPartIV §3.9 | yes: "3.9 Entries of an item and their competition" | yes | read: (c) top ⇒ b+ε^16 ≤ 1; (e) protection with ht(x_q) ≤ ht(x_p), b_q ≤ b_p+ε^16 |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.14 | yes: "5.14 The table operator" | yes | read: (c) depth shift at fee |d − e|·leak, leak ≤ s^5 |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.16 | yes: "5.16 Sums, lanes, slots and missing paths" | yes | heading matches the use; clauses (b) present |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.21 | yes: "6.21 Gears, bands and absorption of graphs" | yes | read: (a) listening fee s^8·vol; (d) graph absorption ≤ vol S + dust, no WAPI |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.22 | yes: "6.22 Reports and quiet responses" | yes | heading matches the use; clauses (a), (b) present |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.8 | yes: "2.8 Tags through a projected product" | yes | heading matches the use |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: "2.12 Types along stations; minting; seats" | yes | heading matches the use; clauses (c), (d) present |
| 2.12 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: "2.12 Types along stations; minting; seats" | yes | heading matches the use; clauses (c), (d) present |
| 2.12 | SimultaneousArithmeticRealizationPartIII §3.13 | yes: "3.13 Starters and slacks" | yes | heading matches the use; clauses (a), (b), (c) present |
| 2.12 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: "1.2 Ramps, doubled shards and the pair register" | yes | read: (b) dbl(r), stretch; (c) vol Pair ≤ G³ |
| 2.12 | SimultaneousArithmeticRealizationPartIV §3.9 | yes: "3.9 Entries of an item and their competition" | yes | read: (c) top ⇒ b+ε^16 ≤ 1; (e) protection with ht(x_q) ≤ ht(x_p), b_q ≤ b_p+ε^16 |
| 2.12 | SimultaneousArithmeticRealizationPartII §2.5 | yes: "2.5 Piles" | yes | read: (a) piles, rate, height; (b) null pile e = ht = 0 |
| 2.12 | SimultaneousArithmeticRealizationPartII §4.11 | yes: "4.11 The translator" | yes | heading matches the use; clauses (a), (b), (c) present |
| 3.13 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: "1.2 Ramps, doubled shards and the pair register" | yes | read: (b) dbl(r), stretch; (c) vol Pair ≤ G³ |
| 3.13 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: "2.7 Products of receipts, bills, suppliers, invoices and pads" | yes | heading matches the use; clauses (b), (c), (d) present |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.9 | yes: "3.9 Entries of an item and their competition" | yes | read: (c) top ⇒ b+ε^16 ≤ 1; (e) protection with ht(x_q) ≤ ht(x_p), b_q ≤ b_p+ε^16 |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.10 | yes: "3.10 Scopes, social theaters and the ledger" | yes | heading matches the use; clauses (d), (e) present |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.11 | yes: "3.11 Mask supplies and plays" | yes | read: (a) scope M_I; (c), (d) under WAPI and Rolling |
| 3.13 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 3.13 | SimultaneousArithmeticRealizationPartII §2.5 | yes: "2.5 Piles" | yes | read: (a) piles, rate, height; (b) null pile e = ht = 0 |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.10 | yes: "3.10 Scopes, social theaters and the ledger" | yes | heading matches the use; clauses (d), (e) present |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.11 | yes: "3.11 Mask supplies and plays" | yes | read: (a) scope M_I; (c), (d) under WAPI and Rolling |
| 3.14 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 3.14 | SimultaneousArithmeticRealizationPartII §2.5 | yes: "2.5 Piles" | yes | read: (a) piles, rate, height; (b) null pile e = ht = 0 |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.18 | yes: "6.18 Tracks and listening" | yes | heading matches the use; clauses (a), (b) present |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.21 | yes: "6.21 Gears, bands and absorption of graphs" | yes | read: (a) listening fee s^8·vol; (d) graph absorption ≤ vol S + dust, no WAPI |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes: "2.2 Kits, estates and the theorem" | yes | read: kits and estates (estate under WAPI per 2.3) |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes: "2.3 The four classes for the setup of a kit with an estate" | yes | read: (a) under WAPI a kit with an estate has traffic |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes: "2.1 The world rules" | yes | read: the world rules |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "3.7 Witt prisms" | yes | heading matches the use |
| 3.15 | SimultaneousArithmeticRealizationPartIV §3.11 | yes: "3.11 Mask supplies and plays" | yes | read: (a) scope M_I; (c), (d) under WAPI and Rolling |
| 3.15 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 3.15 | SimultaneousArithmeticRealizationPartIII §3.16 | yes: "3.16 Pools and the initial stock" | yes | read: (b) under WAPI, PrismAPI a house gives initial supplies |
| 3.15 | PressureLawsAndTaggedPackets §2.1 | yes: "2.1 The world rules" | yes | read: the world rules |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "3.7 Witt prisms" | yes | heading matches the use |
| 3.16 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: "2.3 Receipts, scores and awards" | yes | read: merit = score − dust^8·ramp; award = sSup, 0 if unbounded; near-winner |
| 3.16 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 3.16 | SimultaneousFeasibilityOfPrices §1.6 | yes: "1.6 Rolls, coupons and palettes" | yes | heading matches the use |
| 3.16 | SimultaneousFeasibilityOfPrices §1.7 | yes: "1.7 The inventory contract" | yes | read: (c) Prices asks p in convexHull(E(m)); (h) tickets, contract |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §2.5 | yes: "2.5 Expeditions" | yes | read: expeditions (machine, places, shared root, leak, raw, issues) |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.10 | yes: "4.10 Wire coefficients and tuned signals" | yes | heading matches the use; clauses (b) present |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.13 | yes: "4.13 The translation machine" | yes | heading matches the use; clauses (a), (b), (c) present |
| 4.17 | SimultaneousArithmeticRealizationPartII §5.14 | yes: "5.14 The table operator" | yes | read: (c) depth shift at fee |d − e|·leak, leak ≤ s^5 |
| 4.17 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 4.17 | ActivationOfProjectedProducts §3.8 | yes: "3.8 The order calculus" | yes | heading matches the use; clauses (a), (d), (e) present |
| 4.17 | ActivationOfProjectedProducts §5.12 | yes: "5.12 Permutations of roots; codes, seats and batches" | yes | heading matches the use; clauses (d) present |
| 4.18 | SimultaneousArithmeticRealizationPartII §3.6 | yes: "3.6 Lessons on entropy at a foot" | yes | heading matches the use; clauses (c), (d), (e) present |
| 4.18 | SimultaneousArithmeticRealizationPartII §6.21 | yes: "6.21 Gears, bands and absorption of graphs" | yes | read: (a) listening fee s^8·vol; (d) graph absorption ≤ vol S + dust, no WAPI |
| 4.18 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | yes: "2.1 The world rules" | yes | read: the world rules |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "3.7 Witt prisms" | yes | heading matches the use |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §2.5 | yes: "2.5 Expeditions" | yes | read: expeditions (machine, places, shared root, leak, raw, issues) |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: "2.3 Receipts, scores and awards" | yes | read: merit = score − dust^8·ramp; award = sSup, 0 if unbounded; near-winner |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: "2.7 Products of receipts, bills, suppliers, invoices and pads" | yes | heading matches the use; clauses (b), (c), (d) present |
| 4.19 | SimultaneousArithmeticRealizationPartIV §3.10 | yes: "3.10 Scopes, social theaters and the ledger" | yes | heading matches the use; clauses (d), (e) present |
| 4.19 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 4.19 | SimultaneousArithmeticRealizationPartII §3.6 | yes: "3.6 Lessons on entropy at a foot" | yes | heading matches the use; clauses (c), (d), (e) present |
| 4.19 | SimultaneousFeasibilityOfPrices §1.6 | yes: "1.6 Rolls, coupons and palettes" | yes | heading matches the use |
| 4.19 | PressureLawsAndTaggedPackets §2.1 | yes: "2.1 The world rules" | yes | read: the world rules |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "3.7 Witt prisms" | yes | heading matches the use |
| 4.20 | SimultaneousFeasibilityOfPricesPartIII §2.6 | yes: "2.6 Readiness: the sixteen hypotheses" | yes | heading matches the use |
| 4.20 | SimultaneousArithmeticRealizationPartII §4.13 | yes: "4.13 The translation machine" | yes | heading matches the use; clauses (a), (b), (c) present |
| 4.20 | SimultaneousArithmeticRealizationPartII §5.14 | yes: "5.14 The table operator" | yes | read: (c) depth shift at fee |d − e|·leak, leak ≤ s^5 |
| 4.20 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: "4.13 Players, matched tracks, runs, screens and pages" | yes | read: (g) Rolling iff traffic |
| 4.20 | ActivationOfProjectedProductsPartII §4.15 | yes: "4.15 The activation inequality" | yes | read: (c) activation inequality of an environment |
| 4.20 | PressureLawsAndTaggedPackets §2.1 | yes: "2.1 The world rules" | yes | read: the world rules |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "3.7 Witt prisms" | yes | heading matches the use |
| 5.21 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes: "2.7 Reads and quotes" | yes | heading matches the use |
| 5.21 | ActivationOfProjectedProducts §4.9 | yes: "4.9 Start traces, enlarging and independent parts" | yes | heading matches the use; clauses (d) present |
| 5.21 | ActivationOfProjectedProducts §5.13 | yes: "5.13 Rosters and their prices" | yes | heading matches the use; clauses (a), (c) present |
| 5.22 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes: "2.7 Reads and quotes" | yes | heading matches the use |
| 5.22 | SimultaneousArithmeticRealizationPartII §3.6 | yes: "3.6 Lessons on entropy at a foot" | yes | heading matches the use; clauses (c), (d), (e) present |
| 5.22 | SimultaneousFeasibilityOfPrices §1.7 | yes: "1.7 The inventory contract" | yes | read: (c) Prices asks p in convexHull(E(m)); (h) tickets, contract |
| 5.22 | ActivationOfProjectedProducts §4.11 | yes: "4.11 Entropy at a foot" | yes | heading matches the use; clauses (a), (b), (c) present |
| 5.22 | ActivationOfProjectedProducts §5.13 | yes: "5.13 Rosters and their prices" | yes | heading matches the use; clauses (a), (c) present |
| 5.23 | SimultaneousArithmeticRealizationPartII §5.17 | yes: "5.17 The festival" | yes | heading matches the use; clauses (b) present |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.21 | yes: "6.21 Gears, bands and absorption of graphs" | yes | read: (a) listening fee s^8·vol; (d) graph absorption ≤ vol S + dust, no WAPI |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.22 | yes: "6.22 Reports and quiet responses" | yes | heading matches the use; clauses (a), (b) present |
| 5.23 | ActivationOfProjectedProductsPartII §4.15 | yes: "4.15 The activation inequality" | yes | read: (c) activation inequality of an environment |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes: "2.1 The world rules" | yes | read: the world rules |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "3.7 Witt prisms" | yes | heading matches the use |
| 5.24 | SimultaneousFeasibilityOfPrices §1.7 | yes: "1.7 The inventory contract" | yes | read: (c) Prices asks p in convexHull(E(m)); (h) tickets, contract |
| 5.24 | SimultaneousFeasibilityOfPrices §3.12 | yes: "3.12 Production, execution, the wallet laws and wallet banks" | yes | heading matches the use; clauses (e) present |
| 5.24 | SimultaneousFeasibilityOfPrices §3.13 | yes: "3.13 The inventory theorem and simultaneous feasibility" | yes | heading matches the use |
| 5.24 | SimultaneousFeasibilityOfPricesPartII §5.17 | yes: "5.17 Redemption, the contradiction and the inventory theorem" | yes | read: (e) every wallet bank for (P, E) gives the contract |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.6 | yes: "2.6 Readiness: the sixteen hypotheses" | yes | heading matches the use |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes: "2.7 Reads and quotes" | yes | heading matches the use |
| 5.24 | SimultaneousFeasibilityOfPricesPartIV §5.20 | yes: "5.20 The wallet bank of a ready expedition" | yes | read: wallet bank for the extra laws of every ready expedition, closed term, no instance |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes: "2.1 The world rules" | yes | read: the world rules |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: "3.7 Witt prisms" | yes | heading matches the use |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes: "3.8 The prism statement holds" | yes | read: PrismAPI holds |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes: "4.9 Branch kernels, the tag rule and WAPI" | yes | read: (d) WAPI holds |

Source independence: 18 passages compared side by side with 15 sources (two manuscripts, 13 library files), and the whole README scanned against them for shared runs of six words or more; longest shared run outside titles and paths is six words, a theorem statement ("satisfy the hypotheses of Theorem 9.9"); largest share OAI26lib, 34 of 59 locators; contents compared with OAI26lib and OAI26TSF: the layer order is forced by the Needs lines (3.14 needs 1.6, 1.7 and 2.12; 4.18–4.20 need 3.13 and 3.14; 5.21 needs 3.16 and 4.17; 5.24 needs 4.20 and 5.21–5.23), and Section 9.5 of OAI26TSF, organised by tiers, is not followed: independent.

Research link: 5.24(c) is the formal-library form of Theorem 9.27 of OAI26TSF (OpenAI, 2026), a step of its proof that Tate–Shafarevich groups are finite; OAI26BSD (OpenAI, 2026) cites it in Proposition 3.43. Both are unrefereed. This rests on the README's Summary and Comparison and on the sources, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance and fit: the headlines and notions are carried by openai/math at 25d68c0 (Gate/Curtain.lean audience, Gate/Audience.lean fullAudience, Hinge, Tag, Trip). Field: mathematics (number theory). Author match with CBirkbeck: none.

## Not verifiable

- The 27 citations of SimultaneousArithmeticRealization, and every sentence on what its sections state (dial inequalities, scripts, houses, casts, Quality, Meets, Direct, Voice, Audience): there is no roadmap text to open. I compared them only with how the library at 25d68c0 uses these notions in the files read.

## Source issues

- none

## For the human reviewers

- R01 re-raises a finding that the package repair called not actionable. Parts II–IV of this family carry the same finding deferred. Whether this pull request is held until SimultaneousArithmeticRealization has an open pull request is the board's decision.
