<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46328#issuecomment-8095328028 -->
Review (claude) of 9cd9df7

Verdict: accepted

**Source independence:** 21 passages compared with 2 sources, none shared; largest share OAI26lib, 28 of 28 locator lines; contents compared with the library's file order and with OAI26TSF chapter 15: independent, the order being forced by the Needs lines.

**Research link:** The sections and cold-slot theorems are the inputs of interpolation at all retained places, OpenAI (2026), OAI26TSF Theorem 15.1, which the collection's formal assemblies use towards zeros and rank of elliptic L-functions and finiteness of Tate–Shafarevich groups; this rests on the README's Summary and on the manuscript's chapter 15, not on a check of those assemblies.

**Scope:** in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the publication, personal-mathematics and fit tests for openai/math. The field is mathematics; Sections.span and Guard.blues carry the two principal targets. The generic isomorphism is standard linear-algebraic mathematics. The extra tape estimate and instance removal are derivations from that same development.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: it has no finding. The one finding of round 3 (the missing reach hypothesis in the second clause of 5.22(b)) is repaired in the README and in the plan, its four small corrections and its format note are applied, and the author's answer to the question on the Check of 3.13 is a correct derivation. The fifteen sampled sections agree with the library files at their locators, declaration by declaration. There is one small correction (four Needs lines omit supplier sections that their statements name) and no format note; neither blocks. The admission of InterpolationAtRetainedPlaces and its Parts II and III stays a question for the human reviewers.

## C01 — Four Needs lines omit sections of HyperfiniteLengthCategoriesPartIII that their own statements name.

An implementer who schedules from the Needs lines does not see these prerequisites, although no stated result is affected and each section is reached through another listed one.

- 0.27 and 2.9 open with "a length category at a scale G (HyperfiniteLengthCategoriesPartIII §2.4)" (0.27, line 64) and "Let C be a length category at G" (2.9, line 372); neither Needs line lists §2.4. The contract line for §2.4 covers this with the words "(2.7, 0.27 through 2.7)", where a reader cannot tell whether the second 2.7 is this roadmap's section or the supplier's.
- 5.20(a) states that a product of objects with den ⊥ has den ⊥, and the ribbon is a hull inside V(x) × V(y); products of objects are §3.10(b) of that roadmap ("The object X × Y has wire X.w × Y.w, with num and den the products"), which the Needs line of 5.20 does not list.
- 5.25 defines castCart as a hull (§3.9(d)), and its clause (c) speaks of the vertical part of a relation (§3.11) and of a kernel (§3.12); its Needs line lists only §§4.15–4.17 of that roadmap.

The smallest change would be to add §2.4 to 0.27 and 2.9, §3.10 to 5.20 and §§3.9, 3.11 and 3.12 to 5.25, each on the Needs line, in the layer's Dependencies and in the plan's prerequisites, and to add these users to the contract lines (replacing "0.27 through 2.7"). All four sections exist in that design with the content used.

## Questions for the author

None.

## Verified sound

I read the whole README (28 numbered sections), the plan (6 layers, 28 targets, 31 tests, 1 planned addition), the manifest and the filed text; ran the two prescribed checks; read 32 library files of OAI26lib at commit 25d68c0 whole (every file the fifteen sampled sections name, and Sec/Crochet.lean and Bl/Rebound.lean); checked the manuscript's printed pages; and opened the cited sections of the supplier texts named below. No maintainer's note was left for this roadmap.

The design keeps to the principles: every statement is for every run (or every plain sheets, every length category, every small legal family), suppliers are cited and not planned again, there is no algorithm, no copied passage, no machine path, no pull-request number and no process narrative. A design has no Lean file, so there is no sorried data and no `set_option` to find.

### The round-3 remarks

