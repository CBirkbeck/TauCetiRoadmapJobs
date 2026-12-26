<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46303#issuecomment-8089906671 -->
Review (codex) of a6d7182

Verdict: needs_changes

**Source independence:** 20 target passages compared with OAI26lib, plus the opened manuscript comparison passages in OAI26TSF and OAI26BSD; no copied nonmathematical sentence or reused table/figure identified. OAI26lib has the largest share: 37 of 53 explicit source-key occurrences, counting conventions and references as well as locators. The five mathematical layers group multiple formal files and are not a run of either manuscript's chapters; the main arrows are objects → premises/menus → supplies → stock. Full formal-repository contents comparison remains unverified as stated above.

**Research link:** The opened OAI26TSF (OpenAI, 2026) Theorems 8.19 and 15.1 connect the supply and stock estimates to simultaneous divisibility and interpolation at retained places. OAI26BSD (OpenAI, 2026), Proposition 3.43, uses uniform arithmetic interpolation. This link rests on those source passages, not independent verification of the final arithmetic assemblies.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development inspected here: scenery, premises, Retail and supply/stock. The subject is number-field arithmetic and interpolation, with pinned embeddings and Northcott finiteness at its base. The opened preprints identify their interpolation applications; no refereed venue is claimed for them.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) Three essential suppliers have no sections against which these contracts can be checked.

   The premises and supplies cannot be scheduled from the contracts presently supplied. In `packages/InterpolationAtRetainedPlacesPartII/design/README.md`, the contracts for InterpolationAtRetainedPlaces, SimultaneousArithmeticRealization and ObstructionToMixingPartIII, lines 853, 857 and 915, require marks and paints, dials and houses, and the goal and veto respectively. For example, 1.3 uses InterpolationAtRetainedPlaces §6.20 at line 125, 2.13 uses SimultaneousArithmeticRealization §§4.16–4.17 and ObstructionToMixingPartIII §6.21 at line 314, and 4.27 uses the paints and discounts through lines 613–615. None of these three has a README on main, at the indexed open roadmap heads, or as a package README or design README in the available board checkout. Their board folders exist and contain filed targets; this is not a claim that the projects themselves do not exist. Their target records do not supply the cited roadmap sections. The plan has `gaps: []`.

   Resolve these prerequisites to actual, reviewable owner sections before treating them as supplied. If a prerequisite must be developed here, plan its precise general statement in an owned numbered section and record the planned provision in the plan and supplier contracts; do not replace the missing mathematics with a literature citation or silently weaken the headline. Four other supplier families reported absent from the content repository do have board designs: HyperfiniteLengthCategories, its Parts II and V, and RestrictionSpacesOfStationsPartII. Those are not included in this finding. Passing the gates does not establish the three missing contracts: their ids are moved out of the individual Needs lines into the layer paragraphs.

2. **F02** (P2) Booking changes the filed level assertion from the momentum space to the pages.

   The assertion at line 330 of the design README assigns level 5 and the injection into real-valued maps on a countable set to the pages. The filed text, §14 of board issue 41809, assigns that assertion to the momentum space and uses pages at level 6. This is a strengthening of the filed page bound and removes the explicitly filed momentum-space statement. It is a fidelity finding, not a claim that no stronger bound on pages can be proved.

   The cited development confirms the distinction: OAI26lib, `EllipticRank/Ambient/Booking.lean`, `Scenery.space` (extraction lines 26–27) has target `FQ.Space 5 s.wf.M`; `Scenery.spines` (lines 29–39) forms page keys using a subtype of a set type, followed by a product with the naturals. Replace the second sentence by: “The momentum space has level 5, by its injection into real-valued maps on a countable set; the pages therefore have level 6.” This restores the filed assertion and the cited construction. A separately proved sharper page bound may be added as a separate target.

3. **F03** (P2) The logarithmic-house equivalence needs a nonnegative bound.

   The RestrictionSpacesOfStations contract at line 881 of the design README says that logHouse(x) ≤ r holds exactly when every conjugate has absolute value at most exp(r). This is false for x = 0 and r = −1: logHouse(0) = 0, so the left side is false, while every conjugate is 0 ≤ exp(−1) ≈ 0.367879. This could mislead an implementation of the clearing-price condition.

   RestrictionSpacesOfStations, open pull request 9131 at 6d21986, `TauCetiRoadmap/RestrictionSpacesOfStations/README.md`, §1.1(a), line 55, explicitly includes r ≥ 0 in the right side. Add that condition to the equivalence at line 881. With it the same test has both sides false; at x = 1, r = 0 both sides are true. The stated finiteness theorem itself need not change.

