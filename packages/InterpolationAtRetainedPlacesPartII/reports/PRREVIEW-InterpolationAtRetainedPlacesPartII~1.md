# Review of InterpolationAtRetainedPlacesPartII (pull request #9347 at cbf21e6)
**Verdict:** needs changes

**Summary.** One finding blocks approval. SimultaneousArithmeticRealization supplies the dials, stocks, theaters, items, Supply, Score, Uniform and Hospitality that every layer uses, but it is not on main, has no open pull request and has no line in the merge order. As a result its 34 cited sections resolve nowhere in the roadmap repository (R01). This re-raises a finding that the board settled as not actionable inside the package, so the order of merging is for the board to decide. The mathematics I checked holds: the 15 sampled sections agree with the formal library at their locators, every Check and route inequality I recomputed is right, and `Suggested.lean` elaborates with its one headline. There are three small corrections (two to the pull request's text, one to the Conventions) and one format note, and one licence question for the human reviewers.

## R01 (P1) — The 34 citations of SimultaneousArithmeticRealization, on which every layer rests, point to a roadmap that is not on main, not in an open pull request and not in the merge order

Re-raised: F01 of the first red-team round, the finding on this supplier that its repair marked not actionable in this package. Such a finding stays settled unless the reason given for it is wrong, and the reason given here no longer holds, as explained below.

**Why it matters.** Dials, stocks, stages, theaters, SKUs, items, Supply, shows with Quality, Audience, hosts, Hospitality, Score and Uniform all come from SimultaneousArithmeticRealization §§1.1, 1.2, 2.7–2.9, 3.12–3.15, 4.16 and 4.17. They enter the scenery of 1.2 and through it 1.3, 1.6–1.8, 2.11, 2.13, 2.14, 3.17, 3.18, 4.20, 5.28, 5.31, 5.34 and 5.36 (the Dependencies paragraphs of Layers 1–5 and the contract list at line 863). If the pull request merged now, main would hold a roadmap whose central supplier does not exist there. Neither the premises 2.13 (Hospitality, Uniform(K0), the dial and stock of a scenery) nor the stock theorem 5.36 (Score, Supply, items) could then be read against a supplier text.

**How I know.** SimultaneousArithmeticRealization is absent from main's `TauCetiRoadmap/` and from every open roadmap pull request (only its Parts II–V are open). The merge order lists its Parts II and V but not the roadmap itself. On the board, its folder holds a filed text and two design reviews asking for changes, but no accepted design.

The dependency check and the section check pass only because they never see these edges. The needs lines name the roadmap without ids (Conventions, line 50), and a roadmap with no text is not resolved. The other four suppliers with text only on the board (InterpolationAtRetainedPlaces, and HyperfiniteLengthCategories with its Parts II and V) have accepted designs and stand before this roadmap in the merge order. They are not part of this finding.

**Why the earlier answer does not settle it.** The repair answered "not actionable in this package: … placing it, with the hold on the port until it is placed, is a merge-order decision outside this folder". That answer assumed the port would wait. It did not wait: the pull request is now offered for approval with the supplier still unplaced. The question is now whether this pull request can be approved, and that answer does not address it.

**The smallest change.** Nothing inside this folder: the citations stay as filed. Hold the pull request until SimultaneousArithmeticRealization has three things: an accepted design, a line in the merge order before this roadmap, and a roadmap pull request. Then check the 34 ids against that head, and add it, with the four suppliers above, to the description's list of what must merge first.

## C01 — The description says that every roadmap it does not list is a consumer, but five suppliers are missing from it

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The head contradicts this. The README cites InterpolationAtRetainedPlaces, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartV and SimultaneousArithmeticRealization as suppliers in the Dependencies paragraph of every layer. None of them is on main or in an open pull request, so none appears in the merge-order paragraph either. Suggested text: "Roadmaps on main are cited by name. Five suppliers have no roadmap text yet and must land first: InterpolationAtRetainedPlaces and HyperfiniteLengthCategories with its Parts II and V (accepted designs, earlier in the merge order) and SimultaneousArithmeticRealization (not yet in the merge order). Everything else named in the README is a consumer."

## C02 — The summary block says finite menus answer every flyer; the README proves it only for boxed flyers

"so finite menus answer every flyer" (the summary block, first paragraph). Retail and the item of least regret (3.18, 3.19(b)) concern only boxed flyers: widths, |log s.a|, |log s.b| and m(n) at most n², and commonPrice(A_j) < n². Write "every boxed flyer", as the README's own Summary does.

## C03 — The Conventions bullet on PrismAPI leaves 4.20 out of the sections where it enters, and puts the tag-free 4.22 in

The bullet at line 55 says "PrismAPI enters where tags are used (4.21–4.27, 5.31–5.34)". But the marks and batches of 4.20(a), and with them 4.20(ii), are taken under PrismAPI. The Layer 4 introduction (line 456) says so ("marks, batches, rollers, looms and the supplies"), the needs line of 4.20 lists PressureLawsAndTaggedPacketsPartIII §3.7, and in the formal library `mark`, `Batch` and `parcel` follow `variable [PrismAPI]` (AM/Supply/Ensemble.lean, AM/Supply/Vendor.lean). Conversely, 4.22 uses no tag. Write "(4.20, 4.21 and 4.23–4.27, 5.31–5.34)".

## N01 — The needs lines cite five suppliers without ids

Every needs line points to the layer's Dependencies paragraph for the ids of InterpolationAtRetainedPlaces, SimultaneousArithmeticRealization and the three HyperfiniteLengthCategories roadmaps. Once these roadmaps have texts that the checks read, writing the signed ids on the needs lines (for example `SimultaneousArithmeticRealization §§2.7 and 2.8`) would let the section check see those edges.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2(c) count of retained places, and its Checks | ℚ(i) with Π = {2, 3}; ℚ(∛2); Π = ∅; ℚ | 2 + 2 = 4 places of weight 1/2, group sums 1; 3·#Π; 0; one place of weight 1; counting prime ideals gives 2 | holds (Mathlib `NumberField.Embeddings.card`) | none |
| 1.3 programs, keys, frame (sample) | AM/Production.lean | keys covered by U ⊔ {none}, tables, J, small codes (`countable_key`); depth 2·bar; labels Nat.Primes, marks primes | agrees | none |
| 1.5 Runnable, performances (sample) | AM/Performance.lean, AM/Ink.lean | 7 fields: Ready; 1 ≤ A ≺ ★J; width ≤ ★M; ★L moderate; 1 ≺ ★G_I; light marks; testable places | agrees | none |
| 1.7 stencil, chords, notes (sample) | AR/Refrain.lean, AR/Score.lean | rate(full) = volume + volume, cost 0; rate(gate) = volume; chorus ent = Lyric.ent and gong ent = PlainSum for invariant p | agrees | none |
| 1.8 playhouses (sample) | AM/Playhouse.lean | pad = EjN 14, bits + 1 = Ejbits 30, l = EjN 15, L = Ej 16, width ≤ rolls; `coin`: l = Ej 15, L = Ej 16 | agrees | none |
| 1.9 and the Conventions on logUnit | n = 10; x = 2 | 10/log 2 = 14.43, floor 14, 14·log 2 = 9.704 ∈ [9, 10]; 2^14 = 16384 ≤ e^10 = 22026 < 2^15; 2/log 2 = 2.885, 2·log 2 = 1.386; nearest integer 3 gives 2.079 > 2 | holds | none |
| 2.10 the drum | exponents 4, 5 of N0; log H | 0.00057 ≤ 640/2^20 = 0.000610; 512/2^20 = 0.000488 < 0.00057; log H = J^5·log 2 = N0^30·log 2 ≤ N0^40/10^4 | holds | none |
| 2.11 the pitch (sample) | dial clauses; AM/Pitch.lean | (log 1/ε)^10^4 = 2^(3·10^5·Qb^21) ≤ 2^(Qb^76) = N; d^10^4 = 2^(2·10^6·Qb/2^13) ≤ N; N^10^4 < Q_(K+1) ≤ Q_(10^9) | holds; agrees | none |
| 2.13 the premises (headline) | ℚ(i) against ℚ(√−3); AM/Premises.lean | hypothesis ★(∃ u, u² = −1) passed to `host` and `uni`; ℚ(√−3) Galois, totally complex, no i: excluded | agrees | none (supplier: R01) |
| 2.14 booking (sample) | AM/Booking.lean | [WAPI], Audience, a house give ∃ production with that program, Inked; page = positive cell × ℕ, space of level 5 | agrees | none |
| 3.16 letters (sample) and Check | ℚ, A = (1/2), d = 2 and d = 1 | form(2) = 2y − x = 2(y − x/2); act((1/2)) = 0 (RSS-II §1.3(a)), so form(1) = y ≠ y − x/2 for x ≠ 0 | holds; agrees with AM/Menu/Usher.lean | none |
| 3.17 flyers (sample) and Check | ε < 0, ε = 0 | widths(a) ≤ widths(a) + ε fails for ε < 0, as Lane ≠ ∅ (pad ≥ 1, L and Arch K nonempty); `print_sku` at 0 | holds | none |
| 3.18 Retail (sample) and Check | U = {u, w}, (1, 1) and (0, 0), asked at (1, 1/2) | regret(u) = 1/2, regret(w) = 1; choosing by height alone picks w, shortfall 1 > 1/2 + tix | holds; agrees with AM/Menu/Retail.lean | none |
| 3.19(a) finite menus (headline, in Lean) | ℚ, 1 × 1, r = 1; σ empty; a = 3/2, 1/3, 2^−k | b ∈ {±1, ±2}, a ∈ {0, ±1, ±2, ±1/2}: 7; σ empty: price = sInf ℝ = 0, elaborated; 3/2 needs \|ba\| ≥ 3 > e | holds | none |
| 3.19(b) boxes (sample) | ε = 1/2, x = ±0.4; ε = 1/4, b = 1 | ⌊−0.8⌋ = −1, ⌊0.8⌋ = 0; truncation gives 0, 0 but 0.4 > −0.4 + 0.5; nine boxes −4…4 | holds; agrees with AM/Menu/Placard.lean | none |
| 4.20 batches and backing (sample) | par against base; PrismAPI scope | base = n·pad·#L·D/pad = n·rods (`base_eq`); `mark`, `Batch`, `parcel` follow `variable [PrismAPI]` | agrees; Conventions range omits 4.20 | C03 |
| 4.22(b) Check on log(#J + 1) | ℚ, kit (1), A_j = (1), x_j = −1, y = 1 | surcharge = log 1 + 0 + 1 = 1 (RSS-II §1.3(b)); form = 1 + #J; bound (#J + 1)·e^8, e^8 = 2980.96 | holds | none |
| 4.24(i) Check on the curtain's slack | g = 1 | 2e^(−g−4) ≤ e^(−g) as 2 ≤ e^4 = 54.6; 1 + 2/e = 1.736 > e^(1/e) = 1.445 | holds | none |
| 4.27(iv) the four supplies (headline) | assembly of the route | price + Σ save·rent ≤ rods·due(y) + #primes·depth·gap; gap ≤ rods(boxOffice − entry); depth ≥ 0 gives the stated height | holds | none |
| 5.29 adverts (sample) and Check | x = y = 0, band (1, 2), t = 1, A = 0 | μ = log 2 = 0.693, total = 0, earn = −0.693; Fit fields agree with AM/Offers/Advert.lean | holds | none |
| 5.30(a) Check on the order | n = 10, t = 1/4 | ⌈2.5⌉ = 3, 0.3 − 0.25 = 0.05 ∈ [0, 0.1); floor gives 2 and −0.05 | holds | none |
| 5.31 the stock (headline, sample) | AM/Offers/Masks.lean, Clearance.lean | free: Stock(total, 0); mask: Ready t, R.Mod t; direct: 1 ≤ y; clearance: μ ≤ y, dyadic, room 1 y, Discount d, s.t·ν·rd/2 ≲ d | agrees | none |
| 5.36 the stock theorem (headline, sample) | caps of 4.20(iii); AM/Offers/Ticket.lean | a = max(min(e, r/par), 0) ≤ max(r/par, 0); b ≥ p/rent; e − a ≤ max(e − r/par, 0) ≲ 0 | holds; agrees with `stock` | none |
| 5.28 Check | n = Ej_74 | tix ≈ 2^(−2·Qb^75) > trim = 2^(−100·Qb^76) | Check right | none |
| 5.32 Check | ℚ(i) | rd = log 4/2 = log 2; diff(2) = 2·log 2/2 = log 2 | holds | none |

- Filed text: 36 units compared (§§1–35 and the theorem of §29, which 5.36 carries, board issue 41809); departures: none.
- Locators checked against the text: 15 sampled sections against 24 files of OAI26lib at commit 25d68c0, all agreeing; the 11 manuscript locators of 5.35 and the References (OAI26TSF pp. 171, 175, 398, 399, 401, 412; OAI26BSD pp. 50–51, 51, 62, 63), all agreeing.
- Library declarations opened at the pin: Mathlib NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61 (`card`) and :109 (`finite_of_norm_le`, under `[NormedAlgebra ℚ A]`), NumberTheory/Padics/Complex.lean:248 and :252, FieldTheory/Galois/Basic.lean:106, NumberTheory/NumberField/House.lean:40; Tau Ceti NumberTheory/Height/Absolute.lean:161 and :190.
- Cross-roadmap citations resolved: 233. 199 resolve to existing headings (open heads, main, accepted board designs), 53 of them with the body read; 34 cite SimultaneousArithmeticRealization, which has no text (R01).
- Automatic checks: all passed at this head; I reran the dependency check (0 problems) and the section check (0 findings).
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning (`sorry`, line 101). `#check @` of the six declarations matches the README (3.19(a), Universes bullet). The one-tactic probe fails (`simp` makes no progress; `Set.toFinite` finds no instance), and `exact?` finds only the theorem itself.
- Duplication: the five definitions have the bodies of RestrictionSpacesOfStations' `Suggested.lean` at its open head, under another namespace (Scope and ownership says why). No library declaration (Loogle and LeanSearch leads opened) and no roadmap (search of main and open heads) states the finite-menu theorem.
- metadata.toml: topic math.NT, `core = true`, correct.

Downstream use: the premises 2.13 (used by Parts III and V), 9 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; the goal → ObstructionToMixingPartIII §6.21(d); Hospitality → SimultaneousArithmeticRealization §4.16(a), no text (R01); Uniform(K0) → SimultaneousArithmeticRealization §4.17(a), no text (R01); soundstage → 1.1(b); internal u with u² = −1 → HyperfiniteLengthCategories §2.4; internal scenery → 1.2, whose dial, stock, stage and theater are SimultaneousArithmeticRealization §§1.1, 2.7–2.9, no text (R01); Premises → 2.13 with 2.11, 2.12 and ObstructionToMixingPartIII §6.21(b); snapshot → 1.4.

Downstream use: the stock theorem 5.36 (used by Parts III to V), 7 clauses: OffBook → 5.28 (Score: SimultaneousArithmeticRealization §4.17, R01); fitting advert → 5.29 with RestrictionSpacesOfStations §1.6 and RestrictionSpacesOfStationsPartII §1.2; ★Backed → 4.20(b) (Supply: SimultaneousArithmeticRealization §3.12, R01); moderate at Ceiling → HyperfiniteLengthCategoriesPartII §1.2; ≲ → HyperfiniteLengthCategoriesPartII §1.1; par and rent → 4.20(b); Stock → 5.29 with 3.18.

Downstream use: finite menus 3.19(a), 4 clauses: number field → Mathlib `NumberField`; matrices on finite index types → Mathlib `Matrix`; commonPrice → RestrictionSpacesOfStations §1.2, written out in `Suggested.lean`; finiteness → `finite_setOf_commonPrice_lt`, elaborated.

Overlap check: read InterpolationAtRetainedPlacesPartIII, RestrictionSpacesOfStationsPartIII, GlobalAndLocalRegisters, SimultaneousArithmeticRealizationPartV and RestrictionSpacesOfStationsPartV (no roadmap on main is close); nothing shared. Part III cites this roadmap's §§1.1–1.9, 2.13–2.15, 3.16, 3.17, 3.19, 5.28–5.30 and 5.32–5.34 under the ids defined here and owns none of their objects (its dial inequalities 4.13 are consequences of a general dial, not the drum or the pitch). The other four own kits, slots, carts, frames, readers, deliveries and the proof of Audience, which this roadmap cites. Searching main and the open heads for soundstages, sceneries, playhouses, least regret, nil sales and retained places finds no other owner.

```text
depcheck: 163 roadmaps, 884 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); GlobalAndLocalRegisters (#9167 at e7d3cee); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); ObstructionToMixingPartIII (#9311 at d047899); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1)
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Supplier citations, one row per citation. The ids of the five suppliers that the needs lines name without ids are taken from the layer's Dependencies paragraph ("id from Dependencies"). The note gives the supplier's heading.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories §2.4 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Germs at bounded support; internal types |
| 1.1 | HyperfiniteLengthCategories §3.6 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Internal maps, predicates, finiteness, the index |
| 1.1 | HyperfiniteLengthCategories §3.7 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Hyper arithmetic and internal arrays |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.1 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Laws of orders of magnitude |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Residue sums and averages at a scale |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design (accepted)) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 1.1 | RestrictionSpacesOfStations §1.4 | yes (open head) | subject agrees (heading) | Kits |
| 1.1 | RestrictionSpacesOfStations §1.5 | yes (open head) | subject agrees (heading) | Station fields and internal primes |
| 1.1 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes, body read | Stamps, slots and cells |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes, body read | Roofs and the parameters of a station |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | subject agrees (heading) | Scenes, frames and cells |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.3 | yes (open head) | subject agrees (heading) | The cost class |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | subject agrees (heading) | Kits, estates and the theorem |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | subject agrees (heading) | Slope sectors and their mass |
| 1.2 | RestrictionSpacesOfStations §1.4 | yes (open head) | subject agrees (heading) | Kits |
| 1.2 | RestrictionSpacesOfStations §1.5 | yes (open head) | subject agrees (heading) | Station fields and internal primes |
| 1.2 | SimultaneousArithmeticRealization §1.1 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.2 | SimultaneousArithmeticRealization §2.7 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.2 | SimultaneousArithmeticRealization §2.8 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.2 | SimultaneousArithmeticRealization §2.9 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.3 | GlobalAndLocalRegisters §1.2 | yes (open head) | subject agrees (heading) | Admitted reads, qualified tests, narrow codes |
| 1.3 | GlobalAndLocalRegisters §1.3 | yes (open head) | yes, body read | Price readers and frames |
| 1.3 | InterpolationAtRetainedPlaces §6.20 | yes (board design (accepted)) | yes, body read | id from Dependencies; Rich palettes and broad scripts |
| 1.3 | SimultaneousArithmeticRealization §3.12 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.3 | SimultaneousArithmeticRealization §3.13 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.3 | SimultaneousArithmeticRealization §3.14 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.3 | SimultaneousArithmeticRealization §3.15 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.3 | SimultaneousFeasibilityOfPrices §1.6 | yes (open head) | subject agrees (heading) | Rolls, coupons and palettes |
| 1.4 | HyperfiniteLengthCategories §2.5 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 1.4 | ObstructionToMixingPartIII §6.21 | yes (open head) | yes, body read | The veto |
| 1.5 | GlobalAndLocalRegisters §2.5 | yes (open head) | subject agrees (heading) | Inputs |
| 1.5 | HyperfiniteLengthCategories §2.4 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Germs at bounded support; internal types |
| 1.5 | HyperfiniteLengthCategories §2.5 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 1.5 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Residue sums and averages at a scale |
| 1.5 | HyperfiniteLengthCategoriesPartV §1.1 | yes (board design (accepted)) | yes, body read | id from Dependencies; Tickets, worlds, readers, forms; the parameters |
| 1.5 | HyperfiniteLengthCategoriesPartV §1.2 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Observers, nearness, the specification, ready |
| 1.5 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | subject agrees (heading) | Worlds: hits, quietness, tags and carrying |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | subject agrees (heading) | Slope sectors and their mass |
| 1.6 | GlobalAndLocalRegisters §3.7 | yes (open head) | subject agrees (heading) | Registers and arrows |
| 1.6 | GlobalAndLocalRegisters §3.8 | yes (open head) | subject agrees (heading) | The register signature |
| 1.6 | HyperfiniteLengthCategories §2.4 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Germs at bounded support; internal types |
| 1.6 | HyperfiniteLengthCategories §2.5 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Residue sums and averages at a scale |
| 1.6 | SimultaneousArithmeticRealization §2.7 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.6 | SimultaneousArithmeticRealization §2.8 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.6 | SimultaneousArithmeticRealization §3.14 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.7 | GlobalAndLocalRegisters §3.9 | yes (open head) | subject agrees (heading) | Bundles, capacity, cost and entropy readers |
| 1.7 | HyperfiniteLengthCategories §2.4 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Germs at bounded support; internal types |
| 1.7 | HyperfiniteLengthCategories §2.5 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | subject agrees (heading) | Consequences of the flow laws |
| 1.7 | SimultaneousArithmeticRealization §1.1 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.7 | SimultaneousArithmeticRealization §1.2 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.7 | SimultaneousArithmeticRealization §3.13 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.7 | SimultaneousArithmeticRealization §3.14 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.7 | SimultaneousArithmeticRealization §3.15 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.7 | SimultaneousFeasibilityOfPrices §1.3 | yes (open head) | subject agrees (heading) | Laws on tables |
| 1.8 | GlobalAndLocalRegisters §5.15 | yes (open head) | subject agrees (heading) | Yields, zooms, chutes and deliveries |
| 1.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design (accepted)) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 1.8 | SimultaneousArithmeticRealization §2.7 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 1.9 | HyperfiniteLengthCategories §2.4 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Germs at bounded support; internal types |
| 1.9 | HyperfiniteLengthCategories §2.5 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 1.9 | HyperfiniteLengthCategories §3.7 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Hyper arithmetic and internal arrays |
| 1.9 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | subject agrees (heading) | Motors, chassis and sheets |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | subject agrees (heading) | Grids and grid actions |
| 2.10 | HyperfiniteLengthCategories §2.4 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Germs at bounded support; internal types |
| 2.10 | HyperfiniteLengthCategories §2.5 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 2.10 | HyperfiniteLengthCategories §3.7 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Hyper arithmetic and internal arrays |
| 2.10 | HyperfiniteLengthCategoriesPartII §1.1 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Laws of orders of magnitude |
| 2.10 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 2.10 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design (accepted)) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 2.10 | HyperfiniteLengthCategoriesPartV §1.1 | yes (board design (accepted)) | yes, body read | id from Dependencies; Tickets, worlds, readers, forms; the parameters |
| 2.10 | ObstructionToMixingPartIII §6.20 | yes (open head) | yes, body read | Constants, the clock, large hyperreals, the environment |
| 2.10 | SimultaneousFeasibilityOfPrices §1.5 | yes (open head) | yes, body read | The tower of scales |
| 2.11 | HyperfiniteLengthCategories §2.5 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 2.11 | HyperfiniteLengthCategories §3.7 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Hyper arithmetic and internal arrays |
| 2.11 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design (accepted)) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 2.11 | ObstructionToMixingPartIII §6.20 | yes (open head) | yes, body read | Constants, the clock, large hyperreals, the environment |
| 2.11 | SimultaneousArithmeticRealization §1.1 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 2.11 | SimultaneousArithmeticRealization §2.7 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 2.12 | HyperfiniteLengthCategories §3.6 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Internal maps, predicates, finiteness, the index |
| 2.12 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 2.12 | HyperfiniteLengthCategoriesPartII §4.12 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Residue sums and averages at a scale |
| 2.12 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design (accepted)) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 2.13 | HyperfiniteLengthCategories §2.5 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 2.13 | ObstructionToMixingPartIII §6.20 | yes (open head) | yes, body read | Constants, the clock, large hyperreals, the environment |
| 2.13 | ObstructionToMixingPartIII §6.21 | yes (open head) | yes, body read | The veto |
| 2.13 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | subject agrees (heading) | The world rules |
| 2.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | subject agrees (heading) | Kits, estates and the theorem |
| 2.13 | SimultaneousArithmeticRealization §1.1 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 2.13 | SimultaneousArithmeticRealization §2.7 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 2.13 | SimultaneousArithmeticRealization §3.15 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 2.13 | SimultaneousArithmeticRealization §4.16 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 2.13 | SimultaneousArithmeticRealization §4.17 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 2.14 | GlobalAndLocalRegisters §1.1 | yes (open head) | subject agrees (heading) | Levels of cardinality |
| 2.14 | GlobalAndLocalRegisters §1.2 | yes (open head) | subject agrees (heading) | Admitted reads, qualified tests, narrow codes |
| 2.14 | GlobalAndLocalRegisters §1.3 | yes (open head) | yes, body read | Price readers and frames |
| 2.14 | GlobalAndLocalRegisters §1.4 | yes (open head) | yes, body read | Existence of price readers |
| 2.14 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | subject agrees (heading) | Scenes, frames and cells |
| 2.14 | PressureLawsAndTaggedPackets §1.4 | yes (open head) | subject agrees (heading) | Two-sided ghost sequences |
| 2.14 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | subject agrees (heading) | The world rules |
| 2.14 | SimultaneousArithmeticRealization §3.12 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 2.14 | SimultaneousArithmeticRealization §3.15 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 2.15 | GlobalAndLocalRegisters §5.15 | yes (open head) | subject agrees (heading) | Yields, zooms, chutes and deliveries |
| 2.15 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 2.15 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design (accepted)) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 2.15 | HyperfiniteLengthCategoriesPartV §1.1 | yes (board design (accepted)) | yes, body read | id from Dependencies; Tickets, worlds, readers, forms; the parameters |
| 2.15 | HyperfiniteLengthCategoriesPartV §1.2 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Observers, nearness, the specification, ready |
| 2.15 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | subject agrees (heading) | The world rules |
| 3.16 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes, body read | Coordinates at a station |
| 3.17 | SimultaneousArithmeticRealization §3.12 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 3.18 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes, body read | Clearing prices |
| 3.18 | SimultaneousArithmeticRealization §3.12 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 3.19 | DiophantineApproximationAndTranscendence §0.3 | yes (main) | yes, body read | Finiteness and size estimates |
| 3.19 | HyperfiniteLengthCategories §2.5 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 3.19 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | subject agrees (heading) | The world rules |
| 3.19 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes, body read | Sizes of numbers and matrices |
| 3.19 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes, body read | Clearing prices |
| 3.19 | RestrictionSpacesOfStations §1.20 | yes (open head) | yes, body read | The row-sum size of a matrix over a number field |
| 4.20 | InterpolationAtRetainedPlaces §1.1 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Marks |
| 4.20 | InterpolationAtRetainedPlaces §1.3 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Saturation of tags; the hue |
| 4.20 | InterpolationAtRetainedPlaces §2.10 | yes (board design (accepted)) | yes, body read | id from Dependencies; Masked caps and the coat |
| 4.20 | InterpolationAtRetainedPlaces §2.6 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Columns, sinks, envelopes and loads |
| 4.20 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | subject agrees (heading) | Setups, desks and tags |
| 4.20 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | subject agrees (heading) | Grading |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 4.20 | SimultaneousArithmeticRealization §3.12 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 4.20 | SimultaneousArithmeticRealization §3.15 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 4.21 | InterpolationAtRetainedPlaces §1.3 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Saturation of tags; the hue |
| 4.21 | InterpolationAtRetainedPlaces §3.12 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Swatches and paints from packets |
| 4.21 | InterpolationAtRetainedPlaces §3.13 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Wheels and the spin |
| 4.21 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes, body read | Packet estimates |
| 4.21 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | subject agrees (heading) | Grading |
| 4.21 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 4.21 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes, body read | Reveals, merges, holding and vanishing |
| 4.22 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes, body read | Sizes of numbers and matrices |
| 4.22 | RestrictionSpacesOfStations §1.4 | yes (open head) | subject agrees (heading) | Kits |
| 4.22 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes, body read | Coordinates at a station |
| 4.23 | InterpolationAtRetainedPlaces §1.3 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Saturation of tags; the hue |
| 4.23 | InterpolationAtRetainedPlaces §2.7 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Boxes of integers |
| 4.23 | InterpolationAtRetainedPlaces §3.12 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Swatches and paints from packets |
| 4.23 | InterpolationAtRetainedPlaces §3.13 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Wheels and the spin |
| 4.23 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes, body read | Packet estimates |
| 4.23 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | subject agrees (heading) | Grading |
| 4.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 4.23 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes, body read | Reveals, merges, holding and vanishing |
| 4.24 | InterpolationAtRetainedPlaces §1.3 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Saturation of tags; the hue |
| 4.24 | InterpolationAtRetainedPlaces §2.11 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Granules and exact sequences |
| 4.24 | InterpolationAtRetainedPlaces §2.6 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Columns, sinks, envelopes and loads |
| 4.24 | InterpolationAtRetainedPlaces §2.7 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Boxes of integers |
| 4.24 | InterpolationAtRetainedPlaces §3.12 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Swatches and paints from packets |
| 4.24 | InterpolationAtRetainedPlaces §3.13 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Wheels and the spin |
| 4.24 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | subject agrees (heading) | Flows, contexts, dominance and rebates |
| 4.24 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes, body read | Packet estimates |
| 4.24 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | subject agrees (heading) | Grading |
| 4.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 4.24 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes, body read | Reveals, merges, holding and vanishing |
| 4.25 | InterpolationAtRetainedPlaces §2.11 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Granules and exact sequences |
| 4.25 | InterpolationAtRetainedPlaces §2.6 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Columns, sinks, envelopes and loads |
| 4.25 | InterpolationAtRetainedPlaces §3.13 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Wheels and the spin |
| 4.25 | InterpolationAtRetainedPlaces §5.19 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Discounts |
| 4.25 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | subject agrees (heading) | Flows, contexts, dominance and rebates |
| 4.25 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | subject agrees (heading) | Grading |
| 4.25 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 4.26 | InterpolationAtRetainedPlaces §1.3 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Saturation of tags; the hue |
| 4.26 | InterpolationAtRetainedPlaces §2.10 | yes (board design (accepted)) | yes, body read | id from Dependencies; Masked caps and the coat |
| 4.26 | InterpolationAtRetainedPlaces §2.6 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Columns, sinks, envelopes and loads |
| 4.26 | InterpolationAtRetainedPlaces §2.9 | yes (board design (accepted)) | yes, body read | id from Dependencies; The entropy ceiling of tagged trimmed signals |
| 4.26 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | subject agrees (heading) | Grading |
| 4.26 | PressureLawsAndTaggedPackets §2.6 | yes (open head) | subject agrees (heading) | Harvest |
| 4.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 4.26 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes, body read | Reveals, merges, holding and vanishing |
| 4.27 | InterpolationAtRetainedPlaces §3.12 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Swatches and paints from packets |
| 4.27 | InterpolationAtRetainedPlaces §3.13 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Wheels and the spin |
| 4.27 | InterpolationAtRetainedPlaces §5.19 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Discounts |
| 4.27 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes, body read | Packet estimates |
| 4.27 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | subject agrees (heading) | Grading |
| 4.27 | PressureLawsAndTaggedPackets §2.6 | yes (open head) | subject agrees (heading) | Harvest |
| 4.27 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 5.28 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design (accepted)) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 5.28 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | subject agrees (heading) | The world rules |
| 5.28 | SimultaneousArithmeticRealization §4.17 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 5.29 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design (accepted)) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 5.29 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes, body read | Stamps, slots and cells |
| 5.29 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | subject agrees (heading) | Matrices at a station |
| 5.30 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 5.30 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design (accepted)) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 5.30 | InterpolationAtRetainedPlaces §2.9 | yes (board design (accepted)) | yes, body read | id from Dependencies; The entropy ceiling of tagged trimmed signals |
| 5.30 | InterpolationAtRetainedPlaces §3.12 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Swatches and paints from packets |
| 5.30 | InterpolationAtRetainedPlaces §3.13 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Wheels and the spin |
| 5.30 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes, body read | Packet estimates |
| 5.30 | RestrictionSpacesOfStations §1.5 | yes (open head) | subject agrees (heading) | Station fields and internal primes |
| 5.30 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes, body read | Stamps, slots and cells |
| 5.30 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | subject agrees (heading) | Widths and live slots |
| 5.30 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | subject agrees (heading) | Matrices at a station |
| 5.30 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes, body read | Coordinates at a station |
| 5.31 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes, body read | Packet estimates |
| 5.31 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | subject agrees (heading) | Sensors and the pressure laws |
| 5.31 | PressureLawsAndTaggedPackets §2.6 | yes (open head) | subject agrees (heading) | Harvest |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 5.31 | SimultaneousArithmeticRealization §4.17 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 5.32 | InterpolationAtRetainedPlaces §5.19 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Discounts |
| 5.32 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | subject agrees (heading) | Sensors and the pressure laws |
| 5.32 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 5.32 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes, body read | Roofs and the parameters of a station |
| 5.32 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | subject agrees (heading) | Widths and live slots |
| 5.32 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | subject agrees (heading) | Matrices at a station |
| 5.32 | RestrictionSpacesOfStationsPartII §3.13 | yes (open head) | subject agrees (heading) | The mask page and the price page |
| 5.32 | RestrictionSpacesOfStationsPartIII §1.2 | yes (open head) | yes, body read | Integrality at a prime, coherence and the local differents |
| 5.32 | RestrictionSpacesOfStationsPartIII §1.6 | yes (open head) | subject agrees (heading) | Flights, tolls and gap bills |
| 5.32 | RestrictionSpacesOfStationsPartV §1.5 | yes (open head) | subject agrees (heading) | Pulses, heights and plays |
| 5.32 | RestrictionSpacesOfStationsPartV §2.8 | yes (open head) | subject agrees (heading) | Winds: gusts, ballasts, strokes, jibs and nibs |
| 5.32 | RestrictionSpacesOfStationsPartV §3.10 | yes (open head) | subject agrees (heading) | Rooms, ghosts and berths |
| 5.32 | RestrictionSpacesOfStationsPartV §3.11 | yes (open head) | subject agrees (heading) | Clearing exponents |
| 5.32 | RestrictionSpacesOfStationsPartV §3.12 | yes (open head) | subject agrees (heading) | Gaps of berths; the altitude; volumes of gusts and ballasts |
| 5.32 | RestrictionSpacesOfStationsPartV §3.13 | yes (open head) | subject agrees (heading) | Debt, drag and depth |
| 5.32 | RestrictionSpacesOfStationsPartV §3.14 | yes (open head) | subject agrees (heading) | Exchanging p against U on a berth |
| 5.33 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 5.33 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes, body read | Clearing prices |
| 5.33 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | subject agrees (heading) | Widths and live slots |
| 5.33 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | subject agrees (heading) | Matrices at a station |
| 5.33 | RestrictionSpacesOfStationsPartII §5.19 | yes (open head) | subject agrees (heading) | Plus slots and air |
| 5.33 | RestrictionSpacesOfStationsPartIII §2.9 | yes (open head) | subject agrees (heading) | Quotes, clients, carts and the raw sale |
| 5.34 | HyperfiniteLengthCategories §4.10 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Legality on internal types |
| 5.34 | HyperfiniteLengthCategories §4.11 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Closure rules of legality |
| 5.34 | HyperfiniteLengthCategories §4.9 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; Spaces, laws, plots, legal elements |
| 5.34 | HyperfiniteLengthCategoriesPartII §1.2 | yes (board design (accepted)) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 5.34 | HyperfiniteLengthCategoriesPartII §5.14 | yes (board design (accepted)) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 5.34 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 5.34 | SimultaneousArithmeticRealization §3.15 | no | not checkable | no text on main, at an open head or as a design; R01 |
| 5.36 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | subject agrees (heading) | Sensors and the pressure laws |
| 5.36 | SimultaneousArithmeticRealization §4.17 | no | not checkable | no text on main, at an open head or as a design; R01 |

Source independence: 20 passages compared with 3 sources (15 sampled sections against 24 files of OAI26lib; OAI26TSF Section 15.1.1, Theorem 8.19 and the paragraph on cancelling the discriminant; OAI26BSD Definition 3.42 and Proposition 3.43). Nothing is shared beyond object names and phrases of at most five words that the mathematics forces. Largest share: OAI26lib, 35 of 46 locators. Contents compared with OAI26lib: Layers 3–5 have the scope of its folders Menu, Supply and Offers, an order the needs lines force (4.20 needs 3.16 and 3.17; 5.28 needs 2.15 and 3.19; 2.13 needs 1.1–1.4). Sections merge files of its Ambient and Arrow parts and split Advert and Ticket (5.29, 5.36). No finding.

Research link: the four supplies 4.27 are the formal library's form of Theorem 8.19 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*; Layers 1–5 lead to its Theorem 15.1, which the collection's assemblies use for zeros and rank of elliptic L-functions and finite Ш. Rests on the README (Summary, 4.27, 5.35), the filed text and OAI26TSF pp. 175, 399.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics, and importance and fit. Every headline (2.13, 3.19, 4.27, 5.31, 5.36) and central notion is a declaration of OAI26lib, openai/math lean/OAI/NumberTheory/EllipticRank at 25d68c0, which I read. Field: number theory. Sources by OpenAI; no match with the pull request's author.

## Not verifiable

- The 34 citations of SimultaneousArithmeticRealization (11 sections): the roadmap has no text on main, at an open head, or as a design in the board checkout. What 2.13 uses of it (Hospitality and Uniform take the square root of −1) agrees with OAI26lib AM/Premises.lean `premises`.
- 146 citations of sections whose bodies I did not read: only the heading and subject were compared with the use.

## Source issues

- none

## For the human reviewers

- `finite_setOf_commonPrice_lt` in `Suggested.lean` has the statement and binder names (K, σ, ι, κ, r; `{A : σ → Matrix ι κ K | commonPrice A < r}.Finite`) of `baskets` in OAI26lib EllipticRank/Ambient/Menu/Baskets.lean (openai/math, Apache-2.0 per the filed text). `commonPrice` is also that library's name.
- R01 re-raises a finding that the board settled as "not actionable in this package": placing SimultaneousArithmeticRealization in the merge order is the board's decision, not the author's.
