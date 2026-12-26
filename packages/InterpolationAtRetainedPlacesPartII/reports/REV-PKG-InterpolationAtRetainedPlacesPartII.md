<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46561#issuecomment-8095298927 -->
Review (claude) of 24ac6f2

Verdict: needs_changes

**Source independence:** 23 passages compared with 3 sources (16 with files of OAI26lib, 4 with OAI26TSF, 3 with OAI26BSD), none shared beyond section titles, formulas and runs of at most six words; largest share OAI26lib, 35 of 46 locators; contents compared with the folders of OAI26lib (Ambient, Ambient/Menu, Ambient/Supply, Ambient/Offers, Arrow, Dense): Layer 1 draws on three folders, Layers 3 to 5 each on one, in an order the dependency lines force (3.16 needs 1.2, 3.19 needs 2.13, 4.20 needs 3.16 and 3.17, 5.31 needs 4.27), and the sections are the filed ones: independent.

**Research link:** The four supplies (4.27) are the formal library's form of Theorem 8.19 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and the roadmap prepares its Theorem 15.1 (interpolation at all retained places); OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*, Proposition 3.43 stands beside the premises (2.13). Rests on the README's 5.35 and the passages opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and of personal mathematics and of fit for the three unrefereed OpenAI texts (venues read on the manifest and the title pages; openai/math files opened for all fifteen sampled sections). Field: number theory. No author matches the pull request's. Lowest rung: 3.19(a) stands on Mathlib alone.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Section 5.32 takes `load` from RestrictionSpacesOfStationsPartV §1.5, which does not state it; the section that does, RestrictionSpacesOfStationsPartII §1.2, is not among the needs of 5.32

   An implementer of the nil sales has to know what lint(s, p) = load(sepBill(s, p))·(2·bar·log p + 1/n)·dg·hexp(−n) is, since lint enters the voucher and through it the theorem NilSale; the text sends them to a section where `load` does not occur, and the schedule built from the *Needs:* lines does not record the section that defines it.

   In the first paragraph of 5.32 (line 728) the README says "with sepBill of RestrictionSpacesOfStationsPartIII §1.6(d) and load of RestrictionSpacesOfStationsPartV §1.5", and the supplier contract (line 899) reads "§1.5 (pulses, loads)". At the head of its open pull request, RestrictionSpacesOfStationsPartV §1.5 is "Pulses, heights and plays": it defines pulses, beats, plays and rhythm(r), and the word load does not occur in it. That roadmap's own Conventions and its contract with RestrictionSpacesOfStationsPartII attribute load(e) = e/n to RestrictionSpacesOfStationsPartII §1.2, and that section, "Matrices at a station", does state it ("the *load* load(e) = e/n", beside fare(p, e) = e·log p/n). The *Needs:* line of 5.32 (line 734) lists RestrictionSpacesOfStationsPartII §§1.1 and 3.13 only. The library agrees with the reading load = e/n of the station parameters (OAI26lib AM/Offers/PlayerCredit.lean, `lint`, lines 25–26 of its extraction). The filed text (its §32, board issue 41809) writes load without saying where it is from, so the attribution is this README's own. RestrictionSpacesOfStationsPartV §1.5 is still needed by 5.32, for rhythm(1) in the route.

   The smallest change: in 5.32 write "load of RestrictionSpacesOfStationsPartII §1.2 (load(e) = e/n)"; make the *Needs:* item "RestrictionSpacesOfStationsPartII §§1.1, 1.2 and 3.13"; in the supplier contracts write "§1.5 (pulses, beats and rhythm)" for RestrictionSpacesOfStationsPartV and add load to the entry of RestrictionSpacesOfStationsPartII §1.2 ("ht, price, htB, priceB = commonPrice/n, Cheap, fare and load"). Tested on the instance that refuted the original: a reader who opens RestrictionSpacesOfStationsPartII §1.2 finds load(e) = e/n, and with it lint(s, p) = (sepBill/n)·(2·bar·log p + 1/n)·dg·hexp(−n), which is tiny as 5.32 states.

**Summary.** The package needs one change before it is accepted: section 5.32 takes the function `load` from a supplier section that does not state it, and the section that does state it is missing from the *Needs:* line (R01, a three-place repair). Everything else held: the fifteen sampled sections agree with the formal library at their locators, the Lean file elaborates with `sorry` as its only warning and its one theorem survives every one-tactic probe, the filed text is carried without departure, and 106 signed supplier citations resolve at the suppliers' current heads. There are two small corrections and three format notes, none blocking. One supplier, SimultaneousArithmeticRealization, exists only as a board design that is not yet accepted and is not in the merge order; its sections were read at that design's head and state what is used, but this cannot be settled inside the package (see *Not verifiable*).