4. **F04** (P2) The planned minimax signature replaces the roadmap's Print relation with a stand-in.

   The formal-statements paragraph, line 63 of the design README, plans the minimax theorem over reals and “a predicate standing for Print”. Such a theorem tests a generic finite minimum, not the Retail statement about flyers and items in 3.18. For instance, taking the predicate constantly true permits every item regardless of its widths or stripes; the scalar minimisation still works. It cannot certify Print or the menu's coverage of a boxed flyer.

   OAI26lib, `EllipticRank/Ambient/Menu/Retail.lean`, `Program.index_spec` (extraction lines 65–71), uses an actual program, flyer, Box, item, Print and Retail; its conclusion retains Print. Revise the Lean plan so that 3.18 is either stated using real definitions of those objects or named in the module docstring as unavailable at the pins. The latter is consistent with this design's own carrier assessment. Keep 3.19(a), the finite-family theorem, as an acceptance target; an abstract Print predicate must not stand in for 3.18.

5. **F05** (P2) The final cart-stock assertion lacks OffBook and PrismAPI.

   The last bullet of 5.33, line 747 of the design README, concludes Stock from a client, a filled cart and NilSale. OffBook and PrismAPI are stated only in the preceding cube/card bullet, not as standing assumptions for this section or layer. Thus the advertised cart conclusion does not have the menu coverage, Score and tag hypotheses its route uses.

   OAI26lib, `EllipticRank/Ambient/Offers/Boxcar.lean`, `cart_stock` (extraction lines 96–98), explicitly requires both `[z.OffBook]` and `[PrismAPI]`, as well as NilSale, Client and Filled. The proposed route at line 749 invokes 5.31, which likewise requires both. Add “Under OffBook and PrismAPI” to the Stock conclusion of the final bullet; leave the earlier structural cart facts with their existing hypotheses. The filed §33 of board issue 41809 has the same omission: record this repair as corrected against R05, rather than restoring that omission for fidelity.

**Summary.** Changes are needed: three named suppliers have no reviewable roadmap sections, the planned Lean acceptance test substitutes an arbitrary predicate for Print, and two statements omit conditions or change the filed specification. The logarithmic-house supplier contract also asserts a false equivalence at negative bounds. There are five findings, one small correction and no format notes; both mechanical dependency checks pass.

## C01 — The proposed Lean file includes elementary API and boundary statements rather than only headline tests.

The formal-statements paragraph at line 63 also plans the forms API of 3.16(a), the box estimate of 3.19(b) and the blurring API of 4.22(c). None is one of the four advertised headlines. In particular, “zero is blurred by every m” follows directly from the proposed definition with witness B = 0; the corresponding source proof is OAI26lib, `Ambient/Supply/MuteSign.lean`, `blurred_zero`, extraction lines 23–24. For m = 0 and m = 2 the defining equality is respectively 0 = 0·0 and 0 = 2·0.

Delete these planned API/boundary declarations from the proposed contents of `Suggested.lean`; retain their mathematical statements and Checks in the README, and retain only simple definitions actually needed to state a headline. There is no Lean file yet to edit or probe. This correction is distinct from R04's stand-in for a headline.

## Verified sound

This is a design review. There is no `Suggested.lean` in the package. Elaboration: **not available (this lane does not elaborate; say so in the report)**. No claim of passing elaboration, successful one-tactic probes, or mechanically checked implicit binders is made. The readable design contains no sorry'd data, set_option, executable algorithm, machine path, or copied source-code block. No previous review or maintainer note was supplied for this design.

The README has 36 numbered sections, carrying the 35 filed sections plus the separated stock theorem. The headline list is: retained-place count (1.2(c)); premises (2.13); finite menus and Retail (3.18–3.19); four supplies (4.27). The count and finite-family finiteness are statable on pinned carriers. Premises, full Retail/choreography and the four supplies use the internal/scenery/desk infrastructure; the design identifies these missing pinned carriers, except that its proposed Retail substitute needs R04. There are no authored Lean declarations whose names could collide with another package.

