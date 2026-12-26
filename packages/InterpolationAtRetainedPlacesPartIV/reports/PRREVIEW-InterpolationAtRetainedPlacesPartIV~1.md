# Review of InterpolationAtRetainedPlacesPartIV (pull request #9382 at c078345)
**Verdict:** accepted

**Summary.** Accepted, with no findings. In the 15 sampled sections and the four headline theorems, each statement matches its declaration in the collection's library, with the same hypotheses. Every supplier section cited exists and states what it is used for, and every Check and convention witness recomputes correctly. There are three small corrections: the description leaves out three prerequisites and states the end goals without the README's "from named inputs", and Downstream consumers overstates what Part V uses. There is one format note, on citations written without a section sign. Nothing is left for a human to decide.

## C01 — The description says that everything named in the README outside main and the merge order is a consumer, but HyperfiniteLengthCategories and its Parts II and III are prerequisites with no text in the repository

A maintainer reading the merge-order paragraph would expect this pull request to merge once InterpolationAtRetainedPlacesPartIII has. In fact it cannot resolve its citations until three more roadmaps reach the repository. Every layer cites HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII or HyperfiniteLengthCategoriesPartIII on its *Needs:* lines; 0.27, line 81, needs seven sections of Part III, from 2.4 to 3.14. None of the three is on main or in an open pull request. Each exists only as an accepted design, and I checked the cited ids against those designs. The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite", which is untrue of these three. A repair would replace that sentence with one naming them as prerequisites that must reach the repository before this roadmap can merge.

## C02 — The summary block of the description states the three arithmetic end goals without the README's qualification "from named inputs"

The block reads: "Interpolation at all retained places reaches, through InterpolationAtRetainedPlacesPartV, three results: elliptic curves over ℚ have completed L-functions with zeros on Re s = 1 … and rank equal to the order of vanishing". Read plainly, this asserts the Riemann hypothesis for these L-functions and the rank part of Birch–Swinnerton-Dyer. The README's Summary (line 3) says only that the collection's formal assemblies reach these results "from named inputs". A repair would put the same qualification into the block, for example "reaches from named inputs, through InterpolationAtRetainedPlacesPartV, three results".

## C03 — Downstream consumers says that InterpolationAtRetainedPlacesPartV uses the lamps of 5.19, but it does not

In the first bullet of Downstream consumers (line 951), the list of what Part V uses ends with "and the lamps of 5.19". At Part V's head, its supplier contract lists §§1.3, 2.6, 2.11, 3.13, 4.15–4.17 and 5.26 of this roadmap. 5.19 is not among them, and "lamp" occurs in Part V only in the name of a library file. Every other item in the bullet checks out. A repair would drop "and the lamps of 5.19", unless Part V is to cite 5.19 too.

## N01 — The *Needs:* lines and Dependencies paragraphs cite InterpolationAtRetainedPlaces and HyperfiniteLengthCategories (Parts I–III) without a section sign

