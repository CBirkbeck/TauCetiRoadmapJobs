# Design report: InterpolationAtRetainedPlacesPartV

Deliverables: packages/InterpolationAtRetainedPlacesPartV/design/README.md (5 layers, 27 sections, 46 Checks), packages/InterpolationAtRetainedPlacesPartV/design/plan.json (27 targets, 46 tests, gaps []), packages/InterpolationAtRetainedPlacesPartV/sources.toml (3 certified entries, `sources check` 0 problems).

## What the design covers

The fifth and last part of the family InterpolationAtRetainedPlaces, carrying the whole filed text (27 sections) as five layers with ids = filed § (1.1–1.6, 2.7–2.11, 3.12–3.16, 4.17–4.22, 5.23–5.27):

- Layer 1, alarm fees at a place: stops, Focus, scanner panels, radios and scans, horn, quay, charge, klaxon, alarm fee, the payment relation Pays with its rules and Checks, Baffled (1.1); the mass of a sector in a slab (1.2); baffled payment and tune (1.3); fresh chambers (1.4); two focused signals (1.5); the sounding (1.6).
- Layer 2, commands of a production: earshot, fee, Bonus (2.7); sirens, delays, relays, trials (2.8); crates clear a focused alarm, with the digit input (2.9); weighing a panel (2.10); audible lots, the bull, halyards (2.11).
- Layer 3, locks and rafts on a run: mutes and meters (3.12); locks (3.13); laden pools and the weight of a lock (3.14); sails, masts, the fleet (3.15); rafts (3.16).
- Layer 4, sessions, trials and the deep filter: sessions and access (4.17); Truth (4.18); waves and colours (4.19); the sonar (4.20); dry flags and the deep filter (4.21); deep colours, beam, monochrome, duplex (4.22).
- Layer 5, the fair boat and the performance: fairness of the boat of a coloured printing and Launch (5.23); engagements (5.24); the curtain call (5.25); signatures (5.26); Virtuosity, the schedule and the headline performance (5.27).

The Summary names the end goal of the filed "Why it matters": ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached through the production theorem of RestrictionToSynchronizedIntervalsPartVIII (the consumer the triage records).

## Inputs read