### Source sample

All 15 seeded targets were compared with their cited formal-development declarations at commit 25d68c0. Two temporary HTTP 503 responses, for Capacity and Roller, succeeded on retry. The initial OAI26lib cache was just Premises; the additional files were fetched through the sources service under the same key, without changing the author's recorded source entry. Source-file line references below are extraction lines; paths are relative to `lean/OAI/NumberTheory/EllipticRank`. These files have no printed page or numbered theorem; the public locators are their paths and declaration names.

| Sample | Source declarations inspected | Result |
| --- | --- | --- |
| 1.2 | Ambient/Scenery: Scenery, retain_card, group_mass, group_disjoint, lines 21–43, 65–107 | Field, nonempty lanes, marked prime, four fits, counts and weights match; (c) is explicitly an added generalisation. |
| 1.3 | Ambient/Production: Program, script, broad, countable_key, Production, frame, rich | Finite items, dyadic roll, empty auxiliaries, countable keys and rich mask frame match. |
| 1.4 | Ambient/Snapshot: snapshot; Ambient/Match: StageData.like, match_of_like, match_of_stage, veto_match, lines 18–38 | Heterogeneous equality of kits/stocks and equality of underlying environments retained. |
| 1.7 | Arrow/Stencil; Arrow/Refrain: Six, braid, full_note, face_note, chorus_ent, gong_ent; Arrow/Score | Pair nesting has twelve scalar copies, or six pairs; invariance is required on the chorus/gong statements. |
| 1.8 | Ambient/Playhouse: Playhouse, airy, coin, lines 20–29, 59–70 | Two runs, pad/bits/scale equalities and delivery match. |
| 2.10 | Ambient/Drum: core, age, width, logM, logH, large, gap, start, lines 29–90 | Exponents 5, 6, 4, 40 and the scale inequalities match. |
| 2.12 | Ambient/Capacity: degree, pad_capacity, place_capacity, lane_fit, pad_fit, prime_fit, depth_fit, lines 25–69 | Both Cloud indices and four fits match. |
| 2.13 | Ambient/Premises: premises, lines 36–39 | WAPI, Goal, Hospitality, Uniform, K0 matching and internal square root all retained. |
| 2.14 | Ambient/Booking: Page, space, spines, booking, lines 20–54 | Main theorem matches; level attribution departs from the filed statement (R02). |
| 2.15 | Ambient/Provisions: Provisions, privileges, pitch, runnable, playhouse, lines 26–89 | Ready is needed for Runnable; Ready and delivery for the playhouse. |
| 4.22 | Ambient/Supply/Tempo: fits_scalar, Room, curtain, Room.size; MuteSign: Blurred, Blurred.act, blurred_coord | Nonzero denominator, nonnegative top, surcharge twice, and divisibility match. |
| 4.23 | Ambient/Supply/Roller: Roller, Ready, spin, lines 27–54 | Finite nonempty I and L, Galois K, positive order, Packets, w ≥ 10 and g ≥ 1 retained. |
| 4.24 | Ambient/Supply/LiftCurtain: diameter, det, supply, gap_nonneg, floor_gap, rebate, spin_loom, lines 77–182 | m > 0 for separation; Grading/Galois on entropy; PrismAPI on reveal; slack and rebate signs match. |
| 5.31 | Ambient/Offers/Masks: free, mask; Clearance: direct, clearance, lines 44–45, 76–80 | OffBook, PrismAPI, Fit, dyadic condition and savings threshold retained. |
| 5.33 | Ambient/Offers/Headliner: card_ready, cube_stock, card_stock; Repertoire: width_size, cheap_handy, live_spot, cart_fit; Boxcar: cart_kind, cart_stock | Structural and cube/card clauses match; final cart Stock needs R05. |

The formal statements were read as statements with proof bodies present, not rebuilt. The source's use of its own options and tactics is not an option in this roadmap's acceptance file. No source locator was explicitly labelled unverified in the design.

Additional comparisons opened: Dense/Canopy (logUnit and Canopy), Ambient/Menu/Retail (Box, Retail, index_spec), Ambient/Menu/Baskets (baskets), Ambient/Offers/Advert (Fit, total, earn), and Ambient/Supply/Supply (four Backed theorems). The preprint comparison was checked at OAI26TSF Theorems 8.19 and 15.1, printed pp. 175 and 399, §15.1.4; and OAI26BSD Definition 3.42 and Proposition 3.43, printed p. 63. These are comparisons, not replacements for the formal-library statements: the manuscript's three alternatives in Theorem 8.19 are not the four clauses of 4.27.

