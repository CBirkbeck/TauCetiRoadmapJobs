<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46351#issuecomment-8092160560 -->
Review (claude) of 2d89fa8

Verdict: needs_changes

**Source independence:** 21 passages compared with 3 sources (the 15 sampled targets and the routes of 4.14 and 4.28 against OAI26lib; the comparisons (1), (3), (4) and (7)–(9) against OAI26TSF and OAI26BSD at their pages), none shared: the library has identifiers and proofs, the README prose in its own words; largest share OAI26lib, 27 of 46 source-key occurrences in the layers (OAI26TSF 13, OAI26BSD 6); contents compared with OAI26lib's module tree and OAI26TSF's chapters: independent.

**Research link:** The README (Summary, "What the manuscripts state") and OpenAI (2026), OAI26TSF Theorem 15.1 and Theorem 8.19 with §8.2.6, read at pp. 175 and 399: the target Delivered and the strict entropy bound are the formal counterparts of interpolation at all retained places and of the wide-output bound, used in the collection's conditional programme on elliptic L-functions and Tate–Shafarevich groups.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: all three headlines are carried by the OpenAI mathematics collection (openai/math, lean/OAI, read at commit 25d68c0; its preprints are unrefereed). The field test passes on its own: number fields, length categories, entropy inequalities.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The unconditional shades of 4.17(c′) are taken "with the hues of InterpolationAtRetainedPlaces §1.3(b′)" and "§1.4(a′)–(b′)", and that roadmap has no such clauses.

   An implementer of 4.17(c′), and through its route of 4.18(c′)–(d′) and 4.19′, is sent to a definition of the hue and the crayon without PrismAPI that nobody states, so the status "T1" of (c′) has no input to stand on.

   The three places are the statement of (c′) in 4.17 (line 551: "the crayon being taken with the hues of InterpolationAtRetainedPlaces §1.3(b′)"), its route (line 556: "The same with InterpolationAtRetainedPlaces §1.4(a′)–(b′)") and the supplier contract (line 964: "§1.3 (entries and hues, with (b′))"). InterpolationAtRetainedPlaces has no design yet; its only text is the filed text of board issue 41808. There, §3 opens "Assume PrismAPI and K Galois over ℚ" and has clauses (a) and (b) only (entry(n, s, σ) and hue(n, s, σ) are in (b)); §4 opens "Assume PrismAPI and K Galois" and has (a) and (b) only. I searched that filed text and its triage for a primed clause and found none. This is not the first round's F01 over again: that finding was answered by saying that every cited id follows the supplier's filed sections, which I confirmed for the unprimed ids (below); these three ids do not.

   The smallest change is the one 5.24′ already makes for cubeKey and cardKey, and that the Conventions describe for this roadmap's own definitions: in (c′) write "the hues of InterpolationAtRetainedPlaces §1.3(b) and the crayons of §1.4 being taken at the proof of PrismAPI of PressureLawsAndTaggedPacketsPartIII §3.8"; in the route "(c′) The same at the proof of PrismAPI"; in the contract "§1.3 (entries and hues)"; and add "PressureLawsAndTaggedPacketsPartIII §3.8 (for (c′) only)" to the *Needs:* line of 4.17 and to its sentence in the Dependencies of Layer 4. Tested on the instance: with that wording every input of (c′) is a clause that exists, §3(b) and §4 of the filed text of board issue 41808 and §3.8 "The prism statement holds" of PressureLawsAndTaggedPacketsPartIII at its open head, and no primed id of another roadmap remains in the README.

**Summary.** The design needs one change: the unconditional form of the shades, 4.17(c′), takes its hues and crayons from primed clauses of InterpolationAtRetainedPlaces that no text of that roadmap has (R01, P2). The five mathematical findings of the first round (F02–F06) are repaired and agree with the formal library and the supplier sections they cite; its F01 was answered "not actionable in this package" with a reason that I checked and found correct, so it is not raised again. All 15 sampled targets match their locators and the 27 sections of the filed text are carried; there are three small corrections and one format note, none blocking.

## C01 — The Conventions give section ranges for the two earlier parts that their filed texts do not have.

The bullet "The family's suppliers" (line 32) says InterpolationAtRetainedPlaces numbers its sections "… 5.16–5.19, 5.22 and 6.20–6.21" and InterpolationAtRetainedPlacesPartII "… 5.28–5.36". The filed text of board issue 41808 has Layer 5 = §§16–19 and Layer 6 = §§20–21, and no §22; that of board issue 41809 has Layer 5 = §§28–34 and §35 as the comparison with the manuscripts, and no §36. No citation in the README uses 5.22, 5.35 or 5.36, so nothing depends on it; the repair report of the first round noticed the second slip and left it. Write "5.16–5.19 and 6.20–6.21" and "5.28–5.34".

## C02 — Three pointers go to "Checks" or "API" of suppliers whose only text has neither.

The Check "returnTo is a section" of 2.6 cites "InterpolationAtRetainedPlacesPartII §1.6, Checks", the Check on the square root of −1 in 3.11 cites "InterpolationAtRetainedPlacesPartII §2.13, Checks", and the Check "The square law at zero" of 2.9 cites "SimultaneousArithmeticRealization §1.2, API". The filed texts of board issues 41809 and 41546 have no Checks and no API lists, so a reader finds nothing at those pointers. The facts themselves follow from the definitions those sections file (poke_j(x)(l, j′, i) = 0 for j′ ≠ j in §6(a); the premises theorem of §13 is stated for a soundstage "whose field has an internal u with u² = −1"). Cite the section and its clause, without "Checks" or "API". (The pointer "RestrictionSpacesOfStationsPartIII §2.8, Checks" in 5.25 is good: that Check, "No columns", is at the open head.)

