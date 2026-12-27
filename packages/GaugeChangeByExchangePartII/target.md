Verdict: part-ii
Name: GaugeChangeByExchangePartII
Base: GaugeChangeByExchange
Owner: none

# Gauge change by exchange, Part II: the vertical lens of a slot at a prime, lengths of images of stable subobjects, monotony in the depth, and the two dominations of a lens of flags

Filed as board issue #47576. The filed text (`packages/GaugeChangeByExchangePartII/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design
to the conventions C1–C10 and the general targets G1–G3 below. The report
(`reports/TARGET-GaugeChangeByExchangePartII.md`) records the searches and the checks of the filed
mathematics. Every route I re-derived holds, and every filed collection locator lands on its
declaration. No filed statement is false as written.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | GaugeChangeByExchange | triage merged; DESIGN #48066, blocked |
| II | this roadmap | target #47576 |
| III | GaugeChangeByExchangePartIII | target #47618, available; cites this part (Consumers) |

**Why `part-ii`.** The filing calls itself Part II of GaugeChangeByExchange and continues it in the
same direction. Part I ends with the reduction red_(s,p,m) of a flag on a slot (its 4.13). Part I
also has the image f_*F of a flag along a surjective map (its 1.1(a)) and domination of normalised
relative ranks (its 2.7). This part pushes the reduced flag through the projection onto a quotient
of the hot object, the vertical lens. It measures the images and compares lenses of different
depths with each other and with the slot, in the language of Part I's 2.7. Part I's brief already
lists this target as its Part II and as a consumer of 1.1(a), 2.7(a), (b), (d), 3.11, 3.12(b), 4.13
and 4.13(a). The name `GaugeChangeByExchangePartII` is used by no roadmap on main, in `Completed/`,
in any open roadmap pull request or in any other board package.

