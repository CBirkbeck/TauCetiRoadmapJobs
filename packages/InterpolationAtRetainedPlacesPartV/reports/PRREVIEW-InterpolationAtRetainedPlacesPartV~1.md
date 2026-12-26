# Review of InterpolationAtRetainedPlacesPartV (pull request #9376 at 8fe845a)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, and it concerns supply, not mathematics. Three hypotheses of the headline 5.27(c), and the theater of every scenery, are defined in SimultaneousArithmeticRealization, which has no accepted text in any place this roadmap may take a supplier from (R01). I found nothing false. The fifteen sampled sections and the four headlines agree with the library's declarations at commit 25d68c0, every Check recomputes, the Mathlib-only clauses 4.20(f) and 4.21(d)–(e) prove in Lean at the pin, and nothing departs from the filed text. There are three small corrections and no format note: two sentences of the description, and citations of two family Parts that now have pull requests but are still written without the sign. The humans decide the sequencing behind R01 and have one licence fact to read.

## R01 (P1) — The performance's hypotheses Audience, Hospitality and Uniform(K0), and the theater of every scenery, rest on SimultaneousArithmeticRealization, which this roadmap cannot consume, and no check reads its 11 citations

Three of the six hypotheses of the headline 5.27(c) (line 863) are defined in that roadmap: Audience (its §3.15(e)), Hospitality (§4.16(a)) and Uniform(K0) (§4.17(a)). It also defines:
- the theater of a scenery and the units E and Z (§2.9, used in the Conventions at line 33 and in 2.7 and 2.10);
- the dial bound n ≥ 10^6 (§2.7);
- the Score whose first clause supplies Laws in the routes of 2.11, 3.13, 3.16 and 4.18 (§4.17(a)).

An implementer has no text that fixes what these words mean, or that they will sit at these ids.

How I know:
- SimultaneousArithmeticRealization (Part I) is not on main. No open roadmap pull request adds it: the open ones add only its Parts II–V. The merge order has no line for it, so it is not among the roadmaps this one may consume.
- On the board its package holds a filed text and two design reviews that asked for changes. Its three competing design submissions (TauCetiRoadmapJobs 45010, 45034 and 45053) are open and await review. None is accepted.
- The ids exist in the draft of 45053 (§2.7 dials, §2.9 theaters, §3.15 Audience, §4.16 hospitality, §4.17 scores and uniform fees), but no accepted text fixes them yet.
- The 11 *Needs:* items, in 1.1, 1.4, 2.7, 2.10, 2.11, 3.13, 3.16, 4.18 and three in 5.27, use the unsigned form `SimultaneousArithmeticRealization 2.9` that the Conventions prescribe. The tools read a roadmap name absent from the tree as nothing. So the section check reports nothing, and the merge-order paragraph names nothing for it.

The smallest change touches no statement:
- now, say in the description that this pull request waits for SimultaneousArithmeticRealization and cannot merge before it, and keep it in draft;
- once that roadmap has an accepted design, a place in the merge order before this one and a pull request, write these citations with the section sign, at the ids its text gives.

Stating the notions here would give them a second owner: Parts II–V of that family and InterpolationAtRetainedPlacesPartIII already cite them there.

## C01 — The description calls every roadmap that is not on main and not in its merge-order paragraph a consumer, but six of them are suppliers

