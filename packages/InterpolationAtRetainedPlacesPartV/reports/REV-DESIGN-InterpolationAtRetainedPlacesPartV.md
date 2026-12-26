<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46343#issuecomment-8090614750 -->
Review (claude) of 92d8862

Verdict: needs_changes

**Source independence:** 18 passages compared with 3 sources, none shared beyond standard names; largest share OAI26lib, 71 of 86 locators; contents compared with OAI26lib (a library of files, no table of contents) and with the contents of OAI26TSF Chapter 15: independent, the layers mix the library's folders (Layer 2 draws on Marina, Tide and Radio, Layer 4 on Radio and Lighthouse) and their order is forced by the needs of 1.6, 2.10, 3.13, 4.18 and 5.23.

**Research link:** 5.27(c) is the formal counterpart of Theorem 15.1 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups* (OAI26TSF, p. 399); the collection's formal proofs on zeros and ranks of elliptic L-functions (OpenAI 2026, OAI26BSD) apply it through a production theorem. Rests on the README Summary and on OAI26TSF Theorem 15.1, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the test of published mathematics fails, since the three sources are unrefereed OpenAI Math Release material (verified in the manifest and the texts), and is met for github.com/openai/math, which carries all four headlines (Perform.lean, CastOff.lean, Soundings.lean, Deadweight.lean, read). Field: number theory, mathematics. No cited author matches the roadmap's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Summary states the sounding without Laws and an estate, and the weight of a lock without OffBook, so two headline theorems are claimed under fewer hypotheses than the roadmap proves them under

   A reader who takes a headline from the opening, as the roadmaps that consume this one will, gets a statement that no layer makes. The Summary's sounding (line 8) assumes only WAPI, a focused signal of width w ≥ 0 and a land above the floor. Section 1.6 (line 195) quantifies over sceneries "whose theater's setup has Laws" and over "every estate of its desk kit", and the library agrees: `Sounding` in Amb/Marina/Sounding.lean reads `∀ (z : Scenery) [Laws z.theater.P], Estate z.desk → …`. Laws is the conjunction of Probing, Grading, Angular and Sensors (PressureLawsAndTaggedPackets §2.5), a class hypothesis that the route uses twice (1.5 for data processing, 1.6(a) for the attesting world), and the estate is what 1.4 builds the comparison signal from. Likewise the Summary's weight of a lock (line 9) is stated "for a laden pool x of a run", while the introduction of Layer 3 (line 389) assumes OffBook in the last clause of 3.14(a) and in 3.14(b), which are exactly the two assertions the headline makes; in Amb/Tide/Deadweight.lean both `lock_sea` and `weight_lock` stand under `[z.toPlayhouse.OffBook]`, through which the siren is valid. The other two headlines (the fair boat, the performance) carry their hypotheses in full.

   The smallest change: in line 8 write "for a scenery whose theater's setup has Laws, an estate of its desk kit, a focused signal …", and in line 9 "for a laden pool x of a run with OffBook". With these clauses the two sentences are 1.6(b) and 3.14 as stated, and match `sounding` and `lock_sea`, `weight_lock`, `lock_earth`.

**Summary.** The design carries the filed text section by section, and every sampled statement agrees with the declaration of the formal library it cites, hypothesis for hypothesis; the supplier sections that can be read state what is used. One finding: the Summary states two of its four headline theorems (the sounding and the weight of a lock) without hypotheses that the layers and the library need. There are three small corrections and one format note, none blocking.

Source independence: 18 passages compared with 3 sources, none shared beyond standard names; largest share OAI26lib, 71 of 86 locators; contents compared with OAI26lib (a library of files, no table of contents) and with the contents of OAI26TSF Chapter 15: independent, the layers mix the library's folders (Layer 2 draws on Marina, Tide and Radio, Layer 4 on Radio and Lighthouse) and their order is forced by the needs of 1.6, 2.10, 3.13, 4.18 and 5.23.

