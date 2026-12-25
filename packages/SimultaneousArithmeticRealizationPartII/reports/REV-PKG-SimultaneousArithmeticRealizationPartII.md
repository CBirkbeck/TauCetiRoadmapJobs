<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44996#issuecomment-8050885226 -->
Review (claude) of f8e5f78

Verdict: needs_changes

**Source independence:** 11 passages compared with 2 sources, none shared; largest share OAI26lib, a locator line in each of the 23 sections against 11 with a manuscript counterpart; contents compared with OAI26lib (its folder tree): independent.

**Research link:** the translator, the table operator and their crossings are steps of the simultaneous arithmetic realization (OpenAI 2026, Theorem 9.27) and of the simultaneous representation (Theorem 14.4), which that preprint uses for the finiteness of Tate–Shafarevich groups; this rests on the README's Summary and on OAI26TSF, read at those theorems.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26TSF and OAI26lib (openai/math, 2026, unrefereed), which carry all four headlines; the field is mathematics (number theory); the sources' author is not the pull request's author; the lowest rung rests on roadmaps not yet in the library.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII are written so that no check reads them, and nothing orders this roadmap after those three

   Every layer from 2 on rests on these three roadmaps (theaters, sites and hops; traces and the entropy at a foot; studios, beams and the activation inequality). None of them is on main, none is an open roadmap pull request, and none is in the merge order: ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII are designs submitted on the board and not accepted, and the design of SimultaneousArithmeticRealization is a draft whose board submission is closed. On the nineteen needs lines from 2.3 to 6.22 and in the Dependencies of Layers 2 to 6 their sections are cited as a name and a bare number ("SimultaneousArithmeticRealization 2.8; SimultaneousArithmeticRealization 2.9", line 174), where every other supplier has `§`. A reader of the clean check outputs concludes that the supply is resolved and ordered; it is neither.

   How I know. The section check on the README reports no problem and lists only the five PressureLaws and SimultaneousFeasibility roadmaps it resolved. On a copy in which the sign is restored before each of these ids and nothing else is changed, it reports 105 lines "no roadmap has that name": 36 for SimultaneousArithmeticRealization, 23 for ActivationOfProjectedProducts, 43 for ActivationOfProjectedProductsPartII (102 together) and 3 for SimultaneousFeasibilityOfPricesPartIII (see C01). The dependency check gives the same count, 124 roadmaps and 567 edges, on both copies: it places this roadmap after SimultaneousFeasibilityOfPricesPartII in either form and reads no edge to the three. The house style asks for the roadmap's name and a sign on these lines precisely because the tools drop an id without one.

   What I could establish by hand: every cited section exists, with the subject the Conventions give it, in the three drafts as they stand today (the table under "Supplier order" below), and the clauses I opened state what is used. So this is a matter of the state of the suppliers, not of wrong ids. But the drafts are not accepted texts and their ids can still move.

   The smallest change is to write these citations in the signed form of every other supplier (`SimultaneousArithmeticRealization §§2.8 and 2.9`), so that the checks show the open supply instead of hiding it. That form fails the section check until the three roadmaps have accepted texts placed before this one in the merge order; the package cannot pass both before then, and I agree with its author that restating three roadmaps here is no repair (it would plan again what their own filed texts plan). The decision that remains, to hold this package until the three designs are accepted, is the maintainers' (last section).

**Summary.** Changes are needed, for one reason that is not about the mathematics: 102 citations of three supplier roadmaps that have no accepted text and no place in the merge order are written without the section sign, so that neither the section check nor the dependency check reads them. The statements themselves hold up: every sampled section agrees with the library declaration named for it and with the supplier drafts I could read, the constants recompute, the filed text is carried without departure, and `Suggested.lean` elaborates with no message. There are one finding (P2), three small corrections and no format note.

## C01 — The three citations of SimultaneousFeasibilityOfPricesPartIII lack the sign as well

The needs lines of 3.6, 3.7 and 4.13 cite "SimultaneousFeasibilityOfPricesPartIII 1.3" and "2.4" in the same bare form. This supplier has an accepted design and stands before this roadmap in the merge order, and its sections 1.3 (trampolines and the bounce, with the error ℓ + 3ε) and 2.4 (machines, Works with clauses (1) to (11), Forward, Active) state what is used; the order is right. Restore the sign with the others.

