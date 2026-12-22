Verdict: design
Name: InterpolationAtRetainedPlaces
Base: none
Owner: none

# Interpolation at retained places, Part I: marks and the tag dye; packet operations and entropy bounds; tagged batches; radial views from restriction systems; lattice values at a prism and the discount; rich palettes and product ores

This target was filed as board issue #41808. The filed text (`packages/InterpolationAtRetainedPlaces/filed.md`) is
the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C11 and the general statement G1 below. The report
(`reports/TARGET-InterpolationAtRetainedPlaces.md`) records the searches and the checks.

The most important items:
- **C1.** Seven open targets cite this part by its filed numbers: Parts II–V of the family,
  VerticalFluxReductionPartII and PartIII, and RestrictionToSynchronizedIntervalsPartVIII. The
  numbers stay readable.
- **C5.** Layer 5 restates the panes, values and coupons that the route of
  PressureLawsAndTaggedPacketsPartIV §7 uses inline, and §19 applies that route's coupon bound.
  There must be one owner of these objects. The design settles this as C5 says.
- **G1.** PrismAPI is a proposition that PressureLawsAndTaggedPacketsPartIII §8 proves. Every
  clause stated under PrismAPI is also a final target without it.

## Scope

**The family.** InterpolationAtRetainedPlaces is a new family of five parts. This target is Part I.

| Part | Roadmap | Target | Subject |
| --- | --- | --- | --- |
| I | InterpolationAtRetainedPlaces | #41808 (this) | tagged marks, packets and discounts: the tools Parts II–V apply |
| II | InterpolationAtRetainedPlacesPartII | #41809 | stage data, premises, menus and supply |
| III | InterpolationAtRetainedPlacesPartIII | #41810 | racks, showpieces, the action of the hall, mortality and cables; the target Delivered (§11(f)) |
| IV | InterpolationAtRetainedPlacesPartIV | #41811 | sections and cold slots |
| V | InterpolationAtRetainedPlacesPartV | #41812 | the hot realisation and the performance |

The family restates the collection's Lean proof of its theorem on raw stations, the Lean form of
M2 Theorem 15.1 "Interpolation at all retained places" (p. 399), proved in M2 §15.2 (p. 406). The
family's headline, the performance, is Part V §27(c). It proves Delivered (Part III §11(f)) from six
hypotheses, under the class arguments PrismAPI and WAPI (library: `EllipticRank/Ambient/Perform.lean`,
declaration perform). This part states none of that headline. It holds the tools that Parts II–V
apply, and it cites no other part of the family.

**Why `design`.** No roadmap on main, in an open pull request, on the board or in the pinned
libraries owns these objects (report, "Searches"). This is Part I of a new family, so it has no
base. Parts II–V are later parts of the same family. By the board's convention they keep their own
targets and get the verdict `part-ii` on this part, as RestrictionSpacesOfStations and
SimultaneousArithmeticRealization did.