Research link: 5.27(c) is the formal counterpart of Theorem 15.1 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups* (OAI26TSF, p. 399); the collection's formal proofs on zeros and ranks of elliptic L-functions (OpenAI 2026, OAI26BSD) apply it through a production theorem. Rests on the README Summary and on OAI26TSF Theorem 15.1, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the test of published mathematics fails, since the three sources are unrefereed OpenAI Math Release material (verified in the manifest and the texts), and is met for github.com/openai/math, which carries all four headlines (Perform.lean, CastOff.lean, Soundings.lean, Deadweight.lean, read). Field: number theory, mathematics. No cited author matches the roadmap's author.

## C01 — The Conventions give the numbering of Parts II, III and IV of the family as a fact, and say that SimultaneousArithmeticRealization and ObstructionToMixingPartIII are cited "at the ids of their designs", although no accepted text carries these ids

The paragraph "Citations of the family and of board suppliers" (line 30) says "Part II has 1.1–1.9, 2.10–2.15, …", and the same for Parts III and IV. No README of these three parts exists yet; the ids are what their filed layers and section numbers give (I checked all three schemes against the filed texts: Part II layers §§1–9, 10–15, 16–19, 20–27, 28–34; Part III §§1–2, 3–10, 11–12, 13–19, 20–26; Part IV §§1–3, 4–11, 12–14, 15–18, 19–26, and they agree). For Part I, SimultaneousArithmeticRealization and ObstructionToMixingPartIII a design exists but is not accepted; Part I is said to have a section 5.22 that its filed text (21 sections) does not have. A reader cannot tell an id that a text carries from one that is expected. Say that the family's parts are cited by their filed section number under the layer the filed text puts it in, and name the suppliers whose ids are those of an accepted design (HyperfiniteLengthCategories and its Parts II, III and V, RestrictionSpacesOfStationsPartII) apart from the others.

## C02 — Two Checks claim more than they show

The negative control of 2.9 (line 325) ends "so (b) cannot hold without w + 2 ≤ j·log p". What the instance shows (w = 1, p = 2, j = 2: the entries −2 and 2 agree modulo 4) is that the digits no longer determine the tape, so the route's injectivity step fails; that the payment of (b) itself fails is not shown, and it holds trivially in any flow whose costs vanish. Write "so the route of (b) breaks without the hypothesis". In the Check "Order zero" of 1.3 (line 151), "(a) says the probe of order 0 costs nothing" should read "the route of (a) gives the cost 0": statement (a) only gives the payment at mass(k)·μ_b·μ.

## C03 — The route of 5.25(d) gives the pin identity at the solo rack only, while its third clause is about the ears of the big rack

The route (line 819) derives plates(v, solo).v(x) = pin(v, cubeKey x) from GlobalAndLocalRegisters §5.13(v), and then uses "the images under the ears" for the product. The clause that the image of plates(v, big).v(x) under ear_j is plates(v, solo).v(x) needs the same projection at every voice of the big rack, together with the fact that every ear_j is a spliceEar(i): this is what 5.26(a) states (the library proves the clause by `big_pin` of Amb/Foyer/Splice.lean). Since 5.26(b) needs 5.25(d), the design rightly keeps 5.26 out of the needs of 5.25; one sentence saying that the projection of GlobalAndLocalRegisters §5.13(v) is applied at each voice, at the big rack as at the solo one, gives the third clause its input.

## N01 — The citations of the board suppliers are written without a section sign

On the `*Needs:*` lines and in the Dependencies paragraphs the family's parts and five other suppliers are written `InterpolationAtRetainedPlacesPartIII 5.24`, with the roadmap's name before each id, and several of these ids are also ids of this roadmap (5.24–5.26, 2.7, 1.1–1.3, 4.17). I checked that the dependency check reads such a citation as a supplier edge (a probe citation of this form to the last roadmap of the merge order moved the placement there, exactly as the signed form did), so no edge is lost. When the suppliers have texts that the section check can read, the signed form `InterpolationAtRetainedPlacesPartIII §5.24` is the house style.