## C03 — The Check on the clamp in 5.24 says axis(0) = ⊥ without the hypothesis that gives it.

"For x ≤ 0 the liner is axis(0) = ⊥" (line 776) is a consequence of the first clause of Starry at Size(0) (dim axis(0) = unit·res(0) = 0), as the route of 5.24(e) says ("axis(0) = ⊥ by dimensions", under Starry); 5.24(a) defines the liner before Starry is assumed, and the library proves no such identity without it (Ga/Span.lean has only axis_strip and axis_width beside the definitions). Write "the liner is axis(0), which is ⊥ under Starry".

## N01 — The planned statement 2.3(f) stands as a clause of 2.3, where 4.28 has a section of its own.

Both are statements planned here because their owners are not on main. A reader, and the package stage, which records each planned statement as a section of this roadmap, would find 2.3(f) more easily under a heading of its own (the next free minor id, as 4.28 took); would the author prefer that, or keep the clause and say in the plan's entry that the "section" is the clause.

## The findings of the first round

| Earlier finding | Status | The repaired passage, and what I checked |
| --- | --- | --- |
| F01 (P1), five supplier roadmaps unavailable | answered "not actionable in this package"; the reason holds; not raised again | The reason given is that InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII, ObstructionToMixingPartII, ObstructionToMixingPartIII and SimultaneousArithmeticRealization are filed board targets not yet designed, that the filed text of this roadmap names them as owners, and that the cited ids are their filed sections under the rule "Layer k, section n ↦ k.n". I confirmed each part: the five packages exist at the triage stage with their filed texts (board issues 41808, 41809, 41707, 41708, 41546), none has a design, none is in the merge order; the filed text here ("Owned elsewhere and not restated") assigns them exactly the objects cited; and the layer tables of the five filed texts give the ids used (table below). The one place where a cited id is not a filed section is R01. What remains is the order in which the designs are accepted: see "For the human reviewers". |
| F02 (P2), product formula on an arbitrary zone | repaired | 1.2, Check "The unit counts the copies": "For a legal family of zones U_j of rawWire (j ∈ Chorus), the product zone Π_j U_j of wire(v, big) has dimension the residue sum Σ_j dim U_j (HyperfiniteLengthCategoriesPartIII §4.17(c))… The formula is for product zones only: … the diagonal of K × K has dimension 1, while its two projections have dimension 1 each, of sum 2." §4.17(c) and §2.22(c) of that design read; values in the table. |
| F03 (P2), conjugation in place of multiplication | repaired | 4.28(b), route: "for the unique σ with Frob_v·σ = colour(e_i), namely σ = Frob_v⁻¹·colour(e_i)". OAI26lib DT/Palette.lean, reward_coin (its hypothesis is frobeniusAt v.2 ^ j * σ = a.color) and palette. |
| F04 (P2), the expanded tube must fit | repaired | 4.28(b), route: the window "log(a_i) + 2η < log p − t ≤ log(b_i) − 2η" and "p·expand(tube(−t), k) = (p·e^(−t)/k, p·e^(−t)·(1 + η²)·k) lies inside b_i, as log k ≤ η and log(1 + η²) + log k ≤ η² + η < 2η". DT/Pitch.lean: fits, lx, ly, soil, soil_fits. |
| F05 (P2), missing factor e^t | repaired | 4.28(b), route: "the reward order_i·toll(p, 1) divided by b + (b − a)/(2(k − 1)) = e^(−t)·bill …, that is e^t·order_i·(log p)/(p·bill)". DT/Palette.lean coin; DT/Pitch.lean cost (factor(tube t, k) = e^t·bill); DT/Soil.lean soil_pay. |
| F06 (P2), add-query non-example in characteristic 2 | repaired | 2.3, Check "The add query…": "over a field K of characteristic different from 2 … the answer at (1, 1) ∈ graph a is (0, 2) … Over 𝔽₂ the kernel is the line x = i = j = k = l, y = 0, the image has dimension 5, and RankEcho holds". Recomputed below. |
| C01, no admissible parameters | applied | 4.14, Check "Strict against the harvest", now at η = 1/32, order 26 on (1, 2), B = 0, w = 10; recomputed below. |
| C02, C03, the planned Lean file | applied | Conventions, "Formal statements": the three headlines are named as not statable with the carriers each lacks; the table 1.1(a), the dial inequalities and the count of 4.16(a) are README targets only. |

The repaired patterns elsewhere: I looked for a product formula applied to a non-product (2.10(c), 5.21, 5.25: products only), for a non-example that depends on the characteristic or on a parameter being nonzero (1.1, 2.4, 2.7, 5.23: none; values below), and for a route formula against its library declaration in every sampled T2 route (1.2(d), 4.14, 4.18(b), 4.19, 4.28(b)): no further instance.

## Verified sound

This is a design review; I changed no file of the design and no entry of the manifest. I read the README whole (974 lines), the plan (5 layers, 28 target records, 57 tests, 2 planned statements), the manifest (3 entries) and the filed text whole.

**Seeded source sample.** All 15 sampled targets were read against OAI26lib at commit 25d68c0 (the files are in the worker's cache under the manifest's key; lines are those of the extractions). No locator was flagged as unverified by the author. Abbreviations as in the README.