The description reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The *Needs:* lines cite these suppliers, none of them on main:
- HyperfiniteLengthCategories and its Parts II, III and V (34 items), which are accepted designs on the board;
- InterpolationAtRetainedPlacesPartIV (11 items), an open pull request (#9382) that the merge-order paragraph does not list;
- SimultaneousArithmeticRealization (11 items, R01).

Text that would be right: "The README also rests on HyperfiniteLengthCategories and its Parts II, III and V and on SimultaneousArithmeticRealization, which are not yet in the repository, and on InterpolationAtRetainedPlacesPartIV (#9382); this pull request merges after them. The other roadmaps the README names only for context or as consumers are not prerequisites."

## C02 — The description says the Lean file states definitions and theorems and builds with `sorry` warnings; it declares nothing

The description says that "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti". It also says that "the targeted Lake build succeeds with `sorry` as the only warning". `Suggested.lean` is a namespace with no declaration, and it elaborates with no message at all. Text that would be right: "`Suggested.lean` declares nothing. None of the four headlines (the sounding, the weight of a lock, the fair boat, the performance) is statable against the pinned Mathlib and Tau Ceti, and its docstring names the carriers each one lacks. It elaborates with no warning."

## C03 — The citations of InterpolationAtRetainedPlaces and InterpolationAtRetainedPlacesPartIV are still written without the sign, although both roadmaps now have open pull requests at which every cited id resolves

The Conventions bullet *Citation form* (line 30) prescribes the bare form `InterpolationAtRetainedPlacesPartIV 4.16` for these two roadmaps. 22 items on the *Needs:* lines, and as many in the Dependencies paragraphs, use it. Written that way, no check looks at them:
- the section check lists neither roadmap among those it read;
- the description's merge-order paragraph omits #9382 (InterpolationAtRetainedPlacesPartIV), which the merge order places directly before this roadmap.

On a copy of the README with the sign added (`InterpolationAtRetainedPlacesPartIV §4.16`), the section check reads both roadmaps at the heads of #9373 and #9382 and reports 0 findings. Write these citations with the sign, and drop the two names from the *Citation form* bullet. HyperfiniteLengthCategories with its Parts, and SimultaneousArithmeticRealization, stay bare until they have pull requests.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 (sampled) | one stop [−1, 1], I a point, K = ℚ; T empty; bar = 0 against bar > 0 | taper = 0.707107, 0; index q^(#I·k_A·8·beat·n_K); bar = 0 gives k_A = beat = 0, C(0,0) = O, charge 0 | holds; library Stops/taper/Focus/quay/charge/klaxon (+ klaxon_retime in Tide/Siren) same | none |
| 1.1(d) rules | Pays(t,0,0); Pays(t,t,0); enlarge, add, chain | t+y+0 = t+y; t+y+t ≤ t+y; library Pays.free/smaller/enlarge/add/chain/sum, Checks.implies same hypotheses | holds | none |
| 1.3 (sampled) | m = 0; X = Y | m − (m−1) = 0 in ℕ, cost 0 ≤ mass·μ_b·μ; library pay_probe charge (m−(m−1))·Λ(scope)·μ; tune needs floor ≤ X ≤ Y | holds | none |
| 1.6 sounding (headline) | w = 0, ent(y) = 0; X = O^I; X = Fl | first bound needs 3·taper, second (w+6)·taper ≤ (w+8)·taper; charge(O^I,O^I) = 0; ent ≤ (w+2)·taper | holds; library Sounding definition identical (constants 8, w+8) | none |
| 2.7 (sampled) | [K:ℚ] = 2, a ≡ 1; p ∉ primes | dialFee = 2·(1/2)·1/Z = 1/Z; earshot 0, 0+y+0 = y | holds; library earshot (shift D, retime n·, pull), Bonus, bonus_le same | none |
| 2.9 Checks | w = 0, p = 2, j = 3; w = 1, j = 2 | 2 ≤ 2.079442, differences ≤ 2 < 8; 3 > 1.386294, −2 ≡ 2 mod 4 | holds; hypothesis needed | none |
| 2.10 (sampled) | [K:ℚ] = 2, unweighted dial | 2·(1/2)·2·bar·n·y/(E·n) = 2·bar·y/E against 4·bar·y/E | holds; library dialScan, weighing same constants | none |
| 2.11 (sampled) | ω = 0, k = 6 | 4 ≤ 4.158883; log(2e) = 1.693147; library audible needs n(span − fold) + 4 ≤ n·width | holds | none |
| 3.13 (sampled) | p = 2, j = 3, w = 0; j = 2 | 3·log 2 = 2.079442 ≥ 2; 1.386294 < 2; lock_meter omits OffBook, as 3.13(c) says | holds | none |
| 3.14 weight of a lock (headline) | X = Fl, X = O^I; error terms | (n(master − fold)+8)/n = master − fold + 8/n ≈ master; n·fold ≥ fader^10 + 1 ≥ 2 | holds | none |
| 3.15 (sampled) | f = id; f killing a pin | SpanIso(X, id, X); dim drops; library SpanIso onto+dim, act/lift/inj/dim_image/mem/prod | holds | none |
| 3.16 (sampled) | X = Fl; X = O^L | vol(Fl,Fl) = 0 and raft ⊥; vol(Fl,O^L) ≈ 2·bar³ with bar = v(R) ≥ 2, so ≥ 16 | holds; raft₂ at O^(L⊔L) derived, not in Raft.lean, as Conventions say | none |
| 4.17 (sampled) | Access(b, b, id); two sessions | access_id; preorder b ≤ d := ∃f, Access(d,b,f); prod above both; reaches = eventually_ge_atTop | holds | none |
| 4.18 (sampled) | command 0; a + u | univ from 0; sees_add; Truth with OffBook, HFinite, Has p, Fl ≤ X | holds | none |
| 4.20(f) (sampled) | ι empty; ι = {a, b} antichain | atTop = ⊥, True ⟺ False; Ici a ∩ Ici b = ∅; Lean probe proves (f) via eventually_bind, eventually_congr, eventually_const | holds; both hypotheses needed | none |
| 4.21(d)–(e) | 𝒟 = {∅}; ℓ = 1/2, t = 1/10, e = 1/100 | family = F; 0.51 − 0.28 = 0.23 = 2t + 3e; Lean probe proves (d), deep ≤ F, (e) | holds | none |
| 5.23 fair boat (sampled, headline) | twenty fields of RestrictionSpacesOfStationsPartVI §1.2; germ ⊥ | table matches CastOff.fair field by field; nonzero i in fleet fails field (12) at Fl along ⊥ | holds | none |
| 5.24 (sampled) | h = t | stitch(plates t, t) = t (RestrictionSpacesOfStationsPartVI §1.3 Check); stitch_colored keeps sale, ev_card, br_card, cart, guard_MM | holds | none |
| 5.25 (sampled) | big rack; solo rack | dim Π = res(Ej_12)·res x = unit·res x; solo unit = res 1 = 1; library v_dim, chorus | holds | none |
| 5.26 (sampled) | solo voice | spliceEar_solo = id; resonate∘splice = id derived (not in Splice.lean, Conventions say so) | holds | none |
| 5.27(c) performance (headline) | library perform; swapped quantifiers | perform [PrismAPI] [WAPI] Goal, Audience, Hospitality, ∃K0 ≥ 10^12 Uniform, Ready, Delivery; s.K0 = ★10^12, K0 = 10^12 + 1 vacuous | holds; hypotheses (ii)–(iv) unowned in any text | R01 |

Downstream use: the performance 5.27(c) (consumed by RestrictionToSynchronizedIntervalsPartVIII's production theorem, verified in EllipticRank/Production.lean), 9 clauses: PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7; WAPI → PressureLawsAndTaggedPackets §2.1; goal → ObstructionToMixingPartIII §6.21(d); Audience → SimultaneousArithmeticRealization §3.15(e), no text (R01); Hospitality → §4.16(a), no text (R01); Uniform(K0) → §4.17(a), no text (R01); Ready → HyperfiniteLengthCategoriesPartV §1.2(d) (accepted design); delivery → GlobalAndLocalRegisters §5.15(d); Delivered → InterpolationAtRetainedPlacesPartIII §3.11(f) (soundstage InterpolationAtRetainedPlacesPartII §1.1(b), Premiere §3.11(e), Gauges RestrictionSpacesOfStationsPartII §4.18(c), veto ObstructionToMixingPartIII §6.21(b)).

Downstream use: Fair and Launch 5.23(a)–(b) (consumed by RestrictionSpacesOfStationsPartVI §1.2 and the Ledger of InterpolationAtRetainedPlacesPartIII §5.26(c)), 8 clauses: Fair → RestrictionSpacesOfStationsPartVI §1.2; boat → InterpolationAtRetainedPlacesPartIII §5.26(a); Launch → §5.26(b); coloured printing → §5.25(b); provisions → InterpolationAtRetainedPlacesPartII §2.15; OffBook → InterpolationAtRetainedPlacesPartII §5.28 (whose ★Score is SimultaneousArithmeticRealization §4.17(a), R01); Starry → InterpolationAtRetainedPlacesPartIII §5.24(b); buoyant data → RestrictionSpacesOfStationsPartVI §1.1 with 3.15, 3.16(a), 4.21.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.5, 1.6, 1.7, 1.8 and 2.2 | open head | yes (read: 1.8, 2.2; others by heading) | 1.1 Scenes, frames and cells; 1.5 Worlds: hits, quietness, tags and carr; 1.6 Reads, tests and recoverability; 1.7 Flows, contexts, dominance and rebates; 1.8 The flow laws; 2.2 Probing |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 5.10 | open head | yes (heading) | 1.1 Consequences of the flow laws; 5.10 Slope sectors and their mass |
| 1.1 | ActivationOfProjectedProductsPartII §1.2 | open head | yes (heading) | 1.2 Sector types on stations |
| 1.1 | RestrictionSpacesOfStationsPartIV §§1.1 and 2.9 | open head | yes (read: 2.9; others by heading) | 1.1 Relative indices, lengths and gaps; 2.9 Crates |
| 1.1 | RestrictionSpacesOfStationsPartV §§1.1 and 1.2 | open head | yes (read) | 1.1 Atlases, chips and cells; 1.2 Lands |
| 1.1 | InterpolationAtRetainedPlaces 5.16 | open head | yes (heading) | 5.16 Hearing, coefficient modules and blend |
| 1.1 | InterpolationAtRetainedPlacesPartII §1.2 | open head | yes (read) | 1.2 Sceneries |
| 1.1 | SimultaneousArithmeticRealization 2.9 | no text: not on main, no PR, no merge-order line, no accepted design | no | R01 |
| 1.2 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | open head | yes (heading) | 1.1 Scenes, frames and cells; 1.2 The measure Λ, masses and moments |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes (heading) | 5.10 Slope sectors and their mass |
| 1.3 | PressureLawsAndTaggedPackets §§1.5, 1.6, 1.8 and 2.2 | open head | yes (read: 1.8, 2.2; others by heading) | 1.5 Worlds: hits, quietness, tags and carr; 1.6 Reads, tests and recoverability; 1.8 The flow laws; 2.2 Probing |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 5.10 | open head | yes (heading) | 1.1 Consequences of the flow laws; 5.10 Slope sectors and their mass |
| 1.3 | RestrictionSpacesOfStationsPartIV §1.1 | open head | yes (heading) | 1.1 Relative indices, lengths and gaps |
| 1.3 | RestrictionSpacesOfStationsPartV §1.1 | open head | yes (read) | 1.1 Atlases, chips and cells |
| 1.3 | InterpolationAtRetainedPlaces 5.16 | open head | yes (heading) | 5.16 Hearing, coefficient modules and blend |
| 1.4 | PressureLawsAndTaggedPackets §§1.5, 2.1, 2.2 and 2.5 | open head | yes (read: 2.2, 2.5; others by heading) | 1.5 Worlds: hits, quietness, tags and carr; 2.1 The world rules; 2.2 Probing; 2.5 Sensors and the pressure laws |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2, 5.10 and 5.11 | open head | yes (heading) | 1.1 Consequences of the flow laws; 2.2 Kits, estates and the theorem; 5.10 Slope sectors and their mass; 5.11 Fresh sector desks |
| 1.4 | ActivationOfProjectedProductsPartII §1.2 | open head | yes (heading) | 1.2 Sector types on stations |
| 1.4 | InterpolationAtRetainedPlaces 2.7 | open head | yes (heading) | 2.7 Boxes of integers |
| 1.4 | SimultaneousArithmeticRealization 2.9 | no text: not on main, no PR, no merge-order line, no accepted design | no | R01 |
| 1.5 | PressureLawsAndTaggedPackets §2.5 | open head | yes (read) | 2.5 Sensors and the pressure laws |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes (heading) | 1.1 Consequences of the flow laws |
| 1.5 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | open head | yes (heading) | 1.1 Decks; 1.2 Rank, entropy, data processing and the |
| 1.5 | ActivationOfProjectedProductsPartII §§1.2 and 1.3 | open head | yes (heading) | 1.2 Sector types on stations; 1.3 Copying and capacity |
| 1.5 | InterpolationAtRetainedPlaces 2.7 | open head | yes (heading) | 2.7 Boxes of integers |
| 1.6 | PressureLawsAndTaggedPackets §§2.1, 2.2, 2.3 and 2.5 | open head | yes (read: 2.2, 2.3, 2.5; others by heading) | 2.1 The world rules; 2.2 Probing; 2.3 Grading; 2.5 Sensors and the pressure laws |
| 1.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes (heading) | 2.2 Kits, estates and the theorem |
| 1.6 | RestrictionSpacesOfStationsPartIV §1.1 | open head | yes (heading) | 1.1 Relative indices, lengths and gaps |
| 1.6 | RestrictionSpacesOfStationsPartV §§1.1 and 1.2 | open head | yes (read) | 1.1 Atlases, chips and cells; 1.2 Lands |
| 1.6 | InterpolationAtRetainedPlaces 5.16 | open head | yes (heading) | 5.16 Hearing, coefficient modules and blend |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | open head | yes (heading) | 1.6 Reads, tests and recoverability |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes (heading) | 1.1 Consequences of the flow laws |
| 2.7 | GlobalAndLocalRegisters §§2.6, 3.9 and 3.10 | open head | yes (heading) | 2.6 Good worlds and evaluation; 3.9 Bundles, capacity, cost and entropy re; 3.10 Namings, commands and clearness |
| 2.7 | SimultaneousArithmeticRealization 2.9 | no text: not on main, no PR, no merge-order line, no accepted design | no | R01 |
| 2.7 | InterpolationAtRetainedPlacesPartII §1.3 | open head | yes (heading) | 1.3 Programs and productions |
| 2.7 | InterpolationAtRetainedPlacesPartIII §5.20 | open head | yes (heading) | 5.20 Panels and cues |
| 2.7 | InterpolationAtRetainedPlacesPartIII §5.22 | open head | yes (heading) | 5.22 Bare reads and the size of images |
| 2.8 | PressureLawsAndTaggedPackets §§1.5, 1.6, 2.2 and 2.5 | open head | yes (read: 2.2, 2.5; others by heading) | 1.5 Worlds: hits, quietness, tags and carr; 1.6 Reads, tests and recoverability; 2.2 Probing; 2.5 Sensors and the pressure laws |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes (heading) | 1.1 Consequences of the flow laws |
| 2.8 | GlobalAndLocalRegisters §3.10 | open head | yes (heading) | 3.10 Namings, commands and clearness |
| 2.8 | RestrictionSpacesOfStationsPartV §§1.1, 1.2, 1.5 and 2.7 | open head | yes (read: 1.1, 1.2, 1.5; others by heading) | 1.1 Atlases, chips and cells; 1.2 Lands; 1.5 Pulses, heights and plays; 2.7 Rods and pens |
| 2.8 | InterpolationAtRetainedPlaces 5.16 | open head | yes (heading) | 5.16 Hearing, coefficient modules and blend |
| 2.8 | InterpolationAtRetainedPlacesPartII §1.5 | open head | yes (heading) | 1.5 Ink and performances |
| 2.8 | InterpolationAtRetainedPlacesPartIII §5.20 | open head | yes (heading) | 5.20 Panels and cues |
| 2.9 | PressureLawsAndTaggedPackets §§1.6, 1.8, 2.2 and 2.5 | open head | yes (read: 1.8, 2.2, 2.5; others by heading) | 1.6 Reads, tests and recoverability; 1.8 The flow laws; 2.2 Probing; 2.5 Sensors and the pressure laws |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes (heading) | 1.1 Consequences of the flow laws |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | open head | yes (read) | 2.9 Crates |
| 2.9 | RestrictionSpacesOfStationsPartV §§1.1 and 1.2 | open head | yes (read) | 1.1 Atlases, chips and cells; 1.2 Lands |
| 2.9 | InterpolationAtRetainedPlaces 2.7 | open head | yes (heading) | 2.7 Boxes of integers |
| 2.9 | InterpolationAtRetainedPlaces 5.16 | open head | yes (heading) | 5.16 Hearing, coefficient modules and blend |
| 2.10 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | open head | yes (read: 2.5; others by heading) | 2.1 The world rules; 2.5 Sensors and the pressure laws |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes (heading) | 2.2 Kits, estates and the theorem |
| 2.10 | SimultaneousArithmeticRealization 2.9 | no text: not on main, no PR, no merge-order line, no accepted design | no | R01 |
| 2.10 | InterpolationAtRetainedPlacesPartIII §4.16 | open head | yes (heading) | 4.16 Seats and quiet songs |
| 2.10 | InterpolationAtRetainedPlacesPartIII §5.20 | open head | yes (heading) | 5.20 Panels and cues |
| 2.10 | InterpolationAtRetainedPlacesPartIII §5.22 | open head | yes (heading) | 5.22 Bare reads and the size of images |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes (heading) | 1.1 Consequences of the flow laws |
| 2.11 | GlobalAndLocalRegisters §§3.10 and 5.13 | open head | yes (read: 5.13; others by heading) | 3.10 Namings, commands and clearness; 5.13 The mill |
| 2.11 | SimultaneousArithmeticRealization 4.17 | no text: not on main, no PR, no merge-order line, no accepted design | no | R01 |
| 2.11 | InterpolationAtRetainedPlacesPartII §3.17 | open head | yes (heading) | 3.17 Flyers |
| 2.11 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 2.11 | InterpolationAtRetainedPlacesPartIII §4.16 | open head | yes (heading) | 4.16 Seats and quiet songs |
| 2.11 | InterpolationAtRetainedPlacesPartIII §4.18 | open head | yes (heading) | 4.18 Released albums, the shortfall and the |
| 2.11 | InterpolationAtRetainedPlacesPartIII §5.20 | open head | yes (heading) | 5.20 Panels and cues |
| 2.11 | InterpolationAtRetainedPlacesPartIII §5.21 | open head | yes (heading) | 5.21 Runs, cables and feeds |
| 2.11 | InterpolationAtRetainedPlacesPartIII §5.22 | open head | yes (heading) | 5.22 Bare reads and the size of images |
| 2.11 | InterpolationAtRetainedPlacesPartIV 1.3 | open head | yes (heading) | 1.3 Radix packing and the entropy of a zip |
| 3.12 | GlobalAndLocalRegisters §§3.10, 5.13 and 5.14 | open head | yes (read: 5.13, 5.14; others by heading) | 3.10 Namings, commands and clearness; 5.13 The mill; 5.14 The plant |
| 3.12 | RestrictionSpacesOfStations §5.18 | open head | yes (heading) | 5.18 Reduction operations |
| 3.12 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | accepted board design | yes (heading) | 2.6 The residue field and the residue map |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (heading) | 2.7 Detection, length, rank–nullity and mo |
| 3.12 | InterpolationAtRetainedPlacesPartIII §5.21 | open head | yes (heading) | 5.21 Runs, cables and feeds |
| 3.12 | InterpolationAtRetainedPlacesPartIII §5.22 | open head | yes (heading) | 5.22 Bare reads and the size of images |
| 3.13 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 3.13 | GlobalAndLocalRegisters §5.14 | open head | yes (read) | 5.14 The plant |
| 3.13 | RestrictionSpacesOfStationsPartV §§1.1, 1.2 and 1.6 | open head | yes (read) | 1.1 Atlases, chips and cells; 1.2 Lands; 1.6 Density and volume |
| 3.13 | RestrictionSpacesOfStationsPartII §1.2 | open head | yes (read) | 1.2 Matrices at a station |
| 3.13 | SimultaneousArithmeticRealization 4.17 | no text: not on main, no PR, no merge-order line, no accepted design | no | R01 |
| 3.13 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 3.13 | HyperfiniteLengthCategories 4.9 | accepted board design | yes (heading) | 4.9 Spaces, laws, plots, legal elements |
| 3.13 | HyperfiniteLengthCategories 4.10 | accepted board design | yes (heading) | 4.10 Legality on internal types |
| 3.13 | InterpolationAtRetainedPlacesPartII §2.13 | open head | yes (heading) | 2.13 The premises |
| 3.13 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 3.13 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 3.14 | RestrictionSpacesOfStations §5.18 | open head | yes (heading) | 5.18 Reduction operations |
| 3.14 | RestrictionSpacesOfStationsPartV §§1.2 and 1.6 | open head | yes (read) | 1.2 Lands; 1.6 Density and volume |
| 3.14 | RestrictionSpacesOfStationsPartII §1.2 | open head | yes (read) | 1.2 Matrices at a station |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | accepted board design | yes (heading) | 1.1 Laws of orders of magnitude |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | accepted board design | yes (heading) | 2.6 The residue field and the residue map |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (heading) | 2.7 Detection, length, rank–nullity and mo |
| 3.14 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 3.14 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 3.14 | InterpolationAtRetainedPlacesPartIII §5.22 | open head | yes (heading) | 5.22 Bare reads and the size of images |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 3.15 | RestrictionSpacesOfStations §§5.17 and 5.18 | open head | yes (heading) | 5.17 Reduction data and gauges; 5.18 Reduction operations |
| 3.15 | RestrictionSpacesOfStationsPartV §§1.6 and 2.9 | open head | yes (read: 1.6; others by heading) | 1.6 Density and volume; 2.9 Walls, the raise, digits, prunings and |
| 3.15 | HyperfiniteLengthCategories 4.9 | accepted board design | yes (heading) | 4.9 Spaces, laws, plots, legal elements |
| 3.15 | HyperfiniteLengthCategories 4.11 | accepted board design | yes (heading) | 4.11 Closure rules of legality |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.4 | accepted board design | yes (heading) | 2.4 Length categories at a scale |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (heading) | 2.7 Detection, length, rank–nullity and mo |
| 3.15 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 3.15 | InterpolationAtRetainedPlacesPartII §5.33 | open head | yes (heading) | 5.33 Cards, cubes and carts |
| 3.15 | InterpolationAtRetainedPlacesPartII §5.34 | open head | yes (heading) | 5.34 Keys |
| 3.15 | InterpolationAtRetainedPlacesPartIII §5.21 | open head | yes (heading) | 5.21 Runs, cables and feeds |
| 3.15 | InterpolationAtRetainedPlacesPartIII §5.23 | open head | yes (heading) | 5.23 Tapped reads |
| 3.15 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 3.16 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 3.16 | GlobalAndLocalRegisters §§3.10 and 5.14 | open head | yes (read: 5.14; others by heading) | 3.10 Namings, commands and clearness; 5.14 The plant |
| 3.16 | RestrictionSpacesOfStations §2.8 | open head | yes (heading) | 2.8 Rolls |
| 3.16 | RestrictionSpacesOfStationsPartV §§1.5, 2.7 and 2.9 | open head | yes (read: 1.5; others by heading) | 1.5 Pulses, heights and plays; 2.7 Rods and pens; 2.9 Walls, the raise, digits, prunings and |
| 3.16 | SimultaneousArithmeticRealization 4.17 | no text: not on main, no PR, no merge-order line, no accepted design | no | R01 |
| 3.16 | HyperfiniteLengthCategories 4.9 | accepted board design | yes (heading) | 4.9 Spaces, laws, plots, legal elements |
| 3.16 | HyperfiniteLengthCategories 4.11 | accepted board design | yes (heading) | 4.11 Closure rules of legality |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | accepted board design | yes (heading) | 2.6 The residue field and the residue map |
| 3.16 | HyperfiniteLengthCategoriesPartIII 1.2 | accepted board design | yes (heading) | 1.2 Signatures |
| 3.16 | HyperfiniteLengthCategoriesPartIII 2.4 | accepted board design | yes (heading) | 2.4 Length categories at a scale |
| 3.16 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 3.16 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 3.16 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 4.17 | GlobalAndLocalRegisters §§3.9, 3.10 and 5.14 | open head | yes (read: 5.14; others by heading) | 3.9 Bundles, capacity, cost and entropy re; 3.10 Namings, commands and clearness; 5.14 The plant |
| 4.17 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 4.17 | HyperfiniteLengthCategoriesPartIII 2.5 | accepted board design | yes (heading) | 2.5 Pins |
| 4.18 | SimultaneousArithmeticRealization 4.17 | no text: not on main, no PR, no merge-order line, no accepted design | no | R01 |
| 4.18 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 4.18 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 4.19 | GlobalAndLocalRegisters §5.14 | open head | yes (read) | 5.14 The plant |
| 4.19 | RestrictionSpacesOfStationsPartV §§1.2, 2.7, 2.8 and 2.9 | open head | yes (read: 1.2; others by heading) | 1.2 Lands; 2.7 Rods and pens; 2.8 Winds: gusts, ballasts, strokes, jibs ; 2.9 Walls, the raise, digits, prunings and |
| 4.19 | RestrictionSpacesOfStationsPartII §1.2 | open head | yes (read) | 1.2 Matrices at a station |
| 4.19 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 4.19 | InterpolationAtRetainedPlaces 5.16 | open head | yes (heading) | 5.16 Hearing, coefficient modules and blend |
| 4.19 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 4.19 | InterpolationAtRetainedPlacesPartIV 3.13 | open head | yes (heading) | 3.13 Benches and late desks |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.15 | open head | yes (heading) | 4.15 Colours at a desk |
| 4.19 | InterpolationAtRetainedPlacesPartIV 4.16 | open head | yes (heading) | 4.16 Colours on a bench |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 4.20 | GlobalAndLocalRegisters §5.14 | open head | yes (read) | 5.14 The plant |
| 4.20 | RestrictionSpacesOfStationsPartVI §1.1 | open head | yes (heading) | 1.1 Pixels, buoyant data and boats |
| 4.20 | RestrictionSpacesOfStationsPartV §§1.2 and 2.9 | open head | yes (read: 1.2; others by heading) | 1.2 Lands; 2.9 Walls, the raise, digits, prunings and |
| 4.20 | RestrictionSpacesOfStationsPartII §1.2 | open head | yes (read) | 1.2 Matrices at a station |
| 4.20 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 4.20 | InterpolationAtRetainedPlacesPartII §5.33 | open head | yes (heading) | 5.33 Cards, cubes and carts |
| 4.20 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.16 | open head | yes (heading) | 4.16 Colours on a bench |
| 4.20 | InterpolationAtRetainedPlacesPartIV 4.17 | open head | yes (heading) | 4.17 Readings along benches |
| 4.21 | RestrictionSpacesOfStations §1.6 | open head | yes (heading) | 1.6 Stamps, slots and cells |
| 4.21 | RestrictionSpacesOfStationsPartV §§1.3, 1.4, 1.6 and 3.10 | open head | yes (read: 1.6; others by heading) | 1.3 The mesh measure, clipping and fogs; 1.4 Integrals of native integrands; the cl; 1.6 Density and volume; 3.10 Rooms, ghosts and berths |
| 4.21 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 4.21 | HyperfiniteLengthCategoriesPartII 1.1 | accepted board design | yes (heading) | 1.1 Laws of orders of magnitude |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.10 | accepted board design | yes (heading) | 4.10 Internal finitely supported measures |
| 4.21 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 4.21 | InterpolationAtRetainedPlacesPartIII §4.15 | open head | yes (heading) | 4.15 Cores, reach and the still bound |
| 4.22 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 4.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 4.22 | RestrictionSpacesOfStationsPartV §§1.2, 2.7, 2.8, 3.10, 3.14 and 3.16 | open head | yes (read: 1.2; others by heading) | 1.2 Lands; 2.7 Rods and pens; 2.8 Winds: gusts, ballasts, strokes, jibs ; 3.10 Rooms, ghosts and berths; 3.14 Exchanging p against U on a berth; 3.16 Notes, taxes and visas |
| 4.22 | RestrictionSpacesOfStationsPartII §1.1 | open head | yes (heading) | 1.1 Widths and live slots |
| 4.22 | RestrictionSpacesOfStationsPartII §1.2 | open head | yes (read) | 1.2 Matrices at a station |
| 4.22 | RestrictionSpacesOfStationsPartII §3.13 | open head | yes (heading) | 3.13 The mask page and the price page |
| 4.22 | RestrictionSpacesOfStationsPartII §5.19 | open head | yes (heading) | 5.19 Plus slots and air |
| 4.22 | HyperfiniteLengthCategoriesPartII 2.6 | accepted board design | yes (heading) | 2.6 The residue field and the residue map |
| 4.22 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (heading) | 2.7 Detection, length, rank–nullity and mo |
| 4.22 | InterpolationAtRetainedPlaces 3.14 | open head | yes (heading) | 3.14 Common denominators and twists |
| 4.22 | InterpolationAtRetainedPlaces 5.17 | open head | yes (heading) | 5.17 Posted tags; dispatch, solo and duo |
| 4.22 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 4.22 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 4.22 | InterpolationAtRetainedPlacesPartIII §5.23 | open head | yes (heading) | 5.23 Tapped reads |
| 4.22 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 4.22 | InterpolationAtRetainedPlacesPartIII §5.25 | open head | yes (heading) | 5.25 The cold contract |
| 4.22 | InterpolationAtRetainedPlacesPartIV 4.17 | open head | yes (heading) | 4.17 Readings along benches |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9 | open head | yes (heading) | 3.7 Witt prisms; 3.8 The prism statement holds; 4.9 Branch kernels, the tag rule and WAPI |
| 5.23 | RestrictionSpacesOfStationsPartVI §§1.1 and 1.2 | open head | yes (read: 1.2; others by heading) | 1.1 Pixels, buoyant data and boats; 1.2 The fairness hypothesis |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.6 | accepted board design | yes (heading) | 2.6 Zones and their lattice |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (heading) | 2.7 Detection, length, rank–nullity and mo |
| 5.23 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 5.23 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 5.23 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 5.23 | InterpolationAtRetainedPlacesPartIII §5.25 | open head | yes (heading) | 5.25 The cold contract |
| 5.23 | InterpolationAtRetainedPlacesPartIII §5.26 | open head | yes (read) | 5.26 The hot contract and the record of the |
| 5.23 | InterpolationAtRetainedPlacesPartIV 2.6 | open head | yes (heading) | 2.6 The width rule and the scope law |
| 5.23 | InterpolationAtRetainedPlacesPartIV 5.26 | open head | yes (heading) | 5.26 The cold-slot theorem |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 5.24 | RestrictionSpacesOfStationsPartVI §§1.3 and 1.4 | open head | yes (read: 1.3; others by heading) | 1.3 Hoisting a printing; 1.4 The statement |
| 5.24 | RestrictionSpacesOfStationsPartII §3.16 | open head | yes (heading) | 3.16 Pages, trials and factories |
| 5.24 | RestrictionSpacesOfStationsPartII §4.18 | open head | yes (heading) | 4.18 Tensor units, universal orders and the |
| 5.24 | RestrictionSpacesOfStationsPartII §5.19 | open head | yes (heading) | 5.19 Plus slots and air |
| 5.24 | InterpolationAtRetainedPlacesPartII §1.1 | open head | yes (heading) | 1.1 Views, stage data and soundstages |
| 5.24 | InterpolationAtRetainedPlacesPartII §1.9 | open head | yes (heading) | 1.9 The canopy |
| 5.24 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 5.24 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 5.24 | InterpolationAtRetainedPlacesPartII §5.32 | open head | yes (heading) | 5.32 Nil sales |
| 5.24 | InterpolationAtRetainedPlacesPartIII §3.11 | open head | yes (read) | 3.11 Showpieces and the target |
| 5.24 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 5.24 | InterpolationAtRetainedPlacesPartIII §5.25 | open head | yes (heading) | 5.25 The cold contract |
| 5.24 | InterpolationAtRetainedPlacesPartIII §5.26 | open head | yes (read) | 5.26 The hot contract and the record of the |
| 5.25 | GlobalAndLocalRegisters §5.13 | open head | yes (read) | 5.13 The mill |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.9, 2.10 and 2.12 | open head | yes (heading) | 2.9 Quotes, clients, carts and the raw sal; 2.10 Synchronised cuts; 2.12 Rooted and watered plates, spans and r |
| 5.25 | RestrictionSpacesOfStationsPartII §3.8 | open head | yes (heading) | 3.8 The section page |
| 5.25 | RestrictionSpacesOfStationsPartII §5.19 | open head | yes (heading) | 5.19 Plus slots and air |
| 5.25 | HyperfiniteLengthCategoriesPartII 5.14 | accepted board design | yes (heading) | 5.14 The collection's sequences of scales; |
| 5.25 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (heading) | 2.7 Detection, length, rank–nullity and mo |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 5.25 | InterpolationAtRetainedPlacesPartIII §2.10 | open head | yes (heading) | 2.10 The concert, the recital and the home |
| 5.25 | InterpolationAtRetainedPlacesPartIII §3.11 | open head | yes (read) | 3.11 Showpieces and the target |
| 5.25 | InterpolationAtRetainedPlacesPartIII §5.21 | open head | yes (heading) | 5.21 Runs, cables and feeds |
| 5.25 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 5.26 | GlobalAndLocalRegisters §5.13 | open head | yes (read) | 5.13 The mill |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 5.26 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.33 | open head | yes (heading) | 5.33 Cards, cubes and carts |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.34 | open head | yes (heading) | 5.34 Keys |
| 5.26 | InterpolationAtRetainedPlacesPartIII §3.11 | open head | yes (read) | 3.11 Showpieces and the target |
| 5.26 | InterpolationAtRetainedPlacesPartIII §4.19 | open head | yes (heading) | 4.19 Sharp masks |
| 5.26 | InterpolationAtRetainedPlacesPartIII §5.20 | open head | yes (heading) | 5.20 Panels and cues |
| 5.26 | InterpolationAtRetainedPlacesPartIII §5.21 | open head | yes (heading) | 5.21 Runs, cables and feeds |
| 5.26 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 5.26 | InterpolationAtRetainedPlacesPartIII §5.25 | open head | yes (heading) | 5.25 The cold contract |
| 5.27 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9 | open head | yes (heading) | 3.7 Witt prisms; 3.8 The prism statement holds; 4.9 Branch kernels, the tag rule and WAPI |
| 5.27 | GlobalAndLocalRegisters §5.15 | open head | yes (read) | 5.15 Yields, zooms, chutes and deliveries |
| 5.27 | RestrictionSpacesOfStationsPartVI §§1.4 and 5.31 | open head | yes (heading) | 1.4 The statement; 5.31 The headline |
| 5.27 | ObstructionToMixingPartIII §6.21 | open head | yes (heading) | 6.21 The veto |
| 5.27 | SimultaneousArithmeticRealization 3.15 | no text: not on main, no PR, no merge-order line, no accepted design | no | R01 |
| 5.27 | SimultaneousArithmeticRealization 4.16 | no text: not on main, no PR, no merge-order line, no accepted design | no | R01 |
| 5.27 | SimultaneousArithmeticRealization 4.17 | no text: not on main, no PR, no merge-order line, no accepted design | no | R01 |
| 5.27 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 5.27 | HyperfiniteLengthCategoriesPartV 1.2 | accepted board design | yes (heading) | 1.2 Observers, nearness, the specification |
| 5.27 | InterpolationAtRetainedPlacesPartII §1.1 | open head | yes (heading) | 1.1 Views, stage data and soundstages |
| 5.27 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 5.27 | InterpolationAtRetainedPlacesPartII §3.18 | open head | yes (heading) | 3.18 Retail |
| 5.27 | InterpolationAtRetainedPlacesPartII §3.19 | open head | yes (heading) | 3.19 Finite menus |
| 5.27 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (read) | 5.28 Working hypotheses |
| 5.27 | InterpolationAtRetainedPlacesPartII §5.32 | open head | yes (heading) | 5.32 Nil sales |
| 5.27 | InterpolationAtRetainedPlacesPartIII §3.11 | open head | yes (read) | 3.11 Showpieces and the target |
| 5.27 | InterpolationAtRetainedPlacesPartIII §3.12 | open head | yes (read) | 3.12 The premiere |
| 5.27 | InterpolationAtRetainedPlacesPartIII §5.26 | open head | yes (read) | 5.26 The hot contract and the record of the |
| 5.27 | InterpolationAtRetainedPlacesPartIV 2.11 | open head | yes (heading) | 2.11 The sections theorem |
| 5.27 | InterpolationAtRetainedPlacesPartIV 5.26 | open head | yes (heading) | 5.26 The cold-slot theorem |

- Source locators: the 9 manuscript locators (OAI26TSF Definition 8.13 p. 173, §8.3 p. 184, §8.7 p. 219, Theorem 15.1 p. 399, §15.1.5 p. 402, Definition 15.15 p. 403, §15.2 p. 406, §15.2.2 p. 414; OAI26BSD Definition 3.42 p. 63) read at their pages, markers equal to printed pages; all 120 declaration names of the 27 Locators lines found in 83 cached library files at 25d68c0.
- Library declarations opened at the pins: Mathlib `Filter.eventually_bind` (Order/Filter/Map.lean), `Filter.eventually_const` (Order/Filter/Basic.lean, needs NeBot), `Filter.atTop_neBot` (Order/Filter/AtTopBot/Basic.lean), `Filter.eventually_congr`, `Filter.inter_mem`, `IsDirectedOrder` (Order/Directed.lean), `MeasureTheory.measureReal_sdiff` (MeasureTheory/Measure/Real.lean: s₂ ⊆ s₁, s₂ measurable), `Chebyshev.tendsto_theta_div_atTop` (NumberTheory/LSeries/WeakPNT.lean); Tau Ceti f98bd9c3 has no PrismAPI, WAPI, soundstage or length category. `PrismAPI` (RankCircuits/Prism.lean) and `WAPI` (RankCircuits/WAPI.lean) are Prop classes.
- Cross-roadmap citations: 246 section–roadmap rows; 235 resolve to a heading at an open head or an accepted board design, 11 (SimultaneousArithmeticRealization) to no text.
- Dependency check: `depcheck: 167 roadmaps, 944 edges, 0 problem(s)`. Section check: `0 finding(s)`, 15 roadmaps read at open heads; on a copy with the InterpolationAtRetainedPlaces and Part IV citations signed, 17 read, 0 findings.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no message; it declares nothing, so no `#check @name` comparison applies. Its one import provides `Filter.atTop` and `Filter.bind`.
- Lean probe, on a file outside the pull request: 4.20(f), 4.21(d) with deep ≤ F, and 4.21(e) proved at the pinned Mathlib.
- Filed text: 27 sections compared, with the Scope, Hypotheses, Statuses, Owned-elsewhere and Why paragraphs (board issue 41812); departures: none.

Overlap check: read InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartIV, InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII and RestrictionSpacesOfStationsPartVI (the open list; the two other lists are empty) and PressureLawsAndTaggedPacketsPartIV; nothing shared. Launch, Virtuosity, Delivered and the hall are defined in InterpolationAtRetainedPlacesPartIII and proved here; Fair is defined in RestrictionSpacesOfStationsPartVI and proved here; PressureLawsAndTaggedPacketsPartIV uses the payment calculus only inside the route of its §3.7.

Source independence: 17 passages compared with 3 sources (the 9 manuscript locators and 8 library definitions and docstrings: Sounding, Focus, Pays, Baffled, SpanIso, Session, Delivered, Premiere), none shared beyond forced phrases ("exact additive functor", "rectangle diagrams", formula transcriptions); largest share OAI26lib, 73 of 85 locators; contents compared with OAI26lib's folders Marina, Tide, Radio, Lighthouse and Foyer and with OAI26TSF Chapters 8 and 15: independent beyond the §§1–27 sectioning the filed text fixes, whose layer order the *Needs:* lines force (2.7 needs 1.1, 3.12 needs 2.7, 4.17 needs 3.12, 5.23 needs 3.15–4.22).

Research link: the performance 5.27(c) and the fair boat 5.23 are the library's form of "Interpolation at all retained places" (OAI26TSF Theorem 15.1, OpenAI 2026), which serves that collection's proofs of finiteness of Ш and, through OAI26BSD Proposition 3.43 (p. 63), of rank equal to analytic rank over ℚ. Rests on the README Summary and OAI26TSF p. 399.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and fit: openai/math at 25d68c0 carries all four headlines (Sounding, Deadweight, CastOff.fair/launch, perform); unrefereed. Field: number theory (math.NT). No cited author or owner matches CBirkbeck.

## Beyond the filed text

The assertions of 1.1(b) after its first; 1.6(c); 3.15(e) as a clause (the filed text gives it with the definition); raft₂ at the integral ground in 3.16(c); 4.20(f); 4.21(d)–(e); 5.23(c); the resonate identities of 5.26(a); 5.27(d); the Checks; the numbering table and the list of homonyms in the Conventions.

## Not verifiable

- SimultaneousArithmeticRealization §§2.7, 2.8, 2.9, 3.15(e), 4.16(a), 4.17(a): no accepted text; I read the headings only, in the open design draft of TauCetiRoadmapJobs 45053.
- Supplier sections marked "(heading)" in the citation table: existence and title only.
- The T2 steps that defer to the library's scale comparisons (3.14, 4.21(b), 4.20(e)): checked only against the library's statements, not step by step.

## Source issues

- none

## For the human reviewers

- Sequencing (R01): SimultaneousArithmeticRealization has three competing open design submissions on the board (45010, 45034, 45053), no accepted design and no merge-order line; this draft rests on it in 11 Needs items, including three hypotheses of its headline.
- HyperfiniteLengthCategories I, II, III and V exist only as accepted board designs with no roadmap pull request; the merge order places them earlier, but no check holds this pull request until they reach main.
- Licence: openai/math is under Apache-2.0 with its copyright placeholder unfilled, and the cited Lean files carry no copyright line (filed text, licence field); the README restates the library's definitions name for name (Sounding, Focus, Pays, Baffled, SpanIso, Session), and Suggested.lean declares nothing.