## C02 — The closing remark of 4.13 says the supplier proves the reverse estimate only for machines of ready expeditions; it now states it for every working machine, with the remark's own constant

The remark (line 497) derives 2·vol(a)/N + 6·s^8·vol a from the trampoline and adds that "the reverse estimate itself, for the machines of ready expeditions and at its own fee, is that roadmap's theorem". SimultaneousFeasibilityOfPricesPartIII §4.13(f), in its accepted design and in its package, is the reverse estimate for every working machine with Forward(α, φ) and Active(α, ψ), at cost ψ + 6φ. With 4.13(a) and (d) here (φ = s^8·vol a, ψ = 2·vol(a)/N) it gives the remark's number directly: 2·vol(a)/N + 6·s^8·vol a. The remark's arithmetic is right; its account of what the supplier states is out of date. Cite §4.13(f) there.

## C03 — Four names are attributed to SimultaneousArithmeticRealization that its draft does not use

In 3.9 (line 366) "the wires W(a), the sites air(ξ), the maps see_a … and … core" are said to be "those of SimultaneousArithmeticRealization §§2.10 and 2.11". The draft of that roadmap has the objects but not the names: its 2.10(c) speaks of the wires of a shape, the site of a wire and the additive identification of a label with a map on wires, and its 2.11 of the trimmed site of a wire; "air", "see_a" and "core(ξ)" occur nowhere in it, and it uses "core" for the core of a cell. The filed text gives the glosses in one line (W(a) = RowLabel(r) × slots(a); air(ξ) = site(row ξ, cell ξ); see_a : Label(a) ≅ (W(a) → R); core(ξ) = trimSite(row ξ, cell ξ)). Carry that line into 3.9 or the Notation, so that 4.10, 6.19 and 6.20 can be read without a text that does not have these words.

## Verified sound

**Elaboration.** `lake env lean` on `packages/SimultaneousArithmeticRealizationPartII/Suggested.lean`, from the content checkout: exit status 0, no message. The file declares nothing (one import, `Mathlib.Basic.Real.Basic`, which exists at the pin; no `set_option`, no `sorry`), so there is no signature to compare and no theorem for the one-tactic probe.

**Headline theorems** (from the Summary): the translation machine (4.11(c), 4.12(b), 4.13), the festival (5.17(b)), crossings and absorption (6.21(c), (d)), quiet responses (6.22). None is statable at the pins: neither pinned library has a flow, deck, trace, studio or theater (a search of both for structures of those names finds none), and the module docstring names each headline and the carriers it lacks. No stand-in is stated. Nothing is padding.