| Target | Declarations opened | Outcome |
| --- | --- | --- |
| 1.2 | Amb/Rack.lean: Chorus, strut, bank_one, bank_add, bank_mul, legal_bank, chassis (unit 1 at solo, res(Ej 12) at big), gridMotor; Amb/Gauge.lean: gaugeLike, depth_eq (res D = 2B), gauge, pairing, δ = res((Ej 15)⁻¹), lip = res(Ej 16); Amb/Tuning.lean: mesh, rebate (δ.val ≺ at Ej 12), width_mod | matches (a)–(d) |
| 2.7 | Ar/Solo.lean: gate_isGraph (Valid a), play (0 when not valid), play_active (Ready tol a, 0 ≤ tol, Mod tol ⊢ dim ker ≤ res tol · dim hall), button (0 when not admitted) | matches |
| 2.8 | Ar/Ensemble.lean: pulse, pulse_ok, fee_echo (4·volume + pulse + e), ensemble, quartet | matches both statements, with the four validity hypotheses |
| 3.11 | Amb/Showpiece.lean: ScopeLaw, ScopeLaw.action, Showpiece (liner, printing, scope, Pages, PlusPage), Ready (canopy, sale, watered at (mid, big)); Amb/Souvenirs.lean: Souvenirs, traceMask, pins, pin, ear, Imprint, Signed (six clauses); Amb/Premiere.lean; Amb/Delivered.lean | matches; ∃K0 ∀s ∃z ∃b as written |
| 3.12 | Amb/Rehearsal.lean: playhouse_veto, Virtuosity, premiere (Goal, Audience, Hospitality, ∃K0 ≥ 10^12 with Uniform, Ready, Delivery, Choreography P, Virtuosity P ⊢ Delivered, under WAPI) | matches; six hypotheses and two on P, none dropped |
| 4.14 | Ac/Mortality.lean: low_strict_sep, low_strict (IsGalois, PrismAPI, WAPI, Laws, PNT.Basic, Separate, tags, 0 ≤ B, widths, breadth·η ≤ 1, ell·η ≤ 1, 1 ≤ w, B + 7 + w ≤ ell ⊢ η²/(1+η²)·wt·H ≤ #J·100·e^(−w)) | matches statement and the five route steps |
| 4.17 | Ac/Tape.lean: record, replay (valMinAbs), record_replay, replay_zero, channel, album_injective, album_coord, timbre_album; Ac/Sings.lean: Timbre, Range.mono/neg/add/zero, Timbre.add/neg/left/right, timbre_of, Timbre.cap ((x+2)/n, under Laws); Ac/Timbre.lean: sing, play_zero/one/add/mul, shade, shade_mono, shade_play, shade_sing | matches (a)–(c); (c′) is R01 |
| 4.18 | Ac/Released.lean: Curtained (three clauses), letter, Released, release, flicker, flicker_value, Released.zero, Released.flicker; Ac/Cutout.lean: entrance, encore, encore_cut, whole, shortfall, album_cap, peak | matches; the error is pad·2/n + 1/n |
| 4.19 | Ac/Credits.lean: curtain, Keeps.sharp (limit total + |Pod|·2/n + 1/n), cube_sharp, card_sharp | matches |
| 4.28 | DT/Offer.lean: Offer, Move, Offer.move, Offer.collection; DT/Palette.lean: Fits, coin, reward_coin, palette; DT/Pitch.lean: tube, bill, cost, bill_le, fits, soil, soil_fits; DT/Soil.lean: soil_pay, floor_le, soil_palette, area, fresh_tag | matches (a)–(c) and the repaired route |
| 5.20 | Ga/Panel.lean: Panel, soloPanel, piPanel, ear, record, replay, strut_ear, Sock, spool, spool_ext, rewind, spool_rewind, tape, replay_spool; Ga/Cue.lean: Cue, cue_prod, masked, Panel.lot, cue_lot, floor, call, call_injective, tuner, projects_pocket, Projects.refl/fst/snd/trans | matches |
| 5.21 | Ga/Run.lean: Run, strings (1, Ej 12), unit, unit_pos, gaugeVol, panel_strut; Ga/Cable.lean: Path, stepIn, stepOut, here, there, width, sock_vol, spool, lot, lot_fine, cable, pull, push, both; Ga/Feed.lean: Feed, combine, feed_lot, Projects, rc_combine, project, gather, feed_gather, rc_gather | matches |
| 5.22 | Ga/Readout.lean: Plain (Cue and size ≤ M^5), fresh, cold, heardEnt, cold_heard; Ga/Listener.lean: heard, Feed.plain, listen, size_image | matches |
| 5.24 | Ga/Span.lean: axis, liner (min bar (max 0 x)), Starry (dims, widen, sheath), Span; Ga/BoxOffice.lean: lineSums, le_dim_cable, fee_cable, le_dim_cube, free_axis; Ga/Reel.lean: spool_void, tapped_axis, tapped_pair, pairzone_le, pairzone_dim | matches; C03 concerns a Check |
| 5.26 | Ga/TicketHall.lean: boat, Launch, Hall (regatta, span, guard, launch) | matches |

Manuscript locators of the sample, read at their printed pages: OAI26TSF Theorem 8.19 (p. 175), Theorem 15.1 and Definition 15.2 (p. 399), Definition 15.8 (p. 401); OAI26BSD Definition 3.42 and Proposition 3.43 (p. 63), Definition 3.44 (p. 68). Each is where the README says.

**Adversarial pass: computed values.** Rows for the sampled targets, the headlines, the repaired passages and R01. For the statements no repair touched and outside the sample (1.1, 2.4–2.6, 2.9, 2.10, 4.13, 4.15, 4.16, 5.23, 5.25) I rely on the rows of the first round's table, which carry computed values; I recomputed 4.13 and 4.15(c) because 4.14 feeds them.

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| 1.2 Check, unit of the big rack | product of two lines; constant product of Ej_12 copies of dimension m; diagonal of K × K | 2 = 1 + 1; res(Ej_12)·m = Σ_j m; diagonal: dim 1 against 1 + 1 = 2 | holds for products, fails for the diagonal, as the Check now says |
| 1.2(b)–(d) | δ against Ej_12; depth | δ = res(1/Ej_15), and Ej_15 exceeds every standard power of Ej_12 (HyperfiniteLengthCategoriesPartII §5.14(e)); depth res(2·bar) = 2B | consistent with the library's δ, lip, depth_eq |
| 2.3 Check, add query | V = K, a = b = id, c = 0; K = ℚ, 𝔽₃, 𝔽₂ | report (i − x, j − x, k − x, l − j, y, y + i + j) on 6 inputs; kernel {i = j = k = l = x, y = 0, 2x = 0}: dimension 0 (ℚ, 𝔽₃), 1 (𝔽₂); rank 6 > 5, resp. 5 ≤ 5; answer at (1, 1): (0, 1) + (0, 1) − (0, 0) = (0, 2) | fails exactly when 2 ≠ 0 |
| 2.3(f), the planned criterion | X = Y = K: full relation, 0 × K, diagonal, zero relation on X = Y = 0 | (dim R, dim X, dim dom R) = (2, 1, 1): fails dim R ≤ dim X, not a graph; (1, 1, 0): fails dim X ≤ dim dom R, not a graph; (1, 1, 1): graph of id; (0, 0, 0): graph of 0 | each hypothesis excludes one non-graph; route uses HyperfiniteLengthCategoriesPartIII §§3.9(c), 3.11(b), (d), 3.12(a), all read |
| 2.7(b) | tol = 0; tol = 1; a table that is not valid | bound 0 (injective); bound dim hall (vacuous); play = 0 has kernel dim hall, and Ready gives Valid (library: ready_valid), so the junk value never meets the bound | consistent |
| 2.8 | dim hall = 1, dim line Y = 1 | syndromes Du(Du V): 4; threshold 4·1 + 1 = 5, as RankEcho of 2.3; library fee bound 4·volume + pulse(Y) + e | constants agree through dim hall = res(volume) |
| 3.11(d), Imprint at the big rack | graph(big) = ⊥; graph(big) = Π_Chorus graph(solo) | ear images: ⊥ ≤ pegs; ear_j of the product = graph(solo) ≤ graph(solo) | inclusion, not equality, as the Check says |
| 3.11(f) / 3.12(c) | P ≡ false; K0 | Virtuosity(false) true, Choreography(false) false once one scenery has Premises; K0 of Delivered is the K0 of Uniform, both ≥ 10^12 | the conjunction is not vacuous; quantifiers ∃K0 ∀s ∃z ∃b as in Amb/Delivered.lean |
| 4.13 | N = 10^6, n = N^10000 | (d): N + 7 + N² ≤ N³ = 10^18 ≤ n·N^(−10)/2 since 2N^13 = 2·10^78 ≤ n; 2n·N^(−98) ≤ n·N^(−10)/2 since 4 ≤ N^88; (e): 200·ε^97 ≤ 200·4^(−97) < 1 | chain correct |
| 4.14 Check | ℚ, one entry of order 26 on (1, 2), η = 1/32, B = 0, w = 10 | breadth = 26, breadth·η = 0.8125; ℓ = 26·log 2 = 18.021827, ℓ·η = 0.563182; 17 ≤ 18.02; η²/(1 + η²) = 1/1025; 102500·e^(−10) = 4.653493; Harvest 100·log 48.021827 = 387.17, floor 100·log 4 = 138.63 | all hypotheses met; ℓ(e) = wt·Σ m_i ℓ(b_i) and breadth(e) = wt·Σ m_i as in PressureLawsAndTaggedPackets §2.6 and in DT/Soil.lean (ell_nonneg, breadth_nonneg) |
| 4.14 route, step 2 | any η ≤ 1/4 | a·μ_tube = η²/(1 + η²) ≤ 1/17, wt_K ≤ 1, ℓ − 6 − B − w ≥ 1 | d ≤ (ℓ − 6 − B − w)/a |
| 4.15(c), as it feeds on 4.14 | η = ε, w = N², B = surcharge + n(x − fold) | N + 7 + N² + 2nN²·N^(−100) ≤ n·N^(−10) is 4.13(d); ℓ(e) ≤ breadth(e) since ℓ of a band with b ≤ 2a is ≤ log 2 < 1; 100·e^(−N²) ≤ ε²/(1 + ε²)·ε^101 cancels to H/D ≤ #L·ε^101 | consistent |
| 4.17 | ℤ/4; Within(0, s), Within(0, t); (1/2)·2 over ℚ | valMinAbs: 0, 1, 2, −1 (Mathlib: val if val ≤ n/2, else val − n); 1 + 1 = 2 ≤ e but > e⁰; (1/2)·2 = 1 in K, while act(1/2)∘act(2) = 0 through integral entries | the tie, the +1 and the action by the matrices themselves are all needed |
| 4.17(c′) | the clauses cited | filed §3 of board issue 41808: clauses (a), (b); §4: (a), (b); primed clauses: 0 found | R01 |
| 4.18 | span(a) = 0; pad = 1, x_0 = 0; cap | Within(−n·fold) with −n·fold < 0 forces 0; peak 0 + 2/n + 1/n = 3/n; cap (n·span + 2)/n = span + 2/n | consistent with Released.zero, peak, album_cap |
| 4.19 | cube(0) | limit |Pod|·2/n + 1/n = (2·Ej_14 + 1)/n; y = 0 ≤ μ | consistent with Keeps.sharp |
| 4.28(b), colour | C₂: Frob = c, colour 1; Frob = 1, colour c | σ = c⁻¹·1 = c (c·c = 1); σ = c | one σ each time |
| 4.28(b), expanded band | η = 1/4 | log k = log 1.25 = 0.2231 ≤ 0.25; log(17/16) + log 1.25 = 0.2838 < 0.5 = 2η; general: η² + η < 2η for η < 1 | inclusion holds on the window |
| 4.28(b), reward and limit | η = 1/4, order 1, p = 2, t = log 2; bill | bill = 1 + 1/16 + 1/8 = 1.1875; e^t·log 2/(2·1.1875) = 0.583703; e^(−t)·bill·reward = (log p)/p | matches coin and soil_pay |
| 4.28(b), floor | ℓ = breadth = 4, η = 1/4; general | 1.1875·(4 − 6) = −2.375 < 4 − 4 = 0; in general bill·(ℓ − 6) ≤ ℓ + ηℓ − 6 ≤ ℓ − 5 < ℓ − 4 ≤ ℓ − 4η·breadth | strict, as floor_le |
| 4.28(b), averaging | D colours, D embeddings over each p | Σ_σ wt·Σ_v m(σ, v) = wt·D·Σ_i Σ_p coin; Σ_σ r = D·r | some σ has r ≤ wt·Σ_v m(σ, v), as palette |
| 4.28(c) | one lane; #J lanes; rate | per lane: ht″ − ht′ ≤ (e′ − e″)((B + w)/a − wt·Σ r_v) + 100·e^(−w)/a ≤ −d·(e′ − e″) + 100·e^(−w)/a when d ≤ r − (B + w)/a; sums to #J·100·e^(−w)/a and loss ≤ #J·ℓ_b | matches Offer.move and Offer.collection |
| 5.20 | T a point | Sock = Satchel; 2·pad paths read the 2·pad components | (spool(a))_a is the coordinate isomorphism |
| 5.21 | solo; big | strings 1, sock volume 2·volume = rate(full); strings Ej_12, volume Ej_12·2·volume | matches sock_vol |
| 5.22 | n = 2, ent = 3, E = 5, Z = nE = 10 | n·ent/Z = 6/10 = ent/E = 3/5; count(x) < Γ ≤ M ≤ M^5 needs M ≥ 1, which Γ > 1 gives | normalisation by E(r) |
| 5.24 | bar = 2, x = −1, 1, 3; pair zone at y = μ_s | clamp 0, 1, 2; unit·(res x + res μ_s − res μ_s) = unit·res x | consistent; C03 on axis(0) |
| 5.26 | fields of Fair | 3 page classes + 20 fields (RestrictionSpacesOfStationsPartVI §1.2) | Colored gives 3, Launch the other 20 |

**Pinned declarations opened** (Mathlib at the pin): `LinearMap.toMatrix'`, `Algebra.leftMulMatrix` and `Algebra.leftMulMatrix_mulVec_repr` (Mathlib/LinearAlgebra/Matrix/ToLin.lean); `AlgHom.mapMatrix` (Mathlib/Data/Matrix/Basic.lean); `Matrix.compAlgEquiv` (Mathlib/Data/Matrix/Composition.lean; entry at ((i, k), (j, l)), as the contract says); `convexHull_min` (Mathlib/Analysis/Convex/Hull.lean); `ge_of_tendsto` (Mathlib/Topology/Order/OrderClosed.lean, generated by `to_dual`); `Chebyshev.isEquivalent_theta_id` (Mathlib/NumberTheory/LSeries/WeakPNT.lean); `Asymptotics.IsEquivalent.comp_tendsto` (Mathlib/Analysis/Asymptotics/AsymptoticEquivalent.lean); `NumberField.Embeddings.card` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean); `ZMod.valMinAbs` (Mathlib/Data/ZMod/ValMinAbs.lean). All exist under the names the README uses.

