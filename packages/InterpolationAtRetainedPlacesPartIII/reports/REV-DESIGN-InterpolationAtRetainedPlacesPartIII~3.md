<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46351#issuecomment-8093484625 -->
Review (claude) of b925a9e

Verdict: accepted

**Source independence:** 20 passages compared with 3 sources (the 15 sampled targets against OAI26lib, which has identifiers and proofs and no prose to share; Theorems 8.19 and 15.1, 15.1.1 and Definitions 15.2 and 15.8 of OAI26TSF and Definitions 3.42, 3.44 and Proposition 3.43 of OAI26BSD against the comparisons (1)–(4), (7)–(9)), none shared; largest share OAI26lib, 30 of 53 source-key occurrences (OAI26TSF 15, OAI26BSD 8); contents compared with OAI26lib's module tree and OAI26TSF's chapters: Layers 2, 4 and 5 draw on the folders Arrow, Acoustics and Gallery as the filed text's layers do, Layers 1 and 3 split Ambient with Dense, DeskTheory enters Layer 4, and no run of layers follows the manuscript's chapters: independent.

**Research link:** The README (Summary, "What the manuscripts state") and OpenAI (2026), OAI26TSF Theorem 15.1 and Theorem 8.19 with §8.2.6, read at pp. 175 and 399: the target Delivered and the strict entropy bound are the formal counterparts of interpolation at all retained places and of the wide-output bound, used in the collection's conditional programme on elliptic L-functions and Tate–Shafarevich groups.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: all three headlines are carried by the OpenAI mathematics collection (openai/math, lean/OAI, read at commit 25d68c0; its preprints are unrefereed). The field test passes on its own: number fields, length categories, entropy inequalities.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the second round (the primed clauses of InterpolationAtRetainedPlaces that no text has) is repaired, its three small corrections and its format note are applied, and the passages the repair changed or added hold against the suppliers and the formal library. All 15 sampled targets match their locators, the three headlines match their library declarations hypothesis for hypothesis, and the 27 sections of the filed text are carried. There are two small corrections and two format notes, none blocking; the five suppliers that still have no design remain a question for the human reviewers, as in the second round.

## C01 — The Check on convexity in 2.5 says every clause of Direct and Voice is an inequality, and one clause of Direct is an equality.

The Check "Convexity of a two-point extra" (line 222) says "each clause is an inequality between affine functions". The plain clause of Direct is an equality: the value of the table at a plain read equals the cast's physical price, which is how the route of 5.22(a) uses it ("the fresh price of the reader equals the physical price of the cast"), and how the library's proof of convexity treats it (OAI26lib, Gate/Unwrap.lean, the field `plain` of the convexity of Direct, an equation rewritten on both tables). Nothing fails: an equality of affine functions is also closed under convex combinations, and the route of 2.5(a) already says "compares affine functions". Write "each clause is an equality or an inequality between affine functions".

## C02 — The Check on (e) in 4.13 bounds the right-hand side from the wrong side.

The Check "(e) uses the bound on log(1/ε)" (line 465) says that at ε = e^(−N³) one has "ε^103/2 = e^(−103N³)/2 < 100·e^(−N²), and (e) fails". The right-hand side of (e) is ε^103/(1 + ε²), which lies between ε^103/2 and ε^103; to see that (e) fails one needs its upper bound below the left-hand side, not its lower bound. The conclusion is true (ε^103 = e^(−103N³) < 100·e^(−N²) as well). Write "ε²/(1 + ε²)·ε^101 ≤ ε^103 = e^(−103N³) < 100·e^(−N²)".

## N01 — The closing paragraph of 4.28 says the owner "is still a pull request".

Line 655: "they belong in that section, which is still a pull request". A reader a year on cannot use the clause; 2.29 says the same thing without it ("It belongs in …; it is stated here in a section of its own"). Drop the relative clause.

## N02 — Three pointers to later parts lost the section numbers the filed text gives.

The filed text (board issue 41810, the scope paragraph and §12) says Virtuosity is proved in Part V §27(a), Span and Guard in Part IV §§11 and 26, and Launch in Part V §23; 3.12 and Downstream consumers name the parts only. Would the author add the family's section numbers in prose, as is done for "the family's §16(d)" of GlobalAndLocalRegistersPartV.