## Questions for the author

- Six suppliers are not in the merge order (the four earlier parts of the family, SimultaneousArithmeticRealization, ObstructionToMixingPartIII), so the dependency check places this roadmap after RestrictionSpacesOfStationsPartVI and cannot see them. Is it intended that this design waits for theirs? I could verify their sections only in their filed texts and, for ObstructionToMixingPartIII, in its design under review.
- 3.16(c) states raft₂(O^(L ⊔ L)) = fleet(p) × fleet(p). The library file Amb/Tide/Raft.lean has `raft_earth` only; the pair statement follows from `lock_earth` at `laden₂` and `anchors`. Is the clause meant as an addition with that route?

## Verified sound

Dependency check (candidate against the merge order):

    candidate: InterpolationAtRetainedPlacesPartV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartVI (the intake inserts it when its design is accepted)
    depcheck: 153 roadmaps, 804 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII; PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartIII; PressureLawsAndTaggedPacketsPartIV; RestrictionSpacesOfStationsPartIV; RestrictionSpacesOfStationsPartV; PressureLawsAndTaggedPacketsPartV; GlobalAndLocalRegisters; RestrictionSpacesOfStations; RestrictionSpacesOfStationsPartVI; RestrictionSpacesOfStationsPartIII
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED block)

No UPWARD or CYCLE line. Elaboration: not available (this lane does not elaborate; a design has no `Suggested.lean`).

**Principles.** No route-specific shortcut, no re-planned roadmap (definitions of Fair, Launch, Hall, Delivered, Premiere are cited, not restated; 5.27 recalls Delivered and says so), no algorithm, no `set_option`, no sorry'd data, no machine path in README, plan or manifest. `plan.json`: 5 layers, 27 targets, 46 tests, `gaps` empty, no `gap:` prerequisite.

**Sources: the sample.** For each of the fifteen sampled sections I opened the library files named in its Locators line at commit 25d68c0 and compared statement and hypotheses:

| Section | Files read | Declarations matched | Result |
| --- | --- | --- | --- |
| 1.6 | Marina/Sounding, Quayside, Soundings | `Sounding`, `quayside`, `sounding` | constants 8, w + 8, X ⊓ O^I, Laws, estate, w ≥ 0 as stated |
| 2.8 | Tide/Siren, Delay, Cleat; Radio/Relay, Reception | `siren`, `valid_siren`, `siren_heard`, `siren_fee`, `delay_lo`, `delay_hi`, `Relay`, `Trial`, `Relay.sees`, `Relay.free` | both directions of (b) as stated; (e) as stated |
| 2.10 | Tide/Tonnage | `stopMass`, `taper`, `dialScan`, `dial_charge`, `weighing` | as stated |
| 2.11 | Marina/Humming; Tide/Bullhorn, Rigging | `Audible`, `clear`, `audible`, `horn_on`, `focus_halyard`, `focus_braces` | as stated |
| 3.13 | Tide/Floodgate | `lock`, `valid_siren`, `lock_legal`, `lock_le`, `lock_digit`, `lock_meter` | (c) without OffBook, as the README says |
| 3.14 | Tide/Deadweight | `Laden`, `cargo`, `weight_flood`, `lock_sea`, `weight_lock`, `lock_earth` | as stated |
| 3.15 | Tide/Mast, Anchor | `SpanIso` and its five lemmas, `sail_iso`, `anchor`, `anchors`, `aboard_fleet`, `laden`, `laden₂` | as stated |
| 3.16 | Tide/Raft, Swell | `raft`, `raft₂`, `raft_le`, `raft_sea`, `raft_earth`, `raft_dim`, `raft₂_dim`, `raft_roll` | as stated (see the second question) |
| 4.17 | Radio/Bridgehead | `Session`, `Silent`, `Access`, the preorder, `prod`, `reaches` | b ≤ d iff d accesses b, as stated |
| 4.18 | Radio/Shortwave | `specimen`, `pigment`, `filter`, `sees_silent`, `Access.truth` | as stated |
| 4.19 | Radio/Snow, SpectrumKey, Tonal, TransferColor, Waveband, SignalLamp, SignalFlag | `Same` and its laws, `wave`, `wave_tap`, `wave_mask`, `color`, `spec`, `spec_diff`, `spec_track`, `morse_exists`, `Access.blind` | first assertion of (d) without OffBook, as stated |
| 4.21 | Lighthouse/Shallows, ChannelBuoy, Graves | `Dry`, `Dry.union`, `widen`, `dry_widen`, `deep`, `deep_sonar`, `Safe`, `safe_charge`, `deep_safe` | bound 2·trim + 3·err as stated |
| 5.23 | Lighthouse/CastOff; Basin/Fair | `flotilla`, `fair`, `launch`; the 20 fields of `Fair` in order | the table of 5.23 matches field by field |
| 5.25 | Foyer/CurtainCall, Refreshment | `CurtainCall`, `piece`, `ready`, `gauges`, `axis`, `solo`, `soloEar`, `v_dim`, `chorus`, `restrict_roof`, `sync_roof`, `rooted`, `watered_mid` | as stated |
| 5.26 | Foyer/Splice, Autograph | `splice_cable`, `splice_pins`, `splice_pin`, `resonate_trace`, `spliceEar_big`, `Poster`, `poster`, `imprint`, `autograph`, `signed` | as stated |