**Duplication by object.** Neither pinned library has a file naming Playhouse, Soundstage, Showpiece, a structure Setup or Desk, LengthCategory, Mill, Delivered or RankEcho (0 files each in Tau Ceti and in Mathlib). In the roadmaps on main and at the open heads, "showpiece", "strict entropy" and "rank quer(y)" occur nowhere, and "offer of rate" only in the route of PressureLawsAndTaggedPacketsPartIV §3.6(b), where the planned 4.28 says it belongs.

**The two planned statements.** Both have this roadmap as supplier, because the owner is not on main (PressureLawsAndTaggedPacketsPartIV is an open pull request, HyperfiniteLengthCategoriesPartIII a board design). 4.28 is a section of its own and says where it belongs (its last paragraph and Scope and ownership); its (a) and (c) are stated for every setup over a Galois field, every band and every family of entries, and (b) is the statement on tubes that the harvest's route takes, so nothing in it is special to this roadmap. 2.3(f) is stated for every relation between objects of every length category, says where it belongs, and is not stated in HyperfiniteLengthCategoriesPartIII §3.11, which has the elementwise criterion (d) only (read). Neither is stated by Mathlib, Tau Ceti or another roadmap. N01 is the one remark.

**Supplier resolution.** The open heads are those the first round read (RestrictionSpacesOfStations 6d21986, PartII 8a7fff1, PartIII cd41dea, PartVI befb4d3; GlobalAndLocalRegisters 7c69287; SimultaneousFeasibilityOfPrices a3ca37f; PressureLawsAndTaggedPackets 4300cfd, PartIII 2c122f3, PartIV 9924448; ActivationOfProjectedProductsPartII 63c359e), so its table of sections stands. I reopened the sections the repairs lean on and those of my sample: PressureLawsAndTaggedPackets §2.5 (the sensor clause with the slab (a/k, kb) and the reward bound) and §2.6 (entries, ℓ(e), breadth(e), both clauses of Harvest); PressureLawsAndTaggedPacketsPartIV §3.4(b) (the window sum tends to max(0, y − x)) and §3.6(a), (b) with its route steps 1, 2, 4 and 7; PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(c)–(d); RestrictionSpacesOfStations §1.21 (the regular representation is its last statement); RestrictionSpacesOfStationsPartII §3.8(2) and §3.9(4); RestrictionSpacesOfStationsPartIII §§2.8 (Check "No columns") and 2.12(a); RestrictionSpacesOfStationsPartVI §§1.2, 1.4(a) and 5.31(a); GlobalAndLocalRegisters §5.15(a), (d). The board designs: HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 4.9, 4.12; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 4.12, 5.14(e); HyperfiniteLengthCategoriesPartIII §§2.22(c), 3.9(c), 3.10(b), 3.11(a)–(d), 3.12(a)–(c), 3.13(a)–(b), 3.23, 4.17(a)–(d); HyperfiniteLengthCategoriesPartV §1.2. Each exists and states what is used.

