<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46713#issuecomment-8097908681 -->
Review (claude) of 92b0f4f

Verdict: accepted

**Source independence:** README and docstring compared with 46 texts (45 library files, one manuscript) and 15 sections compared clause by clause with their declarations, none shared beyond a title; largest share OAI26lib, 28 of 28 locator lines (OAI26TSF is cited in the Comparisons only); contents compared with the library's two folders and the manuscript's §15: independent.

**Research link:** 2.11 and 5.26 are the sections and cold-slot parts of "Interpolation at all retained places" (OpenAI 2026, Theorem 15.1 of the Tate–Shafarevich manuscript), which the collection's formal assemblies apply towards zeros and ranks of elliptic L-functions; this rests on the README Summary and on OAI26TSF §15.1 (p. 399), which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): 2.11 and 5.26 are `span` and `blues` of openai/math (unrefereed; published-mathematics test met by the decision). Field: number theory, mathematics. Authors: OpenAI, no match with the package's author. Fit: no carrier at the pins yet.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding, no small correction and one format note. The fifteen sampled sections agree, hypothesis by hypothesis, with the declarations of the formal library they cite; every cited supplier section and clause letter exists in the supplier texts as they are now; the Checks I recomputed are true; and `Suggested.lean` elaborates with no message and rightly declares nothing, since none of the four headline theorems has its carriers at the pins. The format note concerns the unsigned form of the citations of six suppliers on the prerequisite lines, which loses no edge.

## N01 — The six suppliers that are accepted designs on the board are cited on the prerequisite and Dependencies lines without the section sign

The Conventions bullet "The family's suppliers" announces it, and 294 items follow that form, by my count, (`InterpolationAtRetainedPlacesPartIII 5.20`, with the full name before every id). I tested what a reader of those lines loses: nothing. An unsigned id directly after a roadmap's full name is read as that roadmap's section, also when this roadmap has a section of the same number (on a copy, `GlobalAndLocalRegisters 3.99` and `GlobalAndLocalRegisters 5.20` added to the prerequisites of 1.3 were each reported as a missing section of that roadmap, and no cycle appeared), and with this roadmap placed above its suppliers in a copy of the merge order the dependency check moved it back below InterpolationAtRetainedPlacesPartIII, naming the six. The house form has the sign; write `§`/`§§` on these items once the six roadmaps have a text in the repository, and drop the sentence of the bullet that describes the unsigned form then.

## Verified sound

**Automatic checks.** Dependency check: `depcheck: 155 roadmaps, 821 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: 0 findings; the citations of the ten suppliers that are open pull requests were read at their heads. `lake env lean` on `packages/InterpolationAtRetainedPlacesPartIV/Suggested.lean` from the content checkout: no output at all (no error, no warning; the file has no `sorry`, no declaration, no `set_option`).

**Sources (step 2).** No locator is flagged as unverified. All 320 declaration names listed on the `Locators:` lines exist in their 45 files (all cached at commit 25d68c0); none of the 45 files contains `sorry`, `axiom` or `opaque`. For the sample I compared each clause with the signature of its declaration and the `variable` lines in scope:

- 1.3: `box_smul`, `Box.pack`, `separate` (ZipNotes), `released_blend` (Audition), `hear_cap`, `hear_recover` (Concertino), `through` (ThroughSlot): constants 4, 3/n, 10 ≤ n·fold, +1/n and the Laws hypothesis of (d), (f) as stated.
- 2.4: `smash_rc`, `crash_limit`, `score_guard`, `scored_one`, `dim_ceiling`, `dim_zero` (LinePress).
- 2.7: `rolls_size` (no OffBook), `wire_cap`, `roll_pattern`, `roll_end`, `roll_tail` (OffBook), `last_slot`, `seat_covers` (PrismAPI and OffBook); the five fields of Canopy are (a)–(c).
- 2.8: the six fields of `Hem.Bound` in order; `track_pass`, `dim_weld`, `weld`, `apart`, `pad`, `pad_pos`, `pad_size` (y ≥ 0), `tail`, `Ready` (with x + ht A ≤ bar), `ready`, `reserve`, `reserve_red` (p in the menu).
- 2.10: `vx`, `vy₂`, `vy` (crop at B/2, B), `vx_map`, `vy₂_map`, `radix` (widths x, y, w), `stub` (permit false, every other operation 0 or ⊥), `page` (nine fields, matching clauses (1)–(9) of RestrictionSpacesOfStationsPartII §3.8 as 2.10(d) pairs them).
- 3.13: `Bench` (register, ore, Feed, pin in the zone), `Late`, `rows` (basic sets of the f with ZeroCue; the whole set from f = 0), `late`, `off`, `carries`, the `NeBot` instance under OffBook, `lot`, `Nonempty` under PrismAPI and OffBook, `tickets`, `pairs` (G-small I, no hyperfiniteness), `off_all`.
- 3.14: `prod_ent`, `noDoubling` (no OffBook), `reflect` (OffBook).
- 4.17: `axis_read`, `Bench.short_cube`, `axis_diff`, `axis_plus`, `echo_track`, `CardSound` (Spot, Size, Size, Handy), `short_pull`, `short_push`, `wash`, `echo`, `playback`, `wash_test`.
- 4.18: `washed`, `kill_cube`, `detect`, `detect_eq` (Mortal), `detect_all` (Chorister): I G-small and hyperfinite, legal, Spot, pairwise apart, under WAPI.
- 5.19: `Lamp` = Spot and s.t ≤ bar; `lamp_live`, `lamp_extra`, `Lamp.mono`, `Lamp.mu`, `note_*`, `pair_sub`, `mark_add` (Strip x), `marked_ext` (WAPI, no Starry), `sheet_dim` (Starry).
- 5.20: `hull_eq`, `den_prod`, `ribbon_zone`, `ribbon_dim`, `ribbon_play` (Starry, as the layer's opening says), `ribbon_graph` (WAPI), `castLine`, `cast_zone`, `cast_mark`, `ev`, `br`, `res`, `ev_mark`, `br_mark`, `res_mark`, `ev_self`.
- 5.21: `res_ev`, `res_br`, `br_one`, `br_add`, `br_mul` (Handy of the sum, of the product), `br_full`, `louder`, `louder_note`, `ev_louder`, `ev_epi`, `ev_vx`.
- 5.23: `wise`, `jazz`, `club`, `kept_sections`, `club_cold` (13 fields, matching RestrictionSpacesOfStationsPartII §3.9 (1)–(13)), `club_plus` (3 fields, §5.19(a)).
- 5.24: `sold_out`, `mask_fee`, `mem_duet`, `sold_one`, `sold_duet`, `duet_widen`, `mm_guard`.
- 5.25: `side_off`, `solo_wash`, `solo_lane` (no Starry, no WAPI), `cart_playback`, `castCart_zone`, `castCart_dim`, `castCart_lane`, `target_lane`, `target_vert`, `sold_cart`, `cart_zone`.

Also read, for the headlines: `hem_bound` and `span` (Sections), `club_sale`, `colored_jazz` and `blues` (Guard). The locators of OAI26TSF in the Comparisons are on the printed pages given: §8.2 (p. 171), §8.2.3 (p. 177), §15.1 (p. 398), Theorem 15.1 and Definitions 15.2 and 15.3 (p. 399), Definitions 15.5 and 15.6 (p. 400), Definition 15.8 (p. 401), §15.2 (p. 406) and its paragraphs on pp. 407–409.

**Library declarations opened at the pin.** `ZMod.valMinAbs_spec` (Mathlib/Data/ZMod/ValMinAbs.lean; `x.valMinAbs = y ↔ x = y ∧ y * 2 ∈ Set.Ioc (-n) n`), `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean), `Filter.eventually_atTop` and `Filter.atTop_neBot` (Mathlib/Order/Filter/AtTopBot/Basic.lean), `Matrix.mulVec_injective_iff_isUnit` (Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean, over a field), `LinearMap.quotientInfEquivSupQuotient` (Mathlib/LinearAlgebra/Isomorphisms.lean), `Chebyshev.tendsto_theta_div_atTop` (Mathlib/NumberTheory/LSeries/WeakPNT.lean). All seven backticked names of the README are these; the README attributes no backticked name to this roadmap. The pinned Tau Ceti has no playhouse, OffBook, PrismAPI, WAPI or length category at a scale (no file matches); its `TauCeti/CategoryTheory/Abelian/Length.lean` is the Krull-dimension length of subobject lattices in abelian categories, as the module docstring says.

