<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46654#issuecomment-8101593195 -->
Red team round 2 pass b (claude) of 29f40f5

Verdict: needs_changes

**Source independence:** 16 passages compared with 3 sources, none shared beyond technical terms of at most four consecutive words ("at every retained place"); largest share OAI26lib, 27 of 27 Locators lines (81 citations of its files against 10 locators of the manuscripts); contents compared with OAI26lib through the folders and files of EllipticRank/Ambient as the operator's copy holds them (42 entries, of which the README restates five folders and three files): independent. No layer is a folder of the library (each of Layers 2 to 5 draws on two or three); the order of the layers is forced by the *Needs:* lines (2.7 needs 1.1, 3.12 needs 2.7, 4.17 needs 3.12, 5.23 needs 4.22).

**Research link:** The performance (5.27) is the collection's formal form of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", Theorem 15.1, and supplies the interpolation data that the formal assemblies behind OpenAI (2026), "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ", apply; README Summary, OAI26TSF Theorem 15.1 and Perform.lean, all read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): the OpenAI collection's Lean carries the headline (Perform.lean opened), which meets published mathematics, personal mathematics, importance and fit; both manuscripts are unrefereed OpenAI Math Release preprints (running heads read). Field: number theory. No cited author is the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The status sentence says that every theorem except five clauses has a declaration in the formal library, and two more statements have none

   A reader takes the sentence at the end of *Sources and status* (Conventions, line 31) as the list of what is formally proved: "Every theorem of 1.1–5.27 is proved in the collection's Lean development in this sense, at the locators of its section, except the clauses 1.6(c), 4.20(f), 4.21(d)–(e), 5.23(c) and 5.27(d)", where "in this sense" means that the library has a declaration with a closed term at the locator. Two statements outside that list have no such declaration.

   - *1.1(b), second and third assertions* (line 77): "quay(O^I, v) is the full panel R^(I × Arch K) at every cell; charge(X, Y, v) ≥ 0, and charge(X, Y, v) = 0 when Y ≤ X". The Locators line of 1.1 (line 93) names `quay_floor`, which is the first assertion of (b), and nothing for these. In the library, Marina/Klaxon.lean defines `charge` and proves nothing about it; no file of the folders Ambient or RankCircuits/Rectangle (401 files, all searched) has a lemma on the sign or the vanishing of `charge` or on the quay of the integral land. The proof of `quayside` (Marina/Quayside.lean) does not pass through quay(O^I, v): it tunes up to the top panel directly. What the library has is the two facts on lengths (`len_nonneg`, `len_zero`) that RestrictionSpacesOfStationsPartIV §1.1 states, from which the README's own route derives (b) in one line. The filed text (its §1, board issue 41812) has no such clause: its §1 is definitions with the properties of the klaxon.
   - *5.26(a), the two-sided inverse* (line 836): "it is the inverse of splice(i) for the one voice i of the solo rack, resonate(v)∘splice(i) and splice(i)∘resonate(v) being identities". In Foyer/Splice.lean the first composite is a local step inside the proof of `resonate_trace`, not a declaration, and the second composite is stated nowhere: the word `resonate` occurs in Splice.lean (the definition and `resonate_trace`) and in Foyer/Autograph.lean (`crank`), and in no other file of the library. Both identities are true (the solo sock is a product over a one-point type), and the sentence was added in the last repair to define resonate, which is why the list written in the same repair does not cover it.

   The smallest change that makes the sentence true: add these two to the exceptions, for example "…except the clauses 1.6(c), 4.20(f), 4.21(d)–(e), 5.23(c) and 5.27(d), the last two assertions of 1.1(b) and the two identities of 5.26(a) that make resonate(v) the inverse of the solo splice, which are not declarations of the library and are derived here, each by its own route". Tested on the two instances: with them excepted, every remaining statement I compared (table below) has a declaration with the hypotheses the README gives. No statement changes.

**Summary.** One finding (P2), four small corrections and two format notes. Every finding and correction of the first round is repaired at this head, and the repaired passages agree with the formal library, which I could read in full this round (all 56 files of the five folders the README cites, the probe files, and the three top files). The finding comes from two of those repairs meeting: the new sentence that gives every theorem the status "proved in the collection's Lean development" names five exceptions, and two further statements, one of them written by the other repair, have no declaration in the library either. The mathematics was recomputed section by section against the library's statements and against the suppliers' texts; no stated result is false.

## C01 — The Check of 2.7 on primes outside P concludes that the fee is 0 from rate(0) = 0, which needs the flow laws

"If p is not a prime of P, every earshot is 0 and fee(x, p, t) = 0 for every command (rate(0) = 0)" (line 263). Section 2.7 assumes nothing on the theater's setup; Laws enters in 2.8. That the cost of the empty test is 0 is one of the flow laws (PressureLawsAndTaggedPackets §1.8, "Q(v, s, 0) = 0"), as the Check of 1.1 says in so many words ("since rate(0) = 0 under the flow laws", line 101). Without them the fee outside the primes of P is dialFee(p, v ↦ rate(0)), a constant that nothing fixes. Add "when the flow of the theater's setup satisfies the flow laws" to the first sentence. The second sentence (Bonus(x, p, t, u) for all t and u) holds without them, since t + y + u and t + y are the same test when every earshot is 0.

## C02 — Several sections state OffBook, Starry or the halyard in their hypotheses and do not list the section that defines them

The statements of 3.16, 4.18(b), 4.19(d), 4.20(b)–(e), 4.21(c), 4.22, 5.23, 5.24, 5.25 and 5.26(b) assume OffBook, which is InterpolationAtRetainedPlacesPartII §5.28; their *Needs:* lines (lines 524, 586, 615, 651, 685, 714, 770, 794, 823 and 844) do not list it, while those of 2.11, 3.13, 3.14, 3.15 and 5.27 do. Likewise 3.16(b)–(d) and 4.20(c)–(e) assume Starry (InterpolationAtRetainedPlacesPartIII §5.24(b)) without listing InterpolationAtRetainedPlacesPartIII 5.24; 3.15(a) uses the lineups and Focus(x, f, w) of 3.13 and lists 3.14 only; and 4.19(b) speaks of pigment(D, g, halyard) and of braces, which are the ★ of 3.15, without listing 3.15. Every one of these is reached through a section that is listed (3.16 needs 3.15, which needs both; 4.19 needs 4.18, which needs 3.13), so no order changes and no cycle appears (3.15 does not use Layer 4). Adding the items to the *Needs:* lines and the Dependencies sentences would let each section be read with the lines it names.

## C03 — In 4.20(c) the hypothesis Fl ≤ X stands in the first sentence only

Clause (c) (line 635) opens "For Size x, m ∈ flood(p, sail x) and Fl ≤ X: …" and continues "Under Starry, for i, j ∈ fleet(p): i ∈ raft(X) exactly when eventually color(i) ∈ X; pair(i, j) ∈ raft₂(X) exactly when …". The two equivalences of the second sentence need Fl ≤ X as well (and X a ground for raft₂): the library's `sonar_raft` and `sonar_raft₂` (Radio/DepthChart.lean) take it, and 4.22(a) and the fields (12) and (13) of RestrictionSpacesOfStationsPartVI §1.2 state it. The filed text has the same wording, so this is no departure; repeating "and Fl ≤ X" (for raft₂: "a ground X with Fl ≤ X") in the second sentence removes the doubt.

## C04 — The routes that transfer statements of Layer 2 to a run do not say where Laws for the theater's setup comes from