## The finding and remarks of the second round

| Earlier remark | Status | The repaired passage, and what I checked |
| --- | --- | --- |
| F01 (P2), primed clauses of InterpolationAtRetainedPlaces | repaired | 4.17(c′): "the hues of InterpolationAtRetainedPlaces §1.3(b) and the crayons of InterpolationAtRetainedPlaces §1.4 being taken at the proof of PrismAPI of PressureLawsAndTaggedPacketsPartIII §3.8"; route: "(c′) The same at the proof of PrismAPI (PressureLawsAndTaggedPacketsPartIII §3.8), with InterpolationAtRetainedPlaces §1.4(a)–(b) taken there"; contract: "§1.3 (entries and hues)"; §3.8 is on the *Needs:* line of 4.17 "(for (c′) only)" and in the Dependencies of Layer 4. Filed §3(b) of board issue 41808 defines entry and hue, filed §4 the crayon with clauses (a)–(b); PressureLawsAndTaggedPacketsPartIII §3.8 at its open head states "PrismAPI holds", and §3.7 defines PrismAPI as a conjunction, so "at the proof" names one object. No primed id of another roadmap remains in the README or the plan (searched). |
| C01, section ranges of the two earlier parts | applied | Conventions: "5.16–5.19 and 6.20–6.21" and "5.28–5.34"; the layer table of the filed text of board issue 41809 reads "5 (§§28–34) … §35 the manuscripts". |
| C02, pointers to "Checks" and "API" | applied | 2.6: "as poke_0 vanishes off pad 0 (InterpolationAtRetainedPlacesPartII §1.6(a), (c))"; 3.11: "is stated only for soundstages whose field has one (InterpolationAtRetainedPlacesPartII §2.13)"; 2.9: "(SimultaneousArithmeticRealization §1.2(c))" and "§1.2(b)". Each clause read in the filed texts (values below). |
| C03, axis(0) = ⊥ | applied | 5.24 Check: "the liner is axis(0), which is ⊥ under Starry (dim axis(0) = unit·res(0) = 0, Size(0) holding)". |
| N01, the planned criterion as a section | applied | "### 2.29 The graph criterion in a length category", last section of Layer 2; 2.3 cites it in the route of (d), its *Needs:* line and the Dependencies ("a forward need inside this layer"); the plan's target and its entry `graph-criterion-length-categories` name §2.29. |
| First round's F01, five suppliers without a design | settled ("not actionable in this package"); the reason still holds | The five packages still hold a filed text and a triage only, and none is in the merge order; see "For the human reviewers". |

The repaired patterns elsewhere: I searched the README and the plan for a primed clause of another roadmap, for "Checks" or "API" after a supplier's section (one remains, "RestrictionSpacesOfStationsPartIII §2.8, Checks" in 5.25, which exists at that head), for a leftover "2.3(f)", and for an identity stated without the hypothesis that gives it in the Checks of Layer 5: none.

## Verified sound

This is a design review; I changed no file of the design, and the manifest is as the author recorded it. I read the README whole (989 lines), the plan (5 layers, 28 target records, 2 planned statements), the manifest (3 entries) and the filed text whole.

