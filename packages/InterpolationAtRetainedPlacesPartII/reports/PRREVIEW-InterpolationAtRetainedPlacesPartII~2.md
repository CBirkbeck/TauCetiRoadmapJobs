# Review of InterpolationAtRetainedPlacesPartII (pull request #9347 at 28ed0ab)
**Verdict:** accepted

**Summary.** Accepted: this review raises no finding. The mathematics I checked holds: the 15 sampled sections agree with the formal library at their locators, the 11 manuscript locators of 5.35 hold, every Check and route inequality I recomputed is right, and `Suggested.lean` elaborates with its one headline, which no single tactic closes. The one finding of the previous review, on the supplier SimultaneousArithmeticRealization, is deferred to the board and still stands there. There are two small corrections (the description's count of suppliers without a pull request, and the consumer bullets) and one format note, none blocking; one licence question is left for the human reviewers.

## Earlier findings

- R01 — not repaired: deferred (D01)
- C01 (the description called every unlisted roadmap a consumer) — repaired: the description now reads "Five suppliers have no roadmap pull request, so the merge order below does not list them, and they must reach main before this roadmap". One of the five has since gained a pull request (C01 below).
- C02 (finite menus answer every flyer) — repaired: the summary block now reads "so finite menus answer every boxed flyer".
- C03 (where PrismAPI enters) — repaired: the Conventions now read "PrismAPI enters where tags are used (4.20, 4.21 and 4.23–4.27, 5.31–5.34)". I checked it against the library: `mark` and `Batch` (AM/Supply/Ensemble.lean) and `parcel` (AM/Supply/Vendor.lean) follow `variable [PrismAPI]`, and AM/Supply/Tempo.lean and AM/Supply/MuteSign.lean (4.22) carry no such argument.
- N01 (needs lines without ids for five suppliers) — unchanged; kept as N01 below.

## Deferred findings

- D01 — stands

## C01 — The description says five suppliers have no roadmap pull request; InterpolationAtRetainedPlaces now has one

The description says: "Five suppliers have no roadmap pull request, so the merge order below does not list them", and names InterpolationAtRetainedPlaces first among them. An open pull request now adds InterpolationAtRetainedPlaces, and its head has every section this README cites (§§1.1, 1.3, 2.6, 2.7, 2.9–2.11, 3.12–3.14, 5.19 and 6.20; I read the bodies of eleven of them against their use in Layer 4). A reader of the description would look for that roadmap on the board and not among the pull requests that merge first.

Text that would be right: "Four suppliers have no roadmap pull request: HyperfiniteLengthCategories with its Parts II and V, whose designs are accepted on the job board, and SimultaneousArithmeticRealization, which has neither an accepted design nor a place in the merge order. InterpolationAtRetainedPlaces is an open pull request and merges before this one."

## C02 — The consumer bullets name the stock theorem 5.36 for Parts III and IV, which do not cite it, and leave out three sections Part V cites

Under Downstream consumers (lines 819–821) the README says that InterpolationAtRetainedPlacesPartIII uses "the stock theorem 5.36" and that InterpolationAtRetainedPlacesPartIV uses "5.29 with 5.36". At their open heads neither roadmap cites §5.36: Part III mentions 5.36 only where it gives this roadmap's numbering, and its contract lists §§5.28–5.30 and 5.32–5.34; Part IV's contract lists §§1.1, 1.9, 2.11, 3.17, 5.28, 5.29 and 5.32–5.34. Conversely the bullet for InterpolationAtRetainedPlacesPartV omits §1.5(a) (inked productions), §2.13 (the Score in ★Privileges) and §3.17 (Print), which its head cites on needs lines.

No stated result depends on these bullets, but a reader who wants to know who rests on 5.36 is told the wrong roadmaps. Either drop 5.36 from the two bullets and add 1.5(a), 2.13 and 3.17 to the third, or say that the bullets record the family's plan and that each consumer's own contract is the list in force.

## N01 — The needs lines cite five suppliers without ids

Each needs line points to its layer's Dependencies paragraph for the ids of InterpolationAtRetainedPlaces, SimultaneousArithmeticRealization and the three HyperfiniteLengthCategories roadmaps. InterpolationAtRetainedPlaces now has a text the section check could read; writing its signed ids on the needs lines (for example `InterpolationAtRetainedPlaces §§2.6 and 2.10` in 4.20) would let the check see those edges.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2 sceneries, (c) and Checks (sample) | ℚ(i), Π = {2, 3}; ℚ(∛2); Π = ∅ | 2·2 = 4 places of weight 1/2, group sum 1; 3·#Π; 0. Library: `retain_card` = #primes·finrank, `group_mass` = 1 | holds; agrees with AM/Scenery.lean | none |
| 1.3 programs and productions (sample) | AM/Production.lean | keys covered by Option U ⊕ Table ⊕ J ⊕ Stub; depth 2·bar with 0 ≤ 2·bar ≤ B_I; labels Nat.Primes; `rich` from `broad` and Meets | agrees | none |
| 1.4 snapshots (sample) | AM/Snapshot.lean, AM/Match.lean | 8 components (k, kit, K0, n, bar, L, primes, q); `like` has 8 conjuncts, kits by ★HEq; `veto_match` needs e = e′ and ★HEq of stocks | agrees | none |
| 1.6 pads and raw registers (sample), Checks | one slot, one row, pad = 2; M the swap | pick_1∘poke_1 = id; poke_1∘pick_1 (x_0, x_1) = (0, x_1); M² = 1; `raw_vol` cancels pad ≠ 0 from pad·vol(Raw) = pad·width | holds; agrees with AR/Raw.lean, AR/Screen.lean | none |
| 2.10 and 2.11 scale comparisons | exponents 4 and 5; n = 10; x = 2 | 640/2^20 = 0.000610 ≥ 0.00057 > 512/2^20 = 0.000488; ⌊14.427⌋ = 14, 14·log 2 = 9.704; 2^14 = 16384 ≤ e^10 = 22026.5 < 32768; 3·log 2 = 2.079 > 2 | holds | none |
| 2.13 the premises (headline) | AM/Premises.lean `premises` | arguments: WAPI, goal, Hospitality, Uniform K0, z.K0 = ★K0, ★(∃ u, u² = −1); conclusion ∃ s, Premises s ∧ snapshot s = z; goal used at bell via `large_Ej` | agrees | none (supplier: D01) |
| 3.16 letters on lanes (sample), Check | ℚ, A = (1/2), (x; y) = (2; 1), d = 2 and d = 1 | d = 2: 2·1 − 2 = 0 = 2(1 − 1); d = 1: coeff(1/2) = 0, form = y = 1 ≠ 0. `read_place`, `place_injective` | holds; agrees with AM/Menu/Usher.lean, Floor.lean | none |
| 3.19(a) finite menus (headline, sample, in Lean) | ℚ, 1 × 1, r = 1; σ empty; σ infinite | b ∈ {±1, ±2}, a ∈ {0, ±1, ±2, ±1/2}: 7; σ empty: price = sInf ℝ = 0, proved in a probe; σ infinite excluded by `[Finite σ]` | holds; agrees with AM/Menu/Baskets.lean | none |
| 3.19(b) boxes and codes (sample) | ε = 1/2, x = ±0.4; ε = 1/4, b = 1 | ⌊−0.8⌋ = −1, ⌊0.8⌋ = 0; ⌊±4⌋ gives −4…4, nine values; `approx`: equal boxes give x ≤ y + ε | holds; agrees with AM/Menu/Placard.lean | none |
| 4.20 Check on par | D = Pad × L × Arch K, ρ = pad | n·pad·#L·deg/pad = n·#L·deg = n·rods | holds | none |
| 4.22 rooms, curtains, blurring (sample), Checks | ℚ, kit (1), A_j = (1), x_j = −1, y = 1; J empty; A = (2), x = 3 | surcharge = 0 + 0 + 1 = 1; form = 1 + #J; bound e^(8 + log(#J + 1)), e^8 = 2980.96; J empty: curtain = q + 2·surcharge + g + 10; act = 6 ∈ 2ℤ | holds; agrees with Tempo.lean, MuteSign.lean | none |
| 4.24 looms (sample), Check | g = 1; top ≥ 0 | 2 ≤ e^4 = 54.60; 1 + 2/e = 1.7358 > e^(1/e) = 1.4447; W ≥ top + g + 10 ≥ 11 | holds; (i)–(vii) agree with LiftCurtain.lean | none |
| 4.25 discounts at primes (sample) | D = 2, #L = 3 | D²·#L = 12 = C·D; h·#I·C·D·(−m·log p) + #I·h·m·log p·D²·#L = 0, leaving h·#I·C·D·(W + 2e^(−g)) − #I·r_j | holds; agrees with Cashier.lean `one_prime`, `remit` | none |
| 4.26 the guest ceiling (sample), Check | A = 0, d = 1, u = v = 0, coordinates in {−1, 0, 1} | 3^(#J·C) letters; entropy #J·C·log 3 = 1.0986·#J·C ≤ C·(2·#J + slush); slush ≥ 100·log 6 = 179.2, independent of #J | holds; agrees with Guest.lean | none |
| 4.27(iv) the four supplies (headline) | assembly of the route | price + Σ save·rent ≤ rods·due(y) + #primes·depth·gap; rods·entry + gap ≤ floor ≤ rods·boxOffice; depth ≥ 0 gives the stated height | holds | none |
| 5.29 adverts (sample), Check | x = y = 0, band (1, 2), t = 1, A = 0 | 1, 2, 1 ≤ master; μ = log 2 = 0.693; total = 0; earn = −0.693 | holds; agrees with Offers/Advert.lean | none |
| 5.30 units (sample), Checks | n = 10, t = 1/4; W of (d); X of (e) | ⌈2.5⌉ = 3, 0.3 − 0.25 = 0.05 ∈ [0, 0.1); W = n·w + 3·overhead + hlog(\|Pod\|ₕ + 1) + fader + 10; X = 6 + overhead + n·y + 2n·s.t ≥ 6 | holds; agrees with Balcony, Aisle, FrontDesk, Dues, HouseFull | none |
| 5.34 keys (sample) | Offers/Reservations.lean | rate(k) ≤ rate(mask k) + 1/fader; cost(mask k) ≤ fee(k) + 1/fader; three keys at (x, 0), (x + y − μ, fare(tab)), (earn, cashBound c) | agrees | none |
| 5.35 the manuscripts (sample) | 11 locators | OAI26TSF pp. 171, 175, 398, 399, 401, 412; OAI26BSD pp. 50–51, 51, 62, 63; each line of 5.35 holds at its locator | agrees | none |
| 5.36 the stock theorem (headline, sample) | caps of 4.20(iii); Offers/Ticket.lean `stock` | a = max(min(e, r/par), 0) ≤ max(r/par, 0); b = max(p/rent, h) ≥ p/rent; e − a ≲ 0 and b − h ≲ 0 under the hypotheses; only OffBook assumed | holds; agrees | none |
| 5.31 the stock (headline) | cases (i)–(iv) against 4.27(i)–(iv) and 5.30 | (iii): tax at D = 1, due at d = 0 gives y·ν + coeff·self; (iv): factor 1 and savings ≳ s.t·ν·rd/2 cancel the last term of fare | holds | none |
| Downstream consumers (C02) | heads of Parts III, IV and V | §5.36 cited by none of the three; Part V cites §§1.5(a), 2.13 and 3.17 beyond the bullet | bullets out of step | C02 |

- Filed text: 36 sections compared (§§1–35 and the theorem of §29, which 5.36 carries; board issue 41809); departures: none.
- Locators checked against the text: the 15 sampled sections against 23 files of OAI26lib at commit 25d68c0 (with AM/Premises.lean for the headline 2.13 and parts of AM/Supply/Steps.lean and Frost/Spin.lean for 4.21), all agreeing; the 11 manuscript locators of 5.35 and the References, all agreeing.
- Library declarations opened at the pin: Mathlib `NumberField.Embeddings.card` and `NumberField.Embeddings.finite_of_norm_le` (NumberTheory/NumberField/InfinitePlace/Embeddings.lean), `PadicComplex.charZero` and `PadicComplex.isAlgClosed` (NumberTheory/Padics/Complex.lean), `IsGalois.card_aut_eq_finrank` (FieldTheory/Galois/Basic.lean), `NumberField.house` (NumberTheory/NumberField/House.lean); Tau Ceti `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` and `TauCeti.finite_setOf_absMulHeight₁_le` (TauCeti/NumberTheory/Height/Absolute.lean).
- Cross-roadmap citations resolved: 233. 199 resolve to existing headings (open heads, main, accepted board designs), 88 of them with the body read at the use; 34 cite SimultaneousArithmeticRealization, which has no text (D01).
- Automatic checks: all passed at this head; I reran the whole set, the dependency check (0 problems) and the section check (0 findings).
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning (`sorry`, line 101). `#check @` of the six declarations matches the README (3.19(a), Universes). The one-tactic probe fails with `simp`, `rfl`, `infer_instance` and `exact Set.toFinite _`.
- Duplication: the five definitions have the bodies of RestrictionSpacesOfStations' `Suggested.lean` at its open head, under another namespace (Scope and ownership says why); no pinned declaration and no roadmap states the finite-menu theorem. With one input, 3.16(a), 4.23 and 4.26 are InterpolationAtRetainedPlaces §§3.14, 3.13(b) and 2.10(b)–(c), and the README says so.
- metadata.toml: topic math.NT, `core = true`, correct. No change outside the folder.

Downstream use: the premises 2.13 (used by Parts III and V), 9 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; the goal → ObstructionToMixingPartIII §6.21(d); Hospitality → SimultaneousArithmeticRealization §4.16(a), no text (D01); Uniform(K0) → SimultaneousArithmeticRealization §4.17(a), no text (D01); soundstage → 1.1(b); internal u with u² = −1 → HyperfiniteLengthCategories §2.4; internal scenery → 1.2, whose dial, stock, stage and theater are SimultaneousArithmeticRealization §§1.1, 2.7–2.9, no text (D01); Premises → 2.13 with 2.11, 2.12 and ObstructionToMixingPartIII §6.21(b); snapshot → 1.4.

Downstream use: the stock theorem 5.36 (the family's §29 theorem, on which 5.31 and 5.33 rest), 7 clauses: OffBook → 5.28 (Score: SimultaneousArithmeticRealization §4.17, D01); fitting advert → 5.29 with RestrictionSpacesOfStations §1.6 and RestrictionSpacesOfStationsPartII §1.2; ★Backed → 4.20(b) (Supply: SimultaneousArithmeticRealization §3.12, D01); moderate at Ceiling → HyperfiniteLengthCategoriesPartII §1.2; ≲ → HyperfiniteLengthCategoriesPartII §1.1; par and rent → 4.20(b); Stock → 5.29 with 3.18.

Downstream use: finite menus 3.19(a), 4 clauses: number field → Mathlib `NumberField`; matrices on finite index types → Mathlib `Matrix`; commonPrice → RestrictionSpacesOfStations §1.2, written out in `Suggested.lean`; finiteness → `finite_setOf_commonPrice_lt`, elaborated.

Overlap check: read InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartIV, InterpolationAtRetainedPlacesPartV and GlobalAndLocalRegisters (no roadmap on main is close); nothing shared. InterpolationAtRetainedPlaces owns marks, hues, loads, boxes, the entropy ceiling, Fits, chunks, paints, wheels, twists and Discount, which this roadmap cites and extends to several inputs in sections of its own (3.16(a), 4.23, 4.26); Parts III to V cite the sceneries, playhouses, flyers, adverts and keys under the ids defined here and own none of them.

```text
depcheck: 167 roadmaps, 944 edges, 0 problem(s)
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Supplier citations, one row per citation. The ids of the five suppliers that the needs lines name without ids are taken from the layer's Dependencies paragraph ("id from Dependencies"). The note gives the supplier's heading.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories §2.4 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Germs at bounded support; internal types |
| 1.1 | HyperfiniteLengthCategories §3.6 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Internal maps, predicates, finiteness, the index |
| 1.1 | HyperfiniteLengthCategories §3.7 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Hyper arithmetic and internal arrays |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.1 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Laws of orders of magnitude |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 1.1 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Residue sums and averages at a scale |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted board design) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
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
| 1.2 | SimultaneousArithmeticRealization §1.1 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.2 | SimultaneousArithmeticRealization §2.7 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.2 | SimultaneousArithmeticRealization §2.8 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.2 | SimultaneousArithmeticRealization §2.9 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.3 | GlobalAndLocalRegisters §1.2 | yes (open head) | subject agrees (heading) | Admitted reads, qualified tests, narrow codes |
| 1.3 | GlobalAndLocalRegisters §1.3 | yes (open head) | yes, body read | Price readers and frames |
| 1.3 | InterpolationAtRetainedPlaces §6.20 | yes (open head) | yes, body read | id from Dependencies; Rich palettes and broad scripts |
| 1.3 | SimultaneousArithmeticRealization §3.12 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.3 | SimultaneousArithmeticRealization §3.13 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.3 | SimultaneousArithmeticRealization §3.14 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.3 | SimultaneousArithmeticRealization §3.15 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.3 | SimultaneousFeasibilityOfPrices §1.6 | yes (open head) | subject agrees (heading) | Rolls, coupons and palettes |
| 1.4 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 1.4 | ObstructionToMixingPartIII §6.21 | yes (open head) | yes, body read | The veto |
| 1.5 | GlobalAndLocalRegisters §2.5 | yes (open head) | subject agrees (heading) | Inputs |
| 1.5 | HyperfiniteLengthCategories §2.4 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Germs at bounded support; internal types |
| 1.5 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 1.5 | HyperfiniteLengthCategoriesPartII §1.2 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Residue sums and averages at a scale |
| 1.5 | HyperfiniteLengthCategoriesPartV §1.1 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Tickets, worlds, readers, forms; the parameters |
| 1.5 | HyperfiniteLengthCategoriesPartV §1.2 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Observers, nearness, the specification, ready |
| 1.5 | PressureLawsAndTaggedPackets §1.5 | yes (open head) | subject agrees (heading) | Worlds: hits, quietness, tags and carrying |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (open head) | subject agrees (heading) | Slope sectors and their mass |
| 1.6 | GlobalAndLocalRegisters §3.7 | yes (open head) | subject agrees (heading) | Registers and arrows |
| 1.6 | GlobalAndLocalRegisters §3.8 | yes (open head) | subject agrees (heading) | The register signature |
| 1.6 | HyperfiniteLengthCategories §2.4 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Germs at bounded support; internal types |
| 1.6 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Residue sums and averages at a scale |
| 1.6 | SimultaneousArithmeticRealization §2.7 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.6 | SimultaneousArithmeticRealization §2.8 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.6 | SimultaneousArithmeticRealization §3.14 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.7 | GlobalAndLocalRegisters §3.9 | yes (open head) | subject agrees (heading) | Bundles, capacity, cost and entropy readers |
| 1.7 | HyperfiniteLengthCategories §2.4 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Germs at bounded support; internal types |
| 1.7 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | subject agrees (heading) | Consequences of the flow laws |
| 1.7 | SimultaneousArithmeticRealization §1.1 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.7 | SimultaneousArithmeticRealization §1.2 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.7 | SimultaneousArithmeticRealization §3.13 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.7 | SimultaneousArithmeticRealization §3.14 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.7 | SimultaneousArithmeticRealization §3.15 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.7 | SimultaneousFeasibilityOfPrices §1.3 | yes (open head) | subject agrees (heading) | Laws on tables |
| 1.8 | GlobalAndLocalRegisters §5.15 | yes (open head) | yes, body read | Yields, zooms, chutes and deliveries |
| 1.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted board design) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 1.8 | SimultaneousArithmeticRealization §2.7 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 1.9 | HyperfiniteLengthCategories §2.4 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Germs at bounded support; internal types |
| 1.9 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 1.9 | HyperfiniteLengthCategories §3.7 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Hyper arithmetic and internal arrays |
| 1.9 | RestrictionSpacesOfStationsPartII §1.4 | yes (open head) | subject agrees (heading) | Motors, chassis and sheets |
| 1.9 | RestrictionSpacesOfStationsPartIII §2.7 | yes (open head) | subject agrees (heading) | Grids and grid actions |
| 2.10 | HyperfiniteLengthCategories §2.4 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Germs at bounded support; internal types |
| 2.10 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 2.10 | HyperfiniteLengthCategories §3.7 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Hyper arithmetic and internal arrays |
| 2.10 | HyperfiniteLengthCategoriesPartII §1.1 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Laws of orders of magnitude |
| 2.10 | HyperfiniteLengthCategoriesPartII §1.2 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 2.10 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted board design) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 2.10 | HyperfiniteLengthCategoriesPartV §1.1 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Tickets, worlds, readers, forms; the parameters |
| 2.10 | ObstructionToMixingPartIII §6.20 | yes (open head) | yes, body read | Constants, the clock, large hyperreals, the environment |
| 2.10 | SimultaneousFeasibilityOfPrices §1.5 | yes (open head) | yes, body read | The tower of scales |
| 2.11 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 2.11 | HyperfiniteLengthCategories §3.7 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Hyper arithmetic and internal arrays |
| 2.11 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted board design) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 2.11 | ObstructionToMixingPartIII §6.20 | yes (open head) | yes, body read | Constants, the clock, large hyperreals, the environment |
| 2.11 | SimultaneousArithmeticRealization §1.1 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 2.11 | SimultaneousArithmeticRealization §2.7 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 2.12 | HyperfiniteLengthCategories §3.6 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Internal maps, predicates, finiteness, the index |
| 2.12 | HyperfiniteLengthCategoriesPartII §1.2 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 2.12 | HyperfiniteLengthCategoriesPartII §4.12 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Residue sums and averages at a scale |
| 2.12 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted board design) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 2.13 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 2.13 | ObstructionToMixingPartIII §6.20 | yes (open head) | yes, body read | Constants, the clock, large hyperreals, the environment |
| 2.13 | ObstructionToMixingPartIII §6.21 | yes (open head) | yes, body read | The veto |
| 2.13 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | subject agrees (heading) | The world rules |
| 2.13 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes (open head) | subject agrees (heading) | Kits, estates and the theorem |
| 2.13 | SimultaneousArithmeticRealization §1.1 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 2.13 | SimultaneousArithmeticRealization §2.7 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 2.13 | SimultaneousArithmeticRealization §3.15 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 2.13 | SimultaneousArithmeticRealization §4.16 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 2.13 | SimultaneousArithmeticRealization §4.17 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 2.14 | GlobalAndLocalRegisters §1.1 | yes (open head) | subject agrees (heading) | Levels of cardinality |
| 2.14 | GlobalAndLocalRegisters §1.2 | yes (open head) | subject agrees (heading) | Admitted reads, qualified tests, narrow codes |
| 2.14 | GlobalAndLocalRegisters §1.3 | yes (open head) | yes, body read | Price readers and frames |
| 2.14 | GlobalAndLocalRegisters §1.4 | yes (open head) | yes, body read | Existence of price readers |
| 2.14 | PressureLawsAndTaggedPackets §1.1 | yes (open head) | subject agrees (heading) | Scenes, frames and cells |
| 2.14 | PressureLawsAndTaggedPackets §1.4 | yes (open head) | subject agrees (heading) | Two-sided ghost sequences |
| 2.14 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | subject agrees (heading) | The world rules |
| 2.14 | SimultaneousArithmeticRealization §3.12 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 2.14 | SimultaneousArithmeticRealization §3.15 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 2.15 | GlobalAndLocalRegisters §5.15 | yes (open head) | yes, body read | Yields, zooms, chutes and deliveries |
| 2.15 | HyperfiniteLengthCategoriesPartII §1.2 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 2.15 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted board design) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 2.15 | HyperfiniteLengthCategoriesPartV §1.1 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Tickets, worlds, readers, forms; the parameters |
| 2.15 | HyperfiniteLengthCategoriesPartV §1.2 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Observers, nearness, the specification, ready |
| 2.15 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | subject agrees (heading) | The world rules |
| 3.16 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes, body read | Coordinates at a station |
| 3.17 | SimultaneousArithmeticRealization §3.12 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 3.18 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes, body read | Clearing prices |
| 3.18 | SimultaneousArithmeticRealization §3.12 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 3.19 | DiophantineApproximationAndTranscendence §0.3 | yes (main) | yes, body read | Finiteness and size estimates |
| 3.19 | HyperfiniteLengthCategories §2.5 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Transfer and the quotation |
| 3.19 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | subject agrees (heading) | The world rules |
| 3.19 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes, body read | Sizes of numbers and matrices |
| 3.19 | RestrictionSpacesOfStations §1.2 | yes (open head) | yes, body read | Clearing prices |
| 3.19 | RestrictionSpacesOfStations §1.20 | yes (open head) | subject agrees (heading) | The row-sum size of a matrix over a number field |
| 4.20 | InterpolationAtRetainedPlaces §1.1 | yes (open head) | yes, body read | id from Dependencies; Marks |
| 4.20 | InterpolationAtRetainedPlaces §1.3 | yes (open head) | yes, body read | id from Dependencies; Saturation of tags; the hue |
| 4.20 | InterpolationAtRetainedPlaces §2.6 | yes (open head) | yes, body read | id from Dependencies; Columns, sinks, envelopes and loads |
| 4.20 | InterpolationAtRetainedPlaces §2.10 | yes (open head) | yes, body read | id from Dependencies; Masked caps and the coat |
| 4.20 | PressureLawsAndTaggedPackets §1.9 | yes (open head) | subject agrees (heading) | Setups, desks and tags |
| 4.20 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes, body read | Grading |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 4.20 | SimultaneousArithmeticRealization §3.12 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 4.20 | SimultaneousArithmeticRealization §3.15 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 4.21 | InterpolationAtRetainedPlaces §1.3 | yes (open head) | yes, body read | id from Dependencies; Saturation of tags; the hue |
| 4.21 | InterpolationAtRetainedPlaces §3.12 | yes (open head) | yes, body read | id from Dependencies; Swatches and paints from packets |
| 4.21 | InterpolationAtRetainedPlaces §3.13 | yes (open head) | yes, body read | id from Dependencies; Wheels and the spin |
| 4.21 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes, body read | Grading |
| 4.21 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes, body read | Packet estimates |
| 4.21 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 4.21 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes, body read | Reveals, merges, holding and vanishing |
| 4.22 | RestrictionSpacesOfStations §1.1 | yes (open head) | yes, body read | Sizes of numbers and matrices |
| 4.22 | RestrictionSpacesOfStations §1.4 | yes (open head) | subject agrees (heading) | Kits |
| 4.22 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes, body read | Coordinates at a station |
| 4.23 | InterpolationAtRetainedPlaces §1.3 | yes (open head) | yes, body read | id from Dependencies; Saturation of tags; the hue |
| 4.23 | InterpolationAtRetainedPlaces §2.7 | yes (open head) | yes, body read | id from Dependencies; Boxes of integers |
| 4.23 | InterpolationAtRetainedPlaces §3.12 | yes (open head) | yes, body read | id from Dependencies; Swatches and paints from packets |
| 4.23 | InterpolationAtRetainedPlaces §3.13 | yes (open head) | yes, body read | id from Dependencies; Wheels and the spin |
| 4.23 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes, body read | Grading |
| 4.23 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes, body read | Packet estimates |
| 4.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 4.23 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes, body read | Reveals, merges, holding and vanishing |
| 4.24 | InterpolationAtRetainedPlaces §1.3 | yes (open head) | yes, body read | id from Dependencies; Saturation of tags; the hue |
| 4.24 | InterpolationAtRetainedPlaces §2.6 | yes (open head) | yes, body read | id from Dependencies; Columns, sinks, envelopes and loads |
| 4.24 | InterpolationAtRetainedPlaces §2.7 | yes (open head) | yes, body read | id from Dependencies; Boxes of integers |
| 4.24 | InterpolationAtRetainedPlaces §2.11 | yes (open head) | yes, body read | id from Dependencies; Granules and exact sequences |
| 4.24 | InterpolationAtRetainedPlaces §3.12 | yes (open head) | yes, body read | id from Dependencies; Swatches and paints from packets |
| 4.24 | InterpolationAtRetainedPlaces §3.13 | yes (open head) | yes, body read | id from Dependencies; Wheels and the spin |
| 4.24 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | subject agrees (heading) | Flows, contexts, dominance and rebates |
| 4.24 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes, body read | Grading |
| 4.24 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes, body read | Packet estimates |
| 4.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 4.24 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes, body read | Reveals, merges, holding and vanishing |
| 4.25 | InterpolationAtRetainedPlaces §2.6 | yes (open head) | yes, body read | id from Dependencies; Columns, sinks, envelopes and loads |
| 4.25 | InterpolationAtRetainedPlaces §2.11 | yes (open head) | yes, body read | id from Dependencies; Granules and exact sequences |
| 4.25 | InterpolationAtRetainedPlaces §3.13 | yes (open head) | yes, body read | id from Dependencies; Wheels and the spin |
| 4.25 | InterpolationAtRetainedPlaces §5.19 | yes (open head) | yes, body read | id from Dependencies; Discounts |
| 4.25 | PressureLawsAndTaggedPackets §1.7 | yes (open head) | subject agrees (heading) | Flows, contexts, dominance and rebates |
| 4.25 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes, body read | Grading |
| 4.25 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 4.26 | InterpolationAtRetainedPlaces §1.3 | yes (open head) | yes, body read | id from Dependencies; Saturation of tags; the hue |
| 4.26 | InterpolationAtRetainedPlaces §2.6 | yes (open head) | yes, body read | id from Dependencies; Columns, sinks, envelopes and loads |
| 4.26 | InterpolationAtRetainedPlaces §2.9 | yes (open head) | yes, body read | id from Dependencies; The entropy ceiling of tagged trimmed signals |
| 4.26 | InterpolationAtRetainedPlaces §2.10 | yes (open head) | yes, body read | id from Dependencies; Masked caps and the coat |
| 4.26 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes, body read | Grading |
| 4.26 | PressureLawsAndTaggedPackets §2.6 | yes (open head) | yes, body read | Harvest |
| 4.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 4.26 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes (open head) | yes, body read | Reveals, merges, holding and vanishing |
| 4.27 | InterpolationAtRetainedPlaces §3.12 | yes (open head) | yes, body read | id from Dependencies; Swatches and paints from packets |
| 4.27 | InterpolationAtRetainedPlaces §3.13 | yes (open head) | yes, body read | id from Dependencies; Wheels and the spin |
| 4.27 | InterpolationAtRetainedPlaces §5.19 | yes (open head) | yes, body read | id from Dependencies; Discounts |
| 4.27 | PressureLawsAndTaggedPackets §2.3 | yes (open head) | yes, body read | Grading |
| 4.27 | PressureLawsAndTaggedPackets §2.6 | yes (open head) | yes, body read | Harvest |
| 4.27 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes, body read | Packet estimates |
| 4.27 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 5.28 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted board design) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 5.28 | PressureLawsAndTaggedPackets §2.1 | yes (open head) | subject agrees (heading) | The world rules |
| 5.28 | SimultaneousArithmeticRealization §4.17 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 5.29 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted board design) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 5.29 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes, body read | Stamps, slots and cells |
| 5.29 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | subject agrees (heading) | Matrices at a station |
| 5.30 | HyperfiniteLengthCategoriesPartII §1.2 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 5.30 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted board design) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 5.30 | InterpolationAtRetainedPlaces §2.9 | yes (open head) | yes, body read | id from Dependencies; The entropy ceiling of tagged trimmed signals |
| 5.30 | InterpolationAtRetainedPlaces §3.12 | yes (open head) | yes, body read | id from Dependencies; Swatches and paints from packets |
| 5.30 | InterpolationAtRetainedPlaces §3.13 | yes (open head) | yes, body read | id from Dependencies; Wheels and the spin |
| 5.30 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes, body read | Packet estimates |
| 5.30 | RestrictionSpacesOfStations §1.5 | yes (open head) | subject agrees (heading) | Station fields and internal primes |
| 5.30 | RestrictionSpacesOfStations §1.6 | yes (open head) | yes, body read | Stamps, slots and cells |
| 5.30 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | subject agrees (heading) | Widths and live slots |
| 5.30 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | subject agrees (heading) | Matrices at a station |
| 5.30 | RestrictionSpacesOfStationsPartII §1.3 | yes (open head) | yes, body read | Coordinates at a station |
| 5.31 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | subject agrees (heading) | Sensors and the pressure laws |
| 5.31 | PressureLawsAndTaggedPackets §2.6 | yes (open head) | yes, body read | Harvest |
| 5.31 | PressureLawsAndTaggedPackets §2.12 | yes (open head) | yes, body read | Packet estimates |
| 5.31 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 5.31 | SimultaneousArithmeticRealization §4.17 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 5.32 | InterpolationAtRetainedPlaces §5.19 | yes (open head) | yes, body read | id from Dependencies; Discounts |
| 5.32 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | subject agrees (heading) | Sensors and the pressure laws |
| 5.32 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 5.32 | RestrictionSpacesOfStations §1.7 | yes (open head) | yes, body read | Roofs and the parameters of a station |
| 5.32 | RestrictionSpacesOfStationsPartII §1.1 | yes (open head) | subject agrees (heading) | Widths and live slots |
| 5.32 | RestrictionSpacesOfStationsPartII §1.2 | yes (open head) | subject agrees (heading) | Matrices at a station |
| 5.32 | RestrictionSpacesOfStationsPartII §3.13 | yes (open head) | subject agrees (heading) | The mask page and the price page |
| 5.32 | RestrictionSpacesOfStationsPartIII §1.2 | yes (open head) | subject agrees (heading) | Integrality at a prime, coherence and the local differents |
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
| 5.34 | HyperfiniteLengthCategories §4.9 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Spaces, laws, plots, legal elements |
| 5.34 | HyperfiniteLengthCategories §4.10 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Legality on internal types |
| 5.34 | HyperfiniteLengthCategories §4.11 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; Closure rules of legality |
| 5.34 | HyperfiniteLengthCategoriesPartII §1.2 | yes (accepted board design) | subject agrees (heading) | id from Dependencies; The horizon and the scales |
| 5.34 | HyperfiniteLengthCategoriesPartII §5.14 | yes (accepted board design) | yes, body read | id from Dependencies; The collection's sequences of scales; internal permutations |
| 5.34 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes (open head) | subject agrees (heading) | Witt prisms |
| 5.34 | SimultaneousArithmeticRealization §3.15 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |
| 5.36 | PressureLawsAndTaggedPackets §2.5 | yes (open head) | subject agrees (heading) | Sensors and the pressure laws |
| 5.36 | SimultaneousArithmeticRealization §4.17 | no | not checkable | id from Dependencies; no text on main, at an open head or as an accepted design; deferred (D01) |

Source independence: 29 passages compared with 3 sources (the 15 sampled sections against 23 files of OAI26lib, and five of its docstrings against the wording of 1.6, 4.21, 4.26, 5.34 and 5.36; OAI26TSF Sections 15.1.1 and 15.1.4, Theorem 8.19 and the paragraph on cancelling the discriminant; OAI26BSD Definitions 3.29, 3.30 and 3.42, Section 3.5.1 and Proposition 3.43). Nothing is shared beyond declaration names, quoted section titles and formulas the mathematics forces. Largest share: OAI26lib, 35 of 46 locators. Contents compared with OAI26lib: Layers 3–5 have the scope of its folders Menu, Supply and Offers, in an order the needs lines force (4.20 needs 3.16 and 3.17; 5.28 needs 2.15 and 3.19); Layers 1 and 2 merge files of its Ambient, Arrow and Dense parts, 3.19 takes in Choreography, and 5.29 and 5.36 split Advert and Ticket. No finding.

Research link: the four supplies 4.27 are the formal library's form of Theorem 8.19 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*; Layers 1–5 lead to its Theorem 15.1, which the collection's assemblies use for the zeros and rank of elliptic L-functions and for finite Ш. Rests on the README (Summary, 4.27, 5.35), the filed text and OAI26TSF pp. 175 and 399.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics, and importance and fit. Every headline (2.13, 3.19, 4.27, 5.31, 5.36) and central notion is a declaration of OAI26lib, openai/math lean/OAI/NumberTheory/EllipticRank at 25d68c0, which I read. Field: number theory. Sources by OpenAI; no match with the pull request's author.

## Not verifiable

- The 34 citations of SimultaneousArithmeticRealization (11 sections): the roadmap has no text on main, at an open head or as an accepted design (D01). What 2.13 uses of it (Hospitality and Uniform take the square root of −1) agrees with OAI26lib AM/Premises.lean `premises`.
- 111 citations of sections whose bodies I did not read: only the heading and subject were compared with the use.
- The T2 routes outside the sample (1.1, 1.8, 2.12, 2.15, 5.28, 5.32, 5.33): I recomputed the comparisons of scale sequences they display but did not open their library files.

## Source issues

- none

## For the human reviewers

- `finite_setOf_commonPrice_lt` in `Suggested.lean` has the statement and binder names (K, σ, ι, κ, r; `{A : σ → Matrix ι κ K | commonPrice A < r}.Finite`) of `baskets` in OAI26lib EllipticRank/Ambient/Menu/Baskets.lean (openai/math, Apache-2.0 per the filed text). `commonPrice` is also that library's name.
- The deferred finding D01 stands: SimultaneousArithmeticRealization, cited 34 times, has no accepted design, no place in the merge order and no pull request. Whether this pull request waits for it is the board's decision.