**No merge, not a duplicate.** I compared the target by mathematical object and by library file
with every open target and design on the board.
- *InterpolationAtRetainedPlaces II–V* (#41809–#41812) are the later parts. They cite this part
  and restate other files (report). They are consumers, not second owners.
- *Homonyms: the same words for other objects.*
  - RestrictionSpacesOfStationsPartVI §§5, 7, 9 has dyes, hues, marks and paints on fair boats.
    Its triage records ours as homonyms.
  - SimultaneousArithmeticRealizationPartIII §§9, 11–12 has shaded letters and its dye theorem.
  - PressureLawsAndTaggedPacketsPartXII has Sink, Load, Dye, Spin and the cube of a batch.
  - PressureLawsAndTaggedPackets 1.10 has the cube of a batch.
  - ArithmeticTensorProductFormula's family has envelopes.
  - The selection oracle of HyperfiniteLengthCategoriesPartV has rich spaces and families.
  - RestrictionSpacesOfStationsPartV §6(c) has notches notch(s, q).
  - Clasps occur in knot-theory roadmaps and sprigs in PadicallyClosedFields.
  - PressureLawsAndTaggedPacketsPartXII names `Frost/Swatch.lean` only as a place where the two
    clauses of Packets are applied.
- *GlobalAndLocalRegistersPartV §13* (#41571) defines the product batch of a G-small family of
  batches (library `FQ/Kiln/Many.lean`, declaration many). That is the transferred product bundle on
  the token catalogue. §21(a) here defines orePi, the transferred product bundle of a G-small family
  of ores of the input's catalogue (`Flux/OrePi.lean`). The library defines the two separately, on
  different catalogues. Both are transfers of SimultaneousFeasibilityOfPrices §4(b)'s product
  bundle, so neither duplicates the other. The README says so once (C7).
- *Entropy of a family.* PressureLawsAndTaggedPacketsPartIV §1(f) proves ent(f, g) ≤ ent f + ent g
  for two maps on a context, and PressureLawsAndTaggedPacketsPartV §2(b) proves the same for decks.
  §6(a) here is the finite-family form (library subarray, subcolumns, big_column). It is new, and
  its route applies those clauses (C6).
- *Common denominators.* LinearFormsInLogarithms 3.3 (on main) gives a common natural denominator
  for finitely many algebraic numbers. §2(a) takes the denominator in O_K, by Mathlib's
  `IsLocalization.exist_integer_multiples_of_finite`, and §14(a) can cite 3.3 directly (C6).
- *Panes, values and coupons* (C5).
- *Libraries.* Neither pinned library has desks, marks, packets, prisms in this sense or radial
  views. Tau Ceti's `RingTheory/Prismatic/Prism.lean` is a different object: a δ-ring prism. The
  prism of PressureLawsAndTaggedPacketsPartIII §7 has no δ-structure.

**What this part owns.** It owns the six filed layers, with the filed section numbers. The filed
layer titles are partly library words ("paints"), so the design names each layer by its mathematics.
Recommended names:

| Layer | Filed § | Recommended title | Content |
| --- | --- | --- | --- |
| 1 | 1–4 | Marks and the tag dye | marks; shades, dyes and clearing denominators; saturation of tags and the hue; palettes, crayons and the dye mask |
| 2 | 5–11 | Packet operations and entropy bounds | sprigs, clasps, meld, route, slice, foldPackets; columns, sinks, envelopes, loads; integer boxes; small decks and cubes; the entropy ceiling; masked caps and the coat; granules and exact sequences |
| 3 | 12–14 | Tagged batches from the packet estimates | swatches and the direct load; wheels and the spin; forks, common denominators and twists |
| 4 | 15 | Radial views from wise restriction systems | notches, fore and aft, the dial and its ranks |
| 5 | 16–19 | Lattice values at a prism and the discount | hearing, palettes and blends; posted tags, dispatch, solo and duo; weaves and the value of a letter; the discount theorem |
| 6 | 20–21 | Rich palettes and product ores | broad scripts and Rich; pools, paints, prediction and orePi |

**Order.** Layers 2–3 rest on Layer 1 (§§9–14 use §§3–4). §15 and §§16–21 use no earlier section
of this part except §19's power tags, which come from the supplier. The design may say so in its
Dependencies lines. It keeps the filed numbers in any case (C1).

**Imported by name and section, never restated** (ids as C3 gives them):
- PressureLawsAndTaggedPackets: worlds, tags, carries; flows, tests, contexts and the flow laws;
  setups, desks, Vanish, Tag_x and PowerTag; batches and Tagged; WAPI and the tag rule; Grading;
  Laws; Harvest; Packets and r_K.
- Parts III, IV, V and XI of PressureLawsAndTaggedPackets:
  - III: prisms and PrismAPI; branch kernels and tags;
  - IV: the consequences of the flow laws; tilings and r_K; the rebates route (C5);
  - V: decks, their supports and entropy;
  - XI: the calculus of tags; reveals and merges; Copy and spreads.
- RestrictionSpacesOfStations Parts I, II, IV and V:
  - I: sizes, kits, stamps, slots, cells and trim; station parameters; radial views and slices;
    sized views; kernels; quotes; under and Dom;
  - II: widths and live slots; coordinates, act and surcharge;
  - IV: lengths and gaps; the localised ring; crates; branch powers and stitching; sep; cabins;
    letters and realisations;
  - V: atlases, chips, lands, len and req; rods; winds; rooms and berths; notes.
- SimultaneousArithmeticRealization I and II:
  - I: stages; demands and scripts; casts, Meets and Direct; extra(x);
  - II: budgets, the entropy preorder and packets; independent products and blocks of decks.
- SimultaneousFeasibilityOfPrices I: grids and shapes, bundles and product bundles, the tower of
  scales, palettes, the inventory contract.
- GlobalAndLocalRegisters I: inputs, registers, the signature, Ore, fine, cap, zones, the mill.
- HyperfiniteLengthCategories I–III: legality, internal families, residues, length categories.
- Mathlib (C10 lists the names).

**Not in this part.**
- *The family's headline and its six hypotheses.* These are Part V §27(c) and its suppliers:
  ObstructionToMixingPartIII §21; SimultaneousArithmeticRealization §§15(e), 16, 17 and Part V
  §24(c); HyperfiniteLengthCategoriesPartV §2(d) with SimultaneousNearMinimizers §21;
  GlobalAndLocalRegisters §15(d) with GlobalAndLocalRegistersPartV §16(d). The README names them in
  its Scope only, in prose (C4).
- *The three page classes.* SectionPage, ColdPage and PlusPage (RestrictionSpacesOfStationsPartII
  §§8, 9, 19(a)) are fields of the fairness hypothesis of RestrictionSpacesOfStationsPartVI §2.
  Parts IV and V of this family prove them and carry them into fairness. That is prose here.
- *PrismAPI and WAPI themselves.* PressureLawsAndTaggedPacketsPartIII §§7–9 states and proves them.
  G1 uses §8.
- *Any Riemann hypothesis or effective prime count* (C4, Risks).

### Conventions (binding on the design)

- **C1, section ids.** Seven open targets cite this part by its filed numbers (Consumers). Every
  cited id exists in the filed text.
  - *Recommended:* the minor id is the filed number. Layer 1 gives 1.1–1.4, Layer 2 gives 2.5–2.11,
    Layer 3 gives 3.12–3.14, Layer 4 gives 4.15, Layer 5 gives 5.16–5.19 and Layer 6 gives
    6.20–6.21. This is the arrangement of every triage of the family's suppliers.
  - *If a check refuses ids that are not contiguous:* use 1.1–1.4, 2.1–2.7, 3.1–3.3, 4.1, 5.1–5.4
    and 6.1–6.2, and give in the Conventions one table from every filed `§k(x)` to its place.
  - Clause letters stay. New clauses take the next free letter or a prime (G1: §3(a′) and so on).
  - Keep the library names that consumers use as names. Part III cites "subarray (§6(a))" and
    "orePi (§21(a))". Also keep marks, crayons, profiles, Trim, Sink, Envelope, Load, clasp, meld,
    slice, Swatch, Wheel, Denom, twist, dial, Posted, weave, Value, Masked, Discount, RichAt, Rich,
    Broad, Pool, Paint and Prediction.
- **C2, citations of the sources.**
  - The manuscripts are cited by printed number and printed page, never by the lines of
    `build/main.tex` that the filing gives. Printed pages equal page positions in both PDFs (I
    checked the running heads):
    - OAI26TSF (M2): Definition 8.12, p. 172 (§7); Definition 8.14, p. 173 (§§4, 12);
      Definition 8.16, p. 174 (§§17, 19); Theorem 8.19, p. 175 (§§9, 19); Definition 8.20,
      p. 176 (§16); Theorem 15.1 and Definition 15.2, p. 399; Definition 15.16, p. 405; §15.2,
      p. 406 (Scope).
    - OAI26BSD (M1): Definition 3.28, p. 50; Definition 3.32, p. 52; Definition 3.42 and
      Proposition 3.43, p. 63; Definition 3.44, p. 68 (Scope).
  - The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by
    line. Every filed Source range encloses these declarations (report). Library names are written
    in plain type, so that the gate does not read them as pinned-library names. Abbreviations as
    filed: `Fr` = `RankCircuits/Frost`, `Re` = `RankCircuits/Rectangle`, `ER` = `EllipticRank`.

    | § | Files: declarations |
    | --- | --- |
    | 1 | Fr/Mark: Mark, accepts, neg, add, of_sub, sum, pull, all, both, Stronger |
    | 2 | Fr/Shade: Shade, Dye, Clears, recast, exists_recast, exists_recast₂, Pass, pass_iff, pass_mul, shade, shade_iff |
    | 3 | RankCircuits/W/Tag: tag_mul_cancel ((a)); Fr/Crayon: entry, hue, hue_mono |
    | 4 | Fr/Crayon: SpectrumWire, palette, crayon, crayon_mono, spray, spray_iff, act, maskMap, dyeMask, act_palette, act_crayon, dyeMask_vanish |
    | 5 | Fr/Packet: Sprig, sprig_merge, clasp, meld, route, slice (with slice_vanish, slice_under, slice_kernel), foldPackets |
    | 6 | Fr/Shard: subarray, column, subcolumns, big_column, Sink, Envelope, Load (floor, price, deck, shard, quote) |
    | 7 | Re/Tin: side, X, In, mod_inj, log_card, log_card_le |
    | 8 | Re/Capacity: Small and its laws, ent_le, embed, Box, cube, ent_cube, support_cube, small_cube |
    | 9 | Fr/Ceiling: Trim, profiles, sep_profiles, ell_profiles, breadth_profiles, slush, ceiling |
    | 10 | Fr/Coat: Rod, Fits, Bounds, fits_sum, trim_cap, cap, masked_cap, coat |
    | 11 | Fr/Granule: chunk, chunk_sep, log_side_fine, range_size, chunk_cost, exact_sequence |
    | 12 | Fr/Swatch: duty, bill, Swatch, rad_le, mono_paint, all_paint, Swatch.copy, align, direct_load; RankCircuits/Analytic/Box: rad_bound |
    | 13 | Fr/Spin: Wheel, dutyB, Wheel.Ready, rod_block, spin |
    | 14 | Fr/Twist: Fork, Denomu, one_denom, exists_denomu, twist, twist_tag, flare, flare_one, twist_size |
    | 15 | Fr/Dial: Notch, fore, aft, Wise, dial, legal_dial, dial_res, dial_map, notch_rank, dial_rank |
    | 16 | Re/Probe/Blend: palette, dual_palette, heard_iff, hears_iff, blend; Re/Probe/HueLink: flare, overcast, undercast, of_wave, of_blend; Re/Probe/Reel: heard_u, played_lo, played_hi; Re/Probe/Salvage: salvage |
    | 17 | Re/Mail/Dispatch: Posted, combine_over, overcast_branch, dispatch; Re/Mail/Bundle: cast, sum_blend, solo, Letter.duo |
    | 18 | Re/Mail/Braid: braid, braid_sep, weave, weave_in, weave_cost, weave_floor; Re/Mail/Salvo: Letter.value |
    | 19 | Re/Sale: read, Masked, Discount; Re/Mail/Price: lint, dusk, discount |
    | 20 | ER/Flux/Rich: RichAt, Rich; ER/Flux/Broad: dyadic, SmallCode, Line, Broad, Eligible, rich; ER/Flux/BroadGate: Cast.rich |
    | 21 | ER/Flux/Pool: Book, Pool, Paint, read, Prediction; ER/Flux/OrePi: orePi, proj, admits, fine, ingot |

  - The objects that §16 calls restated (`Re/Probe/{Ray, Wave, Extend, Value}`,
    `Re/Local/{Annex, Dual}`) are named under C5.
  - Located for prose only: `EllipticRank/Production.lean` (production) and
    `EllipticRank/Ambient/{Perform, Delivered, Premiere}.lean` (perform, Delivered,
    Showpiece.Premiere), for the Scope. The filed range "Production.lean:28–40" is the proof of
    production, which applies perform. Cite the declarations, not lines.
  - Both manuscripts and the library are machine-written and unrefereed. They are comparisons and
    locators, never route inputs. The filed comparisons with M2 that I checked agree with the text:
    the box of Definition 8.12, and the entropy bounds of Theorem 8.19 with its (w − µ)⁺ case and
    its subtracted Σ_v n_v gap_v (report).
- **C3, citations of the suppliers.**
  - *PressureLawsAndTaggedPackets* is an accepted package (roadmap pull request #7656). Cite its
    README ids, not the filed numbers the filing uses. Its README numbers them as in the table below
    (same table as PressureLawsAndTaggedPacketsPartXI's triage, G2):

    | Filed citation here | README id |
    | --- | --- |
    | PL §1(b) (cut law), §1(c) (ghost components), §1(d) (worlds, Tag, Carries) | 1.3, 1.4, 1.5 |
    | PL §2, §2(a), §2(c) (tests, exact reads, contexts, Q, ent, the flow laws) | 1.6, 1.7, 1.8 |
    | PL §3(a) (setups, desks, H_x, e_x, ht_x, Dom, Vanish, Tag_x, PowerTag) | 1.9 |
    | PL §3(b) (batches, Tagged) | 1.10 |
    | PL, Notation (μ_b, ℓ_b) | Conventions, *Bands* |
    | PL §4 (world rules, tag rule, WAPI) | 2.1 |
    | PL §5(b) (Grading) | 2.3 |
    | PL §5 (Laws) | 2.5 |
    | PL §6(a) (Harvest) | 2.6 |
    | PL §10 (Packets, discFactor, r_K) | 2.12 |

    "PL §10; §§12–13" in the filed Scope means PL 2.12 and §§12–13 *of this part*.
  - *The other suppliers are not designed yet.* Every triage among them keeps the filed number as
    the minor id, so filed `§k(x)` of a supplier becomes `L.k(x)`, L the layer of k:
    - PL-III: §§1–3 → Layer 1, §§4–5 → 2, §§6–8 → 3, §§9–10 → 4 (so §7 = 3.7, §9 = 4.9);
    - PL-IV: §1 → 1, §§2–3 → 2, §§4–7 → 3, §§8–9 → 4, §§10–11 → 5;
    - PL-V: §§1–2 → 1;
    - PL-XI: §§1–4 → 1;
    - RSS I: §§1–7 → 1, §§8–10 → 2, §§11–13 → 3, §§14–16 → 4, §§17–19 → 5;
    - RSS II: §§1–6 → 1, §7 → 2, §§8–16 → 3, §§17–18 → 4, §§19–20 → 5;
    - RSS IV: §§1–5 → 1, §§6–9 → 2, §§10–14 → 3, §§15–17 → 4, §§18–21 → 5;
    - RSS V: §§1–6 → 1, §§7–9 → 2, §§10–16 → 3, §§17–20 → 4;
    - SAR I: §§1–6 → 1, §§7–11 → 2, §§12–15 → 3, §§16–17 → 4;
    - SAR II: §§1–2 → 1;
    - SFP I: §§1–7 → 1;
    - GLR I: §§1–4 → 1, §§5–6 → 2, §§7–10 → 3, §§11–12 → 4, §§13–15 → 5.
    - HLC I, II and III number their headings `### k.n` with k the filed number and keep the
      filed letters.
  - The design cites the ids those READMEs carry when it writes, and rechecks each. If a supplier's
    design renumbers, a Conventions table here absorbs it.
  - I checked that every supplier id the filing cites exists in that supplier's filed text (report).
- **C4, direction of supply.**
  - The Needs lines cite only earlier sections of this part, the suppliers listed under Suppliers,
    LinearFormsInLogarithms 3.3, and Mathlib.
  - The Needs lines cite no consumer. Parts II–V of the family, RestrictionSpacesOfStationsPartVI
    §§2, 31, and the suppliers of Part V's headline (Not in this part) stay prose in the Scope. So
    does the production theorem.
  - EntropyAndSourceCoding 1.1 (§6's Classification) and UnboundedOperators 1.5 (§15's
    Classification; open pull request #5316) are comparisons only, with no edge.
  - The Scope names the chain under the headline's fourth hypothesis, SimultaneousArithmeticRealization
    §17(c), only as filed. The README does not say that this hypothesis, or any effective prime
    count, holds outright. The SimultaneousArithmeticRealization triage, G8, decides the same.
- **C5, panes, values and coupons: one owner.** The Layer 5 preamble defines a pane D = (k, d) with
  floor_D(N), dual(X), rays, hears, palettes pal(h, w), waves, overMap, extend and
  Value(D, w, E, c, z, ρ). §19's route applies a coupon at a mesh and the coupon's cost bound, citing
  "PL-IV §7(2)–(3)". In PressureLawsAndTaggedPacketsPartIV the pane, the value of a pane on a cell,
  the coupon and its bound are items (2)–(3) *of the route* of §7, not stated clauses. The library
  files are `Re/Probe/{Mesh, Value}.lean`; the library's discount applies their Coupon and price.
  The value of a pane on a cell is our Value. Until a supplier states them, no Needs line can cite
  them. The design does one of the following, in this order of preference:
  1. *If PL-IV's README (design #42520) states meshes, panes, values, coupons and the coupon bound
     as clauses of 3.7,* cite them. Layer 5 then defines only what is new: floor_D(N), dual, rays,
     hears, pal, blend, overcast, undercast, flare(w), waves and extend. It identifies Value with
     PL-IV's value of a pane, in one sentence.
  2. *If not,* record a planned addition to PressureLawsAndTaggedPacketsPartIV 3.7 in
     `additions.json`, with supplier PressureLawsAndTaggedPacketsPartIV and its own statement. It
     states the mesh of the shell (1, p) with err = p^(1/N) − 1; the pane, its floor and the value;
     the coupon at a mesh; and the bound: reading k digits at depth h costs at most
     #(L × basis)·k·(h·log p·(1 + err) + μ) − r. Cite it on the Needs lines in the form the gate
     accepts for planned additions.
  3. *If neither is possible,* Layer 5 states these objects and the coupon bound itself, as a T2
     clause §16(f), with the library's steps. The README then says once, in prose, that PL-IV §7's
     route uses the same objects inline. That is how RestrictionSpacesOfStationsPartIV owns len
     and gap (its C4).

  In every case len(X, Y) is RestrictionSpacesOfStationsPartIV 1.1's, and crates C(k, d) are its 2.9.
- **C6, corrections to routes and Needs lines.**
  - §6(a): the binary subadditivity and the monotonicity on contexts are PL-IV §1(f). PL-V §2(b) is
    the deck form. Cite both, and add PL-IV §1 to §6's Needs line. The empty tuple is constant, so
    its ent is 0 (PL-IV §1(f)).
  - §7(a), the last clause (|m − n| < d and d | m − n give m = n): this is
    `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`. Cite it.
  - §14(a): the natural common denominator is LinearFormsInLogarithms 3.3 (Mathlib
    `exists_integral_multiples`). The filed route by §2(a) and `Ideal.absNorm_mem` is also correct.
    Keep it, and cite 3.3 as the direct source.
  - §2(b): the carry law needs one d that clears f and g together. The filed route says "carries by
    composition" and §2(a) gives the common d. Write the common d in the route, as the library's
    shade does.
  - §5 and §6: the filed "Merges, image desks: … equal entropy" route sentences each cite a supplier
    clause. Keep them, with the README ids of C3.
- **C7, names.** The filing gives one name to two objects in several places. Consumers cite clause
  ids, not variable names, so renaming is safe. The README separates them and says once which is
  which:
  - *flare*: flare(k, A, d, g, u, v) of §14 and the coefficient flare(w)(a) of §16. Rename the
    second (e.g. "spot").
  - *Fits*: Fits(k, w, a) of §10 and Fits(h) (c.b·h ≤ d·μ) of Layer 5. Rename the second.
  - *palette*: palette(sh) of §4 (shades), pal(h, w) of §16 (a ray's dual of hearing) and the
    palette P of SimultaneousFeasibilityOfPrices 1.6(c) in §20. Keep "palette" for the last and
    rename the other two in prose (the library names stay in C2's table).
  - *read*: read(k, p, m, z, σ) of §19 and read(d, m) of §21. Rename one.
  - *C*: C = D·#L (Notation), the length category C of §15 and the crate C(k, d) of
    RestrictionSpacesOfStationsPartIV. Rename the length category in §15.
  - *k, d*: the kit k against the pane (k, d). §17 already writes d_D. Write the pane (k_D, d_D)
    throughout Layer 5.
  - *m*: marks m, the order m = m_s(n) and the mill m of §21. Rename the mill.
  - *K*: the number field, and the submodule K₁ of §18. Rename the submodule.
  - *cap*: cap(n, s, b, u, v, o) of §10 and the capacity cap(x) of GlobalAndLocalRegisters 3.9 in
    §21(a). Rename the first in prose (e.g. "the masked cap").
  - *slice*: slice(p, f) of §5 and RestrictionSpacesOfStations' slice(P, l, r) used in §15.
  - *Paint and dye in the library*: `Flux/Pool.lean` calls the paint of §21 `Dye`. The README
    writes "paint" only.
  - *orePi and the product batch*: §21(a)'s orePi and GlobalAndLocalRegistersPartV §13's product
    batch are the same construction (the transfer of SimultaneousFeasibilityOfPrices' product
    bundle over a G-small family) on two catalogues. Say so in one sentence, with no edge.
  - *Homonyms in other roadmaps* (Scope): record them once.
- **C8, hypotheses in every clause.** The filing puts standing hypotheses at the head of sections
  and layers: "Assume PrismAPI and K Galois" (§§3–4), "Assume Grading" (§§5, 10), "Fix a prism P"
  (Layer 5), "Let K be Galois and α finite" (§17). Every statement in the README and in
  `Suggested.lean` carries its hypotheses. A bulleted clause repeats the hypothesis of its
  sentence. In particular:
  - §6(b) has three conclusions with different hypotheses. Keep "under the flow laws, for I finite
    nonempty" on the second and third.
  - §12(b) has two clauses with different ranges of w (w ≥ 10, w ≥ 0) and different conclusions.
    Keep them as two clauses.
  - §16(a)–(d) need Fits(h) where filed, and §16(c)'s second clause needs c ∈ pal.
- **C9, statuses.** Keep the filed statuses and their meaning:
  - T1: the route is complete from Mathlib, the cited sections and earlier sections.
  - T2: the statement is exact and the route names the Lean's steps.
  - *T2:* §3(a); §16(a), (c), (d); §17(a).
  - *T1 given cited clauses:* §3(b) (given (a)); §12 ("T1 given cited"); §17(b)–(d) (given (a) and
    §16(c)); §§18, 19.
  - *T1 or definitions:* everything else.
  - The design writes the inequalities out, as the filing does for T1. It never raises a T2 to T1
    without a complete route. The checks I ran are in the report: the arithmetic of §§2(b), 7(a)–(b),
    8(a), 9(a)–(b), 12(a) and 14(c).
- **C10, the acceptance test.**
  - *Statable from Mathlib alone:*
    - §7: side, X, In, (a) and (b);
    - §11(a): chunk, separation, and log side(w) ≤ w + e^(−g);
    - §2(a) and §14(a) for a number field: common denominators in O_K, and a natural common
      denominator for a finite family of matrices over K;
    - §20(a): finiteness of the codes of bounded volume, for a finite type of colours with positive
      masses;
    - the elementary inequalities of §9(a) on stamps, if the design restates a band locally.
    - Use only Mathlib modules: `Mathlib.NumberTheory.NumberField.Basic`,
      `Mathlib.RingTheory.Localization.Integer`, `Mathlib.Analysis.SpecialFunctions.Exp`,
      `Mathlib.Analysis.SpecialFunctions.Log.Basic` and the like, not all of Mathlib.
  - *Everything else* needs the `Suggested` modules of the suppliers in C3. If they are on main
    when the design writes, `Suggested.lean` imports them and states the definitions of §§1–6,
    9–10, the ceiling §9(b), the coat §10(c), the spin §13(b), the dial §15(b)–(c), the value
    §18(b), the discount §19 and §21(a). Otherwise these sections are recorded as not statable, as
    the family's other triages do.
  - No sorried data and no `set_option`. The library sets `synthInstance.maxSize` and
    `allowUnsafeReducibility` in these files. These must not be copied.
  - Mathlib names the routes use: `IsLocalization.exist_integer_multiples_of_finite`,
    `Ideal.absNorm_mem`, `exists_integral_multiples`, `IsGalois.card_aut_eq_finrank`,
    `NumberField.Embeddings.card`, `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs` (all checked at the pin).
- **C11, size and presentation.** There are twenty-one sections, many with long clause lists. To
  keep the README readable:
  - state the definitions of a section first, then its lettered clauses;
  - give §13's readiness and §19's hypotheses as numbered lists;
  - state the comparisons with M2 once per section (§§7, 9, 12, 16, 17, 19), as filed;
  - keep the Classification lines of §§2, 6, 7 and 15, with their comparison-only citations (C4).

## Final targets

Each filed section is a final target at the filed generality and with its filed status (C9). The
locator `filed §k(x)` is the section and clause of the filed text. Library locators are C2's. The
statements are the filed ones and are not repeated here.

| Target | Filed | Content | Status |
| --- | --- | --- | --- |
| T1 | §1 | marks with values in A; acceptance of a packet; (a) negation, sums, finite sums, Vanish of a difference; (b) pull, all, both, trivial mark, stronger | definitions; T1 |
| T2 | §2 | shades, dyes, clearing; (a) common denominators in O_K; (b) Pass_m, the shade of a dye | definitions; T1 |
| T3 | §3 | (a) saturation of tags under nonzero multipliers; (b) entry, the hue dye, monotonicity in the stamp | (a) T2; (b) definition, T1 given (a) |
| T4 | §4 | spectrum wires, palette(sh), crayon, spray, act, maskMap, dyeMask; (a)–(c) | definitions; T1 |
| T5 | §5 | sprigs; (a) merged desks; (b) clasp; (c) meld, route, slice, foldPackets | definitions; T1 |
| T6 | §6 | (a) subadditivity over a finite family (subarray), columns; (b) Sink and its quote; (c) Envelope, loads; (d) the shard of a load | definitions; T1 |
| T7 | §7 | side, X, In; (a) the box laws; (b) counting through residues | T1 |
| T8 | §8 | Small; (a) its calculus and the entropy bound; (b) Box, embed, the cube of a good flow | T1 |
| T9 | §9 | Trim, profiles, slush; (a) sizes of profiles; (b) the entropy ceiling | definitions; T1 |
| T10 | §10 | Rod, Fits, Bounds, cap; (a) sums and trims; (b) the masked cap; (c) the coat | definitions; T1 |
| T11 | §11 | (a) chunk; (b) range bounds; (c) the exact-sequence bound | definitions; T1 |
| T12 | §12 | swatch, duty, bill; (a) r_K from a basis; (b) swatches from Packets; (c) Copy and spreads; (d) the direct load | T1 given cited |
| T13 | §13 | wheels and readiness; (a) a fresh trimmed desk; (b) the spin | definitions; T1 |
| T14 | §14 | forks, Denom, twist, flare; (a)–(c) | definitions; T1 |
| T15 | §15 | notches, fore, aft, wise systems; (a) cells; (b) the dial is a radial view, its calculus and rank; (c) ranks of slices | definitions; T1 |
| T16 | §16 | blend, flare, overcast, undercast; (a), (c), (d) hearing and palettes; (b), (e) blends and salvage | definitions; (b), (e) T1; (a), (c), (d) T2 |
| T17 | §17 | Posted; (a) products of branch powers; (b) dispatch; (c) solo; (d) duo | (a) T2; (b)–(d) T1 given cited |
| T18 | §18 | braid, weave; (a) weaves and lengths; (b) the value of a letter | definitions; T1 given cited |
| T19 | §19 | read, Masked, Discount; the discount theorem | definitions; T1 given cited |
| T20 | §20 | RichAt, Rich, dyadic, lines, broad scripts; (a)–(d) | definitions; T1 |
| T21 | §21 | pools, paints, read, Prediction; (a) orePi and its zone | definitions; T1 |

The design keeps every filed comparison with M2 (C2) and every filed Classification line (C4).

### General statement beside the filed ones (principle 3)

- **G1, the statements under PrismAPI hold without it.**
  - *Which clauses:* §3(a), §3(b) (the hue and its monotonicity), §4(a)–(c), §10(b)–(c), §12(c)
    (the first sentence), §12(d), §13(b) and §14(b) (the second sentence). The filing assumes
    PrismAPI there.
  - *Why they hold:* PrismAPI is a proposition, and PressureLawsAndTaggedPacketsPartIII §8 (3.8)
    proves it. The library proves it as a theorem (`RankCircuits/Spindle/Prism.lean`, prismAPI),
    and its production theorem supplies it that way. So the hue, the crayon and the dye mask exist
    outright, and each clause holds outright.
  - *What the design does:* it states the unconditional form of each clause beside the filed
    conditional one, as a primed clause (§3(a′), §4(a′), and so on). For the definitions of §§3(b)
    and 4, it says once that PL-III §8 supplies the hypothesis. Each primed clause is T1 from the
    filed clause and PL-III §8.
  - *What stays:* the filed forms, which the consumers cite, unchanged. RestrictionSpacesOfStationsPartIV
    (G2) and RestrictionSpacesOfStationsPartVI (G2) do the same.

No other filed statement is a special case of a more general one that the sources support:
- §§1–2, 5–8 and 11 are stated for every setup, flow, desk and finite alphabet.
- §§15 and 20–21 are stated for every wise system, script and mill.
- *K Galois* (§§3–4, 9–10, 12–14, 17–19) is the library's hypothesis and the suppliers'.
  - The colours σ range over Gal(K/ℚ) with #Gal = [K:ℚ] (§9(a)).
  - Harvest is stated for Galois fields only. PressureLawsAndTaggedPacketsPartIV's triage keeps
    Galois there for the same reason: its route colours places by Frobenius elements.
  - No source gives a route for other fields, so nothing is added (Risks).
- §2(a) is already Mathlib's statement for every localisation (cited, C10).

## Suppliers

None of these is on main. Except PressureLawsAndTaggedPackets (in `merge-order/ORDER.txt` at line
61), none is in the merge order yet. All must precede this roadmap. I checked every id below in the
supplier's filed text (report). Ids are filed numbers, to be cited as C3 says.

- **PressureLawsAndTaggedPackets** (accepted package; roadmap pull request #7656): 1.3, 1.4, 1.5,
  1.6–1.8, 1.9, 1.10, Conventions (bands), 2.1, 2.3, 2.5, 2.6 (its last clause, in §9(b)), 2.12.
- **PressureLawsAndTaggedPacketsPartIII** (design #42514, available): §7 with its Consequences;
  §9(a)–(b); §8 for G1.
- **PressureLawsAndTaggedPacketsPartIV** (design #42520, available):
  - §1(f) (C6);
  - §7, route items (2)–(3) (C5; an addition if not stated);
  - §8(b)–(c).
- **PressureLawsAndTaggedPacketsPartV** (design #42579, available): §1(b)–(c), §2(b).
- **PressureLawsAndTaggedPacketsPartXI** (design #42597, available): §1(a)–(b), §2(a)–(b),
  §3(a)–(b).
- **RestrictionSpacesOfStations** (design #42910): §1; §4(a); §6(a), (c), (d); §7(a); §11(b)–(c);
  §12(c); §14(a); §15(a); §16(a)–(b).
- **RestrictionSpacesOfStationsPartII** (design #42933): §1(a)–(c); §3(a)–(b).
- **RestrictionSpacesOfStationsPartIV** (design #42931): §1 (lengths and the transfer); §4(a); §5;
  §§6, 7, 9; §10; §12(a); §§15–17. Its triage lists exactly these for this part.
- **RestrictionSpacesOfStationsPartV** (design #42941): §1(a), (c); §2; §6(i) (req); §7; §8; §10;
  §16(a).
- **SimultaneousArithmeticRealization** (design #42823): §8; §12(c)–(d); §13(c), (e); §15(c).
- **SimultaneousArithmeticRealizationPartII** (design #42825): §1(a)–(d); §2(a), (c), (d).
- **SimultaneousFeasibilityOfPrices** (design #42751): §§1, 4 (4(b)), 5 (5(b)), 6 (6(c)), 7.
- **GlobalAndLocalRegisters** (design #42955): §5; §7(b)–(c); §8; §9 (9(a), 9(c)); §13 (13(v)).
- **HyperfiniteLengthCategories** (design #42849): §§9–12.
- **HyperfiniteLengthCategoriesPartII** (design #42868): §2(c)–(d), §4(b), §6, §7, §12(b).
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §4, §7(b), §10, §12(a), (c), §13, §15,
  §17(c).
- **On main:** LinearFormsInLogarithms 3.3, the common denominator (§14's Needs; §2's
  Classification).
- **Compared only, with no edge:** EntropyAndSourceCoding 1.1 (on main); UnboundedOperators 1.5
  (open pull request #5316); the manuscripts and the library.
- **Mathlib:** the names of C10.

**Prose only (C4):** RestrictionSpacesOfStationsPartVI §§2, 31; SimultaneousArithmeticRealization
§§15(e), 16, 17 and its Part V §24(c); HyperfiniteLengthCategoriesPartV §2(d);
SimultaneousNearMinimizers §21; GlobalAndLocalRegisters §15(d) and its Part V §16(d);
ObstructionToMixingPartIII §21(b), (d); PressureLawsAndTaggedPacketsPartIII §9(c)–(d) (WAPI).

**Cycles.** None. No supplier cites this part as a supplier. Their triages list this part as a
consumer (report). RestrictionSpacesOfStationsPartII names this family only in its Scope.

**Merge order:** after every supplier above, and before InterpolationAtRetainedPlacesPartII–V,
VerticalFluxReductionPartII–III and RestrictionToSynchronizedIntervalsPartVIII.

## Consumers

These open targets cite this part. I read their issue texts (data). Every id they cite exists in
the filed text, with the meaning the filing gives it.

- **InterpolationAtRetainedPlacesPartII** (#41809): §§1, 3(b), 6(a), 6(c), 7, 7(a), 9, 9(b), 10,
  10(a), 11(a)–(c), 12, 12(b)–(c), 13, 13(a), 19, 20, 20(a)–(d).
- **InterpolationAtRetainedPlacesPartIII** (#41810): §§1, 3(b), 4, 4(a), 6(a) ("subarray"), 7(b),
  9, 9(a), 21(a) ("orePi").
- **InterpolationAtRetainedPlacesPartIV** (#41811): §§4, 6(a), 15.
- **InterpolationAtRetainedPlacesPartV** (#41812): §§7, 7(a)–(b), 14, 16(d), 17(d).
- **VerticalFluxReductionPartII** (#42192): §§20, 21.
- **VerticalFluxReductionPartIII** (#42193): §21 (pools and paints).
- **RestrictionToSynchronizedIntervalsPartVIII** (#42334): §21 (a pool whose book is the transfer of
  the playhouse's eligibility).

Through Part V, the family's headline is used in the collection's production theorem. The end goals
of the filed "why" use that theorem: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and
TateShafarevichFiniteness.

**Not consumers:** RestrictionToSynchronizedIntervals I–III and VII cite Parts II–V of this family,
not this part. Its Part I names the plates club(p) of InterpolationAtRetainedPlacesPartIV §23(b),
as a homonym only.

## Sources

- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf`.
  - Licence: Apache-2.0, class author-page, certified in `sources.toml`. Same key and file as the
    RestrictionSpacesOfStations family.
  - Locators: as in C2.
- **OAI26BSD** (M1). OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  Q*, same edition and repository. Licence as above. Locators: as in C2 (Scope only).
- **OAI26lib**. The formal library in the same repository, `lean/OAI`, at commit 25d68c0.
  - Licence: Apache-2.0, class author-page, certified.
  - Keyed by `RankCircuits/Frost/Mark.lean`. The other 30 restated files of C2, the four located
    files and `EllipticRank/FQ/Kiln/Many.lean` (C7) were read at the same commit through the sources
    service.
  - Cite by file and declaration name.
- No other book or paper is cited. The filing restates all routes. Nothing is missing, and
  `needs-references.toml` is not written.

## Risks

- **R1. Suppliers not yet designed.** Of seventeen supplier roadmaps, only
  PressureLawsAndTaggedPackets is a package (and LinearFormsInLogarithms is on main). The ids of C3
  are the ids their triages prescribe. A design that renumbers, or states a clause in another form,
  breaks a citation here. The design rechecks every id against the README it cites (C3).
- **R2. PL-IV §7's route objects** (C5). If PressureLawsAndTaggedPacketsPartIV's design keeps
  panes, values and coupons inline and refuses the addition, Layer 5 must state them itself, with
  the coupon bound as a T2 clause. That is more text, but no mathematics is missing.
- **R3. A small acceptance test.** Only §§2(a), 7, 11(a), 14(a) and 20(a) are statable from Mathlib
  alone (C10). The rest waits for the suppliers' `Suggested` modules, as for every other part of the
  family.
- **R4. The family's end.** The headline's fourth hypothesis comes from
  SimultaneousArithmeticRealization §17(c). Its route ends in the effective prime count P(1/2),
  which is equivalent to the Riemann hypothesis. The library's production theorem concludes that
  count with no hypothesis. These are machine-written, unrefereed claims. This part asserts none of
  them, and neither does the README (C4). Part V's triage must apply SimultaneousArithmeticRealization's
  G8.
- **R5. T2 statements rest on the library.** §3(a), §16(a), (c), (d) and §17(a) have routes that
  name the Lean's steps without writing every inequality. The sources are machine-written and
  unrefereed. The design must not present T2 as T1 (C9).
- **R6. Galois only** (G1's note). If a later roadmap needs the ceiling or the swatches over a
  non-Galois field, it needs a new route through Harvest, which no source gives.
- **R7. Names** (C7). Many words (palette, flare, Fits, read, C, cap, slice, dye, paint, cube,
  Sink, Load, Spin) collide inside the filing or with other roadmaps. Without C7's renamings, the
  README would be ambiguous where they meet.