Also read: Marina/Klaxon, Clarion, Baffle, Doppler, Anechoic, Crosstalk, DialPrice, Mayday; Foyer/Engagement, Schedule; Perform, Delivered, Premiere; RankCircuits/Rectangle/Probe/Pays, Radio, Scan, Digit, Ray. The vocabulary the design adds to the filed text (radios, scans, scanner panels, the payment rules, Checks) agrees with `Ray.radio`, `Scanner.scan`, `Scanner.Panel`, `Pays.enlarge`, `Pays.smaller`, `Pays.gratis`, `Pays.free`, `Pays.chain`, `Checks`, `Checks.implies`, `Checks.probe`, `Scanner.checks`, `pad_free`. The headline `perform` has exactly the two class arguments and the six hypotheses of 5.27(c); `Delivered` has the quantifier order ∃K0 ∀s ∃z ∃b.

Manuscript locators, by the page's own running head: OAI26TSF Definition 8.13 (p. 173), Section 8.3 (p. 184), Section 8.7 (p. 219), Theorem 15.1 (p. 399, second paragraph as described), Section 15.1.5 (p. 402), Definition 15.15 (p. 403), Section 15.2 (p. 406), Section 15.2.2 (p. 414); OAI26BSD Definition 3.42 (p. 63). All nine hold.