**Seeded source sample.** No locator was flagged as unverified by the author. The 15 sampled targets were read against OAI26lib at commit 25d68c0 (35 files fetched through the sources service from the publisher's repository).

| Target | Declarations opened | Outcome |
| --- | --- | --- |
| 1.2 | Amb/Rack.lean: Chorus (HFin (EjN 12)), strut_one/add/mul, bank_one/add/mul, chassis, gridMotor; Amb/Gauge.lean: gaugeLike, label_mem, depth_eq (res D = 2B), gauge, pairing, δ = res((Ej 15)⁻¹), lip = res(Ej 16); Amb/Tuning.lean: mesh, mesh_finish, rebate, width_mod | matches (a)–(d) |
| 2.5 | Gate/Unwrap.lean: convex_extra, unwrap (through `convexHull_min`); Ar/Broadcast.lean: db, voice, on_rate (+ 1/M_I), on_chorus, on_plain; Ar/Audition.lean: dim_image_le, le_dim_image (fine x, every good w) | matches; C01 concerns a Check |
| 2.6 | Ar/Hall.lean: inscription, dim_inscription, ht_inscription, hall, cap, the Whole instance, dim_hall, ht_hall, line, dim_line; Ar/Booth.lean: booth, solo, returnTo, solo_return, solos_bijective, dims_booth, dim_booth | matches (a)–(d) |
| 2.7 | Ar/Solo.lean: gate_isGraph (Valid a), play, play_invalid, play_active (Ready tol a, 0 ≤ tol, Mod tol), button, button_invalid | matches |
| 2.9 | Ar/Round.lean: play_sum (three validities), play_square; Ar/Steps.lean: play_post, play_pre, play_lane (every a and k), play_missing (Valid a); Ar/Prelude.lean: button_id, button_mul, button_add, channel, button_lane; Ar/Curtain.lean: play_keeps, button_keeps (Sharp u) | matches (a)–(c) |
| 2.10 | Ar/Concert.lean: concert, strike, strike_lane, strike_keeps, ht_strike; Ar/Recital.lean: stable_rect, recital, act, link_pick, link_poke, link_strut, ht_act, recital_active; Ar/Home.lean: box, home, roof_top, ht_roof, dim_home, dim_roof | matches |
| 3.12 | Amb/Rehearsal.lean: playhouse_veto (Provisions z.p ⊢ Veto (Ej 20)), Virtuosity, premiere (Goal, Audience, Hospitality, ∃ K0 ≥ 10^12 with Uniform, Ready, Delivery, Choreography P, Virtuosity P ⊢ Delivered, under WAPI) | matches; the route follows the proof step for step |
| 4.13 | Ac/Wharf.lean: bound, small, beat, room, wage | the five inequalities as stated |
| 4.14 | Ac/Mortality.lean: low_strict_sep, low_strict (PrismAPI, WAPI, Laws, PNT.Basic, Separate, tags, 0 ≤ B, widths, breadth·η ≤ 1, ell·η ≤ 1, 1 ≤ w, B + 7 + w ≤ ell) | matches the statement and steps 1–5 |
| 4.16 | Ac/CastingCall.lean: Seat, aperture, audience, rows, seat_floor, gateWeight, audience_par, audience_rent, audience_pos; Ac/HouseQuiet.lean: subadd, seating, Reach.quiet | matches (a), (c), (d) |
| 4.17 | Ac/Tape.lean: record, replay (valMinAbs), record_replay, replay_zero, channel, album_injective, album_coord, timbre_album; Ac/Sings.lean: Timbre, Range.mono/neg/add/zero, Timbre.add/neg/left/right, timbre_of, Timbre.cap ((x + 2)/n); Ac/Timbre.lean: play_mul, shade (under PrismAPI), shade_mono, shade_play, shade_sing; RankCircuits/Frost/Crayon.lean: entry, hue, hue_mono, crayon | matches (a)–(c); (c′) as repaired |
| 4.18 | Ac/Released.lean: Curtained, letter, Released, release, flicker, flicker_value, Released.zero, Released.flicker; Ac/Cutout.lean: entrance, encore, encore_cut, whole, shortfall, album_cap, peak | matches; the error is pad·2/n + 1/n |
| 4.19 | Ac/Credits.lean: curtain, master_mem, Keeps.sharp (Fit, y ≤ μ, total ≤ e), cube_sharp, card_sharp | matches |
| 5.20 | Ga/Panel.lean: Panel, soloPanel, piPanel, ear, record, replay, record_replay, strut_ear, Sock, pocket, spool, spool_ext, rewind, spool_rewind, tape, replay_spool; Ga/Cue.lean: Cue, cue_prod, masked, Panel.lot, cue_lot, floor, call, call_injective, hear, tuner, projects_pocket, Projects.refl/fst/snd/trans | matches |
| 5.21 | Ga/Run.lean: Run, strings, strings_solo (1), strings_big (Ej 12), unit, unit_pos, gaugeVol, panel_strut; Ga/Cable.lean: Path, stepIn, stepOut, here, there, width, sock_vol, Sock, spool, lot, lot_fine, cable, pull, push, both; Ga/Feed.lean: Feed, combine, feed_lot, Projects, rc_combine, project, gather, feed_gather, rc_gather | matches |

Manuscript locators, read at the printed pages: OAI26TSF Theorem 8.19 (p. 175, OAI26TSF line 8643), §8.2.6 (pp. 180–183), 15.1.1 (p. 398), Theorem 15.1 and Definition 15.2 (p. 399), 15.1.4 and Definition 15.8 (p. 401), §15.2 (p. 406); OAI26BSD Definition 3.42 and Proposition 3.43 (p. 63), Definition 3.44 (p. 68). Each is where the README and the manifest say.

**Adversarial pass: computed values.** Rows for the sampled targets, the headlines and every passage the repair changed. For 1.1, 2.3, 2.4, 2.8, 4.15, 4.28 and 5.22–5.26, which the second round's table covers with computed values and no repair touched, I recomputed the entries that the sampled targets feed on (shown).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.29, graph criterion | X = Y = K: K × K, 0 × K, diagonal; X = 0; route | (dim R, dim X, dim dom R) = (2, 1, 1), (1, 1, 0), (1, 1, 1); X = 0: dim R ≤ 0, R = ⊥ = graph of 0; route: dom R ≤ ⊤ with dim ⊤ ≤ dim dom R gives equality, dim vert R = dim R − dim X ≤ 0 | each hypothesis excludes one non-graph; every step is a clause of HyperfiniteLengthCategoriesPartIII §§3.9(c), 3.11(b), (d), 3.12(a), read | none |
| 2.3(d) through 2.29 | X ≤ V × V with V whole | hypotheses dim X ≤ dim V ≤ dim fst(X) are those of 2.29 at X = Y = V; the library's isGraph has the same two (on zones, den = ⊥) | consistent | none |
| 2.3 Check, add query | V = K, a = b = id, c = 0 | report (i − x, j − x, k − x, l − j, y, y + i + j) on 6 inputs; kernel 2x = 0: rank 6 > 5 if 2 ≠ 0, rank 5 over 𝔽₂ | as stated | none |
| 4.17(c′) | PrismAPI a Prop; t ≤ s; stamp (1, 2) at trim 0.4 | conjunction of clauses (PartIII §3.7), so one proof; m_t(n) ≤ m_s(n) gives the stronger shade; ℓ = 0.693 < 0.8: not ringed, the shade is the trivial mark | every clause of (c) makes sense at the proof; entry needs no PrismAPI, hue and crayon do | none |
| 2.9 Check, Square(0, 0, 0, 0) | F = G = F′ = G′ = 0, c = 0 | agree and apart: no slot with F ≠ 0 ≠ G; cover: hypothesis c ≠ 0 false; Missing(0): 0 vanishes everywhere | holds | none |
| 2.6 Check, returnTo_0∘part_0 | pad = 2, x = (x₀, x₁) | poke_0(pick_0 x) = (x₀, 0) ≠ x if x₁ ≠ 0; pick_0(poke_0 y) = y | a section, not an inverse | none |
| 2.6(b), (d) | U = inscription(full) | dim U = 2·res(volume) ≤ dim fst U + dim snd U ≤ dim fst U + res(volume), so dim fst U = res(volume); res(pad)·res(width) = res(volume) | consistent with dim_hall, dims_booth | none |
| 5.24 Check, axis(0) | Size(0): 0 ≤ 0 ≤ master | dim axis(0) = unit·res(0) = 0, so ⊥; no clause without Starry | ⊥ under Starry only | none |
| 2.5 Check, convexity | clauses of Direct and Voice | plain: equality p(read) = constant; winner, graph, echoes, keeps, keepsSlot, active: inequalities, affine in p | closed under convex combinations either way | C01 |
| 2.7(b) | tol = 0; tol = 1 | bound 0; bound dim hall | injective; vacuous | none |
| 2.10(b) | pad copies | dim ker play(a) = res(pad)·dim ker(recital gate a) ≤ res(tol)·res(pad)·dim booth; res(pad) > 0 cancels | matches recital_active | none |
| 3.12(c) | P ≡ false; K0 | Virtuosity(false) true, Choreography(false) false once a scenery has Premises; the K0 of Delivered is the K0 of the fees | not vacuous; ∃K0 ∀s ∃z ∃b as in the library | none |
| 4.13 | N = 10^6; ε = e^(−N³) | (d): N + 7 + N² ≤ N³ = 10^18, 2N^13 = 2·10^78 ≤ n, 4 ≤ N^88; (e): 200·4^(−97) < 1; without the log bound ε^103 = e^(−103N³) < 100·e^(−N²) | all five hold; the Check's inequality needs the upper bound | C02 |
| 4.14 Check | ℚ, order 26 on (1, 2), η = 1/32, B = 0, w = 10 | breadth·η = 0.8125; ℓ = 18.021827, ℓ·η = 0.563182; 17 ≤ 18.02; 1 + 32² = 1025; 102500·e^(−10) = 4.6535; Harvest 100·log 48.0218 = 387.17, floor 100·log 4 = 138.63 | hypotheses met; values as stated | none |
| 4.14, hypotheses | B ≥ 0, w ≥ 1 | ℓ(e) ≥ 8, so ℓ·η ≤ 1 forces η ≤ 1/8: the range 1/8 < η ≤ 1/4 is empty for 4.14, not for 4.28(b) | not vacuous (row above) | none |
| 4.14 route | step 2; step 5 | wt_K·a·μ_tube = wt_K·η²/(1 + η²) ≤ 1 ≤ ℓ − 6 − B − w; d·e_x ≤ #J·100·e^(−w)/a + ht_x − ht_y + d·e_y ≤ #J·100·e^(−w)/a + ht_x | as rate and the final linarith of low_strict_sep | none |
| 4.28(b) | η = 1/4; general | bill = 1.1875; log k + log(1 + η²) ≤ η + η² < 2η; bill·(ℓ − 6) ≤ ℓ − 5 < ℓ − 4 ≤ ℓ − 4η·breadth (and ≤ ℓ − 6 when ℓ < 6); b + (b − a)/(2(k − 1)) = e^(−t)·(1 + η² + η/2) | strict floor; matches step 7 of PressureLawsAndTaggedPacketsPartIV §3.6(b) at j = 1 | none |
| 4.15(c) on 4.14 | η = ε, w = N², B = surcharge + n(x − fold) | B + 7 + N² ≤ nx − 2nN²·trim is 4.13(d); no ringed stamp forces x ≤ 2N^(−98) < fold | the case split covers the empty family | none |
| 4.16 | one slot, shard one; ℚ(i), #L = 3 | attendance = 2N·ω(c), W = rods·ω(c), E = n·2N·W = attendance·par; rods = 6; rods·ε^101 ≤ mass·rods = mass·par/n | as audience_par, Reach.quiet | none |
| 4.17 | ℤ/4; Within(0, ·) twice | valMinAbs 0, 1, 2, −1; 1 + 1 = 2 ≤ e, > 1 | the tie and the +1 are needed | none |
| 4.18(d), 4.19 | pad = 1, x₀ = 0; cube(0) | 0 + 2/n + 1/n = 3/n; (n·span + 2)/n = span + 2/n; limit (2·Ej_14 + 1)/n | as peak, album_cap, Keeps.sharp | none |
| 5.20, 5.21 | T a point; big rack | Sock = Satchel, 2·pad paths; strings 1 or Ej_12, sock volume strings·2·volume | as tape, sock_vol | none |
| 1.2 Check | product of Ej_12 copies; diagonal of K × K | res(Ej_12)·m (HyperfiniteLengthCategoriesPartIII §4.17(c), zones); diagonal 1 against 1 + 1 | products only, as stated | none |

**Pinned declarations opened** (Mathlib at the pin, by name and file): `LinearMap.toMatrix'`, `Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_mulVec_repr` (Mathlib/LinearAlgebra/Matrix/ToLin.lean); `AlgHom.mapMatrix` (Mathlib/Data/Matrix/Basic.lean); `Matrix.compAlgEquiv` and `Matrix.comp` (Mathlib/Data/Matrix/Composition.lean; entry m i j k l at ((i, k), (j, l))); `convexHull_min` (Mathlib/Geometry/Convex/Hull.lean); `ge_of_tendsto` (Mathlib/Topology/Order/OrderClosed.lean); `Chebyshev.isEquivalent_theta_id` (Mathlib/NumberTheory/LSeries/WeakPNT.lean, θ ~ id at infinity); `Asymptotics.IsEquivalent.comp_tendsto` (Mathlib/Analysis/Asymptotics/AsymptoticEquivalent.lean); `Real.tendsto_exp_atTop` (Mathlib/Analysis/SpecialFunctions/Exp.lean); `NumberField.Embeddings.card` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean); `ZMod.valMinAbs`, `ZMod.coe_valMinAbs` (Mathlib/Data/ZMod/ValMinAbs.lean). All exist.