Source independence: 23 passages compared with 3 sources (16 with files of OAI26lib, 4 with OAI26TSF, 3 with OAI26BSD), none shared beyond section titles, formulas and runs of at most six words; largest share OAI26lib, 35 of 46 locators; contents compared with the folders of OAI26lib (Ambient, Ambient/Menu, Ambient/Supply, Ambient/Offers, Arrow, Dense): Layer 1 draws on three folders, Layers 3 to 5 each on one, in an order the dependency lines force (3.16 needs 1.2, 3.19 needs 2.13, 4.20 needs 3.16 and 3.17, 5.31 needs 4.27), and the sections are the filed ones: independent.

Research link: The four supplies (4.27) are the formal library's form of Theorem 8.19 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*, and the roadmap prepares its Theorem 15.1 (interpolation at all retained places); OpenAI (2026), *On the Birch and Swinnerton-Dyer Conjecture*, Proposition 3.43 stands beside the premises (2.13). Rests on the README's 5.35 and the passages opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and of personal mathematics and of fit for the three unrefereed OpenAI texts (venues read on the manifest and the title pages; openai/math files opened for all fifteen sampled sections). Field: number theory. No author matches the pull request's. Lowest rung: 3.19(a) stands on Mathlib alone.

## C01 — The route of 2.12 writes Slack_i as 2^(Qbits_K/idx^i); the supplier defines it with a floor

In the route of 2.12 (line 302) the README writes "Slack_(6.3·10^8) = 2^(Qbits_K/idx^(6.3·10^8))". HyperfiniteLengthCategoriesPartII §5.14(d) (its accepted design) defines Slackbits_i = ⌊Qbits_K/idx^i⌋ and Slack_i = 2^(Slackbits_i), and nothing there says idx^i divides Qbits_K, so a reader comparing the two finds different numbers. The inequality the route needs, Slack_(6.3·10^8) ≤ N0^40, holds either way, since the floor only lowers the left side; no stated result changes. Write "Slack_(6.3·10^8) = 2^⌊Qbits_K/idx^(6.3·10^8)⌋ ≤ 2^(Qbits_K/idx^(6.3·10^8)) ≤ N0^40".

## C02 — The last bullet of Downstream consumers reads as a statement about three roadmaps that do not mention this family

The bullet (line 823) says "ZerosOfEllipticLFunctions and RankAndOrderOfVanishing apply its construction, and TateShafarevichFiniteness repeats it with more data". At the heads of their open pull requests the first two roadmaps contain neither the name of this family nor the words interpolation, retained places, performance or Delivered, and TateShafarevichFiniteness on main does not either; a reader who follows the bullet finds no consumer. The Summary says it correctly: the results those roadmaps state are reached "by the source collection's formal assemblies", which is what the filed text (Why it matters, board issue 41809) says. The bullet would say the same: "the collection's formal proofs of the results that ZerosOfEllipticLFunctions and RankAndOrderOfVanishing state apply this construction, and its proof of the finiteness that TateShafarevichFiniteness states repeats it with more data".

## N01 — In 1.3(b) the keys are listed as "(mask(u), mark(table G), win(j), nil(a))", while 1.7(c) calls the mark of a table gate(a)

