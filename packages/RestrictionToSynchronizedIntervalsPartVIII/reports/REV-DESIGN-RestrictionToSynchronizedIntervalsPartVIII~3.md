<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47462#issuecomment-8114036334 -->
Review (claude) of c334ab9

Verdict: needs_changes

**Source independence:** 22 passages compared with 3 sources (the 15 sampled targets and 1.23 and 3.15 against OAI26lib; five items of the manuscript comparison against OAI26TSF and OAI26BSD), none shared: the formal source is Lean code and the design is prose in its own words; largest share OAI26lib, 22 of 22 section locators; contents compared with OAI26lib's module order: independent (2.5 needs 1.1–1.3, 3.11–3.15 need Layer 2, Layer 4 needs 3.11–3.12, 5.20 needs 4.18, so the dependency lines force the order).

**Research link:** The headlines 5.19–5.21 are the request-to-station assembly of OpenAI (2026), OAI26lib (Desk/Finale arranges, Production production), which the README's Summary ties to the collection's statements on zeros and ranks of elliptic L-functions and on finiteness of Tate–Shafarevich groups; OAI26TSF §§17–18 and OAI26BSD §3 are compared. Rests on the README and on OAI26lib as read.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying all three headlines and the central carriers. These are mathematical statements about internal length categories and arithmetic; Production.production and Desk.arranges provide the fit with the formal arithmetic programme. No independent refereed venue is asserted for OAI26lib, OAI26TSF or OAI26BSD.

1. **F01** (P2) The swap Check of 2.5 says that the run of the identity is not the swap, which is false when the section S.V(x) is zero, and the width 0 is such a case.

   An implementer who turns this Check into a test over the widths of the section it stands in has a test that fails at x = 0, and the plan carries the same sentence as a test of 2.5. It is the pattern the two earlier rounds repaired in the knot Check of 1.2, the inverse Checks of 1.3 and 1.23 and the plan test of 1.3, now found in a Check those repairs did not reach.

   The Check of 2.5 (`packages/RestrictionToSynchronizedIntervalsPartVIII/design/README.md`, line 289) takes a chorus of two elements, M.V(x) = S.V(x) × S.V(x), and says that for h the swap "listen_0∘h = listen_1 ≠ g∘listen_0 for g = id, and indeed the run of id is not the swap". Section 2.5 opens with "x, y widths of M", and 0 is a width (RestrictionSpacesOfStationsPartII §1.1(c)). Under the pages of M, dim V(x) = unit·res x (RestrictionSpacesOfStationsPartII §3.8, clause (2)), so dim S.V(0) = 0, and a subobject of dimension 0 is ⊥ (HyperfiniteLengthCategoriesPartIII §3.9(c)): S.V(0) is the zero object. There listen_0 = listen_1 = 0, the swap of S.V(0) × S.V(0) is the identity, the hypothesis of (d) holds for h = swap with g = id, and the run of id is the swap. On a line the Check is right: at (1, 0), listen_0(swap(1, 0)) = 0 and listen_0(1, 0) = 1. The plan test "listening is a coordinate" (`design/plan.json`, line 361) says, with no condition, that "the swap fails the hypothesis of (d) with g = id".

   The smallest change: say in both places that S.V(x) ≠ 0, for instance x = 1, where dim S.V(1) = 1 (3.11(a)), and add, as the repaired Checks do, that for S.V(x) = 0 (the width 0) the swap is the identity. Tested on the instance: at x = 0 the qualified sentence claims nothing false, and at x = 1 the values 0 and 1 above separate the swap from the identity.

   The first Check of 1.3 (README line 192; plan line 179) needs the same three words: "(id + id) × id differs from … 2·(id × id) on the second factor" compares id with 2·id on X, which differ exactly when X ≠ 0 (their difference is id_X). On X = 0 the variant patch is additive.

**Summary.** The three remarks of the previous round are repaired, and the repairs agree with the formal source and with the suppliers as they are now. One finding remains, of the kind the last two rounds repaired elsewhere: the swap Check of 2.5 (and its plan test) asserts a failure that does not occur on a zero section, and the width 0 gives one; the additivity Check of 1.3 lacks the same qualification. There is one small correction and no format note.

Source independence: 22 passages compared with 3 sources (the 15 sampled targets and 1.23 and 3.15 against OAI26lib; five items of the manuscript comparison against OAI26TSF and OAI26BSD), none shared: the formal source is Lean code and the design is prose in its own words; largest share OAI26lib, 22 of 22 section locators; contents compared with OAI26lib's module order: independent (2.5 needs 1.1–1.3, 3.11–3.15 need Layer 2, Layer 4 needs 3.11–3.12, 5.20 needs 4.18, so the dependency lines force the order).