The five suppliers without a design, against their filed texts (the only text they have):

| Supplier (board issue) | Filed layers | Ids cited here | Sample read in the filed text |
| --- | --- | --- | --- |
| InterpolationAtRetainedPlacesPartII (41809) | 1: §§1–9; 2: §§10–15; 3: §§16–19; 4: §§20–27; 5: §§28–34 | 1.1–1.9, 2.13–2.15, 3.16, 3.17, 3.19, 5.28–5.30, 5.32–5.34 | §1 (levels EjS_17, EjS_50; rolls; StageLimits with 10^12 ≤ K0), §6 (pick, poke, Stereo ≅ Π_Pad Raw, airy), §7 (rate(gate a) = volume, rate(full) = 2·volume, Sharp, "Ready gives Valid"), §8 (l = Ej_15, L = Ej_16), §9 (Canopy), §13 (Premises, veto at bell, u² = −1), §14 (booking with Audience), §15 (Provisions, Ejbits_30), §19(c) (Choreography, runbits) |
| InterpolationAtRetainedPlaces (41808) | 1: §§1–4; 2: §§5–11; 3: §§12–14; 4: §15; 5: §§16–19; 6: §§20–21 | 1.1, 1.3, 1.4, 2.6, 2.7, 2.9, 6.21 | §3(b) (entry, hue), §4 (spectrum wires, crayon, spray, act(A)), §6(a) (finite subadditivity under the flow laws), §7 (integer boxes), §9 (Trim, profiles), §21 (pools and product ores); no primed clause (R01) |
| ObstructionToMixingPartII (41707) | 1: §§1–7; … | 1.1 | §1 "Actions of a stock on an object" |
| ObstructionToMixingPartIII (41708) | …; 6: §§19–21 | 6.21 | §21 "The veto" |
| SimultaneousArithmeticRealization (41546) | 1: §§1–6; 2: §§7–11; 3: §§12–15; 4: §§16–17 | 1.2, 2.7–2.10, 3.13–3.15, 4.16, 4.17 | titles of §§2, 7–10, 13–17 ("Signed cell tables, scalars, the square law", "Dials", "Voices, shows, houses, Audience", "Hosts and hospitality", "Scores and uniform fees") |

