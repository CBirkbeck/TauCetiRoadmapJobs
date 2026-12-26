<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46654#issuecomment-8101446360 -->
Red team round 2 pass a (claude) of 29f40f5

Verdict: needs_changes

**Source independence:** 18 passages compared with 3 sources (14 docstrings and definitions of the library files opened, among them those of Pays, Focus, Sounding, wind, bull, halyard, Lineup, lock, Laden, sonar, deep, Cued, muted_meter and perform, and 4 manuscript passages at Theorem 15.1, Definitions 8.13 and 15.15 and Definition 3.42), none shared beyond two or three words of a technical term; largest share OAI26lib, on all 27 Locators lines (the manuscripts on 5 of them); contents compared with OAI26lib through its five folders: independent. Layer 2 draws on Marina, Tide and Radio, Layer 3 on Marina and Tide, Layer 4 on Radio and Lighthouse, Layer 5 on Lighthouse and Foyer, and the order of the layers is that of the *Needs:* lines (2.7 needs 1.1, 3.12 needs 2.7, 4.17 needs 3.12, 5.23 needs 4.22).

**Research link:** The performance is the formal counterpart of Theorem 15.1 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", and supplies the interpolation data used in OpenAI (2026), "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ"; README Summary and OAI26TSF Theorem 15.1, OAI26BSD Definition 3.42.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the tests of published mathematics, personal mathematics and importance and fit: the headline is `perform` of the OpenAI collection (Perform.lean, read), unrefereed preprints of 2026. Field: number theory, mathematics. No cited author matches the pull request's author. Lowest rung far above Mathlib: only its filters are used.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The status sentence says that every theorem outside five listed clauses is a declaration of the library, and four further stated clauses are not

   A reader takes from the Conventions (*Sources and status*, line 31) that each stated clause other than 1.6(c), 4.20(f), 4.21(d)–(e), 5.23(c) and 5.27(d) has a declaration with a closed term at the locators of its section, and an implementer will look for it there. For four clauses there is none. In 1.1(b) (line 77): "quay(O^I, v) is the full panel R^(I × Arch K) at every cell", "charge(X, Y, v) ≥ 0" and "charge(X, Y, v) = 0 when Y ≤ X". In 3.16(c) (line 514): "raft₂(O^(L ⊔ L)) = fleet(p) × fleet(p)".

   How I know. OAI26lib, Marina/Klaxon.lean, declares `Port`, `scanTime`, `Tape`, `quay`, `charge`, `horn`, `quay_floor`, `klaxon`, `klaxon_eq`, `klaxon_pull`, `klaxon_shift`, `klaxon_additive`, `klaxon_bounded` and `alarmFee`, and nothing else; in the 1,698 files of the library's EllipticRank tree and of RankCircuits/Rectangle/Probe at the commit named, the charge of a scenery occurs only in the statements of `quayside`, of `Sounding` and of `dial_charge` (Tide/Tonnage.lean), and the only lemmas on quay are `quay_floor`, `quay_crates` and `quay_time`. The proof of `quayside` computes the colength of the quay inline (`colength_flat`, `rix_trace`) and states no lemma on the full panel. Tide/Raft.lean declares `raft_le`, `raft₂_le`, `raft_sea`, `raft_earth`, `raft_dim` and `raft₂_dim`: the integral land is treated for raft only, and the class Fair (Basin/Fair.lean) has the field `hot_earth` and no counterpart for the pair. All four clauses are true by the routes the README gives (lengths are ≥ 0 and vanish on Y ≤ X; the trace of O^I is T^I; 3.14(b) for Laden(masts, braces) with the span isomorphism of 3.15(c)), so only the status is wrong.

   Smallest repair: add "the three assertions of 1.1(b) after the first" and "the assertion on raft₂(O^(L ⊔ L)) in 3.16(c)" to the list of exceptions in that sentence (they are derived here, as their T1 routes say). Tested on the four instances: with them excepted, every remaining clause I looked for has its declaration (the list is under Verified sound).

**Summary.** One finding (P2), two small corrections and one format note. Every finding of the first round is repaired at this head, and the definitions the repair wrote for the winding, the music, the halyard, resonate and the crank agree with the library files they describe. The one finding is in the sentence the repair added on the status of the theorems: its list of clauses that are not library declarations is incomplete, so the sentence gives a formal-proof status to four clauses that have no declaration. The mathematics of all 27 sections was recomputed, and this round the statements were also compared with the library's own declarations (which the first round of this pass could not open): hypotheses, class arguments and constants agree throughout.

## Earlier findings, at this head

| Earlier remark | State | Witness at this head |
| --- | --- | --- |
| Round 1, pass a, F01 and pass b, F01 (the filed status carried for 5.27(c) only) | repaired; the repair's own sentence overclaims (S01) | Conventions, *Sources and status* (line 31): "Every theorem of 1.1–5.27 is proved in the collection's Lean development in this sense, at the locators of its section, except the clauses 1.6(c), 4.20(f), 4.21(d)–(e), 5.23(c) and 5.27(d), which are not declarations of the library and are derived here". The five exceptions are right (1.6(a) is `quayside` under `[Laws z.theater.P]`; `SpanIso.inj`, `dim_image`, `mem`, `prod` and `Run.fair`, `Run.launch` are declarations); four further clauses are missing from the list, see S01. |
| Round 1, pass a, F02 (winding, music, resonate, wheel undefined) | repaired | 2.11(b), line 360: "the cast of s is the label of Sock whose spool along every path a is record(s(a)) … The winding is additive, and cast∘code = id because record∘replay = id", which is `Production.Panel.wind` with `wind_spool` and the `cast_code` field of `bull` (OAI26lib, Tide/Bullhorn.lean); 2.11(c), line 362, is `music` (evaluation at a path), `halyard` and `braces` of Tide/Rigging.lean; 5.26(a), line 836, is `resonate` of Foyer/Splice.lean (source the pair wire, target the solo Sock), and 5.26(b), line 838, is `crank` of Foyer/Autograph.lean with the carousel of InterpolationAtRetainedPlacesPartIII §5.25(a). The Conventions list "the *wheel* (5.26(b)) is the carousel of its §5.25(a)" (line 45). |
| Round 1, pass b, F02 (sections of the proofs of the six hypotheses dropped) | repaired | Boundaries, line 923: ObstructionToMixingPartIII §6.21 with "its clause (e)", SamplingFromExpandingNetsPartII §4.19(b), SimultaneousArithmeticRealizationPartV §5.24(c), SimultaneousArithmeticRealization §§4.16(b) and 4.17(c), ArithmeticTensorProductFormulaPartX §4.2, SimultaneousNearMinimizers §4.21. I opened the five that are open pull requests at their heads: the headings "5.24 The realization theorem" (its (c) gives Audience), "4.21 Readiness of the selection oracle", "4.19 The sampling theorem" (its (b)), "6.21 The veto" (its (e) defines NeedsSampling and cites §4.19(b)), "4.2 The star scene has modular prices" are there. The consumer bullet (line 894) names EllipticRank/Production.lean, whose `production` applies `perform` (read). |
| Pass a, C01 (route of the enlargement rule) | repaired | Line 88: "rate(a + y + u) ≤ rate(t + (a + y) + u) ≤ rate(t + (a + y)) + r ≤ rate(a + y) + r", the three steps of `Pays.enlarge`. |
| Pass a, C02 | repaired with pass b, F02 | as above |
| Pass a, C03 (SimultaneousArithmeticRealization §2.7 missing from the contracts) | repaired | Line 993: "SimultaneousArithmeticRealization §2.7 (dials, with n ≥ 10^6)"; line 917 lists §2.7 as well. |
| Pass a, N01 (two ranges for InterpolationAtRetainedPlacesPartII) | repaired | Lines 918 and 997 both read "5.28 and 5.32–5.34". |
| Pass b, C01 ("inked" cited to §5.28) | repaired | 2.8(a), line 272: "(InterpolationAtRetainedPlacesPartII §1.5(a))"; the *Needs:* line of 2.8 (line 288) and the Dependencies sentence carry `InterpolationAtRetainedPlacesPartII 1.5`. That section's (a) defines inked. |
| Pass b, C02 (costed sum of payments) | repaired | 1.1(d), line 81: "if t pays a at r and b at s, t pays a + b at r + s; if t pays each member of a finite family u_i at r_i, t pays Σ_i u_i at Σ_i r_i"; these are `Pays.add` and `Pays.sum`. |
| Pass b, C03 (mass·res x) | repaired | Line 818: "dim V(x) = unit·res x for widths x (RestrictionSpacesOfStationsPartII §3.8)", the wording of that section. |
| Pass b, C04 (a feed is bare) | repaired | Route of 3.12(c), line 408: "which applies because a feed is bare, internally (InterpolationAtRetainedPlacesPartIII §5.22(b))"; `InterpolationAtRetainedPlacesPartIII 5.22` is on the *Needs:* line (line 411). The library's `muted_meter` takes exactly this step (`h.toFeed.plain`). |
| Pass b, N01 (Hall) | repaired | Lines 897, 918 and 924: "the hall (its Ledger)". |