**Adversarial pass.**

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.27 (a)–(c) | K², Y ≠ T lines; Y = T a line; T = ⊥ | dim (Y ⊔ T)/T = 2 − 1 = 1 = 1 − 0; Y = T: both sides of (a) have dimension 0, and Y → Y/Y is K → 0, not injective, with Y ⊓ T ≠ ⊥; T = ⊥: φ = id | holds; (c) needs Y ⊓ T = ⊥ as stated | none |
| 1.1(b), Conventions | k = 2 residues 3 and 2; w = log 2 | 3 ↦ −1 (−2 ∈ (−4, 4]); 2 ↦ 2 (4 ∈ (−4, 4], −4 ∉); coordinates 2 and −2 record alike with 2e^w = 4 = 2^k | holds; strictness needed | none |
| 1.3(b) | m = 55, k = 12, 11; m = 2 | log 55 = 4.0073 ≥ 4; 8.0073 ≤ 12·log 2 = 8.3178; 11·log 2 = 7.6246 < 8.0073; 1 + 2·0 = −1 + 2·1 | holds; Checks true | none |
| 1.3(d), (f) | route arithmetic | max(w₁, w₂) + 1 ≤ nW + 1, so 1.1(c) gives #T·(nW + 3)/n; (f) ⇒ (e) with margins −6, −6, −5 | routes close | none |
| 2.5(c) | v = v(R) ≥ 2 | 12v² + 4 ≤ v⁶ (52 ≤ 64 at v = 2); v(R)^6 ≤ Q_(3·10^8)^i < Q_(5·10^8) = rolls ≤ 2·widthTape | 6·master + 2 < widthTape | none |
| 2.6(g) | w = min(x, logSize m) | w ≤ logSize m; y + logSize m ≤ master + (master + 1) ≤ widthTape | 2.5(a) applies | none |
| 2.7(b) | n = 1, 2, 3; rolls for rolls − 1 | L = 1, 2, 4; L·log 2 + 1 = 1.69, 2.39, 3.77 ≥ n; with rolls the inequality is n ≤ 1 | holds; Check true | none |
| 2.7(c) | 2.5(a) at (0, 1, base^(rolls−1)) | unit·res 1 ≤ dim slide(axis 1) and dim axis 1 = unit·res 1, so the kernel has dimension 0 | holds | none |
| 2.8 | (y, bar − y, bar); unit = 0 | unit·res y + unit·res(bar − y) − unit·B = 0; with unit = 0 every v(x) = ⊥ and all clauses hold | holds | none |
| 2.10(b), (d) | m = 1 | x ≈ 0, dim V(x) = 0, vx(y, w, 1) bijective for y ≈ w | agrees with RestrictionSpacesOfStationsPartII §3.8 Check | none |
| 2.11 | x < 0, x > bar | liner axis(0) = ⊥, dim 0; axis(bar), dim unit·B: field (2) holds with equality | holds | none |
| 3.12(b), 3.14(b) | g = 0 | tOh = 0; (b) reads heardEnt(id) ≤ crowd; listen = 0 ≲ 0 and ZeroCue(0) | holds | none |
| 3.13 | f = 0 | basic set {d : Late d}; univ is a member | holds | none |
| 4.16(b) | w = 6·loud | w + 2 ≤ 6·master·n + 2n ≤ widthTape·n = k·log 2; log 2 + w < w + 2; 5·loud + 1 ≤ 6·loud | holds | none |
| 4.18(d) | I empty | Σ = 0, x = 0, axis(0) = ⊥ | holds trivially, as its Check says | none |
| 5.19 | band (1, 2), t = 1; t = 2·bar | μ = log 2 = 0.6931 < 1; 2·bar ≤ bar² as bar ≥ 2, and 2·bar > bar | Lamp; Spot without Lamp | none |
| 5.20(c), (d) | y = μ_s; s not a lamp | dim ribbon ≥ dim V(x) + dim X(s) − dim X(s); castLine = 0 | graph has the dimension of its source; junk value as in Conventions | none |
| 5.21(b) | A = B = 0 | br(s, 0) = 2·br(s, 0) = 0, not bijective when unit·res(log 2) > 0 | Full is needed | none |
| 5.22(b), (c) | I empty; one lamp at x = μ_s; res x > res μ_s | 0 = unit·min(res x, 0); rank = dim X(s); rank unit·res μ_s < unit·res x | holds; `reach_rank` carries the hypothesis x ≤ Σ μ in both clauses of (b) | none |
| 5.23(a) | fore, aft of a live s | μ_fore + μ_aft = s.t·(log(x/a) + log(b/x)) = μ_s | dimensions agree | none |
| 5.24(a) | graph of x ↦ 2x; T = K × K; X = 0, R = 0 × K, T = ⊥ | 0 + 1 ≤ 1 and R = T; 1 + 1 > 1; 0 + 0 ≤ 1 with R ≠ T when sample(0) is dropped | holds; sample(0) needed | none |
| 5.25(c) | f = 0 | br(c.s, 0) = 0; targetCart = castBox(c.x) × ker ev(c.s, c.y) | agrees with InterpolationAtRetainedPlacesPartIII §5.25 Check | none |
| 5.26 | the six conclusions | `colored_jazz` has eight fields: three pages, sale, ev, br, cart, MM; Colored of InterpolationAtRetainedPlacesPartIII §5.25(b) has five items, the first being (1) and (2) here | same statement | none |
| 5.28 | two instances of PrismAPI | PrismAPI and WAPI are propositions, so Span and Guard do not depend on the instance; NilSale is a theorem under OffBook and PrismAPI (InterpolationAtRetainedPlacesPartII §5.32) | (a)–(c) follow | none |