- filed.md (whole), target.md (G1–G11), the triage report.
- Supplier READMEs at their open-PR heads (`roadmaps show`): PressureLawsAndTaggedPackets (#7656), PartIII (#8415), PartIV (#8422), PartV (#8425), ActivationOfProjectedProductsPartII (#8982), RestrictionSpacesOfStations (#9131), PartIII (#9112), PartIV (#9137), PartV (#9182), PartVI (#9166), GlobalAndLocalRegisters (#9167); also SimultaneousArithmeticRealizationPartV, SimultaneousNearMinimizers, SamplingFromExpandingNetsPartII, ArithmeticTensorProductFormulaPartX (prose only).
- Board-only designs from board git history: InterpolationAtRetainedPlaces (design commit f39c9e7ed, not accepted), ObstructionToMixingPartIII (826a38b13, not accepted), SimultaneousArithmeticRealization (82ffd1fd1, not accepted), RestrictionSpacesOfStationsPartII (package fc9e97467), HyperfiniteLengthCategories, PartII, PartIII, PartV (accepted designs on board main).
- The filed texts and briefs of InterpolationAtRetainedPlacesPartII, PartIII and PartIV (no designs exist): their id schemes (minor id = filed §) and the cited sections (Part II §§1–3, 9, 15, 17–19, 28, 32–34; Part III §§10–12, 15–26; Part IV §§1, 3, 6).
- OAI26lib files at commit 25d68c0 (the worker's sources cache; three fetched through the sources service into a separate manifest, all covered by the key OAI26lib): Marina/{Klaxon, Sounding, Soundings, Quayside, Crosstalk, Anechoic, Baffle, Doppler, Clarion}.lean, Tide/Floodgate.lean, Radio/DepthChart.lean, Lighthouse/{CastOff, DeepChart}.lean, Foyer/Schedule.lean, Perform.lean, Delivered.lean, Premiere.lean, RankCircuits/Rectangle/Probe/{Pays, Radio, Ray, Scan, Tune, Digit}.lean.
- OAI26TSF extraction: Definition 8.13 (p. 173), Section 8.3 (p. 184), Section 15.2.2 (p. 414) checked by running heads.

## Decisions on the triage items

- **G1 (ids).** Minor id = filed §, as recommended; the section check accepts the non-contiguous ids (0 findings). New clauses take the next free letter: 1.6(c), 3.15(e) (the span-isomorphism properties the filing states with the definition), 4.20(f), 4.21(d)–(e), 5.23(a)–(c), 5.27(d). The Conventions table maps every filed § to its id.
- **G2 (supplier ids).** Every filed supplier citation is re-pointed to the supplier's README id (table under "Filed text" below). Signed form for the eleven suppliers with open PRs; bare form (`Name 1.2`) on Needs lines and Dependencies paragraphs for the board-only names (Parts I–IV of the family, HLC I/II/III/V, RSS II, SAR I, OTM III), per the board's precedent. A script checked all 264 bare ids against the supplier designs (I, OTM III, SAR I, HLC, RSS II) and the family schemes (II–IV): 0 missing.
- **G3.** Added 5.23(c) and 5.27(d), formed with the instances of PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d). The six hypotheses stay hypotheses; Delivered is never stated without them; the production theorem is named in prose only.
- **G4 not followed for Sounding.** The triage said Sounding's body uses no WAPI. The library body (Amb/Marina/Sounding.lean, `def Sounding [Spectrum.WAPI]`) quantifies over `Estate z.desk`, and an estate is defined only under WAPI (PressureLawsAndTaggedPacketsPartIV §2.2: "Under WAPI, an estate of a kit"; the SAR I design records the same). So Sounding stays defined under WAPI, as filed. No other definition here takes WAPI.
- **G5.** 1.6(c) states the sounding's part (a) under Probing and the flow laws, the classes its route uses; the filed (a) under Laws is a case. §5 is kept under Laws as filed: its capacity input ActivationOfProjectedProductsPartII §1.3(d) is stated on the rig of a kit's flow, and I did not establish weaker classes for it. §3 is already at the flow laws and Probing.
- **G6 (payment calculus).** PressureLawsAndTaggedPacketsPartIV (#8422) states only Rebates(G) in its §3.7; its Scope says meshes, scanners, panes and coupons are library intermediates "not stated here". InterpolationAtRetainedPlaces (design) uses Pays inside the route of its 5.22 without stating it. So the fallback applies: Pays, its rules, attestation, Checks, radios, scans and scanner panels are stated in 1.1(c)–(e), and the digit input in 2.9, with a sentence that they belong with the probe calculus used inside PressureLawsAndTaggedPacketsPartIV §3.7. The three payment rules, listed by the filing among the inputs of §9, are stated in 1.1(d) (needed by 1.3 and 1.6, which come before 2.9) and cited from 2.9. PL IV is an open PR, so no gap entry (precedent: SAR I, IRP I designs).
- **G7.** Delivered, Premiere, Virtuosity, Launch, Hall are cited from InterpolationAtRetainedPlacesPartIII; 5.27 recalls Delivered for the reader without redefining it.
- **G8.** The homonyms are listed in the Conventions; each was checked in its owner (PL X "Paid" at its head line 131; RSS IV "lock(X, Y)" line 681; PL §3.2 charge; RSS VI §§3.12, 4.17, 4.19; GLR §3.10(b) beam; IRP I §5.16 wave; PL IV §2.2 tapes and trials). Session fields named "port" and "horn" in the library are written "register" and "naming" in 4.17, to keep Port(p) and horn(v) unambiguous.
- **G9.** Statuses carried as filed; each T2 comparison of scales names its terms (3.14(b): 16·bar·S·multiple/n ≈ 0, (rangeLog(master) + 8)/n ≈ master, heard ≈ S·multiple·master; 4.20(e): rangeLog(x) + 2 against n·fare(p, j); 4.21(b): the three factors of RestrictionSpacesOfStationsPartV §1.6(f); 5.25(b): 1 ≺ T, T⁴ ≺ n, log|L| ≺ n at v(EjS_54)).
- **G10.** Manuscripts cited by printed number and page; the library by path and declaration name; no file line numbers in the README.
- **G11.** The three Mathlib-level statements are README clauses 4.20(f), 4.21(d), 4.21(e), so the package's Suggested.lean can state them against the pins (Mathlib `Filter.eventually_bind`, `Filter.eventually_congr`, `Filter.eventually_const`, `Filter.atTop_neBot`, `Filter.inter_mem`, `MeasureTheory.measureReal_sdiff`, all found at the pin with namespaces checked). G11(c) needs only L′ measurable (`measureReal_sdiff` takes `MeasurableSet s₂` and μ s₁ ≠ ∞). Everything else needs carriers from roadmaps not on main and is not statable.

## Ownership and duplication

- `roadmaps grep -i 'klaxon|alarm fee|alarmFee|earshot|baffled|sounding|\bsonar\b|deep filter|curtain call|showpiece|fair boat|Pays\('` over main and the 521 open heads: only the RestrictionSpacesOfStations family (the phrase "fair boat", RSS VI's Fair, which this part proves and cites). No other roadmap states klaxons, alarm fees, sirens, locks, rafts, sessions, the sonar, the deep filter, engagements, curtain calls or the payment calculus.
- Ownership against the open pull requests of the brief's list was checked by object through `roadmaps grep` and by reading the supplier READMEs at their heads (PL IV for the probe calculus, GLR for mutes, RSS V for atlases and scanners, RSS VI for boats and Fair). No declaration name of a readable roadmap is reused in plan.json; the proposed Lean names avoid the library's names (Sounding, Focus, Pays, klaxon, alarmFee, lock, fair, perform, …).
- `roadmaps overlaps InterpolationAtRetainedPlacesPartV`: no roadmap of that name on main or in an open PR, so no second copy, no dropped ids. The signed citations were read at the suppliers' heads by the section check (0 findings), so no cited id is dropped there.
- Mathlib supplies the filter calculus and the measure of a difference (cited); Tau Ceti: nothing is used.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 taper, scanTime ≥ 0 | one interval stop, I a point, K = ℚ; T = ∅; bar = 3, n = 5 | taper = 1/√2 ≈ 0.707107; taper = 0; scanTime = 30 | holds | Checks added |
| 1.1 Pays rules | u = 0; u = t; t = 0 | t + y + 0 = t + y; t + y + t ≤ t + y; rate(0) = Q(v, 0, 0) = 0 | holds under the flow laws | "under the flow laws" added to the Check |
| 1.1 charge(Fl, O^I) > 0 | I = ∅; I nonempty | index 1 (charge 0); index q^(#I·k_A·8·beat·[K:ℚ]) > 1 | positivity needs I ≠ ∅ | Check states I nonempty |
| 1.2(c) | band (1, 2), k = [−1, 1]; a_b = 0 | Λ(scope) = 0.5·0.707107 = 0.353553 = μ_b·mass (equality); {0 < p_∗ < b} has Λ = ∞ | holds, with equality | equality Check, positivity Check |
| 1.3(a) | m = 0 (natural subtraction) | m − (m − 1) = 0 − 0 = 0; Deep_0 always holds | consistent | junk-value Check |
| 1.4 | w = 1, one interval stop, I a point; w < 0 | ent = 0.707107·log 3 = 0.776836 ≥ 0.707107; floor variant 0.707107·log 2 = 0.490129 < 0.707107; side(w) = 1, ent = 0 ≥ w·taper | holds; ⌊e^w⌋ fails | Check (ceiling needed) |
| 1.5(a) | w = 0, one coordinate | sums in {−2..2}: log 5 = 1.609438 ≤ 3; 2 ≤ e = 2.718282 | holds | Check |
| 1.5(b), 1.6(b) arithmetic | 10000 random (w ≥ 0, taper ≥ 0, scanTime ≥ 0, w·taper ≤ ent(y) ≤ (w+2)·taper) | 2(w+3)taper − ent y − ent x ≤ (w+8)taper − ent x and (w+3)taper − ent y ≤ 8·taper in every draw | holds | none |
| 1.6(a) | X = O^I; X = Fl | charge(O^I, O^I) = 0 so fee = 0 for baffled x; charge(Fl, Fl) = 0 and (w+8)·taper − ent ≥ 6·taper ≥ 0 | consistent | two Checks |
| 2.7 | p not a prime of P; [K:ℚ] = 2, a = 1 | fee = 0; dialFee = 2·(1/2)·1/Z = 1/Z | holds | Checks |
| 2.8(b) | a = 0, d = 0 | delay(t, 0) = t, time(0) = id, both inequalities 0 ≤ 0 | trivial bonuses | Check |
| 2.9 digit argument | w = 0, p = 2, j = 3; w = 1, p = 2, j = 2 | 2 ≤ 3·log 2 = 2.079442, differences ≤ 2 < 8; 3 > 2·log 2 = 1.386294 and −2 ≡ 2 mod 4 | holds; hypothesis needed | positive and negative Checks |
| 2.10(a) dial of a constant | [K:ℚ] = 2, bar = 3, n = 5, E = 7, y = 1.3 | Σ_v (1/2)·2·bar·n·y/(n·E) = 1.114286 = 2·bar·y/E | holds | Check |
| 2.10(b) | via 1.6(b) and (a) | taper/E = count·laneFactor/n; ent(broadcast)/E = heardEnt | follows | none |
| 2.11(b) inequality | ω = 0, k = 6 | 4 ≤ 4.158883; log(2e) = 1.693147 < 4.158883 | holds | Check |
| 3.12(d) | u = 0 | Bonus(t, 0) always; mute(t) ≤ mute(0) = flood | consistent with (b) | Check |
| 3.13(b) | n = 5, p = 2, j = 3, w = 0; j = 2 | n·fare = 3·log 2 = 2.079442 ≥ 2; 1.386294 < 2 | as stated | Check |
| 3.14 | X = Fl; X = O^I | vol(Fl, Fl) = 0 matches lock(Fl) = ⊥; vol(Fl, O^I) matches lock = flood | consistent | Check |
| 3.14(a) rangeLog | n·fold ≥ 2 | n(master − fold) + 2 ≤ n·master ≤ n·fare(p, K_p) | holds (fare(p, K_p) ≥ bar² by RSS II §1.2(d)) | none |
| 3.15(e) | f = id; f killing a nonzero pin | SpanIso(X, id, X); image of smaller dimension | as stated | Check |
| 3.16 | X = Fl; X = O^L; d = 0 | 0 ≈ 0; val(dim fleet/unit) ≈ 2·bar³ (multiple(L) = 1); ρ_0 = id | consistent | Checks |
| 4.17 | Access(b, b, id) | Relay(id, t, t) | reflexive | Check |
| 4.18(a) | command 0 | every trial sees 0 | filter nonempty | Check |
| 4.19(a) | X everything; X = 0 | Same always; Same iff x = y | as stated | Check |
| 4.19(d) slacks | loud = 1 | 4 and 3, both ≥ 3 | holds | Check |
| 4.20(f) | ι = ∅, Q = False | atTop = ⊥, hypothesis vacuous, conclusion True ⟺ False fails | nonemptiness needed | hypothesis kept, Check |
| 4.21(d) | 𝒟 = ∅; 𝒟 = {∅} | no set given (not a filter); the family equals F | ∅ ∈ 𝒟 needed | Check |
| 4.21(e) | ℓ = 1/2, t = 1/10, e = 1/100, μ(L) = 0.51, μ(L′) = 0.28 | μ(L ∖ L′) = 0.23 = 2t + 3e | sharp | Check; measurability of L′ stated |
| 4.21(c) non-ringing case | ell(s) ≤ 2·trim, err ≥ 0 | ell + err ≤ 2·trim + err ≤ 2·trim + 3·err | holds | none |
| 4.22(c) | r = 1, e = 0 | Note(s, 1, 1), pen(U^(0)) = 1 | hypotheses of (b) hold | Check |
| 5.23 | zero colouring; germ ⊥ | (12) forces fleet ⊆ raft(Fl) = ⊥, (11)+(8) give val(dim fleet/unit) ≈ 2·bar³ ≠ 0 | excluded | Checks |
| 5.25(d) | solo rack; big rack | unit = 1, one factor; res(Ej_12)·res x = unit·res x | consistent | Check |
| 5.27 | ∀s ∃K0 variant; K0 = 10^12 | the variant makes s.K0 = ★K0 vacuous; 10^12 ≤ K0 admissible | order ∃K0 ∀s kept | Checks |

Generality: every statement is at the filed generality or wider (1.6(c), 4.20(f), 4.21(d)–(e)); no special case replaces a filed statement. Context: each statement names its class arguments and hypotheses (PrismAPI list in the Conventions per the filed Notation; WAPI only where stated).

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps

None (plan.json gaps []). The payment calculus whose natural owner (PressureLawsAndTaggedPacketsPartIV, an open PR) does not state it is stated here with a sentence saying where it belongs (G6).

## Sources

All three sources are certified (author-page, the authors' repository openai/math at commit 25d68c0). No text is missing; no needs-references file. Library files named in the README but not opened by this design (locators taken from the filed Source lines): Marina/{Humming, DialPrice, Mayday}, Tide/{Siren, Delay, Cleat, Tonnage, Bullhorn, Rigging, Deadweight, Mast, Anchor, Raft, Swell}, Radio/{Relay, Reception, Bridgehead, Shortwave, Snow, SpectrumKey, Tonal, TransferColor, Waveband, SignalLamp, SignalFlag, MarkerBuoy, Ration, Till}, Lighthouse/{Shallows, ChannelBuoy, Graves, Coriolis, WheelTurn, Letterhead, Beam, Daymark, Beacon}, Foyer/{Engagement, CurtainCall, Refreshment, Splice, Autograph}. For these the README gives the path without declaration names.

Classical citations: the README's only references are the machine-written manuscripts and library. The objects of this part (alarms, sirens, locks, rafts, sessions, the sonar, the deep filter, boats, curtain calls) and all its statements are new with that collection; the classical facts used (filters, the measure of a difference) are cited to Mathlib.

## Checks run

- Dependency direction (`gate --candidate … --only InterpolationAtRetainedPlacesPartV`):

      candidate: InterpolationAtRetainedPlacesPartV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartVI (the intake inserts it when its design is accepted)
      depcheck: 151 roadmaps, 793 edges, 0 problem(s)

  (A first run, with the open-PR index of an hour earlier, gave 153 roadmaps and 804 edges for an earlier wording of the README, also 0 problems.) The board-only suppliers not in the merge order (InterpolationAtRetainedPlaces Parts I–IV, SimultaneousArithmeticRealization, ObstructionToMixingPartIII) must be inserted before this roadmap by the intake; the depcheck cannot see them.
- Section needs (`gate --sections …`):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); GlobalAndLocalRegisters (#9167 at 7c69287); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
      sections: 0 finding(s) against 7f5c2cf9fc98 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  A probe copy with bogus `PressureLawsAndTaggedPacketsPartIV §9.99` and `GlobalAndLocalRegisters §8.88` gave 2 UNRESOLVED, so the signed citations are read; the bare board-only ids are invisible to the check and were verified by script (264 ids, 0 missing).
- `roadmaps resolve`: lists only the board-only suppliers (not on main or in an open PR), as expected; no Lean name found nowhere. An earlier misreading ("PrismAPI, §4.9" read as a roadmap) was removed by rewording.
- `validate_plan`: []. `sources check`: 0 problems. Residue scan (`gates.scan_process_residue`): []. No name of dropped-names.txt appears.
- Section cycle avoided: the filed route of §25(d) cites §26(a) while §26(b) cites §25(d); 5.25(d) takes the pin identity from GlobalAndLocalRegisters §5.13(v) directly (the computation 5.26(a) records), so 5.25 does not need 5.26. The filed §11(b) forward use of "cued (§12(a))" is unfolded as "a feed and clear for the bull", so 2.11 does not need 3.12.

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Scope (unnumbered) | Summary; Scope and ownership; 5.27 | reworded |
| Supplied to RestrictionSpacesOfStations | 5.23; Downstream consumers | reworded |
| Hypotheses of the headline and their proofs | 5.27(c); Scope and ownership (Boundaries) | reworded; the provers named in prose |
| Statuses | Conventions (Sources and status) | reworded |
| Owned elsewhere | Conventions; Scope and ownership | reworded; ids re-pointed (below) |
| Notation | Conventions | reworded; the PrismAPI list kept |
| §1 | 1.1 | reworded; definitions (a)–(e) as filed; the vocabulary of scans added; statement (c) = the filed properties |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 1.6 | reworded; Sounding defined under WAPI as filed; (c) added |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded; the three payment rules moved to 1.1(d) and cited in 2.9 (moved) |
| §10 | 2.10 | reworded |
| §11 | 2.11 | reworded; "cued (§12(a))" written out as "a feed and clear" |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded |
| §15 | 3.15 | reworded; the span-isomorphism properties lettered (e) |
| §16 | 3.16 | reworded |
| §17 | 4.17 | reworded; session fields "port", "horn" written "register", "naming" |
| §18 | 4.18 | reworded |
| §19 | 4.19 | reworded |
| §20 | 4.20 | reworded; (f) added |
| §21 | 4.21 | reworded; (d), (e) added |
| §22 | 4.22 | reworded |
| §23 | 5.23 | reworded; the two assertions are (a), (b); (c) added |
| §24 | 5.24 | reworded; (b) under PrismAPI and WAPI (filed Notation) |
| §25 | 5.25 | reworded; route of (d) changed (no statement change) |
| §26 | 5.26 | reworded |
| §27 | 5.27 | reworded; (a), (b) under PrismAPI and WAPI (filed Notation); (d) added |

Citations re-pointed to the suppliers' README ids (the same texts under their present numbering): PL §1(a), §1(d) → PressureLawsAndTaggedPackets §§1.1, 1.5; PL §2, §2(a) → §§1.7, 1.6; PL §4 → §2.1; PL §5(a) → §2.2; PL §5 → §2.5; PL §15(b) → Mathlib `Chebyshev.tendsto_theta_div_atTop` (as PressureLawsAndTaggedPacketsPartIV records); PL III §§7, 8, 9(c), 9(d) → 3.7, 3.8, 4.9(c), 4.9(d); PL IV §1, §2, §7(2), §10(a), (c), (f), §11 → 1.1, 2.2, 3.7 (route only), 5.10, 5.11; PL V §2(c) → PressureLawsAndTaggedPacketsPartV §1.2(c); APP II §2, §2(c), §3(d) → 1.2, 1.2(c), 1.3(d); RSS I §§6, 18 → RestrictionSpacesOfStations §§1.6, 5.18; RSS II §§1(a)–(b), 2, 8, 9, 16, 18(c), 19(a), (c) → 1.1, 1.2, 3.8, 3.9, 3.16, 4.18(c), 5.19; RSS III §§9(c), 10, 12(b)–(c) → 2.9(c), 2.10, 2.12; RSS V §§1, 2, 3, 5, 6, 10(b), 14(f) → 1.1, 1.2, 1.3, 1.5, 1.6, 3.10(b), 3.14(f); RSS VI §§1, 2, 3, 4, 31 → 1.1, 1.2, 1.3, 1.4, 5.31; GLR §§10, 13(v), 14, 15(d) → 3.10, 5.13(v), 5.14, 5.15(d); HLC II §6 → 2.6; HLC III §7(b) → 2.7(b); HLC V §2(d) → 1.2(d); SAR §§8–9, 15(e), 16(a), 17(a) → 2.8–2.9, 3.15(e), 4.16(a), 4.17(a); OTM III §21(b), (d) → 6.21(b), (d); Part I §§7, 14, 16(d), 17(d) → 2.7, 3.14, 5.16(d), 5.17(d); Parts II–IV by the family scheme of the Conventions. SAR V §24(c), SAR §§16(b), 17(c), OTM III §21(e), SamplingFromExpandingNetsPartII §19(b), ArithmeticTensorProductFormulaPartX §12(a), SimultaneousNearMinimizers §21, GlobalAndLocalRegistersPartV §16(d) and RestrictionToSynchronizedIntervalsPartVIII are named in prose without section signs (they prove the hypotheses or consume the headline; none is a supplier).

## Beyond the filed text

- The vocabulary that the filed §1(c) uses without defining: scanner panels, radios and scans; the API of 1.1 (statement (a), (b), (e)).
- 1.6(c), 4.20(f), 4.21(d)–(e), 5.23(c), 5.27(d) (G3, G5, G11).
- 46 Checks; the list of homonyms; Downstream consumers; supplier contracts; the counterpart locators of 1.4 (M2 Definition 8.13, p. 173; Section 8.3, p. 184).

## Doubts about the filed text

- *Statuses.* The filing says every theorem is proved in the collection's Lean development. I opened the files listed under "Inputs read" and found the declarations at the locators under the class arguments shown (for example `perform [PrismAPI] [Spectrum.WAPI]` with the six hypotheses, `Run.fair`, `sounding`, `quayside`, `lock_digit`); I did not check the import closures for `sorry`. The statuses stay as filed.
- *PrismAPI in §§24(b), 26(b), 27(a)–(b).* The filed statements say "Under WAPI"; the filed Notation lists these sections among those taking PrismAPI, and Foyer/Schedule.lean has `variable [PrismAPI] [Spectrum.WAPI]`. The README states them under both, following the Notation.
- *§10(a) identities.* The audience and rent identities rest on InterpolationAtRetainedPlacesPartIII §16(a), which has no design; I could not check them beyond the filing.
- *Ids of Parts II–IV.* They follow the family's scheme of their triage briefs; no designs exist. If a design renumbers, the citations follow.
- No filed statement is false or unstatable as far as the pass above tested; no plain slip corrected.

## Untrusted text

No passage of the inputs asked for an action outside this job.