**Duplication by object.** Neither pinned library names a length category, a playhouse or a showpiece (0 files). In the roadmaps on main and at the open heads: "dim dom", "strict entropy", "showpiece" and "rank quer(y)" occur nowhere; "offer of rate" only in the route of PressureLawsAndTaggedPacketsPartIV §3.6(b), where the planned 4.28 says it belongs. RestrictionSpacesOfStationsPartVI §3.12(d)–(e), "two linear facts in a length category", are other statements (a rank inequality and a range identity), read.

**The two planned statements.** Both have this roadmap as supplier, because the owner is not on main (PressureLawsAndTaggedPacketsPartIV is an open pull request, HyperfiniteLengthCategoriesPartIII a design on the board). Each stands in a section of its own (4.28, 2.29) that says where it belongs, is listed under Scope and ownership, is stated in the generality of its owner's subject (every setup over a Galois field; every relation between objects of every length category), and is stated by no roadmap, Mathlib or Tau Ceti. The plan's two entries and the prerequisites that name them agree with the README.

**Supplier resolution.** Open heads read: RestrictionSpacesOfStations 6d21986, PartII 8a7fff1, PartIII cd41dea, PartVI befb4d3; GlobalAndLocalRegisters e7d3cee; SimultaneousFeasibilityOfPrices a3ca37f; PressureLawsAndTaggedPackets 4300cfd, PartIII 2c122f3, PartIV 9924448; ActivationOfProjectedProductsPartII 63c359e. Sections opened and found to state what is used: PressureLawsAndTaggedPackets §2.6 (entries, separation, μ(e), ℓ(e), breadth(e), both clauses of Harvest); PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9(c)–(d); PressureLawsAndTaggedPacketsPartIV §3.4(b) and §3.6(a), (b) with route steps 1–4 and 7; HyperfiniteLengthCategoriesPartIII §§3.9(a)–(d), 3.11(a)–(d), 3.12(a)–(c), 4.17(a)–(e), and the headings of §§2.4, 2.7, 2.22, 3.10, 3.13, 3.23, 4.15; HyperfiniteLengthCategoriesPartV §1.2(d) (Ready). The headings of every other cited section of these roadmaps and of HyperfiniteLengthCategories and its Part II exist under the ids cited. For the five suppliers without a design I read the filed sections the repair leans on: §§3(b) and 4 of board issue 41808; §§6(a)–(c), 7(c), 13, 17, 28, 29, 33, 34 of board issue 41809; §§2, 7–10 of board issue 41546.