**Adversarial table** (values computed in this round; the sampled sections, the headlines and the passages the package changed). The scales are used through (F1)–(F5) only; note that no dial has s = 10^(−6) (H ≥ 10^6 and H^10000 ≤ 1/s force s ≤ 10^(−60000)), so the inequalities are evaluated as inequalities in s.

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| 1.2(c), (d) | I = ∅; #I = 2, ent(x) = log 2 | empty sum, ent 0 = 0·ent(x); block 2·log 2 ≈ 1.386 against diagonal push log 2 ≈ 0.693 | holds; block and diagonal separated |
| 2.3(b) | fibers of sizes 2 then 3 | E = n·#(s × rows)·W: 3·(2·E(r)) = 6·E(r); Z likewise | holds |
| 2.4(b) | I a point; I = ∅ | ht(⊗x) ≤ ht(d_x); ht ≤ 0 and ≥ 0, so 0 | holds |
| 2.5(c) | copy along a lift of size m | ht(⊗x)/Z(s) ≤ m·ht(d_x)/(m·Z(r)) = ht(x); e: m·ent/(m·E(r)) | holds |
| 2.24 | #α = 1; #α = 2 | e = log 1 = 0, ht 0; e = log 2, ht 0 | holds (fresh_desk has no traffic hypothesis) |
| 3.7(b), 3.7(c) | b = q = 1/2; b = q = 0.6; η = 2b | (1 + 1)·(1/2) = 1; 2.2·0.4 = 0.88 < 1; 3η·xCap = 6b·xCap | Safe holds exactly up to b = 1/2; constant right |
| 3.8(b) | a = π/2, b = 2π | (b − a)·2k = 3πk; val = (1 − 3πk)(1 − ℓ)·xCap ≥ (1 − ℓ − s²)·xCap | holds |
| 3.9(a) | coordinatewise | (1 − s^5)·span/2 + s^5·span/10 + s^5·span/10 = (1 − 0.6·s^5)·span/2 < span/2 | interior |
| 3.9(b), load | vol a ≤ H², width ≥ 1 | hits·2μ(a) ≤ 2s^(−8)·H²·ε·mass(fuelSite) ≤ s^10·mass(fuelSite)/ε², i.e. 2H²ε³ ≤ s^18, true as ε ≤ s^(10^6) | holds; warm at (s², v) since [(1 − s^10)v, (1 + s^10)v] ⊆ [v/2, 2v] |
| 3.9(c) | D × rows as repeats | #(D × rows)·hits ≤ s^(−1)·s^(−1)·s^(−8) = s^(−10), the bound Ready for tables asks | holds |
| 3.9(d) | divide by #Bis | (2k + 2/δ)·H·H·δ = 2kH²δ + 2H² ≤ s^(−3)/2 ≤ #Bis·s/2; s²·G² ≤ s^(2 − 2/10^4) ≤ s/2 | V ≤ ρ + L·V + s |
| 3.9(e) | R = I = point; R = r, I = Bis | k·log 2·Σ_ξ mass·n/Z(r) = E(r)·vol a/E(r) = vol a; #Bis·vol S(r) | holds |
| 4.10(a) | e = id; a swap of two slots of different colours | cf_id(z, x) = [z = x]; the swap does not commute with the indicator of one colour | holds; the swap is not in Hom |
| 4.11(c) | d = 1, b = −1, q = (1 + s^10)v | right − left = −q + 2s^8(1 − q) − s^10 > 0 since q ≤ 2ε² ≤ s^8/2 | holds |
| 4.11(c), fee | pass_fee | (\|d\| + \|b\|)·(s^8·vol a), motor read at v⁻¹·b | as stated |
| 4.12(b) | Hop(a), b = 2v, ℓ = s² | (xCap − val) + 12v·xCap ≤ (2s² + 12ε²)·vol a ≤ 14s²·vol a ≤ vol(a)/N, as 14 ≤ s^(−1.9999) and N ≤ s^(−1/10^4) | vol(a)/N, twice with the row-0 tail |
| 4.13(b)–(d) | vol a ≤ H; vol a = 0 | s^8·H ≤ 1/H; 2/N ≤ 1/G^64; fees 0 against dust > 0 | (b), (c) follow from (d) |
| 4.13, closing remark | φ = s^8·vol a, ψ = 2·vol(a)/N | ψ + 6φ = ℓ + 3ε with ε = 2φ | arithmetic right; see C02 |
| 5.14(c) | q ∈ {0, 2δ}, c = d − 2δ·\|d − e\| | c ≤ d − q(d − e) at both ends; fee 2δ·\|d − e\|·vol S ≤ \|d − e\|·H·δ as 2G² ≤ H | holds |
| 5.15(b) | V₁ = V₂, w₁ = w₂ = c = 1 | 2·beam against beam | interior-disjointness needed and stated |
| 5.16 | 𝒯′ = −𝒯; σ = identity | O_0 f = 0; post(id, 𝒯) = 𝒯 | consistent |
| 5.17(b) | L = 1, ρ = 0; L = 0, ρ = 0 | V ≤ V + s; V ≤ s | hypotheses are those of the library's festival, conclusion `vol ≤ rank + (L·vol + s)` |
| 6.19(b), (c) | J = core, K = air | H(ear) ≤ cap(air) − cap(core) ≤ s³·cap(air); three terms s³·vol a plus d + e | 3s³·vol a + d + e |
| 6.20(a) | slopes at the tag H | fuel ≥ 2/(ε·s^100) − s^100/(2ε) ≥ 1/ε; cell ≤ 2d ≤ 2s^(−1/10^5) | disjoint |
| 6.21(c) | losses 2s^5 + 2s^5 | 3s³·G² + 4s^5 ≤ s², i.e. 3s·G² + 4s³ ≤ 1 with G² ≤ s^(−2/10^4) | holds |
| 6.21(d) | 𝒯 = 0; general | (x − go y, 0): H ≤ vol S; vol S + s^5 + s² ≤ vol S + 1/H | holds |
| 6.22(a) | the four listenings | s^5 + s^5 + 2s^5 + 2s^5 = 6s^5 | as stated |
| Summary against the layers | each headline | hypotheses of 4.12(b), 5.17(b), 6.21(c)–(d), 6.22(b) | same hypotheses; Square is asked of the two composites only |