**Duplication and ownership.** No roadmap on main, open pull request or board design states the second isomorphism theorem for zones, the strip package, the stub printing, benches with late desks, the cold slot maps (castLine), duetMask or the radix join (searched by these words and formulas in the READMEs at the open heads and on main, and in every design and package folder of the board: no hit outside this roadmap). The three pages are defined in RestrictionSpacesOfStationsPartII §§3.8, 3.9 and 5.19(a) and are proved here for the plates of the cold printing, not restated; RestrictionSpacesOfStationsPartIII §§1.3(a) and 1.5(a) go from the pages to the maps, the opposite direction; RestrictionSpacesOfStationsPartVI §1.2 takes the pages as fields of Fair. The consumer lines of RestrictionSpacesOfStations, its Parts II, III and VI and GlobalAndLocalRegisters name this family as proving or using exactly these. `Suggested.lean` declares no name. Overlap facts: no open pull request changes this roadmap, drops an id it cites or defines one only in a revision.

Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStations, GlobalAndLocalRegisters; nothing shared (SectionPage, ColdPage and PlusPage are owned by RestrictionSpacesOfStationsPartII and proved here for one printing).

**Supplier order.** All suppliers are earlier in the merge order. Ten are open pull requests adding new roadmaps; six (HyperfiniteLengthCategories and its Parts II and III, InterpolationAtRetainedPlaces and its Parts II and III) are accepted designs on the board, at merge-order places 527, 529, 530 and 643–645, this roadmap being at 646. A script over the README found 94 distinct supplier sections cited (prose and prerequisite lines), with their clause letters; each section heading and each clause letter exists in the supplier text, read at the open heads and in the accepted designs. In the table below, D is an accepted design on the board and H an open pull-request head; "yes, read" means I read the section's statement against the use, "yes, terms" that the terms of this README's contract line for the section occur in the section's text and its title fits.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (D) | yes, read | Length categories at a scale |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (D) | yes, read | Detection, length, rank–nullity and modu |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (D) | yes, read | Objects, elements and subobjects |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (D) | yes, read | Wire maps that descend; binary products |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (D) | yes, read | Injective and surjective maps; isomorphi |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (D) | yes, terms | Subobjects as objects, quotients, leakag |
| 1.1 | InterpolationAtRetainedPlaces 2.6 | yes (D) | yes, terms | Columns, sinks, envelopes and loads |
| 1.1 | InterpolationAtRetainedPlacesPartIII 4.16 | yes (D) | yes, read | Seats and quiet songs |
| 1.1 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (D) | yes, read | Recordings, typing and shades |
| 1.1 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (D) | yes, read | Panels and cues |
| 1.1 | InterpolationAtRetainedPlacesPartII 2.11 | yes (D) | yes, terms | The pitch |
| 1.1 | PressureLawsAndTaggedPackets 1.7 | yes (H) | yes, read | Flows, contexts, dominance and rebates |
| 1.1 | PressureLawsAndTaggedPackets 2.5 | yes (H) | yes, terms | Sensors and the pressure laws |
| 1.1 | PressureLawsAndTaggedPacketsPartIV 1.1 | yes (H) | yes, terms | Consequences of the flow laws |
| 1.2 | InterpolationAtRetainedPlacesPartIII 1.1 | yes (D) | yes, read | Integer tables of a kit |
| 1.2 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (D) | yes, read | Recordings, typing and shades |
| 1.2 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (D) | yes, read | Panels and cues |
| 1.2 | RestrictionSpacesOfStationsPartII 1.3 | yes (H) | yes, terms | Coordinates at a station |
| 1.2 | RestrictionSpacesOfStations 1.1 | yes (H) | yes, terms | Sizes of numbers and matrices |
| 1.2 | RestrictionSpacesOfStations 1.3 | yes (H) | yes, read | Guards and rounding |
| 1.2 | ActivationOfProjectedProductsPartII 1.2 | yes (H) | yes, terms | Sector types on stations |
| 1.3 | InterpolationAtRetainedPlacesPartII 3.17 | yes (D) | yes, terms | Flyers |
| 1.3 | InterpolationAtRetainedPlacesPartII 5.29 | yes (D) | yes, terms | Adverts |
| 1.3 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (D) | yes, read | Recordings, typing and shades |
| 1.3 | InterpolationAtRetainedPlacesPartIII 4.18 | yes (D) | yes, read | Released albums, the shortfall and the p |
| 1.3 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (D) | yes, read | Panels and cues |
| 1.3 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (D) | yes, read | Bare reads and the size of images |
| 1.3 | GlobalAndLocalRegisters 3.9 | yes (H) | yes, read | Bundles, capacity, cost and entropy read |
| 1.3 | PressureLawsAndTaggedPackets 2.5 | yes (H) | yes, terms | Sensors and the pressure laws |
| 1.3 | PressureLawsAndTaggedPacketsPartIV 1.1 | yes (H) | yes, terms | Consequences of the flow laws |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.28 | yes (D) | yes, read | Working hypotheses |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.29 | yes (D) | yes, terms | Adverts |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.33 | yes (D) | yes, read | Cards, cubes and carts |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.34 | yes (D) | yes, terms | Keys |
| 2.4 | InterpolationAtRetainedPlacesPartIII 4.19 | yes (D) | yes, read | Sharp masks |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (D) | yes, read | Runs, cables and feeds |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (D) | yes, read | Bare reads and the size of images |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (D) | yes, read | Axes and the section contract |
| 2.4 | RestrictionSpacesOfStationsPartIII 2.7 | yes (H) | yes, terms | Grids and grid actions |
| 2.4 | GlobalAndLocalRegisters 5.13 | yes (H) | yes, read | The mill |
| 2.4 | HyperfiniteLengthCategories 2.5 | yes (D) | yes, terms | Transfer and the quotation |
| 2.4 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (D) | yes, read | Detection, length, rank–nullity and modu |
| 2.4 | PressureLawsAndTaggedPacketsPartIII 3.7 | yes (H) | yes, terms | Witt prisms |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.1 | yes (D) | yes, read | Views, stage data and soundstages |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.9 | yes (D) | yes, read | The canopy |
| 2.5 | InterpolationAtRetainedPlacesPartII 5.28 | yes (D) | yes, read | Working hypotheses |
| 2.5 | InterpolationAtRetainedPlacesPartII 5.33 | yes (D) | yes, read | Cards, cubes and carts |
| 2.5 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (D) | yes, read | Bare reads and the size of images |
| 2.5 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (D) | yes, read | Axes and the section contract |
| 2.5 | RestrictionSpacesOfStationsPartII 1.2 | yes (H) | yes, terms | Matrices at a station |
| 2.5 | HyperfiniteLengthCategories 2.5 | yes (D) | yes, terms | Transfer and the quotation |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes (D) | yes, terms | Laws of orders of magnitude |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes (D) | yes, read | The horizon and the scales |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes (D) | yes, read | The collection's sequences of scales; in |
| 2.5 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (D) | yes, read | Detection, length, rank–nullity and modu |
| 2.6 | InterpolationAtRetainedPlacesPartII 5.28 | yes (D) | yes, read | Working hypotheses |
| 2.6 | InterpolationAtRetainedPlacesPartII 5.33 | yes (D) | yes, read | Cards, cubes and carts |
| 2.6 | InterpolationAtRetainedPlacesPartIII 1.1 | yes (D) | yes, read | Integer tables of a kit |
| 2.6 | InterpolationAtRetainedPlacesPartIII 3.11 | yes (D) | yes, read | Showpieces and the target |
| 2.6 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (D) | yes, read | Axes and the section contract |
| 2.6 | RestrictionSpacesOfStations 1.7 | yes (H) | yes, terms | Roofs and the parameters of a station |
| 2.6 | RestrictionSpacesOfStationsPartII 1.2 | yes (H) | yes, terms | Matrices at a station |
| 2.6 | RestrictionSpacesOfStationsPartII 1.3 | yes (H) | yes, terms | Coordinates at a station |
| 2.6 | RestrictionSpacesOfStationsPartIII 2.7 | yes (H) | yes, terms | Grids and grid actions |
| 2.6 | RestrictionSpacesOfStationsPartV 2.9 | yes (H) | yes, terms | Walls, the raise, digits, prunings and b |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes (D) | yes, terms | Laws of orders of magnitude |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes (D) | yes, read | The horizon and the scales |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (D) | yes, read | Detection, length, rank–nullity and modu |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.1 | yes (D) | yes, read | Views, stage data and soundstages |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.9 | yes (D) | yes, read | The canopy |
| 2.7 | InterpolationAtRetainedPlacesPartII 5.28 | yes (D) | yes, read | Working hypotheses |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (D) | yes, read | Runs, cables and feeds |
| 2.7 | GlobalAndLocalRegisters 5.13 | yes (H) | yes, read | The mill |
| 2.7 | RestrictionSpacesOfStationsPartII 1.2 | yes (H) | yes, terms | Matrices at a station |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (D) | yes, read | Length categories at a scale |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (D) | yes, read | Detection, length, rank–nullity and modu |
| 2.8 | RestrictionSpacesOfStationsPartII 1.1 | yes (H) | yes, terms | Widths and live slots |
| 2.8 | RestrictionSpacesOfStationsPartII 1.2 | yes (H) | yes, terms | Matrices at a station |
| 2.8 | RestrictionSpacesOfStationsPartII 1.4 | yes (H) | yes, terms | Motors, chassis and sheets |
| 2.8 | RestrictionSpacesOfStationsPartV 2.9 | yes (H) | yes, terms | Walls, the raise, digits, prunings and b |
| 2.8 | RestrictionSpacesOfStations 5.18 | yes (H) | yes, read | Reduction operations |
| 2.8 | RestrictionSpacesOfStations 5.19 | yes (H) | yes, terms | Heights of a gauge: grading on pairs and |
| 2.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes (D) | yes, terms | Laws of orders of magnitude |
| 2.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes (D) | yes, terms | The residue field and the residue map |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (D) | yes, read | Detection, length, rank–nullity and modu |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (D) | yes, read | Length categories at a scale |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (D) | yes, read | Objects, elements and subobjects |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (D) | yes, read | Wire maps that descend; binary products |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (D) | yes, terms | Maps, images and kernels |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (D) | yes, read | Injective and surjective maps; isomorphi |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (D) | yes, terms | Subobjects as objects, quotients, leakag |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes (D) | yes, read | Closure rules of legality |
| 2.10 | RestrictionSpacesOfStationsPartII 1.4 | yes (H) | yes, terms | Motors, chassis and sheets |
| 2.10 | RestrictionSpacesOfStationsPartII 1.5 | yes (H) | yes, terms | Crops of free bars |
| 2.10 | RestrictionSpacesOfStationsPartII 2.7 | yes (H) | yes, terms | Printings and plates |
| 2.10 | RestrictionSpacesOfStationsPartII 3.8 | yes (H) | yes, read | The section page |
| 2.10 | RestrictionSpacesOfStationsPartV 2.9 | yes (H) | yes, terms | Walls, the raise, digits, prunings and b |
| 2.10 | RestrictionSpacesOfStations 5.19 | yes (H) | yes, terms | Heights of a gauge: grading on pairs and |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (D) | yes, read | Wire maps that descend; binary products |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (D) | yes, read | Injective and surjective maps; isomorphi |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (D) | yes, read | Runs, cables and feeds |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (D) | yes, read | Axes and the section contract |
| 2.11 | RestrictionSpacesOfStationsPartII 3.8 | yes (H) | yes, read | The section page |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (D) | yes, read | Panels and cues |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (D) | yes, read | Bare reads and the size of images |
| 3.12 | GlobalAndLocalRegisters 3.9 | yes (H) | yes, read | Bundles, capacity, cost and entropy read |
| 3.12 | PressureLawsAndTaggedPackets 1.7 | yes (H) | yes, read | Flows, contexts, dominance and rebates |
| 3.12 | PressureLawsAndTaggedPackets 1.9 | yes (H) | yes, terms | Setups, desks and tags |
| 3.12 | PressureLawsAndTaggedPackets 2.3 | yes (H) | yes, read | Grading |
| 3.12 | PressureLawsAndTaggedPackets 2.5 | yes (H) | yes, terms | Sensors and the pressure laws |
| 3.12 | PressureLawsAndTaggedPacketsPartIV 1.1 | yes (H) | yes, terms | Consequences of the flow laws |
| 3.12 | PressureLawsAndTaggedPacketsPartIV 2.3 | yes (H) | yes, terms | The four classes for the setup of a kit  |
| 3.12 | PressureLawsAndTaggedPacketsPartV 1.1 | yes (H) | yes, terms | Decks |
| 3.12 | PressureLawsAndTaggedPacketsPartV 1.2 | yes (H) | yes, terms | Rank, entropy, data processing and the R |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.28 | yes (D) | yes, read | Working hypotheses |
| 3.13 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (D) | yes, read | Panels and cues |
| 3.13 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (D) | yes, read | Runs, cables and feeds |
| 3.13 | GlobalAndLocalRegisters 3.9 | yes (H) | yes, read | Bundles, capacity, cost and entropy read |
| 3.13 | GlobalAndLocalRegisters 5.13 | yes (H) | yes, read | The mill |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes (D) | yes, terms | Transfer and the quotation |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (D) | yes, terms | Additive relations and graphs |
| 3.13 | PressureLawsAndTaggedPackets 1.9 | yes (H) | yes, terms | Setups, desks and tags |
| 3.13 | PressureLawsAndTaggedPacketsPartIII 3.7 | yes (H) | yes, terms | Witt prisms |
| 3.14 | InterpolationAtRetainedPlacesPartII 5.28 | yes (D) | yes, read | Working hypotheses |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (D) | yes, read | Runs, cables and feeds |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (D) | yes, read | Bare reads and the size of images |
| 3.14 | PressureLawsAndTaggedPackets 1.8 | yes (H) | yes, terms | The flow laws |
| 3.14 | PressureLawsAndTaggedPacketsPartIV 2.3 | yes (H) | yes, terms | The four classes for the setup of a kit  |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes (D) | yes, terms | The residue field and the residue map |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (D) | yes, read | Detection, length, rank–nullity and modu |
| 4.15 | InterpolationAtRetainedPlaces 1.4 | yes (D) | yes, terms | Wire marks, crayons and the dye mask |
| 4.15 | InterpolationAtRetainedPlaces 2.6 | yes (D) | yes, terms | Columns, sinks, envelopes and loads |
| 4.15 | InterpolationAtRetainedPlacesPartII 3.17 | yes (D) | yes, terms | Flyers |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.15 | yes (D) | yes, read | Cores, reach and the still bound |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.16 | yes (D) | yes, read | Seats and quiet songs |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.17 | yes (D) | yes, read | Recordings, typing and shades |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.18 | yes (D) | yes, read | Released albums, the shortfall and the p |
| 4.15 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (D) | yes, read | Panels and cues |
| 4.15 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (D) | yes, read | Runs, cables and feeds |
| 4.15 | GlobalAndLocalRegisters 3.9 | yes (H) | yes, read | Bundles, capacity, cost and entropy read |
| 4.15 | PressureLawsAndTaggedPackets 1.9 | yes (H) | yes, terms | Setups, desks and tags |
| 4.15 | PressureLawsAndTaggedPackets 2.1 | yes (H) | yes, terms | The world rules |
| 4.15 | PressureLawsAndTaggedPackets 2.5 | yes (H) | yes, terms | Sensors and the pressure laws |
| 4.15 | PressureLawsAndTaggedPacketsPartIII 3.7 | yes (H) | yes, terms | Witt prisms |
| 4.15 | PressureLawsAndTaggedPacketsPartIV 1.1 | yes (H) | yes, terms | Consequences of the flow laws |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.28 | yes (D) | yes, read | Working hypotheses |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.29 | yes (D) | yes, terms | Adverts |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.33 | yes (D) | yes, read | Cards, cubes and carts |
| 4.16 | InterpolationAtRetainedPlacesPartIII 1.1 | yes (D) | yes, read | Integer tables of a kit |
| 4.16 | RestrictionSpacesOfStationsPartII 1.2 | yes (H) | yes, terms | Matrices at a station |
| 4.16 | HyperfiniteLengthCategories 2.5 | yes (D) | yes, terms | Transfer and the quotation |
| 4.16 | PressureLawsAndTaggedPacketsPartIII 3.7 | yes (H) | yes, terms | Witt prisms |
| 4.17 | InterpolationAtRetainedPlacesPartII 5.33 | yes (D) | yes, read | Cards, cubes and carts |
| 4.17 | InterpolationAtRetainedPlacesPartII 5.34 | yes (D) | yes, terms | Keys |
| 4.17 | InterpolationAtRetainedPlacesPartIII 4.19 | yes (D) | yes, read | Sharp masks |
| 4.17 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (D) | yes, read | Axes and the section contract |
| 4.17 | RestrictionSpacesOfStationsPartII 1.2 | yes (H) | yes, terms | Matrices at a station |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes (D) | yes, terms | Transfer and the quotation |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.28 | yes (D) | yes, read | Working hypotheses |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.33 | yes (D) | yes, read | Cards, cubes and carts |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.34 | yes (D) | yes, terms | Keys |
| 4.18 | InterpolationAtRetainedPlacesPartIII 4.15 | yes (D) | yes, read | Cores, reach and the still bound |
| 4.18 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (D) | yes, read | Axes and the section contract |
| 4.18 | RestrictionSpacesOfStations 1.6 | yes (H) | yes, terms | Stamps, slots and cells |
| 4.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes (D) | yes, terms | Legal residue families; small types |
| 4.18 | PressureLawsAndTaggedPackets 2.1 | yes (H) | yes, terms | The world rules |
| 5.19 | InterpolationAtRetainedPlacesPartII 5.33 | yes (D) | yes, read | Cards, cubes and carts |
| 5.19 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (D) | yes, read | Axes and the section contract |
| 5.19 | RestrictionSpacesOfStationsPartII 1.1 | yes (H) | yes, terms | Widths and live slots |
| 5.19 | RestrictionSpacesOfStationsPartII 1.4 | yes (H) | yes, terms | Motors, chassis and sheets |
| 5.19 | RestrictionSpacesOfStationsPartII 5.19 | yes (H) | yes, read | Plus slots and air |
| 5.19 | RestrictionSpacesOfStations 1.6 | yes (H) | yes, terms | Stamps, slots and cells |
| 5.19 | RestrictionSpacesOfStationsPartV 2.9 | yes (H) | yes, terms | Walls, the raise, digits, prunings and b |
| 5.20 | InterpolationAtRetainedPlacesPartII 5.33 | yes (D) | yes, read | Cards, cubes and carts |
| 5.20 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (D) | yes, read | Axes and the section contract |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (D) | yes, read | Objects, elements and subobjects |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (D) | yes, read | Wire maps that descend; binary products |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (D) | yes, terms | Additive relations and graphs |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (D) | yes, terms | Maps, images and kernels |
| 5.20 | PressureLawsAndTaggedPackets 2.1 | yes (H) | yes, terms | The world rules |
| 5.21 | InterpolationAtRetainedPlacesPartII 5.33 | yes (D) | yes, read | Cards, cubes and carts |
| 5.21 | RestrictionSpacesOfStationsPartII 1.2 | yes (H) | yes, terms | Matrices at a station |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (D) | yes, read | Wire maps that descend; binary products |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (D) | yes, read | Injective and surjective maps; isomorphi |
| 5.21 | HyperfiniteLengthCategories 2.5 | yes (D) | yes, terms | Transfer and the quotation |
| 5.22 | HyperfiniteLengthCategoriesPartII 2.7 | yes (D) | yes, terms | Legal residue families; small types |
| 5.22 | HyperfiniteLengthCategoriesPartII 4.12 | yes (D) | yes, terms | Residue sums and averages at a scale |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (D) | yes, terms | Maps, images and kernels |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (D) | yes, read | Injective and surjective maps; isomorphi |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (D) | yes, read | Hyperfinite products and meets |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (D) | yes, read | Weights and the dimension of a hyperfini |
| 5.22 | RestrictionSpacesOfStations 1.6 | yes (H) | yes, terms | Stamps, slots and cells |
| 5.22 | PressureLawsAndTaggedPackets 2.1 | yes (H) | yes, terms | The world rules |
| 5.23 | InterpolationAtRetainedPlaces 4.15 | yes (D) | yes, terms | Notches and wise restriction systems |
| 5.23 | InterpolationAtRetainedPlacesPartII 5.33 | yes (D) | yes, read | Cards, cubes and carts |
| 5.23 | RestrictionSpacesOfStations 1.6 | yes (H) | yes, terms | Stamps, slots and cells |
| 5.23 | RestrictionSpacesOfStationsPartII 2.7 | yes (H) | yes, terms | Printings and plates |
| 5.23 | RestrictionSpacesOfStationsPartII 3.8 | yes (H) | yes, read | The section page |
| 5.23 | RestrictionSpacesOfStationsPartII 3.9 | yes (H) | yes, read | The cold page |
| 5.23 | RestrictionSpacesOfStationsPartII 5.19 | yes (H) | yes, read | Plus slots and air |
| 5.24 | RestrictionSpacesOfStationsPartII 3.13 | yes (H) | yes, terms | The mask page and the price page |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (D) | yes, read | Objects, elements and subobjects |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (D) | yes, terms | Additive relations and graphs |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (D) | yes, terms | Maps, images and kernels |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (D) | yes, read | Injective and surjective maps; isomorphi |
| 5.24 | PressureLawsAndTaggedPackets 2.1 | yes (H) | yes, terms | The world rules |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.29 | yes (D) | yes, terms | Adverts |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.32 | yes (D) | yes, read | Nil sales |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.33 | yes (D) | yes, read | Cards, cubes and carts |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (D) | yes, read | The cold contract |
| 5.25 | RestrictionSpacesOfStationsPartIII 2.8 | yes (H) | yes, terms | Column masks and bills |
| 5.25 | RestrictionSpacesOfStationsPartIII 2.9 | yes (H) | yes, terms | Quotes, clients, carts and the raw sale |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (D) | yes, read | Objects, elements and subobjects |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (D) | yes, terms | Additive relations and graphs |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (D) | yes, terms | Maps, images and kernels |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (D) | yes, read | Hyperfinite products and meets |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (D) | yes, read | Codiagonal, hyperfinite sums and joins |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (D) | yes, read | Weights and the dimension of a hyperfini |
| 5.25 | PressureLawsAndTaggedPackets 2.1 | yes (H) | yes, terms | The world rules |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.32 | yes (D) | yes, read | Nil sales |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.33 | yes (D) | yes, read | Cards, cubes and carts |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (D) | yes, read | Axes and the section contract |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (D) | yes, read | The cold contract |
| 5.26 | RestrictionSpacesOfStationsPartIII 2.9 | yes (H) | yes, terms | Quotes, clients, carts and the raw sale |
| 5.26 | PressureLawsAndTaggedPackets 2.1 | yes (H) | yes, terms | The world rules |
| 5.26 | PressureLawsAndTaggedPacketsPartIII 3.7 | yes (H) | yes, terms | Witt prisms |
| 5.28 | PressureLawsAndTaggedPacketsPartIII 3.8 | yes (H) | yes, terms | The prism statement holds |
| 5.28 | PressureLawsAndTaggedPacketsPartIII 4.9 | yes (H) | yes, read | Branch kernels, the tag rule and WAPI |
| 5.28 | InterpolationAtRetainedPlacesPartII 5.32 | yes (D) | yes, read | Nil sales |
| 5.28 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (D) | yes, read | Axes and the section contract |
| 5.28 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (D) | yes, read | The cold contract |

