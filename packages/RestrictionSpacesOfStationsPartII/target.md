Verdict: part-ii
Name: RestrictionSpacesOfStationsPartII
Base: RestrictionSpacesOfStations
Owner: none

# Restriction spaces of stations, Part II: widths, matrices and sections at a station; crops, lattice modes and notches; printings and plates; the nine pages with the price page; tails and the gauge law; plus slots, air, drips, mounts and wraps

Filed as board issue #41561. The design reads the whole filed text in
`packages/RestrictionSpacesOfStationsPartII/filed.md`. This brief records the verdict and binds the
design to the conventions C1–C10 and the general statements G1–G2 below. The report
(`reports/TARGET-RestrictionSpacesOfStationsPartII.md`) records the searches and the checks of the
filed mathematics.

## Scope

The target is Part II of a six-part family. Part I's triage is submitted on the board (pull request
#42906, verdict `design`); Parts III–VI are their own targets.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | RestrictionSpacesOfStations | target #41560, triage submitted (board PR #42906, `design`) |
| II | this roadmap | target #41561 |
| III | RestrictionSpacesOfStationsPartIII | target #41562, available |
| IV | RestrictionSpacesOfStationsPartIV | target #41563, available |
| V | RestrictionSpacesOfStationsPartV | target #41564, available |
| VI | RestrictionSpacesOfStationsPartVI | target #41565, available (the family's headline, Part VI §§4, 31) |

**Why `part-ii`.** The target continues Part I in the same direction. Part I builds station
parameters, rolls and free bars, radial views and gauges. This part builds on them the station
plates (sections, slots, the printing of twenty-seven operations) and the nine pages of laws that
the family's headline (Part VI) proves on a fair boat. By the board's convention for later parts of
a family, Part I is the Base (as for the HyperfiniteLengthCategories, PressureLawsAndTaggedPackets
and SimultaneousArithmeticRealization parts).

**No merge, not a duplicate.** I compared the target by mathematical object and by library file with
every open target and design on the board, with main, with the open roadmap pull requests and with
the pinned Mathlib and Tau Ceti (report, "Searches"). Nobody else states these objects.

- Parts III–VI, InterpolationAtRetainedPlaces I–V, RestrictionToSynchronizedIntervals I–VIII and
  InternalWeakCurvesPartII *cite* this part by its filed ids (Consumers). Some of them *prove*
  pages for their own plates: IARP proves SectionPage, ColdPage and PlusPage for its runs, RSI VII
  proves the nine pages for rebased plates, and RSS VI proves the pages on a fair boat. These are
  instances of this part's classes, not second owners.
- RestrictionSpacesOfStationsPartIV names `Rectangle/{Mode, TensorLift, Gauges}.lean` as this
  part's files. RSI I only *locates* `Rebase/Raw.lean` (onDouble), which §19(b) states here.
