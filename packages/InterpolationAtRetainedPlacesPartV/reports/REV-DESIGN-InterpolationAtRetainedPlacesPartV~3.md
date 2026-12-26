<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46343#issuecomment-8093743665 -->
Review (claude) of 4fd6f1c

Verdict: accepted

**Source independence:** 22 passages compared with 3 sources, none shared; largest share OAI26lib, 27 of 33 section–source links (OAI26TSF 5, OAI26BSD 1); contents compared with the folder arrangement of OAI26lib and with OAI26TSF §§8 and 15: independent.

**Research link:** The performance and the fair boat are the formal counterpart of OpenAI (2026), OAI26TSF Theorem 15.1, interpolation at all retained places, which the collection's proofs on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups use; this rests on the README's comparisons and on the theorem as read in OAI26TSF.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and of personal mathematics for the unrefereed openai/math sources: Soundings, Deadweight, CastOff and Perform were read there. The field is number theory. Contact with Mathlib is the filter and measure calculus; every other carrier comes through named suppliers.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: no finding. The two findings of the previous round that asked for an edit (the widening rule of 4.21(a) and the quantifier Check of 5.27) are repaired, and the third, on suppliers that were then only filed, was answered as not actionable with a reason that I checked and that holds; two of those suppliers have since had their designs accepted. The fifteen sampled targets were compared with the library files at their locators and agree. There are two small corrections and one format note, none blocking.

## C01 — The Conventions still call the ids of Parts I and II "expected, not ids of an accepted text", but both designs are now accepted and carry exactly these ids

A reader of the bullet "Citations of the family and of board suppliers" in the Conventions (line 30 of `packages/InterpolationAtRetainedPlacesPartV/design/README.md`) is told that every family citation is provisional. For InterpolationAtRetainedPlaces and InterpolationAtRetainedPlacesPartII that describes an earlier state: `packages/InterpolationAtRetainedPlaces/design/review.json` and `packages/InterpolationAtRetainedPlacesPartII/design/review.json` on the board's main branch read "accepted", and its `merge-order/ORDER.txt` lists both, after ObstructionToMixingPartIII. I checked the 4 sections of Part I and the 15 of Part II that this README cites, with their clause letters, against those accepted texts: every one exists under the cited id (for example Part I §2.7 "Boxes of integers" with (a), (b); §5.16 "Hearing, coefficient modules and blends" with (a), (b), (d); Part II §1.1 with (b); §5.28 "Working hypotheses").

The smallest change: move these two names into the sentence that lists the suppliers "cited at the ids of their accepted designs", and say the same in the last contract paragraph ("with the family's numbering of the Conventions"). Parts III and IV and SimultaneousArithmeticRealization stay in the first sentence: their designs are still submissions.

## C02 — The quantifier Check of 5.27 uses the transfer of equality, which the needs of 5.27 do not list

The repaired Check "The order of the quantifiers" (line 879) argues that ★ is injective on ℝ and cites HyperfiniteLengthCategories §2.5 for it; the `*Needs:*` line of 5.27 (line 872) and its sentence in the Dependencies of Layer 5 do not name that section. No cycle arises (5.26, which 5.27 needs, already lists it), so nothing is blocked; but a section's needs are read mechanically, and a Check that rests on an unlisted section is either listed or marked. Add "HyperfiniteLengthCategories 2.5" to the two lines, or say in the Check that the section is used by the Check only.

## N01 — The Check "The germ is not trivial" of 5.23 concludes deep(p, o) ≠ ⊥ without saying which precision o

The nonzero pin i of fleet(p) exists at some precision (a zone is a family of subgroups of pins, one at each precision, and a zone of nonzero dimension is not ⊥); the conclusion holds for the precision of that pin. Saying "for the precision o of i" would make the sentence exact.

## Verified sound

### The previous review, finding by finding