No repair changed a statement, a hypothesis or a section id. The one new error is S01.

## C01 — In 4.20(c) the hypothesis Fl ≤ X stands in the first sentence only, and the raft clauses of the second sentence need it too

Line 635 opens "For Size x, m ∈ flood(p, sail x) and Fl ≤ X" and then starts a new sentence, "Under Starry, for i, j ∈ fleet(p): i ∈ raft(X) exactly when eventually color(i) ∈ X; pair(i, j) ∈ raft₂(X) exactly when …", so a reader can take the raft clauses for every land X. The library's `sonar_raft` and `sonar_raft₂` (Radio/DepthChart.lean) take `sea ≤ X`, 4.22(a) says "and Fl ≤ X", and fields (12) and (13) of Fair have it. Write "for i, j ∈ fleet(p) and Fl ≤ X" in that sentence.

## C02 — Three clauses have their declarations in files that their own Locators lines do not name

The status sentence places each declaration "at the locators of its section". The two inequalities of 1.1(a) are `taper_nonneg` and `scanTime_nonneg` of Marina/Crosstalk.lean, which only the Locators line of 1.5 names (line 187); the additivity of dialFee in 2.7(a) is `dial_add` of Tide/Tonnage.lean, which only 2.10 names (line 347, against line 258). Add the file to the Locators lines of 1.1 and 2.7.

## N01 — The route of 3.16(d) writes wait(u, a) for the command that 2.8(b) calls delay

Line 522 against line 274: both are "every t(v) shifted by −a" (GlobalAndLocalRegisters §3.10(c) for wait); one clause saying that the transferred delay is the wait of that section would let the reader connect 2.8(b) with GlobalAndLocalRegisters §5.14(vii).

## Verified sound

Counts: 0 declarations in `Suggested.lean` (59 lines, read whole); 27 sections with every clause read; 9 locators of OAI26TSF and 1 of OAI26BSD verified at the printed page; 31 library files of OAI26lib opened and the declaration lists of all 56 files of Marina, Tide, Radio, Lighthouse and Foyer and of 6 files of Probe read; 47 Checks read and those with numbers recomputed, none false or vacuous; 300 supplier citations on the *Needs:* lines resolved, 56 of them opened at the clause used.