**Adversarial pass.**

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.6(b), first bound | ent(y) = w·taper | (w + 3)·taper − w·taper = 3·taper ≤ 8·taper | holds | none |
| 1.6(b), second bound | ent(y) = w·taper | 2(w + 3)·taper − w·taper − ent(x) = (w + 6)·taper − ent(x) ≤ (w + 8)·taper − ent(x) | holds | none |
| 1.6, X = Fl | Focus gives ent(x) ≤ (w + 2)·taper | right side ≥ scanTime·6·taper ≥ 0 | consistent | none |
| 1.6, X = O^I | charge(O^I, O^I) | 0, so fee ≤ 0 and ≥ 0 (PressureLawsAndTaggedPackets §1.8) | fee = 0 | none |
| 1.2(c) (used by 1.6) | band (1, 2), k = [−1, 1] | μ_b = 1/2, mass = 1/√2, Λ(scope) = 0.353553; interior(cone k) ∩ {p_∗ > 0} is the cone over interior(k), boundary null | equality, as the Check says | none |
| 2.8(b) | a = 0, d = 0; direction of each inequality | 0 ≤ 0 both ways; a·n·b ≤ d·μ gives delay ⟹ time(d), as `delay_lo` | holds | none |
| 2.9(b) | w = 0, p = 2, j = 3; w = 1, p = 2, j = 2 | 2 ≤ 2.079442, differences ≤ 2 < 8, and 2e^w < e^(w+2) since 2 < 7.389; 3 > 1.386294 and −2 ≡ 2 mod 4 | route step fails without the hypothesis | C02 |
| 2.10(a) | [K:ℚ] = 2, bar = 3, n = 5, E = 7, y = 1.3 | 2·(1/2)·2·3·5·1.3/(7·5) = 1.114286 = 2·bar·y/E | holds | none |
| 2.11(b) | ω = 0, k = 6 | 4 ≤ 4.158883; log(2e) = 1.693147 < 4.158883; 2e = 5.44 < 64 | holds | none |
| 3.13(b) | n = 5, p = 2, w = 0, j = 3 and j = 2 | 2.079442 ≥ 2; 1.386294 < 2 | as stated | none |
| 3.14 | X = Fl; X = O^I; the floor clause | vol(Fl, Fl) = 0 against lock = ⊥; lock = flood; rangeLog(master) + 2 ≤ n·master iff n·fold ≥ 2 | consistent | none |
| 3.14 (Summary) | the headline without OffBook | `lock_sea`, `weight_lock` need OffBook | hypothesis missing in the Summary | R01 |
| 3.15(e) | f = id; f with a nonzero kernel on X | SpanIso(X, id, X); dim image = dim X − dim ker < dim X | as stated | none |
| 3.16 | X = Fl; X = O^L; d = 0 | 0 ≈ 0; 2·bar·1·bar² = 2·bar³ ≥ 16 as bar ≥ 2 (RestrictionSpacesOfStationsPartV, fact F3); ρ_0 = id | consistent, and 2·bar³ is not ≈ 0 | none |
| 4.17 | Access(b, b, id); prod(b, d) | Relay(id, t, t); stereo(t, 0) silent iff t silent, the pin of d in its flood | preorder directed | none |
| 4.18(b) | the command 0; empty seat type | every trial sees 0; an empty sum of scans, Bonus holds | consistent | none |
| 4.19 | X = 0; X everything; loud = 1 | Same iff x = y; Same always; slacks 4 and 3 | as stated | none |
| 4.20(f) | ι empty, Q false | atTop = ⊥, hypothesis vacuous, conclusion True ⟺ False | nonemptiness needed, and stated | none |
| 4.21(d) | 𝒟 = ∅; 𝒟 = {∅} | no set is given; the family is F | ∅ ∈ 𝒟 needed, and stated | none |
| 4.21(e), (c) | ℓ = 1/2, t = 1/10, e = 1/100; non-ringing stamp | 0.51 − 0.28 = 0.23 = 2t + 3e; ell + err ≤ 2·trim + err ≤ 2·trim + 3·err | sharp; holds | none |
| 5.23 | zero colouring; germ ⊥ | field (12) puts the fleet in raft(Fl) = ⊥, field (11) gives val(dim fleet/unit) ≈ 2·bar³ ≥ 16 | both excluded | none |
| 5.25(d) | solo; big | unit = 1, one factor; res(Ej_12)·res x on both sides | consistent | C03 on the route |
| 5.26(a) | solo rack | spliceEar = id, pull(cable k) = pin(v, k) | as stated | none |
| 5.27(c) | ∀s ∃K0 variant; count of hypotheses | weaker (K0 may be chosen so that s.K0 = ★K0 fails); six hypotheses and two class arguments in `perform` | order kept | none |
| 1.6 (Summary) | the headline without Laws or an estate | `Sounding` takes `[Laws z.theater.P]` and `Estate z.desk` | hypotheses missing in the Summary | R01 |