| Previous remark | Result | Repaired passage and how I checked it |
| --- | --- | --- |
| The widening rule of 4.21(a) lost the on-flag case (P2) | repaired | 4.21(a) now reads "a vector u at a chip c lies in widen(X, f) whenever c ∉ f implies u ∈ X" (line 667), which is filed §21(a) of board issue 41812 ("a vector in X whenever its cell is off f lies in widen(X, f)") and the hypothesis `c ∉ f → u ∈ₗ X` of `holds_widen` (OAI26lib line 57 of Amb/Lighthouse/Shallows.lean). The route gained the case split, the route of 4.22(a) names the rule at the step that uses it (compare `seen.mono (fun _ => z.cfg.holds_widen)`, Amb/Lighthouse/DeepChart.lean line 55), the needs line and the Dependencies sentence of 4.21 gained HyperfiniteLengthCategories 2.5, and the plan's statement of 4.21 carries the rule. |
| Six suppliers present only as filed specifications (P2) | settled: answered "not actionable in this package", and the reason holds | The answer was that the suppliers' designs exist with the cited ids and that their acceptance and order are the board's. Read now: ObstructionToMixingPartIII, InterpolationAtRetainedPlaces and InterpolationAtRetainedPlacesPartII have accepted designs on the board's main branch and stand in its merge order; InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartIV and SimultaneousArithmeticRealization are open design submissions. A script read every family citation of this README and checked it against those texts: all 47 cited sections exist under the cited ids and all cited clause letters exist in them (table below). I do not raise the finding again; what remains is one line for the human reviewers and C01. |
| The quantifier Check of 5.27 treated an internal constant as standard (P2) | repaired | The Check (line 879) now says that s.K0 is internal with 10^12 ≤ s.K0 ≼ 1 and need not be ★ of a real, and that the swapped form ∀s ∃K0 holds vacuously. Recomputed: for s.K0 = ★(10^12) take K0 = 10^12 + 1, for s.K0 = ★(10^12 + 1) take 10^12, for s.K0 = ★(10^12) + ε take either; each has 10^12 ≤ K0 and s.K0 ≠ ★K0, so the implication is true whatever its conclusion. `Delivered` in Amb/Delivered.lean (OAI26lib lines 18–22) has the order ∃ K0 : ℝ, … ∀ s : Soundstage, s.K0 = ★(K0) → …, and Part II §1.1(b) of the accepted design has K0 ∈ ℝˢ with 10^12 ≤ K0 ≼ 1. The plan carries the same text. |
| Small correction: the zero-pin Check of 5.23 did not exclude the germ ⊥ | repaired | The Check (line 776) now takes a nonzero pin: field (12) at X = Fl reads False ⟺ True along ⊥ (field (10) gives raft(Fl) = ⊥), so Fair fails for ⊥. Fields (10) and (12) read at RestrictionSpacesOfStationsPartVI §1.2: "hot(Fl) = ⊥" and the colour equivalence. See N01 for the precision. |
| Format note: board-supplier citations without the section sign | answered as disputed; not raised again | The Conventions declare which suppliers are written without the sign, and those suppliers are still board designs that the section check cannot read. I did not rerun the repair's probe. |

Pattern search for the repaired defects in the rest of the text: no other clause turns a filed implication into a conjunction in the seven filed sections I re-read in full beside §21 (below); no other Check or route claims that an internal parameter is the image of a standard one; no other Check tests a filter property at the pin 0 as evidence against ⊥ (the Check "The zero pin" of 4.20 claims consistency only).

### Family citations resolved at the suppliers' designs

Accepted designs are read on the board's main branch; submissions at the heads of their board pull requests (Part III at b925a9e, Part IV at 669f573, SimultaneousArithmeticRealization at 82ffd1f, with the same five headings at the two competing submissions d96a925 and 0a2018a).

