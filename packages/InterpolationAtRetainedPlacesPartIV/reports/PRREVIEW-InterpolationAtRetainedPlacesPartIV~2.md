# Review of InterpolationAtRetainedPlacesPartIV (pull request #9382 at c078345)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, and it concerns the supply, not the mathematics: four prerequisites on InterpolationAtRetainedPlaces are written in a form the section check does not read, although that roadmap now has text at which they resolve (R01). I found nothing false: the fifteen sampled sections and the four headline statements agree with the collection's library at commit 25d68c0 under the same hypotheses, every supplier section cited exists and states what is used, and every Check I recomputed holds. There are four small corrections and no format note; the head is the one the previous review read, so its three small corrections stand unrepaired. Nothing is left for a human to decide.

## R01 (P2) — Four prerequisites on InterpolationAtRetainedPlaces are written without the section sign, so no check reads them, although that roadmap now has text at which all three cited sections resolve

Work is scheduled, and supply is validated, from the *Needs:* lines. Sections 1.1, 4.15 and 5.23 lose their edges to InterpolationAtRetainedPlaces §§2.6, 1.4 and 4.15, and two of those ids (2.6 and 4.15) are also section numbers of this roadmap, the case in which a bare id is dropped without a trace.

The items are "InterpolationAtRetainedPlaces 2.6" in the needs of 1.1 (line 123), "InterpolationAtRetainedPlaces 1.4; InterpolationAtRetainedPlaces 2.6" in those of 4.15 (line 568) and "InterpolationAtRetainedPlaces 4.15" in those of 5.23 (line 824), repeated in the Dependencies of Layers 1, 4 and 5 (lines 208, 678 and 947). The Conventions bullet "The family's suppliers" (line 33) prescribes this form; it was written when that roadmap had no text. It now has an open pull request. I ran the section check on this head: it reads twelve open roadmaps, and InterpolationAtRetainedPlaces is not among them. On a copy with `§` added to these eight occurrences it also reads InterpolationAtRetainedPlaces at its open head and reports 0 findings. The three sections state what is used: §1.4 defines spectrum wires, §2.6(a) is finite subadditivity of the entropy, §4.15 has wise restriction systems and their dial.

The smallest change: write `InterpolationAtRetainedPlaces §2.6` (1.1), `InterpolationAtRetainedPlaces §§1.4 and 2.6` (4.15) and `InterpolationAtRetainedPlaces §4.15` (5.23) on the three *Needs:* lines and in the three Dependencies paragraphs, and take InterpolationAtRetainedPlaces out of the sentence of line 33 that lists the roadmaps written without the sign. The citations of HyperfiniteLengthCategories and its Parts II and III stay as they are while those roadmaps have no text in the repository. The previous review listed this as a format note; a supplier citation that no check reads, for a supplier whose text exists, is a citation that does not hold.

## C01 — The description says that everything named in the README outside main and the merge order is a consumer, but HyperfiniteLengthCategories and its Parts II and III are prerequisites with no text in the repository

Raised by the previous review and unchanged. The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite". Every layer needs sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII or HyperfiniteLengthCategoriesPartIII (0.27, line 81, needs seven sections of Part III). None of the three is on main or in an open pull request; each is an accepted design on the board, against which I resolved all 23 cited sections. A reader of the merge-order paragraph would expect this pull request to be mergeable once InterpolationAtRetainedPlacesPartIII has merged. Replace the sentence by one that names the three as prerequisites that must reach the repository first, and say that their citations are written without the sign and are read by no check until then.

## C02 — The summary block of the description states the three arithmetic end goals without the README's qualification "from named inputs"

Raised by the previous review and unchanged. The block says that interpolation "reaches, through InterpolationAtRetainedPlacesPartV, three results: elliptic curves over ℚ have completed L-functions with zeros on Re s = 1 … and rank equal to the order of vanishing at s = 1". Read alone, that asserts these statements outright. The README's Summary (line 3) says that the collection's formal assemblies reach them "from named inputs", and the description's own prose paragraph says "derives formally from named inputs". Put the qualification into the block, for example "reaches from named inputs, through InterpolationAtRetainedPlacesPartV, three results".

## C03 — Downstream consumers says that InterpolationAtRetainedPlacesPartV uses the lamps of 5.19, and it does not

