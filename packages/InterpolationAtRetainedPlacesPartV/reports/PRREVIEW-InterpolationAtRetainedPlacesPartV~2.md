# Review of InterpolationAtRetainedPlacesPartV (pull request #9376 at 71a381e)
**Verdict:** needs changes

**Summary.** Changes are still needed, for the one finding of the previous review, and it concerns supply, not mathematics: three of the six hypotheses of the performance 5.27(c), and the theater of every scenery, are defined only in SimultaneousArithmeticRealization, which still has no text this roadmap may take a supplier from (R01). The description now says so, and the three earlier small corrections are repaired. I found nothing false: the fifteen sampled sections and the four headlines agree with the formal library at commit 25d68c0, the Checks I recomputed hold, and nothing departs from the filed text. There is one small correction and no format note. No edit inside this folder settles R01, so the sequencing is left to a human, with one licence fact.

## Earlier findings

- R01 (the performance rests on SimultaneousArithmeticRealization) — partly repaired. The description now reads "This pull request waits for SimultaneousArithmeticRealization and cannot merge before that roadmap does", which was the first half of the repair. The supplier itself is as it was; raised again as R01 below.
- C01 (the description called six suppliers consumers) — repaired: "The README also rests on HyperfiniteLengthCategories and its Parts II, III and V, which precede it in the merge order but have no pull request yet, and on SimultaneousArithmeticRealization".
- C02 (the description said the Lean file states theorems) — repaired: "`Suggested.lean` declares nothing: none of the four headline theorems … is statable against the pinned Mathlib and Tau Ceti".
- C03 (unsigned citations of InterpolationAtRetainedPlaces and its Part IV) — repaired: the *Needs:* lines and Dependencies paragraphs now read, for example, "InterpolationAtRetainedPlacesPartIV §4.16", and the *Citation form* bullet says that "the four other parts of the family and ObstructionToMixingPartIII" carry the sign everywhere. The section check now reads both roadmaps at their open heads, with 0 findings.

## R01 (P1) — The hypotheses Audience, Hospitality and Uniform(K0) of the performance, and the theater of every scenery, are defined only in SimultaneousArithmeticRealization, which has no text this roadmap can cite

An implementer of 5.27(c) (line 863) has no statement of three of its six hypotheses: Audience (cited as SimultaneousArithmeticRealization §3.15(e)), Hospitality (§4.16(a)) and Uniform(K0) (§4.17(a)). The same roadmap is cited for the theater of a scenery and the units E and Z (§2.9; Conventions line 33, and 2.7 and 2.10), for the bound n ≥ 10^6 of the dial (§2.7), and for the Score whose first clause gives Laws in the routes of 2.11, 3.13, 3.16 and 4.18 (§4.17(a)). Eleven *Needs:* items, in 1.1, 1.4, 2.7, 2.10, 2.11, 3.13, 3.16, 4.18 and three in 5.27, name it.

How I know. SimultaneousArithmeticRealization (Part I) is not on main, no open roadmap pull request adds it (the open ones add only its later Parts), and the merge order has no line for it. On the job board it has a filed text and two design reviews, and no accepted design. The eleven items are written without the section sign, so no check reads them; on a copy of the README with the sign added, the section check reports each of them as unresolved ("no roadmap has that name").

The description now discloses this, and that is all a change to the description can do. The prerequisite itself is not supplied, so the roadmap is not ready for a final approval: the statement it exists for cannot be written out from texts that exist. The smallest change leaves every statement as it is: once SimultaneousArithmeticRealization has an accepted text and a place in the merge order before this roadmap, write these eleven citations with the sign at the ids that text gives (`SimultaneousArithmeticRealization §4.17`), and drop its name from the *Citation form* bullet. Stating the notions here instead would give them a second owner, since InterpolationAtRetainedPlacesPartII §2.13 and InterpolationAtRetainedPlacesPartIII §3.12(c) cite them in that roadmap too.

## C01 — The description says InterpolationAtRetainedPlacesPartIV is in the merge-order paragraph, and that paragraph does not list it