One name for the mark of a table in both places (the library's is `gate`; OAI26lib AM/Production.lean, `countable_key`), and a letter other than G, which is a scale elsewhere.

## N02 — hlog and hexp are attributed to HyperfiniteLengthCategories §§2.4–3.8, where they are written ★ of log and of exp

The Conventions bullet on the universe would say once "hlog = ★log and hexp = ★exp of HyperfiniteLengthCategories §3.7", so that a search of the supplier for hlog does not come back empty.

## N03 — Six suppliers are named on the *Needs:* lines without section ids, the ids standing in the Dependencies paragraphs

This is the README's stated convention for InterpolationAtRetainedPlaces, SimultaneousArithmeticRealization, ObstructionToMixingPartIII and the three HyperfiniteLengthCategories roadmaps, which have no roadmap text outside the board. When one of them has a text the section check can read, its ids would move onto the *Needs:* lines, as was done for RestrictionSpacesOfStationsPartII.

## Verified sound

**Read.** The README (933 lines, five layers, 36 sections), `Suggested.lean` (106 lines, five definitions, one theorem), `metadata.toml` (`topic = "math.NT"`, `core = true`: right for number theory), `sources.toml` (three entries, each cited work recorded, `cited_for` lists agreeing with the sections), `additions.json` (no addition; the plan declares none), the filed text whole, and the package's report. No maintainer notes and no earlier review of the package. The files hold no machine path, no pull-request number, no LaTeX delimiter, no `set_option`, no sorry'd data, no algorithm and no copied passage; nothing outside the folder is changed.

**Principles.** Parent InterpolationAtRetainedPlaces is cited and never restated (4.23 and 4.26 say which of its statements they extend); no shortcut (1.2(c) and 4.22(d) give the general statements beside the Galois cases); one direction of supply.

**Sources: the seeded sample (15 of 15 agree).** Paths under lean/OAI/NumberTheory/EllipticRank of openai/math at commit 25d68c0; lines of the worker's extraction of each file.

| Section | Declarations opened | Outcome |
| --- | --- | --- |
| 1.3 | AM/Production.lean: `Program` (19–23), `script` (32–47), `broad` (49), `countable_key` (53–66), `Production` (69–72), `frame` (79–92), `rich` (96–97) | agrees: sidecar with `Aux := Empty`, depth `2 * s.bar`, labels the primes, groups `s.group` |
| 1.6 | AR/Raw.lean: `pick`, `pack`, `raw_vol` (39), `poke`, `pick_poke` (63), `strut_one/add/mul` (81–105), `block_eq` (111); AR/Screen.lean: `volume_eq` (35), `N_size`, `s_size`, `dimensions` (63), `pick_poke`, `block_lane`, `proj_lane` | agrees, with Airy exactly where (c) has it |
| 1.7 | AR/Refrain.lean: `Six`, `chord`, `first`, `note`, `chorus`, `full_note`, `face_note`, `chorus_ent` (81, needs `Db.Invariant`), `gong`, `gong_ent` (107); AR/Score.lean: `rate_gate`, `cost_gate`, `rate_full` (= volume + volume), `cost_full`, `Limit`, `Sharp`, `fine_note`, `norm_note`, `fee_note` | agrees |
| 2.11 | AM/Pitch.lean: `N`, `n`, `k`, `log_unit` (27), `offset` (36), `width` (42), `str`…`epstr` (56–77), `H_s`, `s_z`, `z_M`, `M_eps`, `eps_N` (79–97), `On` (99), `On.width`, `start` (111–134) | agrees clause by clause with the fourteen dial hypotheses a0–a13 |
| 2.15 | AM/Provisions.lean: `Provisions` (26–29), `privileges`, `pitch`, `runnable` (49, takes `Oracle.Ready`), `playhouse` (80, takes Ready and a delivery) | agrees |
| 3.17 | AM/Menu/Flyer.lean: `fold`, `trim`, `tix`, `tix_pos`, `raw`, `stripe`, `widths`, `sku`, `sku_band`, `Print` (78–83), `print_sku` | agrees |
| 3.18 | AM/Menu/Retail.lean: `Box` (21–26), `Retail` (35–40), `regret`, `exists_index`, `index`, `pick`, `index_spec` (65–71) | agrees |
| 3.19 | AM/Menu/Baskets.lean: `baskets` (14–16); AM/Menu/Placard.lean: `box`, `approx`, `Code` (46), `Bid`, `code`, `cover` (67), `program`, `works` (86), `choreography` (96, under WAPI) | agrees; the Lean theorem has the library's set, with `Fintype` for two of its three `Finite` |
| 4.21 | AM/Supply/Steps.lean: `fresh` (29–32), `coherent_zero`, `form_zero`, `cube_walk` (56), `direct_walk` (72–77) | agrees: `0 < s.m n`, `0 ≤ v`, `1 ≤ g`, `bill s n g 1`, `duty s n c g v 0` |
| 4.24 | AM/Supply/LiftCurtain.lean: `output`, `coords`, `card_coords`, `Loom` (62–66), `diameter` (77, no Grading), `supplement`, `det`, `supply` (107), `gap`, `gap_nonneg`, `floor_gap` (143), `rebate` (159), `price`, `spin_loom` (175) | agrees, with the split of hypotheses that 4.24 states |
| 4.25 | AM/Supply/Cashier.lean: the masked difference of 4.25 with `masked` and its reading lemma, `refund`, `one_prime` (69–73), `remit` (102–106) | agrees |
| 4.26 | AM/Supply/Guest.lean: `rightward` (31), `utility` (43–45), `guest` (68–71), `guest_batch` (79–82) | agrees: Grading and Harvest enter after `rightward` |
| 5.30 | AM/Offers/Balcony.lean (`nv`, `np`, `coefficient`, `order_pos`, `dep_eq`, `wax`, `glitter_decay`, `tax_value`, `amp_mod`, `due_value`), Aisle.lean (`unit_par`, `unit_rent`, `rent_pos`, `upper`, `disc`, `units`, `Fit.regional`, `Fit.normal`), FrontDesk.lean (`Fit.nominal`, `Fit.widths`, `Fit.logs`, `Fit.box`), Dues.lean (`mult`, `exact_factor`, `Fit.mild`, `Fit.entry`, `Fit.due`), HouseFull.lean (`Fit.slop`, `Fit.house`) | agrees, including which clauses stand before the `OffBook` variable |
| 5.31 | AM/Offers/Masks.lean: `free` (28), `mask` (38–39); AM/Offers/Clearance.lean: `cash`, `Discount`, `direct` (44, `1 ≤ f.y`), `clearance` (76–80) | agrees |
| 5.36 | AM/Offers/Ticket.lean: `Stock` (52–56), `Backed`, `stock` (65–68) with a = max(min(e, r/par), 0), b = max(p/rent, h) | agrees |

The author flagged no locator as unverified. The manuscript locators were opened too: OAI26TSF Section 8.2 (p. 171), Theorem 8.19 (p. 175), Section 15.1.1 (p. 398), Theorem 15.1 (p. 399), Section 15.1.4 (p. 401), the paragraph on the cancellation of the discriminant (p. 412); OAI26BSD Definition 3.29 (p. 50), Definition 3.30 (p. 51), Section 3.5.1 (p. 62), Definition 3.42 and Proposition 3.43 (p. 63). Each is on the printed page given, and the lines of 5.35 on them hold (ε∗ = exp(−n^.25) and n^(−.5) in Theorem 8.19; R = D⁻¹·log|disc K| in 15.1.1; the mesh 1/n in 15.1.4; "all places above primes up to d" in 3.5.1; the four scales of 3.42; Δ ≥ −μν and Δ ≤ C·t·ν·log(2/λ) in 3.30).

**Adversarial pass.**

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.19(a), `finite_setOf_commonPrice_lt` | K = ℚ, one-point σ, ι, κ, r = 1 | b ∈ {±1, ±2} (log 3 = 1.0986 > 1); b = ±1 gives a ∈ {0, ±1, ±2}, b = ±2 gives 2a ∈ {0, ±1, ±2}; union {0, ±1, ±2, ±1/2} | 7 families, as the Check says | none |
| same, junk values | σ empty; ι empty; no clearing b | set of levels is all of ℝ, `sInf` = 0, one family; one matrix; cannot occur for σ finite nonempty (a common integer denominator exists), and the levels are ≥ 0 because logHouse ≥ 0 | finite in each case; `commonPrice A < r` always yields a clearing b at r | none |
| same, `Finite σ` | σ = ℕ, values in {0, ±1} | all cleared by b = 1 at 0; 3^ℕ families of price 0 | hypothesis needed and present | none |
| 3.19(a), route | algebraic integer x of degree e, conjugates ≤ e^r | Mahler measure ≤ e^(r·e), absolute height ≤ e^r, by `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` | finite by `TauCeti.finite_setOf_absMulHeight₁_le` | none |
| 3.19(b), box | ε = 1/2: x = −0.4, 0.4; ε = 1/4, b = 1 | ⌊−0.8⌋ = −1, ⌊0.8⌋ = 0; values −4, …, 4 | floor separates what truncation merges; nine values | none |
| 3.19(b), cover | bids x, y with equal codes | widths of y.i.sku ≤ widths(y.f) ≤ widths(x.f) + tix; log b.a ≤ log s_y.a ≤ log s_x.a + tix; same columns and m(n) | Print_(x.f)(y.i.sku, tix) | none |
| 3.18 | U = {u, w}, (e, h) = (1, 1), (0, 0), ask (1, 1/2) | regret(u) = max(0, 1/2) = 1/2, regret(w) = max(1, −1/2) = 1 | pick = u; bound 1/2 + tix | none |
| 3.17 | ε < 0 | widths of sku(d) equal the flyer's, not ≤ them plus ε | Print(sku(d), ε) fails, as the Check says | none |
| 3.16(a) | ℚ, A = (1/2), d = 2 and d = 1 | form = 2y − x; act((1/2)) = 0 (RestrictionSpacesOfStationsPartII §1.3(a), its Check), form = y | denominator needed | none |
| 1.2, 1.2(c) | ℚ(i), Π = {2, 3}; ℚ(∛2) | 2·2 = 4 places, weight 1/2 each, 1 per prime; prime ideals would give 2; three maps into each ℂ_p | as stated; Galois not needed for the count | none |
| 1.3(b) | keys of a script | `Option U ⊕ Table ⊕ J ⊕ Stub` onto the four kinds of key; U, J, Stub finite, tables integer functions on a finite type | countable | N01 |
| 1.6 | one slot, one row, pad = 2 | pick_1∘poke_1 = id; poke_1∘pick_1(x_0, x_1) = (0, x_1) | left inverse only | none |
| 1.7 | rates | rate(full) = 2·volume = vol(Pair r); rate(gate) = volume | Quality as stated | none |
| 2.10 | exponents | N0 = 2^(Qb/2^13); 640/2^20 = 0.00061035 ≥ 0.00057 > 512/2^20 = 0.00048828; 10000·J⁵·log 2 = 10000·N0^30·log 2 ≤ N0^40; (2·N0^5)^(17/16) ≤ N0^6/2 | 5 is least; bounds hold | none |
| 2.11 | floor; dial clauses | logUnit(10) = ⌊14.427⌋ = 14, 14·log 2 = 9.704 ∈ [9, 10]; logUnit(2) = 2, 3·log 2 = 2.079 > 2; d^10000 = N0^(2·10^6); (bell^30)^10000 = 2^(300000·Qb^21) ≤ 2^(Qb^76); 100000·N0^200·bell^20 ≤ bell^30 | as stated | none |
| 2.12 | Slack | supplier: Slack_i = 2^⌊Qbits_K/idx^i⌋ ≤ N0^40 = 2^(40·Qb/2^13) | bound holds; equality as written does not match the supplier | C01 |
| 2.15 | Runnable clauses | Ej_16 < Ej_17 ≤ level; 1 ≺_(Ej_50) Ej_55; #retain = #primes·dg ≤ Cloud_(6.3·10^8) | each clause of 1.5(b) met | none |
| 4.21 | u_j < 0 for all j | integer coordinates with \|c\| ≤ e^u < 1 are 0; one letter, e_x = 0, C·Σu ≤ 0 | (a) true for all real u | none |
| 4.22(b) | ℚ, kit (1), d = 1, A_j = (1), u = v = q = 0, x_j = −1, y = 1 | surcharge = log 1 + 0 + 1 = 1; form = 1 + #J; bound e^(8 + log(#J + 1)); e^8 = 2980.958 | term log(#J + 1) needed from #J = 2980 | none |
| 4.24 | (i) at g = 1; (v) | 2 ≤ e^4 = 54.6; 1 + 2e^(−1) = 1.7358 > e^(e^(−1)) = 1.4447; floor ≥ e_k/#I ≥ C·(Σu + v + D·W − bill) − H(output)/#I = C·(Σu + v − bill − 2D·e^(−g)) + gap | (i), (iv), (v) as stated; (vii): W ≥ top + g + 10 ≥ 11 | none |
| 4.25 | counts | D²·#L = C·D; request of depth h at all (p, j), p ∈ Π | (i) and (ii) as in `one_prime`, `remit` | none |
| 4.26 | A = 0, d = 1, u = v = 0, coordinates in {−1, 0, 1} | entropy #J·C·log 3 = 1.0986·#J·C ≤ C·(2·#J + slush) | the term 2·#J is what covers it | none |
| 4.27(iv) | substitution | price + Σsave·rent ≤ rods·due(y) + #primes·depth·gap; gap ≤ floor − rods·entry ≤ rods·(boxOffice − entry), using raw(x) ≤ n·x and depth ≥ 0 | the stated height | none |
| 4.20 | base | n·pad·#L·deg/pad = n·rods = par | par is the theater's base | none |
| 5.30(a) | n = 10, s.t = 1/4; algebra of due | m = 3, m/n − s.t = 0.05 ∈ [0, 0.1); due/n² = (m/n)((W/n)μ_b + (m/n)κ + (μ_b/ℓ)·coeff·fader⁶/n) against s.t(w·μ_b + s.t·κ); 1/b ≤ μ_b/ℓ ≤ 1/a from (t − 1)/log t ∈ [1, t] | as stated | none |
| 5.30(d), (e) | W; X | W = n·w + 3·overhead + hlog(\|Pod\|ₕ + 1) + fader + 10 (library: the same sum); X ≥ 6, X ≤ (n + 1)·M < n² when 2M < n | as stated | none |
| 5.31 | slot (1, 2), s.t = 1 | μ = log 2 = 0.693, ν = 1/2; (iii) needs v = n(y − 2·fold) ≥ 0, true for y ≥ 1; (iv): fare(y) at factor 1 minus s.t·ν·rd/2 is y·ν + coeff·self | as stated | none |
| 5.36 | e < 0; e > r/par | a = 0 ≥ e, so e − a < 0 and max(e − a, b − h) = b − h ≈ 0; a = r/par, e − a ≲ 0 | max(e − a, b − h) + tix ≈ 0 | none |
| 5.32 | ℚ(i); load | disc = −4, rd = log 4/2 = log 2 = diff(2); load(e) = e/n is RestrictionSpacesOfStationsPartII §1.2, absent from RestrictionSpacesOfStationsPartV §1.5 | Check true; attribution wrong | R01 |
| 5.28 | n = Ej_74 | tix ≈ 2^(−2·Qb^75) > trim = 2^(−100·Qb^76) | the clause needs n above all powers of Ej_75 | none |
| Summary, four headlines | against 2.13, 3.19, 4.27, 5.31 with 5.30(d) | hypotheses compared clause by clause | each is a statement the layers make | none |

**Lean.** `lake env lean` on `packages/InterpolationAtRetainedPlacesPartII/Suggested.lean` from the content checkout: one message, `declaration uses 'sorry'` at line 101. One-tactic probe on the only theorem, each on a copy: `simp`, `simp [commonPrice]`, `rfl`, `infer_instance`, `exact Set.toFinite _`, `exact?`, `decide`, `aesop` all fail; it is not padding. The six elaborated types carry every binder (`[Field K] [NumberField K]`, `[Fintype ι] [Fintype κ]`, `[Finite σ]`, universes `u_1`–`u_4`), equal to the README's 3.19(a) and its Universes bullet. The five definitions have the bodies of the owner's Lean file (RestrictionSpacesOfStations at the head of its open pull request, which declares them in its own namespace and does not state the finiteness). Library declarations opened at the pins: `NumberField.Embeddings.card` and `NumberField.Embeddings.finite_of_norm_le` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean; the latter under `[NormedField A] [IsAlgClosed A] [NormedAlgebra ℚ A]`, as the contract says), `PadicComplex.isAlgClosed`, `PadicComplex.charZero` (Mathlib/NumberTheory/Padics/Complex.lean), `IsGalois.card_aut_eq_finrank` (Mathlib/FieldTheory/Galois/Basic.lean), `NumberField.house` (Mathlib/NumberTheory/NumberField/House.lean), `TauCeti.finite_setOf_absMulHeight₁_le`, `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` (TauCeti/NumberTheory/Height/Absolute.lean). Every backticked name of the README is one of these or one of the six declarations of the Lean file. Neither pinned library has a soundstage, a desk, a setup or a common price, so the docstring's four "not statable" entries stand.