### Adversarial calculations

These rows record actual algebraic or numerical checks, not proofs of the internal existence theorems. An internal scale cannot be validated by pretending that one large ordinary integer is infinite. Rows involving such scales use exponent ratios and symbolic cancellation. Definitions were checked against zero/identity models and the indicated incorrect variant; source theorem matching is recorded separately above.

| Statement | Instances tried | Values computed on the two sides | Result / change |
| --- | --- | --- | --- |
| 1.2 count and weights | K = Q(i), primes 2 and 3; K = Q, empty Π; cubic non-Galois K | 4 = 2·2; each mass 2·(1/2) = 1; empty count 0 = 0·1; cubic count 3 per prime | Embeddings, not prime ideals. |
| 1.3 countable keys | U and J empty; a one-slot integer table | Option U has 1 member; tables have cardinal ℵ₀; finite disjoint sums still ℵ₀ | Empty item set does not destroy countability. |
| 1.4 equality | Identical records; change K0 from 0 to 1 | Like contains 0 = 0 in first case and 0 = 1 in second; identical stocks transport the same veto proposition | Correct extensionality test, not existence evidence. |
| 1.6 matrix conventions | Two pads, one row; swap on two rows | pick₁(poke₁(3)) = 3; poke₁(pick₁(2,3)) = (0,3); swap²(2,3) = (2,3) | Direction of inverse and multiplication correct. |
| 1.7 nesting and gong | One scalar row; φ = 2, x = (1,3), y = (4,5) | Six has 4 + 8 = 12 scalar coordinates = 6·2; gong = (4,5) + (2,6) = (6,11); gate/full rates at volume 1 are 1 and 2 | Correct pairing and signs. |
| 1.8 airy | Width = rolls; pad = Ej₁₄ | volume = Ej₁₄·Q₅₀₀₀₀₀₀₀₀; log₂(volume) = Qb¹⁵ + idx⁵⁰⁰⁰⁰⁰⁰⁰¹ < Qb¹⁸ = log₂ Ej₁₇ | Product is moderate at both views. |
| 2.10 drum | Exponents 4 and 5 | 512/2²⁰ = 0.00048828125 < 0.00057 < 640/2²⁰ = 0.0006103515625; log H = N0³⁰ log 2; 10000 log H/N0⁴⁰ = 10000 log 2/N0¹⁰ → 0 | Exponent 5 and power 40 work. |
| 2.12 capacities | Maximum allowed lane/degree bounds | padCard ≤ Ej₁₄·Cloud₆₄₀₀₀₀₀₀₀²; log of RHS = log Ej₁₄ + 2 Slack₆₄₀₀₀₀₀₀₀; Slack₆₃₀₀₀₀₀₀₀/Slack₆₄₀₀₀₀₀₀₀ is infinite | Correct direction of Cloud indices. |
| 2.13 square root | Q(i) and Q(√−3) | i² = −1; a+b√−3 squaring to −1 forces 2ab = 0, then a² = −1 or b² = 1/3, neither rational | Totally complex/Galois alone does not supply i. |
| 2.14 levels | Momentum type of size ≤ ℶ₅ | Set bound = 2^ℶ₅ = ℶ₆; subtype and product with ℕ stay ≤ ℶ₆ | Source route yields page level 6; R02. |
| 2.15 provision data | On scale; view mid/high | Transferred l = Ej₁₅ and L = Ej₁₆ in both; volume = Ej₁₄·W; W ≤ rolls | Scalar fields agree; existence still uses Ready and delivery. |
| 3.16 denominator | A = 1/2, d = 2, (x,y) = (2,1) | 2·1 − 2 = 0 = 2(1 − (1/2)·2); d = 1 gives form = 1 versus field expression 0 | Nonintegral-entry junk action correctly excluded. |
| 3.18 minimax | Items (1,1), (0,0); request (1,1/2) | regrets 1/2 and 1; minimiser is first; replacing Print by True leaves exactly these numbers regardless of stripes | Scalar Check works; it cannot validate Print (R04). |
| 3.19 finite menus | Q, one entry, r = 1; r = 0; empty family | Seven rationals: 0, ±1, ±2, ±1/2; costs max(log denominator, log numerator) < 1; nonempty family has no price < 0; empty family's price 0 | Correct finite count; strict inequality handled. |
| 3.19 boxes | ε = 1/4, b = 1; ε = 1/2, x = −0.4 and 0.4 | Range −4,…,4 has 9 values; floors −1 and 0, versus truncations 0 and 0; separation 0.8 > 0.5 | Floor convention is necessary. |
| 4.22 curtain and blurring | J of size 2981, q = 0, surcharge = 1; A = 2 or 1, x = 3 | form = 2982; full bound 2982e⁸; omitted-log bound e⁸ ≈ 2980.958; 2·3 = 6 ∈ 2Z, 1·3 = 3 ∉ 2Z | Both negative controls distinguish the constructions. |
| 4.23 branch factor | Q(i), two lanes, three blocks | D = 2, C = 4; Σσ #L·p = 2·2p = 4p = C·p; coords count 3·2·2·2 = 24 | Galois and lane factors are not interchangeable. |
| 4.24 diameter/gap | g = 1; m = 1; same two-field example | 1+2e⁻⁵ ≈ 1.013476 ≤ exp(e⁻¹) ≈ 1.444668; without slack 1+2e⁻¹ ≈ 1.735759; log 1 = 0; H(output) ≤ 24(W+2/e) gives gap ≥ 0 after division by 3 | Signs and normalisation correct. |
| 4.27 supplies | Zero columns; no discount primes | First entropy lower bound C Σu, height bound 0; empty discount sum = 0 and #Π·depth·gap = 0 | Empty discount case reduces to ordinary supply, not extra savings. |
| 5.29–5.31 | Band (1,2), thickness 1; x=y=0; order 8 versus 3 | μ = log 2 ≈ .693147, ν = 1/2, earn = −log 2; factor 1 versus 4; discriminant fee ν·rd/2 = rd/4 versus rd | Negative earn allowed; total nonnegative; dyadic saving factor correct. |
| 5.33 | Cube at x=0; general card at y=0 | Cube stock target (0,0); card entropy target −log 2; cart source binder list includes OffBook and PrismAPI | Cube uses free supply; cart conclusion needs R05. |
| 5.34–5.36 | Error transfer; e = −1, r/par = 0 | Ej₅₀ᵏ/Ej₇₅ = 2^(kQb⁵¹−Qb⁷⁶) infinitesimal; a=max(min(−1,0),0)=0, e−a=−1≤0 | Direction of tiny-error transfer and clipping correct. |
| Contract at line 881 | x = 0, r = −1; x = 1, r = 0 | False ↔ True at 0,−1; True ↔ True at 1,0 | R03 adds r ≥ 0. |