The Conventions bullet "The family's suppliers" (line 33) explains this: for example, 1.1 (line 123) writes "InterpolationAtRetainedPlaces 2.6". House style asks for the sign, and an unsigned citation is not read when the cited sections are checked. InterpolationAtRetainedPlaces now has an open pull request, so its three ids (1.4, 2.6 and 4.15) could carry the sign now. The HyperfiniteLengthCategories citations can follow once those roadmaps reach the repository, and the Conventions sentence can then go. I checked all of these citations by hand; each resolves.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.27 second isomorphism theorem (headline, sample) | K² with two distinct lines Y, T; Y = T a line; library Sec/Crochet.lean | dim((Y⊔T)/T) = 2 − 1 = 1 = dim Y − dim(Y⊓T) = 1 − 0; Y = T: 0 = 1 − 1; (c) at Y = T: line → 0, not injective | holds; (c) needs Y ⊓ T = ⊥; access/enter carry (c) only, as stated | none |
| 1.1 boxes and blends, radix decoding (sample) | k = 1..11, w ∈ [−3, 8] in steps of 0.1 with 2e^w < 2^k; k = 2 at w = 0 and w = log 2 | 41601 integers c: valMinAbs(c mod 2^k) = c in all; replay(3) = −1, replay(2) = 2; 2e^(log 2) = 4 = 2²; 2 ≡ −2 (mod 4) | holds; strict inequality needed; Headroom.lean hypotheses identical | none |
| 1.1(c) entropy cap | IARP III §4.17(b) cap per voice; Blend.cap | per voice (w + 2)/n, summed over #T voices (IARP §2.6(a)) = #T·(w + 2)/n | supported | none |
| Conventions, two's complement versus least absolute residue | k = 1..7, every c with 2\|c\| < 2^k | both readings return c; they differ only at 2^(k−1) (k = 2: residue 2 ↦ +2, word 10 ↦ −2) | holds | none |
| 1.3(b) separation and its Checks | m = 55, u = w = 0, k = 12 and 11; m = 2 | log 55 = 4.00733 ≥ 4; 8.00733 ≤ 12·log 2 = 8.31777; 11·log 2 = 7.62462 < 8.00733; nine values in [−56, 56] distinct mod 4096; 1 + 2·0 = 1 = −1 + 2·1 | holds; hypotheses needed | none |
| 1.3(f) ⇒ hypotheses of 1.3(e) | 20000 random admissible (n, fold, log m, k, x, y) | n(x − fold) + 4 ≤ log m and max(n(x − fold), n(y − fold) + log m) + 4 ≤ k·log 2: 0 failures | holds | none |
| 2.5(c) 6·master + 2 ≤ widthTape | IARP II §§1.1(a), 5.28; HLC II §5.14(b)–(c) | master = v(R)², R = QS_(3·10^8); 12·master + 4 ≤ v(R)^j < Q_(5·10^8) = rolls ≤ 2·widthTape | holds | none |
| 2.6 width rule and scope law (sample) | Sec/NightSky.lean, eight declarations | Size x, y; Scored(M, u); ≲ at G; OK A with ≲ at sharp; 0 < m, logSize m ≈ x; all as in the README; strip_fits uses neither instance argument | matches | none |
| 2.6 Check, (g) is sharp | Size(x + y) | dim join ≤ dim axis(x + y) = unit·res(x + y) = unit·(res x + res y) = left side of (g) | equality | none |
| 2.7 last seat (sample) | n = 2, 3, 5, 10, 100; every n ≤ 10^5; Sec/LastSeat.lean | L = 2, 4, 7, 14, 144; L·log 2 + 1 = 2.38629, 3.77259, 5.85203, 10.70406, 100.81319 ≥ n; with base^rolls instead: n ≤ 1 | holds; rolls − 1 needed; instance arguments as in the library | none |
| 2.8(c) and its Checks | y = bar; A = 2·1 | tail(bar) = track(·)(v 0) = ⊥; ht(2·1) = log 2/n (RSS II §1.2 Check, p = 2); x + log 2/n ≲ x but > x | holds | none |
| 2.9 Check | K², Y = ⟨e₁⟩, T = ⟨e₂⟩ and ⟨e₁ + e₂⟩ | (3, 5) ↦ (3, 0) along e₂ and (−2, 0) along e₁ + e₂ | baste depends on T | none |
| 2.10 vertical maps and stub printing (sample) | Sec/VerticalStitch.lean, Sec/SectionSeal.lean; m = 1 | vx_map under Pass; radix has the hypotheses of RSS II §3.8(9); stub has permit false and other operations 0; at m = 1: x ≈ 0, dim V(x) = 0 | matches | none |
| 2.11 sections theorem (headline) | Sec/Sections.lean hem_bound, span | Bound fields ↔ unit_pos, 2.5(b) at the clamp, 2.5(b), IARP III §5.24(d), 2.6(f), 2.6(g); Span = Starry, scope law with Canopy, stub page | matches | none |
| 3.12(b) and Check | g = 0; PL V §1.2(d)–(e) at b = 0 | tOh = 0 gives heardEnt(id) ≤ crowd, which is ent x ≤ ent(x + z); Ruzsa: ent x + ent map(z, φ) ≤ ent(x + z) + ent flip(map(x, φ)), ent flip = ent | consistent | none |
| 3.13 benches and late desks (sample) | Bl/Backrow.lean, Bl/Chorale.lean | rows has basis {Late ∧ Off f}; NeBot needs OffBook; tickets, pairs, off_all need a G-small I and legal families | matches | none |
| 3.14 no doubling; reflection (sample) | Bl/Feedback.lean; g = 0 | noDoubling needs no OffBook; reflect needs OffBook; listen(d, 0) = 0 ≲ 0 and ZeroCue(0) | matches | none |
| 4.15 colours at a desk (sample) | Bl/Wash.lean, Bl/ExitMusic.lean | wash under PrismAPI; washed_out under PrismAPI, WAPI and Laws with finite I, Reach, Curtained: tOh ≤ #T·(1/n) | matches | none |
| 4.16 colours on a bench (sample) | (master, n) = (4, 1), (4, 3), (9, 2), (100, 7); Bl/Amplifier.lean | w + 2 = 26 ≤ 26, 74 ≤ 78, 110 ≤ 112, 4202 ≤ 4214; log 2 + w < w + 2; Mild differences at 5·loud + 1 ≤ 6·loud | holds, with equality at n = 1 | none |
| 4.18 detection (sample) | Bl/Mortal.lean; I empty | PrismAPI, WAPI, OffBook, G-small hyperfinite I, apart Spot slots; listen ≤ strings·(1/n); I = ∅ forces x = 0, axis 0 = ⊥ | matches | none |
| 5.19 Checks | band (1, 2) with t = 1; thickness 2·bar | μ = 0.69315 < 1 = t; 2·bar ≤ bar² (bar ≥ 2) but 2·bar > bar | Lamp strictly stronger than Spot | none |
| 5.21 Check | A = B = 0 | br(s, 0) = 2·br(s, 0) gives 0; dim X(s) = unit·res(log 2) > 0 | not bijective; Full needed | none |
| 5.22 joint evaluation (sample) | Bl/AllCast.lean; I empty; one lamp at x = μ_s; res x > res μ_s | x_dim_sum without WAPI; reach_rank needs x ≤ Σμ; 0 = unit·min(res x, 0); rank ev(s, x) = unit·res μ_s < dim V(x) | matches; both clauses of (b) need x ≤ Σμ, as corrected | none |
| 5.23 cold printing (sample) | Bl/Jazz.lean; band (1, 2), t = 1, split at 3/2 | wise: self, trans and split through split_bijective; μ_fore + μ_aft = 0.40547 + 0.28768 = 0.69315 = μ_s | matches | none |
| 5.24 masks (sample) | Bl/FullHouse.lean; X = Y = K with the graph of 2x; T = K × K; X = 0 with no sample | 0 + 1 ≤ 1 gives R = T; 1 + 1 = 2 > 1; 0 + 0 ≤ 1 but R ≠ T | matches; sample(0) needed | none |
| 5.25 carts (sample) | Bl/InkCart.lean, Bl/ReturnTickets.lean, Bl/SoloLane.lean; the empty cart | castCart_zone and castCart_dim need no WAPI; target_lane and target_vert need Starry and WAPI; empty cart: targetCart = castBox × ker ev | matches | none |
| 5.26 cold-slot theorem (headline, sample) | Bl/Guard.lean, blues | PrismAPI, WAPI, OffBook; Span and NilSale give Colored(jazz p); six fields ↔ IARP III §5.25(b) clauses 1–5 | matches | none |
| 5.28 every run with OffBook (headline) | PL III §§3.8, 4.9(d); IARP II §5.32 | PrismAPI and WAPI hold; NilSale under OffBook and PrismAPI; 2.11, then 5.26, give Colored(jazz p) | holds | none |
| Summary versus description (C02) | README line 3; summary block of the description | README: reached "from named inputs"; block: stated without qualification | the block overclaims | C02 |
| Downstream consumers (C03) | supplier contract at Part V's head | §§1.3, 2.6, 2.11, 3.13, 4.15–4.17, 5.26; no 5.19; "lamp" only in a file name | out of date | C03 |

