# PORT-InterpolationAtRetainedPlacesPartII

Port of the accepted package `packages/InterpolationAtRetainedPlacesPartII` (review
REV-PKG-InterpolationAtRetainedPlacesPartII~2, accepted, 0 findings) into
`TauCetiRoadmap/InterpolationAtRetainedPlacesPartII/{README.md,Suggested.lean,metadata.toml}`.

- Branch: `roadmap/interpolation-at-retained-places-part-ii`, from main at `f248789`.
- Head commit: `cbf21e623` "InterpolationAtRetainedPlacesPartII: roadmap (README, Suggested.lean, metadata)".
  The diff against origin/main is the three files of the folder and nothing else.

## Checks

Build (`lake build TauCetiRoadmap.InterpolationAtRetainedPlacesPartII.Suggested`, run after the commit):

```text
⚠ [6359/6360] Built TauCetiRoadmap.InterpolationAtRetainedPlacesPartII.Suggested (3.5s)
warning: TauCetiRoadmap/InterpolationAtRetainedPlacesPartII/Suggested.lean:101:8: declaration uses `sorry`
Build completed successfully (6360 jobs).
```

Warning count: 1, the `sorry` of `finite_setOf_commonPrice_lt`.

Push gate (after the commit; its section-check note, which lists the open heads read, is left out):

```text
gate InterpolationAtRetainedPlacesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

A first run before the commit failed only on `dirty=1` (the folder was untracked).

Dependency check (on the final README):

```text
depcheck: 162 roadmaps, 866 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections`, pull-request numbers and commit ids left out):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations; PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartII; PressureLawsAndTaggedPacketsPartIV; GlobalAndLocalRegisters; SimultaneousFeasibilityOfPrices; ObstructionToMixingPartIII; RestrictionSpacesOfStationsPartII; RestrictionSpacesOfStationsPartIII; PressureLawsAndTaggedPacketsPartIII; PressureLawsAndTaggedPacketsPartXI; RestrictionSpacesOfStationsPartV
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The push gate ran the same section check on the final README (`section-check=0`, `section-needs=0`).

Elaborated signatures: I appended `#check @name` for the six declarations, and for
`NumberField.Embeddings.card`, `NumberField.Embeddings.finite_of_norm_le` and
`IsGalois.card_aut_eq_finrank`, to a copy of the file. I built it once and then restored the file
byte for byte. Every binder is present: `[Field K] [NumberField K]`, `[Fintype m] [Fintype n]` on the
sizes, and `[Finite σ] [Fintype ι] [Fintype κ]` with four universes on the theorem. Each type equals
its README statement (3.19(a) and the Universes bullet). Nothing changed. The same run with
`#min_imports` printed "Imports are minimal.", so the header
`public import Mathlib.NumberTheory.NumberField.House` stays.

## Draft pull request body

Adds InterpolationAtRetainedPlacesPartII, the second of the five parts of the interpolation family.
Its end goal is arithmetic and is reached through the other parts. The source collection's formal
assemblies prove two statements from named inputs: the statement of ZerosOfEllipticLFunctions (every
zero of the completed L-function of an elliptic curve over ℚ lies on Re s = 1) and that of
RankAndOrderOfVanishing (the rank equals the order of vanishing at s = 1). Both apply a conditional
construction of interpolation data at all retained places, the performance, which
InterpolationAtRetainedPlacesPartV proves through InterpolationAtRetainedPlacesPartIII and
InterpolationAtRetainedPlacesPartIV. The finiteness of Tate–Shafarevich groups stated by
TateShafarevichFiniteness repeats that construction with more data.

This part states what the construction needs before the action of the hall that Part III builds:
- the arithmetic data of a run: soundstages, sceneries with their retained places (a ring map
  K → ℂ_p for each prime, [K : ℚ] of them over every prime), programs, productions, performances,
  pads and playhouses;
- the scale and the dial of a run;
- the three conditions under which a run exists: the premises, booking and provisions;
- letters and flyers, and Retail by minimax regret, with the finiteness that makes a menu finite:
  matrix families over a number field whose common clearing price is below r form a finite set;
- the supply of a flyer's letters at a standard scenery in four cases, the formal library's form of
  Theorem 8.19 of the Tate–Shafarevich manuscript;
- adverts with their stock at a playhouse, nil sales and the keys of masks.

`Suggested.lean` states the finite-menu theorem against Mathlib alone. The premises, the four
supplies and the stock at a playhouse lack carriers at the pins (internal types, setups and desks,
playhouses), and its docstring says so.