- **Suggested.lean.** Unchanged since the first round. It declares nothing and its docstring names the four headlines of the Summary (1.6(b), 3.14, 5.23, 5.27(c)–(d)) with the carriers each lacks; none of those carriers (sceneries, runs, boats, Delivered) is in the pinned Mathlib or Tau Ceti. Its one import, `Mathlib.Order.Filter.AtTopBot.Defs`, exists at the pin. No `set_option`, no sorry'd data, no `lemma`, no padding: 4.20(f), 4.21(d) and 4.21(e) are statable against Mathlib and are each a few lines from `Filter.eventually_bind`, `Filter.inter_mem` and `MeasureTheory.measureReal_sdiff`, so leaving them to the README is right. With no declaration there was no signature to compare.
- **README against the library.** Hypotheses and class arguments agree for `Sounding` and `sounding` (WAPI, Laws, an estate, finite T and I, 0 ≤ w, Fl ≤ X, the two inequalities with the constants 8 and w + 8), `quayside` (Laws, Fl ≤ X, Baffled; charge(Fl, X ⊓ O^I)), `weighing`, `lock_digit` (j ≤ K_p, w + 2 ≤ n·fare(p, j)), `lock_meter` (no OffBook, as the layer's opening says of 3.13(c)), `cargo`, `weight_flood` (no OffBook), `lock_sea`, `weight_lock`, `lock_earth`, `mute_le`, `mute_add`, `mute_tap`, `muted_meter`, `bonus`, `audible`, `horn_on`, `focus_halyard`, `focus_braces`, `raft_*`, `raft_roll`, `sonar_iff`, `sonar_lock` (which obtains nonemptiness from session(x, m), as the route of 4.20(b) says), `reading`, `sonar_sail`, `sonar_raft`, `sonar_track` (no membership of track(A)(i), as 4.20(c) states), `clears`, `deep` (the filter of 4.21, with `deep_sonar`), `deep_safe`, `safe_charge` (2·trim + 3·err, by the two cases of the route of 4.21(c)), `fair` (the twenty fields in the order of the table of 5.23, each from the section the table names), `launch`, `splice_cable`, `splice_pins`, `splice_pin`, `resonate_trace`, `spliceEar_big`, `crank`, `Poster`, `poster`, `imprint`, `autograph`, `virtuosity`, `schedule` and `perform`.
- **Clauses with a declaration** (the status sentence, S01 aside): `Pays.free`, `smaller`, `enlarge`, `add`, `sum`, `chain`, `gratis`, `attest`, `Checks.implies`, `Checks.probe`, `Scanner.checks` for 1.1(d)–(e); `klaxon_retime` (Tide/Siren.lean) for the retiming of 1.1(c); `cell`, `slice`, `mass` for 1.2; `pay_probe`, `tune` for 1.3; `earshot_add`, `dial_mono`, `meter`, `bonus_le` for 2.7; `siren_emb`, `siren_heard`, `siren_fee`, `tap_heard`, `delay_lo`, `delay_hi`, `Relay.refl`, `trans`, `fst`, `snd`, `heard`, `sees_add`, `Relay.sees`, `Relay.free` for 2.8; `quay_crates`, `cleat`, `siren_cleat`, `digit_price` for 2.9; `stopMass`, `taper`, `dialScan`, `dial_charge` for 2.10(a); `flood_combine`, `Cued.combine` for 3.12(b); `SpanIso.inj`, `dim_image`, `mem`, `prod`, `legal_fleet`, `sail_iso`, `anchor`, `anchors`, `aboard_fleet` for 3.15; `silent_zero`, `silent_add`, `access_id`, `Access.trans`, `silent_stereo`, `reaches` for 4.17; `sees_silent`, `Access.truth` for 4.18; the lemmas of Radio/Snow.lean for 4.19(a); `dry_empty`, `Dry.union`, `le_widen`, `holds_widen`, `dry_widen` for 4.21(a)–(b); `stitch_colored`, `engage` for 5.24; `restrict_roof`, `sync_roof`, `rooted`, `watered_mid`, `ready`, `gauges`, `axis`, `solo`, `soloEar`, `v_dim`, `chorus` for 5.25.
- **Mathlib names at the pin** (unchanged since round 1, when both passes opened them): `Filter.atTop`, `Filter.bind`, `Filter.map`, `Filter.eventually_bind`, `Filter.eventually_map`, `Filter.eventually_congr`, `Filter.eventually_const`, `Filter.atTop_neBot`, `Filter.inter_mem`, `IsDirectedOrder`, `MeasureTheory.measureReal_sdiff`, `Chebyshev.tendsto_theta_div_atTop`. The proof of `sonar_lock` uses `eventually_const` and `eventually_congr` as the route of 4.20(f) does.
- **Dependency check.** `depcheck: 161 roadmaps, 860 edges, 0 problem(s)`: no UPWARD, CYCLE or `moved:` line.
- **Section check.** `sections: 0 finding(s)` (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED block); it read the twelve suppliers that are open pull requests at their heads.
- **Sources.** OAI26TSF: Definition 8.13 "Aperture" on p. 173, Section 8.3 on p. 184, Section 8.7 on p. 219, Theorem 15.1 on p. 399 (running head "… 399" read; its second paragraph has the exact additive functors at every retained place), Section 15.1.5 on p. 402, Definition 15.15 on p. 403, Section 15.2 on p. 406, Section 15.2.2 on p. 414. OAI26BSD: Definition 3.42 on p. 63, naming e_50, e_17, e_13, e_9. OAI26lib: the files above; none of the 62 files of the five folders and of Probe that I listed contains a declaration name the README attributes to it that is absent.
- **Ownership and policy.** The overlap listing has no second copy, no dropped id and no shared addition; `additions.json` is empty and the README has no gap; the pull request changes only the package's folder. No pull-request number, machine path, process narrative, `lemma` or `set_option` in the README or the Lean file; every section has a *Needs:* line, a Locators line and a status.
- **Headlines.** The sounding, the weight of a lock, the fair boat, the performance: each is stated in the Summary as its section states it (compared clause by clause with 1.6, 3.14, 5.23(a)–(b) and 5.27(c)–(d)), and none is statable at the pins.

Filed text: 34 sections compared (27 numbered sections and 7 unnumbered paragraphs); departures: none

Source independence: 18 passages compared with 3 sources (14 docstrings and definitions of the library files opened, among them those of Pays, Focus, Sounding, wind, bull, halyard, Lineup, lock, Laden, sonar, deep, Cued, muted_meter and perform, and 4 manuscript passages at Theorem 15.1, Definitions 8.13 and 15.15 and Definition 3.42), none shared beyond two or three words of a technical term; largest share OAI26lib, on all 27 Locators lines (the manuscripts on 5 of them); contents compared with OAI26lib through its five folders: independent. Layer 2 draws on Marina, Tide and Radio, Layer 3 on Marina and Tide, Layer 4 on Radio and Lighthouse, Layer 5 on Lighthouse and Foyer, and the order of the layers is that of the *Needs:* lines (2.7 needs 1.1, 3.12 needs 2.7, 4.17 needs 3.12, 5.23 needs 4.22).

Research link: The performance is the formal counterpart of Theorem 15.1 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", and supplies the interpolation data used in OpenAI (2026), "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ"; README Summary and OAI26TSF Theorem 15.1, OAI26BSD Definition 3.42.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the tests of published mathematics, personal mathematics and importance and fit: the headline is `perform` of the OpenAI collection (Perform.lean, read), unrefereed preprints of 2026. Field: number theory, mathematics. No cited author matches the pull request's author. Lowest rung far above Mathlib: only its filters are used.

### The adversarial pass

`Suggested.lean` has no declaration, so the table of declarations has no row. One row per README section; the values are mine.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a), (b), Checks | T empty; bar = 0; bar = 3, n = 10^6; Y ≤ X | stopMass = 0 and taper = 0; scanTime = 0, k_A = 0, crate C(0, 0) = O, Fl = O^I, charge 0; scanTime = 6·10^6; every length 0 | true; three assertions of (b) are not library declarations | S01 |
| 1.1(d) | u = t; t = 0, y = 0; a + b with costs r, s; chain t, a, b; empty family; r < 0 | t + y + t ≤ t + y; rate(u) ≤ r as rate(0) = 0; rate(t + y + a + b) ≤ rate(t + (y + a)) + s ≤ rate(t + y) + r + s; chain through the spectator t + y; empty sum is the free payment of 0; no step uses a sign of r | true, as `Pays.*` | none |
| 1.2 | band (1, 2), k = [−1, 1]; a_b = 0 | μ_b = 1 − 1/2 = 1/2; Λ(scope) = 0.5·0.707107 = 0.353553; 1/a_b undefined and Λ infinite | true | none |
| 1.3(a) | m = 0; m = 1; μ = 0 | truncated factor 0 − (0 − 1) = 0; factor 1; cost 0 | true | none |
| 1.4 | w = 1; w = −1; floor in place of ceiling | side = ⌈e⌉ = 3, log 3 = 1.098612 ≥ 1, ent = 0.776836 ≥ 0.707107; side = ⌈e^(−1)⌉ = 1, ent = 0 ≥ −taper, values < e^w as ⌈e^w⌉ − 1 < e^w; 0.490129 < 0.707107 | true | none |
| 1.5 | w = 0 | 2e^0 = 2 ≤ e; sums in {−2, …, 2}, log 5 = 1.609438 ≤ 3 | true | none |
| 1.6(b) | ent(y) = w·taper; X = Fl; X = O^I | first: (w + 3)τ − wτ = 3τ ≤ 8τ; second: 2(w + 3)τ − wτ − ent(x) = (w + 6)τ − ent(x); at Fl the right side is ≥ scanTime·6τ ≥ 0 since ent(x) ≤ (w + 2)τ; at O^I the fee of a baffled signal is ≤ 0 and ≥ 0 | true; as `sounding` (its `linarith` uses the same three comparisons) | none |
| 1.6(a) | X not below O^I | the trace of X is X ∩ T^I, so the quay of X is that of X ⊓ O^I and the second cost is charge(Fl, X ⊓ O^I), as stated and as `quayside` has it | true | none |
| 2.7 | p not a prime of P; [K:ℚ] = 2, a ≡ 1 | earshot 0, fee 0, every Bonus; 2·(1/2)·1/Z = 1/Z | true | none |
| 2.8 | a = 0, d = 0; depth bookkeeping | 0 ≤ 0 twice; (0 + D)·n with D = 2·bar is scanTime; delayed depth scanTime − a·n | true | none |
| 2.9 | (w, p, j) = (0, 2, 3); (1, 2, 2); T empty | 2 ≤ 2.079442 and |δ| ≤ 2 < 8; 3 > 1.386294 and −2 ≡ 2 mod 4; x injective into a one-point type forces Ω to have at most one point | true; hypothesis needed | none |
| 2.10(a) | [K:ℚ] = 2, #L = 3, #I = 6, count = 2, n = 10, audience a | taper = 2a·12 = 24a, E = a·6·10 = 60a, ratio 0.4 = 2·2/10; dial of scanTime·y is 2·bar·n·y/(E·n) | true | none |
| 2.11(b), (c) | ω = 0, k = 6; s = code(u); span 0 off the path | 4 ≤ 4.158883, 1.693147 < 4.158883; spool_a(cast(code u)) = record(replay(spool_a∘u)) = spool_a∘u; n·(0 − fold) < 0 so the released range is 0 | true; as `wind_spool`, `bull`, `recover` | none |
| 3.12 | t = 0; Bonus(t, u) | mute(0) = flood, meter ≈ 0; dim mute(t) ≤ dim mute(t + u) with mute(t + u) ≤ mute(t) gives equality (HyperfiniteLengthCategoriesPartIII §2.7(b)) | true | none |
| 3.13(b) | p = 2, j = 3 and j = 2, w = 0 | 3·log 2 = 2.079442 ≥ 2; 2·log 2 = 1.386294 < 2 | true | none |
| 3.14 | X = Fl; X = O^I; the error terms | rangeLog(master) + 2 = n·master − n·fold + 2 ≤ n·fare(p, K_p) as n·fold ≥ 2; (rangeLog(master) + 8)/n = master − fold + 8/n ≈ master; L(O^I) ≈ F | true | none |
| 3.15 | masts on L ⊔ L; f = id; a map with a nonzero kernel on X | 2·unit·res(master) = unit·res(2)·res(master); SpanIso(X, id, X); dim of the image drops, since dim U = 0 only for U = ⊥ | true | none |
| 3.16 | X = Fl; X = O^L; d = 0, t = 0; raft₂ at O^(L ⊔ L) | ⊥ and vol 0; 2·bar·1·bar² = 2·bar³; ρ_0 = id; lock(masts, braces, O) = flood(masts), whose image under pull × pull is fleet × fleet | true; the last is not a library declaration | S01 |
| 4.17 | b = d; prod(b, d) | Access(b, b, id); mute(stereo(t, 0)) = mute(t) × flood, and the pin of d lies in its flood | true | none |
| 4.18 | the command 0; a + u | the set of all trials; a trial sees a + u exactly when it sees both | true | none |
| 4.19 | X whole; X = 0; loud = 1 | Same always; Same iff x = y; slacks 4 and 3 | true | none |
| 4.20(f) | ι empty; a two-point antichain; ι = ℕ with F constant | atTop = ⊥ in the first two, True ⟺ False; both sides Q | true with both hypotheses | none |
| 4.20(c) | X not above Fl | `sonar_raft` asks sea ≤ X; the sentence does not repeat it | scope of a hypothesis unclear | C01 |
| 4.21(d), (e), (c) | 𝒟 empty; 𝒟 = {∅}; ℓ = 1/2, t = 1/10, e = 1/100; s not ringing | no set; F itself; 0.51 − 0.28 = 0.23 = 0.2 + 0.03; ell ≤ 2·trim gives ell + err ≤ 2·trim + 3·err as err ≥ 0 | true | none |
| 4.22 | r = 1, e = 0; i = j = 0; a flag covering every chip | Note(s, 1, 1), pen(U^(0)) = 1; 0 − 0 ∈ Y; deep = ⊥ and every raft(X) = fleet, which the volume bound allows only when vol(Fl, O^I) ≲ 0 | true | none |
| 5.23 | the twenty fields against Basin/Fair.lean; germ ⊥ | `sharp_eq`, `space`, `unit_pos`, `dim_strip`, `under`, `hot_le`, `hotPair_le`, `dim_hot`, `dim_hotPair`, `hot_sea`, `hot_earth`, `color_iff`, `pair_color_iff`, `color_add`, `hot_roll`, `clears`, `color_track`, `color_prune`, `monochrome`, `duplex` are (1)–(20) in order; along ⊥ field (12) at X = Fl would read false ⟺ true for a nonzero pin | true | none |
| 5.24, 5.25 | h = t; r = solo; r = big | stitch(plates t, t) = t; unit = 1; res(Ej_12)·res x = unit·res x | true | none |
| 5.26 | the solo rack | resonate∘splice = id (`resonate_trace`) and splice∘resonate = id, the pocket of the one-voice family (a) being a; crank maps the pair wire of high to the target of out | true | none |
| 5.27 | ∃K0 ∀s against ∀s ∃K0; K0 = 10^12 | the swapped form is satisfied by a K0 with ★K0 ≠ s.K0; 10^12 ≤ K0 is not strict; `perform` has the six hypotheses in the order (i)–(vi) | true | none |