**Supplier citations resolved** (not owed as a table for a design; what I opened). At the heads of their open pull requests: PressureLawsAndTaggedPackets §§1.1, 1.2, 1.4, 1.8, 2.1, 2.2, 2.3, 2.5; PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9(c)–(d); PressureLawsAndTaggedPacketsPartIV §§1.1(a), (f), (o), 2.2, 5.10(a)–(c), (f), 5.11(a) (the interval mass 1/√2 and e = mass·log#α are there); PressureLawsAndTaggedPacketsPartV §1.2(c); ActivationOfProjectedProductsPartII §§1.2(b)–(c), 1.3(d); RestrictionSpacesOfStationsPartIV §§1.1, 2.9(b); RestrictionSpacesOfStationsPartV §§1.1(c)–(d), 1.2, 1.5(d), 1.6(a), (b), (f), (h), (i), 3.10(b), 3.14(f), 3.16(a); RestrictionSpacesOfStationsPartVI §§1.1, 1.2(d), 1.3 with its Check, 1.4, 5.31; GlobalAndLocalRegisters §§3.10(b)–(c), (i)–(iii), 5.14(ii)–(x), 5.15(d). Each states what the citing section uses. In accepted designs on the board: the cited headings of HyperfiniteLengthCategories (2.4, 2.5, 4.9, 4.11), Part II (1.1, 1.2, 2.6, 4.10, 5.14), Part III (2.5, 2.7(b)–(c)), Part V (1.2(d)) and RestrictionSpacesOfStationsPartII (1.1, 1.2(d), 3.8, 3.9, 3.13, 3.16, 4.18, 5.19) exist with the cited content. Mathlib at the pin: `Filter.eventually_bind`, `Filter.eventually_map` (Order/Filter/Map.lean), `Filter.eventually_congr`, `Filter.eventually_const` (Order/Filter/Basic.lean), `Filter.inter_mem`, `Filter.bind` (Order/Filter/Defs.lean), `Filter.atTop_neBot` (Order/Filter/AtTopBot/Basic.lean), `IsDirectedOrder` (Order/Directed.lean), `MeasureTheory.measureReal_sdiff` (MeasureTheory/Measure/Real.lean, with `MeasurableSet s₂` and a finiteness side condition, as 4.21(e) says), `Chebyshev.tendsto_theta_div_atTop` (NumberTheory/LSeries/WeakPNT.lean).

**Duplication.** A search of main and of the open roadmap pull requests for klaxons, alarm fees, earshot, sirens, sonar, deep filter, curtain calls and the payment relation finds only the RestrictionSpacesOfStations family, which names Fair and this roadmap as its prover. PressureLawsAndTaggedPacketsPartIV says in its scope that scanners, panes and coupons are the library's and "are not stated here", so the probe calculus stated in 1.1 and 2.9 has no other owner; RestrictionSpacesOfStationsPartV §1.1 defines scanners and is cited for them. The overlap facts list no dropped id, no second copy and no conflicting pull request.

Overlap check: read RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStationsPartV, GlobalAndLocalRegisters, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStations; shared objects are cited, not owned twice: Fair, boats, stitch and Regatta (owner RestrictionSpacesOfStationsPartVI), atlases, scanners, lands and volumes (owner RestrictionSpacesOfStationsPartV), commands, mutes and meters (owner GlobalAndLocalRegisters).

**Completeness.** Every section has its hypotheses, a status, a locator and a `*Needs:*` line; every layer ends with Examples and Dependencies; 46 Checks, all recomputed above or in the table, two worded too strongly (C02). The layers are named by their mathematics and no sentence says the roadmap follows a source.

Downstream use: the performance 5.27(c) (the filed headline; consumed by RestrictionToSynchronizedIntervalsPartVIII), 12 clauses: PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7 (proved §3.8); WAPI → PressureLawsAndTaggedPackets §2.1 (proved PressureLawsAndTaggedPacketsPartIII §4.9(d)); the goal → ObstructionToMixingPartIII 6.21(d); Audience → SimultaneousArithmeticRealization 3.15(e); Hospitality → 4.16(a) there; Uniform(K0) → 4.17(a) there; Ready → HyperfiniteLengthCategoriesPartV 1.2(d); a delivery → GlobalAndLocalRegisters §5.15(d); Delivered, Premiere → InterpolationAtRetainedPlacesPartIII 3.11(e)–(f); the premiere theorem → 3.12(c) there; the hall → RestrictionSpacesOfStationsPartVI §5.31, InterpolationAtRetainedPlacesPartIV 2.11 and 5.26, and 5.23(b); Virtuosity → 5.27(a).

Downstream use: Fair of the boat 5.23(a) (the hypothesis of the headline of RestrictionSpacesOfStationsPartVI), 8 clauses: Fair and its fields → RestrictionSpacesOfStationsPartVI §1.2; boat(t, k) → InterpolationAtRetainedPlacesPartIII 5.26(a); OffBook → InterpolationAtRetainedPlacesPartII 5.28; Starry → InterpolationAtRetainedPlacesPartIII 5.24(b); provisions → InterpolationAtRetainedPlacesPartII 2.15; coloured printing → InterpolationAtRetainedPlacesPartIII 5.25(b); master, hot, hotPair → 3.15, 3.16; germ → 4.21; the twenty fields → the table of 5.23, checked against Basin/Fair.lean.

Filed text: 27 numbered sections and the 6 unnumbered paragraphs of board issue 41812 compared; departures: none. Each numbered section is carried under the minor id of its number with every clause letter, status and hypothesis; PrismAPI is added to §§23, 24(b), 26(b), 27(a)–(b) as the filed Notation prescribes; the filed pointer for scanners (a step of a route of PressureLawsAndTaggedPacketsPartIV, which does not state them) is carried as the citation of the section that defines them, RestrictionSpacesOfStationsPartV §1.1; the cross-reference from the route of §25(d) to §26(a) is replaced by its input (C03), no statement changing.

## Not verifiable

- InterpolationAtRetainedPlacesPartII, PartIII and PartIV have no README anywhere (not on main, in no open pull request, no design on the board). Their cited sections were checked against their filed texts only: Part III §§11, 12, 15–26 and the layer schemes of all three in full, the others by heading.
- The designs of InterpolationAtRetainedPlaces (Part I) and SimultaneousArithmeticRealization are not in the checkout I had (both were returned for changes); their cited sections (2.7, 3.14, 5.16, 5.17; 2.8, 2.9, 3.15, 4.16, 4.17) were checked against the layers and headings of their filed texts only.
- ObstructionToMixingPartIII 6.21(b), (d) were read in its design, which is under review and not accepted.
- Whether the library builds, and whether the closure of `perform` is free of `sorry`, was not checked: the files were read as text.
- Elaboration is not available in this lane.

Automatic checks set aside as false positives: the list of eleven citations "found nowhere" names exactly the suppliers that live on the board (designs or filed texts); they are discussed under C01 and above, and none is a wrong name.

## Source issues

- none

## For the human reviewers

- Licence: the three sources are the repository openai/math at commit 25d68c0, Apache-2.0 with the copyright placeholder unfilled, machine-written and unrefereed (packages/InterpolationAtRetainedPlacesPartV/sources.toml); the README restates its Lean definitions in prose and proposes its own declaration names.
- Order of supply: six suppliers are not in the merge order, three of them without any design (InterpolationAtRetainedPlacesPartII, PartIII, PartIV); the placement after RestrictionSpacesOfStationsPartVI is not where this roadmap can merge.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "92d886230498764cd1a63dbee1debe3071097207", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