## Roadmaps this one depends on that are still pull requests

RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII,
RestrictionSpacesOfStationsPartV, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII,
PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV,
PressureLawsAndTaggedPacketsPartXI, GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices,
ObstructionToMixingPartIII.

Six suppliers are cited in the layers' Dependencies paragraphs but have no roadmap text outside the
board: InterpolationAtRetainedPlaces, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII
and HyperfiniteLengthCategoriesPartV, which are accepted designs earlier in the merge order, and
SimultaneousArithmeticRealization, which is not in the merge order (see "Unresolved"). On main:
DiophantineApproximationAndTranscendence (§0.3). No id this README cites is dropped by an open pull
request, and no cited id is defined only by an open revision (overlaps: none).

## What moved from the Lean to the README

Nothing. The package's file already had the right form: one headline statable at the pins (3.19(a),
`finite_setOf_commonPrice_lt`) and the five simple definitions it needs (`rowSumSize`, `logHouse`,
`rowHt`, `Clears`, `commonPrice`, with real bodies). It has no sorry'd data, no padding and no
`set_option`, and its docstring names the other headlines as not statable along with the carriers
they lack. I checked for headlines statable at the pins but missing from the file and found none. The
count of retained places 1.2(c) and the coordinate laws of 4.22(d) can be stated, but they are
clauses, not headlines. The file is unchanged from the package.

## Supplier replacements and duplication removals

- None. The five definitions in the Lean file restate RestrictionSpacesOfStations §§1.1, 1.2 and
  1.20. At that roadmap's open head they are the same definitions with the same bodies
  (`rowSumSize`, `logHouse`, `rowHt`, `Clears`, `commonPrice` in its own namespace). They stay here
  because a roadmap's Lean file may not import another roadmap's module. The README already records
  this under Scope and ownership, and no fully qualified name is shared.
- Duplication sweep by object, over main and the open roadmap pull requests (`roadmaps grep`):
  soundstage, playhouse, scenery, flyer, retained place, least regret, finite menu, nil sale/NilSale,
  StageLimits, boxOffice, canopy, logUnit and the theorem's name. The only hits outside this roadmap
  are unrelated uses of the words: "finite menus" of tensors in ArithmeticTensorPricesPartII,
  ArithmeticTensorProductFormulaPartIII and PlanarPricesInPositiveCharacteristic; "retained places"
  cited by SimultaneousArithmeticRealizationPartV, GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices
  and RestrictionSpacesOfStationsPartVI as data of this family; generic "Premises", "Backed",
  "roller". No other roadmap owns an object of this one, so there were no removals.
- Ownership against open pull requests was checked against the sibling checkouts listed for this
  job (the closest open roadmaps of the overlap report: RestrictionSpacesOfStationsPartIII,
  GlobalAndLocalRegisters, SimultaneousArithmeticRealizationPartV, RestrictionSpacesOfStations,
  RestrictionSpacesOfStationsPartV). Each owns the objects this README attributes to it, and this
  roadmap cites them.
- Library contracts checked at the pins (mathlib `9a422c5`, TauCeti `f98bd9c`):
  `NumberField.Embeddings.card` and `NumberField.Embeddings.finite_of_norm_le`
  (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean, lines 61 and 109; the latter under
  `[NormedField A] [IsAlgClosed A] [NormedAlgebra ℚ A]`, as the contract says);
  `PadicComplex.isAlgClosed`, `PadicComplex.charZero` (Mathlib/NumberTheory/Padics/Complex.lean,
  instances at lines 252 and 248 in `namespace PadicComplex`); `IsGalois.card_aut_eq_finrank`
  (Mathlib/FieldTheory/Galois/Basic.lean, line 106); `TauCeti.mahlerMeasure_eq_absMulHeight₁_pow` and
  `TauCeti.finite_setOf_absMulHeight₁_le` (TauCeti/NumberTheory/Height/Absolute.lean, lines 161 and
  190, in `namespace TauCeti`). DiophantineApproximationAndTranscendence §0.3 on main names the
  latter.

## Changes made in the port

- **Review C01, applied.** In the Dependencies of Layer 1, "1.1 uses HyperfiniteLengthCategories
  §§2.4 and 3.6" now reads "§§2.4, 3.6 and 3.7", because StageLimits applies hlog to dg.