**Mechanical checks.** The dependency check:

    candidate: InterpolationAtRetainedPlacesPartIII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartVI (the intake inserts it when its design is accepted)
    depcheck: 154 roadmaps, 808 edges, 0 problem(s)

No UPWARD and no CYCLE line. The section check reports 122 lines, all of the form `UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:<line>: <Roadmap> §<id>: no roadmap has that name`, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. By roadmap: HyperfiniteLengthCategories 5, HyperfiniteLengthCategoriesPartII 5, HyperfiniteLengthCategoriesPartIII 18, HyperfiniteLengthCategoriesPartV 1 (29, designs on the board that the check cannot read); InterpolationAtRetainedPlaces 11, InterpolationAtRetainedPlacesPartII 54, ObstructionToMixingPartII 2, ObstructionToMixingPartIII 2, SimultaneousArithmeticRealization 24 (93). By README line: 80 (1), 109 (5), 165 (6), 191 (5), 215 (7), 242 (7), 265 (3), 283 (1), 307 (5), 330 (4), 350 (3), 393 (7), 423 (12), 458 (1), 515 (3), 546 (5), 573 (7), 604 (6), 632 (5), 691 (4), 715 (4), 734 (3), 753 (1), 784 (10), 815 (5), 837 (2). Its closing lines: "sections: citations of roadmaps not on main read against the head of the open pull request that adds each" (the ten heads above) and "sections: 122 finding(s) … (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)". The three lines more than in the second round are the *Needs:* line of 2.29.