**The addition.** The one planned supplier statement, the second isomorphism theorem in a length category, is written as section 0.27 of this roadmap, with the record in `additions.json` (supplier this roadmap, no unit file); its owner by subject, HyperfiniteLengthCategoriesPartIII, is not on main, and 0.27 and the scope say that it belongs with Layer 3 of that roadmap beside its §3.14. It is stated for any two zones, derives (b) from §§2.7(d) and 3.9(c) and (a) from §§3.9(a) and 3.13(a) of that roadmap as I read them, and no roadmap, Mathlib or Tau Ceti states it for this carrier.

**Headline theorems and padding.** Headlines from the Summary: the sections theorem (2.11, 5.28(a)), the cold-slot theorem (5.26, 5.28(b)), the coloured printing (5.28(c)), the second isomorphism theorem for zones (0.27). None is statable at the pins (runs, OffBook, length categories at a scale, sheets and printings are absent from the pinned libraries, as checked above), and the module docstring names each with what it lacks. The file declares nothing, so there is nothing to probe for padding and no elaborated type to compare.

Downstream use: Span(z) for every run z with OffBook (2.11, 5.28(a); the first field of the hall of InterpolationAtRetainedPlacesPartV), 6 clauses: run → InterpolationAtRetainedPlacesPartIII §5.21; OffBook → InterpolationAtRetainedPlacesPartII §5.28; Starry → InterpolationAtRetainedPlacesPartIII §5.24(b), proved in 2.6(c); scope law → InterpolationAtRetainedPlacesPartIII §3.11(a), proved in 2.6(e); Canopy at rolls → InterpolationAtRetainedPlacesPartII §1.9, proved in 2.7(d); a printing with SectionPage → RestrictionSpacesOfStationsPartII §§2.7 and 3.8, built in 2.10(c)–(d).