Raised by the previous review and unchanged. The first bullet of Downstream consumers (line 951) ends its list with "and the lamps of 5.19". At its open head InterpolationAtRetainedPlacesPartV lists what it takes from this roadmap as §§1.3, 2.6, 2.11, 3.13, 4.15–4.17 and 5.26, cites no 5.19 anywhere, and has the word "lamp" only inside the name of a library file. The other items of the bullet are cited there (1.3(c), 2.6(d), 3.13, 4.15, 4.15(c), 4.16(c), (d), 4.17(a), (d)). Drop "and the lamps of 5.19".

## C04 — The description says the Lean file states definitions and theorems and builds with `sorry` as the only warning; the file declares nothing

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and "the targeted Lake build succeeds with `sorry` as the only warning". `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIV/Suggested.lean` holds a module docstring, one import and an empty namespace, and elaborates with no output at all. Its docstring says why, correctly: none of the four headlines is statable at the pins. The text that would be right: "the Lean file declares nothing, since no headline theorem is statable against the pinned Mathlib and Tau Ceti; its docstring names each and what it lacks; it elaborates without warnings".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.27 second isomorphism theorem (headline, sample) | K², two distinct lines; Y = T a line; Sec/Crochet.lean (enter, access) | (b): 2−1 = 1 = 1−0; at Y = T: 0 = 1−1; (c) at Y = T sends a line to 0 | holds; (c) needs Y ⊓ T = ⊥; library has (c) only, as the Locators say | none |
| 0.27 route | HyperfiniteLengthCategoriesPartIII design 2.7(d), 3.9(c), 3.13(a) | modularity; dim(A, U, T) = dim U − dim T; injective with dim target ≤ dim source is bijective: all stated there | supported | none |
| 1.1 boxes and blends (sample; R01 touches its needs) | every k ≤ 12, w ∈ [−3, 9) in steps 0.1 with 2e^w < 2^k; k = 2 | 83618 integers c with \|c\| ≤ e^w: least absolute residue returns c in all; residue 3 ↦ −1, residue 2 ↦ +2; 2e^(log 2) = 4 = 2² | holds; strict inequality needed; Sec/Headroom.lean hypotheses identical | none |
| 1.1(c) entropy cap | Blend.cap, Blend.record_cap | library: ent/E ≤ #T·((w + 2)/n) under Laws and 0 ≤ w; README the same | matches | none |
| 1.3 radix packing (sample) | Check: m = 55, u = w = 0, k = 12, 11; 512 random admissible (u, w, m, k) | log 55 = 4.00733; 8.00733 ≤ 8.31777 = 12·log 2; 11·log 2 = 7.62462; nine residues distinct; 0 collisions in 512 cases | (b) holds; ZipNotes separate has the same hypotheses | none |
| 1.3(f) ⇒ hypotheses of 1.3(e) | 180689 random admissible (n, fold, k, x, log m, y) | n(x − fold) + 4 ≤ log m and max(…) + 4 ≤ k·log 2: 0 failures; by hand: slacks 6, 6, 5 | holds; Sec/ThroughSlot.lean through matches | none |
| 1.3(c)–(e) | Sec/Audition.lean, Sec/Concertino.lean | released_blend radius n(span − fold); hear_cap: #T·(max(span_f a, span_g b + u/n) + 3/n); hear_recover as (e) | matches | none |
| 2.5 dimension of an axis (sample) | Sec/ThroughSlot.lean, Sec/NightSky.lean; m = 1 | head_clear, pair_through: x ≤ logSize m, y + logSize m ≤ widthTape + 1/n; axis_dim under Size; masterFits: 2·master ≤ widthTape | (a), (b) match; (c) written here, as the Locators say | none |
| 2.5(a) hypothesis 10 ≤ n·fold | InterpolationAtRetainedPlacesPartII §5.28 | tix + fader^10 ≤ n·fold, tix > 0, fader = Ej_75 ≥ 2: fader^10 ≥ 1024 ≥ 10 | holds | none |
| 2.7 last seat (sample) | every n ≤ 200000; n = 3; Sec/LastSeat.lean | n ≤ L·log 2 + 1: 0 failures; at n = 3, L = 4 and 4·log 2 = 2.77259; with base^rolls: n ≤ 1 | holds; instance arguments as in the library | none |
| 2.10 vertical maps, stub printing (sample) | Sec/VerticalStitch.lean, Sec/SectionSeal.lean; RestrictionSpacesOfStationsPartII §3.8 | vx: baste on Ready, else 0; stub: permit false, other operations 0 or ⊥; page fields in the order of clauses (1)–(9) | matches | none |
| 2.11 sections theorem (headline, sample) | Sec/Sections.lean hem_bound, span; Sec/Hem.lean Bound | six fields ↔ unit_pos, axis_dim at the clamp, axis_dim, free_axis, axis_track, axis_pair; span = ⟨star_on, ⟨scope_sheet, seat_covers⟩, stub, page⟩ | matches | none |
| Summary, "integral matrix A" | RestrictionSpacesOfStationsPartII §1.2(b) | OK A means the entries of A are integral | Summary and 2.6(f) agree | none |
| 4.15 colours at a desk (sample; R01 touches its needs) | Bl/Wash.lean, Bl/Groove.lean, Bl/Headset.lean, Bl/ExitMusic.lean | paints, paints_one, groove as (b); dye_sub room 2e^(w+1) < 2^k; washed_out: Fintype I, Reach, Curtained, tOh ≤ #T·(1/n) under PrismAPI, WAPI, Laws | matches | none |
| 4.16(b) radii (used by 4.17) | (master, n) = (4, 1), (4, 3), (9, 2), (2, 1) | 6·loud + 2 = 26, 74, 110, 14 ≤ (6·master + 2)·n = 26, 78, 112, 14; 5·loud + 1 ≤ 6·loud | holds, with equality at n = 1 | none |
| 4.17 readings along benches (sample) | Bl/Echo.lean, Bl/Playback.lean, Bl/Chorister.lean | axis_read needs no Size; short_cube needs Size; CardSound = Spot, Size, Size, Handy; wash_test hypotheses as (e) | matches | none |
| 5.19 lamps, notes, marks (sample) | Bl/MapLight.lean, Bl/MarkerInk.lean; band (1, 2), t = 1; thickness 2·bar | Lamp is Spot with t ≤ bar; μ = t·ℓ ≤ t, ℓ ≤ log 2; μ = 0.69315; bar < 2·bar ≤ bar² | matches; Lamp strictly stronger than Spot | none |
| 5.21 laws of the cold slot maps (sample) | Bl/ChorusLaws.lean, Bl/Louder.lean; A = B = 0 | all under Starry, WAPI, Lamp s; br(s, 0) = 2·br(s, 0) = 0, dim X(s) = unit·res(log 2) > 0 | matches; Full needed | none |
| 5.22 Check (used by 5.23, 5.25) | one lamp, res x > res μ_s | rank ev(s, x) = unit·res μ_s < unit·res x = dim V(x) | both clauses of (b) need x ≤ Σμ | none |
| 5.23 Check (R01 touches its needs) | band (1, 2), t = 1, notch 3/2; InterpolationAtRetainedPlaces §4.15(a) | log 1.5 + log(4/3) = 0.40547 + 0.28768 = 0.69315 = log 2 | holds | none |
| 5.24 masks (sample) | Bl/FullHouse.lean, Bl/CoverCharge.lean; X = Y = K, graph of 2x; T = K × K; X = 0, no sample | 0+1 ≤ 1 gives R = T; 1+1 > 1; 0+0 ≤ 1 but 0 × K ≠ ⊥; route (a) rederived | matches; sample(0) needed | none |
| 5.25 carts (sample) | Bl/SoloLane.lean, Bl/InkCart.lean, Bl/ReturnTickets.lean; the zero cart | castCart_zone, castCart_dim omit WAPI; solo_lane has no Starry, no WAPI; zero family bought at every quote (RestrictionSpacesOfStationsPartIII §2.9(b)) | matches | none |
| 5.26 cold-slot theorem (headline, sample) | Bl/Guard.lean club_sale, colored_jazz, blues | eight fields of Colored ↔ conclusions (1)–(6); blues takes Span and NilSale and returns jazz p; InterpolationAtRetainedPlacesPartIII §5.25(b)–(c) | matches | none |
| 5.28 every run with OffBook (headline, sample) | PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9(d); InterpolationAtRetainedPlacesPartII §5.32 | PrismAPI holds; WAPI holds; NilSale holds under OffBook and PrismAPI | (a)–(c) follow from 2.11 and 5.26 | none |
| Description, summary block (C02) | README line 3; the block | README: "from named inputs"; block: unqualified | block overclaims | C02 |
| Downstream consumers (C03) | supplier list at InterpolationAtRetainedPlacesPartV's head | §§1.3, 2.6, 2.11, 3.13, 4.15–4.17, 5.26; no 5.19 | out of date | C03 |
| Description on the Lean file (C04) | elaboration of Suggested.lean | no declaration, no output, no `sorry` | description contradicted | C04 |