The description reads: "The suppliers that have open pull requests, InterpolationAtRetainedPlaces and InterpolationAtRetainedPlacesPartIV among them, merge first and are in the merge order below." The generated block `merge-order` under it ends "#9373 (InterpolationAtRetainedPlaces) → #9347 (InterpolationAtRetainedPlacesPartII) → #9349 (InterpolationAtRetainedPlacesPartIII) → **this pull request**" and has no #9382, the pull request that adds InterpolationAtRetainedPlacesPartIV, although 4.19, 4.20, 4.22, 5.23 and 5.27 now cite that roadmap with the sign. Either regenerate the block, or write: "InterpolationAtRetainedPlacesPartIV (#9382) merges directly before this pull request; the paragraph below lists the others."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 (sampled) | one stop [−1, 1], I a point, K = ℚ; T empty; Pays(0, u, r) at y = 0 | taper = 0.707107 and 0; rate(u) ≤ rate(0) + r = r; library Focus has inj, box, paint; Pays.add needs no law | holds | none |
| 1.3 (sampled) | m = 0; m = 1; X = Y | ℕ: 0 − (0 − 1) = 0, cost 0; factor 1 at m = 1; library pay_probe needs Flow.Laws, Probing, 0 ≤ μ | holds | none |
| 1.5 (sampled) | w = 0, one coordinate | sums in {−2, …, 2}: log 5 = 1.609438 ≤ 3; 2 ≤ e = 2.718282; library overlap, compare_fee same constants | holds | none |
| 1.6 sounding (headline) | ent(y) = w·taper; X = Fl | needs 3·taper ≤ 8·taper and (w + 6)·taper ≤ (w + 8)·taper; at X = Fl: 0 ≤ scanTime·6·taper | holds; library Sounding identical | none |
| 2.8 (sampled) | a = 0, d = 0; delayed depth | both inequalities 0 ≤ 0; depth scanTime − a·n (library delayed); delay_lo, delay_hi same directions | holds | none |
| 2.10 (sampled) | [K:ℚ] = 2, a ≡ scanTime·y | Σ wt = 1, Z = E·n: 2·bar·n·y/(E·n) = 2·bar·y/E; weight 1 gives 4·bar·y/E | holds; library dialScan, weighing same | none |
| 3.12 (sampled) | t = 0; Bonus(t, 0) | mute(0) = flood, val 0 ≈ 0; meter(t + u) ≤ meter(t) gives dim mute(t) ≤ dim mute(t + u) ≤ dim mute(t) | holds; library muted_meter, bonus same hypotheses | none |
| 3.14 weight of a lock (sampled, headline) | X = Fl; X = O^I; error term | vol(Fl, Fl) = 0 and lock ⊥; L ≈ F at O^I; (n(master − fold) + 8)/n = master − fold + 8/n | holds; library weight_lock, lock_sea (OffBook), lock_earth | none |
| 3.15 (sampled) | f = id; f with kernel | SpanIso(X, id, X): image X, dim equal; dim ker + dim image = dim X forces ker = ⊥ | holds; library SpanIso onto, dim; inj, mem, prod | none |
| 4.19 (sampled) | X whole; X = 0; loud = 1 | Same always; Same iff x = y; Short = Tight(loud), Mild = Tight(5·loud): loud + 1 ≤ 5·loud, slacks 4 and 3 | holds | none |
| 4.20(f) | Lean probe; ι empty | proved by eventually_bind, eventually_congr, eventually_const at the pin; ι empty: atTop = ⊥, True ⟺ False | holds; both hypotheses needed | none |
| 4.21 (sampled) | ℓ = 1/2, t = 1/10, e = 1/100; Lean probe of (e) | 0.51 ≤ 0.51, 0.28 ≤ 0.28, 0.51 − 0.28 = 0.23 = 2t + 3e; (e) proved by measureReal_sdiff, linarith | holds; library safe_charge bound 2·trim + 3·err | none |
| 4.22 (sampled) | r = 1, e = 0; i = j = 0; Y = widen(X, f) | pen(U^(0)) = 1; 0 − 0 ∈ Y; vol(Fl, Y ⊓ O) ≲ vol(Fl, X ⊓ O) with hot(X) ≤ hot(Y) gives equality | holds; library deep_raft, deep_raft₂ | none |
| 5.23 fair boat (sampled, headline) | twenty fields; germ ⊥; zero colouring | table equals library fair, (1) sharp_eq to (20) duplex; nonzero i ∉ raft(Fl) = ⊥, yet true along ⊥; bar ≥ 2, 2·bar³ ≥ 16 | holds | none |
| 5.24 (sampled) | the hall's four fields | Ledger = Regatta, Span, Guard, Launch (Part III §5.26(c)); Regatta gives Pages, Gauges, AirPage (RestrictionSpacesOfStationsPartVI §5.31(a)) | holds | none |
| 5.25 (sampled) | big rack; solo rack | dim Π = res(Ej_12)·1·res x = unit·res x; solo unit = res 1 = 1 | holds | none |
| 5.26 (sampled) | solo rack, one voice | reading the one pocket after filling it, and filling after reading, are identities on a one-index family | holds | none |
| 5.27(c) performance (headline) | library perform; quantifier order | perform [PrismAPI] [WAPI]: Goal, Audience, Hospitality, ∃ K0 ≥ 10^12 Uniform, Ready, Delivery give Delivered; swapped order: K0 = 10^12 + 1 voids it | holds; hypotheses (ii)–(iv) have no text | R01 |