**Sources: the seeded sample.** OAI26lib: for each of the fifteen sampled sections every declaration on its locator line is in the file named (78 names in 24 files, checked by name). I read in full Gate/Move/Thrust.lean, Free.lean and Machine.lean and Gate/Wave/Festival.lean, and compared statement with declaration: strokes, thrust, stroke_eq and pass_fee with 4.11(c); loop, loop_high, loop_fee and pass_high with 4.12(b) (hypotheses a.vol ≤ H², tuned, good, live, root not in the trace; the constants a.vol/N and 2·(a.vol/N)); machine, works, forward and active with 4.13; fan, fan_output and festival with 5.17. They agree, hypotheses and constants included. For the other sampled sections I rely on the name check, on my own computations above and on the comparison of the earlier design round, whose table carries computed values; the package changed no statement of the design (I compared the two texts: the differences are the Summary, the form of the citations, the closing remark of 4.13 and a few sentences of commentary). OAI26TSF: every manuscript locator of the README resolves at the printed page given (page positions equal printed pages; read on pp. 169, 220, 262, 391, 395): Definitions 8.5 and 8.6 (p. 169), Section 8.7 (p. 219), Definitions 8.55, 8.56 and Section 8.7.2 (p. 220), Definition 8.61, Assumption 8.62, Lemma 8.63 (p. 222), Theorem 8.64 and Section 8.7.4 (p. 223), Section 8.7.5 (p. 224), Theorem 9.27 (p. 260), Definitions 9.29, 9.30 and Section 9.5 (p. 262), the three passages on pp. 265–266, Theorem 14.4 (p. 391), Sections 14.3.1 (p. 392), 14.3.2 (p. 394), 14.3.4 (p. 395). The comparison items I read against the text (two hops and v = ε^(3/2) in Definition 8.56; e^22 bits in Definition 9.29; the lower bound (1 − e^(−10L))·Σ k·ω·log 2 of Lemma 8.63; all shards together in Section 14.3.4) describe it correctly.

**Duplication.** Mathlib at the pin: `Equiv.prodAssoc` and `Equiv.piSplitAt` (with `DecidableEq`) in `Mathlib/Logic/Equiv/Prod.lean`; `Nat.le_ceil` and `Nat.ceil_lt_add_one` (with 0 ≤ a) in `Mathlib/Algebra/Order/Floor/Semiring.lean`. A search of main and the open roadmaps for the entropy preorder, joint packets, lifts of shards, the looped translator, the table operator, quiet lyrics and the fresh reel finds no other statement of them (the one hit for "fresh reel", in PressureLawsAndTaggedPacketsPartIV, is a step of a route; "tuned signals" in PressureLawsAndTaggedPacketsPartV §3.6 are another object). Section 2.24 is this roadmap's one planned addition: it stands in a section of its own, says that it belongs in PressureLawsAndTaggedPacketsPartIV Layer 2 (a layer that roadmap has, and it is still a pull request), and `additions.json` records it so. ActivationOfProjectedProductsPartII's draft 1.18 (fresh sector stations for all costs) is a different statement.