The row for stock clipping checks the inequality actually needed, not a claim that the maximum shortfall always equals zero. No numerical row is intended to certify the existence of a desk or a nonstandard model.

### Pinned library and ownership audit

Opened at the pins: Mathlib `NumberField.Embeddings.card`, `Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61`; its `finite_of_norm_le`, line 109; `PadicComplex.charZero` and `PadicComplex.isAlgClosed`, `Mathlib/NumberTheory/Padics/Complex.lean:248` and 252; `IsGalois.card_aut_eq_finrank`, `Mathlib/FieldTheory/Galois/Basic.lean:106`; Tau Ceti `mahlerMeasure_eq_absMulHeight₁_pow` and `finite_setOf_absMulHeight₁_le`, `TauCeti/NumberTheory/Height/Absolute.lean:161` and 190. The finite-norm theorem is about integral elements and all embeddings into the indicated normed algebraically closed characteristic-zero field, not arbitrary bounded elements of K. The supplied Northcott declaration has the algebraicity and degree bounds. DiophantineApproximationAndTranscendence §0.3 on main explicitly records it. Thus 3.19's finite quotient-set route has a pinned input; bounded conjugates alone would not make rational numbers finite.

No second copy of this roadmap was found on main. The open-head overlap inventory had no conflicting edit of this roadmap, dropped cited id, or citation depending on a revision-only id. The five nearby scopes were opened, including the ownership sections: RestrictionSpacesOfStationsPartIII (pull request 9112), GlobalAndLocalRegisters (9167), SimultaneousArithmeticRealizationPartV (9168), RestrictionSpacesOfStations (9131), and SimultaneousArithmeticRealizationPartIII (8995). Their contracts distinguish stations/carts, register infrastructure, realization of scripts, sizes/kits, and initial supply from this roadmap's scenery, finite menus and flyer supplies.