Downstream use: the performance 5.27(c) (named by the Summary and by Downstream consumers: RestrictionToSynchronizedIntervalsPartVIII's production theorem), 9 clauses: PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7; WAPI → PressureLawsAndTaggedPackets §2.1; goal → ObstructionToMixingPartIII §6.21(d); Audience → SimultaneousArithmeticRealization §3.15(e), no text (R01); Hospitality → §4.16(a), no text (R01); Uniform(K0) → §4.17(a), no text (R01); Ready → HyperfiniteLengthCategoriesPartV §1.2(d) (accepted design); delivery → GlobalAndLocalRegisters §5.15(d); Delivered → InterpolationAtRetainedPlacesPartIII §3.11(f), with Premiere §3.11(e) and the veto ObstructionToMixingPartIII §6.21(b).

Downstream use: Fair and Launch 5.23(a)–(b) (consumed by RestrictionSpacesOfStationsPartVI §1.2 and the Ledger of InterpolationAtRetainedPlacesPartIII §5.26(c)), 8 clauses: Fair → RestrictionSpacesOfStationsPartVI §1.2; boat → InterpolationAtRetainedPlacesPartIII §5.26(a); Launch → §5.26(b); coloured printing → §5.25(b); provisions → InterpolationAtRetainedPlacesPartII §2.15; OffBook → InterpolationAtRetainedPlacesPartII §5.28 (its Score is SimultaneousArithmeticRealization §4.17(a), R01); Starry → InterpolationAtRetainedPlacesPartIII §5.24(b); buoyant data → RestrictionSpacesOfStationsPartVI §1.1 with 3.15, 3.16(a) and 4.21.

Statability: no headline is statable at the pins; the pinned Tau Ceti has no PrismAPI, WAPI, scenery or soundstage (searched by name), and the docstring of `Suggested.lean` names the missing carriers of each headline. 4.20(f) and 4.21(e) are statable against Mathlib and are general lemmas, as the docstring says.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.5, 1.6, 1.7, 1.8 and 2.2 | open head | yes (heading) | 1.1 Scenes, frames and cells; 1.5 Worlds: hits, quietness, tags and carrying; 1.6 Reads, tests and recoverability; 1.7 Flows, contexts, dominance and rebates; 1.8 The flow laws; 2.2 Probing |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 5.10 | open head | yes (heading) | 1.1 Consequences of the flow laws; 5.10 Slope sectors and their mass |
| 1.1 | ActivationOfProjectedProductsPartII §1.2 | open head | yes (heading) | 1.2 Sector types on stations |
| 1.1 | RestrictionSpacesOfStationsPartIV §§1.1 and 2.9 | open head | yes (heading) | 1.1 Relative indices, lengths and gaps; 2.9 Crates |
| 1.1 | RestrictionSpacesOfStationsPartV §§1.1 and 1.2 | open head | yes (heading) | 1.1 Atlases, chips and cells; 1.2 Lands |
| 1.1 | InterpolationAtRetainedPlaces §5.16 | open head | yes (read) | 5.16 Hearing, coefficient modules and blends |
| 1.1 | InterpolationAtRetainedPlacesPartII §1.2 | open head | yes (heading) | 1.2 Sceneries |
| 1.1 | SimultaneousArithmeticRealization 2.9 | no text: not on main, no open pull request, no merge-order line, no accepted design | no | R01 |
| 1.2 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | open head | yes (heading) | 1.1 Scenes, frames and cells; 1.2 The measure Λ, masses and moments |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes (heading) | 5.10 Slope sectors and their mass |
| 1.3 | PressureLawsAndTaggedPackets §§1.5, 1.6, 1.8 and 2.2 | open head | yes (heading) | 1.5 Worlds: hits, quietness, tags and carrying; 1.6 Reads, tests and recoverability; 1.8 The flow laws; 2.2 Probing |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §§1.1 and 5.10 | open head | yes (heading) | 1.1 Consequences of the flow laws; 5.10 Slope sectors and their mass |
| 1.3 | RestrictionSpacesOfStationsPartIV §1.1 | open head | yes (heading) | 1.1 Relative indices, lengths and gaps |
| 1.3 | RestrictionSpacesOfStationsPartV §1.1 | open head | yes (heading) | 1.1 Atlases, chips and cells |
| 1.3 | InterpolationAtRetainedPlaces §5.16 | open head | yes (read) | 5.16 Hearing, coefficient modules and blends |
| 1.4 | PressureLawsAndTaggedPackets §§1.5, 2.1, 2.2 and 2.5 | open head | yes (heading) | 1.5 Worlds: hits, quietness, tags and carrying; 2.1 The world rules; 2.2 Probing; 2.5 Sensors and the pressure laws |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2, 5.10 and 5.11 | open head | yes (heading) | 1.1 Consequences of the flow laws; 2.2 Kits, estates and the theorem; 5.10 Slope sectors and their mass; 5.11 Fresh sector desks |
| 1.4 | ActivationOfProjectedProductsPartII §1.2 | open head | yes (heading) | 1.2 Sector types on stations |
| 1.4 | InterpolationAtRetainedPlaces §2.7 | open head | yes (read) | 2.7 Boxes of integers |
| 1.4 | SimultaneousArithmeticRealization 2.9 | no text: not on main, no open pull request, no merge-order line, no accepted design | no | R01 |
| 1.5 | PressureLawsAndTaggedPackets §2.5 | open head | yes (heading) | 2.5 Sensors and the pressure laws |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes (heading) | 1.1 Consequences of the flow laws |
| 1.5 | PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2 | open head | yes (heading) | 1.1 Decks; 1.2 Rank, entropy, data processing and the Ruzsa |
| 1.5 | ActivationOfProjectedProductsPartII §§1.2 and 1.3 | open head | yes (heading) | 1.2 Sector types on stations; 1.3 Copying and capacity |
| 1.5 | InterpolationAtRetainedPlaces §2.7 | open head | yes (read) | 2.7 Boxes of integers |
| 1.6 | PressureLawsAndTaggedPackets §§2.1, 2.2, 2.3 and 2.5 | open head | yes (heading) | 2.1 The world rules; 2.2 Probing; 2.3 Grading; 2.5 Sensors and the pressure laws |
| 1.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes (heading) | 2.2 Kits, estates and the theorem |
| 1.6 | RestrictionSpacesOfStationsPartIV §1.1 | open head | yes (heading) | 1.1 Relative indices, lengths and gaps |
| 1.6 | RestrictionSpacesOfStationsPartV §§1.1 and 1.2 | open head | yes (heading) | 1.1 Atlases, chips and cells; 1.2 Lands |
| 1.6 | InterpolationAtRetainedPlaces §5.16 | open head | yes (read) | 5.16 Hearing, coefficient modules and blends |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | open head | yes (heading) | 1.6 Reads, tests and recoverability |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes (heading) | 1.1 Consequences of the flow laws |
| 2.7 | GlobalAndLocalRegisters §§2.6, 3.9 and 3.10 | open head | yes (heading) | 2.6 Good worlds and evaluation; 3.9 Bundles, capacity, cost and entropy readers; 3.10 Namings, commands and clearness |
| 2.7 | SimultaneousArithmeticRealization 2.9 | no text: not on main, no open pull request, no merge-order line, no accepted design | no | R01 |
| 2.7 | InterpolationAtRetainedPlacesPartII §1.3 | open head | yes (heading) | 1.3 Programs and productions |
| 2.7 | InterpolationAtRetainedPlacesPartIII §5.20 | open head | yes (heading) | 5.20 Panels and cues |
| 2.7 | InterpolationAtRetainedPlacesPartIII §5.22 | open head | yes (heading) | 5.22 Bare reads and the size of images |
| 2.8 | PressureLawsAndTaggedPackets §§1.5, 1.6, 2.2 and 2.5 | open head | yes (heading) | 1.5 Worlds: hits, quietness, tags and carrying; 1.6 Reads, tests and recoverability; 2.2 Probing; 2.5 Sensors and the pressure laws |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes (heading) | 1.1 Consequences of the flow laws |
| 2.8 | GlobalAndLocalRegisters §3.10 | open head | yes (heading) | 3.10 Namings, commands and clearness |
| 2.8 | RestrictionSpacesOfStationsPartV §§1.1, 1.2, 1.5 and 2.7 | open head | yes (heading) | 1.1 Atlases, chips and cells; 1.2 Lands; 1.5 Pulses, heights and plays; 2.7 Rods and pens |
| 2.8 | InterpolationAtRetainedPlaces §5.16 | open head | yes (read) | 5.16 Hearing, coefficient modules and blends |
| 2.8 | InterpolationAtRetainedPlacesPartII §1.5 | open head | yes (heading) | 1.5 Ink and performances |
| 2.8 | InterpolationAtRetainedPlacesPartIII §5.20 | open head | yes (heading) | 5.20 Panels and cues |
| 2.9 | PressureLawsAndTaggedPackets §§1.6, 1.8, 2.2 and 2.5 | open head | yes (heading) | 1.6 Reads, tests and recoverability; 1.8 The flow laws; 2.2 Probing; 2.5 Sensors and the pressure laws |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes (heading) | 1.1 Consequences of the flow laws |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | open head | yes (heading) | 2.9 Crates |
| 2.9 | RestrictionSpacesOfStationsPartV §§1.1 and 1.2 | open head | yes (heading) | 1.1 Atlases, chips and cells; 1.2 Lands |
| 2.9 | InterpolationAtRetainedPlaces §2.7 | open head | yes (read) | 2.7 Boxes of integers |
| 2.9 | InterpolationAtRetainedPlaces §5.16 | open head | yes (read) | 5.16 Hearing, coefficient modules and blends |
| 2.10 | PressureLawsAndTaggedPackets §§2.1 and 2.5 | open head | yes (heading) | 2.1 The world rules; 2.5 Sensors and the pressure laws |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes (heading) | 2.2 Kits, estates and the theorem |
| 2.10 | SimultaneousArithmeticRealization 2.9 | no text: not on main, no open pull request, no merge-order line, no accepted design | no | R01 |
| 2.10 | InterpolationAtRetainedPlacesPartIII §4.16 | open head | yes (heading) | 4.16 Seats and quiet songs |
| 2.10 | InterpolationAtRetainedPlacesPartIII §5.20 | open head | yes (heading) | 5.20 Panels and cues |
| 2.10 | InterpolationAtRetainedPlacesPartIII §5.22 | open head | yes (heading) | 5.22 Bare reads and the size of images |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes (heading) | 1.1 Consequences of the flow laws |
| 2.11 | GlobalAndLocalRegisters §§3.10 and 5.13 | open head | yes (heading) | 3.10 Namings, commands and clearness; 5.13 The mill |
| 2.11 | SimultaneousArithmeticRealization 4.17 | no text: not on main, no open pull request, no merge-order line, no accepted design | no | R01 |
| 2.11 | InterpolationAtRetainedPlacesPartII §3.17 | open head | yes (heading) | 3.17 Flyers |
| 2.11 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 2.11 | InterpolationAtRetainedPlacesPartIII §4.16 | open head | yes (heading) | 4.16 Seats and quiet songs |
| 2.11 | InterpolationAtRetainedPlacesPartIII §4.18 | open head | yes (heading) | 4.18 Released albums, the shortfall and the peak |
| 2.11 | InterpolationAtRetainedPlacesPartIII §5.20 | open head | yes (heading) | 5.20 Panels and cues |
| 2.11 | InterpolationAtRetainedPlacesPartIII §5.21 | open head | yes (heading) | 5.21 Runs, cables and feeds |
| 2.11 | InterpolationAtRetainedPlacesPartIII §5.22 | open head | yes (heading) | 5.22 Bare reads and the size of images |
| 2.11 | InterpolationAtRetainedPlacesPartIV §1.3 | open head | yes (heading) | 1.3 Radix packing and the entropy of a zip |
| 3.12 | GlobalAndLocalRegisters §§3.10, 5.13 and 5.14 | open head | yes (heading) | 3.10 Namings, commands and clearness; 5.13 The mill; 5.14 The plant |
| 3.12 | RestrictionSpacesOfStations §5.18 | open head | yes (heading) | 5.18 Reduction operations |
| 3.12 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | accepted board design | yes (heading) | 2.6 The residue field and the residue map |
| 3.12 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (read) | 2.7 Detection, length, rank–nullity and modulari |
| 3.12 | InterpolationAtRetainedPlacesPartIII §5.21 | open head | yes (heading) | 5.21 Runs, cables and feeds |
| 3.12 | InterpolationAtRetainedPlacesPartIII §5.22 | open head | yes (heading) | 5.22 Bare reads and the size of images |
| 3.13 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 3.13 | GlobalAndLocalRegisters §5.14 | open head | yes (heading) | 5.14 The plant |
| 3.13 | RestrictionSpacesOfStationsPartV §§1.1, 1.2 and 1.6 | open head | yes (heading) | 1.1 Atlases, chips and cells; 1.2 Lands; 1.6 Density and volume |
| 3.13 | RestrictionSpacesOfStationsPartII §1.2 | open head | yes (heading) | 1.2 Matrices at a station |
| 3.13 | SimultaneousArithmeticRealization 4.17 | no text: not on main, no open pull request, no merge-order line, no accepted design | no | R01 |
| 3.13 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 3.13 | HyperfiniteLengthCategories 4.9 | accepted board design | yes (heading) | 4.9 Spaces, laws, plots, legal elements |
| 3.13 | HyperfiniteLengthCategories 4.10 | accepted board design | yes (heading) | 4.10 Legality on internal types |
| 3.13 | InterpolationAtRetainedPlacesPartII §2.13 | open head | yes (heading) | 2.13 The premises |
| 3.13 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 3.13 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 3.14 | RestrictionSpacesOfStations §5.18 | open head | yes (heading) | 5.18 Reduction operations |
| 3.14 | RestrictionSpacesOfStationsPartV §§1.2 and 1.6 | open head | yes (heading) | 1.2 Lands; 1.6 Density and volume |
| 3.14 | RestrictionSpacesOfStationsPartII §1.2 | open head | yes (heading) | 1.2 Matrices at a station |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | accepted board design | yes (heading) | 1.1 Laws of orders of magnitude |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | accepted board design | yes (heading) | 2.6 The residue field and the residue map |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (read) | 2.7 Detection, length, rank–nullity and modulari |
| 3.14 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 3.14 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 3.14 | InterpolationAtRetainedPlacesPartIII §5.22 | open head | yes (heading) | 5.22 Bare reads and the size of images |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 3.15 | RestrictionSpacesOfStations §§5.17 and 5.18 | open head | yes (heading) | 5.17 Reduction data and gauges; 5.18 Reduction operations |
| 3.15 | RestrictionSpacesOfStationsPartV §§1.6 and 2.9 | open head | yes (heading) | 1.6 Density and volume; 2.9 Walls, the raise, digits, prunings and bows |
| 3.15 | HyperfiniteLengthCategories 4.9 | accepted board design | yes (heading) | 4.9 Spaces, laws, plots, legal elements |
| 3.15 | HyperfiniteLengthCategories 4.11 | accepted board design | yes (heading) | 4.11 Closure rules of legality |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.4 | accepted board design | yes (heading) | 2.4 Length categories at a scale |
| 3.15 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (read) | 2.7 Detection, length, rank–nullity and modulari |
| 3.15 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 3.15 | InterpolationAtRetainedPlacesPartII §5.33 | open head | yes (heading) | 5.33 Cards, cubes and carts |
| 3.15 | InterpolationAtRetainedPlacesPartII §5.34 | open head | yes (heading) | 5.34 Keys |
| 3.15 | InterpolationAtRetainedPlacesPartIII §5.21 | open head | yes (heading) | 5.21 Runs, cables and feeds |
| 3.15 | InterpolationAtRetainedPlacesPartIII §5.23 | open head | yes (heading) | 5.23 Tapped reads |
| 3.15 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 3.16 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 3.16 | GlobalAndLocalRegisters §§3.10 and 5.14 | open head | yes (heading) | 3.10 Namings, commands and clearness; 5.14 The plant |
| 3.16 | RestrictionSpacesOfStations §2.8 | open head | yes (heading) | 2.8 Rolls |
| 3.16 | RestrictionSpacesOfStationsPartV §§1.5, 2.7 and 2.9 | open head | yes (heading) | 1.5 Pulses, heights and plays; 2.7 Rods and pens; 2.9 Walls, the raise, digits, prunings and bows |
| 3.16 | SimultaneousArithmeticRealization 4.17 | no text: not on main, no open pull request, no merge-order line, no accepted design | no | R01 |
| 3.16 | HyperfiniteLengthCategories 4.9 | accepted board design | yes (heading) | 4.9 Spaces, laws, plots, legal elements |
| 3.16 | HyperfiniteLengthCategories 4.11 | accepted board design | yes (heading) | 4.11 Closure rules of legality |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | accepted board design | yes (heading) | 2.6 The residue field and the residue map |
| 3.16 | HyperfiniteLengthCategoriesPartIII 1.2 | accepted board design | yes (heading) | 1.2 Signatures |
| 3.16 | HyperfiniteLengthCategoriesPartIII 2.4 | accepted board design | yes (heading) | 2.4 Length categories at a scale |
| 3.16 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 3.16 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 3.16 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 4.17 | GlobalAndLocalRegisters §§3.9, 3.10 and 5.14 | open head | yes (heading) | 3.9 Bundles, capacity, cost and entropy readers; 3.10 Namings, commands and clearness; 5.14 The plant |
| 4.17 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 4.17 | HyperfiniteLengthCategoriesPartIII 2.5 | accepted board design | yes (heading) | 2.5 Pins |
| 4.18 | SimultaneousArithmeticRealization 4.17 | no text: not on main, no open pull request, no merge-order line, no accepted design | no | R01 |
| 4.18 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 4.18 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 4.19 | GlobalAndLocalRegisters §5.14 | open head | yes (heading) | 5.14 The plant |
| 4.19 | RestrictionSpacesOfStationsPartV §§1.2, 2.7, 2.8 and 2.9 | open head | yes (heading) | 1.2 Lands; 2.7 Rods and pens; 2.8 Winds: gusts, ballasts, strokes, jibs and ni; 2.9 Walls, the raise, digits, prunings and bows |
| 4.19 | RestrictionSpacesOfStationsPartII §1.2 | open head | yes (heading) | 1.2 Matrices at a station |
| 4.19 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 4.19 | InterpolationAtRetainedPlaces §5.16 | open head | yes (read) | 5.16 Hearing, coefficient modules and blends |
| 4.19 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 4.19 | InterpolationAtRetainedPlacesPartIV §3.13 | open head | yes (heading) | 3.13 Benches and late desks |
| 4.19 | InterpolationAtRetainedPlacesPartIV §4.15 | open head | yes (heading) | 4.15 Colours at a desk |
| 4.19 | InterpolationAtRetainedPlacesPartIV §4.16 | open head | yes (read) | 4.16 Colours on a bench |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 4.20 | GlobalAndLocalRegisters §5.14 | open head | yes (heading) | 5.14 The plant |
| 4.20 | RestrictionSpacesOfStationsPartVI §1.1 | open head | yes (heading) | 1.1 Pixels, buoyant data and boats |
| 4.20 | RestrictionSpacesOfStationsPartV §§1.2 and 2.9 | open head | yes (heading) | 1.2 Lands; 2.9 Walls, the raise, digits, prunings and bows |
| 4.20 | RestrictionSpacesOfStationsPartII §1.2 | open head | yes (heading) | 1.2 Matrices at a station |
| 4.20 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 4.20 | InterpolationAtRetainedPlacesPartII §5.33 | open head | yes (heading) | 5.33 Cards, cubes and carts |
| 4.20 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 4.20 | InterpolationAtRetainedPlacesPartIV §4.16 | open head | yes (read) | 4.16 Colours on a bench |
| 4.20 | InterpolationAtRetainedPlacesPartIV §4.17 | open head | yes (read) | 4.17 Readings along benches |
| 4.21 | RestrictionSpacesOfStations §1.6 | open head | yes (heading) | 1.6 Stamps, slots and cells |
| 4.21 | RestrictionSpacesOfStationsPartV §§1.3, 1.4, 1.6 and 3.10 | open head | yes (heading) | 1.3 The mesh measure, clipping and fogs; 1.4 Integrals of native integrands; the cloud; 1.6 Density and volume; 3.10 Rooms, ghosts and berths |
| 4.21 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 4.21 | HyperfiniteLengthCategoriesPartII 1.1 | accepted board design | yes (heading) | 1.1 Laws of orders of magnitude |
| 4.21 | HyperfiniteLengthCategoriesPartII 4.10 | accepted board design | yes (heading) | 4.10 Internal finitely supported measures |
| 4.21 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 4.21 | InterpolationAtRetainedPlacesPartIII §4.15 | open head | yes (heading) | 4.15 Cores, reach and the still bound |
| 4.22 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 4.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 4.22 | RestrictionSpacesOfStationsPartV §§1.2, 2.7, 2.8, 3.10, 3.14 and 3.16 | open head | yes (heading) | 1.2 Lands; 2.7 Rods and pens; 2.8 Winds: gusts, ballasts, strokes, jibs and ni; 3.10 Rooms, ghosts and berths; 3.14 Exchanging p against U on a berth; 3.16 Notes, taxes and visas |
| 4.22 | RestrictionSpacesOfStationsPartII §1.1 | open head | yes (heading) | 1.1 Widths and live slots |
| 4.22 | RestrictionSpacesOfStationsPartII §1.2 | open head | yes (heading) | 1.2 Matrices at a station |
| 4.22 | RestrictionSpacesOfStationsPartII §3.13 | open head | yes (heading) | 3.13 The mask page and the price page |
| 4.22 | RestrictionSpacesOfStationsPartII §5.19 | open head | yes (heading) | 5.19 Plus slots and air |
| 4.22 | HyperfiniteLengthCategoriesPartII 2.6 | accepted board design | yes (heading) | 2.6 The residue field and the residue map |
| 4.22 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (read) | 2.7 Detection, length, rank–nullity and modulari |
| 4.22 | InterpolationAtRetainedPlaces §3.14 | open head | yes (heading) | 3.14 Common denominators and twists |
| 4.22 | InterpolationAtRetainedPlaces §5.17 | open head | yes (heading) | 5.17 Posted tags; dispatch, solo and duo |
| 4.22 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 4.22 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 4.22 | InterpolationAtRetainedPlacesPartIII §5.23 | open head | yes (heading) | 5.23 Tapped reads |
| 4.22 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 4.22 | InterpolationAtRetainedPlacesPartIII §5.25 | open head | yes (heading) | 5.25 The cold contract |
| 4.22 | InterpolationAtRetainedPlacesPartIV §4.17 | open head | yes (read) | 4.17 Readings along benches |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9 | open head | yes (read: 4.9; others by heading) | 3.7 Witt prisms; 3.8 The prism statement holds; 4.9 Branch kernels, the tag rule and WAPI |
| 5.23 | RestrictionSpacesOfStationsPartVI §§1.1 and 1.2 | open head | yes (read: 1.2; others by heading) | 1.1 Pixels, buoyant data and boats; 1.2 The fairness hypothesis |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.6 | accepted board design | yes (heading) | 2.6 Zones and their lattice |
| 5.23 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (read) | 2.7 Detection, length, rank–nullity and modulari |
| 5.23 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 5.23 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 5.23 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 5.23 | InterpolationAtRetainedPlacesPartIII §5.25 | open head | yes (heading) | 5.25 The cold contract |
| 5.23 | InterpolationAtRetainedPlacesPartIII §5.26 | open head | yes (read) | 5.26 The hot contract and the record of the contr |
| 5.23 | InterpolationAtRetainedPlacesPartIV §2.6 | open head | yes (read) | 2.6 The width rule and the scope law |
| 5.23 | InterpolationAtRetainedPlacesPartIV §5.26 | open head | yes (read) | 5.26 The cold-slot theorem |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 5.24 | RestrictionSpacesOfStationsPartVI §§1.3 and 1.4 | open head | yes (heading) | 1.3 Hoisting a printing; 1.4 The statement |
| 5.24 | RestrictionSpacesOfStationsPartII §3.16 | open head | yes (heading) | 3.16 Pages, trials and factories |
| 5.24 | RestrictionSpacesOfStationsPartII §4.18 | open head | yes (heading) | 4.18 Tensor units, universal orders and the gauge |
| 5.24 | RestrictionSpacesOfStationsPartII §5.19 | open head | yes (heading) | 5.19 Plus slots and air |
| 5.24 | InterpolationAtRetainedPlacesPartII §1.1 | open head | yes (heading) | 1.1 Views, stage data and soundstages |
| 5.24 | InterpolationAtRetainedPlacesPartII §1.9 | open head | yes (heading) | 1.9 The canopy |
| 5.24 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 5.24 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 5.24 | InterpolationAtRetainedPlacesPartII §5.32 | open head | yes (heading) | 5.32 Nil sales |
| 5.24 | InterpolationAtRetainedPlacesPartIII §3.11 | open head | yes (read) | 3.11 Showpieces and the target |
| 5.24 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 5.24 | InterpolationAtRetainedPlacesPartIII §5.25 | open head | yes (heading) | 5.25 The cold contract |
| 5.24 | InterpolationAtRetainedPlacesPartIII §5.26 | open head | yes (read) | 5.26 The hot contract and the record of the contr |
| 5.25 | GlobalAndLocalRegisters §5.13 | open head | yes (heading) | 5.13 The mill |
| 5.25 | RestrictionSpacesOfStationsPartIII §§2.9, 2.10 and 2.12 | open head | yes (heading) | 2.9 Quotes, clients, carts and the raw sale; 2.10 Synchronised cuts; 2.12 Rooted and watered plates, spans and rebased |
| 5.25 | RestrictionSpacesOfStationsPartII §3.8 | open head | yes (heading) | 3.8 The section page |
| 5.25 | RestrictionSpacesOfStationsPartII §5.19 | open head | yes (heading) | 5.19 Plus slots and air |
| 5.25 | HyperfiniteLengthCategoriesPartII 5.14 | accepted board design | yes (heading) | 5.14 The collection's sequences of scales; intern |
| 5.25 | HyperfiniteLengthCategoriesPartIII 2.7 | accepted board design | yes (read) | 2.7 Detection, length, rank–nullity and modulari |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 5.25 | InterpolationAtRetainedPlacesPartIII §2.10 | open head | yes (heading) | 2.10 The concert, the recital and the home object |
| 5.25 | InterpolationAtRetainedPlacesPartIII §3.11 | open head | yes (read) | 3.11 Showpieces and the target |
| 5.25 | InterpolationAtRetainedPlacesPartIII §5.21 | open head | yes (heading) | 5.21 Runs, cables and feeds |
| 5.25 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 5.26 | GlobalAndLocalRegisters §5.13 | open head | yes (heading) | 5.13 The mill |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | open head | yes (heading) | 3.7 Witt prisms |
| 5.26 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.33 | open head | yes (heading) | 5.33 Cards, cubes and carts |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.34 | open head | yes (heading) | 5.34 Keys |
| 5.26 | InterpolationAtRetainedPlacesPartIII §3.11 | open head | yes (read) | 3.11 Showpieces and the target |
| 5.26 | InterpolationAtRetainedPlacesPartIII §4.19 | open head | yes (heading) | 4.19 Sharp masks |
| 5.26 | InterpolationAtRetainedPlacesPartIII §5.20 | open head | yes (heading) | 5.20 Panels and cues |
| 5.26 | InterpolationAtRetainedPlacesPartIII §5.21 | open head | yes (heading) | 5.21 Runs, cables and feeds |
| 5.26 | InterpolationAtRetainedPlacesPartIII §5.24 | open head | yes (heading) | 5.24 Axes and the section contract |
| 5.26 | InterpolationAtRetainedPlacesPartIII §5.25 | open head | yes (heading) | 5.25 The cold contract |
| 5.27 | PressureLawsAndTaggedPackets §2.1 | open head | yes (heading) | 2.1 The world rules |
| 5.27 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9 | open head | yes (read: 4.9; others by heading) | 3.7 Witt prisms; 3.8 The prism statement holds; 4.9 Branch kernels, the tag rule and WAPI |
| 5.27 | GlobalAndLocalRegisters §5.15 | open head | yes (read) | 5.15 Yields, zooms, chutes and deliveries |
| 5.27 | RestrictionSpacesOfStationsPartVI §§1.4 and 5.31 | open head | yes (read: 5.31; others by heading) | 1.4 The statement; 5.31 The headline |
| 5.27 | ObstructionToMixingPartIII §6.21 | open head | yes (read) | 6.21 The veto |
| 5.27 | SimultaneousArithmeticRealization 3.15 | no text: not on main, no open pull request, no merge-order line, no accepted design | no | R01 |
| 5.27 | SimultaneousArithmeticRealization 4.16 | no text: not on main, no open pull request, no merge-order line, no accepted design | no | R01 |
| 5.27 | SimultaneousArithmeticRealization 4.17 | no text: not on main, no open pull request, no merge-order line, no accepted design | no | R01 |
| 5.27 | HyperfiniteLengthCategories 2.5 | accepted board design | yes (heading) | 2.5 Transfer and the quotation |
| 5.27 | HyperfiniteLengthCategoriesPartV 1.2 | accepted board design | yes (read) | 1.2 Observers, nearness, the specification, read |
| 5.27 | InterpolationAtRetainedPlacesPartII §1.1 | open head | yes (heading) | 1.1 Views, stage data and soundstages |
| 5.27 | InterpolationAtRetainedPlacesPartII §2.15 | open head | yes (heading) | 2.15 Provisions |
| 5.27 | InterpolationAtRetainedPlacesPartII §3.18 | open head | yes (heading) | 3.18 Retail |
| 5.27 | InterpolationAtRetainedPlacesPartII §3.19 | open head | yes (heading) | 3.19 Finite menus |
| 5.27 | InterpolationAtRetainedPlacesPartII §5.28 | open head | yes (heading) | 5.28 Working hypotheses |
| 5.27 | InterpolationAtRetainedPlacesPartII §5.32 | open head | yes (heading) | 5.32 Nil sales |
| 5.27 | InterpolationAtRetainedPlacesPartIII §3.11 | open head | yes (read) | 3.11 Showpieces and the target |
| 5.27 | InterpolationAtRetainedPlacesPartIII §3.12 | open head | yes (read) | 3.12 The premiere |
| 5.27 | InterpolationAtRetainedPlacesPartIII §5.26 | open head | yes (read) | 5.26 The hot contract and the record of the contr |
| 5.27 | InterpolationAtRetainedPlacesPartIV §2.11 | open head | yes (heading) | 2.11 The sections theorem |
| 5.27 | InterpolationAtRetainedPlacesPartIV §5.26 | open head | yes (read) | 5.26 The cold-slot theorem |

- Source locators: the 9 manuscript locators read at their pages (OAI26TSF Definition 8.13 p. 173, §8.3 p. 184, §8.7 p. 219, Theorem 15.1 p. 399, §15.1.5 p. 402, Definition 15.15 p. 403, §15.2 p. 406, §15.2.2 p. 414; OAI26BSD Definition 3.42 p. 63), printed page numbers read from the running heads; 14 library files of OAI26lib at 25d68c0 opened for the sample (Sounding, Crosstalk, Baffle, Pays, Delay, Tonnage, Mayday, Deadweight, Anchor, Shallows, Graves, DeepChart, CastOff, Perform).
- Library declarations at the pins: Mathlib `Filter.eventually_bind`, `Filter.eventually_congr`, `Filter.eventually_const`, `Filter.atTop_neBot`, `MeasureTheory.measureReal_sdiff` used in a probe file outside the pull request, which elaborates; the pinned Tau Ceti has none of the roadmap's carriers.
- Cross-roadmap citations: 246 rows, 318 section ids on the *Needs:* lines; 307 resolve to a heading (201 rows at open heads, 34 rows in the accepted board designs of HyperfiniteLengthCategories and its Parts II, III and V), 11 (SimultaneousArithmeticRealization) to no text; 37 ids read at the use, the others matched by heading. Boundary citations read: SimultaneousArithmeticRealizationPartV §5.24(c), SamplingFromExpandingNetsPartII §4.19(b), ArithmeticTensorProductFormulaPartX §4.2, SimultaneousNearMinimizers §4.21, RestrictionSpacesOfStationsPartVI §§1.2(d) and 5.31, PressureLawsAndTaggedPacketsPartIII §4.9(c)–(d).
- Dependency check: `depcheck: 168 roadmaps, 951 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, 17 roadmaps read at open heads. On a copy with every remaining unsigned citation signed: 45 UNRESOLVED lines, 11 for SimultaneousArithmeticRealization and 34 for the four HyperfiniteLengthCategories roadmaps, which have no pull request.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing, so there is no signature to compare and no one-tactic probe to run. No `set_option`, no sorry'd data. Nothing outside the folder changes. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Fingerprints: the roadmap is new, so no unit changes fingerprint.
- Filed text: 27 sections compared, with the Scope, Statuses, Notation and Why paragraphs (board issue 41812); departures: none. Where 5.23(a) and 5.27(a)–(b) say "Under PrismAPI and WAPI" and the filed sections say "Under WAPI", the filed Notation paragraph gives PrismAPI as a class argument of §§23 and 27.

Overlap check: read InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartIV, InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII and RestrictionSpacesOfStationsPartVI (the list of open roadmaps; the two other lists are empty); nothing shared. Launch, the hall (Ledger), Virtuosity, Delivered and Premiere are defined in InterpolationAtRetainedPlacesPartIII and proved here; Fair is defined in RestrictionSpacesOfStationsPartVI and proved here; each of the five names this roadmap as the place of those proofs. Ownership was checked against the open pull requests whose files were available, not against the others.

Source independence: 16 passages compared with 3 sources (the 9 manuscript locators, and the library definitions Focus, Sounding, Pays, Laden, SpanIso, Safe and Dry beside the README's prose), none shared beyond formulas and section titles; largest share OAI26lib, all 27 Locators lines (the manuscripts have 9 locators in 6 of them); contents compared with the library's folders Marina, Tide, Radio, Lighthouse and Foyer and with OAI26TSF Chapters 8 and 15: independent beyond the numbering §§1–27 that the filed text fixes, whose order the *Needs:* lines force (2.7 needs 1.1, 3.12 needs 2.7, 4.17 needs 3.12, 5.23 needs 3.15–4.22).

Research link: the performance 5.27(c) and the fair boat 5.23 are the library's form of "Interpolation at all retained places" (OAI26TSF Theorem 15.1, OpenAI 2026), which serves that collection's proofs of finiteness of Ш and of rank equal to analytic rank over ℚ. Rests on the README Summary and OAI26TSF p. 399.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and fit: openai/math at 25d68c0 carries all four headlines (Sounding, Deadweight, CastOff.fair/launch, perform); unrefereed. Field: number theory (math.NT). No cited author or owner matches CBirkbeck.

## Beyond the filed text

The assertions of 1.1(b) after its first; 1.6(c); 3.15(e) as a clause; raft₂ at the integral ground in 3.16(c); 4.20(f); 4.21(d)–(e); 5.23(c); the resonate identities of 5.26(a); 5.27(d); the Checks; the numbering table and the list of homonyms in the Conventions.

## Not verifiable

- SimultaneousArithmeticRealization §§2.7, 2.8, 2.9, 3.15(e), 4.16(a) and 4.17(a): no text on main, at an open head or as an accepted design (R01).
- Supplier sections marked "(heading)" in the citation table: existence and title only.
- The comparisons of scales that the T2 routes leave to the library's tactics (3.14, 4.20(e), 4.21(b)): checked against the library's statements, not step by step.

## Source issues

- none

## For the human reviewers

- Sequencing (R01): SimultaneousArithmeticRealization has a filed text and two design reviews on the job board, no accepted design, no pull request and no merge-order line; this roadmap rests on it in 11 Needs items, three of them hypotheses of its headline.
- HyperfiniteLengthCategories and its Parts II, III and V exist as accepted board designs with no roadmap pull request; their 34 Needs items are unsigned, so no check holds this pull request until they reach main.
- Licence: openai/math is under Apache-2.0 with its copyright placeholder unfilled, and the cited Lean files carry no copyright line (filed text, licence field); the README restates the library's definitions name for name, and `Suggested.lean` declares nothing.