**Overlap.** No other open pull request changes this roadmap, none drops an id it cites, and there is no second copy (it is not on main).

Overlap check: read RestrictionSpacesOfStationsPartIII (owns the inertia criterion, consequences of the pages, grids and grid actions, column masks, quotes, clients, carts, mesh parameters), SimultaneousArithmeticRealizationPartV (hinges, plays, voices, the realization theorem), GlobalAndLocalRegisters (levels, readers, inputs, good worlds, registers, mills, the class of deliveries), SimultaneousArithmeticRealizationPartII (decks, piles, table operators) and RestrictionSpacesOfStationsPartVI (boats, Fair, Regatta, its own dyes and hues, which its Conventions separate from those of this family); the lists of roadmaps on main and of roadmaps close in results are empty; nothing shared.

**Organisation and completeness.** Five layers named by their mathematics; every section has a *Needs:* line with full roadmap names and signs; the two forward needs (2.3 on 2.29, 4.14 on 4.28) make no cycle; every theorem has its hypotheses and a locator. No machine path, pull-request number, LaTeX delimiter or `set_option`; there is no Lean file at this stage.

**Headline theorems.** From the Summary: the premiere (3.12(c) with Delivered 3.11(f)), the strict entropy bound (4.14, stated in the Summary in its form 4.14′) and the action of the hall (2.7, 2.9, 2.10(a)). Each matches its layer statement and its library declaration. None is statable at the pins (no carrier for playhouses, setups and desks, or length categories in either library), and the Conventions plan a Lean file that names the three in its docstring and declares nothing; so nothing is padding.

