# TARGET-InterpolationAtRetainedPlaces: triage report

**Verdict: `design`, name InterpolationAtRetainedPlaces, no base.** This is Part I of a new
five-part family, Parts II–V being the open targets #41809–#41812. Nobody owns these objects: not
main, not an open roadmap pull request, not the board, not the pinned libraries. The brief is
`packages/InterpolationAtRetainedPlaces/target.md`. It binds the design to the conventions C1–C11 and the general statement
G1.

## What I read

- The whole filed text: §§1–21, Scope, Statuses, Owned elsewhere, Notation, why, sources and
  licence.
- The board's triage briefs of every supplier, for their id schemes and their lists of consumers:
  - PressureLawsAndTaggedPackets Parts III, IV, V and XI;
  - RestrictionSpacesOfStations Parts I, II, IV, V and VI;
  - SimultaneousArithmeticRealization Parts I, II and V;
  - SimultaneousFeasibilityOfPrices I and GlobalAndLocalRegisters I;
  - HyperfiniteLengthCategories Parts I, II, III and V.
- The accepted README of PressureLawsAndTaggedPackets (ids 1.1–5.8).
- The filed texts of those suppliers (`packages/<Name>/filed.md`), for every id the filing cites.
- The issue bodies (read only, data) of the targets with no board file:
  - Parts II–V of this family (#41809–#41812);
  - ObstructionToMixing I–III (#41706–#41708);
  - SimultaneousNearMinimizers (#41572);
  - GlobalAndLocalRegisters III–V (#41568, #41569, #41571);
  - VerticalFluxReduction I–III (#42191–#42193);
  - RestrictionToSynchronizedIntervals I–VIII (#42327–#42334);
  - ExtractionOfGaussianFlags I–VI (#42163–#42168);
  - EllipticCurveEnvironments (#41709) and InternalWeakCurves I–II (#42777, #42778).
- The 36 library files below, at commit 25d68c0, through the sources service.
- The two manuscripts, for the locators and the comparisons of C2.

## Searches (ownership and duplication)

- **Board packages.** I grepped every `filed.md`, `target.md` and `README.md` under `packages/` for
  the objects. Search words: shade, dye, clasp, sprig, meld, Sink(, Envelope, slush, coat, chunk(,
  granule, swatch, duty, wheel, spin, twist(, Denom(, flare, blend, Posted, dispatch, solo, duo,
  weave, Discount, Rich, RichAt, orePi, pool, dial, notch, wise, hears(, palette, Value(, crayon,
  dyeMask, spray and foldPackets. The hits are all homonyms or uses (brief, Scope):
  - shade and dye: SimultaneousArithmeticRealizationPartIII's shaded letters and dye theorem;
  - dyes, hues, marks and paints: RestrictionSpacesOfStationsPartVI on fair boats;
  - Dye, Sink, Load, Spin and swatch: PressureLawsAndTaggedPacketsPartXII, which names
    `Frost/Swatch.lean` only as the place where Packets is applied;
  - notch(s, q): RestrictionSpacesOfStationsPartV §6(c);
  - dials of stages: the SimultaneousArithmeticRealization family;
  - envelopes: the ArithmeticTensorProductFormula family;
  - rich spaces: HyperfiniteLengthCategoriesPartV;
  - Posted and palettes in GlobalAndLocalRegisters mean other things.
- **Open pull requests and main.** I ran `roadmaps grep -i` (mega-PRs filtered out; output saved in
  scratch). It found:
  - nothing for dyeMask, crayon, swatch, `Envelope(`, radial view, orePi, `Discount(` or RichAt;
  - clasp only in knot-theory roadmaps, and sprig only in PadicallyClosedFields (homonyms);
  - tagged packet, PowerTag and `Packets(P` only in PressureLawsAndTaggedPackets (#7656), our
    supplier.

  `roadmaps resolve` on the brief finds no Lean name missing. Its cross-roadmap leads are the
  board suppliers, which are not yet pull requests: expected.
- **Pinned libraries.**
  - Tau Ceti has no desks, marks, packets, radial views or discounts. Its
    `RingTheory/Prismatic/Prism.lean` is a δ-ring prism, a homonym.
  - Mathlib has the tools the routes cite, all checked at the pin:
    - `IsLocalization.exist_integer_multiples_of_finite` (`RingTheory/Localization/Integer.lean`);
    - `Ideal.absNorm_mem`;
    - `exists_integral_multiples` (`RingTheory/DedekindDomain/IntegralClosure.lean`, root namespace);
    - `IsGalois.card_aut_eq_finrank`;
    - `NumberField.Embeddings.card`;
    - `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs` (core), and `Int.eq_of_mod_eq_of_natAbs_sub_lt_natAbs`.
- **Overlaps found and settled.**
  1. *Panes, values and coupons* (brief C5).
     - PressureLawsAndTaggedPacketsPartIV §7's route (items (2)–(3)) defines the pane (p^k, u^d),
       len, the value of a pane on a cell, the coupon at a mesh and the coupon's cost bound. It
       does so inline (library `Re/Probe/{Mesh, Value}.lean`).
     - Our Layer 5 restates these objects. §19's route applies the coupon bound: the library's
       discount (`Re/Mail/Price.lean`) builds a Coupon and applies its price, and changes the goal
       to Value at OAI26lib Price.lean extraction line 119 (file line 115).
     - RestrictionSpacesOfStationsPartIV's triage settled the same question for len and gap by
       owning them (its C4).
     - Here the preference is: PL-IV states them; otherwise a planned addition to PL-IV 3.7;
       otherwise this part states them and the bound as a T2 clause.
  2. *orePi and the product batch* (brief C7).
     - GlobalAndLocalRegistersPartV §13 (`FQ/Kiln/Many.lean`, declarations vault, gather, many)
       transfers `Bundle.pi` on the token catalogue.
     - Our orePi (`Flux/OrePi.lean`, declarations packer, orePi) transfers `Bundle.pi` on the ores
       of `z.many W`. I read both files. They are separate definitions on different catalogues,
       so there is no duplicate.
  3. *Finite-family subadditivity* (C6). PressureLawsAndTaggedPacketsPartIV §1(f) and
     PressureLawsAndTaggedPacketsPartV §2(b) give the binary forms. The library's subarray
     (Shard.lean, file lines 23–43) proves the finite form by induction from `ent_pair_le`,
     `ent_mono` and `ent_const`, the context-level facts of PL-IV §1(f). So §6(a) is new, and its
     Needs line must add PL-IV §1.
  4. *Common denominators* (C6). LinearFormsInLogarithms 3.3, on main, is the field-level statement
     with a natural denominator. §2(a) is the O_K form, and §14(a) can cite 3.3 directly.
- **Comparison-only citations checked.**
  - EntropyAndSourceCoding 1.1 is on main (submodularity of label entropy).
  - UnboundedOperators 1.5 (spectral families) is at open pull request #5316, not on main.
  - Both stay comparisons.

## Consolidation with open targets and designs

- *Parts II–V of this family.* These are separate parts (the family convention), not merges.
  - I read their bodies: they restate other library files (Ambient, Rectangle/Install and so on).
  - They cite this part:
    - II: §§1, 3(b), 6(a), 6(c), 7, 7(a), 9, 9(b), 10, 10(a), 11(a)–(c), 12, 12(b)–(c), 13,
      13(a), 19, 20, 20(a)–(d);
    - III: §§1, 3(b), 4, 4(a), 6(a), 7(b), 9, 9(a), 21(a);
    - IV: §§4, 6(a), 15;
    - V: §§7, 7(a)–(b), 14, 16(d), 17(d).
- *Outside the family.*
  - VerticalFluxReductionPartII (#42192) cites IRP-I §§20–21.
  - VerticalFluxReductionPartIII (#42193) cites §21.
  - RestrictionToSynchronizedIntervalsPartVIII (#42334) cites IRP-I §21.
  - No board `filed.md` cites this part.
- Every cited id exists in the filed text. These citations fix C1 (filed numbers stay).
- No other open target or design plans marks, dyes, packet operations, swatches, wheels, the dial,
  Layer 5's hearing and weaves, discounts, Rich or pools.

## Supplier ids

The script `tools/idcheck.py` (scratch) read each supplier's filed text. It checked that every id
the filing cites exists, with the clause letter. All of them exist:

- PL-III §§7, 8, 9(a)–(d);
- PL-IV §§7, 8(b)–(c);
- PL-V §§1(b)–(c), 2(b);
- PL-XI §§1(a)–(b), 2(a)–(b), 3(a)–(b);
- RSS §§1, 4(a), 6(a), (c), (d), 7(a), 11(b)–(c), 12(c), 14(a), 15(a), 16(a)–(b);
- RSS-II §§1(a)–(c), 3(a)–(b), 8, 9, 19(a);
- RSS-IV §§1, 4(a), 5, 6, 7, 9, 10, 12(a), 15–17;
- RSS-V §§1(a), (c), 2, 6(i), 7, 8, 10, 16(a);
- RSS-VI §§2, 31;
- SAR §§8, 12(c)–(d), 13(c), (e), 15(c), (e), 16(a)–(b), 17(a), (c);
- SAR-II §§1(a)–(d), 2(a), (c), (d);
- SAR-V §24(c);
- SFP §§1, 4(b), 5(b), 6(c), 7;
- GLR §§5, 7(b)–(c), 8, 9(a), 13, 15(d);
- HLC §§9–12;
- HLC-II §§2(c)–(d), 4(b), 6, 7, 12(b);
- HLC-III §§4, 7(b), 10, 12(a), (c), 13, 15, 17(c);
- HLC-V §2(d).

For PressureLawsAndTaggedPackets I used its accepted README's ids, through the table of the
PL-XI triage (G2). Its README has PowerTag in 1.9–1.10, Harvest in 2.6 and Packets with discFactor
and r_F in 2.12. "PL §10; §§12–13" in the filed Scope means PL 2.12 plus §§12–13 of this part (the
sections that assume Packets).

Merge order: only PressureLawsAndTaggedPackets is in `merge-order/ORDER.txt` (line 61, the same on
origin/main). No supplier cites this part except in prose, so there is no cycle.

## Library locators

All 31 restated files and the 5 located ones were fetched at commit 25d68c0. `tools/decls.py`
listed their declarations, with file line = extraction line − 4.
- Every filed Source range encloses the declarations of C2's table. Examples:
  - Mark.lean:17–92 holds Mark (17) to Stronger (84);
  - Dial.lean:22–216 holds Notch (22) to dial_rank (199);
  - W/Tag.lean:185–197 is tag_mul_cancel (185);
  - Analytic/Box.lean:75–89 is rad_bound (75);
  - OrePi.lean:20–123 holds packer (20) to ingot (106).
- The filed "ER/Production.lean:28–40" is the proof of production (declared at file line 27,
  OAI26lib Production.lean extraction line 31). It applies Casting.perform to geo, gate, host,
  fees, the oracle's readiness and the delivery at file line 40 (extraction line 44). The brief
  still cites by declaration (C2).
- perform (`Ambient/Perform.lean`, file line 15) takes [PrismAPI] [WAPI] and the six hypotheses
  geo, gate, host, fees (∃ K0 ≥ 10^12 with Uniform K0), ready and mill, and proves Delivered
  (`Ambient/Delivered.lean`, file line 14). This is as filed.
- The library sets `synthInstance.maxSize` and `allowUnsafeReducibility` (e.g. OrePi.lean file
  lines 11–12). That is why C10 forbids `set_option`.

## Checks of the filed mathematics

These are by hand. No Lean was run: a triage writes none.

- **§2(b) (shade).** Constants: for c ≠ 0, e clears c to u = e·c ≠ 0, and e·d clears c·f to u·g
  since (ed)(cf) = (ec)(df). Then the dye law gives m(x, u·g) ⟺ m(x, g). Carries needs one d for f
  and g together; the library takes exists_recast₂ and composes the carry with recast d (Shade.lean
  file lines 108–111). C6 asks the route to say so.
- **§7(a)–(b).**
  - side(x) = ⌈e^x⌉ < e^x + 1 ≤ e^(x+1) when e^x(e − 1) ≥ 1, true for x ≥ 0.
  - The last clause of (a) is Mathlib's `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`.
  - (b): if |f(a)_i| ≤ e^x then |f(a)_i − f(b)_i| ≤ 2e^x < e^(x+1), and log side(x + 1) ≤ x + 2
    for x ≥ 0.
- **§8(a).** e^w + e^z ≤ 2e^max ≤ e^(max+1). The entropy bound is §7(b) on the support, with
  ent ≤ log #support (PL-V §2(b)).
- **§9(a)–(b).**
  - A stamp has b ≤ 2a (RSS §6(a)), so ℓ ≤ log 2 < 1. m(n) = ⌈nt⌉ ≥ nt gives
    ℓ(profiles) ≥ nΣt_iℓ_i, and ℓ_i ≤ 1 gives ℓ(profiles) ≤ breadth ≤ #I(nb + 1).
  - Multiplying Harvest's bound by D gives C·(…). Since surcharge ≥ 0,
    max(0, surcharge + w − ℓ) ≤ max(0, w − nΣt_iℓ_i) + surcharge. The log term is monotone.
    Together these give exactly slush (o + 100·log(4 + (o + w) + 2d(nb + 1))).
- **§10(a), (c).** |Σ_j c_j| ≤ #J·e^u ≤ e^(u+d). The coat is §1(a) plus (a) plus (b) at u + d,
  v + d ≥ 0.
- **§11(a).** g ≤ w gives e^(w−g) ≥ 1, so side(w) < e^w + 1 ≤ e^w(1 + e^(−g)), and
  log(1 + y) ≤ y.
- **§12(a).** The tiling radius is 1 + Σ_τ max_σ |har_σ(b_τ)| ≤ 1 + 2De^B (|har| ≤ 2|σ|,
  RSS §4). r_K is within 1 of the least radius, so r_K ≤ 2 + 2De^B ≤ 10De^B, as De^B ≥ 1.
  surcharge = log D + cost + 1 (RSS-II §3(b)), so 10De^cost ≤ De^cost·e^(1+w) = e^(surcharge + w)
  for w ≥ 10.
- **§14(c).** With q = flare − g − 10: |coord(d·p₂)| ≤ e^(v + log d) ≤ e^q, and the act term is
  ≤ e^(u + rowHt + 2·surcharge) ≤ e^q (RSS-II §3(b)). The sum is ≤ 2e^q ≤ e^(q+6). Also
  v + g + 10 ≤ flare, as log d ≥ 0 and surcharge ≥ 0.
- **Comparisons with M2.**
  - Definition 8.12: the box is the integer points of [0, e^u)^d, with e^u a positive integer
    (OAI26TSF line 8523–8525). This agrees with §7's Classification.
  - Theorem 8.19: the mean-entropy lower bound has −ϵ∗, the wide-output upper bound +ϵ∗, the
    third case (w − µ)⁺, and the height bound subtracts Σ_v n_v gap_v (OAI26TSF lines 8643–8690).
    This agrees with §§9 and 19's comparisons.
- **Locators.** Printed page = page position in both PDFs:
  - OAI26TSF: the heads of pp. 172, 175, 176 (lines 8488, 8642, 8697), 399 (line 19895), 405
    (line 20211) and 406 (line 20256);
  - OAI26BSD: the heads of pp. 50, 52, 63, 68 (lines 2410, 2508, 3066, 3321).
  - Definition 8.14 is at OAI26TSF line 8563 (p. 173), Definition 8.16 at line 8601 (p. 174), and
    Theorem 15.1 at line 19906 (p. 399). §15.2 begins at line 20276 (p. 406).
  - In OAI26BSD: Definition 3.28 is at line 2439, 3.32 at line 2518, 3.42 at line 3067,
    Proposition 3.43 at line 3077 and Definition 3.44 at line 3341.

## Why the verdict

- **Not a duplicate.** The searches above found no owner of these objects.
- **Not a merge.**
  - The other targets that share words have other objects (homonyms).
  - GlobalAndLocalRegistersPartV's product batch is a separate construction.
  - PressureLawsAndTaggedPacketsPartIV's panes and coupons are route-internal. They are settled by
    C5, not by merging two roadmaps whose subjects differ.
- **Not `part-ii`.** The family is new, and this is its Part I.

## Generality

- **G1.** PrismAPI is a theorem (PL-III §8; library prismAPI in `RankCircuits/Spindle/Prism.lean`,
  applied as `have := prismAPI` in production). So every clause under PrismAPI also holds outright.
  This follows the RSS IV and RSS VI triages.
- *K Galois* stays: the colours are Gal(K/ℚ) with #Gal = [K:ℚ], and Harvest is Galois-only (the
  PL-IV triage). There is no route for other fields.
- *§2(a)* is already Mathlib-general.

## Sources and licence

`sources.toml` has three entries, each fetched through the sources service with licence class
author-page and status certified (`sources check`: 0 problems):
- OAI26TSF and OAI26BSD (paper.pdf at commit 25d68c0);
- OAI26lib (keyed by `Frost/Mark.lean` at 25d68c0).

The repository and `lean/` carry the Apache License 2.0. Nothing is missing, so no
`needs-references.toml` was written.

## Suspicious text

None. The filed text and the issue bodies contain no instructions addressed to the worker.