| Remark | State | Repaired passage |
| --- | --- | --- |
| F01, the second clause of 5.22(b) lacked `x ≤ Σ_i μ(u_i)` | repaired | 5.22(b), line 785: "With WAPI and I hyperfinite, let x ≤ Σ_i μ(u_i) (the internal sum). Then ev(u_i, x)p = 0 for every i gives p = 0; and, if moreover Strip y and x ≤ y, then unit·res x ≤ rank Π_i ev(u_i, y)." The plan's statement of 5.22 reads "for I hyperfinite and x ≤ Σ μ(u_i): … and unit·res x ≤ rank Π ev(u_i, y) for every y with Strip y and x ≤ y". OAI26lib Bl/AllCast.lean, reach_rank, has `(hy : Strip y) (le : x ≤ y) (reach : x ≤ hsum …)` with `hx : Strip x` included. |
| C01, Range and play attributed to Part III | repaired | 1.1: "Within(w, x_j) (the library's Range)"; 4.15: "drive(A) (the library's play)"; the scope list and the §4.17 contract line read "Within, Timbre, sing, drive and shades". The design of InterpolationAtRetainedPlacesPartIII has Within in its §4.17(b) and drive in its §4.17(c), and its Conventions say "the action of a branch family on songs (4.17(c)), which the library also calls play, is written drive(A)". |
| C02, RestrictionSpacesOfStations §1.1 missing from the contracts | repaired | "§1.1: the row height rowHt (1.2)". That section defines rowHt(A) = log⁺ N(A). |
| C03, "moderate at u" in the route of 2.6(f) | repaired | "overhead is moderate at the scale u of the station parameters (RestrictionSpacesOfStationsPartII §1.3(c)), hence at G, since u < G (RestrictionSpacesOfStations §1.7(c)) and moderate elements stay moderate at larger scales (HyperfiniteLengthCategoriesPartII §1.2(d))". The three cited clauses read: "overhead(z) … is ≥ 0 and moderate at u"; "⊥ < u < r < h < G ≤ sharp"; "Moderate at G implies moderate at every G′ ≥ G". §1.2 is now on the Needs line of 2.6, in the Dependencies and in the plan. |
| C04, §1.1 of HyperfiniteLengthCategoriesPartII missing from 2.5 | repaired | The Needs line of 2.5, the Dependencies of Layer 2 and the plan's prerequisites of 2.5 list §1.1. Its (a) reads "x ≺_g y when y ≼_g x fails", which is the step from 1 ≺ Q_(5·10^8) at Q_(3·10^8) to Q_(3·10^8)^i < Q_(5·10^8). |
| N01, the colours of RestrictionSpacesOfStationsPartVI | repaired | Conventions, line 51: "RestrictionSpacesOfStationsPartVI (clips; and dyes, tints, marks and paints, the colours of a fair boat of its §§2.5, 2.7 and 2.9, not those of 4.15–4.16 and 5.19)". Its headings are 2.5 "Dyes, hues and tints", 2.7 "Marks and tiles", 2.9 "Paints and plots". |
| Question on the Check of 3.13 | answered, and the answer is right | The Check now derives Off(d, 0): a constant c has ghost_j(wval c) = ghost_j(c)·1 because a symbol is a ℂ_p-algebra map (PressureLawsAndTaggedPackets §§1.3, 1.4), so the j-th entry of its projection to a positive cell U is ghost_j(c)·e_(F, p^j U)(1), and the unit law of §1.3 gives 0 because p^j U is again a positive cell, which does not contain 0 (§1.1: t·U is a cell for t > 0, and positive means inside {q₁ > a} with a > 0). Vanish of §1.9 asks exactly this at every positive cell. |

The repaired pattern of F01 (a hypothesis that governs one clause of a two-clause sentence only) was looked for again in 1.1(a), 1.3(a), 2.6(b), 2.8(b), 3.13(a), 4.15(a), (c), 4.16(a), 4.18(c), 5.19(a), 5.21(c) and 5.24(c): each clause carries its own hypotheses, and each agrees with its declaration where I read it (2.8(b) with dim_weld, weld and apart; 5.21(c) with ev_louder and ev_epi; 5.24(c) against the statements of 5.20 and 5.21). The names of C01 were looked for elsewhere: no "Range" or "play" naming the supplier's objects remains (ribbon_play on a locator line is a library declaration). The Needs lines were compared again with the statements; what that found is C01 above.

### Source sample

The author flags no locator as unverified. The fifteen sampled sections, each compared with its files read whole (Sec and Bl as in the README):