Downstream use: the premiere with Delivered (the filed text's headline through Part V; the plan's consumer InterpolationAtRetainedPlacesPartV), 9 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; the goal and the veto → filed §21(b), (d) of ObstructionToMixingPartIII (no design yet); Audience, Hospitality, Uniform(K0) with K0 ≥ 10^12 → filed §§15(e), 16(a), 17(a) of SimultaneousArithmeticRealization (no design yet); Ready → HyperfiniteLengthCategoriesPartV §1.2(d); a delivery → GlobalAndLocalRegisters §5.15(d); Choreography(P) → filed §19(c) of InterpolationAtRetainedPlacesPartII (no design yet); Virtuosity(P) → 3.12(b); soundstages and playhouses → filed §§1(b), 8 there; showpiece, Premiere, Gauges → 3.11(b), (e) and RestrictionSpacesOfStationsPartII §4.18(c).

Downstream use: the strict entropy bound (the Summary; consumers 4.15–4.19 and InterpolationAtRetainedPlacesPartIV), 8 clauses: K Galois, setup, Laws → PressureLawsAndTaggedPackets §§1.9, 2.5; desk, H_x → PressureLawsAndTaggedPackets §§1.9, 2.3; separated entries, Tagged, ℓ(e), breadth(e) → PressureLawsAndTaggedPackets §2.6; PrismAPI, WAPI → PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9 and PressureLawsAndTaggedPackets §2.1; the prime number theorem → Mathlib `Chebyshev.isEquivalent_theta_id`; B, η, w and the three margins → 4.14; offers and moves → the planned 4.28; the bound for one entry → PressureLawsAndTaggedPacketsPartIV §3.6(b).

