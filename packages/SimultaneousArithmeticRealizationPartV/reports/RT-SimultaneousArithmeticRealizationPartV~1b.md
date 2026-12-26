<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45734#issuecomment-8081325028 -->
Red team round 1 pass b (claude) of b0a9fcd

Verdict: needs_changes

**Source independence:** 8 passages compared with 3 sources (Theorem 9.27 and its data paragraph, Lemma 9.7, Definitions 9.29–9.30, the linear-image passage, the repetition-count passage, Proposition 3.43, the docstring of `audience`), none shared (longest common run 5 words, a formula's surroundings); largest share OAI26lib, the locator line of all 24 sections; contents compared with OAI26lib only through the folder names the README gives (Layer 1 draws on Gate/Hinge, 2 on Gate/Tag, 3 on Gate/Cash, Run and RunInitial, 4 on Gate/Trip, 5 on Gate/Trip, Gate/Encore and Curtain): the order of the layers is forced by the Needs lines (2.12 needs 1.3; 3.14 needs 1.6, 1.7 and 2.12; 4.17 needs 3.13; 5.21 needs 3.16 and 4.17); the library's own text and file list could not be read beyond one file.

**Research link:** 5.24 is the formal counterpart of Theorem 9.27 of OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (2026), which OpenAI, "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q" (2026), Proposition 3.43 cites; README Summary and both texts, read at those locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headline is `audience` in openai/math, EllipticRank/Gate/Curtain.lean (read), its manuscripts unrefereed OpenAI preprints of 2026. Field: mathematics (number theory). No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The opening of Layer 2 says that 2.9(b) and 2.11(b) take neither WAPI nor PrismAPI, but both are stated, and are only true, under PrismAPI

   An implementer who reads the layer's standing conventions before its statements is told to drop an instance argument that two of the five listed statements need. In the paragraph that opens Layer 2 (`packages/SimultaneousArithmeticRealizationPartV/README.md`, line 281) the sentence reads: WAPI is an argument exactly of the statements that take an estate, PrismAPI of those that name it, "and 2.9(b), 2.10(a), 2.10(c), 2.11(a) and 2.11(b) take neither". After "WAPI … PrismAPI …", "neither" is neither of those two. But 2.9(b) is "Under PrismAPI, Ink gives Draft with fee 0" (line 308) and 2.11(b) is "Under PrismAPI, a seal gives a poster of the slot play" (line 365); the route of 2.9(b) is SimultaneousArithmeticRealizationPartIII §2.9(b), which is stated there "Under PrismAPI, for F Galois", and 2.11(b) goes through 2.9(b). Only 2.10(a) (arithmetic), 2.10(c) (the algebra of shades, PartIII §2.9(a)) and 2.11(a) (coordinates) take neither instance. The filed text (section "Layer 2: tags", board issue 41551) has the true sentence: these five take "neither (W) nor an estate". The smallest repair is to restore it: "… and 2.9(b), 2.10(a), 2.10(c), 2.11(a) and 2.11(b) take neither WAPI nor an estate." Tested on the two instances: 2.9(b) and 2.11(b) name PrismAPI, and take no estate and no WAPI, as the repaired sentence says.

**Summary.** One finding (P2), four small corrections and one format note. The 24 sections carry the filed text with its statuses; every supplier section cited on a Needs line exists at its supplier's head and states what is used; the scale arithmetic of every route and Check was recomputed and holds. The finding is one sentence of the opening of Layer 2 that contradicts the hypotheses of two statements of that layer.

## C01 — Three Checks compute at parameter values that no dial takes

The Check "The rise inequality" of 1.3 (line 162) is written "at N = 10^6, s ≤ 10^(−6)", the Check of 2.10 on the room "at N = 10^6" (line 354), the Check of 2.11 "with s = 10^(−6)" (line 382), and the Examples of Layer 1 name "the squeeze at H = 10^6" (line 271). By (D1)–(D3) of the Conventions, G ≥ L^32 ≥ 10^192, so N ≥ G^10000 ≥ 10^1920000, H ≥ M_I ≥ G^64 ≥ 10^12288 and s ≤ H^(−10000): none of these values occurs. Each computation is valid as the worst case of a bound that is monotone in the parameter (the Check of 1.6 says so: "for every H ≥ 10^6 … decreases in H"), so no stated result is touched; a reader who takes them for instances looks for a dial that does not exist. Say "at the bound N ≥ 10^6" (resp. H, s), as the Check of 1.6 does.

## C02 — Three Checks use supplier sections that their section's Needs line and Dependencies entry do not list

The Check "The null pile" of 1.1 uses the listening fee of SimultaneousArithmeticRealizationPartII §6.21(a); the Check "Consistency of (g) and (i)" of 1.3 uses ActivationOfProjectedProductsPartII §3.12(c) and ActivationOfProjectedProducts §1.1(d); the Check "The fountain is flat" of 1.7 uses SimultaneousArithmeticRealizationPartII §6.18(a). None of the four is on the Needs line of its section or in its entry of the Dependencies paragraph of Layer 1 (lines 85, 154, 259 and 275). All four sections exist and say what the Checks use (I read each at its head). Either add them, marked as used by the Check only, or say in the Conventions bullet "Needs lines and Dependencies" that sections cited by Checks alone are not listed.

## C03 — 3.14(f) speaks of "the supplier of k (3.13)" without a play, and 3.13 is on neither the Needs line nor the Dependencies entry of 3.14

The supplier is the supplier of a play q (3.13); the statement of 3.14 (line 469) names no play, where the filed text (section 14, board issue 41551) has "q's supplier of k". A reader cannot tell which pile is meant until 4.18 uses it. Write "for a play q of t at r and every key k other than a table mark, the supplier of q at k (3.13) is steady at dust", and add §3.13 to the Needs line of 3.14 and to its entry in the Dependencies paragraph of Layer 3; 3.13 does not use 3.14, so no cycle arises.

## C04 — "Every use below is under Rolling(t)" is not so for the award in 3.13(a) and 3.16

The Conventions bullet "Choices and junk values" (line 57) says the award's junk value 0 never matters because every use is under Rolling(t). The score of a cast is defined as an award with no hypothesis, 3.13(a) (the supplier honors every accepted coupon) stands before "Under Rolling(t):", and 3.16 has no rolling hypothesis. Both remain true with the junk value: for the coupon of a demand, honoring asks award ≤ S(d) with S(d) the same award; for a pad every merit is ≤ 0 (SimultaneousArithmeticRealizationPartIV §2.7(d): 2·toll = e, so score = −ht ≤ 0), so the set of merits is bounded and its supremum is ≤ 0; and 3.16 uses only the definition of a near-winner, award ≤ merit + dust^64. Replace the clause by what is true: "the uses outside Rolling(t), in 3.13(a) and 3.16, hold for either value".

## N01 — The Dependencies paragraphs of Layers 3–5 carry remarks beside the lists

"its clause (g) needs only …", "its clauses (b) and (d) do not need 3.14", "its clause (d) needs only …" (lines 530, 657, 771) are remarks and a negation inside the lists that the section tools read; they would sit better in the routes of 3.14, 4.18, 4.19 and 5.24.

## Questions for the author

- 1.3(f) is stated "for every real k" (the filed text leaves k unquantified), and its route writes k∗(gas@(−1)) = gas@(−k). ActivationOfProjectedProducts §4.10(d) puts no sign condition on the scale s of its secant bound, but I could not confirm from the cited sections that the dilation s∗A of a test reads at depth s·d for s < 0. The routes use only k = 1 and k = arm > 0. Is "for every real k ≥ 0" what is meant?

## Supplier citations of the Needs lines

Each row was resolved at the head of the open pull request that adds the supplier (the heads the section check names below); "found" gives the heading there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | piles, e ≥ 0, ht ≥ 0, null pile (e = ht = 0), rolling |
| 1.1 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) wings and invariance under added roots, independent parts; (d) rebate; (e) reads of rosters |
| 1.1 | SimultaneousArithmeticRealizationPartII §4.11 | yes: “The translator” | yes | (a) refinery of height 0; (b) linearity up to ≡; (c) strokes and the depth rule c ≤ d(1 − q) + e·q |
| 1.1 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | (a) H(x) ≤ vol a, subadditivity; (b) listening |
| 1.1 | SimultaneousArithmeticRealizationPartIV §1.1 | yes: “Covering signals; data processing and the triangle inequality at a cle” | yes | (a) covering pairs; (d) data processing; (e) triangle, both at a clean start |
| 1.1 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 1.1 | ActivationOfProjectedProducts §4.11 | yes: “Entropy at a foot” | yes | (a) bids at a foot; (b) extension by exact(1, f) at H(A, f); (c) monotone, subadditive, 0 on constants |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | (a) H(x) ≤ vol a, subadditivity; (b) listening |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | (a) go(x) listens to x at s^8·vol a; (d) H(graph) ≤ H + s^5 and absorption of graphs ≤ vol S + dust |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | yes: “Grids, shapes, contexts, clocks, tables and catalogs” | yes | shapes, Hom, vol additive on products |
| 1.3 | ActivationOfProjectedProducts §3.7 | yes: “Limits, test values, valid tests and feet” | yes | limits, test values, feet |
| 1.3 | ActivationOfProjectedProducts §3.8 | yes: “The order calculus” | yes | (a) bids pass down; (d) known-from and appending at fee 0; (e) feet |
| 1.3 | ActivationOfProjectedProducts §4.9 | yes: “Start traces, enlarging and independent parts” | yes | (d) values of feet add over disjoint roots |
| 1.3 | ActivationOfProjectedProducts §4.10 | yes: “Savings and steps” | yes | steps, charge; (d) secant bound q_step ≤ x − s·charge + bonus |
| 1.3 | ActivationOfProjectedProducts §4.11 | yes: “Entropy at a foot” | yes | (a) bids at a foot; (b) extension by exact(1, f) at H(A, f); (c) monotone, subadditive, 0 on constants |
| 1.3 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) wings and invariance under added roots, independent parts; (d) rebate; (e) reads of rosters |
| 1.3 | SimultaneousArithmeticRealizationPartII §4.11 | yes: “The translator” | yes | (a) refinery of height 0; (b) linearity up to ≡; (c) strokes and the depth rule c ≤ d(1 − q) + e·q |
| 1.3 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: “Ramps, doubled shards and the pair register” | yes | (a) rise(i) = 5(2N − i), 0 ≤ ramp ≤ 10N·e; (b) dbl, stretch halves e and ht, ramp ≤ ramp/2, E(dbl r) = 2E(r); (c) vol Pair ≤ G³ |
| 1.3 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.12 | yes: “Rosters, displays and shares” | yes | (b) displays: pair over disjoint roots, push along maps |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 1.4 | SimultaneousFeasibilityOfPricesPartIII §1.2 | yes: “Thawing” | yes | (b) H_τ(X; f) ≤ H at the start trace of roots τ |
| 1.4 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) wings and invariance under added roots, independent parts; (d) rebate; (e) reads of rosters |
| 1.4 | PressureLawsAndTaggedPacketsPartV §1.1 | yes: “Decks” | yes | decks, push, prod, independent sum |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes: “Decks” | yes | decks, push, prod, independent sum |
| 1.5 | SimultaneousArithmeticRealizationPartIV §1.1 | yes: “Covering signals; data processing and the triangle inequality at a cle” | yes | (a) covering pairs; (d) data processing; (e) triangle, both at a clean start |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: “Receipts, scores and awards” | yes | score, merit = score − dust^8·ramp, award (sSup, 0 if unbounded), near-winner; (d) bounds under rolling |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: “Products of receipts, bills, suppliers, invoices and pads” | yes | (b) bills, haze, receipt(b); (c) suppliers, invoices; (d) pads, award ≤ 0 |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.12 | yes: “Rosters, displays and shares” | yes | (b) displays: pair over disjoint roots, push along maps |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 1.5 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) wings and invariance under added roots, independent parts; (d) rebate; (e) reads of rosters |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | (a) H(x) ≤ vol a, subadditivity; (b) listening |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | (a) go(x) listens to x at s^8·vol a; (d) H(graph) ≤ H + s^5 and absorption of graphs ≤ vol S + dust |
| 1.5 | ActivationOfProjectedProducts §4.11 | yes: “Entropy at a foot” | yes | (a) bids at a foot; (b) extension by exact(1, f) at H(A, f); (c) monotone, subadditive, 0 on constants |
| 1.6 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: “Ramps, doubled shards and the pair register” | yes | (a) rise(i) = 5(2N − i), 0 ≤ ramp ≤ 10N·e; (b) dbl, stretch halves e and ht, ramp ≤ ramp/2, E(dbl r) = 2E(r); (c) vol Pair ≤ G³ |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: “Receipts, scores and awards” | yes | score, merit = score − dust^8·ramp, award (sSup, 0 if unbounded), near-winner; (d) bounds under rolling |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: “Products of receipts, bills, suppliers, invoices and pads” | yes | (b) bills, haze, receipt(b); (c) suppliers, invoices; (d) pads, award ≤ 0 |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.3 | yes: “Lifts of shards and copies of decks” | yes | lifts, repeat(r, f) : r → f × r |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | piles, e ≥ 0, ht ≥ 0, null pile (e = ht = 0), rolling |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.1 | yes: “Decks” | yes | decks, push, prod, independent sum |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.2 | yes: “Rank, entropy, data processing and the Ruzsa inequality” | yes | ent, with ent(push) ≤ ent and equality for injective maps |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.11 | yes: “The translator” | yes | (a) refinery of height 0; (b) linearity up to ≡; (c) strokes and the depth rule c ≤ d(1 − q) + e·q |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.12 | yes: “Full-rate sources; the translator keeps entropy” | yes | (b) H ≤ H(T_w f) + 2·vol(a)/N for vol a ≤ H² under the activation inequality |
| 1.7 | SimultaneousArithmeticRealizationPartIV §1.1 | yes: “Covering signals; data processing and the triangle inequality at a cle” | yes | (a) covering pairs; (d) data processing; (e) triangle, both at a clean start |
| 1.7 | SimultaneousArithmeticRealizationPartIV §2.6 | yes: “Parts of receipts, compatible pairs, halving and splitting” | yes | flat: δ(deck x)/E(r) ≤ dust^4 + vol(a)/G^100, δ(x) = ent(x + x) − ent(x) |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.12 | yes: “Rosters, displays and shares” | yes | (b) displays: pair over disjoint roots, push along maps |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 1.7 | ActivationOfProjectedProductsPartII §4.15 | yes: “The activation inequality” | yes | (c) the activation inequality of a studio |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.7 | yes: “Lit and washed letters; costumes” | yes | (a) fit |x| ≤ w·e^(width); (b) clear letters, flakes; (c) costumes, monotone, give Fit; all "for F Galois" where WAPI enters |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.9 | yes: “Shades” | yes | (a) shades monotone, closed under 0, −, finite sums with sides and fees adding; (b) clear ⇒ shade with fee 0 under PrismAPI |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: “Types along stations; minting; seats” | yes | (c) minting: rate ≥ H − #I·fee, height ≤ Σ root heights, under WAPI with an estate; (d) flakes of seats and multiplier pads |
| 2.8 | SimultaneousArithmeticRealizationPartIII §3.13 | yes: “Starters and slacks” | yes | (a) initial supply; (b) room, trim and their inequalities incl. the ε^16 step; (c) least absolute residues |
| 2.8 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 2.8 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | piles, e ≥ 0, ht ≥ 0, null pile (e = ht = 0), rolling |
| 2.8 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | (a) H(x) ≤ vol a, subadditivity; (b) listening |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes: “Kits, estates and the theorem” | yes | kits, estates, traffic |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.7 | yes: “Lit and washed letters; costumes” | yes | (a) fit |x| ≤ w·e^(width); (b) clear letters, flakes; (c) costumes, monotone, give Fit; all "for F Galois" where WAPI enters |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.8 | yes: “Tags through a projected product” | yes | grazing at δ |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.9 | yes: “Shades” | yes | (a) shades monotone, closed under 0, −, finite sums with sides and fees adding; (b) clear ⇒ shade with fee 0 under PrismAPI |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.11 | yes: “The dye theorem” | yes | (b) dye property: trim + 2ε, side·e^(N/2), fee ε^100000·D/Z, needs #A ≤ 1/ε and side·e^(width) ≤ e^(1/ε); (c) from an estate under WAPI and PrismAPI |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: “Types along stations; minting; seats” | yes | (c) minting: rate ≥ H − #I·fee, height ≤ Σ root heights, under WAPI with an estate; (d) flakes of seats and multiplier pads |
| 2.9 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 2.9 | ActivationOfProjectedProductsPartII §4.16 | yes: “From typed inputs to fresh pads and projected outputs” | yes | (d) beam_J(x, y) = proj_J(x·ȳ) |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | Witt prisms and the definition of PrismAPI |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes: “Kits, estates and the theorem” | yes | kits, estates, traffic |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.7 | yes: “Lit and washed letters; costumes” | yes | (a) fit |x| ≤ w·e^(width); (b) clear letters, flakes; (c) costumes, monotone, give Fit; all "for F Galois" where WAPI enters |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.9 | yes: “Shades” | yes | (a) shades monotone, closed under 0, −, finite sums with sides and fees adding; (b) clear ⇒ shade with fee 0 under PrismAPI |
| 2.10 | SimultaneousArithmeticRealizationPartIII §3.13 | yes: “Starters and slacks” | yes | (a) initial supply; (b) room, trim and their inequalities incl. the ε^16 step; (c) least absolute residues |
| 2.10 | SimultaneousArithmeticRealizationPartIV §3.9 | yes: “Entries of an item and their competition” | yes | entries, top, (c) loss ≤ 1/N and b + ε^16 ≤ 1, (e) protection e(x_q) ≤ e(x_p) + ε^8 |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.14 | yes: “The table operator” | yes | (a) pump of height 0; (b) operator tuned, live, equivariant; (c) fee |d − e|·leak for signed cell tables, leak ≤ s^5 |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.16 | yes: “Sums, lanes, slots and missing paths” | yes | (b) ear(σ∘f) = Σ_x σ(z, x)·ear |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | (a) go(x) listens to x at s^8·vol a; (d) H(graph) ≤ H + s^5 and absorption of graphs ≤ vol S + dust |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.22 | yes: “Reports and quiet responses” | yes | (a) render bound 4·vol S + H(y + response) + 6s^5; (b) quiet lyrics, H(response) ≤ s² |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.8 | yes: “Tags through a projected product” | yes | grazing at δ |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: “Types along stations; minting; seats” | yes | (c) minting: rate ≥ H − #I·fee, height ≤ Σ root heights, under WAPI with an estate; (d) flakes of seats and multiplier pads |
| 2.12 | SimultaneousArithmeticRealizationPartIII §2.12 | yes: “Types along stations; minting; seats” | yes | (c) minting: rate ≥ H − #I·fee, height ≤ Σ root heights, under WAPI with an estate; (d) flakes of seats and multiplier pads |
| 2.12 | SimultaneousArithmeticRealizationPartIII §3.13 | yes: “Starters and slacks” | yes | (a) initial supply; (b) room, trim and their inequalities incl. the ε^16 step; (c) least absolute residues |
| 2.12 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: “Ramps, doubled shards and the pair register” | yes | (a) rise(i) = 5(2N − i), 0 ≤ ramp ≤ 10N·e; (b) dbl, stretch halves e and ht, ramp ≤ ramp/2, E(dbl r) = 2E(r); (c) vol Pair ≤ G³ |
| 2.12 | SimultaneousArithmeticRealizationPartIV §3.9 | yes: “Entries of an item and their competition” | yes | entries, top, (c) loss ≤ 1/N and b + ε^16 ≤ 1, (e) protection e(x_q) ≤ e(x_p) + ε^8 |
| 2.12 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | piles, e ≥ 0, ht ≥ 0, null pile (e = ht = 0), rolling |
| 2.12 | SimultaneousArithmeticRealizationPartII §4.11 | yes: “The translator” | yes | (a) refinery of height 0; (b) linearity up to ≡; (c) strokes and the depth rule c ≤ d(1 − q) + e·q |
| 3.13 | SimultaneousArithmeticRealizationPartIV §1.2 | yes: “Ramps, doubled shards and the pair register” | yes | (a) rise(i) = 5(2N − i), 0 ≤ ramp ≤ 10N·e; (b) dbl, stretch halves e and ht, ramp ≤ ramp/2, E(dbl r) = 2E(r); (c) vol Pair ≤ G³ |
| 3.13 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: “Products of receipts, bills, suppliers, invoices and pads” | yes | (b) bills, haze, receipt(b); (c) suppliers, invoices; (d) pads, award ≤ 0 |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.9 | yes: “Entries of an item and their competition” | yes | entries, top, (c) loss ≤ 1/N and b + ε^16 ≤ 1, (e) protection e(x_q) ≤ e(x_p) + ε^8 |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.10 | yes: “Scopes, social theaters and the ledger” | yes | admissible origin, scope, Social, honors; (d) ledger under WAPI, Rolling, Social; (e) |award| ≤ M_I³, ht ≤ M_I⁴ |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.11 | yes: “Mask supplies and plays” | yes | mask supplies, plays; (a) scope M_I; (c), (d) existence under WAPI and Rolling |
| 3.13 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 3.13 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | piles, e ≥ 0, ht ≥ 0, null pile (e = ht = 0), rolling |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.10 | yes: “Scopes, social theaters and the ledger” | yes | admissible origin, scope, Social, honors; (d) ledger under WAPI, Rolling, Social; (e) |award| ≤ M_I³, ht ≤ M_I⁴ |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.11 | yes: “Mask supplies and plays” | yes | mask supplies, plays; (a) scope M_I; (c), (d) existence under WAPI and Rolling |
| 3.14 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 3.14 | SimultaneousArithmeticRealizationPartII §2.5 | yes: “Piles” | yes | piles, e ≥ 0, ht ≥ 0, null pile (e = ht = 0), rolling |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.18 | yes: “Tracks and listening” | yes | (a) H(x) ≤ vol a, subadditivity; (b) listening |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | (a) go(x) listens to x at s^8·vol a; (d) H(graph) ≤ H + s^5 and absorption of graphs ≤ vol S + dust |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes: “Kits, estates and the theorem” | yes | kits, estates, traffic |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes: “The four classes for the setup of a kit with an estate” | yes | (a) under WAPI every kit with an estate has traffic |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | Witt prisms and the definition of PrismAPI |
| 3.15 | SimultaneousArithmeticRealizationPartIV §3.11 | yes: “Mask supplies and plays” | yes | mask supplies, plays; (a) scope M_I; (c), (d) existence under WAPI and Rolling |
| 3.15 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 3.15 | SimultaneousArithmeticRealizationPartIII §3.16 | yes: “Pools and the initial stock” | yes | (b) under WAPI and PrismAPI a house gives every item an initial supply |
| 3.15 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | Witt prisms and the definition of PrismAPI |
| 3.16 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: “Receipts, scores and awards” | yes | score, merit = score − dust^8·ramp, award (sSup, 0 if unbounded), near-winner; (d) bounds under rolling |
| 3.16 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 3.16 | SimultaneousFeasibilityOfPrices §1.6 | yes: “Rolls, coupons and palettes” | yes | rolls, coupons, pads, palettes (rates and costs in [0, M^4]) |
| 3.16 | SimultaneousFeasibilityOfPrices §1.7 | yes: “The inventory contract” | yes | (a) menus, fits (≤ M^5 slots, key slots tokens of m or seeds); (c) p ∈ convexHull(E(m)); (h) contract |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §2.5 | yes: “Expeditions” | yes | expeditions, spent, fresh lots, Pay; Check on the empty list |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.10 | yes: “Wire coefficients and tuned signals” | yes | (b) tuned signals, closed under products |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.13 | yes: “The translation machine” | yes | machine(t, r) works; Forward(a, dust), Active(a, fee(vol a)) for vol a ≤ H |
| 4.17 | SimultaneousArithmeticRealizationPartII §5.14 | yes: “The table operator” | yes | (a) pump of height 0; (b) operator tuned, live, equivariant; (c) fee |d − e|·leak for signed cell tables, leak ≤ s^5 |
| 4.17 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 4.17 | ActivationOfProjectedProducts §3.8 | yes: “The order calculus” | yes | (a) bids pass down; (d) known-from and appending at fee 0; (e) feet |
| 4.17 | ActivationOfProjectedProducts §5.12 | yes: “Permutations of roots; codes, seats and batches” | yes | (c) seats, roots, permutations; (d) fresh batches off every finite root set |
| 4.18 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) wings and invariance under added roots, independent parts; (d) rebate; (e) reads of rosters |
| 4.18 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | (a) go(x) listens to x at s^8·vol a; (d) H(graph) ≤ H + s^5 and absorption of graphs ≤ vol S + dust |
| 4.18 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | Witt prisms and the definition of PrismAPI |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §2.5 | yes: “Expeditions” | yes | expeditions, spent, fresh lots, Pay; Check on the empty list |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.3 | yes: “Receipts, scores and awards” | yes | score, merit = score − dust^8·ramp, award (sSup, 0 if unbounded), near-winner; (d) bounds under rolling |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.7 | yes: “Products of receipts, bills, suppliers, invoices and pads” | yes | (b) bills, haze, receipt(b); (c) suppliers, invoices; (d) pads, award ≤ 0 |
| 4.19 | SimultaneousArithmeticRealizationPartIV §3.10 | yes: “Scopes, social theaters and the ledger” | yes | admissible origin, scope, Social, honors; (d) ledger under WAPI, Rolling, Social; (e) |award| ≤ M_I³, ht ≤ M_I⁴ |
| 4.19 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 4.19 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) wings and invariance under added roots, independent parts; (d) rebate; (e) reads of rosters |
| 4.19 | SimultaneousFeasibilityOfPrices §1.6 | yes: “Rolls, coupons and palettes” | yes | rolls, coupons, pads, palettes (rates and costs in [0, M^4]) |
| 4.19 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | Witt prisms and the definition of PrismAPI |
| 4.20 | SimultaneousFeasibilityOfPricesPartIII §2.6 | yes: “Readiness: the sixteen hypotheses” | yes | the sixteen clauses, as 4.20 lists them |
| 4.20 | SimultaneousArithmeticRealizationPartII §4.13 | yes: “The translation machine” | yes | machine(t, r) works; Forward(a, dust), Active(a, fee(vol a)) for vol a ≤ H |
| 4.20 | SimultaneousArithmeticRealizationPartII §5.14 | yes: “The table operator” | yes | (a) pump of height 0; (b) operator tuned, live, equivariant; (c) fee |d − e|·leak for signed cell tables, leak ≤ s^5 |
| 4.20 | SimultaneousArithmeticRealizationPartIV §4.13 | yes: “Players, matched tracks, runs, screens and pages” | yes | (a) notes, cap e ≤ vol; (b) fountain, twin; (c) matching with height and fee bounds; (d) runs; (e) screens, ask as a clean-start entropy; (f) pages; (g) rolling ⇔ traffic |
| 4.20 | ActivationOfProjectedProductsPartII §4.15 | yes: “The activation inequality” | yes | (c) the activation inequality of a studio |
| 4.20 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | Witt prisms and the definition of PrismAPI |
| 5.21 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes: “Reads and quotes” | yes | Reads, Quote (cold bound −e(y) + H·leak), extra of D |
| 5.21 | ActivationOfProjectedProducts §4.9 | yes: “Start traces, enlarging and independent parts” | yes | (d) values of feet add over disjoint roots |
| 5.21 | ActivationOfProjectedProducts §5.13 | yes: “Rosters and their prices” | yes | (a) start price of a roster with Σ s_i·rate(d_i); (c) a seat read at depth t adds t·rate(d) |
| 5.22 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes: “Reads and quotes” | yes | Reads, Quote (cold bound −e(y) + H·leak), extra of D |
| 5.22 | SimultaneousArithmeticRealizationPartII §3.6 | yes: “Lessons on entropy at a foot” | yes | (c) wings and invariance under added roots, independent parts; (d) rebate; (e) reads of rosters |
| 5.22 | SimultaneousFeasibilityOfPrices §1.7 | yes: “The inventory contract” | yes | (a) menus, fits (≤ M^5 slots, key slots tokens of m or seeds); (c) p ∈ convexHull(E(m)); (h) contract |
| 5.22 | ActivationOfProjectedProducts §4.11 | yes: “Entropy at a foot” | yes | (a) bids at a foot; (b) extension by exact(1, f) at H(A, f); (c) monotone, subadditive, 0 on constants |
| 5.22 | ActivationOfProjectedProducts §5.13 | yes: “Rosters and their prices” | yes | (a) start price of a roster with Σ s_i·rate(d_i); (c) a seat read at depth t adds t·rate(d) |
| 5.23 | SimultaneousArithmeticRealizationPartII §5.17 | yes: “The festival” | yes | (b) festival: vol S ≤ ρ + L·vol S + s, with rate(pump) ≤ H(w) + H·leak |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.21 | yes: “Gears, bands and absorption of graphs” | yes | (a) go(x) listens to x at s^8·vol a; (d) H(graph) ≤ H + s^5 and absorption of graphs ≤ vol S + dust |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.22 | yes: “Reports and quiet responses” | yes | (a) render bound 4·vol S + H(y + response) + 6s^5; (b) quiet lyrics, H(response) ≤ s² |
| 5.23 | ActivationOfProjectedProductsPartII §4.15 | yes: “The activation inequality” | yes | (c) the activation inequality of a studio |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | Witt prisms and the definition of PrismAPI |
| 5.24 | SimultaneousFeasibilityOfPrices §1.7 | yes: “The inventory contract” | yes | (a) menus, fits (≤ M^5 slots, key slots tokens of m or seeds); (c) p ∈ convexHull(E(m)); (h) contract |
| 5.24 | SimultaneousFeasibilityOfPrices §3.12 | yes: “Production, execution, the wallet laws and wallet banks” | yes | (e) wallet bank |
| 5.24 | SimultaneousFeasibilityOfPrices §3.13 | yes: “The inventory theorem and simultaneous feasibility” | yes | the inventory theorem, recalled without a status of its own; proved in PartII §5.17(e) |
| 5.24 | SimultaneousFeasibilityOfPricesPartII §5.17 | yes: “Redemption, the contradiction and the inventory theorem” | yes | (e) for every palette, extra and wallet bank the contract holds; Check on the empty extra |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.6 | yes: “Readiness: the sixteen hypotheses” | yes | the sixteen clauses, as 4.20 lists them |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.7 | yes: “Reads and quotes” | yes | Reads, Quote (cold bound −e(y) + H·leak), extra of D |
| 5.24 | SimultaneousFeasibilityOfPricesPartIV §5.20 | yes: “The wallet bank of a ready expedition” | yes | a ready expedition has a wallet bank for its extra laws, closed term |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes: “The world rules” | yes | the world rules |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes: “Witt prisms” | yes | Witt prisms and the definition of PrismAPI |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes: “The prism statement holds” | yes | PrismAPI holds |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes: “Branch kernels, the tag rule and WAPI” | yes | (d) WAPI holds |