2.8(b), 2.8(e), 2.9(c) and 2.10(b) assume Laws for the theater's setup of the production. The routes of 3.13(b) (line 437), 3.16(d) (line 522) and 4.18(b) (line 584) use them "transferred" on a run, and 3.13(c) (line 438) names the estate of the provisions' house only. On a run Laws is the first clause of the Score that OffBook contains (InterpolationAtRetainedPlacesPartII §5.28: OffBook has ★Score(P, K0); the filed §17(a) of SimultaneousArithmeticRealization, board issue 41546: Score(P, K0) is Laws(P), Harvest(P) and Packets(P, K0/10^8)), and in 3.13(c), which has no OffBook, it comes from the Privileges that the provisions give (InterpolationAtRetainedPlacesPartII §2.15); this is what the library does (`z.score` in Tide/Floodgate.lean, Tide/Swell.lean and Radio/Shortwave.lean, and the provisions' score in `lock_meter`). One clause in each route, for example "Laws from the Score of OffBook", closes the step; C02 gives the *Needs:* items.

## N01 — The locators of 1.1(a) stand under 1.5

`scanTime_nonneg` and `taper_nonneg` (Marina/Crosstalk.lean) prove 1.1(a) and are listed on the Locators line of 1.5 (line 187) only; naming Crosstalk.lean with them on the line of 1.1 makes "at the locators of its section" exact for 1.1(a).

## N02 — "The precision at which i is an element" in the Check of 5.23

The Check "The germ is not trivial" (line 777) says "let o be the precision at which i is an element of fleet(p)" after choosing i at the top precision; "let o be the top precision" says what is meant.

## The findings of the first round at this head

| Earlier remark | State | Witness at this head |
| --- | --- | --- |
| pass a F01 and pass b F01 (P2): the filed status carried for 5.27(c) alone | repaired, with the new overclaim S01 | Conventions, line 31: "Every theorem of 1.1–5.27 is proved in the collection's Lean development in this sense, at the locators of its section, except the clauses 1.6(c), 4.20(f), 4.21(d)–(e), 5.23(c) and 5.27(d), which are not declarations of the library and are derived here". The five exceptions are right (`quayside` takes Laws, so 1.6(c) is not the library's; `sonar_iff` and `deep_sonar` are the special forms; `fair`, `launch` and `perform` take the class arguments). 3.15(e) is the library's `SpanIso.inj`, `dim_image`, `mem` and `prod`, rightly not excepted. Two statements are missing from the list: S01. |
| pass a F02 (P2): resonate, wheel, winding and music undefined | repaired | 2.11(b), line 360, defines the cast as the label whose spool along every path a is record(s(a)) (library `wind`, `cast := wind`); 2.11(c), line 362, the music as evaluation at a path (`music`); 5.26(a), line 836, resonate (the library's transfer of the one-pocket inclusion); 5.26(b), line 838, the wheel as the carousel of the run (Gallery/ColorGuard.lean `wheel`, in the terms of InterpolationAtRetainedPlacesPartIII §5.25(a)). Each agrees with the library's definition. |
| pass b F02 (P2): the sections of the roadmaps that prove the six hypotheses | repaired | Boundaries, line 923, now cites ObstructionToMixingPartIII §6.21 and its clause (e), SamplingFromExpandingNetsPartII §4.19(b), SimultaneousArithmeticRealizationPartV §5.24(c), SimultaneousArithmeticRealization §§4.16(b) and 4.17(c), ArithmeticTensorProductFormulaPartX §4.2 and SimultaneousNearMinimizers §4.21; each heading was opened at its open head and states what the sentence says ("5.24 … (c) Under WAPI and PrismAPI, every script whose theater has a house has a booking: Audience"; "4.21 Readiness of the selection oracle"; "4.19 The sampling theorem … (b) Theorem (sampling)"; "4.2 The star scene has modular prices"; 6.21 "(e) NeedsSampling means …"). GlobalAndLocalRegistersPartV has only its filed text on the board, whose §16 is headed "The mill, the plant, the yield; the delivery (headline)" with "(d) Headline. A delivery …": the citation by title and clause is exact. The consumer bullet (line 894) names EllipticRank/Production.lean (production). |
| pass a C01: the enlargement chain | repaired | Route of 1.1(d), line 88: "rate(a + y + u) ≤ rate(t + (a + y) + u) ≤ rate(t + (a + y)) + r ≤ rate(a + y) + r … t + (a + y) ≤ a + y, which holds as t ≤ a ≤ a + y". |
| pass a C02 | repaired with pass b F02 | as above |
| pass a C03: SimultaneousArithmeticRealization §2.7 in the contracts | repaired | line 993: "SimultaneousArithmeticRealization §2.7 (dials, with n ≥ 10^6)"; its filed §7 has "N, n, H, M, L, G ≥ 10^6". |
| pass a N01: §§5.28–5.34 | repaired | line 918: "5.28 and 5.32–5.34". |
| pass b C01: inked | repaired | 2.8(a), line 272: "if P is inked (InterpolationAtRetainedPlacesPartII §1.5(a))"; *Needs:* of 2.8 lists InterpolationAtRetainedPlacesPartII 1.5. The route of 3.13(a) keeps §5.28, rightly (OffBook contains ★(P is inked)). |
| pass b C02: costed sums of payments | repaired | 1.1(d), line 81: "if t pays a at r and b at s, t pays a + b at r + s; if t pays each member of a finite family u_i at r_i, t pays Σ_i u_i at Σ_i r_i" (library `Pays.add`, `Pays.sum`). |
| pass b C03: unit·res x | repaired | route of 5.25(a), line 818: "dim V(x) = unit·res x for widths x (RestrictionSpacesOfStationsPartII §3.8)", its clause (2). |
| pass b C04: a feed is bare | repaired | route of 3.12(c), line 408, and InterpolationAtRetainedPlacesPartIII 5.22 on the *Needs:* line of 3.12. |
| pass b N01: Hall | repaired | "the hall (its Ledger)" at lines 897, 918 and 924. |

No repair made a stated result false. The one new error is the incompleteness of the exception list (S01).

## The adversarial pass

`Suggested.lean` has no declaration (59 lines: a module docstring and an empty namespace), so the table of its declarations is empty; the table below has one row for each statement of the README. "Library" is the statement of the declaration opened at commit 25d68c0, compared hypothesis by hypothesis.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, witnesses | band (1, 2); sector [−1, 1]; bar = 3, n = 10^6; w = 1 | μ_b = 1 − 1/2 = 1/2; mass = ∫_(−1)^1 (1/2)(1 + x²)^(−3/2) dx = 1/√2 ≈ 0.707107; scanTime = 2·3·10^6 = 6·10^6; ⌈e⌉ = 3, log 3 ≈ 1.098612 ≥ 1 | true | none |
| 1.1(a), (b) | T empty; bar = 0; Y ≤ X; X = O^I | stopMass = 0, taper = 0; scanTime = 0 ≥ 0; len(X, Y) = 0 termwise so charge = 0; trace(O^I) = T^I, flat ⊤ = ⊤ | true; two assertions of (b) have no library declaration | S01 |
| 1.1 Check, charge of the floor | I nonempty, bar > 0, n ≥ 1; bar = 0 | k_A = ⌈bar²n/log p⌉ ≥ 1 and beat = ⌈b_i·(bar·n/4)/μ_c⌉ ≥ 1, index q_c^(#I·k_A·8·beat·[K:ℚ]) > 1, every term μ(cell)·len > 0; at bar = 0: k_A = 0, beat = 0, C(0, 0) = O, Fl = O^I, charge 0 | true (RestrictionSpacesOfStationsPartV §§1.1, 1.2 take b real, so bar = 0 is an atlas) | none |
| 1.1(c) | library `klaxon_pull`, `klaxon_shift`, `klaxon_retime`, `klaxon_additive`, `klaxon_bounded` | pull along f gives x∘f; shift by e gives depth h + e; retime by φ gives φ(h); bounded by h | true | none |
| 1.1(d) | t = 0; u = 0; r < 0; empty family; library `Pays.free`, `smaller`, `enlarge`, `add`, `sum`, `chain`, `gratis`, `attest`, `Checks.implies`, `Checks.probe` | Pays(t, 0, 0): t + y + 0 = t + y; Pays(0, u, r) at y = 0: rate(u) ≤ r with rate(0) = 0; chain rate(a + y + u) ≤ rate(t + (a + y) + u) ≤ rate(t + (a + y)) + r ≤ rate(a + y) + r uses t ≤ a once; empty sum pays the test 0 at 0 | true | none |
| 1.1(e) | library `Scanner.checks` | holds for every panel X under the flow laws; the README's "above the floor" is an extra hypothesis | true | none |
| 1.2(a)–(c) and Checks | band (1, 2), k = [−1, 1]; a_b = 0; j = interior(k) | ∫_1^2 r^(−2) dr = 1/2; Λ(scope) = (1/2)(1/√2) ≈ 0.353553; interior(cutOut A) = {a(dir x) < 0 for nonzero a}, so R_b ∩ slope⁻¹(interior k) ⊆ scope and (c) is an equality; ∫_0^b r^(−2) dr = ∞ | true | none |
| 1.3(a), (b) | m = 0; X = Y; library `pay_probe`, `tune` | m − (m − 1) = 0 − 0 = 0, cost 0 ≤ mass·μ_b·μ; len(X, X) = 0; the direction is "the scan at Y pays the scan at X" for X ≤ Y, as in `tune` | true | none |
| 1.4 | w = 1, one stop [−1, 1], I a point, K = ℚ; w < 0; library `anechoic` | ent = (1/√2)·log 3 ≈ 0.776836 ≥ 0.707107; with ⌊e⌋ = 2: 0.490129 < 0.707107; w < 0: side = 1, A a point, ent = 0 ≥ w·taper | true | none |
| 1.5(a), (b) | w = 0; library `overlap`, `compare_fee` | 2e^w ≤ e^(w+1) (2 ≤ e); box count at u = w + 1 gives (w + 3) per coordinate; log 5 ≈ 1.609438 ≤ 3 | true | none |
| 1.6 definition, (a)–(c) | X = O^I; X = Fl; w = 0; library `Sounding`, `quayside`, `sounding` | first bound: (w + 3)·taper − ent(y) ≤ 3·taper ≤ 8·taper; second: 2(w + 3)·taper − ent(y) − ent(x) ≤ (w + 6)·taper − ent(x) ≤ (w + 8)·taper − ent(x); at O^I the fee is ≤ 0 and ≥ 0; at Fl: 0 ≤ scanTime·((w + 8) − (w + 2))·taper; (c): the proof of `quayside` uses `attest`, `Scanner.checks`, `tune`, `Pays.sum` and monotonicity only, that is Probing and the flow laws | true | none |
| 2.7(a)–(c) and Checks | p outside the primes of P; K quadratic, a = 1; library `earshot_add`, `meter`, `bonus_le` | earshot = 0; dialFee = 2·(1/2)·1/Z = 1/Z; fee outside the primes is dialFee(rate(0)), 0 under the flow laws only | statement true; the Check needs the flow laws | C01 |
| 2.8(a)–(e) | a = 0, d = 0; g = id; library `siren_heard`, `siren_fee`, `delay_lo`, `delay_hi`, `Relay.refl`, `trans`, `fst`, `snd`, `heard`, `Trial`, `Relay.sees`, `Relay.free` | 0·n·b ≤ 0·μ and 0·μ ≤ 0·n·a: both bonuses of the siren against itself; delayed earshot at depth scanTime − a·n; delay = the wait of GlobalAndLocalRegisters §3.10 (shift by −a) | true | none |
| 2.9 inputs, (a)–(c) | w = 0, p = 2, j = 3; w = 1, p = 2, j = 2; library `pad_free`, `quay_crates`, `cleat`, `siren_cleat` | 2 ≤ 3·log 2 ≈ 2.079442, differences ≤ 2 < 8; 3 > 2·log 2 ≈ 1.386294, and −2 ≡ 2 mod 4 with both ≤ e in absolute value; 2e^w < e^(w+2) as 2 < e² | true | none |
| 2.10(a), (b) | K quadratic; library `stopMass`, `taper`, `dialScan`, `dial_charge`, `weighing` | taper/E = count·audience·#I·#Arch/(audience·#L·#Arch·n) = count·laneFactor/n; dialFee(scanTime·y) = 2·bar·n·y/(E·n) = 2·bar·y/E; a dial of weight 1 per embedding gives twice that for degree 2 | true | none |
| 2.11(a)–(c) | ω = 0, k = 6; s = code(u); library `clear`, `wind`, `bull`, `music`, `audible`, `horn_on`, `halyard`, `braces`, `focus_halyard`, `focus_braces` | 4 ≤ 6·log 2 ≈ 4.158883; log(2e) ≈ 1.693147 < 4.158883; spool_a(cast(code u)) = record(replay(spool_a∘u)) = spool_a∘u, so cast∘code = id | true | none |
| 3.12(a)–(d) | t = 0; library `mute_le`, `mute_add`, `mute_tap`, `flood_combine`, `Cued.combine`, `muted_meter`, `bonus` | mute(0) = flood, so (c) reads val 0 ≈ meter(0); (d): meter(t + u) ≤ meter(t) gives val dim mute(t) ≲ val dim mute(t + u), and mute(t + u) ≤ mute(t) forces equality | true | none |
| 3.13(a)–(c) | p = 2, j = 3, w = 0; j = 2; library `valid_siren`, `lock_legal`, `lock_le`, `lock_digit`, `lock_meter` | n·fare(2, 3) = 3·log 2 ≈ 2.079442 ≥ 2; 2·log 2 ≈ 1.386294 < 2; `lock_meter` omits OffBook and takes Laws from the provisions, as the README says of (c) | true | C04 for the routes |
| 3.14(a), (b) | X = Fl; X = O^I; library `cargo`, `weight_flood`, `lock_sea`, `weight_lock`, `lock_earth` | vol(Fl, Fl) = 0 and lock(Fl) = ⊥; at O^I both sides ≈ strings·vol(Fl, O^I); error terms: 16·bar·S·multiple/n ≈ 0, (rangeLog(master) + 8)/n = master − fold + 8/n ≈ master; rangeLog(master) + 2 ≤ n·master as n·fold ≥ 2 | true | none |
| 3.15(a)–(e) | f = id; f killing a nonzero pin; library `cued_sail`, `focus_sail`, `focus_masts`, `weight_sail`, `laden`, `laden₂`, `sail_iso`, `anchor`, `anchors`, `aboard_fleet`, `SpanIso.inj`, `dim_image`, `mem`, `prod` | image(X, id) = X and dim equal; a kernel with a nonzero pin is not ⊥, so has dim > 0, and dim f(X) = dim X − dim ker < dim X | true | C02 for the *Needs:* line |
| 3.16(a)–(d) | X = Fl; X = O^L; d = 0, t = 0; library `legal_raft`, `raft_le`, `raft_sea`, `raft_earth`, `raft_dim`, `raft₂_dim`, `raft_roll` | raft(Fl) = ⊥ and vol(Fl, Fl) = 0; vol(Fl, O^L) ≈ 2·bar·1·bar² = 2·bar³ (RestrictionSpacesOfStationsPartV §1.6(h)), nonzero since bar ≥ 2 at a station; ρ_0 = id and time(0)^*X = X | true | C02 |
| 4.17(a)–(c) | b = d, f = id; library `Session`, `Silent`, `silent_zero`, `silent_add`, `Access`, the Preorder and IsDirectedOrder instances, `reaches` | Relay(id, t, t) and silent ⟺ silent; b ≤ d is "d accesses b", as in the instance | true | none |
| 4.18(a), (b) | a = 0; library `filter`, `sees_silent`, `Access.truth` | the command 0 gives the whole set, so the family is nonempty; sets of a and u meet in the set of a + u | true | none |
| 4.19(a)–(e) | X the whole module; X = 0; loud = 1; library `Same` with `refl`, `symm`, `trans`, `mono`, `sub`, `hit`, `holds`, `zip`; `wave_tap`, `wave_mask`, `pigment_halyard`, `pigment_braces`, `wave_diff`, `wave_nib`, `canes`, `color`, `wave_zero`, `spec`, `spec_diff`, `spec_track`, `morse_exists`, `Access.blind` | Same(⊤) always, Same(0) is equality; slacks 5·1 − 1 = 4 and 5·1 − (1 + 1) = 3; `wave_zero` takes no OffBook, as the layer's preface says of the first assertion of (d) | true | C02 |
| 4.20(a)–(e) | m = 0; library `sonar`, `sonar_reach`, `sonar_lock`, `reading`, `sonar_sail`, `sonar_raft`, `sonar_raft₂`, `sonar_diff`, `sonar_add`, `sonar_track`, `sonar_prune`, `clears` | 0 lies in every lock and color(0) ∈ Fl ≤ X eventually; `sonar_raft` and `sonar_raft₂` take Fl ≤ X | true; the hypothesis Fl ≤ X is not repeated in the second sentence of (c) | C03 |
| 4.20(f) | ι empty; ι a two-point antichain; ι = ℕ | ι empty: atTop = ⊥, hypothesis vacuous, "eventually along ⊥.bind F" true, so True ⟺ Q fails for Q false; antichain: 𝓟{a} ⊓ 𝓟{b} = ⊥, same failure; nonempty directed: `Filter.eventually_bind`, `eventually_congr`, `eventually_const` with the instance `atTop_neBot` give Q | true | none |
| 4.21(a)–(c) | f = ∅; library `Dry`, `dry_empty`, `Dry.union`, `widen`, `le_widen`, `holds_widen`, `dry_widen`, `deep`, `deep_sonar`, `Safe`, `safe_charge`, `deep_safe` | shade of ∅ is 0; s ringing: ℓ + e − (ℓ − 2t − 2e) = 2t + 3e; s not ringing: ℓ + e ≤ 2t + e ≤ 2t + 3e | true | none |
| 4.21(d), (e) | 𝒟 = ∅; 𝒟 = {∅}; ℓ = 1/2, t = 1/10, e = 1/100 | no set given, not a filter; the family is F; μ(L) = 0.51 ≤ 0.51, 0.28 ≤ μ(L′) = 0.28, μ(L ∖ L′) = 0.23 = 0.2 + 0.03; `measureReal_sdiff` asks s₂ ⊆ s₁, s₂ measurable, μ s₁ finite | true | none |
| 4.22(a)–(d) | r = 1, e = 0; i = j = 0; library `deep_raft`, `deep_raft₂`, `beam`, `monochrome`, `duplex` | U^(0+0) = U^(0)·U^(0) gives pen(U^(0)) = 1; 0 − 0 ∈ Y; WAPI and provisions in `deep_raft` and `monochrome` only, as the statement's header says | true | none |
| 5.23(a)–(c) and Checks | germ ⊥; all colours 0; the twenty fields against RestrictionSpacesOfStationsPartVI §1.2; library `flotilla`, `fair`, `launch` | fields (5)–(7) hold at every p (`aboard_fleet`, `raft_le` take no menu hypothesis), (8)–(20) for p in the menu; along ⊥ the right side of (12) at X = Fl is true and the left false for a nonzero pin, which exists as 2·bar³ ≥ 16; zero colours would give fleet = raft(Fl) = ⊥ against 2·bar³ ≠ 0 | true | N02 |
| 5.24(a), (b) | h = t; library `stitch_colored`, `Engagement`, `engage` | stitch(plates t, t) = t (RestrictionSpacesOfStationsPartVI §1.3, Checks); the eight fields of `Engagement` are those listed | true | C02 |
| 5.25(a)–(d) | r = solo; r = big; library `restrict_roof`, `sync_roof`, `rooted`, `watered_mid`, `ready`, `gauges`, `axis`, `solo`, `soloEar`, `v_dim`, `chorus` | solo: unit = res 1 = 1, dim = res x; big: dim Π = res(Ej_12)·1·res x = unit·res x | true | C02 |
| 5.26(a), (b) | the solo rack; library `splice_cable`, `splice_pins`, `splice_pin`, `spliceEar_solo`, `resonate`, `resonate_trace`, `spliceEar_big`, `crank`, `Poster`, `poster`, `imprint`, `autograph`, `signed` | resonate∘splice = id is a step inside `resonate_trace`; splice∘resonate = id (pocket of the constant family) is true and not in the library; crank : pair wire of high → (Π_Quota wire) × wire, the type of out | true; the two-sided inverse has no declaration | S01 |
| 5.27, Delivered, (a)–(d) and Checks | s.K0 = ★(10^12) + ε; the swapped order; K0 = 10^12; library `Delivered`, `Showpiece.Premiere`, `virtuosity`, `schedule`, `perform` | ★K − ★(10^12) = ε forces K − 10^12 a nonzero real with infinitesimal image, impossible; ∀s ∃K0: choose the one of 10^12, 10^12 + 1 whose image is not s.K0, the hypothesis fails and the statement is empty; `Delivered` is ∃K0 : ℝ, 10^12 ≤ K0 ∧ ∀s, … → … → ∃z b, … | true | none |

## Supplier citations

Every item of every *Needs:* line that cites another roadmap, resolved this round against the cited text. In the third column "head" is the head of the open pull request that adds the roadmap and "design" its design on the board. In the fourth, "yes" means that I opened the clause the section uses (the note names it); "yes (h)" means that this round I read the heading and the opening statement of the cited section, which state the subject the section uses, the clause itself having been opened in the first round against the same text (the heads and designs are at the same commits as then).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | head | yes (h) | |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | head | yes (h) | |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | head | yes (h) | |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | head | yes (h) | |
| 1.1 | PressureLawsAndTaggedPackets §1.8 | head | yes | the flow laws, Q(v, s, 0) = 0 among them |
| 1.1 | PressureLawsAndTaggedPackets §2.2 | head | yes (h) | |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | head | yes (h) | |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | head | yes (h) | |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | head | yes | (a)–(c), (f) and the interval Check read |
| 1.1 | ActivationOfProjectedProductsPartII §1.2 | head | yes (h) | |
| 1.1 | RestrictionSpacesOfStationsPartIV §1.1 | head | yes (h) | |
| 1.1 | RestrictionSpacesOfStationsPartIV §2.9 | head | yes | (b) the index q^(k·d·n_K) |
| 1.1 | RestrictionSpacesOfStationsPartV §1.1 | head | yes | atlases at (K, p, n, b), b real; k_A, beat, fit 2bn |
| 1.1 | RestrictionSpacesOfStationsPartV §1.2 | head | yes | lands, crates_j, Fl = crates_(k_A); Check crates_0 = O^I |
| 1.1 | InterpolationAtRetainedPlaces 5.16 | design | yes (h) | |
| 1.1 | InterpolationAtRetainedPlacesPartII 1.2 | design | yes (h) | |
| 1.1 | SimultaneousArithmeticRealization 2.9 | filed text only | not readable | the id follows the layer of its filed section; see Not verifiable |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | head | yes (h) | |
| 1.2 | PressureLawsAndTaggedPackets §1.2 | head | yes (h) | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §5.10 | head | yes | (a)–(c), (f) and the interval Check read |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | head | yes (h) | |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | head | yes (h) | |
| 1.3 | PressureLawsAndTaggedPackets §1.8 | head | yes | the flow laws, Q(v, s, 0) = 0 among them |
| 1.3 | PressureLawsAndTaggedPackets §2.2 | head | yes (h) | |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | head | yes (h) | |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | head | yes (h) | |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | head | yes | (a)–(c), (f) and the interval Check read |
| 1.3 | RestrictionSpacesOfStationsPartIV §1.1 | head | yes (h) | |
| 1.3 | RestrictionSpacesOfStationsPartV §1.1 | head | yes | atlases at (K, p, n, b), b real; k_A, beat, fit 2bn |
| 1.3 | InterpolationAtRetainedPlaces 5.16 | design | yes (h) | |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | head | yes (h) | |
| 1.4 | PressureLawsAndTaggedPackets §2.1 | head | yes (h) | |
| 1.4 | PressureLawsAndTaggedPackets §2.2 | head | yes (h) | |
| 1.4 | PressureLawsAndTaggedPackets §2.5 | head | yes (h) | |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | head | yes (h) | |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | head | yes | estates defined under WAPI; the setup of a kit |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | head | yes | (a)–(c), (f) and the interval Check read |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.11 | head | yes | (a) read: e = mass·log#α, chamber and wall clauses |
| 1.4 | ActivationOfProjectedProductsPartII §1.2 | head | yes (h) | |
| 1.4 | InterpolationAtRetainedPlaces 2.7 | design | yes | side(x), (a) |
| 1.4 | SimultaneousArithmeticRealization 2.9 | filed text only | not readable | the id follows the layer of its filed section; see Not verifiable |
| 1.5 | PressureLawsAndTaggedPackets §2.5 | head | yes (h) | |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §1.1 | head | yes (h) | |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.1 | head | yes (h) | |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.2 | head | yes (h) | |
| 1.5 | ActivationOfProjectedProductsPartII §1.2 | head | yes (h) | |
| 1.5 | ActivationOfProjectedProductsPartII §1.3 | head | yes (h) | |
| 1.5 | InterpolationAtRetainedPlaces 2.7 | design | yes | side(x), (a) |
| 1.6 | PressureLawsAndTaggedPackets §2.1 | head | yes (h) | |
| 1.6 | PressureLawsAndTaggedPackets §2.2 | head | yes (h) | |
| 1.6 | PressureLawsAndTaggedPackets §2.3 | head | yes | Grading contains the flow laws |
| 1.6 | PressureLawsAndTaggedPackets §2.5 | head | yes (h) | |
| 1.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | head | yes | estates defined under WAPI; the setup of a kit |
| 1.6 | RestrictionSpacesOfStationsPartIV §1.1 | head | yes (h) | |
| 1.6 | RestrictionSpacesOfStationsPartV §1.1 | head | yes | atlases at (K, p, n, b), b real; k_A, beat, fit 2bn |
| 1.6 | RestrictionSpacesOfStationsPartV §1.2 | head | yes | lands, crates_j, Fl = crates_(k_A); Check crates_0 = O^I |
| 1.6 | InterpolationAtRetainedPlaces 5.16 | design | yes (h) | |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | head | yes (h) | |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | head | yes (h) | |
| 2.7 | GlobalAndLocalRegisters §2.6 | head | yes (h) | |
| 2.7 | GlobalAndLocalRegisters §3.9 | head | yes (h) | |
| 2.7 | GlobalAndLocalRegisters §3.10 | head | yes | namings, wait(t, d) = shift by −d, validity (i) |
| 2.7 | SimultaneousArithmeticRealization 2.9 | filed text only | not readable | the id follows the layer of its filed section; see Not verifiable |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.3 | design | yes (h) | |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.20 | design | yes (h) | |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.22 | design | yes (h) | |
| 2.8 | PressureLawsAndTaggedPackets §1.5 | head | yes (h) | |
| 2.8 | PressureLawsAndTaggedPackets §1.6 | head | yes (h) | |
| 2.8 | PressureLawsAndTaggedPackets §2.2 | head | yes (h) | |
| 2.8 | PressureLawsAndTaggedPackets §2.5 | head | yes (h) | |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | head | yes (h) | |
| 2.8 | GlobalAndLocalRegisters §3.10 | head | yes | namings, wait(t, d) = shift by −d, validity (i) |
| 2.8 | RestrictionSpacesOfStationsPartV §1.1 | head | yes | atlases at (K, p, n, b), b real; k_A, beat, fit 2bn |
| 2.8 | RestrictionSpacesOfStationsPartV §1.2 | head | yes | lands, crates_j, Fl = crates_(k_A); Check crates_0 = O^I |
| 2.8 | RestrictionSpacesOfStationsPartV §1.5 | head | yes (h) | |
| 2.8 | RestrictionSpacesOfStationsPartV §2.7 | head | yes (h) | |
| 2.8 | InterpolationAtRetainedPlaces 5.16 | design | yes (h) | |
| 2.8 | InterpolationAtRetainedPlacesPartII 1.5 | design | yes | (a) inked |
| 2.8 | InterpolationAtRetainedPlacesPartIII 5.20 | design | yes (h) | |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | head | yes (h) | |
| 2.9 | PressureLawsAndTaggedPackets §1.8 | head | yes | the flow laws, Q(v, s, 0) = 0 among them |
| 2.9 | PressureLawsAndTaggedPackets §2.2 | head | yes (h) | |
| 2.9 | PressureLawsAndTaggedPackets §2.5 | head | yes (h) | |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | head | yes (h) | |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | head | yes | (b) the index q^(k·d·n_K) |
| 2.9 | RestrictionSpacesOfStationsPartV §1.1 | head | yes | atlases at (K, p, n, b), b real; k_A, beat, fit 2bn |
| 2.9 | RestrictionSpacesOfStationsPartV §1.2 | head | yes | lands, crates_j, Fl = crates_(k_A); Check crates_0 = O^I |
| 2.9 | InterpolationAtRetainedPlaces 2.7 | design | yes | side(x), (a) |
| 2.9 | InterpolationAtRetainedPlaces 5.16 | design | yes (h) | |
| 2.10 | PressureLawsAndTaggedPackets §2.1 | head | yes (h) | |
| 2.10 | PressureLawsAndTaggedPackets §2.5 | head | yes (h) | |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | head | yes | estates defined under WAPI; the setup of a kit |
| 2.10 | SimultaneousArithmeticRealization 2.9 | filed text only | not readable | the id follows the layer of its filed section; see Not verifiable |
| 2.10 | InterpolationAtRetainedPlacesPartIII 4.16 | design | yes (h) | |
| 2.10 | InterpolationAtRetainedPlacesPartIII 5.20 | design | yes (h) | |
| 2.10 | InterpolationAtRetainedPlacesPartIII 5.22 | design | yes (h) | |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | head | yes (h) | |
| 2.11 | GlobalAndLocalRegisters §3.10 | head | yes | namings, wait(t, d) = shift by −d, validity (i) |
| 2.11 | GlobalAndLocalRegisters §5.13 | head | yes (h) | |
| 2.11 | InterpolationAtRetainedPlacesPartII 3.17 | design | yes (h) | |
| 2.11 | InterpolationAtRetainedPlacesPartII 5.28 | design | yes | OffBook; Score among its clauses; n·fold bound |
| 2.11 | InterpolationAtRetainedPlacesPartIII 4.16 | design | yes (h) | |
| 2.11 | InterpolationAtRetainedPlacesPartIII 4.18 | design | yes (h) | |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.20 | design | yes (h) | |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.21 | design | yes (h) | |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.22 | design | yes (h) | |
| 2.11 | InterpolationAtRetainedPlacesPartIV 1.3 | design (board main) | yes (h) | |
| 3.12 | GlobalAndLocalRegisters §3.10 | head | yes | namings, wait(t, d) = shift by −d, validity (i) |
| 3.12 | GlobalAndLocalRegisters §5.13 | head | yes (h) | |
| 3.12 | GlobalAndLocalRegisters §5.14 | head | yes (h) | |
| 3.12 | RestrictionSpacesOfStations §5.18 | head | yes | (a) dim red_p(U) = active(p)·dim U |
| 3.12 | HyperfiniteLengthCategories 2.5 | design | yes (h) | |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | design | yes | (a) R_G, val |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.7 | design | yes | (b), (c) read |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.21 | design | yes (h) | |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.22 | design | yes (h) | |
| 3.13 | PressureLawsAndTaggedPackets §2.1 | head | yes (h) | |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | head | yes (h) | |
| 3.13 | GlobalAndLocalRegisters §5.14 | head | yes (h) | |
| 3.13 | RestrictionSpacesOfStationsPartV §1.1 | head | yes | atlases at (K, p, n, b), b real; k_A, beat, fit 2bn |
| 3.13 | RestrictionSpacesOfStationsPartV §1.2 | head | yes | lands, crates_j, Fl = crates_(k_A); Check crates_0 = O^I |
| 3.13 | RestrictionSpacesOfStationsPartV §1.6 | head | yes | (a), (b), (f), (h), (i) read |
| 3.13 | RestrictionSpacesOfStationsPartII §1.2 | head | yes (h) | |
| 3.13 | HyperfiniteLengthCategories 2.5 | design | yes (h) | |
| 3.13 | HyperfiniteLengthCategories 4.9 | design | yes (h) | |
| 3.13 | HyperfiniteLengthCategories 4.10 | design | yes (h) | |
| 3.13 | InterpolationAtRetainedPlacesPartII 2.15 | design | yes | Provisions, under WAPI |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.28 | design | yes | OffBook; Score among its clauses; n·fold bound |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | head | yes (h) | |
| 3.14 | RestrictionSpacesOfStations §5.18 | head | yes | (a) dim red_p(U) = active(p)·dim U |
| 3.14 | RestrictionSpacesOfStationsPartV §1.2 | head | yes | lands, crates_j, Fl = crates_(k_A); Check crates_0 = O^I |
| 3.14 | RestrictionSpacesOfStationsPartV §1.6 | head | yes | (a), (b), (f), (h), (i) read |
| 3.14 | RestrictionSpacesOfStationsPartII §1.2 | head | yes (h) | |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | design | yes | the four relations |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | design | yes | (a) R_G, val |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | design | yes | (b), (c) read |
| 3.14 | InterpolationAtRetainedPlacesPartII 2.15 | design | yes | Provisions, under WAPI |
| 3.14 | InterpolationAtRetainedPlacesPartII 5.28 | design | yes | OffBook; Score among its clauses; n·fold bound |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.22 | design | yes (h) | |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | head | yes (h) | |
| 3.15 | RestrictionSpacesOfStations §5.17 | head | yes (h) | |
| 3.15 | RestrictionSpacesOfStations §5.18 | head | yes | (a) dim red_p(U) = active(p)·dim U |
| 3.15 | RestrictionSpacesOfStationsPartV §1.6 | head | yes | (a), (b), (f), (h), (i) read |
| 3.15 | RestrictionSpacesOfStationsPartV §2.9 | head | yes (h) | |
| 3.15 | HyperfiniteLengthCategories 4.9 | design | yes (h) | |
| 3.15 | HyperfiniteLengthCategories 4.11 | design | yes (h) | |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.4 | design | yes (h) | |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.7 | design | yes | (b), (c) read |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.28 | design | yes | OffBook; Score among its clauses; n·fold bound |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.33 | design | yes (h) | |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.34 | design | yes (h) | |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.21 | design | yes (h) | |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.23 | design | yes (h) | |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.24 | design | yes (h) | |
| 3.16 | PressureLawsAndTaggedPackets §2.1 | head | yes (h) | |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | head | yes (h) | |
| 3.16 | GlobalAndLocalRegisters §5.14 | head | yes (h) | |
| 3.16 | RestrictionSpacesOfStations §2.8 | head | yes (h) | |
| 3.16 | RestrictionSpacesOfStationsPartV §1.5 | head | yes (h) | |
| 3.16 | RestrictionSpacesOfStationsPartV §2.7 | head | yes (h) | |
| 3.16 | RestrictionSpacesOfStationsPartV §2.9 | head | yes (h) | |
| 3.16 | HyperfiniteLengthCategories 4.9 | design | yes (h) | |
| 3.16 | HyperfiniteLengthCategories 4.11 | design | yes (h) | |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | design | yes | (a) R_G, val |
| 3.16 | HyperfiniteLengthCategoriesPartIII 1.2 | design | yes (h) | |
| 3.16 | HyperfiniteLengthCategoriesPartIII 2.4 | design | yes (h) | |
| 3.16 | InterpolationAtRetainedPlacesPartII 2.15 | design | yes | Provisions, under WAPI |
| 4.17 | GlobalAndLocalRegisters §3.9 | head | yes (h) | |
| 4.17 | GlobalAndLocalRegisters §3.10 | head | yes | namings, wait(t, d) = shift by −d, validity (i) |
| 4.17 | GlobalAndLocalRegisters §5.14 | head | yes (h) | |
| 4.17 | HyperfiniteLengthCategories 2.5 | design | yes (h) | |
| 4.17 | HyperfiniteLengthCategoriesPartIII 2.5 | design | yes | pins and their calculus |
| 4.18 | HyperfiniteLengthCategories 2.5 | design | yes (h) | |
| 4.19 | GlobalAndLocalRegisters §5.14 | head | yes (h) | |
| 4.19 | RestrictionSpacesOfStationsPartV §1.2 | head | yes | lands, crates_j, Fl = crates_(k_A); Check crates_0 = O^I |
| 4.19 | RestrictionSpacesOfStationsPartV §2.7 | head | yes (h) | |
| 4.19 | RestrictionSpacesOfStationsPartV §2.8 | head | yes (h) | |
| 4.19 | RestrictionSpacesOfStationsPartV §2.9 | head | yes (h) | |
| 4.19 | RestrictionSpacesOfStationsPartII §1.2 | head | yes (h) | |
| 4.19 | HyperfiniteLengthCategories 2.5 | design | yes (h) | |
| 4.19 | InterpolationAtRetainedPlaces 5.16 | design | yes (h) | |
| 4.19 | InterpolationAtRetainedPlacesPartIV 3.13 | design (board main) | yes (h) | |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.15 | design (board main) | yes (h) | |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.16 | design (board main) | yes (h) | |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | head | yes (h) | |
| 4.20 | GlobalAndLocalRegisters §5.14 | head | yes (h) | |
| 4.20 | RestrictionSpacesOfStationsPartVI §1.1 | head | yes | pixels, buoyant data, boats; the germ ⊥ allowed |
| 4.20 | RestrictionSpacesOfStationsPartV §1.2 | head | yes | lands, crates_j, Fl = crates_(k_A); Check crates_0 = O^I |
| 4.20 | RestrictionSpacesOfStationsPartV §2.9 | head | yes (h) | |
| 4.20 | RestrictionSpacesOfStationsPartII §1.2 | head | yes (h) | |
| 4.20 | InterpolationAtRetainedPlacesPartII 5.33 | design | yes (h) | |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.16 | design (board main) | yes (h) | |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.17 | design (board main) | yes (h) | |
| 4.21 | RestrictionSpacesOfStations §1.6 | head | yes (h) | |
| 4.21 | RestrictionSpacesOfStationsPartV §1.3 | head | yes (h) | |
| 4.21 | RestrictionSpacesOfStationsPartV §1.4 | head | yes (h) | |
| 4.21 | RestrictionSpacesOfStationsPartV §1.6 | head | yes | (a), (b), (f), (h), (i) read |
| 4.21 | RestrictionSpacesOfStationsPartV §3.10 | head | yes (h) | |
| 4.21 | HyperfiniteLengthCategories 2.5 | design | yes (h) | |
| 4.21 | HyperfiniteLengthCategoriesPartII 1.1 | design | yes | the four relations |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.10 | design | yes (h) | |
| 4.21 | InterpolationAtRetainedPlacesPartIII 4.15 | design | yes (h) | |
| 4.22 | PressureLawsAndTaggedPackets §2.1 | head | yes (h) | |
| 4.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | head | yes (h) | |
| 4.22 | RestrictionSpacesOfStationsPartV §1.2 | head | yes | lands, crates_j, Fl = crates_(k_A); Check crates_0 = O^I |
| 4.22 | RestrictionSpacesOfStationsPartV §2.7 | head | yes (h) | |
| 4.22 | RestrictionSpacesOfStationsPartV §2.8 | head | yes (h) | |
| 4.22 | RestrictionSpacesOfStationsPartV §3.10 | head | yes (h) | |
| 4.22 | RestrictionSpacesOfStationsPartV §3.14 | head | yes (h) | |
| 4.22 | RestrictionSpacesOfStationsPartV §3.16 | head | yes (h) | |
| 4.22 | RestrictionSpacesOfStationsPartII §1.1 | head | yes (h) | |
| 4.22 | RestrictionSpacesOfStationsPartII §1.2 | head | yes (h) | |
| 4.22 | RestrictionSpacesOfStationsPartII §3.13 | head | yes (h) | |
| 4.22 | RestrictionSpacesOfStationsPartII §5.19 | head | yes | (a) plus slots, PlusPage |
| 4.22 | HyperfiniteLengthCategoriesPartII 2.6 | design | yes | (a) R_G, val |
| 4.22 | HyperfiniteLengthCategoriesPartIII 2.7 | design | yes | (b), (c) read |
| 4.22 | InterpolationAtRetainedPlaces 3.14 | design | yes (h) | |
| 4.22 | InterpolationAtRetainedPlaces 5.17 | design | yes (h) | |
| 4.22 | InterpolationAtRetainedPlacesPartII 2.15 | design | yes | Provisions, under WAPI |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.23 | design | yes (h) | |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.24 | design | yes (h) | |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.25 | design | yes | (a) the carousel, (b) Colored, (c) Guard |
| 4.22 | InterpolationAtRetainedPlacesPartIV 4.17 | design (board main) | yes (h) | |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | head | yes (h) | |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | head | yes (h) | |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.8 | head | yes | PrismAPI holds |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §4.9 | head | yes (h) | |
| 5.23 | RestrictionSpacesOfStationsPartVI §1.1 | head | yes | pixels, buoyant data, boats; the germ ⊥ allowed |
| 5.23 | RestrictionSpacesOfStationsPartVI §1.2 | head | yes | fields (1)–(20) and clause (d) read |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.6 | design | yes | (a) the order tested at ⊤, ⊥ |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.7 | design | yes | (b), (c) read |
| 5.23 | InterpolationAtRetainedPlacesPartII 2.15 | design | yes | Provisions, under WAPI |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.24 | design | yes (h) | |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.25 | design | yes | (a) the carousel, (b) Colored, (c) Guard |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.26 | design | yes | (a) boat, (b) Launch, (c) Ledger |
| 5.23 | InterpolationAtRetainedPlacesPartIV 2.6 | design (board main) | yes (h) | |
| 5.23 | InterpolationAtRetainedPlacesPartIV 5.26 | design (board main) | yes | Guard(z) holds |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | head | yes (h) | |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | head | yes (h) | |
| 5.24 | RestrictionSpacesOfStationsPartVI §1.3 | head | yes | stitch, hoist, (b); the identity Check |
| 5.24 | RestrictionSpacesOfStationsPartVI §1.4 | head | yes | Regatta |
| 5.24 | RestrictionSpacesOfStationsPartII §3.16 | head | yes (h) | |
| 5.24 | RestrictionSpacesOfStationsPartII §4.18 | head | yes (h) | |
| 5.24 | RestrictionSpacesOfStationsPartII §5.19 | head | yes | (a) plus slots, PlusPage |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.1 | design | yes (h) | |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.9 | design | yes (h) | |
| 5.24 | InterpolationAtRetainedPlacesPartII 2.15 | design | yes | Provisions, under WAPI |
| 5.24 | InterpolationAtRetainedPlacesPartII 5.32 | design | yes (h) | |
| 5.24 | InterpolationAtRetainedPlacesPartIII 3.11 | design | yes (h) | |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.24 | design | yes (h) | |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.25 | design | yes | (a) the carousel, (b) Colored, (c) Guard |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.26 | design | yes | (a) boat, (b) Launch, (c) Ledger |
| 5.25 | GlobalAndLocalRegisters §5.13 | head | yes (h) | |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | head | yes (h) | |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.10 | head | yes (h) | |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.12 | head | yes (h) | |
| 5.25 | RestrictionSpacesOfStationsPartII §3.8 | head | yes | clause (2): dim V(x) = unit·res x |
| 5.25 | RestrictionSpacesOfStationsPartII §5.19 | head | yes | (a) plus slots, PlusPage |
| 5.25 | HyperfiniteLengthCategoriesPartII 5.14 | design | yes (h) | |
| 5.25 | HyperfiniteLengthCategoriesPartIII 2.7 | design | yes | (b), (c) read |
| 5.25 | InterpolationAtRetainedPlacesPartIII 2.10 | design | yes (h) | |
| 5.25 | InterpolationAtRetainedPlacesPartIII 3.11 | design | yes (h) | |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.21 | design | yes (h) | |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.24 | design | yes (h) | |
| 5.26 | GlobalAndLocalRegisters §5.13 | head | yes (h) | |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | head | yes (h) | |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | head | yes (h) | |
| 5.26 | HyperfiniteLengthCategories 2.5 | design | yes (h) | |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.33 | design | yes (h) | |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.34 | design | yes (h) | |
| 5.26 | InterpolationAtRetainedPlacesPartIII 3.11 | design | yes (h) | |
| 5.26 | InterpolationAtRetainedPlacesPartIII 4.19 | design | yes (h) | |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.20 | design | yes (h) | |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.21 | design | yes (h) | |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.24 | design | yes (h) | |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.25 | design | yes | (a) the carousel, (b) Colored, (c) Guard |
| 5.27 | PressureLawsAndTaggedPackets §2.1 | head | yes (h) | |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §3.7 | head | yes (h) | |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §3.8 | head | yes | PrismAPI holds |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §4.9 | head | yes (h) | |
| 5.27 | GlobalAndLocalRegisters §5.15 | head | yes (h) | |
| 5.27 | RestrictionSpacesOfStationsPartVI §1.4 | head | yes | Regatta |
| 5.27 | RestrictionSpacesOfStationsPartVI §5.31 | head | yes | (a) Regatta holds |
| 5.27 | ObstructionToMixingPartIII 6.21 | head | yes | (b) veto, (d) goal, (e) NeedsSampling |
| 5.27 | SimultaneousArithmeticRealization 3.15 | filed text only | not readable | the id follows the layer of its filed section; see Not verifiable |
| 5.27 | SimultaneousArithmeticRealization 4.16 | filed text only | not readable | the id follows the layer of its filed section; see Not verifiable |
| 5.27 | SimultaneousArithmeticRealization 4.17 | filed text only | not readable | the id follows the layer of its filed section; see Not verifiable |
| 5.27 | HyperfiniteLengthCategories 2.5 | design | yes (h) | |
| 5.27 | HyperfiniteLengthCategoriesPartV 1.2 | design | yes (h) | |
| 5.27 | InterpolationAtRetainedPlacesPartII 1.1 | design | yes (h) | |
| 5.27 | InterpolationAtRetainedPlacesPartII 2.15 | design | yes | Provisions, under WAPI |
| 5.27 | InterpolationAtRetainedPlacesPartII 3.18 | design | yes (h) | |
| 5.27 | InterpolationAtRetainedPlacesPartII 3.19 | design | yes (h) | |
| 5.27 | InterpolationAtRetainedPlacesPartII 5.28 | design | yes | OffBook; Score among its clauses; n·fold bound |
| 5.27 | InterpolationAtRetainedPlacesPartII 5.32 | design | yes (h) | |
| 5.27 | InterpolationAtRetainedPlacesPartIII 3.11 | design | yes (h) | |
| 5.27 | InterpolationAtRetainedPlacesPartIII 3.12 | design | yes | (b) Virtuosity, (c) the premiere |
| 5.27 | InterpolationAtRetainedPlacesPartIII 5.26 | design | yes | (a) boat, (b) Launch, (c) Ledger |
| 5.27 | InterpolationAtRetainedPlacesPartIV 2.11 | design (board main) | yes | (b) Span(z) |
| 5.27 | InterpolationAtRetainedPlacesPartIV 5.26 | design (board main) | yes | Guard(z) holds |

## Dependency and section checks

The dependency check, run at this head:

```
depcheck: 161 roadmaps, 860 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each [twelve roadmaps and their heads listed; line shortened here]
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No Lean was elaborated in this pass (`Suggested.lean` declares nothing and is unchanged since the first round, so there is no signature to compare with a README statement).

## Questions for the author

- none

## Verified sound

- Read whole: the README (1003 lines), `Suggested.lean` (59 lines, no declaration), the filed text (board issue 41812), the three reports of the first round.
- Earlier remarks: 3 findings, 7 small corrections and 2 format notes of the first round, each checked at this head (table above): all repaired; one new error, S01.
- Targets: 27 sections with all their clauses, and the Conventions; 34 rows of computed instances above. Checks tested: 48 (the 47 bullets under the **Checks.** labels and the witnesses of the Conventions); none false; one states a conclusion that needs a hypothesis its section does not have (C01); none vacuous against the wrong object it names.
- The formal library at commit 25d68c0: all 56 files of the folders Marina (12), Tide (12), Radio (15), Lighthouse (11) and Foyer (6), with Perform.lean, Delivered.lean, Premiere.lean, Gallery/ColorGuard.lean and RankCircuits/Rectangle/Probe/{Pays, Radio, Scan, Ray, Digit}.lean, read for their statements; each of the 56 files is named on a Locators line. For every statement of 1.1–5.27 the declaration was compared with the README for class arguments (PrismAPI, WAPI, OffBook, Starry), hypotheses (Laws, provisions, p in the menu, Fl ≤ X, hyperfinite I, Size, validity) and the direction of every payment and inclusion. They agree, with the two absences of S01 and the scope of one hypothesis in C03.
- Headlines and `Suggested.lean`: the four headlines of the Summary (the sounding 1.6(b), the weight of a lock 3.14, the fair boat 5.23, the performance 5.27(c)–(d)) need sceneries, runs, boats and Delivered, none of which is in the pinned Mathlib or Tau Ceti (the pinned Tau Ceti is not used at all); the module docstring names each with what it lacks and states nothing in its place. 4.20(f) and 4.21(d)–(e) are statable against Mathlib and are a few lines from the declarations the README names; leaving them out is right. No padding, no `set_option`, no sorry'd data.
- Mathlib at the pin: the 12 library names the README cites (the `Filter` lemmas of Order/Filter/Defs.lean and Order/Filter/Map.lean, `Filter.eventually_const` on a proper filter, `Filter.atTop_neBot`, `IsDirectedOrder`, `MeasureTheory.measureReal_sdiff`, `Chebyshev.tendsto_theta_div_atTop`), all present with the hypotheses the README states. The module `Mathlib.Order.Filter.AtTopBot.Defs` exists.
- Sibling citations: 300 items of *Needs:* lines over 22 roadmaps (table above), every id a heading of the cited text; 96 opened at the clause used, 197 at the heading and opening statement, 7 of SimultaneousArithmeticRealization not readable as a section (below). The citations of the Boundaries (7 roadmaps) and of the consumers (RestrictionToSynchronizedIntervalsPartVIII and RestrictionToSynchronizedIntervalsPartII, in their filed texts) were opened. No citation in the form that the tools misread: on the *Needs:* lines and in the Dependencies paragraphs every list of sections of another roadmap carries the sign, and every unsigned id stands directly after its roadmap's name.
- Source locators: the 9 of OAI26TSF (Definition 8.13 p. 173, Section 8.3 p. 184, Section 8.7 p. 219, Theorem 15.1 p. 399 with its second paragraph, Section 15.1.5 p. 402, Definition 15.15 p. 403, Section 15.2 p. 406, Section 15.2.2 p. 414) and the 1 of OAI26BSD (Definition 3.42 p. 63), each found at the page whose running head prints that number (OAI26TSF lines 8540, 9139, 10953, 19906, 20056, 20141, 20276, 20674; OAI26BSD line 3067), each supporting what the README says of it.
- Ownership: the objects owned here (the payment relation, radios, scans and scanner panels, klaxons and alarm fees, Baffled, SpanIso, the sonar) were searched by name in the roadmaps on main and at the heads of the open pull requests: no other owner. Scanners, rays and hearing are cited to their owners (RestrictionSpacesOfStationsPartV §1.1, InterpolationAtRetainedPlaces §5.16). `additions.json` is empty and the README leaves no gap and no "must provide" line.
- Policy: the pull request changes only this package's folder; no pull-request number, process word, machine path, `lemma`, or line-of-extraction locator in the README or the Lean file; every section has a Locators line and a *Needs:* line.

Filed text: 34 sections compared (the 27 numbered sections and the 7 unnumbered paragraphs); departures: none. The clauses the README adds (1.1 statement (a)–(b), 1.6(c), 4.20(f), 4.21(d)–(e), 5.23(c), 5.27(d), the costed sums of 1.1(d), the definitions of the winding, the music, resonate and the wheel) are additions; S01 is about the status given to two of them, not about a filed statement. The filed mention of the qualitative prime number theorem is carried as the citation of Mathlib's `Chebyshev.tendsto_theta_div_atTop`, which PressureLawsAndTaggedPackets names in the same way. The route of 5.25(a) is carried as corrected in the first round (unit·res x).

Source independence: 16 passages compared with 3 sources, none shared beyond technical terms of at most four consecutive words ("at every retained place"); largest share OAI26lib, 27 of 27 Locators lines (81 citations of its files against 10 locators of the manuscripts); contents compared with OAI26lib through the folders and files of EllipticRank/Ambient as the operator's copy holds them (42 entries, of which the README restates five folders and three files): independent. No layer is a folder of the library (each of Layers 2 to 5 draws on two or three); the order of the layers is forced by the *Needs:* lines (2.7 needs 1.1, 3.12 needs 2.7, 4.17 needs 3.12, 5.23 needs 4.22).
Research link: The performance (5.27) is the collection's formal form of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", Theorem 15.1, and supplies the interpolation data that the formal assemblies behind OpenAI (2026), "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ", apply; README Summary, OAI26TSF Theorem 15.1 and Perform.lean, all read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): the OpenAI collection's Lean carries the headline (Perform.lean opened), which meets published mathematics, personal mathematics, importance and fit; both manuscripts are unrefereed OpenAI Math Release preprints (running heads read). Field: number theory. No cited author is the pull request's author.

## Not verifiable

- SimultaneousArithmeticRealization §§2.7, 2.8, 2.9, 3.15, 4.16 and 4.17: that roadmap has no design or package text on the board, only its filed text (board issue 41546). The statements used are in it (its §7: n ≥ 10^6; its §9: Z(r) = n·E(r); its §15(e): Audience; its §16(a): Hospitality; its §17(a) and (c): Score, Uniform(K0)), and its filed layers (§§7–11, 12–15, 16–17 in Layers 2, 3 and 4) give the ids cited; the ids themselves cannot be confirmed until it has a text.
- InterpolationAtRetainedPlacesPartIV: read in its design on the board's main branch; its package is not in this checkout, so the eleven cited ids were checked against the design.
- The seven board designs (InterpolationAtRetainedPlaces and its Parts II and III, HyperfiniteLengthCategories and its Parts II, III and V): their section ids can still move when their packages are written.
- The steps marked T2: the library's proofs were read for their statements and, for `quayside`, `roll_lock`, `lock_digit`, `lock_meter` and `resonate_trace`, for their steps; the comparisons of scales that the library closes by its tactics were not reproduced, and the library was not built.

## Source issues

- none

## For the human reviewers

- Licence: the three sources are machine-written and unrefereed, in a repository under Apache-2.0 whose copyright line is not filled in (the manifest's version notes); the README restates the library's definitions in its own words and `Suggested.lean` declares nothing.
- Suppliers: SimultaneousArithmeticRealization is cited on five *Needs:* lines (1.1, 1.4, 2.7, 2.10, 5.27) and is neither in the merge order nor a text on the board; the dependency check reports no problem.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "29f40f566f6217790f6003fc8a21b56e3639be4a", "job": "RT-InterpolationAtRetainedPlacesPartV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