Downstream use: the action of the hall (the Summary; the plan's consumer RestrictionToSynchronizedIntervalsPartVIII), 7 clauses: performance, airy, notes, Sharp → filed §§5–7 of InterpolationAtRetainedPlacesPartII (no design yet); mill → GlobalAndLocalRegisters §5.13; hall, booth → 2.6; signed cell tables, scalars, Square, Missing, Ready(tol, ·) → filed §2 of SimultaneousArithmeticRealization (no design yet); the notion of an action of a stock → filed §1 of ObstructionToMixingPartII (no design yet); the laws → 2.8, 2.9; the kernel bound → 2.7(b), 2.10(b).

**Fidelity to the filed text.** Compared section by section with the filed text of board issue 41810: §§1–26 are 1.1–5.26 with every hypothesis, constant and quantifier order kept (checked value by value in this round: the five dial inequalities; B + 7 + w ≤ ℓ(e) and 100·e^(−w); ε^101; ε^100 ≤ mass; (x + 2)/n; pad·2/n + 1/n; M^5; ∃K0 ∀s ∃z ∃b; the six hypotheses of §12(c)). Statuses are as filed. §27 is "What the manuscripts state". The prime number theorem is carried as the citation of Mathlib; the route steps of filed §14 through the planned 4.28. The end goal of the filed "Why it matters" opens the Summary, with the three roadmaps it names. Beyond the filed text: 2.29, 4.28, the primed clauses, the block-matrix form of 1.1(a) and the Checks; the repair of this round touched only these. N02 concerns three prose pointers, not a statement.

Filed text: 27 sections compared; departures: none

Source independence: 20 passages compared with 3 sources (the 15 sampled targets against OAI26lib, which has identifiers and proofs and no prose to share; Theorems 8.19 and 15.1, 15.1.1 and Definitions 15.2 and 15.8 of OAI26TSF and Definitions 3.42, 3.44 and Proposition 3.43 of OAI26BSD against the comparisons (1)–(4), (7)–(9)), none shared; largest share OAI26lib, 30 of 53 source-key occurrences (OAI26TSF 15, OAI26BSD 8); contents compared with OAI26lib's module tree and OAI26TSF's chapters: Layers 2, 4 and 5 draw on the folders Arrow, Acoustics and Gallery as the filed text's layers do, Layers 1 and 3 split Ambient with Dense, DeskTheory enters Layer 4, and no run of layers follows the manuscript's chapters: independent.

Research link: The README (Summary, "What the manuscripts state") and OpenAI (2026), OAI26TSF Theorem 15.1 and Theorem 8.19 with §8.2.6, read at pp. 175 and 399: the target Delivered and the strict entropy bound are the formal counterparts of interpolation at all retained places and of the wide-output bound, used in the collection's conditional programme on elliptic L-functions and Tate–Shafarevich groups.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: all three headlines are carried by the OpenAI mathematics collection (openai/math, lean/OAI, read at commit 25d68c0; its preprints are unrefereed). The field test passes on its own: number fields, length categories, entropy inequalities.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). There is no Lean file at the design stage; the external library was read, not built.
- The five suppliers InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII, ObstructionToMixingPartII, ObstructionToMixingPartIII and SimultaneousArithmeticRealization have no design. Their 93 citations were checked against their filed texts only; whether their designs will keep these ids and clause letters cannot be checked now.
- The library files of the sections outside the sample (1.1, 2.3 beyond isGraph and active, 2.4, 2.8, 3.11, 4.15, 4.28, 5.22–5.26) were not reopened in this round; for them I rely on the second round's table, which lists the declarations it opened.
- That the six hypotheses of the premiere hold, and that Virtuosity and the three contracts are proved, is the work of the roadmaps the README names.
- The route of 1.2(d) and the scale steps of 4.19(b) are the library's scale tactic; I checked the statements against the declarations, not the tactic.

Automatic checks set aside as false positives: the 29 UNRESOLVED lines for HyperfiniteLengthCategories and its Parts II, III and V (designs on the board, in the merge order; the cited sections exist there). The 93 lines for the five suppliers without a design are not set aside: they are the fact behind the first round's F01, settled as not actionable in this package.

## Source issues

- none

## For the human reviewers

- Order of acceptance: five suppliers this design cites in 93 places (board issues 41808, 41809, 41707, 41708, 41546) have filed texts but no design and no place in the merge order; this design is accepted ahead of them.
- Licence: the manifest records the three sources as Apache-2.0 in the publisher's repository; there is no Lean file yet to compare with the formal library's declarations, so that comparison falls to the package stage.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b925a9e66a01208c2964103874b271d108bfa1d6", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartIII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