Overlap check: read RestrictionSpacesOfStationsPartIII, GlobalAndLocalRegisters, SimultaneousArithmeticRealizationPartV, RestrictionSpacesOfStations and SimultaneousArithmeticRealizationPartIII; shared objects have owners respectively as follows: clients/carts and local differents → RestrictionSpacesOfStationsPartIII §§1.2, 2.9; frames/readers/inputs/delivery → GlobalAndLocalRegisters §§1.3, 1.4, 2.5, 5.15; Audience construction → SimultaneousArithmeticRealizationPartV §5.24; clearing prices/kits/station parameters → RestrictionSpacesOfStations §§1.2, 1.4, 1.7; initial stock of items → SimultaneousArithmeticRealizationPartIII §3.16. This roadmap owns the flyer-to-stock application, not those inputs.

Supplier checks resolved the open-head headings for RestrictionSpacesOfStations, its Parts III and V, GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPackets and its Parts II, III, IV and XI, and the main-branch Northcott section. Board designs supply the readable HLC internal types/transfer, HLC-II §1.2 moderation and §4.12(a) lightness, HLC-V §§1.1(c), 1.2(d), and RSS-II §1.3 coordinates and entrywise integral action. In particular, RSS-II's action sends a nonintegral entry to zero, agreeing with 3.16's negative control. The three unavailable owners remain R01; a source-file name alone does not settle roadmap ownership.

Dependency check output:

```text
candidate: InterpolationAtRetainedPlacesPartII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 153 roadmaps, 802 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); GlobalAndLocalRegisters (#9167 at 7c69287); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1)
sections: 0 finding(s) against 40875019d92e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE was reported. The movement of the stock theorem from the body of 5.29 to 5.36 breaks the apparent 5.29/5.30 dependency loop without removing the filed theorem. No supplier additions are declared.

Downstream use: premises, 6 clauses: soundstage → 1.1; matching standard K0 and internal i → 2.13; dial/fits → 2.11–2.12; snapshot equality → 1.4; premises fields → 2.13; Goal/Hospitality/Uniform → intended ObstructionToMixingPartIII §6.21 and SimultaneousArithmeticRealization §§4.16–4.17, unavailable as roadmap sections (R01).

Downstream use: finite menus and Retail, 5 clauses: finite number-field matrix families → 3.19(a), pinned finite-norm/Northcott declarations and RestrictionSpacesOfStations §1.2; boxes → 3.19(b); comparison of bids → 3.17–3.19; minimax selection → 3.18; genuine SKU/item carrier → intended SimultaneousArithmeticRealization §3.12 (R01), not the proposed abstract predicate (R04).

Downstream use: cart Stock and keys, 6 clauses: clients/filled carts → RestrictionSpacesOfStationsPartIII §2.9; fitting advert → 5.29 and 5.33; four supplies → 4.27; NilSale → 5.32; Stock → 5.31, 5.36 and the missing assumptions of 5.33 (R05); passage to mask rates/costs at both views → 5.34 and intended Quality in SimultaneousArithmeticRealization §3.15 (R01).

Filed text: 35 sections compared; departures: R02.

## Beyond the filed text

The design adds the general number-field count in 1.2(c), explicit convention witnesses and negative controls, expanded scale comparisons and supplier-number translations, the Lean acceptance plan, and the separation of the filed §29 theorem into 5.36. The general count is supported by the pinned embeddings theorem and finite disjoint union; its non-Galois cubic test computes three embeddings per prime. R03 concerns an added supplier-contract sentence and R04 the added Lean plan. R05 corrects an omission already present in the filed statement.

## Filed text

The specification is the filed text of board issue 41809. Clauses, constants and stated T1/T2 statuses are retained except for R02; the following maps the numbered sections. “Reworded” includes replacing extraction-line locators with file/declaration locators, not changing ownership.

| Filed section | Design section | Comparison |
| --- | --- | --- |
| 1 | 1.1 | reworded |
| 2 | 1.2(a)–(b), Statement | reworded; general clause (c) added |
| 3 | 1.3 | reworded |
| 4 | 1.4 | reworded |
| 5 | 1.5 | reworded |
| 6 | 1.6 | reworded |
| 7 | 1.7 | reworded |
| 8 | 1.8 | reworded |
| 9 | 1.9 | reworded |
| 10 | 2.10 | reworded; explicit exponent comparisons added |
| 11 | 2.11 | reworded |
| 12 | 2.12 | reworded |
| 13 | 2.13 | reworded; conditional hypotheses retained |
| 14 | 2.14 | NOT CARRIED in its exact level attribution: R02 |
| 15 | 2.15 | reworded |
| 16 | 3.16 | reworded |
| 17 | 3.17 | reworded |
| 18 | 3.18 | reworded in README; proposed Lean substitute R04 is additional |
| 19 | 3.19 | reworded |
| 20 | 4.20 | reworded |
| 21 | 4.21 | reworded |
| 22 | 4.22 | reworded |
| 23 | 4.23 | reworded |
| 24 | 4.24 | reworded |
| 25 | 4.25 | reworded |
| 26 | 4.26 | reworded |
| 27 | 4.27 | reworded |
| 28 | 5.28 | reworded |
| 29 | 5.29 and 5.36 | moved: theorem separated; statement retained |
| 30 | 5.30(a)–(e) | reworded |
| 31 | 5.31 | reworded |
| 32 | 5.32 | reworded |
| 33 | 5.33 | reworded; inherited missing hypotheses identified in R05 |
| 34 | 5.34 | reworded |
| 35 | 5.35 | reworded comparison, not a new theorem |

## Not verifiable

- The three supplier contracts in R01 cannot be verified as roadmap sections. Filed targets exist, but do not repair those references. The review does not certify every consequence of those absent interfaces.
- No Lean elaboration or one-tactic proof probe is available in this lane. The planned acceptance file, its imports and binders do not yet exist. No metadata file is part of this design, so there is no core-key judgement to apply to it.
- The full OAI26lib development was not rebuilt or axiom-audited. Presence of proof bodies was checked for sampled declarations; this is not a claim about kernel checking the entire external repository.
- A supplemental fetch of Ambient/Budget.lean returned HTTP 503. It was outside the seeded sample. The README's Budget locator was not independently certified against that file; this does not reopen or rewrite the author's certified manifest entry.
- The complete repository-wide module arrangement of OAI26lib was not retrieved as a contents listing. The arrangement comparison below concerns the opened modules and the readable manuscript sections, not an exhaustive copyright audit of the entire repository.
- Unsampled source locators, particularly the remaining parts of 5.30 and 5.32, were checked as mathematics and against their stated suppliers where available, not independently certified line by line in the external formal source. This report does not declare those source locators verified.

Automatic checks set aside as false positives: none. The gates' zero counts are reported as their output, not treated as proof that every supplier is available.

Source independence: 20 target passages compared with OAI26lib, plus the opened manuscript comparison passages in OAI26TSF and OAI26BSD; no copied nonmathematical sentence or reused table/figure identified. OAI26lib has the largest share: 37 of 53 explicit source-key occurrences, counting conventions and references as well as locators. The five mathematical layers group multiple formal files and are not a run of either manuscript's chapters; the main arrows are objects → premises/menus → supplies → stock. Full formal-repository contents comparison remains unverified as stated above.

Research link: The opened OAI26TSF (OpenAI, 2026) Theorems 8.19 and 15.1 connect the supply and stock estimates to simultaneous divisibility and interpolation at retained places. OAI26BSD (OpenAI, 2026), Proposition 3.43, uses uniform arithmetic interpolation. This link rests on those source passages, not independent verification of the final arithmetic assemblies.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development inspected here: scenery, premises, Retail and supply/stock. The subject is number-field arithmetic and interpolation, with pinned embeddings and Northcott finiteness at its base. The opened preprints identify their interpolation applications; no refereed venue is claimed for them.

## Source issues

- none

## For the human reviewers

- The complete OAI26lib repository contents were not retrieved; arrangement was compared using the opened modules and manuscript sections. No conclusion about the entire repository's selection and arrangement is claimed.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "a6d7182689e1656eb38b35a0309a72f5aef428b9", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