| Section | Declarations read | Result |
| --- | --- | --- |
| 1.1 | Sec/Headroom.lean: Box, Timbre, Blend, Box.mono, .neg, .add, .zero, .replay_record, .eq_of_record, Blend.mono, .neg, .add, .left, .right, .cap, .record_cap | (a)–(c) as stated; room is `2 * exp w < 2^k`; the cap is `card T * ((w + 2)/n)` under Laws and 0 ≤ w. |
| 1.3 | Sec/ZipNotes.lean: box_smul, Box.pack, separate; Sec/Audition.lean: released_blend; Sec/Concertino.lean: zip, hear_zip, hear_cap, hear_recover; Sec/ThroughSlot.lean: through | (a)–(f) with the same constants: u + 4 ≤ log m, max(…) + 4 ≤ k·log 2, the bound max(…) + 3/n under Budgeted and 0 ≤ span_f(a), the four hypotheses of through. |
| 2.4 | Sec/LinePress.lean: duet, smash, smash_eq, Scored, smash_rc, cube_print, cube_width, crash_limit, score_guard, scored_one, dim_ceiling, dim_zero | (a)–(d); crash_limit has Size x, a print of g at k, Scored and `width + u/n ≤ₐ x`. |
| 2.5 | Sec/ThroughSlot.lean: empty_cube_width, masterFits, clips, head_clear, pair_through; Sec/NightSky.lean: axis_dim | (a), (b); masterFits is `2 * master ≤ widthTape` under OffBook alone, so (c) is this roadmap's, as its locator line says. |
| 2.7 | Sec/LastSeat.lean: rolls_size, wire_cap, roll_pattern, roll_end, roll_tail, last_slot, seat_covers | (a)–(d); rolls_size needs no OffBook, wire_cap needs it, last_slot needs PrismAPI too; Canopy has the fields large, mod, zero, last, cap. |
| 2.8 | Sec/Hem.lean: Bound, track_pass, dim_weld, weld, apart, pad, pad_pos, pad_size, tail, legal_tail, Ready, ready, reserve; Sec/VerticalStitch.lean: reserve_red | Six fields in the README's order; Ready is internal with `x + ht A ≤ bar`; (a)–(c). |
| 3.13 | Bl/Backrow.lean, Bl/Chair.lean, Bl/Chorale.lean | The filter has the basic sets samples(f); univ from f = 0; properness under OffBook; Nonempty under PrismAPI and OffBook; tickets, pairs and off_all with legality. |
| 3.14 | Bl/TwoTracks.lean: prod_ent; Bl/Feedback.lean: listen, noDoubling, reflect | (a) without OffBook, (b) with it; the route (kernels of k and f compared by dimension) is the library's. |
| 4.15 | Bl/StageRight.lean, Bl/Wash.lean, Bl/Groove.lean, Bl/Headset.lean, Bl/ExitMusic.lean | wash and (a), (b) under PrismAPI; dye_sub with room `2·exp(w + 1) < 2^k`; washed_out under PrismAPI, WAPI and Laws with I a Fintype, bound `card T·(1/n)`. |
| 5.20 | Bl/Stalls.lean: hull_eq, den_prod, ribbon, deny, ribbon_zone, ribbon_dim, ribbon_play, ribbon_graph; Bl/Intermission.lean: castLine … ev_self | (a)–(d); castLine is 0 outside Lamp, Strip and Handy; res(s, t) = ev(t, μ_s). |
| 5.21 | Bl/ChorusLaws.lean, Bl/Louder.lean | (a)–(d); br_add and br_mul ask Handy of the sum and of the product; ev_epi asks μ_s ≤ y. |
| 5.22 | Bl/AllCast.lean: x_dim_sum, reach_only, reach_rank, concert, split_bijective | (a) without WAPI; (b) as repaired; (c); (d). |
| 5.23 | Bl/Jazz.lean: wise, jazz, club, kept_sections, club_ev_vx, club_cold, club_plus | 13 cold fields and 3 plus fields, proved from the declarations 5.23(c) names. |
| 5.25 | Bl/SoloLane.lean, Bl/InkCart.lean, Bl/ReturnTickets.lean | (a)–(c); solo_lane asks Print and Fit and gives an equality; castCart_zone and castCart_dim need no WAPI; sold_cart uses sold_out with the single lanes. |
| 5.26 | Bl/Guard.lean: club_sale, colored_jazz, blues | Eight fields of colored_jazz, the six conclusions; blues takes Span and NilSale and returns jazz(p). |