Supplier citations of the changed sections (all sections; the roadmap is new), one row per cited id:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (accepted board design) | yes | heading and the term used found in the section |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | statement read |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only) | yes (accepted board design) | yes | heading and the term used found in the section |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | statement read |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted board design) | yes | heading and the term used found in the section |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted board design) | yes | statement read |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted board design) | yes | statement read |
| 1.1 | InterpolationAtRetainedPlaces 2.6 | yes (open head) | yes | statement read; written without the sign (R01) |
| 1.1 | InterpolationAtRetainedPlacesPartIII §4.16 | yes (open head) | yes | heading and the term used found in the section |
| 1.1 | InterpolationAtRetainedPlacesPartIII §4.17 | yes (open head) | yes | heading and the term used found in the section |
| 1.1 | InterpolationAtRetainedPlacesPartIII §5.20 | yes (open head) | yes | heading and the term used found in the section |
| 1.1 | InterpolationAtRetainedPlacesPartII §2.11 | yes (open head) | yes | heading and the term used found in the section |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | heading and the term used found in the section |
| 1.1 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | heading and the term used found in the section |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 1.2 | InterpolationAtRetainedPlacesPartIII §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 1.2 | InterpolationAtRetainedPlacesPartIII §4.17 | yes (open head) | yes | heading and the term used found in the section |
| 1.2 | InterpolationAtRetainedPlacesPartIII §5.20 | yes (open head) | yes | heading and the term used found in the section |
| 1.2 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | heading and the term used found in the section |
| 1.2 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 1.2 | RestrictionSpacesOfStations §1.3 | yes (open head) | yes | heading and the term used found in the section |
| 1.2 | ActivationOfProjectedProductsPartII §1.2 | yes (open head) | yes | heading and the term used found in the section |
| 1.3 | InterpolationAtRetainedPlacesPartII §3.17 | yes (open head) | yes | heading and the term used found in the section |
| 1.3 | InterpolationAtRetainedPlacesPartII §5.29 | yes (open head) | yes | heading and the term used found in the section |
| 1.3 | InterpolationAtRetainedPlacesPartIII §4.17 | yes (open head) | yes | heading and the term used found in the section |
| 1.3 | InterpolationAtRetainedPlacesPartIII §4.18 | yes (open head) | yes | heading and the term used found in the section |
| 1.3 | InterpolationAtRetainedPlacesPartIII §5.20 | yes (open head) | yes | heading and the term used found in the section |
| 1.3 | InterpolationAtRetainedPlacesPartIII §5.22 | yes (open head) | yes | heading and the term used found in the section |
| 1.3 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | heading and the term used found in the section |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | heading and the term used found in the section |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 2.4 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 2.4 | InterpolationAtRetainedPlacesPartII §5.29 | yes (open head) | yes | heading and the term used found in the section |
| 2.4 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | statement read |
| 2.4 | InterpolationAtRetainedPlacesPartII §5.34 | yes (open head) | yes | heading and the term used found in the section |
| 2.4 | InterpolationAtRetainedPlacesPartIII §4.19 | yes (open head) | yes | heading and the term used found in the section |
| 2.4 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (open head) | yes | heading and the term used found in the section |
| 2.4 | InterpolationAtRetainedPlacesPartIII §5.22 | yes (open head) | yes | heading and the term used found in the section |
| 2.4 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | statement read |
| 2.4 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | yes | heading and the term used found in the section |
| 2.4 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | heading and the term used found in the section |
| 2.4 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.4 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | statement read |
| 2.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 2.5 | InterpolationAtRetainedPlacesPartII §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 2.5 | InterpolationAtRetainedPlacesPartII §1.9 | yes (open head) | yes | heading and the term used found in the section |
| 2.5 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 2.5 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | statement read |
| 2.5 | InterpolationAtRetainedPlacesPartIII §5.22 | yes (open head) | yes | heading and the term used found in the section |
| 2.5 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | statement read |
| 2.5 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | statement read |
| 2.5 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.5 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | statement read |
| 2.5 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 2.6 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 2.6 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | statement read |
| 2.6 | InterpolationAtRetainedPlacesPartIII §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 2.6 | InterpolationAtRetainedPlacesPartIII §3.11 | yes (open head) | yes | heading and the term used found in the section |
| 2.6 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | statement read |
| 2.6 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes | heading and the term used found in the section |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | statement read |
| 2.6 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes | heading and the term used found in the section |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | yes | heading and the term used found in the section |
| 2.6 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | heading and the term used found in the section |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | statement read |
| 2.6 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 2.7 | InterpolationAtRetainedPlacesPartII §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 2.7 | InterpolationAtRetainedPlacesPartII §1.9 | yes (open head) | yes | heading and the term used found in the section |
| 2.7 | InterpolationAtRetainedPlacesPartII §2.11 | yes (open head) | yes | heading and the term used found in the section |
| 2.7 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 2.7 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (open head) | yes | heading and the term used found in the section |
| 2.7 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | heading and the term used found in the section |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | statement read |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | statement read |
| 2.7 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 2.8 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | statement read |
| 2.8 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | heading and the term used found in the section |
| 2.8 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | heading and the term used found in the section |
| 2.8 | RestrictionSpacesOfStations §5.18 | yes (open head) | yes | heading and the term used found in the section |
| 2.8 | RestrictionSpacesOfStations §5.19 | yes (open head) | yes | heading and the term used found in the section |
| 2.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | statement read |
| 2.8 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only) | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | statement read |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted board design) | yes | statement read |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (accepted board design) | yes | statement read |
| 2.9 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.10 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | statement read |
| 2.10 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | heading and the term used found in the section |
| 2.10 | RestrictionSpacesOfStationsPartII §1.5 | yes (open head) | yes | heading and the term used found in the section |
| 2.10 | RestrictionSpacesOfStationsPartII §2.7 | yes (open head) | yes | heading and the term used found in the section |
| 2.10 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | statement read |
| 2.10 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | heading and the term used found in the section |
| 2.10 | RestrictionSpacesOfStations §5.19 | yes (open head) | yes | heading and the term used found in the section |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted board design) | yes | statement read |
| 2.10 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | heading and the term used found in the section |
| 2.11 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 2.11 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (open head) | yes | heading and the term used found in the section |
| 2.11 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | statement read |
| 2.11 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | statement read |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 3.12 | InterpolationAtRetainedPlacesPartIII §5.20 | yes (open head) | yes | heading and the term used found in the section |
| 3.12 | InterpolationAtRetainedPlacesPartIII §5.22 | yes (open head) | yes | heading and the term used found in the section |
| 3.12 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | heading and the term used found in the section |
| 3.12 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | yes | heading and the term used found in the section |
| 3.12 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes | heading and the term used found in the section |
| 3.12 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes | heading and the term used found in the section |
| 3.12 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | heading and the term used found in the section |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes (open head) | yes | heading and the term used found in the section |
| 3.12 | PressureLawsAndTaggedPacketsPartV §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 3.12 | PressureLawsAndTaggedPacketsPartV §1.2 | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 3.13 | InterpolationAtRetainedPlacesPartII §5.29 | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | InterpolationAtRetainedPlacesPartII §5.34 | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | InterpolationAtRetainedPlacesPartIII §5.20 | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | GlobalAndLocalRegisters §3.8 | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | GlobalAndLocalRegisters §5.13 | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | heading and the term used found in the section |
| 3.13 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and the term used found in the section |
| 3.13 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | heading and the term used found in the section |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted board design) | yes | heading and the term used found in the section |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (accepted board design) | yes | heading and the term used found in the section |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (accepted board design) | yes | heading and the term used found in the section |
| 3.13 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | PressureLawsAndTaggedPackets §1.1 (for the Checks only) | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | PressureLawsAndTaggedPackets §1.3 (for the Checks only) | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | PressureLawsAndTaggedPackets §1.4 (for the Checks only) | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | PressureLawsAndTaggedPackets §1.5 (for the Checks only) | yes (open head) | yes | heading and the term used found in the section |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 3.14 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 3.14 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (open head) | yes | heading and the term used found in the section |
| 3.14 | InterpolationAtRetainedPlacesPartIII §5.22 | yes (open head) | yes | heading and the term used found in the section |
| 3.14 | PressureLawsAndTaggedPackets §1.8 | yes (open head) | yes | heading and the term used found in the section |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes (open head) | yes | heading and the term used found in the section |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes (accepted board design) | yes | heading and the term used found in the section |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (accepted board design) | yes | statement read |
| 4.15 | InterpolationAtRetainedPlaces 1.4 | yes (open head) | yes | statement read; written without the sign (R01) |
| 4.15 | InterpolationAtRetainedPlaces 2.6 | yes (open head) | yes | statement read; written without the sign (R01) |
| 4.15 | InterpolationAtRetainedPlacesPartII §3.17 | yes (open head) | yes | heading and the term used found in the section |
| 4.15 | InterpolationAtRetainedPlacesPartIII §4.15 | yes (open head) | yes | heading and the term used found in the section |
| 4.15 | InterpolationAtRetainedPlacesPartIII §4.16 | yes (open head) | yes | heading and the term used found in the section |
| 4.15 | InterpolationAtRetainedPlacesPartIII §4.17 | yes (open head) | yes | heading and the term used found in the section |
| 4.15 | InterpolationAtRetainedPlacesPartIII §4.18 | yes (open head) | yes | heading and the term used found in the section |
| 4.15 | InterpolationAtRetainedPlacesPartIII §5.20 | yes (open head) | yes | heading and the term used found in the section |
| 4.15 | InterpolationAtRetainedPlacesPartIII §5.21 | yes (open head) | yes | heading and the term used found in the section |
| 4.15 | GlobalAndLocalRegisters §3.9 | yes (open head) | yes | heading and the term used found in the section |
| 4.15 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | yes | heading and the term used found in the section |
| 4.15 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | heading and the term used found in the section |
| 4.15 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | yes | heading and the term used found in the section |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 4.16 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 4.16 | InterpolationAtRetainedPlacesPartII §5.29 | yes (open head) | yes | heading and the term used found in the section |
| 4.16 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | statement read |
| 4.16 | InterpolationAtRetainedPlacesPartIII §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 4.16 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | statement read |
| 4.16 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | heading and the term used found in the section |
| 4.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 4.17 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 4.17 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | statement read |
| 4.17 | InterpolationAtRetainedPlacesPartII §5.34 | yes (open head) | yes | heading and the term used found in the section |
| 4.17 | InterpolationAtRetainedPlacesPartIII §4.19 | yes (open head) | yes | heading and the term used found in the section |
| 4.17 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | statement read |
| 4.17 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | statement read |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | heading and the term used found in the section |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 4.18 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 4.18 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | statement read |
| 4.18 | InterpolationAtRetainedPlacesPartII §5.34 | yes (open head) | yes | heading and the term used found in the section |
| 4.18 | InterpolationAtRetainedPlacesPartIII §4.15 | yes (open head) | yes | heading and the term used found in the section |
| 4.18 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | statement read |
| 4.18 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | statement read |
| 4.18 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and the term used found in the section |
| 4.18 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | heading and the term used found in the section |
| 4.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted board design) | yes | heading and the term used found in the section |
| 4.18 | HyperfiniteLengthCategoriesPartII 4.10 | yes (accepted board design) | yes | heading and the term used found in the section |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | heading and the term used found in the section |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 5.19 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 5.19 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | statement read |
| 5.19 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | statement read |
| 5.19 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | yes | heading and the term used found in the section |
| 5.19 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | yes | heading and the term used found in the section |
| 5.19 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | heading and the term used found in the section |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | statement read |
| 5.19 | RestrictionSpacesOfStationsPartV §2.9 | yes (open head) | yes | heading and the term used found in the section |
| 5.19 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | heading and the term used found in the section |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 5.20 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 5.20 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | statement read |
| 5.20 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | statement read |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | statement read |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.20 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.20 | HyperfiniteLengthCategories 4.11 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.20 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | heading and the term used found in the section |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 5.21 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 5.21 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | statement read |
| 5.21 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | yes | statement read |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.10 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted board design) | yes | statement read |
| 5.21 | HyperfiniteLengthCategories 2.5 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.21 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | heading and the term used found in the section |
| 5.21 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 5.22 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 5.22 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.22 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.22 | HyperfiniteLengthCategoriesPartII 2.7 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.22 | HyperfiniteLengthCategoriesPartII 4.10 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.22 | HyperfiniteLengthCategoriesPartII 4.12 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted board design) | yes | statement read |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.22 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | statement read |
| 5.22 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | heading and the term used found in the section |
| 5.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 5.23 | InterpolationAtRetainedPlaces 4.15 | yes (open head) | yes | statement read; written without the sign (R01) |
| 5.23 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 5.23 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | statement read |
| 5.23 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes | statement read |
| 5.23 | RestrictionSpacesOfStationsPartII §2.7 | yes (open head) | yes | heading and the term used found in the section |
| 5.23 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | statement read |
| 5.23 | RestrictionSpacesOfStationsPartII §3.9 | yes (open head) | yes | heading and the term used found in the section |
| 5.23 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | yes | heading and the term used found in the section |
| 5.23 | HyperfiniteLengthCategories 4.9 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.23 | HyperfiniteLengthCategories 4.10 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | heading and the term used found in the section |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 5.24 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 5.24 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | statement read |
| 5.24 | RestrictionSpacesOfStationsPartII §3.13 | yes (open head) | yes | heading and the term used found in the section |
| 5.24 | HyperfiniteLengthCategoriesPartIII 2.22 (for the Checks only) | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | statement read |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (accepted board design) | yes | statement read |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | heading and the term used found in the section |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.29 | yes (open head) | yes | heading and the term used found in the section |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.32 | yes (open head) | yes | statement read |
| 5.25 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | statement read |
| 5.25 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | statement read |
| 5.25 | InterpolationAtRetainedPlacesPartIII §5.25 | yes (open head) | yes | statement read |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.8 | yes (open head) | yes | heading and the term used found in the section |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes | statement read |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (accepted board design) | yes | statement read |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (accepted board design) | yes | heading and the term used found in the section |
| 5.25 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | heading and the term used found in the section |
| 5.25 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.32 | yes (open head) | yes | statement read |
| 5.26 | InterpolationAtRetainedPlacesPartII §5.33 | yes (open head) | yes | statement read |
| 5.26 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | statement read |
| 5.26 | InterpolationAtRetainedPlacesPartIII §5.25 | yes (open head) | yes | statement read |
| 5.26 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | yes | statement read |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | yes | heading and the term used found in the section |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | yes | heading and the term used found in the section |
| 5.28 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes (open head) | yes | statement read |
| 5.28 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes (open head) | yes | statement read |
| 5.28 | InterpolationAtRetainedPlacesPartII §5.28 | yes (open head) | yes | statement read |
| 5.28 | InterpolationAtRetainedPlacesPartII §5.32 | yes (open head) | yes | statement read |
| 5.28 | InterpolationAtRetainedPlacesPartIII §5.24 | yes (open head) | yes | statement read |
| 5.28 | InterpolationAtRetainedPlacesPartIII §5.25 | yes (open head) | yes | statement read |