**Mechanical checks.** The dependency check:

    candidate: InterpolationAtRetainedPlacesPartIII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartVI (the intake inserts it when its design is accepted)
    depcheck: 154 roadmaps, 808 edges, 0 problem(s)

No UPWARD and no CYCLE line. The section check exits with 119 lines, all `UNRESOLVED: … no roadmap has that name`, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Its output, grouped by the line of the README (one output line per citation):

| README line | citations reported `UNRESOLVED … no roadmap has that name` |
| --- | --- |
| 80 | HyperfiniteLengthCategories §2.5 |
| 109 | HyperfiniteLengthCategories §4.12; HyperfiniteLengthCategoriesPartII §5.14; InterpolationAtRetainedPlacesPartII §1.1, §1.6, §1.8 |
| 168 | HyperfiniteLengthCategoriesPartIII §2.4, §3.10, §3.11, §3.12, §3.13, §3.9 |
| 195 | HyperfiniteLengthCategoriesPartIII §3.12, §3.13, §4.15, §4.17; ObstructionToMixingPartII §1.1 |
| 219 | HyperfiniteLengthCategoriesPartII §2.6; InterpolationAtRetainedPlacesPartII §1.3, §1.7; SimultaneousArithmeticRealization §2.7, §3.13, §3.14, §3.15 |
| 246 | HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §3.13, §3.9, §4.17; InterpolationAtRetainedPlacesPartII §1.5, §1.6, §1.7 |
| 269 | InterpolationAtRetainedPlacesPartII §1.7; SimultaneousArithmeticRealization §1.2, §3.15 |
| 287 | SimultaneousArithmeticRealization §3.14 |
| 311 | InterpolationAtRetainedPlacesPartII §1.6, §1.7; SimultaneousArithmeticRealization §1.2, §3.14, §3.15 |
| 334 | HyperfiniteLengthCategoriesPartIII §4.17; InterpolationAtRetainedPlacesPartII §1.6, §1.7; ObstructionToMixingPartII §1.1 |
| 378 | HyperfiniteLengthCategories §3.6; InterpolationAtRetainedPlacesPartII §1.1, §1.6, §1.7, §1.8, §1.9; ObstructionToMixingPartIII §6.21 |
| 408 | HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartV §1.2; InterpolationAtRetainedPlacesPartII §1.4, §1.8, §2.13, §2.14, §2.15, §3.19; ObstructionToMixingPartIII §6.21; SimultaneousArithmeticRealization §3.15, §4.16, §4.17 |
| 443 | SimultaneousArithmeticRealization §2.7 |
| 500 | InterpolationAtRetainedPlaces §1.3, §2.9; InterpolationAtRetainedPlacesPartII §1.2 |
| 531 | InterpolationAtRetainedPlaces §2.6; InterpolationAtRetainedPlacesPartII §1.2; SimultaneousArithmeticRealization §2.10, §2.8, §2.9 |
| 558 | InterpolationAtRetainedPlaces §1.1, §1.3, §1.4, §2.7; InterpolationAtRetainedPlacesPartII §1.6, §3.16; SimultaneousArithmeticRealization §3.13 |
| 589 | InterpolationAtRetainedPlaces §1.1, §1.4, §2.6; InterpolationAtRetainedPlacesPartII §3.16, §3.17; SimultaneousArithmeticRealization §3.13 |
| 617 | InterpolationAtRetainedPlacesPartII §5.28, §5.29, §5.30, §5.33, §5.34 |
| 676 | InterpolationAtRetainedPlacesPartII §1.6; SimultaneousArithmeticRealization §2.8, §3.13, §3.15 |
| 700 | HyperfiniteLengthCategories §2.5; InterpolationAtRetainedPlaces §6.21; InterpolationAtRetainedPlacesPartII §1.8, §5.29 |
| 719 | HyperfiniteLengthCategoriesPartII §1.2; SimultaneousArithmeticRealization §2.9, §3.13 |
| 738 | HyperfiniteLengthCategoriesPartIII §2.7 |
| 769 | HyperfiniteLengthCategoriesPartII §2.6; InterpolationAtRetainedPlacesPartII §1.1, §1.2, §1.8, §1.9, §3.17, §5.28, §5.29, §5.33, §5.34 |
| 800 | InterpolationAtRetainedPlacesPartII §5.28, §5.29, §5.32, §5.33, §5.34 |
| 822 | InterpolationAtRetainedPlacesPartII §2.15, §5.28 |