The manuscript's locators, read from the running heads of OAI26TSF: Theorem 15.1 and Definitions 15.2 and 15.3 on p. 399 (OAI26TSF lines 19906–19925), Definitions 15.5 and 15.6 on p. 400, §15.1.4 and Definition 15.8 on p. 401, and the three named paragraphs on pp. 407, 408 and 409 (OAI26TSF lines 20348, 20373, 20433).

### Adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) | k = 2, coordinate −1; coordinates 2 and −2 at w = log 2 | 2e^0 = 2 < 4; −1 ≡ 3, least absolute residue −1 (2·(−1) = −2 ∈ (−4, 4]). At w = log 2: 2e^w = 4 = 2^k, both record as 2. | holds; strictness needed | none |
| 1.1(c) | w = −3, x = 0; T empty | ent(0) = 0 against #T·(−3 + 2)/n < 0: false without w ≥ 0. T empty: 0 ≤ 0. | holds with w ≥ 0 | none |
| 1.3(b) | u = w = 0, m = 55, k = 12 and k = 11; m = 2 | log 55 = 4.00733 ≥ 4; 4.00733 + 4 = 8.00733 ≤ 12·log 2 = 8.31777; 11·log 2 = 7.62462 < 8.00733. m = 2: 1 + 2·0 = −1 + 2·1. | holds; both hypotheses needed | none |
| 1.3(f) | the reduction to (e) | n·x − 10 + 4 ≤ log m − 6; n·y + log m − 10 + 4 ≤ k·log 2 + 1 − 6 = k·log 2 − 5. | holds | none |
| 2.4(b), (d) | M = 1, u = 0, k = cubeKey x, a = here; x = 0 | dim(axis x ⊔ axis x) ≤ unit·res x. At 0: dim ≤ 0, so ⊥. | holds | none |
| 2.5(c) | bar = 2 | 12·4 + 4 = 52 ≤ 2^6 = 64 ≤ v(R)^6; then < rolls ≤ 2·widthTape, so 26 < widthTape, against 8 ≤ widthTape from masterFits. | holds | none |
| 2.5(a) hypotheses | fader = Ej_75 ≥ 2 | n·fold ≥ fader^10 ≥ 1024 ≥ 10. | holds | none |
| 2.6(f) route (changed) | overhead ≤ v(u)^a ≤ v(G)^a, n > v(G)^(a+m+1) | 2·overhead/n < 2·v(G)^(−m−1) ≤ v(G)^(−m). | tiny at v(G) | none |
| 2.7(b) | n = 3; base^rolls in place of base^(rolls−1) | ⌊3/0.693147⌋ = ⌊4.32809⌋ = 4; 3 ≤ 4·0.693147 + 1 = 3.77259. With rolls: n ≤ 1, false. | holds | none |
| 2.7(c) | 2.5(a) at (0, 1, base^(rolls−1)) | unit·0 + unit·res 1 ≤ dim(⊥ ⊔ image of axis 1) ≤ dim axis 1 = unit·res 1, so the kernel has dimension 0. | holds | none |
| 2.8(b), (c) | x = 0, m = 1; y = bar; y = 0 | v(0) = ⊥ (dim unit·res 0 = 0) and v y = v w for y ≈ w. tail(bar) is the image of v(0) = ⊥. tail(0) = v(bar) by the join at (0, bar, bar). | holds | none |
| 2.11, fields (2), (3) | x = bar + 1; x = −1 | clamped to bar: dim = unit·B; clamped to 0: 0 ≤ unit·B. | holds | none |
| 3.13(b) | a basic set of f with ZeroCue | 3.12(a) gives d with StepsTo, hence Off(d, f) and Late(d): the set is nonempty; two basic sets contain that of the pair. | proper | none |
| 3.13 Check (changed) | positive cell U ⊆ {1 < q₁ < 2}, p = 2, j = −1; the cell M_F | p^j U ⊆ {1/2 < q₁ < 1}, 0 ∉, e(1) = 0. On M_F, e(1) = 1: positivity is what is used. | holds | none |
| 3.14(b) | g = 0; the bench of lot(cubeKey 0) with pin 0 | listen = 0 ≲ 0 and 0(a_b) = 0. On that bench both sides of (a) are ≈ 0. | holds | none |
| 4.15(c) | k = 3, w = 0, coordinates 1 and −1; k = 2 | 2e = 5.44 < 8: 1 − (−1) = 2 replays to 2. At k = 2, 5.44 > 4: −2 records as 2 and replays to +2. | room needed | none |
| 4.16(b) | master = 4, n = 1 | w ≤ 24 gives w + 2 ≤ 26 ≤ k·log 2; log 2 + w < w + 2. | holds | none |
| 5.19 Checks | band (1, 2), t = 1; t = 2·bar | b = 2 ≤ 2a, so a slot; μ = 0.693147 < 1. 2·bar ≤ bar² and 2·bar > bar for bar ≥ 2. | holds | none |
| 5.20(a)–(c) | den ≠ ⊥; x = 0 | The hull's zone is R ⊔ den ≠ R unless den ≤ R. At x = 0 the bound of (b) is −unit·res μ_s ≤ 0 = dim ribbon, and castLine is the zero map out of the zero object. | holds; den = ⊥ needed | none |
| 5.21(b) | A = B = 0 | br(s, 0) = 2·br(s, 0) = 0 on X(s) of dimension unit·0.693147 > 0. | Full needed | none |
| 5.22(b) (changed) | one lamp, μ = log 2: x = y = 1; x = log 2, y = 1; I empty | x = y = 1: the hypothesis 1 ≤ 0.693147 fails, nothing is asserted (the old clause asserted unit·1 ≤ unit·0.693147). x = log 2: unit·0.693147 ≤ unit·min(1, 0.693147). I empty: x = 0, 0 ≤ 0. | holds | none |
| 5.22(c) | Σμ < x | (b) at x′ = Σμ (0 ≤ x′ < x ≤ bar, so Strip) and y = x gives unit·res Σμ ≤ rank; the upper bound by dimensions. | holds | none |
| 5.23(a) | band (1, 2) split at 3/2 | log(3/2) + log(4/3) = 0.693147 = log 2; fore.b = aft.a = 3/2, so apart. | holds | none |
| 5.24(a) | R = T = graph of x ↦ 2x on K; T = K × K; X = 0, Y = K, R = 0 × K, T = ⊥, no sample | 0 + 1 ≤ 1 and R = T. 1 + 1 > 1. 0 + 0 ≤ 1 with R ≠ T. | holds; sample(0) needed | none |
| 5.25(c) | f = 0 | Σ_i br(0)ev(a_i) = 0 = ev(b): targetCart = castBox × ker ev, vertical part ker ev. | holds | none |
| 5.26 | the six conclusions against Colored | Colored of InterpolationAtRetainedPlacesPartIII §5.25(b) has five items, the first joining the three pages and the sale: the same eight fields. | holds | none |
| 5.28 | PrismAPI and WAPI as propositions | A statement under a propositional hypothesis holds at its proof; NilSale is a theorem under OffBook and PrismAPI (InterpolationAtRetainedPlacesPartII §5.32). | holds | none |
| 0.27 | A = K²: two lines; Y = T; Y = 0 | 2 − 1 = 1 = 1 − 0. Y = T: 1 − 1 = 0 = 1 − 1, and the map of (c) goes from dimension 1 to 0. 0 = 0. | holds; (c) needs disjointness | none |
| Conventions witnesses | k = 2; n = 3; BooleanCircuitsAndBitArithmetic §4.2 | the residue of 2 replays to 2 (4 ∈ (−4, 4]); toInt of the word 10 is 2 − 4 = −2. | hold | none |