| Supplier (state) | Cited sections, all found | Clauses read for content |
| --- | --- | --- |
| InterpolationAtRetainedPlaces (accepted design) | 2.7, 3.14, 5.16, 5.17 | 2.7(a) x ≤ log side(x), residues determine integers closer than d; 2.7(b) log #α ≤ #I·(x + 2) for x ≥ 0; 5.16(a) hearing a dual; 5.16(d) the two played-ray implications with t·c.b ≤ e·μ and e·μ ≤ t·c.a |
| InterpolationAtRetainedPlacesPartII (accepted design) | 1.1–1.3, 1.9, 2.15, 3.17–3.19, 5.28–5.34 | 1.1(b) soundstages, K0 ∈ ℝˢ; 5.28 OffBook, master = bar², fold = fader^(−10), n·fold ≥ fader^10 + 1 |
| InterpolationAtRetainedPlacesPartIII (open submission) | 2.10, 3.11, 3.12, 4.15, 4.16, 4.18, 4.19, 5.20–5.26 | 2.10(c) top(v, r); 3.11(b), (c), (e) Premiere, (f) Delivered; 3.12(b) Virtuosity(P); 5.22(a) Bare, (b) the image law; 5.26(a) boat(p, k), (b) Launch, (c) Ledger |
| InterpolationAtRetainedPlacesPartIV (open submission) | 1.3, 2.6, 2.11, 3.13, 4.15–4.17, 5.26 | 2.6(d) Strip x gives Size x; 5.26 Guard under PrismAPI, WAPI and OffBook |
| SimultaneousArithmeticRealization (open submissions) | 2.8, 2.9, 3.15, 4.16, 4.17 | headings and clause letters (e), (a), (a) |
| ObstructionToMixingPartIII (accepted design) | 6.21 | (b) Veto(L, e, S); (d) the goal; the theorem NeedsSampling ⟹ goal |

The three names the Conventions say Part III writes otherwise (bare for plain, top(v, r) for roof, Ledger for Hall) are as its submission has them.

### Source sample

All fifteen sampled targets were read against OAI26lib at commit 25d68c0 (Amb = lean/OAI/NumberTheory/EllipticRank/Ambient, RC = lean/OAI/NumberTheory/RankCircuits). No locator is flagged unverified by the author. Six files cited for 4.22 were not yet in the cache and were fetched through the sources service under the existing key; the manifest is unchanged.