Downstream use: sections theorem 2.11 with 5.28(a) (a field of InterpolationAtRetainedPlacesPartV's hall; filed text and Summary), 7 clauses: run → InterpolationAtRetainedPlacesPartIII §5.21; OffBook → InterpolationAtRetainedPlacesPartII §5.28; PrismAPI → PressureLawsAndTaggedPacketsPartIII §§3.7–3.8; Bound → 2.8 via 2.5, 2.6; Starry → InterpolationAtRetainedPlacesPartIII §5.24(b) via 2.6(c); scope law with Canopy at rolls → InterpolationAtRetainedPlacesPartIII §3.11(a), InterpolationAtRetainedPlacesPartII §1.9 via 2.6(e), 2.7(d); printing with SectionPage → RestrictionSpacesOfStationsPartII §3.8 via 2.10(c)–(d).
Downstream use: cold-slot theorem 5.26 with 5.28(b) (the other field of that hall), 8 clauses: Span → InterpolationAtRetainedPlacesPartIII §5.24(c); NilSale → InterpolationAtRetainedPlacesPartII §5.32; WAPI → PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIII §4.9(d); jazz → 5.23(b); three pages → RestrictionSpacesOfStationsPartII §§3.8, 3.9, 5.19(a) via 5.23(c); Sale → RestrictionSpacesOfStationsPartIII §2.9(c) via 5.25(c); graph and cart zones → InterpolationAtRetainedPlacesPartIII §§5.24(e), 5.25(a) via 5.20(d), 5.25(c); MM → RestrictionSpacesOfStationsPartII §3.13 via 5.24(c).
Downstream use: coloured printing 5.28(c), 3 clauses: printing of Span → 5.28(a); NilSale → InterpolationAtRetainedPlacesPartII §5.32; Colored → InterpolationAtRetainedPlacesPartIII §5.25(b) via 5.26. In Lean: none of the three is statable at the pins (no run, length category at a scale, sheet or page in the pinned libraries; the only "length category" of the pinned Tau Ceti, in TauCeti/CategoryTheory/Abelian/HaradaSai.lean, is another notion), as the module docstring says.

Overlap check: read InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartV, InterpolationAtRetainedPlacesPartII, RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlaces; nothing shared. Part III states the contracts Span, Colored and Guard and this roadmap proves them; Part V cites only ids this roadmap defines; RestrictionSpacesOfStationsPartIII §§1.3(a) and 1.5(a) run from the pages to the maps, the opposite direction to 2.10(a) and 5.21(c), as the Scope says. No roadmap on main, at an open head or in the HyperfiniteLengthCategories designs states the second isomorphism theorem for zones; 0.27 is its one owner, stated here with its home named. Suggested.lean declares no name.

- Source locators: the Locators lines of the 15 sampled sections against 31 files of OAI26lib at 25d68c0 (every declaration signature read; no `sorry`, `axiom` or `admit` in them); 11 printed-page locators of OAI26TSF matched (pp. 171, 176, 177, 398–401, 406–409).
- Library declarations opened at the Mathlib pin, each as its contract line says: `ZMod.valMinAbs_spec` (Mathlib/Data/ZMod/ValMinAbs.lean), `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean), `Filter.eventually_atTop`, `Filter.atTop_neBot` (Mathlib/Order/Filter/AtTopBot/Basic.lean), `Matrix.mulVec_injective_iff_isUnit` (Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean), `LinearMap.quotientInfEquivSupQuotient` (Mathlib/LinearAlgebra/Isomorphisms.lean), `Chebyshev.isEquivalent_theta_id` (Mathlib/NumberTheory/LSeries/WeakPNT.lean).
- Cross-roadmap citations: 290 cited ids on the *Needs:* lines, 88 distinct (roadmap, section) pairs, all found (13 roadmaps at their open heads, HyperfiniteLengthCategories I–III in accepted designs); 18 sections read in full; ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness and BooleanCircuitsAndBitArithmetic §4.2 found.
- Automatic checks: all passed at this head. My reruns: the dependency check prints `depcheck: 166 roadmaps, 927 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s)` and reads 12 open roadmaps, not InterpolationAtRetainedPlaces (R01); no gap token, no change outside the folder.
- Elaboration: `lake env lean` on Suggested.lean prints nothing. It declares no name, so there is no signature to compare and no one-tactic probe to run; its docstring names the four headlines as not statable, correctly.
- Previous review: no findings; its C01–C03 are unrepaired (same head, same description) and are raised again; its format note is R01 for InterpolationAtRetainedPlaces and dropped for the three roadmaps without text.
- Filed text: 26 sections and the opening paragraphs compared; departures: none. §22(b) is carried as corrected by F01 of the board's design review, and the home of step in §8(c) is a recorded plain slip; 0.27, 2.5(c) and 5.28 are beyond the filed text.
- metadata.toml: `topic = "math.NT"`, `core = true`.

Source independence: 18 passages compared with 2 sources (the definitions and statements of the 15 sampled sections against OAI26lib's declarations and docstrings; Comparisons (1) and (2) against OAI26TSF Definition 15.2 (p. 399), p. 177 and the paragraph of pp. 407–408), none shared beyond forced formulas; largest share OAI26lib, all Locators lines of 1.1–5.26; contents compared with the subsection order of OAI26TSF §§15.1–15.2 (15.1.1–15.1.6, 15.2, 15.2.1): independent, the layers follow the Needs lines and the route departs from the manuscript's (Comparisons (1)–(9)).
Research link: Layers 2 and 5 prove the two contracts that InterpolationAtRetainedPlacesPartV's form of interpolation at all retained places (OAI26TSF Theorem 15.1, p. 399; OpenAI, 2026) takes as fields; that preprint uses the theorem toward finiteness of Tate–Shafarevich groups. Rests on the README's Summary and OAI26TSF §15, not on refereed literature.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments…") meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (openai/math, Ambient/Sections and Ambient/Blues, 31 files read) and OAI26TSF, both unrefereed; field: number theory; no cited author or owner matches CBirkbeck.

## Not verifiable

- HyperfiniteLengthCategories and its Parts II and III have no text on main or in an open pull request; their 23 cited sections were resolved against the accepted designs, whose ids could still move.
- The library files of the unsampled sections (1.2, 2.4, 2.6, 2.8, 2.9, 3.12–3.14, 4.16, 4.18, 5.20, 5.22) were opened only where a sampled section uses them (Hem, NightSky, Jazz, Intermission, Crochet).
- The collection's Lean development was read as text, not built; "closed term" rests on reading for `sorry`, `axiom` and `admit`.

## Source issues

- none

## For the human reviewers

- none