Supplier citations of the changed sections (all of them; the roadmap is new):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (accepted board design) | yes | clauses read |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | clauses read |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only) | yes (accepted board design) | yes | heading and contract line agree |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | clauses read |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted board design) | yes | clauses read |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted board design) | yes | clauses read |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted board design) | yes | clauses read |
| 1.1 | InterpolationAtRetainedPlaces 2.6 | yes (head) | yes | clauses read |
| 1.1 | InterpolationAtRetainedPlacesPartIII §§4.16, 4.17 and 5.20 | yes (head) | yes | clauses read |
| 1.1 | InterpolationAtRetainedPlacesPartII §2.11 | yes (head) | yes | heading and contract line agree |
| 1.1 | PressureLawsAndTaggedPackets §§1.7 and 2.5 | yes (head) | yes | heading and contract line agree |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (head) | yes | heading and contract line agree |
| 1.2 | InterpolationAtRetainedPlacesPartIII §§1.1, 4.17 and 5.20 | yes (head) | yes | partly read, rest by heading and contract |
| 1.2 | RestrictionSpacesOfStationsPartII §1.3 | yes (head) | yes | clauses read |
| 1.2 | RestrictionSpacesOfStations §§1.1 and 1.3 | yes (head) | yes | clauses read |
| 1.2 | ActivationOfProjectedProductsPartII §1.2 | yes (head) | yes | clauses read |
| 1.3 | InterpolationAtRetainedPlacesPartII §§3.17 and 5.29 | yes (head) | yes | heading and contract line agree |
| 1.3 | InterpolationAtRetainedPlacesPartIII §§4.17, 4.18, 5.20 and 5.22 | yes (head) | yes | partly read, rest by heading and contract |
| 1.3 | GlobalAndLocalRegisters §3.9 | yes (head) | yes | heading and contract line agree |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes (head) | yes | heading and contract line agree |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (head) | yes | heading and contract line agree |
| 2.4 | InterpolationAtRetainedPlacesPartII §§5.28, 5.29, 5.33 and 5.34 | yes (head) | yes | partly read, rest by heading and contract |
| 2.4 | InterpolationAtRetainedPlacesPartIII §§4.19, 5.21, 5.22 and 5.24 | yes (head) | yes | clauses read |
| 2.4 | RestrictionSpacesOfStationsPartIII §2.7 | yes (head) | yes | heading and contract line agree |
| 2.4 | GlobalAndLocalRegisters §5.13 | yes (head) | yes | clauses read |
| 2.4 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | clauses read |
| 2.4 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | clauses read |
| 2.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 2.5 | InterpolationAtRetainedPlacesPartII §§1.1, 1.9, 5.28 and 5.33 | yes (head) | yes | partly read, rest by heading and contract |
| 2.5 | InterpolationAtRetainedPlacesPartIII §§5.22 and 5.24 | yes (head) | yes | clauses read |
| 2.5 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | clauses read |
| 2.5 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | clauses read |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted board design) | yes | clauses read |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted board design) | yes | heading and contract line agree |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted board design) | yes | clauses read |
| 2.5 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | clauses read |
| 2.5 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 2.6 | InterpolationAtRetainedPlacesPartII §§5.28 and 5.33 | yes (head) | yes | clauses read |
| 2.6 | InterpolationAtRetainedPlacesPartIII §§1.1, 3.11 and 5.24 | yes (head) | yes | partly read, rest by heading and contract |
| 2.6 | RestrictionSpacesOfStations §1.7 | yes (head) | yes | heading and contract line agree |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | clauses read |
| 2.6 | RestrictionSpacesOfStationsPartII §1.3 | yes (head) | yes | clauses read |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.7 | yes (head) | yes | heading and contract line agree |
| 2.6 | RestrictionSpacesOfStationsPartV §2.9 | yes (head) | yes | clauses read |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted board design) | yes | clauses read |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted board design) | yes | heading and contract line agree |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | clauses read |
| 2.6 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 2.7 | InterpolationAtRetainedPlacesPartII §§1.1, 1.9, 2.11 and 5.28 | yes (head) | yes | partly read, rest by heading and contract |
| 2.7 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (head) | yes | clauses read |
| 2.7 | GlobalAndLocalRegisters §5.13 | yes (head) | yes | clauses read |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | clauses read |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (accepted board design) | yes | clauses read |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | clauses read |
| 2.7 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | clauses read |
| 2.8 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | clauses read |
| 2.8 | RestrictionSpacesOfStationsPartII §1.4 | yes (head) | yes | heading and contract line agree |
| 2.8 | RestrictionSpacesOfStationsPartV §2.9 | yes (head) | yes | clauses read |
| 2.8 | RestrictionSpacesOfStations §§5.18 and 5.19 | yes (head) | yes | heading and contract line agree |
| 2.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted board design) | yes | clauses read |
| 2.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted board design) | yes | clauses read |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | clauses read |
| 2.8 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and contract line agree |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (accepted board design) | yes | clauses read |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only) | yes (accepted board design) | yes | heading and contract line agree |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | clauses read |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted board design) | yes | clauses read |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | clauses read |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted board design) | yes | clauses read |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted board design) | yes | clauses read |
| 2.9 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and contract line agree |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | heading and contract line agree |
| 2.10 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | clauses read |
| 2.10 | RestrictionSpacesOfStationsPartII §1.4 | yes (head) | yes | heading and contract line agree |
| 2.10 | RestrictionSpacesOfStationsPartII §1.5 | yes (head) | yes | heading and contract line agree |
| 2.10 | RestrictionSpacesOfStationsPartII §2.7 | yes (head) | yes | heading and contract line agree |
| 2.10 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | clauses read |
| 2.10 | RestrictionSpacesOfStationsPartV §2.9 | yes (head) | yes | clauses read |
| 2.10 | RestrictionSpacesOfStations §5.19 | yes (head) | yes | heading and contract line agree |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted board design) | yes | clauses read |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted board design) | yes | clauses read |
| 2.10 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and contract line agree |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | heading and contract line agree |
| 2.11 | InterpolationAtRetainedPlacesPartII §5.28 | yes (head) | yes | clauses read |
| 2.11 | InterpolationAtRetainedPlacesPartIII §§5.21 and 5.24 | yes (head) | yes | clauses read |
| 2.11 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | clauses read |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 3.12 | InterpolationAtRetainedPlacesPartIII §§5.20 and 5.22 | yes (head) | yes | clauses read |
| 3.12 | GlobalAndLocalRegisters §3.9 | yes (head) | yes | heading and contract line agree |
| 3.12 | PressureLawsAndTaggedPackets §§1.7, 1.9, 2.3 and 2.5 | yes (head) | yes | heading and contract line agree |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 2.3 | yes (head) | yes | heading and contract line agree |
| 3.12 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | yes (head) | yes | partly read, rest by heading and contract |
| 3.13 | InterpolationAtRetainedPlacesPartII §§5.28, 5.29 and 5.34 | yes (head) | yes | partly read, rest by heading and contract |
| 3.13 | InterpolationAtRetainedPlacesPartIII §§5.20 and 5.21 | yes (head) | yes | clauses read |
| 3.13 | GlobalAndLocalRegisters §§3.8, 3.9 and 5.13 | yes (head) | yes | partly read, rest by heading and contract |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | clauses read |
| 3.13 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and contract line agree |
| 3.13 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | heading and contract line agree |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted board design) | yes | heading and contract line agree |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (accepted board design) | yes | clauses read |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (accepted board design) | yes | clauses read |
| 3.13 | PressureLawsAndTaggedPackets §1.9 | yes (head) | yes | heading and contract line agree |
| 3.13 | PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 (for the Checks only) | yes (head) | yes | heading and contract line agree |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 3.14 | InterpolationAtRetainedPlacesPartII §5.28 | yes (head) | yes | clauses read |
| 3.14 | InterpolationAtRetainedPlacesPartIII §§5.21 and 5.22 | yes (head) | yes | clauses read |
| 3.14 | PressureLawsAndTaggedPackets §1.8 | yes (head) | yes | heading and contract line agree |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes (head) | yes | heading and contract line agree |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted board design) | yes | clauses read |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | clauses read |
| 4.15 | InterpolationAtRetainedPlaces 1.4 | yes (head) | yes | clauses read |
| 4.15 | InterpolationAtRetainedPlaces 2.6 | yes (head) | yes | clauses read |
| 4.15 | InterpolationAtRetainedPlacesPartII §3.17 | yes (head) | yes | heading and contract line agree |
| 4.15 | InterpolationAtRetainedPlacesPartIII §§4.15, 4.16, 4.17, 4.18, 5.20 and 5.21 | yes (head) | yes | partly read, rest by heading and contract |
| 4.15 | GlobalAndLocalRegisters §3.9 | yes (head) | yes | heading and contract line agree |
| 4.15 | PressureLawsAndTaggedPackets §§1.9, 2.1 and 2.5 | yes (head) | yes | partly read, rest by heading and contract |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (head) | yes | heading and contract line agree |
| 4.16 | InterpolationAtRetainedPlacesPartII §§5.28, 5.29 and 5.33 | yes (head) | yes | partly read, rest by heading and contract |
| 4.16 | InterpolationAtRetainedPlacesPartIII §1.1 | yes (head) | yes | heading and contract line agree |
| 4.16 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | clauses read |
| 4.16 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | clauses read |
| 4.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 4.17 | InterpolationAtRetainedPlacesPartII §§5.28, 5.33 and 5.34 | yes (head) | yes | partly read, rest by heading and contract |
| 4.17 | InterpolationAtRetainedPlacesPartIII §§4.19 and 5.24 | yes (head) | yes | clauses read |
| 4.17 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | clauses read |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | clauses read |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 4.18 | InterpolationAtRetainedPlacesPartII §§5.28, 5.33 and 5.34 | yes (head) | yes | partly read, rest by heading and contract |
| 4.18 | InterpolationAtRetainedPlacesPartIII §§4.15 and 5.24 | yes (head) | yes | partly read, rest by heading and contract |
| 4.18 | RestrictionSpacesOfStations §1.6 | yes (head) | yes | heading and contract line agree |
| 4.18 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and contract line agree |
| 4.18 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | heading and contract line agree |
| 4.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted board design) | yes | heading and contract line agree |
| 4.18 | HyperfiniteLengthCategoriesPartII 4.10 | yes (accepted board design) | yes | heading and contract line agree |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | yes (head) | yes | clauses read |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 5.19 | InterpolationAtRetainedPlacesPartII §§5.28 and 5.33 | yes (head) | yes | clauses read |
| 5.19 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (head) | yes | clauses read |
| 5.19 | RestrictionSpacesOfStationsPartII §1.1 | yes (head) | yes | clauses read |
| 5.19 | RestrictionSpacesOfStationsPartII §1.4 | yes (head) | yes | heading and contract line agree |
| 5.19 | RestrictionSpacesOfStationsPartII §5.19 | yes (head) | yes | clauses read |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes (head) | yes | heading and contract line agree |
| 5.19 | RestrictionSpacesOfStationsPartV §2.9 | yes (head) | yes | clauses read |
| 5.19 | PressureLawsAndTaggedPackets §2.1 | yes (head) | yes | clauses read |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 5.20 | InterpolationAtRetainedPlacesPartII §§5.28 and 5.33 | yes (head) | yes | clauses read |
| 5.20 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (head) | yes | clauses read |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | clauses read |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted board design) | yes | clauses read |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (accepted board design) | yes | clauses read |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | clauses read |
| 5.20 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and contract line agree |
| 5.20 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | heading and contract line agree |
| 5.20 | PressureLawsAndTaggedPackets §2.1 | yes (head) | yes | clauses read |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 5.21 | InterpolationAtRetainedPlacesPartII §§5.28 and 5.33 | yes (head) | yes | clauses read |
| 5.21 | RestrictionSpacesOfStationsPartII §1.2 | yes (head) | yes | clauses read |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted board design) | yes | clauses read |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted board design) | yes | clauses read |
| 5.21 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | clauses read |
| 5.21 | PressureLawsAndTaggedPackets §2.1 | yes (head) | yes | clauses read |
| 5.21 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 5.22 | InterpolationAtRetainedPlacesPartII §5.28 | yes (head) | yes | clauses read |
| 5.22 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and contract line agree |
| 5.22 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | heading and contract line agree |
| 5.22 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted board design) | yes | heading and contract line agree |
| 5.22 | HyperfiniteLengthCategoriesPartII 4.10 | yes (accepted board design) | yes | heading and contract line agree |
| 5.22 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | heading and contract line agree |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | clauses read |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted board design) | yes | clauses read |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted board design) | yes | heading and contract line agree |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted board design) | yes | heading and contract line agree |
| 5.22 | RestrictionSpacesOfStations §1.6 | yes (head) | yes | heading and contract line agree |
| 5.22 | PressureLawsAndTaggedPackets §2.1 | yes (head) | yes | clauses read |
| 5.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 5.23 | InterpolationAtRetainedPlaces 4.15 | yes (head) | yes | heading and contract line agree |
| 5.23 | InterpolationAtRetainedPlacesPartII §§5.28 and 5.33 | yes (head) | yes | clauses read |
| 5.23 | RestrictionSpacesOfStations §1.6 | yes (head) | yes | heading and contract line agree |
| 5.23 | RestrictionSpacesOfStationsPartII §2.7 | yes (head) | yes | heading and contract line agree |
| 5.23 | RestrictionSpacesOfStationsPartII §3.8 | yes (head) | yes | clauses read |
| 5.23 | RestrictionSpacesOfStationsPartII §3.9 | yes (head) | yes | clauses read |
| 5.23 | RestrictionSpacesOfStationsPartII §5.19 | yes (head) | yes | clauses read |
| 5.23 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and contract line agree |
| 5.23 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | heading and contract line agree |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes (head) | yes | clauses read |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 5.24 | InterpolationAtRetainedPlacesPartII §5.28 | yes (head) | yes | clauses read |
| 5.24 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (head) | yes | clauses read |
| 5.24 | RestrictionSpacesOfStationsPartII §3.13 | yes (head) | yes | clauses read |
| 5.24 | HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only) | yes (accepted board design) | yes | heading and contract line agree |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | clauses read |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (accepted board design) | yes | clauses read |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | clauses read |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted board design) | yes | clauses read |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes (head) | yes | clauses read |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 5.25 | InterpolationAtRetainedPlacesPartII §§5.28, 5.29, 5.32 and 5.33 | yes (head) | yes | partly read, rest by heading and contract |
| 5.25 | InterpolationAtRetainedPlacesPartIII §§5.24 and 5.25 | yes (head) | yes | clauses read |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.8 and 2.9 | yes (head) | yes | heading and contract line agree |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | clauses read |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (accepted board design) | yes | clauses read |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | clauses read |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted board design) | yes | heading and contract line agree |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted board design) | yes | heading and contract line agree |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted board design) | yes | heading and contract line agree |
| 5.25 | PressureLawsAndTaggedPackets §2.1 | yes (head) | yes | clauses read |
| 5.25 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 5.26 | InterpolationAtRetainedPlacesPartII §§5.28, 5.32 and 5.33 | yes (head) | yes | partly read, rest by heading and contract |
| 5.26 | InterpolationAtRetainedPlacesPartIII §§5.24 and 5.25 | yes (head) | yes | clauses read |
| 5.26 | RestrictionSpacesOfStationsPartIII §2.9 | yes (head) | yes | heading and contract line agree |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | yes (head) | yes | clauses read |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (head) | yes | clauses read |
| 5.28 | PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9 | yes (head) | yes | clauses read |
| 5.28 | InterpolationAtRetainedPlacesPartII §§5.28 and 5.32 | yes (head) | yes | partly read, rest by heading and contract |
| 5.28 | InterpolationAtRetainedPlacesPartIII §§5.24 and 5.25 | yes (head) | yes | clauses read |