Downstream use: Guard(z) for every run z with OffBook (5.26, 5.28(b); the second field of that hall), 8 clauses: Span → 2.11; NilSale → InterpolationAtRetainedPlacesPartII §5.32; Colored → InterpolationAtRetainedPlacesPartIII §5.25(b); the three pages → RestrictionSpacesOfStationsPartII §§3.8, 3.9, 5.19(a), proved in 5.23(c); Sale → RestrictionSpacesOfStationsPartIII §2.9(c), 5.26(2); pairzone → InterpolationAtRetainedPlacesPartIII §5.24(e), 5.20(d); maskCols and cartzone → RestrictionSpacesOfStationsPartIII §2.8 and InterpolationAtRetainedPlacesPartIII §5.25(a), 5.25(c); MM → RestrictionSpacesOfStationsPartII §3.13, 5.24(c).

Downstream use: the citations of this roadmap in the accepted design of InterpolationAtRetainedPlacesPartV (§§1.3(c), 2.6(d), 2.11, 3.13, 4.15(c), 4.16(c), (d), (g), 4.17(a), (d), 5.26), 11 sections and clauses: each exists here under that id and letter. In Lean nothing can be written against the pins for either statement; no trial statement was possible.

**Copyright, licences and scope.** I put the README and the module docstring beside the comment text of all 45 cited library files and the whole manuscript: eight word sequences of length seven are shared, six of them inside the manuscript's title, one a paragraph title the README cites by name, one the phrase "its entropy is at most that of". The library's files are Lean code; the README states their mathematics in prose of its own. Arrangement: the 28 sections regroup the 45 files (Crochet serves 0.27 and 2.9, ThroughSlot 1.3 and 2.5, NightSky 2.5 and 2.6, VerticalStitch 2.8 and 2.10, Wash 3.12 and 4.15, Echo 4.16 and 4.17, Chorister 4.17 and 4.18; 1.3 draws on four files), in the order the prerequisite lines force (each layer's Dependencies paragraph), not in the folders' order; the manuscript's §15.1.2–15.1.4 and §15.2 are not the layers.

Source independence: README and docstring compared with 46 texts (45 library files, one manuscript) and 15 sections compared clause by clause with their declarations, none shared beyond a title; largest share OAI26lib, 28 of 28 locator lines (OAI26TSF is cited in the Comparisons only); contents compared with the library's two folders and the manuscript's §15: independent.

Research link: 2.11 and 5.26 are the sections and cold-slot parts of "Interpolation at all retained places" (OpenAI 2026, Theorem 15.1 of the Tate–Shafarevich manuscript), which the collection's formal assemblies apply towards zeros and ranks of elliptic L-functions; this rests on the README Summary and on OAI26TSF §15.1 (p. 399), which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): 2.11 and 5.26 are `span` and `blues` of openai/math (unrefereed; published-mathematics test met by the decision). Field: number theory, mathematics. Authors: OpenAI, no match with the package's author. Fit: no carrier at the pins yet.

Filed text: 26 sections compared (484 sentences of the filed §§1–26 set against the README's sections 1.1–5.26, each found there with its hypotheses and constants; statuses and citations as filed, the citations following the suppliers' present ids); departures: none. Section 5.22(b) carries the correction recorded as `corrected: F01` in the package's reports (the hypothesis x ≤ Σ_i μ(u_i) governs both clauses); the library's `reach_rank` has that hypothesis, so the correction is right.

## Not verifiable

- The proofs inside the 45 library files were not built or re-derived; the statuses T2 rest on the library's closed terms, which I checked only for the absence of `sorry`, `axiom` and `opaque`.
- The six suppliers that are accepted designs have no text in the roadmap repository, so the section check cannot read the ids cited from them; I resolved those ids and clause letters against the accepted designs by script instead.

Automatic checks set aside as false positives: the six "found nowhere" leads for HyperfiniteLengthCategories, its Parts II and III and InterpolationAtRetainedPlaces, its Parts II and III: each is an accepted design on the board, earlier in the merge order.

## Source issues

- none

## For the human reviewers

- Licence: the README restates, section by section, declarations of the openai/math Lean library (the manifest records Apache-2.0) and keeps the library's names for its objects (Box, Blend, zip, bench, echo, jazz, …); `Suggested.lean` declares nothing.
- Scope: 0.27(a)–(b), 2.5(c) and 5.28 are written in this roadmap and are not declarations of the formal development that decision 1 names; they are derived in the text from cited sections.
- Order of the ports: six suppliers of this package are accepted designs on the board with no text in the roadmap repository yet (`merge-order/ORDER.txt`, places 527, 529, 530 and 643–645).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "92b0f4f215e7f8ed7ce826d114e69d777275a50e", "job": "REV-PKG-InterpolationAtRetainedPlacesPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