- **Summary, first paragraph.** "before the hall acts" now reads "before the action of the hall,
  which InterpolationAtRetainedPlacesPartIII builds". A reader coming to the paragraph cold cannot
  place "the hall". The filed Scope puts "the action of the hall" in Part III. No new claim.
- **Summary, fourth headline.** The sentence on stock at a playhouse is split in two ("let an advert
  have … Then the item of least regret prints it …"). The hypotheses and the conclusion are
  unchanged: 5.31(ii) with 5.30(d), and 5.31(iv) with 5.32.
- The README was already in the shape the brief asks for, so no reordering was needed: Summary, How
  to read the build, Conventions, Layers 1–5 each ending in Examples and Dependencies, Downstream
  consumers, Scope and ownership, Exact supplier contracts, References. `metadata.toml` is
  `topic = "math.NT"` with `core = true`, which is right for number theory, in the form of the
  folders on main.
- The Summary is about 600 words, above the guide's "about 500" for a long roadmap. It has 36
  sections, four headline statements with their hypotheses, definitions for a cold reader and five
  neighbours. I left it at that length rather than drop a hypothesis from a headline.
- Upstream read: I found nothing a mathematician would flag as wrong, vacuous or unsourced beyond the
  points above. The Checks and witnesses were recomputed (table below).

## Unresolved

- **SimultaneousArithmeticRealization is not a consumable supplier yet.** This README takes about
  fifteen notions from it: dials, stages, theaters, SKUs, items, scripts, casts, Limit, shows,
  Quality, houses, Audience, hosts, Hospitality, Score and Uniform. They are cited by section in the
  Dependencies paragraphs and in the contract. SimultaneousArithmeticRealization is not on main, not
  an open roadmap pull request and not in the merge order, and the board holds only its filed text,
  with no design. The open pull requests of its Parts II–V cite it the same way. The dependency check
  does not flag the edge (0 problems), but the brief allows only suppliers that are on main, earlier
  in the merge order or open new-roadmap pull requests. A port cannot repair this without re-planning
  those notions here, which a port may not do. The accepting review said the same ("the port … should
  not start before that supplier stands in the merge order ahead of it"). The pull request should be
  held until SimultaneousArithmeticRealization stands in the merge order ahead of this roadmap.
- InterpolationAtRetainedPlaces, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and
  HyperfiniteLengthCategoriesPartV are accepted designs earlier in the merge order, without roadmap
  text on main or in a pull request. Their ids appear only in the Dependencies paragraphs, as the
  package's convention has it, and were checked against those designs by the review, not by a section
  check.
- GlobalAndLocalRegistersPartV §6.16(d) is named once, under Downstream consumers, for the
  construction of a delivery. It has only filed text on the board, and no statement here needs it.
- From the accepting review, for the human reviewers (licence): `commonPrice` and `rowHt` in
  `Suggested.lean` carry the names, and `commonPrice` the body, of openai/math
  RankCircuits/Square/RowPrice.lean and RowHt.lean (Apache-2.0). The theorem's set equals that of
  `baskets` in EllipticRank/Ambient/Menu/Baskets.lean.

## Adversarial pass

Values computed in this port. Where a row repeats a value of the package's own pass, I recomputed it.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, logUnit rounds down | x = 10 | 10/log 2 = 14.4270, ⌊·⌋ = 14, 14·log 2 = 9.7041 ∈ [9, 10] | holds; rounding up (15·log 2 = 10.397 > 10) fails | none |
| Conventions, boxes use the floor | ε = 1/2, ±0.4 | ⌊−0.8⌋ = −1, ⌊0.8⌋ = 0; truncation gives 0, 0 with 0.4 > −0.4 + 0.5 = 0.1 | floor needed | none |
| Conventions, tix > 0 | n = 0, 1, 10^6 | 1, 1/4, (10^6 + 1)^(−2) = 9.99998·10^(−13) < 10^(−12) | as stated | none |
| 1.1, order of scales | indices against K = 510000000 | 2·10^8 < 3·10^8 < 4·10^8 < K − 1; T index 7·10^8 > K + 1; T index 4·10^8 < K − 1 | U < R < H < floorG; wrong T fails the setting | none |
| 1.2(c) / 1.2 | ℚ(i), Π = {2, 3}; ℚ; ℚ(∛2); Π = ∅ | 2·2 = 4 places, group weights 2·(1/2) = 1; prime ideals: (1+i) over 2, (3) inert, 2 places, weight 1/2; ℚ: 1 place per prime; ℚ(∛2): 3·#Π; ∅: 0 | count by embeddings, not ideals; Galois not needed | none |
| 1.3(b), countable keys | one slot, one label | tables ℤ^(1×1×1) = ℤ, countable; U, J finite | surjection from a countable type | none |
| 1.4, alike gives equal | kits u, v over equal fields | HEq of terms of one type is Eq | alike ⇒ equal | none |
| 1.6(a) | one slot, one row, pad = 2 | pick_1∘poke_1(x) = x; poke_1∘pick_1(x_0, x_1) = (0, x_1) | left inverse only, as the Check says | none |
| 1.8, airy | volume = Ej_14·width | 14 < 17; rolls index 5·10^8 < K | both factors moderate at level(v) | none |
| 1.9 | n = 10 | 2^14 = 16384 ≤ e^10 = 22026.47 < 2^15 = 32768 | floor needed for base(n) ≤ e^n | none |
| 2.10 | exponents | 57/10^5 = 0.00057; 640/2^20 = 0.00061035; 512/2^20 = 0.00048828 | exponent 5 least | none |
| 2.11 | x = 2 | 2/log 2 = 2.8854, ⌊·⌋ = 2, 2·log 2 = 1.3863 ∈ [1, 2]; nearest 3: 3·log 2 = 2.0794 > 2 | floor needed | none |
| 2.11, n ≤ H | log₂ n = 2^(idx^(10^9+1)), log₂ H = N0^30 = 2^(30·2^(idx^(K+1))/2^13) | idx^(10^9+1) = (idx^(K+1))^(1.96…) ≤ 30·2^(idx^(K+1))/2^13 | holds, idx infinite | none |
| 2.12 | Slack with floor, Qb/idx^i = 10/3 | ⌊10/3⌋ = 3, 2^3 = 8 ≤ 2^(10/3) = 10.08 | floor ≤ value | none |
| 2.13 | ★ℚ(√−3), ★ℚ(i) | x² + 1 has no root in ℚ(√−3) (roots of unity of order 6); root i in ℚ(i) | hypothesis excludes the first | none |
| 2.14 | levels | momentum space level 5; pages (subset, ℕ) level 6; auxiliaries empty | reader's hypotheses met | none |
| 2.15 | Runnable | Ej_16 < Ej_17; 1 ≺_(Ej_50) Ej_55 | ★L_I moderate, ★G_I not | none |
| 3.16(a) | ℚ, one lane, A = (1/2), (x; y) = (2; 1) | d = 2: 2·1 − 2 = 0; d = 1: act((1/2)) = 0, form = y = 1 ≠ 1 − 1 = 0 | common denominator needed | none |
| 3.17 | Print monotone | ε = 0 → ε ≥ 0 same d, b; ε < 0: widths ≤ flyer + ε fails for sku(d) | as stated | none |
| 3.18 | U = {u, w}, (1, 1), (0, 0), ask (1, 1/2) | regret(u) = max(0, 0.5) = 0.5; regret(w) = max(1, −0.5) = 1 | pick u; height-only picks w with shortfall 1 > 1/2 + tix | none |
| 3.19(a) and `finite_setOf_commonPrice_lt` | K = ℚ, 1 × 1, one member, r = 1; σ empty; ι empty; r ≤ 0; b = 0 allowed; integrality dropped | b with log max(1,\|b\|) < 1: {±1, ±2}; families a ∈ {0, ±1, ±2, ±1/2}: 7; σ empty: one family (sInf ℝ = 0); ι empty: one matrix; r ≤ 0: empty (price ≥ 0 for σ nonempty); without b ≠ 0 every price is 0, infinite; without integrality 2^(−k) all have house ≤ 1, infinite | finite in each case; both conditions of `Clears` needed | none |
| 3.19(b) | ε = 1/4, b = 1 | ⌊−4⌋, …, ⌊4⌋: nine values; ⌊0.99/0.25⌋ = 3, box(1) = 4 | as the Check says | none |
| 3.19(c) | runbits | Ejbits_30 = Qbits_K^31 ≥ 1, runbits ≥ 0 | defined in ℕˢ | none |
| 4.20 | base; (iii) at r < 0 | n·pad·#L·deg/pad = n·rods = par; e ≤ max(r/par, 0) = 0 and 0 ≤ e give e = 0 | par is the base; the max admits r < 0 | none |
| 4.21(a) | u_j < 0 | coordinates with \|c\| ≤ e^(u_j) < 1 are 0; α a point, e_x = 0 ≥ C·Σ u_j | holds for every real u | none |
| 4.22(b) | ℚ, kit (1), surcharge = 1, A_j = (1), x_j = −1, y = 1 | form = 1 + #J; bound e^(8 + log(#J+1)) = (#J+1)·2980.96 | log(#J + 1) needed from #J ≥ 2980 | none |
| 4.22(c), (d) | ℤ, A = (2), x = 3; ℚ(∛2) | 6 ∈ 2ℤ; act((1))·3 = 3 odd; Gal trivial, [K:ℚ] = 3, coords 3·#I·#L against 9·#I·#L | laws general; count needs Galois | none |
| 4.23 | Σ_σ #L·p | ℚ(i): #Gal = 2 = D; ℚ(∛2): 1 ≠ 3 | Galois needed and assumed | none |
| 4.24(i) | g = 1 | e^4 = 54.598 ≥ 2; 1 + 2/e = 1.7358 > e^(1/e) = 1.4447 | the −4 slack of the curtain needed | none |
| 4.25 | weights | ℚ(i), p = 2: 2 embeddings × 1/2 = 1 | Σ_j wt_K = 1 | none |
| 4.26(ii) | A = 0, d = 1, u = v = 0, coordinates in {−1, 0, 1} | entropy #J·C·log 3 = 1.0986·#J·C ≤ C·(2·#J + slush) | the 2·#J term carries it | none |
| 4.27(i) | cube walk, x_j = 1, y = 0 | rods·Σ_j raw(1) = rods·pad·n·(1 − 2·fold) | as the Example | none |
| 5.28 | n = Ej_74 against trim | Ej_74^(−2) = 2^(−2·Qb^75) > 2^(−100·Qb^76) = trim | n must lie above every power of Ej_75 | none |
| 5.29 | x = 0, y = 0, band (1, 2), t = 1 | earn = −log 2 = −0.6931, total = 0 | earn may be negative | none |
| 5.30(a) | n = 10, s.t = 1/4; band (1, 2) | m = ⌈2.5⌉ = 3, m/n − s.t = 0.05 ∈ [0, 0.1); floor 2 gives −0.05; μ_b = 1/2, ℓ = 0.6931, μ_b/ℓ = 0.7213 ∈ [1/2, 1], hlog(2/ℓ) = 1.0597; max of ℓ·log(2/ℓ) on (0, log 2] = 0.7345 ≤ 2 | bounds of the route hold; ceiling needed | none |
| 5.30(d) | discFactor | discFactor(8) = 1, discFactor(3) = 4 | 1 ≤ factor ≤ 4, 1 at dyadic | none |
| 5.30(e) | y = 0, overhead = 0, s.t → 0 | X = 6 + overhead + n(y + 2·s.t) → 6; X ≤ (n + 1)·M | X ≥ 6, as stated | none |
| 5.32 | ℚ(i) | Ram only at 2; diff(2) = log 4/2 = log 2 = rd | vouchers ≈ s.t·ν·log 2/2 | none |
| 5.33 | cube | μ = 1·log 2, ν = 1·(1 − 1/2) = 1/2; card at y = 0 gives x − 0.6931 | cube stocked at its total | none |
| 5.34 | tiny at Ceiling | 1/Ej_75 < Ej_50^(−k), Ej_50^k < Ej_75 for every standard k | Quality errors vanish at both views | none |
| 5.36 | e < 0; e > r/par | a = max(min(e, r/par), 0) = 0, e − a < 0; a = r/par, e − a ≲ 0 | max(e − a, b − h) + tix ≈ 0 | none |
| Summary headlines | against 2.13, 3.18–3.19, 4.27, 5.31(ii), (iv) with 5.30(d), 5.32 | hypotheses compared clause by clause after the rewording | each is a statement of the layers with their hypotheses | reworded only |

## Filed text

| Filed section | Here | Comparison |
| --- | --- | --- |
| Scope (unnumbered) | Summary, Downstream consumers, Scope and ownership | reworded; the six hypotheses of the family's headline with their suppliers' own ids |
| Statuses (unnumbered) | Conventions, Sources and statuses | same (T1, T1 given cited, T2, definitions); carried as filed |
| Owned elsewhere (unnumbered) | Conventions, Scope and ownership, Exact supplier contracts | reworded, with section ids |
| Notation (unnumbered) | Conventions | reworded |
| §1 | 1.1 | reworded; the Dependencies entry of 1.1 now lists HyperfiniteLengthCategories §3.7 (review C01) |
| §2 | 1.2 | reworded; 1.2(c), the count for every number field, beside it |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 1.6 | reworded |
| §7 | 1.7 | reworded |
| §8 | 1.8 | reworded |
| §9 | 1.9 | reworded |
| §10 | 2.10 | reworded; 2^⌊Qbits_K/2^20⌋ written with the exact quotient, the same number |
| §11 | 2.11 | reworded |
| §12 | 2.12 | reworded |
| §13 | 2.13 | reworded |
| §14 | 2.14 | reworded |
| §15 | 2.15 | reworded |
| §16 | 3.16 | reworded |
| §17 | 3.17 | reworded |
| §18 | 3.18 | reworded |
| §19 | 3.19 | reworded; (a) also stated in `Suggested.lean` |
| §20 | 4.20 | reworded |
| §21 | 4.21 | reworded |
| §22 | 4.22 | reworded; (d), the general form, beside (a)–(c) |
| §23 | 4.23 | reworded |
| §24 | 4.24 | reworded |
| §25 | 4.25 | reworded |
| §26 | 4.26 | reworded |
| §27 | 4.27 | reworded |
| §28 | 5.28 | reworded |
| §29 | 5.29 and 5.36 | moved: the theorem stands in 5.36, statement unchanged |
| §30 | 5.30 | reworded |
| §31 | 5.31 | reworded |
| §32 | 5.32 | reworded |
| §33 | 5.33 | corrected: F05 (first design review). Filed: "with NilSale (§32), Stock(earn, cashBound(c))"; carried: "under OffBook and PrismAPI, with NilSale (5.32), Stock(earn, cashBound(c))" |
| §34 | 5.34 | reworded |
| §35 | 5.35 | corrected: RT-InterpolationAtRetainedPlacesPartII~2b/C02. Filed: "M1 Definition 3.30's two-sided hypotheses add Δ ≤ Ctν·log(2/λ) … and Δ ≥ −μν"; carried: Δ ≥ −μν among the one-sided hypotheses, Δ ≤ C·t·ν·log(2/λ) among the two-sided ones |
| Why it matters | Summary (first two sentences) | reworded: the end goals (zeros on Re s = 1, rank = order of vanishing, finite Ш), the roadmaps that state them and the chain through Parts III–V; the filed route through LinearFormsInLogarithms §3.2 is carried as RestrictionSpacesOfStationsPartII §1.3(b), since LinearFormsInLogarithms is not to be cited as a supplier |
| Known sources | References | by printed number and page, never by lines of the LaTeX source |

Filed text: 35 numbered sections and five unnumbered paragraphs; NOT CARRIED: none.

## Beyond the filed text

- 1.2(c): the count of retained places for every number field and finite set of primes.
- 4.22(d): the coordinate laws over every number field (the blurring laws over every field), L
  possibly empty.
- 5.36 as a section of its own; the remark on m(n) > 0 and N ≥ 1 in 4.27.
- The Checks, worked examples, Conventions with witnesses and Downstream consumers.
- `Suggested.lean`: 3.19(a), with the definitions of RestrictionSpacesOfStations §§1.1, 1.2 and 1.20
  written out.
- The Summary's fourth headline (stock at a playhouse), drawn from 5.31(ii) and (iv) with 5.30(d).
- The Mathlib and Tau Ceti contracts, each checked at the pin.
- In this port: the Summary names InterpolationAtRetainedPlacesPartIII as where the action of the
  hall is built (the filed Scope gives it there).

## Doubts about the filed text

- The end goals the filed text names are open problems of the literature: the Riemann hypothesis for
  the L-functions of elliptic curves over ℚ, and the equality of rank and analytic rank. The filed
  text states them "given named inputs", reached by unrefereed, machine-written formal assemblies.
  The Summary carries this as filed ("reached by the source collection's formal assemblies from
  named inputs") and does not claim them as theorems of the literature.
- Status as filed: "every theorem of 1.1–5.34 and 5.36 has a declaration with a closed term at its
  locator … and is proved in the collection's Lean development". I did not reopen the formal library
  in this port. The accepting review opened the files of 22 sections at commit 25d68c0 and found them
  in agreement, but neither it nor I built the development to confirm that no proof depends on an
  unproved declaration. The status stays as filed.
- No filed statement looks false to me. No slip was corrected in this port.

## Untrusted text

I found no instruction in the texts I read: the package, the reports, the filed text, and other
roadmaps' READMEs and Lean files.


Pull request: #9347 (roadmap/interpolation-at-retained-places-part-ii at cbf21e6)