| Target | Declarations opened | Hypotheses and statement compared |
| --- | --- | --- |
| 1.1 | Amb/Marina/Sounding.lean `Stops`, `stopMass`, `taper`, `Focus`; Klaxon.lean `Port`, `scanTime`, `quay`, `charge`, `klaxon`, `alarmFee`, `klaxon_pull`, `klaxon_shift`, `klaxon_additive`, `klaxon_bounded`; Baffle.lean `Baffled`; RC/Rectangle/Probe/Pays.lean `rate`, `Pays`, `free`, `smaller`, `enlarge`, `chain`, `gratis`, `Attest`, `attest`, `Checks`, `Checks.implies`, `Checks.probe` | Focus has the three fields injective, box ≤ e^w, type s(j); Pays quantifies over every spectator; `add` and `relax` need no flow laws, `free`, `smaller`, `enlarge`, `chain` do; `attest` and `implies` need Probing; Checks has exactly the two clauses of 1.1(d); Baffled quantifies over attested worlds, positive cells, faces and all g. |
| 1.3 | Baffle.lean `pay_probe`; Doppler.lean `pay_row`, `ray_step`, `ray_tune`, `tune` | Flow laws and Probing; 0 ≤ μ; hits at m − 1 with 0 and at m with −μ; cost k.mass·(b.mu·μ). `tune`: frame of the scanner is the chart's, fit at h, floor ≤ X ≤ Y, scan at Y pays scan at X. |
| 1.4 | Anechoic.lean `anechoic` | Laws, WAPI, an estate, finite T and I, every real w; the three conclusions, Baffled for every p, v and j. |
| 1.6 | Sounding.lean `Sounding`; Soundings.lean `sounding`; Quayside.lean `quayside` | `Sounding` under WAPI: Laws, an estate, 0 ≤ w, Focus, Fl ≤ X, both bounds with 8 and w + 8, X ⊓ O^I in the second charge. `quayside` needs Laws only and the baffles, as 1.6(a) says. |
| 2.7 | Amb/Marina/DialPrice.lean `dialFee`, `earshot`, `fee`, `Bonus`, `earshot_add`, `meter`, `bonus_le` | dialFee = (Σ_v wt·a v)/Z; earshot 0 off the primes, else shift by the depth, retime by n, pull back along code∘call; `meter` needs p a prime of P, x plain and a good world. |
| 2.10 | Amb/Tide/Tonnage.lean `laneFactor`, `tonnage`, `dialScan`, `stopMass`, `taper`, `dial_charge`, `weighing` | The four identities of (a); `weighing` under WAPI, Laws, an estate, 0 ≤ w, Focus of the broadcast, p a prime, Fl ≤ X, both displayed bounds term by term. |
| 2.11 | Amb/Marina/Humming.lean `delta`, `diffSong`, `Audible`, `sing_le`, `clear`; Amb/Tide/Bullhorn.lean `bull`, `audible`, `horn_on`; Amb/Tide/Rigging.lean `halyard`, `braces`, `focus_halyard`, `focus_braces` | `clear` needs OffBook and a feed; `audible` needs curtained, print within tix and the +4 margin for every path; the halyard needs span 0 off the path a. |
| 3.12 | Amb/Marina/Mayday.lean `Cued`, `flood`, `mute`, `meter`, `Bonus`, `mute_le`, `mute_add`, `mute_tap`, `flood_combine`, `Cued.combine`, `muted_meter`, `bonus` | Validity of t and u where (b) has it; `muted_meter` and `bonus` need p in the menu; the file has neither OffBook nor PrismAPI in scope, as the Conventions say of 3.12. |
| 3.13 | Amb/Tide/Floodgate.lean `Lineup`, `Focus`, `siren`, `lock`, `valid_siren`, `lock_legal`, `lock_le`, `lock_digit`, `lock_meter` | PrismAPI and hyperfinite I; OffBook for (a), (b); `lock_digit`: j ≤ K_p and w + 2 ≤ n·fare(p, j); `lock_meter` omits OffBook and takes WAPI, provisions, 0 ≤ w, Focus, Fl ≤ X, no Cued. |
| 4.17 | Amb/Radio/Bridgehead.lean `Session`, `Silent`, `silent_zero`, `silent_add`, `Access`, the `Preorder` and `IsDirectedOrder` instances, `prod`, `silent_stereo`, `reaches` | b ≤ d is "d accesses b"; Access has the three fields of (a); no PrismAPI. |
| 4.18 | Amb/Radio/Shortwave.lean `specimen`, `cell`, `Sees`, `pigment`, `filter`, `sees_silent`, `Access.truth` | The filter is built with no properness assumption; `truth` under OffBook, hyperfinite I, p in the menu, Fl ≤ X. |
| 4.21 | Amb/Lighthouse/Shallows.lean `Dry`, `dry_empty`, `Dry.union`, `widen`, `le_widen`, `holds_widen`, `dry_widen`; ChannelBuoy.lean `deep`, `deep_sonar`, `Safe`, `deep_safe`; Graves.lean `Safe`, `safe_charge` | See the first row of the table above; `dry_widen` needs multiple(I) moderate and a dry flag; `safe_charge` is the bound 2·trim + 3·err; `deep_safe` needs OffBook. |
| 4.22 | Amb/Lighthouse/DeepChart.lean `deep_raft`, `deep_raft₂` and the general lemma before them; Beam.lean `letter`, `beam`; Letterhead.lean `letter`; Coriolis.lean `post`; WheelTurn.lean `masked`, `post`; Daymark.lean `monochrome`; Beacon.lean `duplex` | (a) OffBook, Starry, WAPI, provisions, p in the menu; (b) card sound, s.b ≤ bar, Note, the pen condition, the three conditions on Y, no WAPI; (c) WAPI, provisions, s live or plus; (d) s live, CheapB, no WAPI. As the header of 4.22 says. |
| 5.23 | Amb/Lighthouse/CastOff.lean `flotilla`, `fair`, `launch` | The twenty fields in the order of RestrictionSpacesOfStationsPartVI §1.2, each given by the section the table of 5.23 names: `hot_le`, `hotPair_le`, `hot_sea` (6, 7, 10), `dim_hot`, `dim_hotPair`, `hot_earth` (8, 9, 11), `color_iff`, `pair_color_iff` (12, 13), `color_add`, `color_track`, `color_prune` through `deep_sonar` (14, 17, 18), `hot_roll` (15), `clears` (16), `monochrome`, `duplex` (19, 20). |
| 5.25 | Amb/Foyer/CurtainCall.lean `CurtainCall`, `piece`, `ready`, `gauges`, `axis`, `solo`, `soloEar`, `v_dim`, `chorus`; Refreshment.lean `restrict_roof`, `sync_roof`, `rooted`, `watered_mid` | (a) and (b) for every showpiece, without PrismAPI; `watered_mid` takes an air with AirPage and Sale at (mid, big); (d) the five clauses, for widths of raw(v). |