Research link: The headlines 5.19–5.21 are the request-to-station assembly of OpenAI (2026), OAI26lib (Desk/Finale arranges, Production production), which the README's Summary ties to the collection's statements on zeros and ranks of elliptic L-functions and on finiteness of Tate–Shafarevich groups; OAI26TSF §§17–18 and OAI26BSD §3 are compared. Rests on the README and on OAI26lib as read.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying all three headlines and the central carriers. These are mathematical statements about internal length categories and arithmetic; Production.production and Desk.arranges provide the fit with the formal arithmetic programme. No independent refereed venue is asserted for OAI26lib, OAI26TSF or OAI26BSD.

## C01 — 4.17(c) lists "the clauses of (a)" among the fields of the trial ask, but an ask has no clause on the lanes.

4.17(a) has three clauses: log|L_M|ₕ moderate at receipt, 1 ≺_receipt A, and val rate_M ≺_h 1. An ask (RestrictionToSynchronizedIntervals §5.16(a)) has the second and the third and no field for the first; in the source the lane bound is a field of the history, not of the ask (OAI26lib, ER/Desk/Ask.lean, `file`, and ER/Desk/Redeem.lean, where the history is built), and 4.18(e) already names "(a) of 4.17" there. In 4.17(c) (README line 619), "the clauses of (a)" would read "the rate and compiler clauses of (a)". No statement changes.

## Verified sound

This round checked, finding by finding, the repair of the previous review; ran the adversarial pass on every passage the repair changed and looked for the repaired patterns in all 63 plan tests and every Check; reopened this round's 15 sampled targets in the formal source; resolved the supplier citations the repair added; ran both mechanical checks; and compared the 22 filed sections. For text no repair touched and outside the sample, the previous round's adversarial rows (which carry computed values for all 22 targets and the planned PotentialGamesAndPriceOfAnarchy section) are relied on, and the values of the sampled targets were recomputed below. No maintainer notes were left for this review. Nothing in the design was edited; the source manifest is unchanged (no new source was needed).

Principles: no route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no copied passage, no computational algorithm, no sorry'd data and no `set_option` is planned; the README has no machine path, pull-request number or process word (searched).

### The previous findings