**Headlines.** Premises (2.13), finite menus (3.19), the four supplies (4.27), stock at a playhouse (5.31 with 5.36). Statable at the pins and stated: 3.19(a). Named in the module docstring as not statable, with their missing carriers: the other three, with Retail, the choreography, nil sales and keys.

Downstream use: the premises 2.13 (used by InterpolationAtRetainedPlacesPartIII for the premiere), 9 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; the goal → ObstructionToMixingPartIII §6.21(d); Hospitality → SimultaneousArithmeticRealization §4.16(a); Uniform(K0) → SimultaneousArithmeticRealization §4.17(a); soundstage → 1.1(b); z.K0 = ★K0 and the internal u → HyperfiniteLengthCategories §2.4 with RestrictionSpacesOfStations §1.5; internal scenery → 1.2; Premises → 2.13 with 1.1, 2.11, 2.12 and ObstructionToMixingPartIII §6.21(b); snapshot → 1.4.
Downstream use: the stock theorem 5.36 (used by Parts III to V), 7 clauses: OffBook → 5.28; fitting advert → 5.29; ★Backed → 4.20(b); moderate at Ceiling → HyperfiniteLengthCategoriesPartII §1.2; ≲ → HyperfiniteLengthCategoriesPartII §1.1; par, rent → 4.20(b); Stock → 5.29.
Downstream use: finite menus 3.19(a), 3 clauses: number field and matrices → Mathlib; common price → RestrictionSpacesOfStations §1.2 (written out in the Lean file); finiteness → the theorem stated in Lean.