**No merge, not a duplicate** (report §§2–4).
- *GaugeChangeByExchangePartIII* (#47618) cites this part (§§2(a), (b), 5(a), 6(a)) and restates
  none of it. Its quotient at a landing (its §8(d)) is another object, which it compares with Λ_e.
  It is a consumer.
- *HorizontalLengthAndPrimeStencilsPartII* (blocked DESIGN #47807) owns vertical-lens models and the
  fee for stable subobjects as leakages out of ranges (its 2.7, 2.8(5)). It forms no quotient object.
  Its brief says that this target forms the quotient Y/K_i over its 2.7, 2.8(5), 2.11 and 2.12, and
  lists it as a consumer. This part restates none of its clauses. It converts the fee into
  lengths on Λ_e at the precision γ and adds what the fee does not give: relative ranks of two
  images, their comparison across depths, and flags.
- *StabilityCriterionForTranslationsPartII* (#47628) treats prefix quotients X/Im_c(X) and the digit
  chamber of a hot section. These are other quotients, with other statements. Neither part cites
  the other.
- *SimultaneousVerticalRestriction* (blocked DESIGN #47932) has the lens drive, an automorphism of the
  two-slot node Lens(s, t, p) of RestrictionSpacesOfStationsPartII 2.7. The filing itself separates
  Λ_i from that node.
- *Nothing else owns these objects.* No roadmap on main, open roadmap pull request, board package or
  pinned library has the quotient Λ_i, the images VL_i(U) and VL_i(F), the depth comparison by cross
  multiplication, the maximum principle for legal sequences up to a precision, or midpoint convexity
  with a defect. The collection's files Pas/Delta/{Depth, Vault, Measure, Convex, Engrave} are named
  by this filing only (Part I restates Pas/Delta/Spill, its own file).

## Conventions (binding)

- **C1. Section ids.** Follow the family convention of Part I's brief (its C1): "item L.k = filed §k,
  clause letters and numbers kept".
  - Layer 1 (the lens): 1.1, 1.2. Layer 2 (lengths and monotony in the depth): 2.3, 2.4. Layer 3
    (flags): 3.5.
  - Filed §6 becomes the closing section "Relation to the manuscript", id 3.6, as filed in Layer 3,
    with no status and no line of needs. Keep its clause letters (a)–(e): GaugeChangeByExchangePartIII
    cites §6(a).
  - New clauses take fresh letters:
    - G2 is 1.1(d);
    - the Corollary of §3 is 2.3(g);
    - the unlettered maximum principle of §4 is 2.4(d); the README may print it after 2.4(a), as
      filed, because the route of (b) uses it, and says so once;
    - G1 is 2.4(e);
    - the Corollary of §5 is 3.5(g);
    - G3 is 3.5(h).
  - The Classification paragraph of §4 becomes the Comparison paragraph of 2.4.
  - The filed "Input on the slot bundle" of §2 is an addition to SlotBundlesOfStations (C5). It
    becomes the own clause 1.2(d) only under the fallback of C5.
  - The Conventions carry the table filed §k ↦ L.k once. GaugeChangeByExchangePartIII cites §§2(a),
    (b), 5(a), 6(a), which become 1.2(a), (b), 3.5(a), 3.6(a).
- **C2. Supplier ids.** Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`. I read each
  listed clause where it stands, at the open heads or in the board's designs and briefs, with the
  content the filed routes use (report §3).

  | Filed | Cite as |
  | --- | --- |
  | Part I §§1(a), 7(a), (b), (d), the head of §11, 12(b), 13, 13(a) | GaugeChangeByExchange 1.1(a), 2.7(a), (b), (d), the opening of 3.11, 3.12(b), 4.13, 4.13(a) |
  | HLC I §§9(c), (d), 10(b) | HyperfiniteLengthCategories 4.9(c), (d), 4.10(b) |
  | HLC II §§1(a), (b), 2(a)–(d), 6(a), (b), 7(a)–(c) | HyperfiniteLengthCategoriesPartII 1.1(a), (b), 1.2(a)–(d), 2.6(a), (b), 2.7(a)–(c) |
  | HLC III §§4, 6(b), (e), 8(b), 9(b), (c), 12–14, 12(b)–(d), 13(a), 14(a), (b) | HyperfiniteLengthCategoriesPartIII 2.4, 2.6(b), (e), 2.8(b), 3.9(b), (c), 3.12–3.14, 3.12(b)–(d), 3.13(a), 3.14(a), (b) |
  | HLC IV §§2, 3(a), (d), 12(a) | HyperfiniteLengthCategoriesPartIV 1.2, 1.3(a), (d), 4.12(a) |
  | HLC VI §10 | HyperfiniteLengthCategoriesPartVI 3.10 (the volume unit, in its opening paragraph) |
  | HPS I §§2(b), (c)(3), (h), 3(a), (b), (c), (d)(4) | HorizontalLengthAndPrimeStencils 2.2(b), 2.2(c)(3), 2.2(h), 3.3(a), (b), (c), (d)(4) |
  | HPS II §2(g), (g)(2), (g)(5), (h), (h)(5), (k), (l); "§2(h), Relation" | HorizontalLengthAndPrimeStencilsPartII 2.7, 2.7(2), 2.7(5), 2.8, 2.8(5), 2.11, 2.12; the Comparison paragraph of 2.8 |
  | RSS I §§5(b), 6, 6(a), (b), 7(c), 8, 9(a), (b), 10(d), 12, 12(c) | RestrictionSpacesOfStations §§1.5(b), 1.6, 1.6(a), (b), 1.7(c), 2.8, 2.9(a), (b), 2.10(d), 3.12, 3.12(c) |
  | RSS II §§1, 1(b), (c), 2(a), (c), (d), 4(a), (b), 6(a), (b), 7, 16(a), (b) | RestrictionSpacesOfStationsPartII §§1.1, 1.1(b), (c), 1.2(a), (c), (d), 1.4(a), (b), 1.6(a), (b), 2.7, 3.16(a), (b) |
  | RSI I §12(c) | RestrictionToSynchronizedIntervals §4.12(c) |
  | RSI III §7(c) | RestrictionToSynchronizedIntervalsPartIII §1.7(c) |
  | RSI VI §10(c), (d) | RestrictionToSynchronizedIntervalsPartVI §1.10(c), (d) |
  | SBS §§13, 14(c) | SlotBundlesOfStations 3.13, 3.14(c) |
  | IWC I §§3(3), (6), 4(5), (7), (a), 13 | InternalWeakCurves 1.3(3), (6), 1.4(5), (7), (a), 3.13 |
  | IWC II §§9, 12 | InternalWeakCurvesPartII 2.9, 2.12 (2.3, 2.6 if that design takes its brief's fallback) |
  | (G2 only) | ContinuousRankLatticesAndFiltrationsPartIII §2.1(b), (d); HyperfiniteLengthCategoriesPartIII 0.21 |

  Notes on three rows:
  - The filed "RSS II §4" is RestrictionSpacesOfStationsPartII 1.4: the motor, with C, H and B =
    res(bar), is 1.4(a); X(s) = V(μ_s) is 1.4(b). The filed ids are right under the family
    numbering, which that README's Conventions state.
  - The ids of the board-only suppliers are those their briefs and designs fix. Recheck them when
    those designs land.
  - Part I's ids are those of its brief's C1.
- **C3. Citation form.** The section check refuses a signed citation of a name that has no content
  folder or open roadmap pull request.
  - Cite these board-only suppliers bare, on every line of needs and in every Dependencies paragraph
    (`HorizontalLengthAndPrimeStencilsPartII 2.8(5)`): GaugeChangeByExchange;
    HyperfiniteLengthCategories and its PartII, PartIII, PartIV, PartVI;
    HorizontalLengthAndPrimeStencils and its PartII; SlotBundlesOfStations; InternalWeakCurves and
    its PartII.
  - Sign these, which have open pull requests (`RestrictionSpacesOfStations §2.9(b)`):
    RestrictionSpacesOfStations (#9131), its PartII (#9230), RestrictionToSynchronizedIntervals
    (#9486), its PartIII (#9483), its PartVI (#9546) and ContinuousRankLatticesAndFiltrationsPartIII
    (#7443).
  - Use one form per supplier and never mix them within a README. Recheck each round, since supplier
    pull requests open.
- **C4. One symbol, one meaning.** The filing reuses letters across sections. Fix each once in the
  Conventions.
  - *H* is the hot length category (RestrictionSpacesOfStationsPartII 1.4(a)) and, in 2.4, the
    horizon (HyperfiniteLengthCategoriesPartII 1.2(a)). Write the horizon in words or with another
    symbol.
  - *P* here is paint(s, p, canon), the reduction. In HorizontalLengthAndPrimeStencilsPartII 2.7 the
    reduction is R and P is the radial view, which is rad(s) here. Say so once, since 2.3 reads that
    roadmap's clauses.
  - In 1.1(b), *s, t* are times in R_G, *B* the length of a free bar and *m, n* masses. From 1.2 on,
    s is a slot, t ∈ ℝˢ a cut level, B = res(bar), m a mode and n the station's natural. Rename the
    1.1(b) letters.
  - *L, M, R, W* are subobjects in 1.1(c), while M is a swatch, R_G the field and R_band the band
    ratio. *K* is the precision of the maximum principle, while K_i = range φ_i. *F* is the legal
    sequence of the maximum principle, while F is a flag. *f* is a map in 1.1 and the legal sequence
    in 2.4(b), (c). *a, k* index the midpoint inequality, while a_s is a band end. Rename the
    sequence, its precision and its indices.
  - *d, e, u* are station scale, depth and station scale here. In 3.6 the manuscript's d, e are
    thicknesses and (u, b) a band. 3.6 says so, as filed.
  - *depth* is the depth i ∈ ℕˢ of a lens. depth_U(t) of a free bar (RestrictionSpacesOfStations
    §2.9) is used in 1.1(b). depth(p) of a pairing (HorizontalLengthAndPrimeStencilsPartII 1.6) is
    a third notion. Keep the three apart.
  - *stable at (s, g)* is a property of a subobject (HorizontalLengthAndPrimeStencils 3.3(a)).
    *Stable cut by cut* (3.5(b)) is a property of a flag, and so is *stable in integrated leakage*
    (GaugeChangeByExchange 3.12(b)). *Scalar-stable* is the first half of the first. Four notions.
  - *lens*: Λ_i is the vertical lens. Lens(s, t, p) is the two-slot node, a lens crossing is
    HorizontalLengthAndPrimeStencilsPartII 1.1, and lensLow and lensHigh are its 3.4–3.5. Write
    "vertical lens" for Λ_i always.
  - D(U, U′) is the leakage that other roadmaps of the family write leak(U, U′); say so once.
  - The collection's names vault, vl, etch, engrave, Room, Vaulted, SheetStable, band and Spill are
    Λ_i, π_i, VL_i on subobjects, VL_i on flags, the standing hypotheses, "non-negligible",
    "stable cut by cut", R_band and domination (GaugeChangeByExchange 2.7(a)). Use them only in
    Locators.
- **C5. The legality of slot bundles is an addition to SlotBundlesOfStations.**
  - The filed "Input on the slot bundle" (§2) says that, for a fixed station, S(s, x, M) is legal
    jointly in the slot, the width and the swatch. The route of 1.2(b) also uses the legality of
    home and paint in all their arguments.
  - Its objects are SlotBundlesOfStations' (3.13, 3.14(c)), and the collection proves these facts in
    the files that roadmap restates: legal_slot in Square/STA/Slot.lean; legal_home and legal_paint
    in Square/STA/Paint.lean.
  - SlotBundlesOfStations' brief lists the declarations it restates from both files. It omits these
    three, and its filing states no legality of S, home or paint (searched).
  - Record the addition to SlotBundlesOfStations:
    - 3.13: a new clause after its G1 (3.13(f)) saying that S(s, x, M) is legal in (s, x, M);
    - 3.14(c): home is legal in (s, m) and paint in (s, p, m).
  - Status T2, with the filed route: unfold the definition by cases, the deck of the view on live
    slots and the transport of the section bundle otherwise; the case split's legality checks are
    the Lean's.
  - GaugeChangeByExchange 4.13 ("this is legal", for red_(s,p,m)) rests on the same fact. Name that
    in the addition.
  - Fallback: if SlotBundlesOfStations' design is accepted without it, state it here as 1.2(d), T2,
    and cite SlotBundlesOfStations 3.13 and 3.14(c) for the objects.
- **C6. Statuses as filed.**
  - 1.1 T1, and G2 T1.
  - 1.2: definitions, (c) T1.
  - 2.3: definition, and T1 for the heading and (a)–(f). 2.3(g) is T1, deduced here.
  - 2.4(a)–(d) T1, and G1 T1.
  - 3.5: definitions, (a)–(f) T1. 3.5(g) is deduced here (T1), and G3 is T1.
  - 3.6 has no status.
  - The filing's sentence on private lemmas stays: the collection proves the maximum principle, the
    shift estimate, the dimension identity of 2.4(c) and the dimension estimate of 3.5(c) by
    private lemmas. A cited clause keeps its owner's status. The T2 clauses this part rests on are
    HorizontalLengthAndPrimeStencilsPartII 2.11 and 2.12 (through the model of 2.3) and the C5
    addition.
- **C7. Locators.**
  - *M1* (key OAI26BSD) is cited by printed number and printed page; printed pages equal page
    positions. The filed "l." numbers are lines of the filer's own extraction and never appear. The
    pages:
    - Definitions 4.12 and 4.13, p. 122; Theorem 4.14 with its local comparison (L), p. 123;
    - the remark that the horizontal metric assertions on a vertical lens need positive length at
      the scale of normalisation (before Definition 5.4), p. 302;
    - §5.1.2.1, pp. 302–303 (the identification L_0/L_d, the layer formula, additivity in d and the
      length formula on p. 302; the contraction of d₁ and d₂² on p. 303);
    - §6.2.1 with Definition 6.9, the paragraph on the lens at a test prime after it, and the
      statement of Proposition 6.10, p. 359;
    - §6.2.2.1, pp. 361–363: the ordinary and horizontal slot lengths and L ≤ .54 on p. 362; the
      whole lens d·log p·ν, the inclusion of the specialised meet and the factor e^L < 2 on p. 363;
    - the end of the proof of Proposition 6.10 (full layers and the remainder), p. 372.
  - *The library* (key OAI26lib, openai/math at commit 25d68c0) is cited by folder, file and
    declaration name, never by line. Every filed Source line lands on its declaration (report §5).
    The private lemmas are maximum, shift and chart (Pas/Delta/Convex.lean) and dim_est
    (Pas/Delta/Engrave.lean). Name them as private lemmas of their files, beside the public
    declarations they serve: ratio, leak_ratio and volume_eq.
  - *The Comparison of 2.4* names, at the pins, the following:
    - `TauCeti.natCast_mul_le_of_two_mul_le_add`, `TauCeti.IsConvexSeq.chord_inequality` and
      `TauCeti.IsConvexSeq.le_max` (TauCeti/Analysis/Convex/Sequence/Basic.lean);
    - `TauCeti.le_chord_of_midpoint` (TauCeti/Analysis/Convex/Midpoint.lean);
    - `ConvexOn.secant_mono` (Mathlib/Analysis/Convex/Slope.lean);
    - `ConvexOn.le_max_of_mem_Icc` (Mathlib/Analysis/Convex/Jensen.lean).

    All six exist under these names, with the content the filing describes.
- **C8. Comparisons stay comparisons.**
  - The Comparison of 2.4 and the closing 3.6 compare and assert no identification. So do the
    remark that RestrictionSpacesOfStations §2.9(b) proves exact concavity of bar depth by a minimum
    of a legal map, and the Comparison paragraph of HorizontalLengthAndPrimeStencilsPartII 2.8.
  - M1 is never a route input.
  - StabilityCriterionForTranslationsPartII (prefix quotients) and GaugeChangeByExchangePartIII (the
    quotient at a landing) may be named in comparison prose only. Never put them on a line of needs,
    in a Dependencies paragraph, or on a line that contains the word "supplier": the dependency check
    reads such lines as edges, and the second is a consumer.
- **C9. Suggested.lean.**
  - The carriers of 1.2–3.5 are not in the pinned Mathlib or Tau Ceti: R_G and scales, length
    categories at a scale, rolling actions, stations, slots, weak curves and flags of this kind. So
    those headlines cannot be stated at the pins.
  - G2 can. State it with Mathlib's `Lattice`, an ordered additive commutative group (`AddCommGroup`,
    `PartialOrder`, `IsOrderedAddMonoid`) and `Monotone`, and Tau Ceti's `TauCeti.IsSubmodular`
    (TauCeti/Order/Lattice/Submodular.lean), importing only those modules.
  - Optionally add its instance for subspaces of a finite-dimensional vector space with
    `Module.finrank` and a linear endomorphism.
  - The exact real counterparts of 2.4(d) and G1 are already the Tau Ceti and Mathlib names of C7;
    do not restate them.
  - The README says why nothing else is stated.
- **C10. The family as the board has it.** The filed Scope sentence lists the topics of the whole
  family.
  - Part I: the exchange and its loss of degree, squared distances by layers, and the passage from
    cuts to flags.
  - This part: the comparison of cuts of flags after reduction at a prime.
  - Part III: the action of Frobenius on embeddings.
  - Not yet filed: binomial matrices on two blocks, motion and integer shifts, staircase flags,
    the choice of a prime, gauge change by approximate transport (CalibrationOfShiftedHeightPartII
    §§8, 10), direct sums and the uniform cost bound on strips.

  Those later topics are out of this part's Scope and out of its lines of needs. The Summary says
  which part holds what, and names CalibrationOfShiftedHeightPartII only there (C8).

## Scope

**What this part owns.** Three layers as filed (C1), the closing comparison, and G1–G3.

1. *The lens* (1.1–1.2).
   - 1.1 covers the following in a length category at any scale:
     - relative ranks of images through kernels, (a);
     - the cross multiplication along roll images of a free object, (b);
     - midpoint convexity of dim(W ⊔ ·) along a chain L ≥ f(L) ≥ f(f(L)) with the defect
       D(f(W), W ⊔ f(f(L))), (c);
     - its lattice form G2, (d).
   - 1.2 covers the following for a station z, a slot s, an internal prime p and a depth i:
     - the vertical lens Λ_i = Y/K_i, with Y = Y(s, p, canon), K_i = range powY(s, p, canon, i), and
       its projection π_i;
     - VL_i(U) = π_i(paint(s, p, canon)(U)) with dim VL_i(U) = D(P(U), K_i), and joint legality;
     - for p in the menu, monotonicity, the endpoints, and the join bound.
2. *Lengths and the monotony in the depth* (2.3–2.4).
   - 2.3: under the six standing hypotheses at depth e, the following hold:
     - dim VL_e(U) =ₐ τ(e)·hl_s(U) for stable U, and dim Λ_e =ₐ τ(e)·res ν_s;
     - the two upper bounds for D(VL_e(U), VL_e(V)), the lower bound for nested stable U ≤ V, and
       the exact Lipschitz bound;
     - transport of ⊆ₐ[g] and ≡ₐ[g];
     - the exact Corollary dim Λ_e = τ(e)·res ν_s, as 2.3(g).
   - 2.4 covers:
     - the standing hypotheses at smaller depths and additivity of τ, (a);
     - the ratio lemma, (b);
     - the theorem τ(e)·D(VL_i(U), VL_i(V)) ≤ₐ τ(i)·D(VL_e(U), VL_e(V)) for stable U, V and i ≤ e,
       (c);
     - the maximum principle, (d);
     - the chord inequality up to a precision for any additive weight, G1 as (e).
3. *Flags* (3.5).
   - VL_i(F) = (π_i)_*(red_(s,p,canon)(F)) and its cuts.
   - The definitions: stable cut by cut, the non-negligible lens, the band ratio R_band(s).
   - The size of a non-negligible lens and its volume unit; the volume unit of X(s).
   - The two dominations: by a thicker lens with constant 1, and by the slot with constant R_band(s).
   - Both orders, 3.5(g); every valid mode, G3 as 3.5(h).
4. *Relation to the manuscript* (3.6): comparisons only (C7, C8).

**What it leaves to others** (cited, never restated; ids by C2).
- From the HyperfiniteLengthCategories parts:
  - R_G, val, res, scales, moderate and tiny, ≼ and ≤ₐ at a precision, and legal maps of R_G:
    HyperfiniteLengthCategoriesPartII;
  - legality: HyperfiniteLengthCategories 4.9–4.10;
  - length categories, D, images, preimages, kernels, rank–nullity, quotients:
    HyperfiniteLengthCategoriesPartIII;
  - flags, cuts, cut maps and fitting: HyperfiniteLengthCategoriesPartIV;
  - the volume unit: HyperfiniteLengthCategoriesPartVI 3.10.
- From the station roadmaps:
  - rolling actions, free bars, depth, slots, Mod and Good, sized views and ⊆ₐ[g]: the
    RestrictionSpacesOfStations parts;
  - live slots, fare, modes, X(s), Y(s, p, m), rad, ver, radY, powY and factories:
    RestrictionSpacesOfStationsPartII;
  - stations: RestrictionToSynchronizedIntervals §4.12(c);
  - maxima of legal sequences: RestrictionToSynchronizedIntervalsPartIII §1.7(c);
  - the flight calculus and dim range powY: RestrictionToSynchronizedIntervalsPartVI §1.10(c), (d).
- From the other roadmaps:
  - horizontal length, stability and scalar actions: HorizontalLengthAndPrimeStencils;
  - vertical-lens models, the fee and the station models: HorizontalLengthAndPrimeStencilsPartII
    2.7, 2.8, 2.11, 2.12;
  - slot bundles, home and paint, with the C5 addition: SlotBundlesOfStations;
  - weak curves, soundness and the station curve: InternalWeakCurves and its PartII;
  - f_*, domination with its normalising lemma, and the reduction of flags on a slot:
    GaugeChangeByExchange.

**Not here.** The later topics of C10. The fee itself (HorizontalLengthAndPrimeStencilsPartII
2.8(5)), which 2.3(a) only reads on Λ_e. The two-slot node Lens(s, t, p) and its readings. Frobenius
reindexing and equivariance of the lens (GaugeChangeByExchangePartIII).

## Final targets

Ids by C1; hypotheses as filed. Locators: the filed section and the OAI26lib declaration (C7). The
standing hypotheses at depth e for (g, s, p) are the following:
- g ≤ u, Mod_g(s), and p is in the menu;
- log p and fare(p, e) are moderate at g;
- n is below the horizon.

τ(i) = res fare(p, i), γ = res v(g), and ≤ₐ, =ₐ without index are at γ.

1. **Monotony in the depth (2.4(c); filed §4(c); Pas/Delta/Convex.lean, leak_ratio).** Under the
   standing hypotheses at depth e, for i ≤ e and U, V ≤ X(s) stable at (s, g):
   τ(e)·D(VL_i(U), VL_i(V)) ≤ₐ τ(i)·D(VL_e(U), VL_e(V)). This holds at i = 0, where both sides
   vanish.
2. **Domination by a thicker lens (3.5(d); filed §5(d); Pas/Delta/Engrave.lean, Vaulted.toward).**
   - Hypotheses: X, Y are flags on X(s) stable cut by cut at (s, g); i ≤ j; the lens is
     non-negligible at g at depths i and j.
   - Conclusion: (VL_i(X), VL_i(Y)) is dominated by (VL_j(X), VL_j(Y)) with constant 1 at g
     (GaugeChangeByExchange 2.7(a)).
3. **Domination by the slot (3.5(f); filed §5(f); Vaulted.contract).**
   - Hypotheses: X, Y as in target 2, and the lens at depth i non-negligible at g.
   - Conclusion: (VL_i(X), VL_i(Y)) is dominated by (X, Y) with constant R_band(s) = res(b_s/a_s) at
     g, where 1 ≤ R_band(s) ≤ 2 and u_(X(s)) = res μ_s.
   - With 3.5(g), targets 2 and 3 hold in both orders. So GaugeChangeByExchange 2.7(b) bounds nd,
     nd², nd₁, ntail and nowe of the lens images by those of the thicker lens, or by R_band(s) or
     √R_band(s) times those on the slot.
4. **Lengths on the lens (2.3; filed §3; Pas/Delta/Measure.lean).** Under the standing hypotheses
   at e:
   - (a) dim VL_e(U) =ₐ τ(e)·hl_s(U) for stable U;
   - (b) dim Λ_e =ₐ τ(e)·res ν_s, and exactly so by (g);
   - (c) D(VL_e(U), VL_e(V)) ≤ₐ τ(e)·(hl_s(U ⊔ V) − hl_s(V)) ≤ τ(e)·res(1/a_s)·D(U, V) for stable U,
     V;
   - (d) τ(e)·res(1/b_s)·(dim V − dim U) ≤ₐ dim VL_e(V) − dim VL_e(U) for stable U ≤ V;
   - (e) the exact bound D(VL_e(U), VL_e(V)) ≤ (τ(e) + res θ)·res(1/a_s)·D(U, V) for all U, V, with
     θ = t_s·log p;
   - (f) VL_e keeps ⊆ₐ[g] and ≡ₐ[g].
5. **Midpoint convexity with a defect (1.1(c); filed §1(c); Pas/Delta/Depth.lean, dim_convex).**
   In a length category at any scale, for f : X → X and L, M, R, W ≤ X with M ≤ L, f(L) = M and
   f(M) = R: dim(W ⊔ M) + dim(W ⊔ M) ≤ dim(W ⊔ L) + dim(W ⊔ R) + D(f(W), W ⊔ R). With 1.1(a)–(b)
   (dim_image_eq_leak, leak_image_split, leak_roll_eq, leak_roll_ratio, bar_leak_ratio).
6. **The maximum principle (2.4(d); filed §4; the private lemma maximum of Convex.lean).**
   - Setting: any scale G, a precision K ∈ R_G, a legal F : ℕˢ → R_G, and e ∈ ℕˢ with e below
     the horizon up to standard powers.
   - Hypotheses: F(k + a) + F(k + a) ≤ₐ_K F(a) + F(k + (k + a)) whenever k + (k + a) ≤ e;
     F(0) ≤ₐ_K 0; F(e) ≤ₐ_K 0.
   - Conclusion: F(i) ≤ₐ_K 0 for every i ≤ e.

General statements beside the filed ones (principle 3). The filed forms stay final targets as
filed.

- **G1. The chord inequality up to a precision, for any additive weight (2.4(e)).**
  - Setting: at any scale G, let K, e and the horizon condition be as in target 6. Let ψ : ℕˢ → R_G
    be legal with ψ(0) = 0 and ψ(k + a) + ψ(k + a) ≤ₐ_K ψ(a) + ψ(k + (k + a)) whenever
    k + (k + a) ≤ e. Let w : ℕˢ → R_G be legal with w(0) = 0 and
    w(k + a) + w(k + a) = w(a) + w(k + (k + a)) whenever k + (k + a) ≤ e, 0 ≤ w(e) and w(e) ≼_K 1.
  - Conclusion: w(e)·ψ(i) ≤ₐ_K w(i)·ψ(e) for every i ≤ e.
  - Route: the filed route of 2.4(b) with w in place of τ. Apply target 6 to
    Φ(x) = w(e)·ψ(x) − w(x)·ψ(e), which is legal and vanishes at 0 and e. Its midpoint inequality is
    that of ψ times w(e), using 0 ≤ w(e) ≼_K 1 (HyperfiniteLengthCategoriesPartII 1.1(b)), minus the
    midpoint identity of w times ψ(e).
  - The filed 2.4(b) is the case w(x) = τ(min(x, e)) at K = γ. Its midpoint identity on [0, e] is
    2.4(a), and its size conditions come from the standing hypotheses.
  - Nothing in G1 refers to stations, slots or primes. It is the library form of "the chord
    inequality for legal sequences up to a precision" that the filing says this entry adds.
  - Status T1.
- **G2. Midpoint convexity with a defect in a lattice (1.1(d)).**
  - Setting: let L be a lattice, Γ an ordered additive commutative group and val : L → Γ monotone
    and submodular (val(a ⊔ b) + val(a ⊓ b) ≤ val(a) + val(b)). Put rel(a, b) = val(a ⊔ b) − val(b).
    Let f : L → L preserve binary joins and satisfy rel(f(a), f(b)) ≤ rel(a, b) for all a, b.
  - Conclusion: if M ≤ L₀, f(L₀) = M and f(M) = R, then for every W:
    val(W ⊔ M) + val(W ⊔ M) ≤ val(W ⊔ L₀) + val(W ⊔ R) + rel(f(W), W ⊔ R).
  - Route: the filed route of 1.1(c), with the triangle inequality of rel. That inequality follows
    from submodularity at (a ⊔ b, b ⊔ c) and monotonicity. For isotone valuations it is
    ContinuousRankLatticesAndFiltrationsPartIII §2.1(d), with §2.1(b) for the form of rel, read in Γ
    by HyperfiniteLengthCategoriesPartIII 0.21.
  - The filed 1.1(c) is the instance on the subobjects of X. There, dim is modular
    (HyperfiniteLengthCategoriesPartIII 3.9(c)), images preserve joins (3.12(b)), maps do not
    increase D (3.14(b)), and D(U, V) = dim(U ⊔ V) − dim V.
  - G2 is the acceptance test (C9). Status T1.
- **G3. Every valid mode (3.5(h)).**
  - Definitions: 1.2(a)–(b) ask nothing of the mode. For every mode m, put Λ^m_i = Y(s, p, m)/range
    powY(s, p, m, i) with its projection, VL^m_i(U) = π^m_i(paint(s, p, m)(U)) and
    VL^m_i(F) = (π^m_i)_*(red_(s,p,m)(F)).
  - Conclusion: for a valid mode m (RestrictionSpacesOfStationsPartII 1.6(a)), the following hold
    with canon replaced by m and θ by θ_m = t_s·log p·flag(m):
    - 1.2(c), 2.3(a)–(g) and 2.4(a)–(c);
    - 3.5(a)–(g), with its volume units.
  - Route: the filed routes, with these inputs at m:
    - paint(s, p, m) is a vertical-lens model for valid m (HorizontalLengthAndPrimeStencilsPartII
      2.12);
    - red at p of home(s, m) is monotone with both endpoints, by the route of 1.2(c) at m
      (InternalWeakCurves 1.4(5), (7), (a) and 3.13, InternalWeakCurvesPartII 2.9 and 2.12);
    - dim range powY(s, p, m, e) = B·res μ_s − res(fare(p, e)·ν_s) for valid m and d-moderate load
      (RestrictionToSynchronizedIntervalsPartVI §1.10(d), with twist(m, e) valid by
      RestrictionSpacesOfStationsPartII §1.6(b)), so dim Λ^m_e = τ(e)·res ν_s;
    - the cuts of red_(s,p,m) (GaugeChangeByExchange 4.13(a)).
  - The collection fixes canon. GaugeChangeByExchangePartIII forms quotients by p^e at landings of
    any mode, so the mode is a parameter the family uses.
  - Status T1.

## Suppliers

**Earlier in the merge order** (ids by C2; citation form by C3).
- *ContinuousRankLatticesAndFiltrationsPartIII* (pull request #7443; ORDER.txt line 7): §2.1(b), (d),
  for G2 only.
- *HyperfiniteLengthCategoriesPartII* (accepted design; line 528): 1.1(a), (b), 1.2(a)–(d), 2.6(a),
  (b), 2.7(a)–(c).
- *HyperfiniteLengthCategories* (accepted design; line 530): 4.9(c), (d), 4.10(b).
- *HyperfiniteLengthCategoriesPartIII* (accepted design; line 531): 0.21 (G2), 2.4, 2.6(b), (e),
  2.8(b), 3.9(b), (c), 3.12(b)–(d), 3.13(a), 3.14(a), (b).
- *HyperfiniteLengthCategoriesPartIV* (accepted design; line 532): 1.2, 1.3(a), (d), 4.12(a).
- *HyperfiniteLengthCategoriesPartVI* (accepted design; line 534): 3.10.
- *RestrictionSpacesOfStations* (pull request #9131; line 625): §§1.5(b), 1.6(a), (b), 1.7(c), 2.8,
  2.9(a), (b), 2.10(d), 3.12, 3.12(c).
- *RestrictionSpacesOfStationsPartII* (pull request #9230; line 636): §§1.1(b), (c), 1.2(a), (c),
  (d), 1.4(a), (b), 1.6(a), (b), 2.7, 3.16(a), (b).
- *RestrictionToSynchronizedIntervals* (pull request #9486; line 644): §4.12(c).
- *RestrictionToSynchronizedIntervalsPartIII* (pull request #9483; line 658): §1.7(c).
- *RestrictionToSynchronizedIntervalsPartVI* (pull request #9546; line 661): §1.10(c), (d).

**On the board, not yet in ORDER.txt** (this roadmap must follow each of them).
- *GaugeChangeByExchange* (triage merged; DESIGN #48066 blocked): 1.1(a), 2.7(a), (b), (d), the
  opening of 3.11, 3.12(b) (in the comparison of 3.5(b)), 4.13, 4.13(a).
- *HorizontalLengthAndPrimeStencils* (triage; DESIGN #47802 blocked): 2.2(b), 2.2(c)(3), 2.2(h),
  3.3(a), (b), (c), (d)(4).
- *HorizontalLengthAndPrimeStencilsPartII* (triage; DESIGN #47807 blocked): 2.7, 2.7(2), 2.7(5), 2.8,
  2.8(5), 2.11, 2.12. Its brief lists this target among its consumers.
- *SlotBundlesOfStations* (triage; DESIGN #45331 blocked): 3.13, 3.14(c), with the addition of C5.
- *InternalWeakCurves* (triage; DESIGN #43396 blocked): 1.3(3), (6), 1.4(5), (7), (a), 3.13.
- *InternalWeakCurvesPartII* (triage; DESIGN #43399 blocked): 2.9, 2.12.

**Additions.**
- One addition is asked: the legality of S(s, x, M), home and paint, for SlotBundlesOfStations 3.13
  and 3.14(c) (C5).
- I searched for it before recording it. I read that roadmap's brief, which lists the restated
  declarations of Square/STA/Slot.lean and Paint.lean without legal_slot, legal_home or legal_paint.
  I grepped its filing for "legal", with no hit on S, home or paint. I also searched the other
  briefs, and HorizontalLengthAndPrimeStencilsPartII 2.12 states models, not legality of the
  families.
- No other addition is needed. Every other clause the filed routes use exists where cited, with the
  content used (report §3).

**Compared only** (no dependency, C8): the six Tau Ceti and Mathlib names of C7;
StabilityCriterionForTranslationsPartII; the manuscript M1.

## Consumers

- *GaugeChangeByExchangePartIII* (#47618) cites filed §§2(a), (b), 5(a), 6(a), that is 1.2(a), (b),
  3.5(a), 3.6(a). It uses Λ_e, π_e and VL_e(F), and compares its quotient at a landing with Λ_e. It
  restates none of them.
- No other open target or design cites this part. I searched issue bodies for
  "GaugeChangeByExchangePartII", "GaugeChangeByExchange and its PartII" and "vertical lens", and the
  board's packages for the name and the short form.
- The family's end goals (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing) are reached through
  later parts. They are named in the Summary only.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  December 19, 2026 edition (M1), paper.pdf in the authors' repository openai/math at commit 25d68c0.
  - Licence: Apache-2.0, `author-page`, certified, read through the sources service.
  - Machine-written, not refereed. Used for comparisons only, with the locators of C7.
- **OAI26lib.** The collection's Lean library in the same repository
  (lean/OAI/NumberTheory/RankCircuits).
  - Files: Pas/Delta/{Depth, Vault, Measure, Convex, Engrave}.lean and Square/STA/{Slot,
    Paint}.lean, read at commit 25d68c0 through the sources service (keyed by
    Pas/Delta/Depth.lean).
  - Licence: Apache-2.0, `author-page`, certified.
  - Cited by folder, file and declaration; nothing was built.
- The pinned Mathlib and Tau Ceti, for the Comparison of 2.4 (names verified, C7) and for G2's
  statement (C9).

Both keys are the family's (GaugeChangeByExchange and HorizontalLengthAndPrimeStencilsPartII use
them). They are recorded in `packages/GaugeChangeByExchangePartII/sources.toml` (`sources check`:
0 problems). No text is missing, and no `needs-references.toml` request is made.

## Risks

- **Every supplier but six is board-only, and most of those are blocked.**
  - The HyperfiniteLengthCategories parts are accepted designs without roadmap pull requests.
  - GaugeChangeByExchange, both HorizontalLengthAndPrimeStencils parts, SlotBundlesOfStations and
    both InternalWeakCurves parts are blocked designs.
  - The design waits for them. An id may move when a supplier design lands: InternalWeakCurvesPartII
    may fall back to 2.1–2.6 (C2, C3).
- **The addition to SlotBundlesOfStations (C5).** If that design does not take it, the fallback
  1.2(d) applies. Part I's 4.13 rests on the same fact, so the two designs must cite one owner.
- **T2 inputs.** 2.3 takes its model from HorizontalLengthAndPrimeStencilsPartII 2.12 (T2, the
  Lean's steps through the station's pages and slot bundles), and 1.2 takes the T2 legality of C5.
  A change there moves 2.3–3.5.
- **The precision bookkeeping.** 2.3–3.5 translate relations at v(g) into relations at γ = res v(g)
  (the precision argument of 2.3) and back. The standing hypothesis "n below the horizon" enters
  only through the size bound e ≼ 1 relative to the horizon in 2.4(b). Dropping either in the design
  breaks 2.4(b)–(c).
- **Name collisions** (C4) are many. Three sit inside one argument: H in 2.4(b), P beside
  HorizontalLengthAndPrimeStencilsPartII's P, and the letters of 1.1(b) against the station's.
- **The acceptance test is G2 alone** (C9). The headlines are about objects not in the pins.
- **Sources** are readable and legal (Apache-2.0, the authors' repository) but machine-written and
  unrefereed. Every filed route was re-derived (report §5), and the manuscript enters only in 3.6.