Downstream use: sections theorem 2.11 with 5.28(a) (a field of Part V's hall), 7 clauses: run → IARP III §5.21; OffBook → IARP II §5.28; PrismAPI → PL III §§3.7–3.8; Bound → 2.8 via 2.5, 2.6; Starry → IARP III §5.24(b) via 2.6(c); scope law with Canopy at rolls → IARP III §3.11(a), IARP II §1.9 via 2.6(e), 2.7(d); a printing with SectionPage → RSS II §3.8 via 2.10(c)–(d).
Downstream use: cold-slot theorem 5.26 with 5.28(b) (a field of Part V's hall), 8 clauses: Span → IARP III §5.24(c); NilSale → IARP II §5.32; WAPI → PL §2.1, PL III §4.9(d); jazz → 5.23(b); three pages → RSS II §§3.8, 3.9, 5.19(a) via 5.23(c); Sale → RSS III §2.9(c) via 5.25(c), IARP III §5.25(d); graph and cart zones → IARP III §§5.24(e), 5.25(a) via 5.20(d), 5.25(c); MM → RSS II §3.13 via 5.24(c).
Downstream use: coloured printing 5.28(c) (the coloured printing Part V's 5.23 takes), 3 clauses: the printing of Span → 5.28(a); NilSale → IARP II §5.32; Colored → IARP III §5.25(b) via 5.26.

Overlap check: read InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartV, InterpolationAtRetainedPlacesPartII, RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlaces; nothing shared. Part III's graph criterion (its 2.29: dim R ≤ dim X ≤ dim dom R) is another statement from 5.20(c) and 5.24(a). RestrictionSpacesOfStationsPartIII §§1.3(a) and 1.5(a) run in the opposite direction, as Scope says. Part V cites only ids that this roadmap defines. Suggested.lean declares no name, so no fully qualified name can collide. HyperfiniteLengthCategoriesPartIII's design does not state the second isomorphism theorem; 0.27 is the planned addition, stated here with its home named.

- Source locators: all 15 sampled sections plus 2.11, against 30 files of OAI26lib at 25d68c0 (every declaration name in their Locators lines found; no `sorry`, `axiom` or `admit`); 16 OAI26TSF locators matched to page positions pp. 171–409.
- Library declarations opened at the Mathlib pin, each agreeing with its contract line: `ZMod.valMinAbs_spec` (Mathlib/Data/ZMod/ValMinAbs.lean), `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean), `Filter.atTop_neBot` and `Filter.eventually_atTop` (Mathlib/Order/Filter/AtTopBot/Basic.lean), `Matrix.mulVec_injective_iff_isUnit` (Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean), `LinearMap.quotientInfEquivSupQuotient` (Mathlib/LinearAlgebra/Isomorphisms.lean), `Chebyshev.isEquivalent_theta_id` (Mathlib/NumberTheory/LSeries/WeakPNT.lean).
- Cross-roadmap citations: 217 *Needs:* items, 92 distinct (roadmap, section) pairs, all found (12 roadmaps at their open heads, HyperfiniteLengthCategories I–III in accepted designs); 44 sections read clause by clause; the Scope's further ids (ObstructionToMixingPartIII §6.21, SimultaneousArithmeticRealizationPartV §5.24, SimultaneousNearMinimizers §4.21, GlobalAndLocalRegisters §5.15, HyperfiniteLengthCategoriesPartV §1.2) found.
- Automatic checks: all passed at this head. My reruns: dependency check `depcheck: 168 roadmaps, 951 edges, 0 problem(s)`; section check `sections: 0 finding(s)`; no gap, no change outside the folder.
- Elaboration: `lake env lean` on Suggested.lean prints nothing. It declares no name, so there was nothing to compare with `#check`. Its docstring names the four headlines (2.11 with 5.28(a), 5.26 with 5.28(b), 5.28(c), 0.27) as not statable, and correctly: their carriers are roadmap objects that no pinned library declares.
- Filed text: 35 sections compared; departures: none. §22 is carried as corrected by F01 of the board's design review, and I checked that correction; 5.22's Check "Beyond the critical width" exhibits it.
- metadata.toml: `topic = "math.NT"`, `core = true`, consistent with the family.

Source independence: 21 passages compared with 2 sources (the 15 sampled sections and 0.27 against OAI26lib's statements and docstrings; Comparisons (1), (4) and (5) and the §15.2 paragraphs against OAI26TSF pp. 399 and 407–409), none shared beyond forced mathematical phrases; largest share OAI26lib, 54 of 79 source locators; contents compared with OAI26lib's import order under Ambient/Sections and Ambient/Blues: the layers follow the dependency order that the Needs lines force, the order of OAI26TSF §15 is not followed, and the roadmap departs from that section's route by design (Comparisons (1)–(9)).
Research link: Layers 2 and 5 prove the two contracts that InterpolationAtRetainedPlacesPartV's form of interpolation at all retained places (OAI26TSF Theorem 15.1, p. 399; OpenAI, 2026) takes as fields. That preprint uses the theorem toward finiteness of Tate–Shafarevich groups. This rests on the README's Summary and on OAI26TSF §15, not on refereed literature.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the tests of published, personal and important mathematics for OAI26lib (openai/math, Ambient/Sections and Ambient/Blues, 30 files read) and OAI26TSF; field: number theory, mathematics; no cited author or owner matches CBirkbeck.

## Not verifiable

- HyperfiniteLengthCategories and its Parts II and III have no text on main or in an open pull request. Their cited sections were checked against the accepted designs, whose ids could still move.
- OAI26lib files for unsampled sections (1.2, 1.3, 2.4, 2.5, 2.8, 2.9, 3.12, 4.17, 5.19–5.21) were not opened.
- The collection's Lean development was read as text, not built. The status "closed term" rests on reading for `sorry`, `axiom` and `admit`.

## Source issues

- none

## For the human reviewers

- none