### Library declarations opened at the pins

Mathlib: `ZMod.valMinAbs_spec` (Mathlib/Data/ZMod/ValMinAbs.lean, under `[NeZero n]`); `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean, `a < ⌊a⌋₊ + 1`); `Filter.atTop_neBot` and `Filter.eventually_atTop` (Mathlib/Order/Filter/AtTopBot/Basic.lean); `Matrix.mulVec_injective_iff_isUnit` (Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean); `LinearMap.quotientInfEquivSupQuotient` (Mathlib/LinearAlgebra/Isomorphisms.lean, for submodules); `Chebyshev.tendsto_theta_div_atTop` (Mathlib/NumberTheory/LSeries/WeakPNT.lean). All exist with the content the contracts give. The pinned Tau Ceti has no run, axis, bench or cold slot map, and its only "length category" is the abelian notion of finite length (TauCeti/CategoryTheory/Abelian/HaradaSai.lean), which the Conventions set apart; "uses no declaration of the pinned Tau Ceti" is right.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 4.15 | InterpolationAtRetainedPlacesPartIII §4.17 | yes, board design | yes | Within and its four laws in (b); drive and the laws of shades in (c); the timbre cap (x + 2)/n. |
| 1.2 (contracts) | RestrictionSpacesOfStations §1.1 | yes, open head | yes | rowHt = log⁺ N. |
| 2.5 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 5.14 | yes, accepted board design | yes | ≺ as the failure of ≼; moderate = bounded by a standard power, closed under sums and products; 1 ≺ Q_j at Q_i for i < j; v(QS_i) equivalent to Q_i. |
| 2.5, 5.28 | InterpolationAtRetainedPlacesPartII §§1.1, 5.28, 5.32 | yes, board design | yes | R = QS_(3·10^8), rolls at index 5·10^8, bar = v(R), rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold; the NilSale theorem. |
| 2.6 | RestrictionSpacesOfStations §1.7; RestrictionSpacesOfStationsPartII §§1.2, 1.3; HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | u < r < h < G ≤ sharp, 1 ≺ T and T⁴ ≺ n at v(sharp); OK means integral entries, ht = ★rowHt/n; overhead moderate at u. |
| 3.13 (Check) | PressureLawsAndTaggedPackets §§1.1, 1.3–1.5, 1.9 | yes, open head | yes | cells and positivity; the unit law; ghost_j∘wval; proj; Vanish. |
| 5.19, 5.22 | RestrictionSpacesOfStations §1.6; InterpolationAtRetainedPlacesPartII §5.33 | yes | yes | b ≤ 2a, 0 < ℓ < 1, μ = tℓ, apartness; Spot, Size and Handy as the Checks of 5.19 use them. |
| 5.20, 5.26 | InterpolationAtRetainedPlacesPartIII §§5.24, 5.25 | yes, board design | yes | axis, Starry, Span, the cable floor, pairzone with its two bounds; cartzone, Colored, Guard, the cart floor and price. |
| 0.27, 5.20, 5.25 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9–3.14 | yes, accepted board design | yes | Needs lines: C01. |

The one planned addition, the second isomorphism theorem, has this roadmap as its supplier, because its owner HyperfiniteLengthCategoriesPartIII is not on main. The README states it as section 0.27, says that it belongs beside §3.14 of that roadmap, and lists it so in the contracts. It is general (any two zones of any length category at a scale), its route uses only the cited clauses, and no roadmap, Mathlib or Tau Ceti states it for zones: that design does not contain the phrase, and the open and merged roadmaps that do contain it speak of groups and modules. It is no gap.

Ownership against open work was searched by object (the cold slot maps and cart relations, trimming and the stub printing, benches and their filters, the two headline theorems): no roadmap on main or at an open head states any of them.

Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStations, GlobalAndLocalRegisters; nothing shared. Each names this family as a consumer of the sections cited here (RestrictionSpacesOfStationsPartIII gives Part IV its 2.7(a)–(b), 2.8 and 2.9(c); RestrictionSpacesOfStationsPartII says the family is to prove its section, cold and plus pages; RestrictionSpacesOfStationsPartVI takes those pages as hypotheses and keeps its own colours apart). The lists of closest roadmaps on main and by results are empty; no open pull request changes this roadmap or drops an id it cites, and main has no folder of this name.

### Dependency checks

```text
candidate: InterpolationAtRetainedPlacesPartIV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 155 roadmaps, 813 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The section check (pull-request numbers written without the number sign):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (PR 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (PR 8422 at 9924448); ActivationOfProjectedProductsPartII (PR 8982 at 63c359e); RestrictionSpacesOfStations (PR 9131 at 6d21986); RestrictionSpacesOfStationsPartII (PR 9230 at c369113); GlobalAndLocalRegisters (PR 9167 at e7d3cee); PressureLawsAndTaggedPacketsPartIII (PR 8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (PR 9112 at cd41dea); RestrictionSpacesOfStationsPartV (PR 9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (PR 8425 at aa68aba)
sections: 134 finding(s) against 8c829145cad8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 134 lines are UNRESOLVED with the reason "no roadmap has that name": HyperfiniteLengthCategoriesPartII 11, HyperfiniteLengthCategoriesPartIII 36, InterpolationAtRetainedPlaces 4, InterpolationAtRetainedPlacesPartII 37, InterpolationAtRetainedPlacesPartIII 46. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. None is a wrong citation: the cited ids I looked up exist in those designs. See "Not verifiable" for how each group is weighed. Inside the roadmap the order is sound: 0.27 feeds 2.9 and 2.10; 2.5(c) rests on supplier clauses only; Layer 3 uses nothing of Layer 2; 5.23 proves the pages from the maps of 5.20–5.22.

### Headlines and downstream use

The headline statements are the sections theorem (2.11), the cold-slot theorem (5.26), the coloured printing for every run with OffBook (5.28(c)) and the second isomorphism theorem (0.27). Each Summary bullet is a statement the layers make with the same hypotheses ("integral matrix" in the Summary is OK of RestrictionSpacesOfStationsPartII §1.2(b), which means integral entries). There is no `Suggested.lean` at this stage, so nothing to probe for padding. The statements below are those the Summary and the plan's consumers name.

Downstream use: sections theorem, 5 clauses: a run with OffBook → InterpolationAtRetainedPlacesPartII §5.28, InterpolationAtRetainedPlacesPartIII §5.21; Starry → 2.6(c); a scope law with Canopy at rolls → 2.6(e), 2.7(d); a printing with SectionPage → 2.10(c), (d); the six fields of Bound → 2.11(a).

Downstream use: cold-slot theorem, 8 clauses: Span → 2.11; NilSale → InterpolationAtRetainedPlacesPartII §5.32; jazz(p) → 5.23(b); the three pages → 5.23(c); Sale → 5.25(c) with InterpolationAtRetainedPlacesPartIII §5.25(d); the graphs of ev and br → 5.20(d); the cart zone → 5.25(c); the MM inclusion → 5.24(c).

Downstream use: coloured printing for every run with OffBook, 4 clauses: PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.8; WAPI → its §4.9(d); Span and Guard → 5.28(a), (b); NilSale → InterpolationAtRetainedPlacesPartII §5.32.

Completeness: every section has its hypotheses, a Needs line, a locator line and a status; every layer ends with Examples and Dependencies; the Checks I evaluated (all those of the sampled sections and of 0.27, 2.9, 2.10 and 5.24) are true and can fail for a wrong variant. No layer is named after a source's chapter and the README does not say that it follows a source.

### Filed text

The specification is the filed text of board issue 41811, sections 1 to 26 with its unnumbered scope, statuses and manuscript paragraphs. Each of the 26 sections was compared with its section here: hypotheses, constants, clause letters, numbered fields and statuses are carried; the renamings (pad to stepPow, the bench predicate Pass to Steps, res of slots to resX, Range and play to the supplier's Within and drive) are declared; citations follow the suppliers' present ids. Section 22(b) is carried as corrected by the round-3 finding F01 (the repair's row `corrected: F01`, which I checked against that finding and against the library); section 8(c)'s citation of step is corrected to the section that defines it, as the design report lists. The end goal of the filed motivation opens the Summary.

Filed text: 26 sections compared; departures: none.

### Beyond the filed text

The general theorem 0.27, the tape estimate 2.5(c), the assembly 5.28 without instance arguments, the Checks and convention witnesses (now with the derivation in the Check of 3.13), and the supplier contracts. All were checked above; none is unsourced.

### Source independence, research link and scope

Wording was compared at the fifteen sampled sections and at six further passages: 0.27 and 2.9 against the docstrings of Sec/Crochet.lean, 3.12 against Bl/Rebound.lean, 2.6(g) against Sec/NightSky.lean, and the comparisons (1) and (4) of the scope against OAI26TSF Definitions 15.2 and 15.5 (OAI26TSF lines 19918–19924 and 19970–19976). The library's docstrings are one-line glosses and the README's sentences are its own; what is shared is formulas and names (the side ⌈exp(nw)⌉, B_w/K_w). No table, figure or list is taken over.

All 28 locator lines cite OAI26lib; OAI26TSF is cited for comparisons only. A formal library has no table of contents; its files stand in import order, and the sections here follow the same order because the Needs lines force it (1.1 → 1.2 → 1.3 → 2.4 → 2.5 → 2.6 → 2.7; 2.8 and 0.27 → 2.9 → 2.10 → 2.11; 3.12 → 3.13 → 3.14; 4.15 → … → 4.18; 5.19 → … → 5.26). The six layers are named by their mathematics and group the files of two directories; Layer 0 is the roadmap's own. Against the manuscript's chapter 15 (statement, sections, restriction to bands, equations, proof) the layers do not map one to one.

Source independence: 21 passages compared with 2 sources, none shared; largest share OAI26lib, 28 of 28 locator lines; contents compared with the library's file order and with OAI26TSF chapter 15: independent, the order being forced by the Needs lines.

Research link: The sections and cold-slot theorems are the inputs of interpolation at all retained places, OpenAI (2026), OAI26TSF Theorem 15.1, which the collection's formal assemblies use towards zeros and rank of elliptic L-functions and finiteness of Tate–Shafarevich groups; this rests on the README's Summary and on the manuscript's chapter 15, not on a check of those assemblies.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the publication, personal-mathematics and fit tests for openai/math. The field is mathematics; Sections.span and Guard.blues carry the two principal targets. The generic isomorphism is standard linear-algebraic mathematics. The extra tape estimate and instance removal are derivations from that same development.

## Not verifiable

- **Admission of InterpolationAtRetainedPlaces and its Parts II and III.** None of the three is in the merge order, on main or in an open roadmap pull request, so the 87 unresolved lines that name them cannot clear from inside this folder. Their designs are readable on the board, and every id cited here that I looked up exists there with the content used; but they are not accepted, and their ids and names can still move. The round-1 finding on this was settled as not actionable in this package; the reason holds and the finding is not raised again.
- **Lean elaboration:** not available (this lane does not elaborate). There is no `Suggested.lean` at the design stage; the library files were read as text and nothing was built.
- **The T2 comparisons of scales** that the library closes by its scale tactic (s.t ≤ bar for live and plus slots in 5.19(a), the reach of 4.18(a), the tape bounds inside 2.6(g)) were not re-derived beyond 2.5(c); the statuses say so.
- **The library files of the unsampled sections** (Polyphony, SectionSeal, Sections, Dyestuff, Amplifier, Echo, Playback, Chorister, Mortal, MapLight, MarkerInk, FullHouse, CoverCharge) were not reopened this round; the earlier rounds read them, and their tables carry computed values.

Automatic checks set aside as false positives: the 47 unresolved lines of the section check that name HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII. Both roadmaps are in the merge order above this one and have accepted designs on the board, which I opened; the check reads only main and open roadmap pull requests, and these lines clear when those two open theirs.

## Source issues

- none

## For the human reviewers

- InterpolationAtRetainedPlaces and its Parts II and III, which this roadmap cites 87 times on Needs lines, are board designs not yet accepted and absent from the merge order; this design can be placed only after they are admitted.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9cd9df7ca1c0b105c9a503ca7fac667b87e2e3bd", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartIV~4", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