### Supplier citations of the *Needs:* lines

"Open head" is the head of the open pull request that adds the roadmap; "board design" is the design on the board, which is all that exists of that roadmap. "Subject matches" means that this round I confirmed the heading and did not reread the clauses; both first-round passes opened those sections.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes, head | subject | Scenes, frames and cells |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes, head | subject | Worlds: hits, quietness, tags and carrying |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, head | subject | Reads, tests and recoverability |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, head | subject | Flows, contexts, dominance and rebates |
| 1.1 | PressureLawsAndTaggedPackets §1.8 | yes, head | subject | The flow laws |
| 1.1 | PressureLawsAndTaggedPackets §2.2 | yes, head | subject | Probing |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, head | subject | Witt prisms |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, head | subject | Consequences of the flow laws |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, head | subject | Slope sectors and their mass |
| 1.1 | ActivationOfProjectedProductsPartII §1.2 | yes, head | subject | Sector types on stations |
| 1.1 | RestrictionSpacesOfStationsPartIV §1.1 | yes, head | subject | Relative indices, lengths and gaps |
| 1.1 | RestrictionSpacesOfStationsPartIV §2.9 | yes, head | subject | Crates |
| 1.1 | RestrictionSpacesOfStationsPartV §1.1 | yes, head | subject | Atlases, chips and cells |
| 1.1 | RestrictionSpacesOfStationsPartV §1.2 | yes, head | yes | crates_(K_p) = Fl |
| 1.1 | InterpolationAtRetainedPlaces 5.16 | yes, design | subject | Hearing, coefficient modules and blends |
| 1.1 | InterpolationAtRetainedPlacesPartII 1.2 | yes, design | subject | Sceneries |
| 1.1 | SimultaneousArithmeticRealization 2.9 | no accepted text; its filed text only | as filed | its filed section of that number read; the layer digit is the family's expectation |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes, head | subject | Scenes, frames and cells |
| 1.2 | PressureLawsAndTaggedPackets §1.2 | yes, head | subject | The measure Λ, masses and moments |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, head | subject | Slope sectors and their mass |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes, head | subject | Worlds: hits, quietness, tags and carrying |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes, head | subject | Reads, tests and recoverability |
| 1.3 | PressureLawsAndTaggedPackets §1.8 | yes, head | subject | The flow laws |
| 1.3 | PressureLawsAndTaggedPackets §2.2 | yes, head | subject | Probing |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, head | subject | Witt prisms |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, head | subject | Consequences of the flow laws |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, head | subject | Slope sectors and their mass |
| 1.3 | RestrictionSpacesOfStationsPartIV §1.1 | yes, head | subject | Relative indices, lengths and gaps |
| 1.3 | RestrictionSpacesOfStationsPartV §1.1 | yes, head | subject | Atlases, chips and cells |
| 1.3 | InterpolationAtRetainedPlaces 5.16 | yes, design | subject | Hearing, coefficient modules and blends |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes, head | subject | Worlds: hits, quietness, tags and carrying |
| 1.4 | PressureLawsAndTaggedPackets §2.1 | yes, head | subject | The world rules |
| 1.4 | PressureLawsAndTaggedPackets §2.2 | yes, head | subject | Probing |
| 1.4 | PressureLawsAndTaggedPackets §2.5 | yes, head | subject | Sensors and the pressure laws |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, head | subject | Consequences of the flow laws |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, head | subject | Kits, estates and the theorem |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, head | subject | Slope sectors and their mass |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, head | subject | Fresh sector desks |
| 1.4 | ActivationOfProjectedProductsPartII §1.2 | yes, head | subject | Sector types on stations |
| 1.4 | InterpolationAtRetainedPlaces 2.7 | yes, design | subject | Boxes of integers |
| 1.4 | SimultaneousArithmeticRealization 2.9 | no accepted text; its filed text only | as filed | its filed section of that number read; the layer digit is the family's expectation |
| 1.5 | PressureLawsAndTaggedPackets §2.5 | yes, head | subject | Sensors and the pressure laws |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, head | subject | Consequences of the flow laws |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, head | subject | Decks |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, head | subject | Rank, entropy, data processing and the Ruzsa inequality |
| 1.5 | ActivationOfProjectedProductsPartII §1.2 | yes, head | subject | Sector types on stations |
| 1.5 | ActivationOfProjectedProductsPartII §1.3 | yes, head | subject | Copying and capacity |
| 1.5 | InterpolationAtRetainedPlaces 2.7 | yes, design | subject | Boxes of integers |
| 1.6 | PressureLawsAndTaggedPackets §2.1 | yes, head | subject | The world rules |
| 1.6 | PressureLawsAndTaggedPackets §2.2 | yes, head | subject | Probing |
| 1.6 | PressureLawsAndTaggedPackets §2.3 | yes, head | subject | Grading |
| 1.6 | PressureLawsAndTaggedPackets §2.5 | yes, head | subject | Sensors and the pressure laws |
| 1.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, head | subject | Kits, estates and the theorem |
| 1.6 | RestrictionSpacesOfStationsPartIV §1.1 | yes, head | subject | Relative indices, lengths and gaps |
| 1.6 | RestrictionSpacesOfStationsPartV §1.1 | yes, head | subject | Atlases, chips and cells |
| 1.6 | RestrictionSpacesOfStationsPartV §1.2 | yes, head | yes | crates_(K_p) = Fl |
| 1.6 | InterpolationAtRetainedPlaces 5.16 | yes, design | subject | Hearing, coefficient modules and blends |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | yes, head | subject | Reads, tests and recoverability |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, head | subject | Consequences of the flow laws |
| 2.7 | GlobalAndLocalRegisters §2.6 | yes, head | subject | Good worlds and evaluation |
| 2.7 | GlobalAndLocalRegisters §3.9 | yes, head | subject | Bundles, capacity, cost and entropy readers |
| 2.7 | GlobalAndLocalRegisters §3.10 | yes, head | yes | read: commands, validity (i), wait(t, d) = shift by −d, clearness |
| 2.7 | SimultaneousArithmeticRealization 2.9 | no accepted text; its filed text only | as filed | its filed section of that number read; the layer digit is the family's expectation |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.3 | yes, design | subject | Programs and productions |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.20 | yes, design | yes | (a) panels, record∘replay = id, the spools as an isomorphism, rewind; (b) call, hear |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.22 | yes, design | yes | (b) Feed gives Bare internally; bounded readers; the image law |
| 2.8 | PressureLawsAndTaggedPackets §1.5 | yes, head | subject | Worlds: hits, quietness, tags and carrying |
| 2.8 | PressureLawsAndTaggedPackets §1.6 | yes, head | subject | Reads, tests and recoverability |
| 2.8 | PressureLawsAndTaggedPackets §2.2 | yes, head | subject | Probing |
| 2.8 | PressureLawsAndTaggedPackets §2.5 | yes, head | subject | Sensors and the pressure laws |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, head | subject | Consequences of the flow laws |
| 2.8 | GlobalAndLocalRegisters §3.10 | yes, head | yes | read: commands, validity (i), wait(t, d) = shift by −d, clearness |
| 2.8 | RestrictionSpacesOfStationsPartV §1.1 | yes, head | subject | Atlases, chips and cells |
| 2.8 | RestrictionSpacesOfStationsPartV §1.2 | yes, head | yes | crates_(K_p) = Fl |
| 2.8 | RestrictionSpacesOfStationsPartV §1.5 | yes, head | subject | Pulses, heights and plays |
| 2.8 | RestrictionSpacesOfStationsPartV §2.7 | yes, head | subject | Rods and pens |
| 2.8 | InterpolationAtRetainedPlaces 5.16 | yes, design | subject | Hearing, coefficient modules and blends |
| 2.8 | InterpolationAtRetainedPlacesPartII 1.5 | yes, design | yes | (a) defines inked |
| 2.8 | InterpolationAtRetainedPlacesPartIII 5.20 | yes, design | yes | (a) panels, record∘replay = id, the spools as an isomorphism, rewind; (b) call, hear |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes, head | subject | Reads, tests and recoverability |
| 2.9 | PressureLawsAndTaggedPackets §1.8 | yes, head | subject | The flow laws |
| 2.9 | PressureLawsAndTaggedPackets §2.2 | yes, head | subject | Probing |
| 2.9 | PressureLawsAndTaggedPackets §2.5 | yes, head | subject | Sensors and the pressure laws |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, head | subject | Consequences of the flow laws |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | yes, head | subject | Crates |
| 2.9 | RestrictionSpacesOfStationsPartV §1.1 | yes, head | subject | Atlases, chips and cells |
| 2.9 | RestrictionSpacesOfStationsPartV §1.2 | yes, head | yes | crates_(K_p) = Fl |
| 2.9 | InterpolationAtRetainedPlaces 2.7 | yes, design | subject | Boxes of integers |
| 2.9 | InterpolationAtRetainedPlaces 5.16 | yes, design | subject | Hearing, coefficient modules and blends |
| 2.10 | PressureLawsAndTaggedPackets §2.1 | yes, head | subject | The world rules |
| 2.10 | PressureLawsAndTaggedPackets §2.5 | yes, head | subject | Sensors and the pressure laws |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, head | subject | Kits, estates and the theorem |
| 2.10 | SimultaneousArithmeticRealization 2.9 | no accepted text; its filed text only | as filed | its filed section of that number read; the layer digit is the family's expectation |
| 2.10 | InterpolationAtRetainedPlacesPartIII 4.16 | yes, design | subject | Seats and quiet songs |
| 2.10 | InterpolationAtRetainedPlacesPartIII 5.20 | yes, design | yes | (a) panels, record∘replay = id, the spools as an isomorphism, rewind; (b) call, hear |
| 2.10 | InterpolationAtRetainedPlacesPartIII 5.22 | yes, design | yes | (b) Feed gives Bare internally; bounded readers; the image law |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, head | subject | Consequences of the flow laws |
| 2.11 | GlobalAndLocalRegisters §3.10 | yes, head | yes | read: commands, validity (i), wait(t, d) = shift by −d, clearness |
| 2.11 | GlobalAndLocalRegisters §5.13 | yes, head | subject | The mill |
| 2.11 | InterpolationAtRetainedPlacesPartII 3.17 | yes, design | subject | Flyers |
| 2.11 | InterpolationAtRetainedPlacesPartII 5.28 | yes, design | subject | Working hypotheses |
| 2.11 | InterpolationAtRetainedPlacesPartIII 4.16 | yes, design | subject | Seats and quiet songs |
| 2.11 | InterpolationAtRetainedPlacesPartIII 4.18 | yes, design | subject | Released albums, the shortfall and the peak |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.20 | yes, design | yes | (a) panels, record∘replay = id, the spools as an isomorphism, rewind; (b) call, hear |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.21 | yes, design | subject | Runs, cables and feeds |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.22 | yes, design | yes | (b) Feed gives Bare internally; bounded readers; the image law |
| 2.11 | InterpolationAtRetainedPlacesPartIV 1.3 | yes, design | subject | Radix packing and the entropy of a zip |
| 3.12 | GlobalAndLocalRegisters §3.10 | yes, head | yes | read: commands, validity (i), wait(t, d) = shift by −d, clearness |
| 3.12 | GlobalAndLocalRegisters §5.13 | yes, head | subject | The mill |
| 3.12 | GlobalAndLocalRegisters §5.14 | yes, head | yes | clauses (ii)–(x) read: (iii) inclusion, (iv) meter, (v) sums, (vi) stereo, (viii) zero command, (ix) tap, (x) masks |
| 3.12 | RestrictionSpacesOfStations §5.18 | yes, head | subject | Reduction operations |
| 3.12 | HyperfiniteLengthCategories 2.5 | yes, design | subject | Transfer and the quotation |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | yes, design | subject | The residue field and the residue map |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, design | yes | (b) nested zones of equal dimension are equal, dim U = 0 iff U = ⊥; (c) rank–nullity |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.21 | yes, design | subject | Runs, cables and feeds |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.22 | yes, design | yes | (b) Feed gives Bare internally; bounded readers; the image law |
| 3.13 | PressureLawsAndTaggedPackets §2.1 | yes, head | subject | The world rules |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, head | subject | Witt prisms |
| 3.13 | GlobalAndLocalRegisters §5.14 | yes, head | yes | clauses (ii)–(x) read: (iii) inclusion, (iv) meter, (v) sums, (vi) stereo, (viii) zero command, (ix) tap, (x) masks |
| 3.13 | RestrictionSpacesOfStationsPartV §1.1 | yes, head | subject | Atlases, chips and cells |
| 3.13 | RestrictionSpacesOfStationsPartV §1.2 | yes, head | yes | crates_(K_p) = Fl |
| 3.13 | RestrictionSpacesOfStationsPartV §1.6 | yes, head | yes | (h) vol(Fl, O^I) ≈ 2·bar·multiple(I)·bar² |
| 3.13 | RestrictionSpacesOfStationsPartII §1.2 | yes, head | yes | fare(p, e) = e·log p/n |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes, design | subject | Transfer and the quotation |
| 3.13 | HyperfiniteLengthCategories 4.9 | yes, design | subject | Spaces, laws, plots, legal elements |
| 3.13 | HyperfiniteLengthCategories 4.10 | yes, design | subject | Legality on internal types |
| 3.13 | InterpolationAtRetainedPlacesPartII 2.15 | yes, design | subject | Provisions |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.28 | yes, design | subject | Working hypotheses |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes, head | subject | The world rules |
| 3.14 | RestrictionSpacesOfStations §5.18 | yes, head | subject | Reduction operations |
| 3.14 | RestrictionSpacesOfStationsPartV §1.2 | yes, head | yes | crates_(K_p) = Fl |
| 3.14 | RestrictionSpacesOfStationsPartV §1.6 | yes, head | yes | (h) vol(Fl, O^I) ≈ 2·bar·multiple(I)·bar² |
| 3.14 | RestrictionSpacesOfStationsPartII §1.2 | yes, head | yes | fare(p, e) = e·log p/n |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design | subject | Laws of orders of magnitude |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes, design | subject | The residue field and the residue map |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, design | yes | (b) nested zones of equal dimension are equal, dim U = 0 iff U = ⊥; (c) rank–nullity |
| 3.14 | InterpolationAtRetainedPlacesPartII 2.15 | yes, design | subject | Provisions |
| 3.14 | InterpolationAtRetainedPlacesPartII 5.28 | yes, design | subject | Working hypotheses |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.22 | yes, design | yes | (b) Feed gives Bare internally; bounded readers; the image law |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, head | subject | Witt prisms |
| 3.15 | RestrictionSpacesOfStations §5.17 | yes, head | subject | Reduction data and gauges |
| 3.15 | RestrictionSpacesOfStations §5.18 | yes, head | subject | Reduction operations |
| 3.15 | RestrictionSpacesOfStationsPartV §1.6 | yes, head | yes | (h) vol(Fl, O^I) ≈ 2·bar·multiple(I)·bar² |
| 3.15 | RestrictionSpacesOfStationsPartV §2.9 | yes, head | subject | Walls, the raise, digits, prunings and bows |
| 3.15 | HyperfiniteLengthCategories 4.9 | yes, design | subject | Spaces, laws, plots, legal elements |
| 3.15 | HyperfiniteLengthCategories 4.11 | yes, design | subject | Closure rules of legality |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, design | subject | Length categories at a scale |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, design | yes | (b) nested zones of equal dimension are equal, dim U = 0 iff U = ⊥; (c) rank–nullity |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.28 | yes, design | subject | Working hypotheses |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.33 | yes, design | subject | Cards, cubes and carts |
| 3.15 | InterpolationAtRetainedPlacesPartII 5.34 | yes, design | subject | Keys |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.21 | yes, design | subject | Runs, cables and feeds |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.23 | yes, design | subject | Tapped reads |
| 3.15 | InterpolationAtRetainedPlacesPartIII 5.24 | yes, design | subject | Axes and the section contract |
| 3.16 | PressureLawsAndTaggedPackets §2.1 | yes, head | subject | The world rules |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, head | subject | Witt prisms |
| 3.16 | GlobalAndLocalRegisters §5.14 | yes, head | yes | clauses (ii)–(x) read: (iii) inclusion, (iv) meter, (v) sums, (vi) stereo, (viii) zero command, (ix) tap, (x) masks |
| 3.16 | RestrictionSpacesOfStations §2.8 | yes, head | subject | Rolls |
| 3.16 | RestrictionSpacesOfStationsPartV §1.5 | yes, head | subject | Pulses, heights and plays |
| 3.16 | RestrictionSpacesOfStationsPartV §2.7 | yes, head | subject | Rods and pens |
| 3.16 | RestrictionSpacesOfStationsPartV §2.9 | yes, head | subject | Walls, the raise, digits, prunings and bows |
| 3.16 | HyperfiniteLengthCategories 4.9 | yes, design | subject | Spaces, laws, plots, legal elements |
| 3.16 | HyperfiniteLengthCategories 4.11 | yes, design | subject | Closure rules of legality |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | yes, design | subject | The residue field and the residue map |
| 3.16 | HyperfiniteLengthCategoriesPartIII 1.2 | yes, design | subject | Signatures |
| 3.16 | HyperfiniteLengthCategoriesPartIII 2.4 | yes, design | subject | Length categories at a scale |
| 3.16 | InterpolationAtRetainedPlacesPartII 2.15 | yes, design | subject | Provisions |
| 4.17 | GlobalAndLocalRegisters §3.9 | yes, head | subject | Bundles, capacity, cost and entropy readers |
| 4.17 | GlobalAndLocalRegisters §3.10 | yes, head | yes | read: commands, validity (i), wait(t, d) = shift by −d, clearness |
| 4.17 | GlobalAndLocalRegisters §5.14 | yes, head | yes | clauses (ii)–(x) read: (iii) inclusion, (iv) meter, (v) sums, (vi) stereo, (viii) zero command, (ix) tap, (x) masks |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes, design | subject | Transfer and the quotation |
| 4.17 | HyperfiniteLengthCategoriesPartIII 2.5 | yes, design | subject | Pins |
| 4.18 | HyperfiniteLengthCategories 2.5 | yes, design | subject | Transfer and the quotation |
| 4.19 | GlobalAndLocalRegisters §5.14 | yes, head | yes | clauses (ii)–(x) read: (iii) inclusion, (iv) meter, (v) sums, (vi) stereo, (viii) zero command, (ix) tap, (x) masks |
| 4.19 | RestrictionSpacesOfStationsPartV §1.2 | yes, head | yes | crates_(K_p) = Fl |
| 4.19 | RestrictionSpacesOfStationsPartV §2.7 | yes, head | subject | Rods and pens |
| 4.19 | RestrictionSpacesOfStationsPartV §2.8 | yes, head | subject | Winds: gusts, ballasts, strokes, jibs and nibs |
| 4.19 | RestrictionSpacesOfStationsPartV §2.9 | yes, head | subject | Walls, the raise, digits, prunings and bows |
| 4.19 | RestrictionSpacesOfStationsPartII §1.2 | yes, head | yes | fare(p, e) = e·log p/n |
| 4.19 | HyperfiniteLengthCategories 2.5 | yes, design | subject | Transfer and the quotation |
| 4.19 | InterpolationAtRetainedPlaces 5.16 | yes, design | subject | Hearing, coefficient modules and blends |
| 4.19 | InterpolationAtRetainedPlacesPartIV 3.13 | yes, design | subject | Benches and late desks |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.15 | yes, design | subject | Colours at a desk |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.16 | yes, design | subject | Colours on a bench |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, head | subject | Witt prisms |
| 4.20 | GlobalAndLocalRegisters §5.14 | yes, head | yes | clauses (ii)–(x) read: (iii) inclusion, (iv) meter, (v) sums, (vi) stereo, (viii) zero command, (ix) tap, (x) masks |
| 4.20 | RestrictionSpacesOfStationsPartVI §1.1 | yes, head | subject | Pixels, buoyant data and boats |
| 4.20 | RestrictionSpacesOfStationsPartV §1.2 | yes, head | yes | crates_(K_p) = Fl |
| 4.20 | RestrictionSpacesOfStationsPartV §2.9 | yes, head | subject | Walls, the raise, digits, prunings and bows |
| 4.20 | RestrictionSpacesOfStationsPartII §1.2 | yes, head | yes | fare(p, e) = e·log p/n |
| 4.20 | InterpolationAtRetainedPlacesPartII 5.33 | yes, design | subject | Cards, cubes and carts |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.16 | yes, design | subject | Colours on a bench |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.17 | yes, design | subject | Readings along benches |
| 4.21 | RestrictionSpacesOfStations §1.6 | yes, head | subject | Stamps, slots and cells |
| 4.21 | RestrictionSpacesOfStationsPartV §1.3 | yes, head | subject | The mesh measure, clipping and fogs |
| 4.21 | RestrictionSpacesOfStationsPartV §1.4 | yes, head | subject | Integrals of native integrands; the cloud |
| 4.21 | RestrictionSpacesOfStationsPartV §1.6 | yes, head | yes | (h) vol(Fl, O^I) ≈ 2·bar·multiple(I)·bar² |
| 4.21 | RestrictionSpacesOfStationsPartV §3.10 | yes, head | subject | Rooms, ghosts and berths |
| 4.21 | HyperfiniteLengthCategories 2.5 | yes, design | subject | Transfer and the quotation |
| 4.21 | HyperfiniteLengthCategoriesPartII 1.1 | yes, design | subject | Laws of orders of magnitude |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.10 | yes, design | subject | Internal finitely supported measures |
| 4.21 | InterpolationAtRetainedPlacesPartIII 4.15 | yes, design | subject | Cores, reach and the still bound |
| 4.22 | PressureLawsAndTaggedPackets §2.1 | yes, head | subject | The world rules |
| 4.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, head | subject | Witt prisms |
| 4.22 | RestrictionSpacesOfStationsPartV §1.2 | yes, head | yes | crates_(K_p) = Fl |
| 4.22 | RestrictionSpacesOfStationsPartV §2.7 | yes, head | subject | Rods and pens |
| 4.22 | RestrictionSpacesOfStationsPartV §2.8 | yes, head | subject | Winds: gusts, ballasts, strokes, jibs and nibs |
| 4.22 | RestrictionSpacesOfStationsPartV §3.10 | yes, head | subject | Rooms, ghosts and berths |
| 4.22 | RestrictionSpacesOfStationsPartV §3.14 | yes, head | subject | Exchanging p against U on a berth |
| 4.22 | RestrictionSpacesOfStationsPartV §3.16 | yes, head | subject | Notes, taxes and visas |
| 4.22 | RestrictionSpacesOfStationsPartII §1.1 | yes, head | subject | Widths and live slots |
| 4.22 | RestrictionSpacesOfStationsPartII §1.2 | yes, head | yes | fare(p, e) = e·log p/n |
| 4.22 | RestrictionSpacesOfStationsPartII §3.13 | yes, head | subject | The mask page and the price page |
| 4.22 | RestrictionSpacesOfStationsPartII §5.19 | yes, head | subject | Plus slots and air |
| 4.22 | HyperfiniteLengthCategoriesPartII 2.6 | yes, design | subject | The residue field and the residue map |
| 4.22 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, design | yes | (b) nested zones of equal dimension are equal, dim U = 0 iff U = ⊥; (c) rank–nullity |
| 4.22 | InterpolationAtRetainedPlaces 3.14 | yes, design | subject | Common denominators and twists |
| 4.22 | InterpolationAtRetainedPlaces 5.17 | yes, design | subject | Posted tags; dispatch, solo and duo |
| 4.22 | InterpolationAtRetainedPlacesPartII 2.15 | yes, design | subject | Provisions |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.23 | yes, design | subject | Tapped reads |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.24 | yes, design | subject | Axes and the section contract |
| 4.22 | InterpolationAtRetainedPlacesPartIII 5.25 | yes, design | yes | (a) the carousel: spools at stepIn(seat i), i ∈ Quota, with push |
| 4.22 | InterpolationAtRetainedPlacesPartIV 4.17 | yes, design | subject | Readings along benches |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes, head | subject | The world rules |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, head | subject | Witt prisms |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, head | subject | The prism statement holds |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, head | subject | Branch kernels, the tag rule and WAPI |
| 5.23 | RestrictionSpacesOfStationsPartVI §1.1 | yes, head | subject | Pixels, buoyant data and boats |
| 5.23 | RestrictionSpacesOfStationsPartVI §1.2 | yes, head | yes | Fair with the twenty fields, Fair⁰ in (d); compared with the library's class field by field |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.6 | yes, design | subject | Zones and their lattice |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, design | yes | (b) nested zones of equal dimension are equal, dim U = 0 iff U = ⊥; (c) rank–nullity |
| 5.23 | InterpolationAtRetainedPlacesPartII 2.15 | yes, design | subject | Provisions |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.24 | yes, design | subject | Axes and the section contract |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.25 | yes, design | yes | (a) the carousel: spools at stepIn(seat i), i ∈ Quota, with push |
| 5.23 | InterpolationAtRetainedPlacesPartIII 5.26 | yes, design | yes | (c) Ledger: Regatta, Span, Guard, Launch |
| 5.23 | InterpolationAtRetainedPlacesPartIV 2.6 | yes, design | subject | The width rule and the scope law |
| 5.23 | InterpolationAtRetainedPlacesPartIV 5.26 | yes, design | subject | The cold-slot theorem |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes, head | subject | The world rules |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, head | subject | Witt prisms |
| 5.24 | RestrictionSpacesOfStationsPartVI §1.3 | yes, head | subject | Hoisting a printing |
| 5.24 | RestrictionSpacesOfStationsPartVI §1.4 | yes, head | subject | The statement |
| 5.24 | RestrictionSpacesOfStationsPartII §3.16 | yes, head | subject | Pages, trials and factories |
| 5.24 | RestrictionSpacesOfStationsPartII §4.18 | yes, head | subject | Tensor units, universal orders and the gauge law |
| 5.24 | RestrictionSpacesOfStationsPartII §5.19 | yes, head | subject | Plus slots and air |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.1 | yes, design | subject | Views, stage data and soundstages |
| 5.24 | InterpolationAtRetainedPlacesPartII 1.9 | yes, design | subject | The canopy |
| 5.24 | InterpolationAtRetainedPlacesPartII 2.15 | yes, design | subject | Provisions |
| 5.24 | InterpolationAtRetainedPlacesPartII 5.32 | yes, design | subject | Nil sales |
| 5.24 | InterpolationAtRetainedPlacesPartIII 3.11 | yes, design | subject | Showpieces and the target |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.24 | yes, design | subject | Axes and the section contract |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.25 | yes, design | yes | (a) the carousel: spools at stepIn(seat i), i ∈ Quota, with push |
| 5.24 | InterpolationAtRetainedPlacesPartIII 5.26 | yes, design | yes | (c) Ledger: Regatta, Span, Guard, Launch |
| 5.25 | GlobalAndLocalRegisters §5.13 | yes, head | subject | The mill |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | yes, head | subject | Quotes, clients, carts and the raw sale |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.10 | yes, head | subject | Synchronised cuts |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.12 | yes, head | subject | Rooted and watered plates, spans and rebased sheets |
| 5.25 | RestrictionSpacesOfStationsPartII §3.8 | yes, head | yes | dim V(x) = unit·res x for widths x |
| 5.25 | RestrictionSpacesOfStationsPartII §5.19 | yes, head | subject | Plus slots and air |
| 5.25 | HyperfiniteLengthCategoriesPartII 5.14 | yes, design | subject | The collection's sequences of scales; internal permutations |
| 5.25 | HyperfiniteLengthCategoriesPartIII 2.7 | yes, design | yes | (b) nested zones of equal dimension are equal, dim U = 0 iff U = ⊥; (c) rank–nullity |
| 5.25 | InterpolationAtRetainedPlacesPartIII 2.10 | yes, design | subject | The concert, the recital and the home objects |
| 5.25 | InterpolationAtRetainedPlacesPartIII 3.11 | yes, design | subject | Showpieces and the target |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.21 | yes, design | subject | Runs, cables and feeds |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.24 | yes, design | subject | Axes and the section contract |
| 5.26 | GlobalAndLocalRegisters §5.13 | yes, head | subject | The mill |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | yes, head | subject | The world rules |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, head | subject | Witt prisms |
| 5.26 | HyperfiniteLengthCategories 2.5 | yes, design | subject | Transfer and the quotation |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.33 | yes, design | subject | Cards, cubes and carts |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.34 | yes, design | subject | Keys |
| 5.26 | InterpolationAtRetainedPlacesPartIII 3.11 | yes, design | subject | Showpieces and the target |
| 5.26 | InterpolationAtRetainedPlacesPartIII 4.19 | yes, design | subject | Sharp masks |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.20 | yes, design | yes | (a) panels, record∘replay = id, the spools as an isomorphism, rewind; (b) call, hear |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.21 | yes, design | subject | Runs, cables and feeds |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.24 | yes, design | subject | Axes and the section contract |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.25 | yes, design | yes | (a) the carousel: spools at stepIn(seat i), i ∈ Quota, with push |
| 5.27 | PressureLawsAndTaggedPackets §2.1 | yes, head | subject | The world rules |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, head | subject | Witt prisms |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, head | subject | The prism statement holds |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, head | subject | Branch kernels, the tag rule and WAPI |
| 5.27 | GlobalAndLocalRegisters §5.15 | yes, head | subject | Yields, zooms, chutes and deliveries |
| 5.27 | RestrictionSpacesOfStationsPartVI §1.4 | yes, head | subject | The statement |
| 5.27 | RestrictionSpacesOfStationsPartVI §5.31 | yes, head | subject | The headline |
| 5.27 | ObstructionToMixingPartIII 6.21 | yes, head | yes | (b) veto, (d) goal, (e) NeedsSampling |
| 5.27 | SimultaneousArithmeticRealization 3.15 | no accepted text; its filed text only | as filed | its filed section of that number read; the layer digit is the family's expectation |
| 5.27 | SimultaneousArithmeticRealization 4.16 | no accepted text; its filed text only | as filed | its filed section of that number read; the layer digit is the family's expectation |
| 5.27 | SimultaneousArithmeticRealization 4.17 | no accepted text; its filed text only | as filed | its filed section of that number read; the layer digit is the family's expectation |
| 5.27 | HyperfiniteLengthCategories 2.5 | yes, design | subject | Transfer and the quotation |
| 5.27 | HyperfiniteLengthCategoriesPartV 1.2 | yes, design | subject | Observers, nearness, the specification, ready |
| 5.27 | InterpolationAtRetainedPlacesPartII 1.1 | yes, design | subject | Views, stage data and soundstages |
| 5.27 | InterpolationAtRetainedPlacesPartII 2.15 | yes, design | subject | Provisions |
| 5.27 | InterpolationAtRetainedPlacesPartII 3.18 | yes, design | subject | Retail |
| 5.27 | InterpolationAtRetainedPlacesPartII 3.19 | yes, design | subject | Finite menus |
| 5.27 | InterpolationAtRetainedPlacesPartII 5.28 | yes, design | subject | Working hypotheses |
| 5.27 | InterpolationAtRetainedPlacesPartII 5.32 | yes, design | subject | Nil sales |
| 5.27 | InterpolationAtRetainedPlacesPartIII 3.11 | yes, design | subject | Showpieces and the target |
| 5.27 | InterpolationAtRetainedPlacesPartIII 3.12 | yes, design | subject | The premiere |
| 5.27 | InterpolationAtRetainedPlacesPartIII 5.26 | yes, design | yes | (c) Ledger: Regatta, Span, Guard, Launch |
| 5.27 | InterpolationAtRetainedPlacesPartIV 2.11 | yes, design | subject | The sections theorem |
| 5.27 | InterpolationAtRetainedPlacesPartIV 5.26 | yes, design | subject | The cold-slot theorem |