Also read for the headlines: Amb/Perform.lean `perform` (PrismAPI, WAPI and the six hypotheses, in the README's order), Amb/Foyer/Schedule.lean `virtuosity`, `schedule`, Amb/Tide/Deadweight.lean `Laden`, `cargo`, `weight_flood`, `lock_sea`, `weight_lock`, `lock_earth`, and Amb/Tide/Delay.lean `delay_lo`, `delay_hi`.

Manuscript locators, read in OAI26TSF: Definition 8.13 (p. 173), Section 8.3 (p. 184), Section 8.7 (p. 219), Theorem 15.1 (p. 399), Section 15.1.5 (p. 402), Definition 15.15 (p. 403), Section 15.2 (p. 406), Section 15.2.2 (p. 414); in OAI26BSD: Definition 3.42 (p. 63). Each heading stands on the page named.

### Adversarial pass

The rows cover the sampled targets, the four headlines and the repaired passages. For the sections outside the sample I relied on the previous round's table, whose rows carry computed values.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 taper, Pays, chain rule | one stop [−1, 1], I a point, K = ℚ; T empty; chain t, a, b | taper = 0.707107·1·1; empty sum 0. Chain: rate(t+y+b) ≤ rate(a+(t+y)+b) ≤ rate(a+t+y) + s ≤ rate(t+y) + r + s, the first step by monotonicity. Pays(0, u, r) at y = 0: rate(u) ≤ rate(0) + r = r, with Q(v, s, 0) = 0 among the flow laws (PressureLawsAndTaggedPackets §1.8) | true; the chain rule needs the flow laws, as stated | none |
| 1.3(a) | m = 0, m = 1; μ_b = 1/2, mass = 0.707107, μ = 1 | natural subtraction: 0 − (0 − 1) = 0, 1 − 0 = 1; costs 0 and ≤ 0.353553 against the bound 0.353553 | true | none |
| 1.4 | w = 1; w = −1; floor in place of ceiling | (log 3)/√2 = 0.776836 ≥ 0.707107; side(−1) = 1, ent 0 ≥ −0.707107; (log 2)/√2 = 0.490129 < 0.707107 | true; the ceiling is needed | none |
| 1.6 (headline) | the two chains of the route; X = Fl | first: (w + 3)·taper − ent(y) ≤ 3·taper ≤ 8·taper; second: 2(w + 3) − w = w + 6 ≤ w + 8; at X = Fl the bound needs ent(x) ≤ (w + 8)·taper, and Focus gives (w + 2)·taper by Part I §2.7(b) | true, slack 5·taper and 2·taper | none |
| 2.7 | K quadratic, a ≡ 1; p outside P | 2·(1/2)·1/Z = 1/Z; earshot 0, fee 0. Bonus at the spectator 0: rate(e_t + e_u) ≤ rate(e_t), so fee(t + u) ≤ fee(t) | true | none |
| 2.8(b) against Part I §5.16(d) | direction of the two bonuses | t·c.b ≤ e·μ and hearing at h − t give hearing of u^e·r at h: the delayed siren pays the siren at time(d)^*X when a·n·b ≤ d·μ; the converse clause gives the other bonus when d·μ ≤ a·n·a | directions agree with `delay_lo`, `delay_hi` | none |
| 2.10 | bar = 3, n = 5, E = 7, y = 1.3 | 2·3·5·1.3/(7·5) = 1.114286 = 2·3·1.3/7 | true | none |
| 2.11(b) | ω = 0 with k = 6 and k = 5 | 4 ≤ 4.158883; 4 > 3.465736, so the margin fails at k = 5 | the +4 margin separates | none |
| 3.12(d) | t = 0; the dimension argument | mute(0) = flood, meter(0) ≈ 0: val 0 ≈ 0; mute(t + u) ≤ mute(t) of no smaller dimension, so equal, so mute(t) ≤ mute(u) | true | none |
| 3.13(b) | p = 2, w = 0, j = 3 and j = 2 | 2 ≤ 2.079442; 2 > 1.386294 | threshold as stated | none |
| 3.14 (headline) | X = Fl, X = O^I; the error terms | S·vol(Fl, Fl) = 0 with lock = ⊥; at O^I, L ≈ F. (rangeLog(master) + 8)/n = master − fold + 8/n ≈ master since fold = fader^(−10) and 1/n are tiny; rangeLog(master) + 2 = n·master − n·fold + 2 ≤ n·master as n·fold ≥ 2 | true | none |
| 4.17 | b ≤ b; prod(b, d) against b | Access(b, b, id); silence of prod at stereo(t, 0) is (b silent at t) ∧ (d silent at 0) = b silent at t | directed, nonempty once a session exists | none |
| 4.18(a) | a = 0; two silent commands | the set of all trials; the set of a + u lies in both | a filter, ⊥ allowed | none |
| 4.21(a) (repaired) | c ∈ f, X_c = 0, u = 1; c ∉ f, u ∉ X_c; f = ∅ | premise true (antecedent false), widen_c = ⊤ ∋ u; premise false, widen_c = X_c ∌ u, so the premise cannot be dropped; widen(X, ∅) = X | true in both cases | none |
| 4.21(c), (e) | ℓ = 1/2, t = 1/10, e = 1/100; a stamp that does not ring, ell = 0.15 | 0.51 − 0.28 = 0.23 = 2t + 3e; 0.15 + 0.01 = 0.16 ≤ 0.23 | true, sharp in the first case | none |
| 4.21(d) | 𝒟 = ∅; 𝒟 = {∅} | no set at all; the family is F | ∅ ∈ 𝒟 is needed | none |
| 4.22(a) (route) | a pixel on f with color(i) ∉ X; a pixel off f with color(i) ∈ X | on f: color(i) ∈ ⊤ = Y_cell; off f: color(i) ∈ X_cell = Y_cell | the widening rule gives membership in Y at both | none |
| 4.22(c) | r = 1, e = 0 | pen(U^(0)) = 1, Note(s, 1, 1); color(i) − color(0) ∈ ghost(s) ⊔ Fl with color(0) ∈ Fl | hypotheses of (b) met | none |
| 5.23 (headline) | germ ⊥ with i ≠ 0 and with i = 0 | field (12) at Fl: False ⟺ True, fails; True ⟺ True, no test | ⊥ excluded by a nonzero pin only | N01 |
| 5.25(d) | r = solo; r = big | 1·res x; res(Ej_12)·res x = unit·res x | dimension clause consistent | none |
| 5.27 (headline, repaired Check) | s.K0 = ★(10^12), ★(10^12 + 1), ★(10^12) + ε | see the first table | ∃K0 ∀s is the content | C02 |

Context and generality: no statement is narrowed to a subclass of primes, p = 2 is exercised in 2.9 and 3.13, and the general clauses 4.20(f), 4.21(d), (e) carry nonemptiness, directedness, finiteness of the measure and measurability explicitly.

### Duplication, ownership and the pinned libraries

Mathlib declarations opened at the pin: `Filter.inter_mem`, `Filter.map`, `Filter.bind` (Mathlib/Order/Filter/Defs.lean), `Filter.atTop` (Mathlib/Order/Filter/AtTopBot/Defs.lean), `Filter.atTop_neBot` (Mathlib/Order/Filter/AtTopBot/Basic.lean), `Filter.eventually_const`, `Filter.eventually_congr` (Mathlib/Order/Filter/Basic.lean), `Filter.eventually_map`, `Filter.eventually_bind` (Mathlib/Order/Filter/Map.lean), `IsDirectedOrder` (Mathlib/Order/Directed.lean), `MeasureTheory.measureReal_sdiff` (Mathlib/MeasureTheory/Measure/Real.lean; hypotheses s₂ ⊆ s₁, s₂ measurable, μ s₁ finite, as 4.21(e) has them), `Chebyshev.tendsto_theta_div_atTop` (Mathlib/NumberTheory/LSeries/WeakPNT.lean). `Filter` has no properness field, which 4.18(a) and 4.20(f) rely on.

Searches of the roadmaps on main and at the open heads for the alarm, the alarm fee, the sonar, the deep filter and the payment relation found no other owner. In the designs of the family's other parts and of the suppliers read above, none of Pays, radios, klaxon, earshot, dialFee, Baffled, Focus, sonar, widen, Safe, Laden, SpanIso, Relay, Audible, halyards, engagements, curtain calls or tonnage is stated; Part I uses the scanner's rebate inside a route and names the payment file as a locator only. No second copy of this roadmap exists on main; no open pull request changes it, drops an id it cites or defines one it relies on.

Overlap check: read RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStationsPartV, GlobalAndLocalRegisters, RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartII (the lists of roadmaps on main and by results are empty); Fair, boats and Regatta are owned by RestrictionSpacesOfStationsPartVI, which says it proves fairness for no boat; lands, volumes and pens by RestrictionSpacesOfStationsPartV; commands and the mute by GlobalAndLocalRegisters; nothing is owned twice.

### Supplier order

Dependency check:

    candidate: InterpolationAtRetainedPlacesPartV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartVI (the intake inserts it when its design is accepted)
    depcheck: 153 roadmaps, 806 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (pull request 8982 at 63c359e); PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (pull request 8422 at 9924448); RestrictionSpacesOfStationsPartIV (pull request 9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (pull request 9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (pull request 8425 at aa68aba); GlobalAndLocalRegisters (pull request 9167 at e7d3cee); RestrictionSpacesOfStations (pull request 9131 at 6d21986); RestrictionSpacesOfStationsPartII (pull request 9230 at c369113); RestrictionSpacesOfStationsPartVI (pull request 9166 at befb4d3); RestrictionSpacesOfStationsPartIII (pull request 9112 at cd41dea)
    sections: 0 finding(s) against 388f2c8305a8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD and no CYCLE line. The checkout this check ran in has a merge order without the three suppliers accepted since; on the board's main branch they stand after RestrictionSpacesOfStationsPartVI, so this roadmap is placed after them. The plan declares no supplier addition (`gaps` is empty), the README has no gap and no "must provide" line, and every section has a needs line, a status and a locator. Supplier clauses read at the open heads for the Checks: PressureLawsAndTaggedPackets §1.8 (the cost of the empty test is 0, costs are nonnegative), RestrictionSpacesOfStationsPartV §1.6(f), (h) (vol(Fl, O^I) ≈ 2·bar·multiple(I)·bar², so 2·bar³ on the lanes), RestrictionSpacesOfStationsPartVI §§1.1 and 1.2.

### Form, headlines and downstream use

This is a design: there is no `Suggested.lean`, so no theorem to probe and no import to check. Elaboration: not available (this lane does not elaborate). The headlines are the sounding (1.6), the weight of a lock (3.14), the fair boat (5.23) and the performance (5.27); their carriers are not at the pins, and the package will have to name each in its module docstring as not statable or state it with the few definitions that allows. The layers are named by their mathematics and their order is forced: 1.6 → 2.10 → 3.13 → 3.14 → 3.16 → 4.20 → 4.22 → 5.23 → 5.24 → 5.27 on the needs lines. No machine path, no pull-request number, no process word and no LaTeX delimiter occurs in the README, the plan or the manifest.

Downstream use: the performance (5.27(c)), 9 clauses: PrismAPI and WAPI → PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9 and PressureLawsAndTaggedPackets §2.1; the goal → ObstructionToMixingPartIII §6.21(d); Audience, Hospitality, Uniform(K0) → SimultaneousArithmeticRealization §§3.15(e), 4.16(a), 4.17(a) (open submission); Ready → HyperfiniteLengthCategoriesPartV §1.2(d); a delivery → GlobalAndLocalRegisters §5.15(d); Delivered, Premiere, the premiere theorem → InterpolationAtRetainedPlacesPartIII §§3.11(e), (f), 3.12(c) (open submission); soundstages → InterpolationAtRetainedPlacesPartII §1.1(b); the hall's four fields → RestrictionSpacesOfStationsPartVI §5.31, InterpolationAtRetainedPlacesPartIV §§2.11, 5.26 (open submission) and 5.23(b); Virtuosity → 5.27(a).

Downstream use: Fair of the boat of a coloured printing (5.23(a)), 7 clauses: Fair and its twenty fields → RestrictionSpacesOfStationsPartVI §1.2; boat(t, k), Launch → InterpolationAtRetainedPlacesPartIII §5.26(a), (b); runs, OffBook, provisions → InterpolationAtRetainedPlacesPartIII §5.21, InterpolationAtRetainedPlacesPartII §§5.28, 2.15; Starry, Colored → InterpolationAtRetainedPlacesPartIII §§5.24(b), 5.25(b); fleet and rafts → 3.15, 3.16; the germ → 4.21, 4.22; the field proofs → the table of 5.23.

Downstream use: the weight of a lock (3.14(b)), 6 clauses: Laden → 3.14; lock → 3.13; lands, Fl, O^I, vol → RestrictionSpacesOfStationsPartV §§1.2, 1.6; hyperfinite types and dimensions → HyperfiniteLengthCategories §2.4, HyperfiniteLengthCategoriesPartIII §2.7; provisions → InterpolationAtRetainedPlacesPartII §2.15; the meter bounds → 3.13(c), from 2.10(b) and 1.6(b).

### Filed text

Compared with the filed text of board issue 41812: §§1, 3, 4, 6, 7, 10, 11, 12, 13, 17, 18, 21, 22, 23, 25 and 27 clause by clause this round, with their hypotheses, letters and statuses; the other eleven sections were compared in the previous round, whose ledger found them carried, and no repair touched them. §21(a) is carried again as filed. The end goal of the filed "Why it matters for the library" (zeros on the line Re s = 1, rank equal to the order of vanishing, finiteness of Tate–Shafarevich groups, with the three roadmaps named) opens the Summary. The class argument PrismAPI, which the filed scope paragraph names as an instance argument of the headline, is written out in 5.23 and 5.27(a), (b), as `fair`, `virtuosity` and `schedule` have it.

Filed text: 27 sections compared (16 this round, 11 by the previous round's ledger); departures: none

## Beyond the filed text

As listed in the previous round and unchanged: 1.6(c), 3.15(e), 4.20(f), 4.21(d)–(e), 5.23(c), 5.27(d) and the Checks. This round's repair added the case split in the route of 4.21(a), the clause naming the widening rule in the route of 4.22(a), the declaration names on the locator line of 4.21, the two rewritten Checks, and the Conventions bullet on three names of Part III. Each is checked above.

## Copyright, licences and scope

Twenty-two passages were put beside their sources: the fifteen sampled statements against the declarations and docstrings at their locators, the routes of 1.6(b), 3.14(b), 4.21(c) and 4.22(a) against the proof terms, and the three manuscript comparisons of 1.4, 5.23 and 5.27 against OAI26TSF. The library's docstrings are one-line labels and none recurs in the README; the statements share only what the mathematics forces (names of declarations, formulas). The README's five layers cut across the library's folders (Layer 2 draws on Marina, Tide and Radio, Layer 4 on Radio and Lighthouse), and OAI26TSF §§8 and 15 have no run of sections matching them. No table, figure or list of examples is taken over.

Source independence: 22 passages compared with 3 sources, none shared; largest share OAI26lib, 27 of 33 section–source links (OAI26TSF 5, OAI26BSD 1); contents compared with the folder arrangement of OAI26lib and with OAI26TSF §§8 and 15: independent.

Research link: The performance and the fair boat are the formal counterpart of OpenAI (2026), OAI26TSF Theorem 15.1, interpolation at all retained places, which the collection's proofs on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups use; this rests on the README's comparisons and on the theorem as read in OAI26TSF.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and of personal mathematics for the unrefereed openai/math sources: Soundings, Deadweight, CastOff and Perform were read there. The field is number theory. Contact with Mathlib is the filter and measure calculus; every other carrier comes through named suppliers.

## Not verifiable

- Elaboration, and a build of the source library: not available in this lane. The library was read as text; its proof terms were not rechecked by a kernel.
- The three suppliers that are open design submissions can change before they are accepted; their ids were checked at the heads named above, not at an accepted text.
- The identity taper(stops, I)/E = count·laneFactor(I)/n of 2.10(a) was compared with the library's statement, not recomputed: it rests on the audience and rent identities of InterpolationAtRetainedPlacesPartIII §4.16(a).

Automatic checks set aside as false positives: the ten roadmap names reported as found nowhere among the roadmaps on main and the open roadmap pull requests are board designs or submissions, read as the table above says.

## Source issues

- none

## For the human reviewers

- Three suppliers (InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartIV, SimultaneousArithmeticRealization) are open design submissions, not accepted texts; the last has three competing submissions. All ids cited here agree at the heads read; their acceptance and order are not this package's to settle.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4fd6f1cdbb6ae4de744186c368a5b5348fb01eb1", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