Overlap check: read ActivationOfProjectedProductsPartV (3.14), PressureLawsAndTaggedPacketsPartIV (2.2, 2.3, 5.11), PressureLawsAndTaggedPacketsPartV (1.1, 1.2), and the scopes of PressureLawsAndTaggedPacketsPartXI and PressureLawsAndTaggedPacketsPartXII; nothing shared (decks, rank and ent are PressureLawsAndTaggedPacketsPartV's and cited; the activation inequality is stated by ActivationOfProjectedProductsPartII and proved in ActivationOfProjectedProductsPartV; no roadmap on main is close). No open pull request drops an id this README cites or changes this roadmap, and main has no roadmap of this name.

**Supplier order.** Dependency check on the README:

    depcheck: 124 roadmaps, 567 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. Section check on the README: citations of roadmaps not on main were read at the open heads of PressureLawsAndTaggedPackets and its Parts II, IV and V and of SimultaneousFeasibilityOfPricesPartII; 0 findings, no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. Both outputs are clean only because of the form R01 describes.

Every citation of a needs line, resolved now. "Draft" means a board design that is not accepted: for SimultaneousArithmeticRealization the latest design draft (its submission is closed), for ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII the heads of their open design submissions.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9 and 2.3 | yes, open head | yes | Dom, rebates, flow laws, Carries, liquid; Grading with its fresh (first bullet), ticket, merge, image, kernel clauses and the block |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head | yes | clause (a): flow laws for every kit, Grading from traffic, traffic from an estate under WAPI |
| 1.1 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes, open head | yes | decks; rank, ent, FullAt, Full, data processing, entropy of sums |
| 1.2 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes, open head | yes | |
| 1.2 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes, open head | yes | |
| 2.3 | SimultaneousArithmeticRealization 2.8, 2.9 | draft only | yes | shards, rows, g(r), adjust; E(r) = n·#(r × rows)·W, Z(r) = n·E(r); R01 |
| 2.3 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, open head | yes | shapes, Hom, labels, vol |
| 2.3 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | |
| 2.4 | PressureLawsAndTaggedPackets §§1.7, 1.8, 1.9 and 2.3 | yes, open head | yes | |
| 2.4 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3 | yes, open head | yes | kits, reels, flights, traffic with Inlet |
| 2.4 | ActivationOfProjectedProducts 5.12 | draft only | yes | (c): isomorphic reels; R01 |
| 2.4 | ActivationOfProjectedProductsPartII 1.1, 1.2 | draft only | yes | solo prices; the rig of a context; R01 |
| 2.24 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, open head | yes | the laws pair and free |
| 2.24 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head | yes | |
| 2.5 | PressureLawsAndTaggedPackets §1.8; PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3; PressureLawsAndTaggedPacketsPartV §1.1 | yes, open heads | yes | |
| 2.5 | ActivationOfProjectedProductsPartII 1.2 | draft only | yes | constants have every type; R01 |
| 2.5 | SimultaneousArithmeticRealization 2.8, 2.9, 3.12, 3.13 | draft only | yes | 3.12(b): packets with rate e/E(r) and height ht/Z(r); 3.13(b): tone; R01 |
| 3.6 | ActivationOfProjectedProducts 1.1, 1.2, 3.7, 3.8, 4.9, 4.11, 5.12, 5.13 | draft only | yes | 3.8(c)–(e), 4.11(a)–(d), 5.12(c)–(d) read; R01 |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII 1.3 | yes, accepted design | yes | the bounce of (f, x, y, m, b, err); C01 |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes, open head | yes | |
| 3.7 | ActivationOfProjectedProducts 3.8, 4.11, 5.13 | draft only | yes | R01 |
| 3.7 | ActivationOfProjectedProductsPartII 2.6, 4.15, 4.16 | draft only | yes | 4.15(a)–(c): xCap, yCap, Ready, the inequality with factor 2k + 1/a; 4.16(c), (e); R01 |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII 1.3 | yes, accepted design | yes | (b): err = ℓ + 3ε; C01 |
| 3.8 | ActivationOfProjectedProductsPartII 2.6, 4.14, 4.15, 4.16 | draft only | yes | R01 |
| 3.8 | SimultaneousArithmeticRealization 1.1, 2.7, 2.8 | draft only | yes | 2.7: the dial, with the facts (F1), (F2), (F5); R01 |
| 3.9 | ActivationOfProjectedProductsPartII 4.14, 4.15 | draft only | yes | scalar certificates; R01 |
| 3.9 | SimultaneousArithmeticRealization 1.2, 1.6, 2.8, 2.9, 2.10, 2.11 | draft only | yes | 1.2(e): Ready with #D·N ≤ s^(−10); 2.10(c), (d); 2.11(a), (d), (f); names of C03; R01 |
| 4.10 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, open head | yes | (a): Hom is linear over the colour functions |
| 4.10 | ActivationOfProjectedProducts 3.8 | draft only | yes | R01 |
| 4.10 | ActivationOfProjectedProductsPartII 2.6, 2.8, 4.16 | draft only | yes | 2.6(b) closure of typed signals; 4.16(a) cheap; R01 |
| 4.10 | SimultaneousArithmeticRealization 2.8, 2.9, 2.10 | draft only | yes | R01 |
| 4.11 | ActivationOfProjectedProducts 3.8 | draft only | yes | R01 |
| 4.11 | ActivationOfProjectedProductsPartII 2.9, 3.13, 4.16 | draft only | yes | 4.16(c) multiplier pads, (d) beams held at c; 3.13(d); R01 |
| 4.12 | ActivationOfProjectedProducts 4.11, 5.12, 5.13 | draft only | yes | R01 |
| 4.12 | ActivationOfProjectedProductsPartII 1.2, 2.6, 4.15, 4.16 | draft only | yes | 4.16(c): fresh sector stations open at mass(K)·log #A·D/Z, for every kit; R01 |
| 4.12 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, open head | yes | the definition of the fresh sector station; its rate and height for a kit without estate come from the row above |
| 4.12 | SimultaneousArithmeticRealization 2.10, 2.11 | draft only | yes | 2.10(d): one row has capacity at most vol(a)/N; R01 |
| 4.13 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, open head | yes | dust = 1/H, fee(v) = dust + v/G^64 |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII 2.4 | yes, accepted design | yes | Works (1)–(11), Forward at fee (\|t\| + \|b\|)·c, Active; C01 |
| 4.13 | ActivationOfProjectedProductsPartII 2.9 | draft only | yes | R01 |
| 5.14 | ActivationOfProjectedProductsPartII 2.6, 2.9, 3.13, 4.16 | draft only | yes | R01 |
| 5.14 | SimultaneousArithmeticRealization 1.2, 1.6, 2.8, 2.11 | draft only | yes | 1.2(a) tables; 1.6(g) shares of a table term; R01 |
| 5.15 | ActivationOfProjectedProductsPartII 2.6, 3.12, 3.13, 4.16 | draft only | yes | 3.13(c): the crossing for an apart family, asked on interior points, which the triples of 5.15 cover; R01 |
| 5.16 | ActivationOfProjectedProductsPartII 3.13, 4.16 | draft only | yes | 3.13(b): transparency when no equilibrium; R01 |
| 5.16 | SimultaneousArithmeticRealization 1.2, 1.4, 2.11, 3.14 | draft only | yes | 1.2(b) Missing; 1.4(d) bricks miss good cells; 3.14(a) slotMul, laneMul; R01 |
| 5.17 | ActivationOfProjectedProducts 4.11, 5.12 | draft only | yes | 5.12(d): a batch with roots off a finite set; R01 |
| 5.17 | ActivationOfProjectedProductsPartII 4.15, 4.16 | draft only | yes | R01 |
| 6.18 | ActivationOfProjectedProducts 3.8, 4.11 | draft only | yes | R01 |
| 6.18 | ActivationOfProjectedProductsPartII 4.16 | draft only | yes | R01 |
| 6.19 | ActivationOfProjectedProducts 4.11, 5.12 | draft only | yes | R01 |
| 6.19 | ActivationOfProjectedProductsPartII 2.6, 2.8, 2.9, 3.12, 4.16 | draft only | yes | R01 |
| 6.19 | SimultaneousArithmeticRealization 2.10, 2.11 | draft only | yes | 2.11(a): (1 − s³)·mass(site) ≤ mass(trimSite); R01 |
| 6.20 | ActivationOfProjectedProductsPartII 3.12, 3.13 | draft only | yes | R01 |
| 6.20 | SimultaneousArithmeticRealization 1.2, 1.4, 2.8, 2.11 | draft only | yes | 1.2(c): Vote with agree, apart, cover and the exchanged labels; 2.11(e); R01 |
| 6.22 | SimultaneousArithmeticRealization 1.2, 3.14 | draft only | yes | 3.14(b): lyrics, with mask, add, slide and square; R01 |

6.21 cites no other roadmap. The contracts' comparisons resolve: EntropyAndSourceCoding §1.1 and ProbabilisticAndMetricNumberTheory §5.1a are on main; PressureLawsAndTaggedPacketsPartXI §§1.2 and 2.5, PressureLawsAndTaggedPacketsPartIII §3.7, ActivationOfProjectedProductsPartV §3.14 and SimultaneousFeasibilityOfPricesPartII §§0.4, 0.12 and 5.17 exist at their open heads.

**Completeness.** 23 sections, each with a needs line, a locator line and a status; every layer ends with Examples and Dependencies. The Checks of the sampled sections were recomputed (table above) and are true; each treats a degenerate case or excludes a named variant. No process words, pull-request numbers, TeX delimiters, extraction line numbers or machine paths in the README, the Lean file or the manifest. `metadata.toml` has `core = true` under `math.NT`, which fits. The manifest records both cited works.

**Downstream use.** The statements are the three that SimultaneousArithmeticRealizationPartV takes from this part (Downstream consumers, and the filed "Why it matters").
- Downstream use: the translation machine (4.13), 7 clauses: machine, Works, Forward, Active → SimultaneousFeasibilityOfPricesPartIII 2.4; tuned → 4.10(b); spring → 4.12(a); refinery, motor, T_w → 4.11; delay 1/v and the fee → 4.11(c); theater, shard, g(r), lab(r) → SimultaneousArithmeticRealization 2.8, 2.9 (draft); the activation inequality of space(r) → ActivationOfProjectedProductsPartII 4.15(c) (draft).
- Downstream use: the festival (5.17(b)), 6 clauses: a table Ready at L → SimultaneousArithmeticRealization 1.2(e) (draft); mic, pump, O_(w,𝒯) → 5.14; trace, foot, H_τ → ActivationOfProjectedProducts 3.7, 4.11 (draft); seats of spring(S r) → 4.12(a); leak → Conventions (F1), 5.14(c); the conclusion → 3.8(c), 3.9(c)–(e).
- Downstream use: absorption of graphs (6.21(d)), 5 clauses: frame, track, H → 6.18; gear, go → 6.21(a); band, play, graph → 6.21(b), (d); signed cell table → SimultaneousArithmeticRealization 1.2(a) (draft); dust → SimultaneousFeasibilityOfPricesPartII §0.5.

Every clause has a provider; those marked "draft" are the subject of R01. In Lean none of the three can be written (no carrier at the pins), so no trial statement was written; the docstring's reasons are right as the suppliers stand.

**Copyright.** The README's prose was set beside the manuscript at five locators (Definitions 8.55–8.56, Definition 8.6, Assumption 8.62 with Lemma 8.63, Definitions 9.29–9.30, Section 14.3.4) and beside six docstrings of the library files read in full: no run of shared wording, and the comparison items are descriptions in the README's own terms. The library's folders do not map one to one onto the layers (Layer 3 draws on four folders, Layer 6 on two), and the order of the layers is forced by the needs lines (4.11 needs 3.9; 5.14 needs 3.9 and 4.10; 6.20 needs 4.11 and 5.14–5.16), except the place of Layer 3 after Layer 2, on which nothing depends.

Source independence: 11 passages compared with 2 sources, none shared; largest share OAI26lib, a locator line in each of the 23 sections against 11 with a manuscript counterpart; contents compared with OAI26lib (its folder tree): independent.

Research link: the translator, the table operator and their crossings are steps of the simultaneous arithmetic realization (OpenAI 2026, Theorem 9.27) and of the simultaneous representation (Theorem 14.4), which that preprint uses for the finiteness of Tate–Shafarevich groups; this rests on the README's Summary and on OAI26TSF, read at those theorems.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26TSF and OAI26lib (openai/math, 2026, unrefereed), which carry all four headlines; the field is mathematics (number theory); the sources' author is not the pull request's author; the lowest rung rests on roadmaps not yet in the library.

Filed text: 23 sections and the six opening paragraphs compared; departures: none. The citations of SimultaneousFeasibilityOfPrices §§1 and 5 follow that text to SimultaneousFeasibilityOfPricesPartII §§0.1 and 0.5, where it now stands under the family's numbers; 1.1(f), 4.13(d) and 2.24 are additions beside the filed clauses.

## Not verifiable

- The library was read as text and not built; the statements with status T2 (2.4, 2.24, the renaming of 4.12(a)) rest on its proofs. For 2.4(c) I confirmed that the DeskTheory files named are the library's and did not read their proofs.
- The sections of SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII were checked against drafts that are not accepted; their ids and wording can still change.

## Source issues

- none

## For the human reviewers

- Sequencing: SimultaneousArithmeticRealization, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII supply every layer from 2 on and are in no merge order (two designs under review, one closed draft). Whether this package waits for them is yours to decide (R01).
- Licence: both sources are machine-written texts of the openai/math repository; the manifest records Apache-2.0 at commit 25d68c0. The README restates the library's declarations in its own prose; `Suggested.lean` declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f8e5f788fd07f717a300c787ccb8729507d978f5", "job": "REV-PKG-SimultaneousArithmeticRealizationPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