## Not verifiable

- **SimultaneousArithmeticRealization.** Only its filed text is on the board; the seven *Needs:* citations of its §§2.9, 3.15, 4.16 and 4.17 agree with its filed §§9, 15, 16 and 17, and the layer digit cannot be confirmed until that roadmap has a text.
- **InterpolationAtRetainedPlacesPartIV** and the seven board designs (InterpolationAtRetainedPlaces and its Parts II and III, HyperfiniteLengthCategories and its Parts II, III and V): designs, whose section ids can still move.
- **GlobalAndLocalRegistersPartV.** Only its filed text is in this checkout; the Boundaries cite it by the title of its section and clause (d), which I could not open.
- **The size of bar on a run.** The Check of 5.23 and the slack loud = master·n ≥ 1 of 4.19(d) need bar not tiny at the scale of the run. The library fixes bar as a named stage size (`Playhouse.facts`, Offers/OffBook.lean) whose definition I did not open.
- **The library as a proof.** I read declarations and their proofs as text; nothing was built, and import closures were not searched for `sorry`.
- **The T2 steps** (for example the passage from band hits to cone hits in 1.3(a) and the panel letter of 4.22(b)): the README names the library's steps and gives no complete argument, as its status says.

## Source issues

- none

## For the human reviewers

- Licence: the three sources are machine-written and unrefereed, in a repository under Apache-2.0 whose copyright line is not filled in (`sources.toml`, version notes); `Suggested.lean` declares nothing, so no formalisation is reused.
- Suppliers: InterpolationAtRetainedPlacesPartIV and SimultaneousArithmeticRealization are cited on *Needs:* lines and are absent from the merge order, where this roadmap stands directly after InterpolationAtRetainedPlacesPartIII; the dependency check reports no problem.
- Arrangement: the roadmap has five layers and the library five folders (Marina, Tide, Radio, Lighthouse, Foyer); four layers draw on two or three folders each, so I judged the arrangement independent.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "29f40f566f6217790f6003fc8a21b56e3639be4a", "job": "RT-InterpolationAtRetainedPlacesPartV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x70"} -->