160 rows, 58 distinct sections of 13 suppliers; none missing, none "written as if supplied". The parent SimultaneousArithmeticRealization is on no Needs line (the README's Conventions send its sections to the Dependencies paragraphs); see `## Not verifiable`.

## Adversarial pass

`Suggested.lean` declares nothing (0 declarations), so the table is of the README's statements. One row per statement or group whose values I recomputed.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions (D1)–(D4) | smallest scale L = 10^6 | G ≥ 10^192, M_I ≥ 10^12288, N ≥ G^10000; 2G^100 ≤ G^10000; s^8·H² ≤ H^(−79998); 2M/s ≤ 2M^1.001 ≤ M² | hold | none |
| Conventions, the arm | q = (1 − s^10)v | arm·q = 2 − 2s^10 ≥ 1; with arm = 1/v: 1 − s^10 < 1 | holds, wrong variant excluded | none |
| 1.1(a), (c), (d) | null pile; fountain; zero homomorphism in data processing | 0 ≤ H(z_h) − H(y_h); gain ≤ s^8·vol(a) for e = 0; H(z_h) ≤ vol(a) = e(p) | hold | none |
| 1.2(a), (b) | x = 0; ψ = 0; (z, w − Tu) + T(x, u) | H(z∘ψ) ≤ H(z∘ψ) + s^8·vol(c); 0 ≤ s^8·vol(c); sum = (z + Tx, w) | hold | none |
| 1.3(d), (e), (g), (h), (i) | depths (0, 1, arm), (−1, −1, −1), d₃ = −arm | 1 ≤ 2q/v; −1 ≤ −1; open price of pair@(−1) ≤ −2e − credit; rise(i−1)·q + arm·q ≤ 1 + 4 = 5 = rise(i−1) − rise(i); 2ramp − arm·fuel + arm·fuel − arm·credit ≤ 2ramp − gain; credit ≤ H(pair) − 2e | hold | none |
| 1.3 Check, rise(i) = 5i | i = 1 | 5 ≤ 0·(1 − q) − arm·q fails | wrong variant excluded | C01 (parameter value) |
| 1.5(a), (c), (d) | I empty; n = 0; signs ±σ | data processing gives ask + H(fog + n) − Σe; (c) Σ(e_j + δ); (d) ask + (ask + #I·δ) + s^8·vol | hold | none |
| 1.6(b) | merit = −ht + L·e − 2L·toll − dust^8·ramp at stretch(x) | merit(stretch x) ≥ merit(p) − L·dust^48 + dust^8·g/2, ≤ merit(p) + dust^64; so dust^8·g ≤ 2dust^64 + 2L·dust^48 ≤ dust^16 (H^16: 2H^(−48) + 4H^(−31) ≤ 1) | holds, with room (the text's 4L is weaker) | none |
| 1.6(c) | #I = vol(dst) = H² | H^(−62) + H^(−79998) ≤ H^(−48) | holds | none |
| 1.7(c) | triangle with z covering, x = T x_u, y = T x_w | H(Tx_u + Tx_w) ≤ (e + δ) + (e + δ) − e; 2dust^8 ≤ dust^4; 2/N ≤ 1/G^100 | holds | none |
| 2.8 | #slots = 1/ε, n = 1, W = ε^101; fee ε^100 | 2·ε^(−1)·ε^10000·ε^(−101) = 2ε^9898 ≤ ε^16; wrong fee gives 2ε^(−2) | holds | none |
| 2.9(b), (c) | ℤ/4; w = N^10, width = n·G | residues 0, 1, 2, −1; w + width ≤ 2H^10 ≤ 1/ε | hold | R01 (the layer's sentence on PrismAPI) |
| 2.10(a) | i = 2N − 1, b = 1; b = N^10 | N^10/4 + 2N^9 + 1 ≤ (3/4)N^10; s^5/4 + 2N·s^6 ≤ (3/4)s^5 as 4N·s ≤ 1; (1 + 1/ε)·bulk ≤ ε^(−2)·bulk ≤ e^(N^10); room(N^10, 0) = (5/4)N^10 > face | holds | none |
| 2.10(c), (d) | n = 0, −1; 1/ε glyphs | side ≤ bulk/ε, fee ≤ dyefee/ε ≤ pagefee; Manuscript at (N^10, s^5) | hold | none |
| 2.12(a), (b) | b′ = b and b′ = b + ε^16 | 1 + e^(N^6 − N^8) ≤ e^(ε^16) iff N^8 − N^6 ≥ 16·log(1/ε); fails at b′ = b; (2/ε²)(2ε^8 + ε^16) = 4ε^6 + 2ε^14 ≤ dust^64 | hold | none |
| 3.13(a)–(c) | pad coupon without rolling; script with no demands | merits of a pad ≤ 0, so award ≤ 0 whatever the junk value; G^4 + 1/N ≤ M_I^4; M_I³ ≤ M_I^5 | hold | C04 |
| 3.14(a)–(g) | vol = M_I; kit without traffic | s^8·M_I ≤ dust; dust^64, dust^8 ≤ dust; rolling ⇔ traffic | hold | C03 |
| 3.16 | one demand with M_I noise keys | 1 + M_I ≤ M_I^5; award ≤ merit + dust^64 ≤ score + dust | holds | none |
| 4.17(d), 4.20 (13), (14) | d = d′; (d, d′) = (0, −1) | fee 0; fee leak; leak ≤ s^5 ≤ dust | hold | none |
| 4.18 | sign −1 against +1 | z_h = note_w − T_f note_z | holds | none |
| 4.19(a)–(d) | empty list | score ≤ S_d + c gives L·H(x) − 2L·mean − S_d − c ≤ ht(p) ≤ spent; ht(p) ≥ 0 gives spent ≥ 0 at every frame | holds | none |
| 4.20 against the sixteen clauses | clause by clause | (1)–(16) of SimultaneousFeasibilityOfPricesPartIII §2.6 matched to the route's sixteen items | holds | none |
| 5.22, 5.23 | τ = start{y}, G = 0; zero table; quiet lyric | p(y@(−1)) = −e(y); s² + 6s^5 ≤ s; ε^16 + 6s^5 ≤ s; 1 + 1 + 2 + 2 = 6 listening fees | hold | none |
| 5.24(a)–(e) | E′ = E; E(m′) = ∅ | Prices asks p ∈ convexHull(E(m′)); the other three kinds of ticket do not mention E; one ticket ≤ M | hold | none |

## Checks run

Dependency check:

```
depcheck: 138 roadmaps, 687 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProducts (#9034 at ecc04ee); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); SimultaneousArithmeticRealizationPartIV (#8832 at 25cad9e); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousArithmeticRealizationPartIII (#8995 at 0f121ac); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); SimultaneousFeasibilityOfPricesPartIV (#8871 at 28c2280)
sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. No Lean was run: the file has no declaration, so there was no signature to compare.

## Verified sound

- Declarations read: 0 (the Lean file is a module docstring and an empty namespace). Its import `Mathlib.Basic.Real.Basic` exists at the pinned Mathlib. The four headlines it names as not statable (5.24(c) with (b), (e); 5.24(d); 1.6(c) with 1.7(c); 4.20) are not statable: the pinned Tau Ceti has no theater, palette, trace or deck, and these carriers are those of roadmaps still in pull requests. No padding, no stand-in, no `set_option`, no `lemma`.
- Targets read: 24 sections, 77 clauses, all of the README and all of the Lean file.
- Checks tested: 43, all recomputed; none false, none vacuous (C01–C02 are about how three are written and what they cite).
- Sibling citations checked: 160 on Needs lines (table above), plus the prose claims that SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIV leave the composition of 5.24(d) to this part (both say so in their Scope sections), that Parts II–IV name this part's sections in their chains, and that the Shannon counterparts stand in the section "Entropy of products of independent labels in groups" that PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding (the second statement there is the counterpart of data processing, the first of the triangle, as the README says).
- Ownership: no sibling states hinges, steadiness, loot, publishing, ink, seals, posters, the trip, choruses or 5.24(d); no declaration name can clash, the file declaring none.
- Pinned declarations: `convexHull_mono` (`Mathlib/Analysis/Convex/Hull.lean`), `ZMod.valMinAbs` (`Mathlib/Data/ZMod/ValMinAbs.lean`), `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`) exist at the pin.
- Locators verified: 11. OAI26TSF Definition 5.24 (p. 80, line 3977), Theorem 9.6 (p. 228, line 11361), Lemma 9.7 with loss 2LC + δ_9 (p. 231, lines 11498–11508), Theorem 9.9 (p. 238, line 11824), Theorem 9.27 with n between e_99 and e_101, M = exp(d^0.001), d + g coordinates, at most M places of weight at most e_14 (p. 260, lines 12961–12975), Definitions 9.29 and 9.30, the passage on a linear image with v·n^(−0.8), and Section 9.5 (p. 262, lines 13043–13072), "One repetition count" with |S| ≤ M^5 (pp. 270–271, lines 13491–13513); OAI26BSD Proposition 3.43 (p. 63, line 3077); OAI26lib Gate/Curtain.lean, `relax` and `audience` (lines 20–45): `audience` takes the instances WAPI and PrismAPI and the hypothesis that every bank gives its contract, and its term goes through the play, Meets, readiness, the bank, the chorus and the voice, as the route of 5.24(b) says. The printed page numbers equal the page positions (running heads of pp. 261 and 271).
- Policy: `git diff --stat` shows only the package folder and its two reports; no pull-request number, process word, machine path or extraction line in the README or the Lean file; `additions.json` is empty and no gap is declared or left.
- Filed text: 25 numbered sections and 6 preamble paragraphs compared; departures: R01. (The filed route of section 14 cites "Part II §4(b)" for the traffic of an estate; SimultaneousArithmeticRealizationPartII §2.4(b) is about joint packets and does not state it, and the README cites PressureLawsAndTaggedPacketsPartIV §2.3(a), which does; the design's report records this, and I count it as the citation followed to the statement, not as a departure. Sections added beyond the filed text, 3.14(g), 4.18(b), 4.19(d), 4.20(b), 5.24(d) and 5.24(e), each stand beside the filed clause and follow from cited sections as their routes say.)

## Not verifiable

- Every citation of the parent SimultaneousArithmeticRealization (§§1.1, 1.2, 1.6, 2.7–2.11, 3.12–3.15, 4.16, 4.17, in the Conventions, the routes, the Dependencies paragraphs and the supplier contracts): the roadmap has no README on main, in an open pull request or in the board's packages (its package folder holds the filed text and reviews only), and it is not in the merge order. The earlier review's finding on this was answered "not actionable in this package"; the reason given there (the parent's acceptance and place in the order are the board's to decide) still describes the state I found, so I do not raise it again. It is under `## For the human reviewers`.
- OAI26lib beyond Gate/Curtain.lean: only that file's text is in the sources cache, so the locator lines of 1.1–5.23 (file and declaration names) and the statements "the library's term uses the house only through …" in 3.14, 4.18, 4.19 and 4.20 were not checked against the library.
- The claims about the planned consumers InterpolationAtRetainedPlaces (and Parts II–V) and RestrictionToSynchronizedIntervalsPartVIII: they have no README yet; their filed texts do name Audience and this part's realization theorem.

## Source issues

- none

Source independence: 8 passages compared with 3 sources (Theorem 9.27 and its data paragraph, Lemma 9.7, Definitions 9.29–9.30, the linear-image passage, the repetition-count passage, Proposition 3.43, the docstring of `audience`), none shared (longest common run 5 words, a formula's surroundings); largest share OAI26lib, the locator line of all 24 sections; contents compared with OAI26lib only through the folder names the README gives (Layer 1 draws on Gate/Hinge, 2 on Gate/Tag, 3 on Gate/Cash, Run and RunInitial, 4 on Gate/Trip, 5 on Gate/Trip, Gate/Encore and Curtain): the order of the layers is forced by the Needs lines (2.12 needs 1.3; 3.14 needs 1.6, 1.7 and 2.12; 4.17 needs 3.13; 5.21 needs 3.16 and 4.17); the library's own text and file list could not be read beyond one file.

Research link: 5.24 is the formal counterpart of Theorem 9.27 of OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (2026), which OpenAI, "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q" (2026), Proposition 3.43 cites; README Summary and both texts, read at those locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headline is `audience` in openai/math, EllipticRank/Gate/Curtain.lean (read), its manuscripts unrefereed OpenAI preprints of 2026. Field: mathematics (number theory). No source author matches the pull request's author.

## For the human reviewers

- **Not tested.** OAI26lib carries every section's locator; only Gate/Curtain.lean is in the sources cache, so wording and arrangement were compared with the library through that one file and the folder names the README gives.
- **Licence.** The README restates definitions and routes of the Lean library of openai/math (Apache-2.0 per the filed text, copyright line not filled in); `Suggested.lean` declares nothing, so no declaration is adapted from it.
- The parent SimultaneousArithmeticRealization, cited throughout, has no accepted text and no place in the merge order; its sections are kept off the Needs lines by a Conventions bullet (README line 40). Whether this part waits for the parent is the board's decision.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b0a9fcd53af542fca420590ad6d70d1373f597d8", "job": "RT-SimultaneousArithmeticRealizationPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