**Duplication and overlap.** Searched the open roadmaps and main for a finiteness of families of bounded common price: only RestrictionSpacesOfStations §1.2(c), which gives a clearing scalar and no finiteness. No open pull request changes this roadmap, drops an id it cites or adds one it adds, and main has no second copy.

Overlap check: read RestrictionSpacesOfStationsPartIII, GlobalAndLocalRegisters, SimultaneousArithmeticRealizationPartV, RestrictionSpacesOfStations, SimultaneousArithmeticRealizationPartIII (no roadmap on main is close); shared objects and owners: clearing prices, kits, slots → RestrictionSpacesOfStations; carts, clients, sepBill → RestrictionSpacesOfStationsPartIII; frames, readers, deliveries → GlobalAndLocalRegisters; Audience's proof → SimultaneousArithmeticRealizationPartV; this roadmap owns none of them and cites each.

**Supplier order.**

```text
depcheck: 152 roadmaps, 805 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations; PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartII; PressureLawsAndTaggedPacketsPartIV; GlobalAndLocalRegisters; SimultaneousFeasibilityOfPrices; RestrictionSpacesOfStationsPartII; RestrictionSpacesOfStationsPartIII; PressureLawsAndTaggedPacketsPartIII; PressureLawsAndTaggedPacketsPartXI; RestrictionSpacesOfStationsPartV
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line (pull-request numbers and commit ids left out of the second output). The roadmap is the last line of the merge order, after every supplier the order lists. The signed citations of the *Needs:* lines, each opened at the supplier's head (on main for DiophantineApproximationAndTranscendence):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §§1.4, 1.5, 1.6, 1.7 | yes | yes |  |
| 1.2 | RestrictionSpacesOfStations §§1.4, 1.5 | yes | yes |  |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes | yes |  |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes |  |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 | yes | yes |  |
| 1.3 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes |  |
| 1.3 | GlobalAndLocalRegisters §§1.2, 1.3 | yes | yes |  |
| 1.5 | GlobalAndLocalRegisters §2.5 | yes | yes |  |
| 1.5 | PressureLawsAndTaggedPackets §1.5 | yes | yes |  |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes |  |
| 1.6 | GlobalAndLocalRegisters §§3.7, 3.8 | yes | yes |  |
| 1.7 | SimultaneousFeasibilityOfPrices §1.3 | yes | yes |  |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes |  |
| 1.7 | GlobalAndLocalRegisters §3.9 | yes | yes |  |
| 1.8 | GlobalAndLocalRegisters §5.15 | yes | yes |  |
| 1.9 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes |  |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes |  |
| 2.10 | SimultaneousFeasibilityOfPrices §1.5 | yes | yes |  |
| 2.13 | PressureLawsAndTaggedPackets §2.1 | yes | yes |  |
| 2.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes |  |
| 2.14 | GlobalAndLocalRegisters §§1.1, 1.2, 1.3, 1.4 | yes | yes |  |
| 2.14 | PressureLawsAndTaggedPackets §§1.1, 1.4, 2.1 | yes | yes |  |
| 2.15 | GlobalAndLocalRegisters §5.15 | yes | yes |  |
| 2.15 | PressureLawsAndTaggedPackets §2.1 | yes | yes |  |
| 3.16 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes |  |
| 3.18 | RestrictionSpacesOfStations §1.2 | yes | yes |  |
| 3.19 | RestrictionSpacesOfStations §§1.1, 1.2 | yes | yes |  |
| 3.19 | PressureLawsAndTaggedPackets §2.1 | yes | yes |  |
| 3.19 | DiophantineApproximationAndTranscendence §0.3 | yes (main) | yes |  |
| 4.20 | PressureLawsAndTaggedPackets §§1.9, 2.3 | yes | yes |  |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes |  |
| 4.21 | PressureLawsAndTaggedPackets §§2.3, 2.12 | yes | yes |  |
| 4.21 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes |  |
| 4.21 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes |  |
| 4.22 | RestrictionSpacesOfStations §§1.1, 1.4 | yes | yes |  |
| 4.22 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes |  |
| 4.23 | PressureLawsAndTaggedPackets §§2.3, 2.12 | yes | yes |  |
| 4.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes |  |
| 4.23 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes |  |
| 4.24 | PressureLawsAndTaggedPackets §§1.7, 2.3, 2.12 | yes | yes |  |
| 4.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes |  |
| 4.24 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes |  |
| 4.25 | PressureLawsAndTaggedPackets §§1.7, 2.3 | yes | yes |  |
| 4.25 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes |  |
| 4.26 | PressureLawsAndTaggedPackets §§2.3, 2.6 | yes | yes |  |
| 4.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes |  |
| 4.26 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes |  |
| 4.27 | PressureLawsAndTaggedPackets §§2.3, 2.6, 2.12 | yes | yes |  |
| 4.27 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes |  |
| 5.28 | PressureLawsAndTaggedPackets §2.1 | yes | yes |  |
| 5.29 | RestrictionSpacesOfStations §1.6 | yes | yes |  |
| 5.29 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes |  |
| 5.30 | RestrictionSpacesOfStations §§1.5, 1.6 | yes | yes |  |
| 5.30 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.3 | yes | yes |  |
| 5.30 | PressureLawsAndTaggedPackets §2.12 | yes | yes |  |
| 5.31 | PressureLawsAndTaggedPackets §§2.5, 2.6, 2.12 | yes | yes |  |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes |  |
| 5.32 | RestrictionSpacesOfStations §1.7 | yes | yes |  |
| 5.32 | PressureLawsAndTaggedPackets §2.5 | yes | yes |  |
| 5.32 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes |  |
| 5.32 | RestrictionSpacesOfStationsPartIII §§1.2, 1.6 | yes | yes |  |
| 5.32 | RestrictionSpacesOfStationsPartV §§1.5, 3.10, 3.11, 3.12, 3.13, 3.14 | yes | §1.5 for rhythm yes, for load no | R01 |
| 5.32 | RestrictionSpacesOfStationsPartII §§1.1, 3.13 | yes | yes | §1.2 (load) missing: R01 |
| 5.33 | RestrictionSpacesOfStations §1.2 | yes | yes |  |
| 5.33 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes |  |
| 5.33 | RestrictionSpacesOfStationsPartII §§1.1, 1.2, 5.19 | yes | yes |  |
| 5.33 | RestrictionSpacesOfStationsPartIII §2.9 | yes | yes |  |
| 5.34 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes |  |
| 5.36 | PressureLawsAndTaggedPackets §2.5 | yes | yes |  |

The citations that stand in the Dependencies paragraphs, read in the suppliers' board designs: InterpolationAtRetainedPlaces §§1.1, 1.3, 2.6, 2.7, 2.9, 2.10, 2.11, 3.12, 3.13, 3.14, 5.19, 6.20 (accepted design; marks, hue, subarray and floor, boxes, slush, Fits and coat, chunk, bill, duty and Copy, dutyB and spin, twist, Masked and Discount, dyadic rolls, broad scripts and rich frames each found in the section cited); HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 3.8, 4.9–4.11 (accepted design); HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 4.12, 5.14 (accepted design; §5.14(b)–(e) read in full: Qbits_i = 2^(idx^(i+1)), Slack, Cloud, Ej_j = 2^(Qbits_K^(j+1)), 1 ≺_(Ej_j) Q_(K+1)); HyperfiniteLengthCategoriesPartV §§1.1, 1.2 (accepted design); ObstructionToMixingPartIII §§6.20, 6.21 (accepted design; N0 = n^128, ballast = N0^200, env(L), Large with 1 ≺_(Ej_4) L); SimultaneousArithmeticRealization §§1.1, 1.2, 2.7, 2.8, 2.9, 3.12–3.15, 4.16, 4.17 (design not yet accepted; §2.7 has the dial clauses that 2.11 lists and N, n ≥ 10^6; §2.8 vol(S(r)) = ρ·width; §2.9 #retain·wt_K ≤ l; §3.12 Short, Supply and TrueOn at trim 0; §4.17(a) Score = Laws, Harvest, Packets(P, K0/10^8) and Uniform; §4.17(c) some K0 ≥ 10^12 with Uniform(K0)).

**Copyright.** Wording compared at every locator of the sample and in seven manuscript passages; the README's prose shares no sentence with the library's docstrings (the longest common run is two words, "width allowance"), and with the manuscripts only section titles and a six-word run of facts in the first line of 5.35. No table, figure or list is taken over.

Filed text: 35 numbered sections and five unnumbered paragraphs (scope, statuses, owned elsewhere, notation, why it matters) compared; departures: none. §33 is carried as corrected (F05 of the design's first review: the library's `cart_stock`, AM/Offers/Boxcar.lean, has both `OffBook` and `PrismAPI`, read now); §29's theorem stands in 5.36 with its statement unchanged; the filed LinearFormsInLogarithms §3.2 is carried as RestrictionSpacesOfStationsPartII §1.3(b), the supplier section that states the comparison, since that roadmap is not to be cited as a supplier; beyond the filed text the package adds 1.2(c), 4.22(d), the remark of 4.27, the Checks, the Lean file and the library contracts, each true by the rows above.

## Not verifiable

- SimultaneousArithmeticRealization is not on main, is not an open roadmap pull request and is not in the merge order: it is a board design whose two reviews so far asked for changes, with a third submission open. The filed text (board issue 41809) cites it throughout, and so does the accepted design of this roadmap. Its sections were read at the head of that open submission and state what is used, but ids and statements of an unaccepted design can still move; the port of this roadmap should not start before that supplier stands in the merge order ahead of it. Nothing in this package can repair this.
- GlobalAndLocalRegistersPartV §6.16(d), named once under Downstream consumers for the construction of a delivery, could not be opened: that roadmap has only its filed text on the board, which places the construction in its §16(d). No statement here needs it.
- InterpolationAtRetainedPlacesPartIV and PartV, and the three RestrictionToSynchronizedIntervals parts named as consumers, have no text to read; the sentences about what they use are the filed text's.
- The sections outside the sample were compared with the filed text and recomputed where they carry numbers (the table above), not with the library file by file.

Automatic checks set aside as false positives: the seven "found nowhere" leads for citations of InterpolationAtRetainedPlaces, the three HyperfiniteLengthCategories roadmaps, SimultaneousArithmeticRealization, ObstructionToMixingPartIII and GlobalAndLocalRegistersPartV: the first five have accepted designs on the board, the sixth a design under review, and the last is the item above.

## Source issues

- none

## For the human reviewers

- Licence: `commonPrice` and `rowHt` in `Suggested.lean` carry the names, and `commonPrice` the body, of openai/math lean/OAI/NumberTheory/RankCircuits/Square/RowPrice.lean and RowHt.lean; the theorem's set equals that of `baskets` in EllipticRank/Ambient/Menu/Baskets.lean (Apache-2.0, unfilled copyright line).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "24ac6f28eb55da6c2df328a47eefeed517bc8441", "job": "REV-PKG-InterpolationAtRetainedPlacesPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