- Words used elsewhere for other objects: the *motor* of GlobalAndLocalRegistersPartII §4(c) (a
  market with a layout) and of SimultaneousArithmeticRealizationPartII §11; the *stations* of
  PressureLawsAndTaggedPacketsPartV and PartX; *gauge(d)* in PL-X. The word search found only
  homonyms on main and in the open pull requests ("universal order" in DegreeTheory, "tensor
  lifts" in FusionArithmeticAndLifting, "bar" resolutions).

**What this part owns.** It has the five filed layers, in the filed order. Each layer is named by its
mathematics:

- **Layer 1, widths, matrices and sections at a station (filed §§1–6).**
  - The scales basic, bigger, d, floorWide, slotCap, loft and ledge; live and dyadic slots, widths and wide widths (§1).
  - Branch and local matrix families and the normalised sizes ht, price, htB and priceB; the tests OkB, OkLocal, Cheap, CheapB, Pass and IntegralAt; fares and steps (§2).
  - Coordinates in a kit and the surcharge (§3).
  - Motors, chassis, liners and sheets; the cold, double-bar and hot sections (§4).
  - Crops of free bars (§5).
  - Lattice modes with their twists, the slot order, and notches (§6).
- **Layer 2, the printing (filed §7).** Printings and plates, and the derived operations.
- **Layer 3, the pages (filed §§8–16).** The section, cold, flight, hot, tray, edge, mask, digit
  and lens pages (98 clauses), the price page, and trials and factories.
- **Layer 4, tails and the gauge law (filed §§17–18).** Tails; tensor lifts, tensor units and
  universal orders; the gauge law `Gauges`.
- **Layer 5, plus slots, air and mounts (filed §§19–20).** Plus slots, PlusPage, onDouble and
  onMiddle, air and AirPage; drips, mounts and wraps.

**Boundaries.** These are imported by name and section, never restated (C3, C5):

- **RestrictionSpacesOfStations (Part I).** The filed Owned line, at Part I's filed ids:
  - §§1–3: house (Part I's design renames it, its C6), rowHt, rowPrice, commonPrice, clearing;
  - §§4–7: kits, station fields with mat, OK, Full, home, ht, price and total, internal primes,
    slots and their order, station parameters;
  - §§8–10: rolls, Im_t, ρ_t, free bars;
  - §§6(c), 11: cells and radial views;
  - §§17–18: reduction data, gauges and reductions.
- **HyperfiniteLengthCategories I–III** (HLC I–III) at their filed ids, as listed in the filed
  Owned line.
- **PressureLawsAndTaggedPacketsPartIII** (PL III): Notation (Frobenius at v, Frob_v, diffLog) and
  §6(a). Its §§7–8 (PrismAPI) appear only in the Scope.
- **Mathlib**: matrices, ideals and their powers, units, subrings and `Subring.closure`, ℂ_[p].

These are not in this part, as filed:

- The family's headline and its instance argument PrismAPI (Part VI §§4, 31; PL III §§7–8);
- the fair boats, hoisted plates and the fairness hypothesis (Part VI §§1–3);
- the consequences of the pages and the contracts of rebasing (Part III; its library files are
  named in the filed Sources and nothing in §§1–20 uses them);
- the library files located for the Scope only, `EllipticRank/Ambient/Basin/{Boat, Fair, Hoist,
  Regatta}.lean` and `RankCircuits/Rectangle/Install/Bind.lean`.

### Conventions (binding on the design)

- **C1, section ids.** Eighteen other board targets cite this part by the filed numbers §1–§20,
  the filed clause letters, and the numbered page clauses, for example §8(2), §9(2), §11(10),
  §11(22)–(23), §16(a), §18(c), §19(a), §20(b) (Consumers). The design keeps all of them.
  - *Recommended:* the minor id is the filed number. Layer 1 gives 1.1–1.6, Layer 2 gives 2.7,
    Layer 3 gives 3.8–3.16, Layer 4 gives 4.17–4.18 and Layer 5 gives 5.19–5.20. Page clauses keep
    their numbers (1)–(23), and clauses keep their letters.
  - *If a check refuses ids that are not contiguous:* use 1.1–1.6, 2.1, 3.1–3.9, 4.1–4.2 and
    5.1–5.2. The Conventions then carry one table from every filed `§k(x)` to its place.
  - This is the arrangement of Part I's triage (its C1) and of HLC III (its C1).
- **C2, citations of the sources.**
  - The manuscripts are cited by printed number and printed page, never by the lines of
    `build/main.tex` that the filing gives. Printed pages equal page positions in both PDFs
    (checked against the running heads). The locators are in `sources.toml`:
    - OAI26TSF (M2): §16.1, p. 436; Definitions 16.1–16.2, p. 437; 16.1.3 and Definition 16.3,
      p. 438; Definitions 16.4–16.6 and Example 16.7, p. 439; 16.1.5, Definition 16.8 and 16.1.6,
      p. 440; Definition 16.9 and Theorem 16.10, p. 441 (proof in §16.2, pp. 443–446).
    - OAI26BSD (M1): §3.4.1, p. 50; Definition 3.30, p. 51; Definitions 3.31–3.33, p. 52;
      Theorem 3.34 and its proof, p. 53; Definition 3.35, p. 54; §3.4.4, pp. 58–59;
      Definition 3.81, p. 104; Definition 4.13, p. 122; Theorem 4.14, p. 123.
  - The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by
    line. Every filed Source range encloses these declarations (report):

    | § | Files: declarations |
    | --- | --- |
    | 1 | `Rectangle/Guards.lean`: `basic`, `bigger`, `d`, `floorWide`, `slotCap`, `Live`, `Width`, `Wide`, `Dyad`, the `gaps_*` lemmas, `Live.mono`, `Live.mod`, `Live.mu`, `Live.lt`, `width_zero`; `Rebase/Raw.lean`: `loft`, `ledge`; `Rebase/Budget.lean`: `ledge_gaps`, `loft_gaps`, `d_roomy`, `d_small` |
    | 2 | `Rectangle/Manifest.lean`: `diff`, `IntegralAt`, `asHigh`, `branch`, `localMat`, `vert`, `atPrime`, `scalar`, `powMat`, `fare`, `ht`, `price`, `htB`, `priceB`, `OK`, `OkB`, `Full`, `OkLocal`, `Cheap`, `CheapB`, `Pass` and their laws; `Rectangle/Tariff.lean` (with `natMat`, `logSize`); `Rebase/Budget.lean`: `OkB.mul`, `htB_mul`; `Rectangle/Fare.lean`: `step`, `fare_step`, `step_approx` |
    | 3 | `Rectangle/Lanes.lean`: `coeff`, `act`, `coord`, `Params.coords`; `Rectangle/Handling.lean`: `surcharge`, `size_fwd`, `size_bwd`, `size_act`, `overhead`, `overhead_mod` |
    | 4 | `Rectangle/Boot.lean`: `Motor`, `Chassis`, `height`, `red₂`; `Rectangle/Sheets.lean`: `Liner`, `Sheets`, `V`, `X`, `V₂`, `film`, `Vy`, `slice`; `Rectangle/Track.lean`; `Rectangle/Film.lean`: `B_pos`, `Chassis.free_red₂`, `free_V₂_dim`, `free_Vy_dim`, `slice_surj` |
    | 5 | `Rectangle/Crop.lean`: `crop`, `cropProj`, `Free.crop`, `carries_rollIm`, the map `crop` and its laws, `Injective.quo_prefix`, `Injective.crop`, `Surjective.crop` |
    | 6 | `Rectangle/Mode.lean`: the structure `Gauge` (the lattice mode, C6), `Mode`, `twist`, `canon`, `sep`, `ratio`, `IsSep`, `IsRatio`, `load`, `Valid` and their laws; `Rectangle/HotPage.lean`: `flag`; `Rectangle/SlotOrder.lean` (the partial-order instance); `Rectangle/Notch.lean`: `notch` and its laws |
    | 7 | `Rectangle/Plates.lean`: `Params.Passports`, `Printing`, `Plates`, `Flies`; `Rectangle/Symbols.lean`: `vertical`, `FliesB`, `FliesV`, `Sub`, `ver`, `brY`, `verY`, `changeY`, `loOn`, `hiOn`, `Pairing`; `Rectangle/HotPage.lean`: `powY`, `mask` |
    | 8–16 | `SectionPage`, `ColdPage`, `Coherent`/`sepBill`/`ratioBill`/`FlightPage`, `HotPage`, `Seat`/`unwind`/`Mounts`/`TrayPage`/`edge`/`EdgePage`, `MM`/`emit`/`escape`/`MaskPage`/`booking`/`bookingNum`/`booked`/`PricePage` (with `OkB.booked`, `booking_ht`, `logSize_nn` of `Rebase/Budget.lean`), `DigitPage`, `LensPage`, `Pages`/`Trial`/`Factory` and the factory facts, each in the file of that name under `Rectangle/` |
    | 17 | `Rectangle/Tail.lean`: `tailY`, `tailY_full`, `tailY_anti`, `fly_tailY` |
    | 18 | `Rectangle/TensorLift.lean`: `TensorLift`, `.one`, `.mul`, `.prod`; `Rectangle/Gauges.lean`: `UniversalOrder`, `TensorUnit`, `intSquare`, `fromInt`, `HasOrder`, `spin`, `Gauges` |
    | 19 | `Rebase/Raw.lean`: `Extra`, `PlusPage`, `onDouble`, `onMiddle`, `Air`, `AirPage` |
    | 20 | `Rebase/Mount.lean`: `drip`, `drip_mono`, `moves`, `lift`, `of_lift`, `drip_le`, `Wrap`, `ker_slice`, `free_drip`, `wrap_crop` |

  - The manuscripts and the library are machine-written and unrefereed. They are comparisons and
    locators, never route inputs. Every filed comparison with M1 and M2 was checked against the
    text and agrees (report).
- **C3, citations of the suppliers.**
  - *Part I* and *HLC I–III* are cited at their filed ids, which their triages keep (Part I C1,
    HLC III C1, HLC II G1). The design rechecks each id at the supplier's README when it writes.
  - *PL III*: its Notation objects (Frobenius at v, Frob_v, diffLog) are definitions of PL III's
    §6 target (its triage T6, recommended id 3.6), and §6(a) is the existence of a Frobenius for
    Galois K. Cite them where PL III's README puts them.
  - *§3's Needs* cite Part I §§1(a), 4(a) and 7(d) only. LinearFormsInLogarithms §3.2 and the
    addition that Part I files there (Part I's C5, A1–A2, or its fallback into Part I §§1 and 4)
    are named in §3's Classification, which is a comparison. Then no Needs line depends on an
    addition that has not been applied.
- **C4, direction of supply.**
  - No Needs line cites Parts III–VI or any consumer.
  - The filed mentions of Part VI §§1–4, 31, Part III and PrismAPI (PL III §§7–8) stay prose in
    the Scope.
  - These are comparisons, never inputs: M1, M2, LinearFormsInLogarithms §3.2, and the
    classical p-group reading of §5 (Part I's A3).
- **C5, objects of Part I are cited, not redefined.** The filed §§1–2 restate some Part I objects,
    which the library defines here only as abbreviations. The README cites them:
  - mat, with its ring operations: Part I §§5(a), 7(d), where mat = mat(L, L);
  - OK (integral matrices) and Full (injective matrices): Part I §5(a), as in the library, where
    `Params.OK` and `Params.Full` unfold to `NF.OK` and `NF.Full`;
  - home: Part I §5(a);
  - in §1(c), "a, 1/a, t moderate at u" is Mod_u(s) of Part I §6(a);
  - muOn(l, r) is μ_s(l, r) of Part I §6(c) on a cell;
  - the order s ≤ s′ is Part I §6(a)'s. §6(c) adds that it is a partial order, which is this
    part's clause.

  This part owns:
  - the pointwise operations on branch and local families;
  - vert, atPrime and vertical;
  - the normalised sizes and the tests of §2(b);
  - everything from §3 on.
- **C6, names.** The filing uses one name for two objects in several places. The README separates
  them and says once which is which. Consumers cite clause ids, not variable names, so renaming is
  safe.
  - *res*: the residue at G (HLC II §6) and the cold restriction res(s, t) : X(s) → X(t) (§7). Give
    the restriction another name, in line with resY and res₂ (for example resX).
  - *slice*: slice(P, l, r) of a radial view (Part I §11(b)) and the projection
    slice(x, p) : film(x, p) → Vy(x, p) (§4(b)), which is the crop projection of §5(a). Give the
    projection another name.
  - *ht, price*: Part I §5(a)'s internal ht(A) = ★rowHt(A) and price(A) = ★rowPrice(A), against
    this part's normalised ht and price, which are divided by n. Keep ht, price, htB and priceB
    for the normalised sizes, since the consumers use these names. Write Part I's as ★rowHt and
    ★rowPrice wherever both occur.
  - *B*: B = res(bar), and the second matrix of a pair, as in §§2(c), 9(4)–(5), 15(12) and 18(c).
    Write matrix pairs as A, A′, as §4(a) does.
  - *m and n*: the order m(n) = ⌈n·t⌉ of a slot, modes m, n, o, masses m, natural numbers m, and
    the parameter n of Part I §7(c). Write the order as ord(s), as Part III's filing does. Write
    modes as m, m′, m″ wherever the parameter n occurs in the same section.
  - *q*: the distinguished prime z.q and the spare exponent q of Seat q (§12). Rename the exponent.
  - *u*: the scale u, and slots named u in §§11(3) and 15(11). Rename those slots.
  - *D*: leakage. Write leak(U, V), as Part I does.
  - *gauge*: Part I §17's gauge; the gauge law `Gauges` of §18(c); and the library's lattice-mode
    structure `Gauge` (`Rectangle/Mode.lean`), which is the lattice mode of §6, not a gauge.
  - *cut*: the digit cut cut(p, x, b) of §7 is not a cut of Part III (synchronised cuts).
  - *motor, station*: as in Part I's C6 (homonyms in GLR II, SAR II and PL-V/PL-X).
- **C7, one in-roadmap forward citation.** §4(c) uses §5(b) to show that Vy(x, p) is free of bar B.
  §5 uses nothing of §4: it is stated for every length category with rolls. So there is no cycle.
  Consumers cite §4(c) for exactly this clause (RSI V, RSI VII, RSS III, RSS VI), so it stays in
  §4(c). The design either keeps the filed order, with §4's Needs naming §5, or, if a check
  refuses a citation of a later section, places the crops before the motors. In the second case
  the C1 table records that filed §5 and §4 swap places. No other section of §§1–20 cites a later
  one (report).
- **C8, statuses.**
  - Keep the filed statuses. Structures, classes and predicates are definitions. These clauses are
    T1: §1(b)–(c), §2(c)–(d), §3(b)–(c), §4(a) (track 0 and −), §4(c), §5(a)–(c), §6(b)–(c), the
    facts on booked in §13, §16(b), §17(a)–(c), §18(a) and §20(a)–(b).
  - The routes are complete from Mathlib, the cited sections and earlier sections. The
    inequalities among scales that the Lean closes silently are written out, as the filing does.
    Triage checked each T1 route (report, "Checks").
- **C9, the acceptance test.**
  - Statable at the pins from Mathlib alone:
    - §18(a): tensor lifts, tensor units (embeddings K →+* ℂ_[p], Mathlib `PadicComplex`) and
      universal orders, with their laws;
    - G1.
  - Everything else needs the internal types, scales and length categories of HLC I–III and the
    objects of Part I. `Suggested.lean` imports those roadmaps' `Suggested` modules if they are on
    main when the design writes. Otherwise the sections are recorded as not statable, as Part I's
    triage (its C9) does.
  - No sorried data and no `set_option`. The library's `Plates.lean` sets
    `synthInstance.maxSize`, which must not be copied.
- **C10, the size of the README.** Twenty sections, twenty-seven operations and 98 page clauses.
  - State each page as one class with its numbered clauses, as filed.
  - State the comparisons with M1 and M2 once per section, and the Classification lines as filed.
  - The design may add one Check to §18(a): UniversalOrder(A, B, label, k, h) holds iff it holds in
    the universal case, where R is the group ring ℤ[ℤ^(J)], ξ_j are the generators and I is the
    augmentation ideal. The proof is the ring map from the group ring sending the generators to
    the ξ_j: it carries the augmentation ideal into I, so its h-th power into I^h. Not a target.

## Final targets

Each filed section is a final target at the filed generality, with its filed status. The locator
`filed §k(x)` is the section and clause of the filed text. Lean locators are the files and
declarations of C2 at commit 25d68c0. The statements are the filed ones and are not repeated here.
Triage checked the mathematics of every T1 clause (report, "Checks").

| Target | Filed | Content | Status |
| --- | --- | --- | --- |
| T1 | §1(a)–(c) | the scales basic, bigger, d, floorWide, slotCap, loft, ledge; live, dyadic, width, wide; the strict orders and ≺ relations among the scales; live slots and their widths | definitions; (b), (c) T1 |
| T2 | §2(a)–(d) | branch and local families; vert, atPrime, vertical, scalar, powMat, natMat, fare, load, logSize; ht, price, htB, priceB; OkB, OkLocal, Cheap, CheapB, Pass, diff, IntegralAt, asHigh; their laws; step and fares | definitions; (c), (d) T1 |
| T3 | §3(a)–(c) | coeff, act, coord_L, coords; surcharge and the three size comparisons; overhead | definitions; (b), (c) T1 |
| T4 | §4(a)–(c) | motors, chassis, track, height, red₂, rate; liners, sheets, V(x), X(s), V₂(x, p), film, Vy(x, p), slice; B > 0 and the freeness of red₂, V₂ and Vy | definitions; (a)–(c) T1 |
| T5 | §5(a)–(c) | crops of objects and maps and their functoriality; crops of free bars are free; injectivity and surjectivity of crops | definitions; (a)–(c) T1 |
| T6 | §6(a)–(c) | lattice modes, twist, canon, sep, ratio, IsSep, flag, valid, and their laws; the slot order is partial; notch and its laws | definitions; (b), (c) T1 |
| T7 | §7 | printings (27 operations, 26 legal families besides permit), plates and the derived operations | definition |
| T8–T15 | §§8–15 | SectionPage (9 clauses), ColdPage (13), FlightPage (12, with Coherent, sepBill, ratioBill), HotPage (23), TrayPage (14, with Seat, unwind, Mounts) and EdgePage (1, with edge), MaskPage (1, with MM, emit, escape) and PricePage (2, with booking, booked), DigitPage (13), LensPage (12) | definitions; the booked facts of §13 T1 |
| T16 | §16(a)–(b) | Pages (nine classes, 98 clauses), trials, factories; the factory facts | definitions; (b) T1 |
| T17 | §17(a)–(c) | tails tailY(s, p, m, i) and their three laws under HotPage | definition; (a)–(c) T1 |
| T18 | §18(a)–(c) | tensor lifts and tensor units at p; UniversalOrder; intSquare, fromInt, HasOrder, spin; the gauge law Gauges (correct, sep_surj) | definitions; (a) T1 |
| T19 | §19(a)–(c) | plus slots (Extra), PlusPage; onDouble, onMiddle; air and AirPage | definitions |
| T20 | §20(a)–(b) | drip and Mounts with their element criterion; wraps of length B, the kernel identity and freeness of drips in a bar of length 2B; the crop projection is a wrap | definitions; (a), (b) T1 |

The design keeps every filed comparison with M1 and M2 (C2) and every filed Classification line:
- §3(b) is the comparison of coordinates with conjugates (Part I's A2);
- §5(b)–(c) is the p-group reading through Part I's A3;
- §20 is the collection's device for reading a bar of length B inside one of length 2B.

### General statements beside the filed ones (principle 3)

- **G1, tensor lifts form a subring.** For a number field K and a prime p, let T_p be the set of
  functions Gal(K/ℚ) → K that are the constant function a, or the function σ ↦ σ⁻¹(a), for some
  a ∈ K with |v(a)| ≤ 1 at every embedding v : K → ℂ_p.
  - f is a tensor lift at p iff f ∈ `Subring.closure` T_p. This is Mathlib `Subring.mem_closure`
    read against the filed definition.
  - Hence the tensor lifts at p form a subring of the ring of functions Gal(K/ℚ) → K. They contain
    0 and 1 and are closed under +, − and products, finite products included.
  - The filed §18(a) states only 1 and products, which is what the Lean uses
    (`TensorLift.one`, `.mul`, `.prod`). The filed clause stays.
  - Route (T1): `Subring.mem_closure`, `Subring.one_mem`, `Subring.mul_mem`, `Subring.prod_mem`,
    `Subring.add_mem`, `Subring.neg_mem`. Statable from Mathlib alone (C9).
- **G2, wraps inside bars of length at least 2B.** In a length category with rolls, let π : S → Z
  be a wrap of length B with 0 ≤ B, where S is a subobject of X. Let X be free of bar B′ with
  2B ≤ B′, and U ≤ X free of bar B′ and mass m. Then (S ∩ U) ⊓ ker π = ρ_B(S ∩ U), and drip(π, U)
  is free of bar B and mass m.
  - The filed §20(b) is the case B′ = 2B. It stays as filed.
  - Route (T1), the filed one with B′ in place of 2B:
    - For 0 ≤ t ≤ B, the roll kernel Ker_t(X) = Im_(B′−t)(X) lies in Im_B(X) ≤ S, since
      B′ − t ≥ B (Part I §§8(d), 9(a)).
    - So the depth of S ∩ U at t is that of U, which is t·m (Part I §9(a)).
    - The kernel identity follows as filed from U ⊓ Im_B = ρ_B(U) (Part I §9(a)).
    - Then dim ρ_t(π(S ∩ U)) = (B − t)·m on [0, B], and Part I §9(d) gives freeness.

No other filed statement is a special case of a more general one that the sources support:
- §§5, 17 and 20 are stated for every length category with rolls, or every plate;
- §2 is stated for every internal set of lanes;
- §18(c) asks the gauge law at every prime of the menu, where M1 §3.4.4 works at the dyadic
  places only;
- the filed §5(c) needs equal bars. An injection ℤ/p² → ℤ/p³ by multiplication by p does not stay
  injective modulo p, so the hypothesis cannot be dropped.

## Suppliers

These are on the board, not on main, and must precede this roadmap in the merge order. None of
them is in `merge-order/ORDER.txt` yet.

- **RestrictionSpacesOfStations** (Part I; triage on board PR #42906, verdict `design`):
  - §§1(a), 1–3 and 4(a);
  - §5(a): mat, OK, Full, home, ht, price, total;
  - §6: slots, Mod_g, the order, and cells with μ_s(l, r) in §6(c);
  - §7(c)–(d), §§8(b)–(e), 9(a), 9(d), 10(d), 10(f), 11 and 17–18 (17(a), 18(a)).
- **HyperfiniteLengthCategories** (HLC I; design #42849): §5 (transfer) and §§4–12.
- **HyperfiniteLengthCategoriesPartII** (design #42868): §1(a), §2(b)–(d), §4(b) (mid), §6(a)–(b),
  §7(d) and §12.
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §§2, 4, 6, 9 (9(a), 9(c), 9(d) hull),
  10(a), 12 (12(a) maps, ⟨f, g⟩, f × g, copair; 12(c)), 13, 14(a), 15 and 16.
- **PressureLawsAndTaggedPacketsPartIII** (design #42514): Notation (Frobenius at v, Frob_v,
  diffLog; triage T6) and §6(a). §§7–8 only in the Scope (C4).

None of these cites this part as a supplier, so there is no cycle. PL III's and HLC I–III's triages
list the RestrictionSpacesOfStations family among their consumers. Part I's triage (its C4) has no
Needs line into Parts II–VI.

On main: **LinearFormsInLogarithms** §3.2 ("Sizes"), as a comparison in §3 only (C3).

From Mathlib at the pin (each name checked):
- `Subring.closure`, `Subring.mem_closure`, `Subring.one_mem`, `Subring.mul_mem`,
  `Subring.prod_mem`;
- `PadicComplex` (ℂ_[p], a normed, algebraically closed field of characteristic 0);
- `Matrix.diagonal`, `Matrix.map`, `Int.castRingHom`, `Ideal` with powers, `Units`.

Tau Ceti supplies nothing here. Its `tensorUnit` hits are monoidal-category units.

**Merge order.** After HyperfiniteLengthCategories I–III, RestrictionSpacesOfStations and
PressureLawsAndTaggedPacketsPartIII; before RestrictionSpacesOfStationsPartIII–PartVI and every
consumer below.

## Consumers

These board targets cite this part by its filed ids. I read the ids in their issue texts (data).
Every id they cite exists in the filed text.

- **RestrictionSpacesOfStations Parts III–VI:**
  - Part III (#41562): §§1, 1(a), 1(c), 2, 2(b)–(d), 3(a), 4(a)–(c), 5, 5(a), 5(c), 6(b), 7, 8, 9,
    9(2), 10, 13, 16, 16(a), 18(c), 19(a)–(c); its Owned line lists every definition of §§1–19 by
    name.
  - Part IV (#41563): §§6(a), 8, 9, 16(a), 18(a), 18(c), 19, 19(a), 19(c).
  - Part V (#41564): §§1, 1(b), 2, 2(d), 6, 6(a)–(c), 7, 8, 9, 10, 16(a), 18, 18(a), 18(c), 19(a),
    19(c).
  - Part VI (#41565): §§1(c), 4(a)–(c), 7, 8, 8(2), 9, 10–11, 12, 13, 14, 15, 16(a), 17, 18(a),
    18(c), 19(a)–(c), 20(a). Its headline needs §§16(a), 18(c) and 19(c).
- **InterpolationAtRetainedPlaces.** Each part's Scope says that the roadmap proves SectionPage,
  ColdPage and PlusPage (§§8, 9, 19(a)) for its runs, and each part cites those three:
  - I (#41808): also §§1, 1(a), 1(c), 3, 3(a)–(b);
  - II (#41809): also §§1–2, 3, 3(a)–(b), 4, 13;
  - III (#41810): also §§1, 2, 3(a), 16(a), 18(c);
  - IV (#41811): also §§1(a), 2(b)–(d), 3(a)–(c), 4(b), 5, 7, 13;
  - V (#41812): also §§1(a), 2, 16, 18(c), 19(c).
- **RestrictionToSynchronizedIntervals:**
  - I (#42327): §§1, 4, 4(a)–(b), 7, 13, 16, 16(a), 19, 19(b);
  - II (#42328): §§1–2, 2(a), 4, 6–7, 13, 16, 16(a), 18, 18(c);
  - III (#42329): §§1, 2, 3, 8;
  - IV (#42330): §§1, 1(a)–(c), 2, 2(b)–(c), 3, 4, 7, 8, 9, 13, 16(a), 19, 19(a);
  - V (#42331): §§1, 1(a)–(c), 2, 4, 4(c), 7–12, 14, 16, 19, 19(c), 20, 20(a)–(b);
  - VI (#42332): §§1, 1(b)–(c), 2, 2(b)–(c), 4, 6, 6(b), 7–13, 15, 19, 20, 20(a);
  - VII (#42333): the nine classes of §16(a) proved anew for rebased plates; also §§1(b)–(c), 2,
    4(c), 10, 12, 19(b)–(c), 20, 20(b);
  - VIII (#42334): §§1, 8, 13.
- **InternalWeakCurvesPartII** (#42778): §§4(a), 4(c), 16(a).

Through these, the family's top statements consume it: TateShafarevichFiniteness,
RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open roadmap pull requests). None of them
cites this part directly.

## Sources

- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: `paper.pdf` in the authors' repository openai/math at commit 25d68c0. Apache-2.0,
    licence class author-page, certified in `sources.toml`. Same key and file as in Part I's
    manifest.
  - Locators: C2.
- **OAI26BSD** (M1). OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  Q*, same edition and repository, `paper.pdf`; author-page, certified. Same key as in Part I.
  Locators: C2.
- **OAI26lib.** The formal library `lean/OAI` of openai/math at commit 25d68c0. Apache-2.0,
  machine-written, not refereed; author-page, certified.
  - Keyed by `RankCircuits/Rectangle/Plates.lean`. I read the thirty other restated files at the
    same commit through the same service.
  - Every filed line range encloses its declarations (C2). The definitions I compared agree with
    the filed statements: Plates, TensorLift, Gauges, Manifest, HotPage (19)–(23), TrayPage (7),
    LensPage (3), (6), (7) and (10), and Mode (report).
- **Mathlib** at the pin, as listed under Suppliers.
- No book or paper beyond these. G1 and G2 have the routes written above. No text is missing, so
  there is no `needs-references.toml` request.

## Risks

- **Suppliers not yet written.** Part I is a submitted triage. HLC I–III and PL III are available
  designs. This roadmap cites them by filed ids, which their triages keep (C3).
  - Part I's design renames objects (its C6: house, trim). This part must follow those names.
  - A supplier that is a board package only, and not yet an open content pull request, gives
    unresolved citations at the section check. The design applies the board's usual form for such
    suppliers. The merge order must put all five first.
- **Name collisions** (C6). The filed text reuses res, slice, ht/price, B, m/n, q, u and D for two
  objects each. Left as filed, the README would be ambiguous in the pages, where several meet in
  one clause.
- **The acceptance test** (C9). Only §18(a) and G1 are statable from Mathlib alone. The rest needs
  the `Suggested` modules of HLC I–III and Part I, none of which is on main. `Suggested.lean` must
  not fill the gap with sorried data.
- **No theorem of substance is proved here.** The pages are hypotheses: the classes that Part VI,
  IARP and RSI VII prove for their plates. This part proves only consequences of definitions,
  single pages and Part I. The design must not present the pages as results.
- **Unrefereed source.** Everything rests on a machine-written, unrefereed manuscript and library,
  consulted as text; nothing was built. I checked by hand every T1 route of C8, G1 and G2, the
  clause count 98, the operation count 27, and the declarations named in Sources. The design
  checks the rest.
- **Size** (C10). The pages run to 98 clauses. The design keeps the filed numbering (C1) so that the
  citations of the eighteen consumers stay valid.