Its two closing lines: "sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (pull request 9131 at 6d21986); RestrictionSpacesOfStationsPartII (pull request 9230 at 8a7fff1); RestrictionSpacesOfStationsPartIII (pull request 9112 at cd41dea); GlobalAndLocalRegisters (pull request 9167 at 7c69287); SimultaneousFeasibilityOfPrices (pull request 8975 at a3ca37f); PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (pull request 8422 at 9924448); ActivationOfProjectedProductsPartII (pull request 8982 at 63c359e); RestrictionSpacesOfStationsPartVI (pull request 9166 at befb4d3)" and "sections: 119 finding(s) against a2e062915a70 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)". By roadmap: HyperfiniteLengthCategories 5, PartII 5, PartIII 15, PartV 1 (26, board designs in the merge order that the check cannot read; I opened each cited section); InterpolationAtRetainedPlaces 11, PartII 54, ObstructionToMixingPartII 2, PartIII 2, SimultaneousArithmeticRealization 24 (93, the five suppliers of the first round's F01).

**Overlap.** No other open pull request changes this roadmap, none drops an id it cites, and no second copy exists (it is not on main). I read the scope and ownership of the five closest open roadmaps at their heads and searched each for this roadmap's objects (0 occurrences of showpiece, playhouse, premiere, Delivered, strict entropy, rank query or integer table in any of them).

Overlap check: read RestrictionSpacesOfStationsPartIII (owns grids, grid actions, column masks, carts, Sale, mesh parameters, Watered), SimultaneousArithmeticRealizationPartV (owns hinges, plays and the realization theorem), GlobalAndLocalRegisters (owns registers, readers, good worlds, mills, the class of deliveries), SimultaneousArithmeticRealizationPartII (owns decks, piles, table operators of piles) and RestrictionSpacesOfStationsPartVI (owns boats, Fair, Regatta); the lists of roadmaps on main and of roadmaps close in results are empty; nothing shared: this roadmap cites those objects and owns the hall and its action, showpieces and Delivered, the strict bound and the contracts of a run.

**Organisation and completeness.** Five layers named by their mathematics; the order is forced only in part (Layer 4 needs nothing of Layers 1–3, as the guide says) and no layer is a source's chapter: the library's module tree groups Arrow, Ambient, Acoustics and Gallery otherwise (Rack and Gauge sit with Showpiece in Ambient, here in Layers 1 and 3; DeskTheory's offers are brought into Layer 4), and the manuscript's Chapters 8 and 15 are comparisons only. Every section has its *Needs:* line, written with full roadmap names and signs; the one forward need (4.14 on 4.28) makes no cycle. Every theorem has its hypotheses and a locator. No machine path, pull-request number, LaTeX delimiter or `set_option` is in the README; there is no Lean file at this stage.

**Headline theorems.** From the Summary: the premiere (3.12(c), with Delivered 3.11(f)), the strict entropy bound (4.14) and the action of the hall (2.7, 2.9, 2.10(a)). Each matches its layer statement, hypothesis for hypothesis. None is statable at the pins (carriers above), and the Conventions plan a Lean file that names the three in its docstring and declares nothing; nothing is padding because nothing is planned.

Downstream use: the premiere with Delivered (asked for by the filed text and by InterpolationAtRetainedPlacesPartV in the plan's consumers), 9 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; the goal and the veto → filed §21(b), (d) of ObstructionToMixingPartIII (no design yet); Audience, Hospitality, Uniform(K0) with K0 ≥ 10^12 → filed §§15(e), 16(a), 17(a) of SimultaneousArithmeticRealization (no design yet); Ready → HyperfiniteLengthCategoriesPartV §1.2(d); a delivery → GlobalAndLocalRegisters §5.15(d); Choreography(P) → filed §19(c) of InterpolationAtRetainedPlacesPartII (no design yet); Virtuosity(P) → 3.12(b); soundstages, playhouses, sound → filed §§1(b), 8 of InterpolationAtRetainedPlacesPartII; showpiece, Premiere, Gauges → 3.11(b), (e) and RestrictionSpacesOfStationsPartII §4.18(c).

Downstream use: the strict entropy bound (the Summary; consumers 4.15–4.19 and InterpolationAtRetainedPlacesPartIV), 8 clauses: K Galois, setup, Laws → PressureLawsAndTaggedPackets §§1.9, 2.5; desk, H_x → §§1.9, 2.3 there; separated entries, Tagged, ℓ(e), breadth(e) → §2.6 there; PrismAPI, WAPI → PressureLawsAndTaggedPacketsPartIII §3.7 and PressureLawsAndTaggedPackets §2.1; the prime number theorem → Mathlib `Chebyshev.isEquivalent_theta_id`; B, η, w and the three margins → 4.14; offers and moves → the planned 4.28; the bound for one entry → PressureLawsAndTaggedPacketsPartIV §3.6(b).

Downstream use: the action of the hall (the Summary; RestrictionToSynchronizedIntervalsPartVIII in the plan's consumers), 7 clauses: performance, airy, notes, Sharp → filed §§5–7 of InterpolationAtRetainedPlacesPartII (no design yet); mill → GlobalAndLocalRegisters §5.13; hall, booth → 2.6; valid signed cell tables, scalars, Square, Missing, Ready(tol, ·) → filed §2 of SimultaneousArithmeticRealization (no design yet); the notion of an action of a stock → filed §1 of ObstructionToMixingPartII (no design yet); the laws → 2.8, 2.9; the kernel bound with tol ≥ 0 moderate → 2.7(b), 2.10(b).

**Fidelity to the filed text.** Compared section by section with the filed text of board issue 41810: §§1–26 are 1.1–5.26 with every hypothesis, constant and quantifier order kept (among those I checked value by value: the five dial inequalities; B + 7 + w ≤ ℓ(e) and the constant 100·e^(−w); ε^101; (x + 2)/n; pad·2/n + 1/n; M^5; the limit total + |Pod|ₕ·2/n + 1/n; ∃K0 ∀s ∃z ∃b). Statuses are as filed (3.12(c) "T1 given" the same four sections of Part II; 4.14 T2; 4.18(b), 4.19 T2; 1.2(d) T2). Citations follow the filed ones under the rule k.n. The prime number theorem, filed as a citation of PressureLawsAndTaggedPackets, is carried as the citation of Mathlib's `Chebyshev.isEquivalent_theta_id`, which states it (W(x) = θ(e^x)); the route of filed §14, steps (1) and (3), is carried through the planned 4.28. §27 is "What the manuscripts state", nine lines. The renamings (RankEcho, shift, drive, lead, attendance, Within, Bare, Ledger, carousel, stall, top, pegs) are declared in the Conventions. Beyond the filed text: 2.3(f), 4.28, the primed clauses, the block-matrix form of 1.1(a) and the Checks; R01 and C02–C03 concern additions.

Filed text: 27 sections compared; departures: none

Source independence: 21 passages compared with 3 sources (the 15 sampled targets and the routes of 4.14 and 4.28 against OAI26lib; the comparisons (1), (3), (4) and (7)–(9) against OAI26TSF and OAI26BSD at their pages), none shared: the library has identifiers and proofs, the README prose in its own words; largest share OAI26lib, 27 of 46 source-key occurrences in the layers (OAI26TSF 13, OAI26BSD 6); contents compared with OAI26lib's module tree and OAI26TSF's chapters: independent.

Research link: The README (Summary, "What the manuscripts state") and OpenAI (2026), OAI26TSF Theorem 15.1 and Theorem 8.19 with §8.2.6, read at pp. 175 and 399: the target Delivered and the strict entropy bound are the formal counterparts of interpolation at all retained places and of the wide-output bound, used in the collection's conditional programme on elliptic L-functions and Tate–Shafarevich groups.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: all three headlines are carried by the OpenAI mathematics collection (openai/math, lean/OAI, read at commit 25d68c0; its preprints are unrefereed). The field test passes on its own: number fields, length categories, entropy inequalities.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate). There is no Lean file at the design stage; the external library was read, not built.
- The five suppliers InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII, ObstructionToMixingPartII, ObstructionToMixingPartIII and SimultaneousArithmeticRealization have no design. Their 93 citations were checked against their filed texts only, by the layer tables and the sample above; whether their designs will keep these ids and clause letters cannot be checked now.
- That the six hypotheses of the premiere hold, and that Virtuosity and the three contracts are proved, is the work of the roadmaps the README names; this review reads 3.12 as the conditional statement it is.
- The route of 1.2(d) and the scale steps of 4.19(b) are, as the README says, the library's scale tactic; I checked the statements against the declarations, not the tactic.

Automatic checks set aside as false positives: the 26 UNRESOLVED lines for HyperfiniteLengthCategories and its Parts II, III and V (board designs in the merge order; each cited section opened). The 93 lines for the five suppliers are not set aside: they are the fact behind the first round's F01.

## Source issues

- none

## For the human reviewers

- Order of acceptance: five suppliers this design cites in 93 places (board issues 41808, 41809, 41707, 41708, 41546) have filed texts but no design and no place in the merge order; the repair report of the first round asks that they be designed and ordered first.
- Licence: the manifest records the three sources as Apache-2.0 in the publisher's repository; there is no Lean file yet to compare with the formal library's declarations, so that comparison falls to the package stage.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2d89fa8245c9664157603d5dcab9a67767262e00", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartIII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