| previous remark | status | repaired passage and how it was checked |
| --- | --- | --- |
| F01 (P2), the evaluation clause of a jam needs both widths | repaired | 3.14(a), README line 519: "for s live or a plus slot and widths x and μ_s, ev(s, x) links op(x) to op(μ_s)", then "For a live slot s, μ_s is a width (RestrictionSpacesOfStationsPartII §1.1(c))". OAI26lib, ER/Arrow/Jam.lean, field `ev` (OAI26lib line 26 of that file's text) takes `hx : z.Width x` and `hy : z.Width s.mu`; `live_ev` (line 38) gets the second from liveness. The supplier clause reads "for live s … μ_s is a width and μ_s < floorWide". The plan statement, prerequisites and the new test agree. |
| F01, same pattern elsewhere | repaired | 2.5(e): "μ_s is a width of M, lit being a marquee of the plates of M (RestrictionToSynchronizedIntervalsPartIV §1.1(a))"; source `link_ev` uses `z.lit.matinee hs`. 3.13: "the canvases at x and at μ_s … μ_s is a width because upper is a marquee"; source `velvetEv` uses `z.velvet (z.upper.matinee hs)`. 3.15(d) route: widths "coming from the marquee upper of H"; source `link_choice` uses `j.ev (.inr hs) z.upper.stage (z.upper.matinee hs)`. The supplier's §1.1(a) states: "For plain plates with a marquee and a plus slot s, μ_s is a width". |
| F02 (P2), the plan's inverse control holds on the zero object | repaired | `design/plan.json`, test "inverse needs f∘f′ = id": "on a target x ≠ 0 (the identity relay on the line over ℚ, say) … at 1 the sides are 0 and 1. On the zero object 0 = id and Runs(P, P, 0, id) holds." Recomputed: on the line run(0)(1) = 0 ≠ 1; on 0, run(0) = 0 = id. |
| C01, locator of f(⊥) = ⊥ | repaired | Route of 1.1(a): "keep ⊥ (HyperfiniteLengthCategoriesPartIII §2.6(e)) and ⊔ (the joins of … §2.6(b) with the additive action of … §2.5(a))". Opened: §2.6(e) has "f(⊥) = ⊥", §2.6(b) "U ⊔ V = add(U × V)", §2.5(a) the additivity of the action; §2.5 has clauses (a)–(d) only. |

### The sampled targets against the source

All files are under OAI26lib, lean/OAI/NumberTheory/EllipticRank, at commit 25d68c0; none of the 33 files opened contains `sorry` (a textual check of those files, not of their imports). The design flags no locator as unverified.

| target | file and declarations opened | what was compared |
| --- | --- | --- |
| 1.1 | Shuttle/Cable.lean: Cable, zip, zip_bot, zip_sup, zip_inf, mono, equal_weight, dim_zip, ht_zip, prod, plain, pow, zip_pow | retraction on pins at ⊤; zip = drop∘image of out; agreement at the lower scale `z.G.v`; power cable out = fold∘block, back = block∘spread; legal family in zip_pow |
| 1.3 | Shuttle/Fold.lean: Fold, weight (both lucid), refl, trans, combine, prod, pow, prodPow, powSwap; Shuttle/Relay.lean: Relay (D, lucid, clean, e, h), send, patch, run, run_comp, run_add/zero/neg/sub, lift, lift_run, prod, run_fst/snd/eval/pair, send_pow, send_probe, run_single, Runs.id/eval/comp/neg/prod/copair/copi/inverse | patch = e_Q∘f^N∘e_P⁻¹; inverse needs f∘f′ = id_Y and g′∘g = id_x; copi needs legal families; probe identity as in (4) |
| 2.4 | Desk/Roost.lean: Roost (piece, ready, t, signed), notches = SlackN 630000000, rowCount = EjN 18, marquee, log_volume, degree, depth_mod, slot_bound, ports_mod, pocket, ribbon, rig, Guards, guards_small, guard, shadow, play | Slack 640000000 for the lanes; degree ≤ notches·log 2; depth at SlackS 630000000; ports at EjS 14; guards small at EjS 18; play needs height 0 and invariance |
| 2.5 | Desk/Connection.lean: drop_trace, drop_pins, drop_pin, solo, choir, link, listen, listen_run, heard, link_pin, link_ev, link_br, link_strut, passM, link_vx, link_ad | ev at plus slots of M with the marquee's width; br at live slots with CheapB; three descents for struts; Pass at M from Pass at H; ad from width 1 to ports |
| 2.6 | Desk/Pair.lean: sockets, runs_jingle, runs_parcel, runs_unsay, runs_choice, runs_pick, runs_select, runs_guard, columnRel, center, extra, loadRel, runs_close, runs_issue, runs_tube | directions line→box, sockets→box, box→sockets, box→link(μ_s); component relays with the stated sources; Filled only where the cart enters |
| 2.7 | Desk/Carry.lean: Carry, sub, add, mul, res, one, zero, ofNat, tiny, mono, transit, div | no order on the scales except in res (G ≤ H, r moderate at G) and transit (L ≤ G); b ≠ 0 for div |
| 3.10 | Desk/Order.lean: mesh, cash_bound, cash_abs, upper_sale, upper_size, stencil, read_stencil, mask_cost, guess_quality, guess_close, bid, bid_close, bid_bound, market, Best, exists_best, replace_filled, best_sat, sheet, net, order | 2·Slack 580000000; EjS 1; =ₐ at Ej 13 and Ej 12; abs(bid) ≤ Ej 13; gap 2·Ej 13 < EjN 14·(Ej 13)⁻¹; market with base point zero and s(update) ≤ s + δ |
| 3.11 | Desk/Request.lean: ask, bareV, bareLoad, dimV, dimTotal, price, numerics, target_ok, top_bound | rate = res of the floor, target = res of M's target, both at the high level; the constants 10000 and 1000; five conclusions of target_ok |
| 3.12 | Desk/Threshold.lean: dim_enter, leak_enter, enter_attuned, extend, extend_radix, dim_extend, toll_carry, target_carry, span, amount_carry, gain_carry, price_mono, grid_span, mint, Dressed, valid | Sync needed for attuned, radix and toll; span needs two Syncs and Y ≤ Y′; mint needs 1 ≤ dim Y′ − dim Y and the bound with 10; four fields of Dressed |
| 3.13 | Desk/Curtain.lean: velvet, velvetEv, velvetBr, velvetVx, velvetAd, velvetAlarm; Desk/Box.lean: velvetCol, velvetIssue, velvetTube, robe, dressed, valid_ask | ev for a plus slot and a width with both canvases; br for a live slot and CheapB; vx under Pass; live gives plus in velvetCol |
| 3.14 | Arrow/Jam.lean; Arrow/AtHome.lean: band, beat_big, ht_beat, beat_active, beat_bank, beat_eval; Arrow/Little.lean: sub, inc_links, ker_sub_le, legal_atSub, sub_weight, links_of_billboard, links_of_map; Arrow/Keeps.lean: keeps_pins, keeps_pin; Arrow/Session.lean: pit, stable, session, spark, jam | the six fields of a jam with their hypotheses; 0 ≤ tol and tol moderate at the level; whole V in links_of_map; Sharp in (d); spark bounded by dim of the stall |
| 4.16 | Desk/Hit.lean: extend_inf, reb_v, reb_restrict_lo/hi/inf/dim, reb_dim, Hit, hit, b, mint, pass, menu, low, high, amountCarry, seat, seat_bot/top/mono/inf/dim | L ≤ U′, U″ for meets; L ≤ U′ ≤ U for the dimension, by `sup_inf_assoc_of_le`; 1 ≤ dim, the bound with 10, penalty ≤ dim/100 |
| 4.17 | Desk/Ask.lean: lane_bound, room, discount, scope, cuts, axis, file, good_menu, meshSale | scope (receipt, ≤ EjS 17, h < receipt); the fields of `file`; soundness gives bounded, cuts and price |
| 5.19 | Desk/Finale.lean: RebaseDone; Desk/Exit.lean: rebase_done | ∀ rooted plain plates ∃ one rolling family, sound and with the sound scan; witness roll z |
| 5.20 | Desk/Finale.lean: at_roost, at_playhouse, arranges; Desk/Result.lean: Arranges | ∃k ≥ 10^12 ∀ filing with K0 = ★k ∀ concert ∃ dock; clause (A) of the flux theorem; k taken from Delivered before the filing |

Manuscript locators reread: OAI26TSF Definition 17.16 and Theorem 17.17 on printed p. 472, Definition 18.1 on p. 476, Definition 18.2 and Proposition 18.3 on p. 477, Theorem 18.5 on p. 484; OAI26BSD Theorems 3.65, 3.75, 3.80 and 3.82 on pp. 88, 96, 102 and 107, with the scales F, G = e_.2, H = e_.6, S = e_.9 in the proof of 3.82 on p. 107.

### Adversarial pass

No Lean was run: this lane does not elaborate, and the design has no `Suggested.lean` (it plans a file that states no theorem). Finite vector-space instances test the algebraic laws and the wrong variants; they are not models of a whole roost.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(b), retraction | projection k² → k, U = k(1,0), V = k(1,1); U = k² | out(U ⊓ V) = 0 against out U ⊓ out V = k; dim out(k²) = 1 against 2 | both controls separate | none |
| 1.3 Check, additivity | variant patch f × id on X × X at (0, 1), X a line; X = 0 | (id+id) × id gives (0, 1), 2·(id × id) gives (0, 2); on X = 0 both are 0 | true for X ≠ 0 only | R01 |
| 1.3(5), inverse (repaired plan test) | identity relay on the line over ℚ; zero object | run(0)(1) = 0 against id(1) = 1; on 0: 0 = id | control now qualified | none |
| 2.4 Checks | depth 2, k 3, N 1, ports 11; log sizes 3 and 1 | 4·24·3·8·121 = 278784; 4/log 2 = 5.7708 ≤ 8 | correct | none |
| 2.5 Check, swap | S.V(x) a line, at (1, 0); S.V(0) | listen_0(swap(1,0)) = 0 against listen_0(1,0) = 1; at x = 0: dim S.V(0) = unit·res 0 = 0, swap = id, listen_0 = listen_1 = 0 | false at the width 0 | R01 |
| 2.5(e), width of μ_s (repaired) | plus slot of a roost with loft = 3 and loft = 1/2 | μ_s < s.t ≤ loft as ℓ_s < 1; loft + 1 < loft² + 2: 4 < 11 and 1.5 < 2.25; ports a width for a marquee | μ_s is a width; ρ(μ_s) defined | none |
| 2.6(b), domains | two quota indices, one-dimensional sections | columnRel source 2 + 1 = 3, center 1, extra 1, loadRel 3 + 1 = 4 | as Desk/Pair | none |
| 2.7 | ε = 1/Ej_20 at EjS_50 and EjS_17; x = 1, y = res ε | res ε ≠ 0 above, 0 below; x/y = res(Ej_20), not tiny below, against 1/0 = 0 | b ≠ 0 needed; direction downwards | none |
| 3.10(d), gap and Bargain | e = 3, e = 2; bids 5, 5 + 1/Ej_13, 5 + 2/Ej_13 | 9565939 < 14348907; 32769 > 32768; first replacement passes, second fails | e ≥ 3 used; sign of −bid right | none |
| planned PotentialGamesAndPriceOfAnarchy §1.4 | one player, A = {0, 1}, Φ = (1, −1), L = 1, δ = 3 and δ = 1; Φ(a) = −a on ℕ | δ = 3: 2 < 3 and −1 ≥ −2; δ = 1: 2 < 1 false and −1 ≥ 0 false; on ℕ a ↦ a + ⌈δ⌉ + 1 always improves | (ii), its edge and the need for a bound hold; the source's `market` is (b)(ii) with base point 0 | none |
| 3.11(d) | R = 4, s = 1, c = 3, r = 2, t = 1000; R = −1 with c = 3, s = 1 and with c = 2, s = 0 | 12 − 1 − 8 = 3 ≤ 4; −2 ≤ −1; 0 ≤ −1 false | R ≥ 0 needed | none |
| 3.12(d) | x = 3, y = 2, g = −1/2 and g = 1 | 1 ≤ 1/2 + 1/2; 1 ≤ 2 + 0; without max(−g, 0): 1 ≤ 1/2 false | correct | none |
| 3.13 recipe (repaired) | plus slot s, width x | dress = canvas at x, canvas at μ_s (marquee upper), coating from card(s, x, 1) | the three parts of `velvetEv` | none |
| 3.14(a) (repaired) and its new Check | not roomy, slot (a, b, t) = (1, 2, loft), x = 1; live slot (1, 2, 1) | plus: loft ≤ loft, 1 ≤ bar², 2 ≤ slotCap; μ_s = loft·log 2 ≥ loft/2, not moderate at basic as 1 ≺_v(basic) loft; Width(1) true, Width(μ_s) false; live: μ_s = log 2 ≈ 0.6931 < floorWide | the clause asks nothing of the first slot and applies to the second | none |
| 3.14 Checks, id and zero jams | op = id, op = 0 under the section page | every map links id to id and 0 to 0, also with the extra width hypothesis; graph heights 0 + 0 | still jams | none |
| 3.15(d) (repaired route) | plus s in a guard; live s in a tube | `j.ev (.inr hs) stage (matinee hs)`; `j.live_ev` | each ev link has both widths | none |
| 4.16(a) | U = k², v = k(1,0), L = k(0,1), U′ = k(1,1); L = 0 | U′ ⊓ ((U ⊓ v) ⊔ L) = U′ against (U′ ⊓ v) ⊔ L = L; with L = 0 both 0 | L ≤ U′ needed and present | none |
| 4.17 | h = QS_400000000, receipt = SlackS_600000000, EjS_17, EjS_50 | h < receipt < EjS_17 < EjS_50; a scope at EjS_50 fails L ≤ G = EjS_17 | order as in `scope` | C01 on the list of fields |
| 5.19 | (Sound, SoundScan) = (1,1), (1,0), (0,1) | conjunction 1, 0, 0; the source's witness gives both for one family | ∀z ∃r, one r | none |
| 5.20 | toy relation k = z on z ∈ {1, 2}; k = 10^12 | ∀z∃k true, ∃k∀z false; 10^12 ≤ 10^12 | uniform k, as `Arranges` | none |
| 5.21 | y = 1, 2 with C = 1 | 1 ≤ 1; 2 − log 2 = 1.3069 ≤ √2·(1 + log 2)² = 4.0542 | correct | none |

### Suppliers, ownership and the mechanical checks

Citations the repair added or changed, resolved now: RestrictionToSynchronizedIntervalsPartIV §1.1 (board design on the board's main branch; clause (a) quoted above); RestrictionSpacesOfStationsPartII §1.1 and §5.19 and RestrictionSpacesOfStations §1.6 (open roadmap heads: widths are x ≥ 0 moderate at d, "1 ≺_v(basic) loft", plus slots "s.t ≤ loft, 1/s.a ≤ bar² and s.b ≤ slotCap", μ = t·ℓ with ℓ = log(b/a)); HyperfiniteLengthCategoriesPartIII §§2.5 and 2.6 (board design in this checkout). Also reopened: VerticalFluxReductionPartII §1.2(a) (EjS_5, EjS_14, EjS_18, SlackS_550000000 and ≤ₐ at EjS_10, the constants of 3.11(c) and 3.12(d), (f)); RestrictionToSynchronizedIntervals §5.16(a) (the fields of an ask); InterpolationAtRetainedPlacesPartIII §2.4(a) (composition, products and surjective images of links, none of the rules of 1.23); SimultaneousArithmeticRealization §§3.15, 4.16, 4.17 and GlobalAndLocalRegistersPartV §6.16 (board design submissions, read at their heads; headings and clause (d) of 6.16 as cited).

Planned additions. `approximate-improvement-paths`: PotentialGamesAndPriceOfAnarchy is on main; its Layer 1 "potential games" has 1.1–1.3 and no 1.4, and its README never names 1.4; its Conventions allow arbitrary strategy sets where no theorem needs finiteness; no roadmap on main or in an open pull request states a bound on δ-improvement paths (searched by object), and the pinned Tau Ceti has no exact potentials. The statement is general, belongs to that layer, and the README lists it under that supplier as a section the package adds. `link-calculus`: its owner InterpolationAtRetainedPlacesPartIII is still an open pull request, and 1.23 states it here in a section of its own that says where it belongs. Neither is a gap at this stage.

Pinned declarations opened: `sup_inf_assoc_of_le` (Mathlib/Order/ModularLattice.lean) and `pow_lt_pow_right₀` (Mathlib/Algebra/Order/GroupWithZero/Basic.lean), with the hypotheses the contracts give.

The overlap facts list no other pull request changing this roadmap, no cited id dropped, no id only a revision defines and no second copy; the closest open roadmaps are the five named below, and the two lists for main and for results are empty.

Overlap check: read InterpolationAtRetainedPlacesPartIII, RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartIV, InterpolationAtRetainedPlacesPartV, InterpolationAtRetainedPlacesPartII; links, Signed, Premiere and Delivered are owned by InterpolationAtRetainedPlacesPartIII (this design adds the link rules of 1.23 and says so), carts, spans and rolling families by RestrictionSpacesOfStationsPartIII, Delivered from its inputs by InterpolationAtRetainedPlacesPartV, playhouses by InterpolationAtRetainedPlacesPartII; nothing is owned twice.

Dependency check, as returned:

```
candidate: RestrictionToSynchronizedIntervalsPartVIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 978 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The section check returned 117 UNRESOLVED lines and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; its table is under Not verifiable.

Headline theorems and the Lean file: the Summary's four headlines (transport, validity and setup of the request, soundness of the rolling, the arrangement and the closing statement) all need internal length categories, chutes, plates or requests, which neither pinned library has; the Conventions plan a file that states no theorem and names them in its docstring. There is nothing to probe for padding.

Downstream use: RebaseDone, 4 clauses: rooted plain plates → RestrictionSpacesOfStationsPartIII §2.12(b); rolling family → its §2.13(a); sound → its §2.13(b), witness RestrictionToSynchronizedIntervalsPartVII §5.25(b); sound scan → RestrictionToSynchronizedIntervalsPartII §4.12(b), witness RestrictionToSynchronizedIntervalsPartVII §5.25(c).

Downstream use: Arranges under (i)–(v), 8 clauses: real k ≥ 10^12 → InterpolationAtRetainedPlacesPartIII §3.11(f); filing with K0 = ★k → RestrictionToSynchronizedIntervalsPartII §3.10; concert → ExtractionOfGaussianFlags §2.9(b); valid request → 3.11–3.13; setup → 3.15 with 1.23 and 3.14(a) as repaired; hit → 4.16(c); dock with album → 4.18(f) with RestrictionToSynchronizedIntervals §§6.17, 6.18; history → 4.18(e) with RestrictionToSynchronizedIntervalsPartII §4.14(a).

Downstream use: P(1/2) and Arranges under the rendering contract, 7 clauses: rendering contract → RestrictionToSynchronizedIntervals §6.17; PrismAPI and WAPI → PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9; Hospitality → ArithmeticTensorProductFormulaPartX §4.2(a) with SimultaneousArithmeticRealization §4.16(b); Uniform(K0) and P(1/2) → SimultaneousArithmeticRealization §4.17(c); Delivered → InterpolationAtRetainedPlacesPartV §5.27(c) with its six inputs as listed in 5.21; flux theorem → VerticalFluxReductionPartIII §4.18; Arranges → 5.20 with ExtractionOfGaussianFlags §3.14(e) and 5.19.

Filed text: 22 sections compared; departures: none.

### Fidelity to the filed text

The filed text is that of board issue 42334. Sections 1–22 are carried in 1.1–5.21 and "What the manuscripts state" as the previous round tabulated; this round reread sections 5, 13, 14, 15 and 19–21 against the design. Section 14(a) is carried as `corrected: F01` (the filed clause "ev(s, x) links op(x) to op(μ_s) for s live or plus" now has the two width hypotheses of the source's field; the repair's report gives both wordings); sections 6 and 13 stay `corrected: F07` and `corrected: F08` of the round before. The three headline statuses (5.19 proved as a closed term; 5.20 proved under (i)–(v); 5.21(a) proved under the rendering contract alone) are as filed, and no headline gained a hypothesis. The filed addition to PotentialGamesAndPriceOfAnarchy is planned in that roadmap, at the end of its Layer 1, with the filed single-function statement kept as clause (b). The Summary names the three end goals of the filed "Why it matters" with their roadmaps.

Beyond the filed text (reviewed with the rest): 1.23 as a section, 5.21(b), clauses (a) and (c) of the planned potential-game section, the residue-place comparison of 2.7, the numbering tables, and every Check; R01 concerns two of these Checks.

## Not verifiable

- Lean elaboration and the one-tactic probe: not available in this lane, and the design has no Lean file; no passing elaboration is claimed.
- The formal source was read as text; nothing was built, and the imports of the 33 files were not followed.
- The section check cannot read board designs. Automatic checks set aside as false positives: all 117 UNRESOLVED lines of the section check, each of the form `UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartVIII/README.md:<line>: <citation>: no roadmap has that name`. Every roadmap they name is a board design, read by hand: HyperfiniteLengthCategories (4 lines), HyperfiniteLengthCategoriesPartII (16), HyperfiniteLengthCategoriesPartIII (21), HyperfiniteLengthCategoriesPartV (2), HyperfiniteLengthCategoriesPartVI (1), VerticalFluxReduction (4), VerticalFluxReductionPartII (14), VerticalFluxReductionPartIII (1), RestrictionToSynchronizedIntervals (12), RestrictionToSynchronizedIntervalsPartII (9), RestrictionToSynchronizedIntervalsPartIII (9), RestrictionToSynchronizedIntervalsPartIV (16), RestrictionToSynchronizedIntervalsPartVII (4) on the board's main branch, and SimultaneousArithmeticRealization (3) and GlobalAndLocalRegistersPartV (1) at the heads of their design submissions. The check read the roadmaps that are open pull requests at their heads and reported none of those citations. Its last line: `sections: 117 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The 117 lines, grouped by README line:

| README line | citations reported `UNRESOLVED … no roadmap has that name` |
| --- | --- |
| 127 | HyperfiniteLengthCategories §4.11; HyperfiniteLengthCategories §4.9; HyperfiniteLengthCategoriesPartIII §2.5; HyperfiniteLengthCategoriesPartIII §2.6; HyperfiniteLengthCategoriesPartIII §4.15; HyperfiniteLengthCategoriesPartIII §4.17 |
| 152 | HyperfiniteLengthCategoriesPartIII §3.10; HyperfiniteLengthCategoriesPartIII §3.11; HyperfiniteLengthCategoriesPartIII §3.12; HyperfiniteLengthCategoriesPartIII §3.9; VerticalFluxReduction §2.3 |
| 188 | HyperfiniteLengthCategoriesPartIII §2.4; HyperfiniteLengthCategoriesPartIII §3.10; HyperfiniteLengthCategoriesPartIII §3.13; HyperfiniteLengthCategoriesPartIII §4.17; VerticalFluxReduction §2.3 |
| 214 | HyperfiniteLengthCategoriesPartIII §3.12; HyperfiniteLengthCategoriesPartIII §3.13; HyperfiniteLengthCategoriesPartIII §4.15; HyperfiniteLengthCategoriesPartIII §4.16 |
| 254 | HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartII §5.14; RestrictionToSynchronizedIntervals §4.12; RestrictionToSynchronizedIntervalsPartIII §4.15; RestrictionToSynchronizedIntervalsPartIII §5.16; RestrictionToSynchronizedIntervalsPartIII §5.18; RestrictionToSynchronizedIntervalsPartIV §2.4; RestrictionToSynchronizedIntervalsPartIV §4.11; RestrictionToSynchronizedIntervalsPartIV §4.12; RestrictionToSynchronizedIntervalsPartIV §5.15; RestrictionToSynchronizedIntervalsPartIV §5.16 |
| 285 | HyperfiniteLengthCategoriesPartIII §4.15; RestrictionToSynchronizedIntervalsPartIII §4.15; RestrictionToSynchronizedIntervalsPartIII §5.18; RestrictionToSynchronizedIntervalsPartIV §1.1 |
| 305 | RestrictionToSynchronizedIntervalsPartIII §5.17; RestrictionToSynchronizedIntervalsPartIII §5.18; RestrictionToSynchronizedIntervalsPartIV §1.1; RestrictionToSynchronizedIntervalsPartIV §4.11; RestrictionToSynchronizedIntervalsPartIV §4.14 |
| 330 | HyperfiniteLengthCategoriesPartII §1.1; HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartII §2.6 |
| 360 | HyperfiniteLengthCategoriesPartII §1.2; RestrictionToSynchronizedIntervalsPartIV §4.14; VerticalFluxReductionPartII §1.1; VerticalFluxReductionPartII §2.4 |
| 397 | HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartII §5.14; VerticalFluxReductionPartII §1.1 |
| 427 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategories §4.12; HyperfiniteLengthCategoriesPartII §5.14; RestrictionToSynchronizedIntervalsPartVII §4.21; VerticalFluxReductionPartII §2.8 |
| 456 | HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartII §5.14; HyperfiniteLengthCategoriesPartIII §4.17; VerticalFluxReductionPartII §1.1; VerticalFluxReductionPartII §2.4 |
| 490 | HyperfiniteLengthCategoriesPartII §5.14; HyperfiniteLengthCategoriesPartIII §3.9; RestrictionToSynchronizedIntervalsPartIII §5.16; RestrictionToSynchronizedIntervalsPartIV §4.11; RestrictionToSynchronizedIntervalsPartIV §4.13; RestrictionToSynchronizedIntervalsPartIV §4.14; RestrictionToSynchronizedIntervalsPartVII §4.22; VerticalFluxReductionPartII §1.1; VerticalFluxReductionPartII §1.2 |
| 508 | RestrictionToSynchronizedIntervalsPartIV §1.1; VerticalFluxReduction §2.3; VerticalFluxReductionPartII §2.7 |
| 536 | HyperfiniteLengthCategoriesPartIII §4.17 |
| 562 | HyperfiniteLengthCategoriesPartII §5.14; RestrictionToSynchronizedIntervalsPartIV §1.1; VerticalFluxReductionPartII §1.1; VerticalFluxReductionPartII §1.2; VerticalFluxReductionPartII §2.4 |
| 601 | HyperfiniteLengthCategoriesPartII §5.14; HyperfiniteLengthCategoriesPartIII §2.7; HyperfiniteLengthCategoriesPartVI §4.14; RestrictionToSynchronizedIntervalsPartIII §5.16; VerticalFluxReductionPartII §1.3 |
| 625 | HyperfiniteLengthCategoriesPartII §5.14; HyperfiniteLengthCategoriesPartV §1.1; RestrictionToSynchronizedIntervals §5.15; RestrictionToSynchronizedIntervals §5.16; RestrictionToSynchronizedIntervalsPartIV §5.16 |
| 658 | RestrictionToSynchronizedIntervals §4.12; RestrictionToSynchronizedIntervals §5.13; RestrictionToSynchronizedIntervals §5.15; RestrictionToSynchronizedIntervals §5.16; RestrictionToSynchronizedIntervals §6.17; RestrictionToSynchronizedIntervals §6.18; RestrictionToSynchronizedIntervalsPartII §3.11; RestrictionToSynchronizedIntervalsPartII §4.12; RestrictionToSynchronizedIntervalsPartII §4.14; RestrictionToSynchronizedIntervalsPartVII §4.24 |
| 688 | RestrictionToSynchronizedIntervalsPartII §4.12; RestrictionToSynchronizedIntervalsPartVII §5.25 |
| 707 | RestrictionToSynchronizedIntervals §6.17; RestrictionToSynchronizedIntervals §6.18; RestrictionToSynchronizedIntervalsPartII §3.10; RestrictionToSynchronizedIntervalsPartII §3.11; RestrictionToSynchronizedIntervalsPartII §3.8; RestrictionToSynchronizedIntervalsPartII §4.13; RestrictionToSynchronizedIntervalsPartII §4.14; VerticalFluxReductionPartII §1.3 |
| 736 | GlobalAndLocalRegistersPartV §6.16; HyperfiniteLengthCategoriesPartV §1.2; RestrictionToSynchronizedIntervals §6.17; SimultaneousArithmeticRealization §3.15; SimultaneousArithmeticRealization §4.16; SimultaneousArithmeticRealization §4.17; VerticalFluxReduction §3.7; VerticalFluxReductionPartIII §4.18 |

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c334ab93425c4f865631dabcf4a486651e592877", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartVIII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x72"} -->
