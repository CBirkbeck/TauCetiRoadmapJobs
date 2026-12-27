Verdict: design
Name: GaugeChangeByExchange
Base: none
Owner: none

# Gauge change by exchange, Part I: images and preimages of flags, the exchange of two flags along a flag on the product and its loss of degree, squared distances by layers, and the passage from cuts to flags on a slot

Filed as board issue #47419. The filed text (`packages/GaugeChangeByExchange/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design
to the corrections and conventions C1–C11 and the general targets G1–G3 below. The report
(`reports/TARGET-GaugeChangeByExchange.md`) records the searches and the checks of the filed
mathematics. Every route I checked holds; no filed statement is false as written.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | this roadmap | target #47419 |
| II | GaugeChangeByExchangePartII | target #47576, available; the vertical lens of a slot at a prime |
| III | GaugeChangeByExchangePartIII | target #47618, available; local families reindexed by Frobenius, equivariance of the lens |

**Why `design`.** This entry opens a new roadmap and continues none. Its objects are new: the image
f_*F of a flag along a surjective map and the preimage f^*H along an injective map, the exchange
(ex₁, ex₂) of two flags along a flag on the product of their objects, its loss of degree on a pair of
bundles of a weak curve, the layer density λ of (X, f, Y) with the squared one-sided distance sq_f,
domination of normalised relative ranks, rounding at a pick that minimises a stress, crisp grains and
fee profiles bounded above, the passage lemmas from cuts of moderate profile value to lifts, stability
in integrated leakage, and the flag-level comparison of corrected and raw degrees on a slot. It builds
on the flag calculus of HyperfiniteLengthCategoriesPartIV and PartVI, the products of flags of
ClippedMotionOfFlags, the degrees of flags and the clamp of InterpolationByReferenceFlags and its
PartIII, the weak curves of InternalWeakCurves, and the station roadmaps up to
SpecializationToCommonQuotientsPartIII. A Part II verdict would need a base continued in its own
direction; none is. The filing calls itself Part I of a family whose Parts II and III are filed
(table above).

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests, with the board's packages and
with the pinned Mathlib and Tau Ceti (report, §§2–4).
- *The two later parts and two other targets cite this one* by filed ids and restate none of it:
  GaugeChangeByExchangePartII (§§1(a), 7(a), (b), (d), the head of §11, 12(b), 13, 13(a)),
  GaugeChangeByExchangePartIII (§§1(a), (b), the head of §11, 13), StabilityCriterionForTranslations
  (§§1(a), (b), 12(b)) and its PartII (§§1(a), (b), 13(a), (b)). They are consumers.
- *Nearest neighbours plan other objects.* CalibrationOfShiftedHeightPartII §8 (submitted triage,
  board PR #48052) defines carrying a point by approximate graph transport through an automorphism and
  a flag Z near the indicator of its graph; this part proves estimates on exchanges along such Z and
  only compares with §8 (C9). Neither cites the other. ClippedMotionOfFlags (submitted triage, board
  PR #48051) owns X × Y, left and right (its 5.11, 5.12), which this part uses; its §11 already notes
  that left and right are cut maps, and this part's 1.1(c) only records them as inl^* and snd_*.
  MinimalCostLiftsPartII descends cut maps to points of views, not to flags. SpecializationToCommonQuotientsPartIV
  has an "exchange theorem" for banks of slots, another object (C5). RestrictionSpacesOfStations,
  SlotBundlesOfStations and SpecializationToCommonQuotientsPartII own the cut-level notions that 3.11–4.14
  lift to flags.
- *The collection's files are restated nowhere else.* No package, triage, open roadmap pull request
  or board issue other than this one restates Assembly/{Maps, Indicator, ExchangeGate, Exchange,
  ExchangeCost}, Pas/{Pond, PondLayer, PondView}, Pas/Delta/Spill, WFlags/{Buffered, Crisp, Pass,
  Ceiling, CoatGap, Transit, Settle, Home}, Weave/Settled or SQ/API. InterpolationByReferenceFlags'
  brief records that this target restates the WFlags files and Weave/Settled, disjointly from its own;
  StabilityCriterionForTranslations only locates Weave/Settled.
- *No roadmap, pull request, package or library* has images or preimages of flags along maps, an
  exchange of flags, layer densities or squared distances by layers, stress-minimising picks,
  integrated leakage or fee profiles in this sense (searches in the report, §§3–4).

## Corrections and conventions (binding)

- **C1. Section ids.** The family convention (HyperfiniteLengthCategories I–VI,
  InterpolationByReferenceFlags, RestrictionSpacesOfStations, SlotBundlesOfStations) is "item L.k =
  filed §k, clause letters and numbers kept":
  - Layer 1 (the exchange): 1.1–1.4; Layer 2 (squared distances by layers): 2.5–2.7; Layer 3 (from
    cuts to flags): 3.8–3.12; Layer 4 (reduction and flight on a slot): 4.13–4.14. So filed §3(a)(2)
    is 1.3(a)(2), §9(d)(3) is 3.9(d)(3), §11(e)(3) is 3.11(e)(3), §14(d) is 4.14(d).
  - Filed §15 (comparison with the manuscript, no statement) becomes a closing section "Relation to
    the manuscript" with no status and no lines of needs; if a check asks for an id, 5.15.
  - New clauses take fresh letters that collide with no filed one: G1 is 1.3(g) and 1.4(e); G3 is
    3.12(f). G2 is a reading convention and adds no id.
  - Four consumers cite these ids (Consumers); renumbering would break them. The Conventions carry the
    table filed §k ↦ L.k once.
- **C2. Supplier ids.** Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`. Each listed
  clause exists, with the content the filed route uses, at the open heads or in the board's designs
  and briefs (report, §3).

  | Filed | Cite as |
  | --- | --- |
  | HLC I §9 | HyperfiniteLengthCategories 4.9 |
  | HLC II §§1(a), 1–6, 6(c), 12(b) | HyperfiniteLengthCategoriesPartII 1.1(a); 1.1, 1.2, 1.4, 2.5, 2.6 (the design has no 1.3); 2.6(c); 4.12(b) |
  | HLC III §§4, 9(b), (c), 10(b), 12(a)–(d), 13(a), (c), 14(b) | HyperfiniteLengthCategoriesPartIII 2.4, 3.9(b), (c), 3.10(b), 3.12(a)–(d), 3.13(a), (c), 3.14(b); graphs of maps 3.11–3.12 |
  | HLC IV §§2, 3(a), (c), 4(d), (e), 5(c)–(f), 6(a), (b), 7(a), (c), 8(d), 10(a), (c), (d), 11(a), (b), (d), 12(a)–(c) | HyperfiniteLengthCategoriesPartIV 1.2, 1.3(a), (c), 1.4(d), (e), 2.5(c)–(f), 2.6(a), (b), 2.7(a), (c), 3.8(d), 3.10(a), (c), (d), 3.11(a), (b), (d), 4.12(a)–(c) |
  | HLC VI §§1, 2(b), 5(a), 9(b), (c), 10(a)–(c) | HyperfiniteLengthCategoriesPartVI 1.1, 1.2(b), 2.5(a), 3.9(b), (c), 3.10(a)–(c) |
  | RFL I Notation, §§1(b)(3), 2(a), (c)(4), 4(b), 6(3)–(5), 7(3) | InterpolationByReferenceFlags Notation, 1.1(b)(3), 1.2(a), (c)(4), 1.4(b), 2.6(3)–(5), 2.7(3) |
  | RFL III §§2(b)–(c), 3(a), 5, 5(b)(2) | InterpolationByReferenceFlagsPartIII 1.2(b)–(c), 2.3(a), 3.5, 3.5(b)(2) |
  | CMF I §§11, 11(a)–(d)(2), 12(a), (c), (e) | ClippedMotionOfFlags 5.11, 5.11(a)–(d)(2), 5.12(a), (c), (e) |
  | IWC I §§3, 4, 6, 6(c), 13, 15(b), 16(b), 19, 21 | InternalWeakCurves 1.3 (with 1.3(4)), 1.4, 2.6, 2.6(c), 3.13, 3.15(b), 3.16(b), 4.19, 4.21 |
  | IWC II §12 | InternalWeakCurvesPartII 2.12 |
  | EGF I §10(a), (c), (d) | ExtractionOfGaussianFlags §3.10(a), (c), (d) |
  | RSI I §§7(a), 8, 8(b), (c), 12(c) | RestrictionToSynchronizedIntervals §§3.7(a), 3.8, 3.8(b), (c), 4.12(c) |
  | RSS I §§5(b), 6, 6(a), (b), 7(b), (c), 12 | RestrictionSpacesOfStations §§1.5(b), 1.6, 1.6(a), (b), 1.7(b), (c), 3.12 |
  | RSS II §§1(c), 2(a)–(c), 6, 7, 10, 16(b) | RestrictionSpacesOfStationsPartII §§1.1(c), 1.2(a)–(c), 1.6, 2.7, 3.10, 3.16(b) |
  | RSS III §§2(a), (c), 6(b), and its Scope on place data | RestrictionSpacesOfStationsPartIII §§1.2(a), (c), 1.6(b) |
  | SBS §§13, 13(d), 14(c), 15(e), 17(b), 19(c), 22(d) | SlotBundlesOfStations 3.13, 3.13(d), 3.14(c), 4.15(e), 4.17(b), 4.19(c), 4.22(d) |
  | HPS I §3(a) | HorizontalLengthAndPrimeStencils 3.3(a) |
  | SCQ I §§1(g), 2(b), 2(f)(iii), (vi) | SpecializationToCommonQuotients 1.1(g), 2.2(b), 2.2(f)(iii), (vi) |
  | SCQ II §§1(a), 1(d), 1(e)(iv)–(vi), 2(f), 2(g)(ii), 2(h)(i), 3, 3(i)–(iii); "SCQ II §3 (the consequence without Passage)" in §11(e)(2) | SpecializationToCommonQuotientsPartII 1.1, 1.4, 1.5(iv)–(vi), 2.6, 2.7(ii), 2.8(i), 3.1, 3.1(i)–(iii); the consequence without Passage is 1.5(iv), (vi), as the SpecializationToCommonQuotientsPartIII brief fixes (its C3) |
  | SCQ III §4(b), (c) | SpecializationToCommonQuotientsPartIII 4.2, 4.3 |
  | LocalDifferentsThroughEmbeddings §8(b) | LocalDifferentsThroughEmbeddings §3.8(b) |

  The ids of the board-only suppliers are those their briefs and designs fix (InternalWeakCurves,
  SlotBundlesOfStations, HorizontalLengthAndPrimeStencils, the SpecializationToCommonQuotients parts
  and ClippedMotionOfFlags have briefs only); recheck them when those designs land.
- **C3. Citation form at the time of triage.** On 2026-12-27 these suppliers are board packages only,
  with no roadmap pull request: HyperfiniteLengthCategories and its PartII, PartIII, PartIV, PartVI;
  InterpolationByReferenceFlags and its PartIII; ClippedMotionOfFlags; InternalWeakCurves and its
  PartII; SlotBundlesOfStations; HorizontalLengthAndPrimeStencils; SpecializationToCommonQuotients and
  its PartII, PartIII. These have open pull requests: RestrictionSpacesOfStations (#9131), its PartII
  (#9230) and PartIII (#9112), ExtractionOfGaussianFlags (#9330), RestrictionToSynchronizedIntervals
  (#9486), LocalDifferentsThroughEmbeddings (#9539). The section check refuses a signed citation of a
  board-only name and then reads none of its bare ids: cite board-only suppliers in the bare form
  (`InternalWeakCurves 3.16`) on every line of needs and in every Dependencies paragraph, and sign the
  others (`RestrictionSpacesOfStationsPartII §2.7`). Pick one form per supplier and never mix them
  within a README. Recheck each round, since supplier pull requests open.
- **C4. The estimate P is P(1/2), and setups may be bare (G2).** The filing says that a fixture
  contains "the hypothesis P (SCQ II §1(a))". It is P(1/2) of RankAndOrderOfVanishing §4.1 (open pull
  request #7620), as the SpecializationToCommonQuotientsPartII brief fixes (its C1): write P(1/2),
  never bare P and never "RankAndOrderOfVanishing §5". No proof of this part uses it (report, §5). G2
  states which items hold for bare setups.
- **C5. One symbol, one meaning.** The filing reuses letters and words; fix each once in Conventions:
  - *u* is a subobject in 1.2 and 1.3(a)(1), an isomorphism in 1.3(a)(2)–(3), (c), (f) and 1.4, an
    endomorphism in 3.8–3.12, a station scale in 3.11–4.14, and u_V the volume unit; 1.3(a) uses two
    of these meanings at once. Rename the subobject of 1.2–1.3(a)(1) (e.g. c) and keep u for the
    isomorphism, or the reverse.
  - *d* is the shift of drop_d(F, x) and of the stress (3.8–3.10), the station scale (3.11–4.14), the
    distance d(X, Y) (2.5–2.7) and the clipped degree d(a; U) (3.11–3.12). Rename the shift (e.g. δ).
  - *k* is the radius of the exchange (1.3–1.4), a setup (3.11–4.14) and a speed of a weak curve;
    *f* is a map (1.1, 2.5–2.7) and a setup scale (3.11–3.12); *g* is a map in 1.1 and a scale from 2.6
    on; *W* is an object (1.1–2.7), a scale (3.10–3.12) and 𝒲 a weak curve; *h* is a legal function
    (1.2) and a roof scale (1.4); *p* is a precision (2.6–2.7), a pick (3.8–3.9) and an internal prime
    (4.13–4.14); *s* is a grain (3.8–3.9) and a slot (3.11–4.14); *q* is a scale (3.10(c), 3.12(e)) and
    the marked prime of z (4.14); *σ* is the piece σ_x (2.5(a)) and a scale (3.9(d)(3), 3.10(c));
    *B* is a function (3.10) and subobjects B, B′ (1.3(a)); *E* is the flag of 1.3(b) and a flag on U
    in 3.8(d); *r* is a roof scale, a box and a window end.
  - *Route* is the predicate Route(s, M, N, A) of SlotBundlesOfStations 4.19(c) and the heading of
    every route paragraph; write the predicate with its arguments always.
  - *pass*: "X passes through f to Y" (HyperfiniteLengthCategoriesPartIV 3.11(d)), Passage
    (SpecializationToCommonQuotientsPartII 3.1), PassagePlus (SpecializationToCommonQuotientsPartIII
    4.3) and the passage of 3.10 are four things; name the last "the passage from cuts to flags".
  - *stable*: "stable at (s, g)" (HorizontalLengthAndPrimeStencils 3.3(a)) is a property of a
    subobject; "stable in integrated leakage" (3.12(b)) is a property of a flag (the library's
    SettledFor). *drop* is not the drop of precision of MinimalCostLiftsPartII §3. *exchange* is not
    the exchange theorem of SpecializationToCommonQuotientsPartIV 1.2(iv). *fee profile* is any map
    Sub V → R_G, not the fee of a bundle (InternalWeakCurves 4.19), as the filing says.
  - *clamp_r(Y, X)* (InterpolationByReferenceFlagsPartIII 3.5, about a flag) is not clamp(X, a, b) of
    HyperfiniteLengthCategoriesPartIV 1.4(d) (between constants). D(U, U′) is the leakage that other
    roadmaps of the family write leak(U, U′); say so once.
- **C6. Instances are cited, not proved again.**
  - 1.1(a): legality, monotonicity, fixing 0 and const_a and commuting with shift and scale are
    HyperfiniteLengthCategoriesPartIV 1.3(a) and 1.4(d) for the two cut maps; state the cut maps and
    cite those clauses.
  - 1.2 recovers the Checks on indicators of HyperfiniteLengthCategoriesPartIV 2.6, 2.7 and 3.10, as
    filed; 1.4(a) is 1.2 for U ↦ d_a(U).
  - 2.5(d) needs no hypothesis on boxes: every pair of flags on V has a common G-moderate box
    (HyperfiniteLengthCategoriesPartIV 1.2, 4.12(a)). State it for every pair of flags on V and choose
    the box in the route.
  - 4.13: SlotBundlesOfStations 3.13 defines S(s, x, M) for every slot (the section bundle for slots
    that are not live), so home(s, m) = S(s, 0, const m) and red_(s,p,m) are defined for every slot
    from 3.13; 3.14(c) enters only in 4.13(b), for live s, as filed.
- **C7. Statuses.** As filed: 1.1–1.4 definitions and T1; 2.5 definitions and T1; 2.6 T1; 2.7
  definition and T1; 3.8, 3.9 definitions and T1; 3.10 T1; 3.11(a) T1, (b)–(e) T2; 3.12 definition,
  (a) T1, (c)–(e) T2; 4.13 definition and T1; 4.14 T2; the Relation section has no status. The three
  sentences without a declaration (the last of 1.1(c), the Check of 3.12(b), the remark of
  1.3(a)(1)) keep the filed roles. "Given Passage" and "given PassagePlus" mark hypotheses, as in the
  Lean (class arguments); the place data of 4.14 is the class of LocalDifferentsThroughEmbeddings
  §3.8(b). A cited statement keeps its owner's status. G3 discharges the two hypotheses.
- **C8. Locators.**
  - M1 (manifest key OAI26BSD) is cited by printed number and printed page; printed pages equal page
    positions. The pages: Definition 5.13, p. 317; Proposition 5.14, p. 318, and the passage of
    §5.3.4 that the filing compares with (scaled heights of grid cuts; the cut of least height in each gap), p. 326;
    Proposition 6.16, p. 373; Definition 6.27, p. 381; Lemma 6.33, p. 389, its proof pp. 389–390;
    Proposition 7.7, p. 421; the paragraph on the poles of two factors of equal whole
    degree, p. 480; Definition 7.48 with the cut formulas and the contraction after it, p. 482. M1's
    reference [34] is OAI26TSF, whose §7.3.6 is on p. 138. The filed "l." numbers are lines of the
    filer's own text and never appear in the roadmap.
  - The library (key OAI26lib, openai/math at commit 25d68c0) is cited by folder, file and
    declaration name (push, pull, gate, kernel, projection, Exchange.fst_eq, dg_exchange_iso, stain,
    pondSq, chordSq, Spill, bulge, stress, Buffered, Crisp, Ceiling, pass_window, pass_buffer,
    SettledFor, dyHome, slot_br, …). File:line pairs are not used; every filed Source line lands on
    its declaration (report, §5).
  - The Mathlib and Tau Ceti names of the Classification of 2.5 exist at the pins under the filed
    names: `MeasureTheory.lintegral_rpow_eq_lintegral_meas_lt_mul`,
    `TauCeti.intervalIntegral.integral_max_sub_zero_pow`, `TauCeti.ofReal_rpow_eq_lintegral_mul_ofReal_sub`,
    `TauCeti.lintegral_edist_rpow_eq`.
- **C9. Comparisons stay comparisons.** The Classification of 2.5 (the pinned layer cake identities
  and QuadraticDistanceLattices §6(a)–(b)), the Relation of 2.6 (InterpolationByReferenceFlags 2.7(3);
  add HyperfiniteLengthCategoriesPartVI 2.7(f), the exact comparison of tail² from owe across two
  arenas, which is the nearest stated relative of 2.6(c)) and the Relation to the manuscript
  (CalibrationOfShiftedHeightPartII §8; M1) compare and assert no identification. QuadraticDistanceLattices
  and CalibrationOfShiftedHeightPartII are no dependency of this part: name them only in comparison
  prose, never on a line of needs, in a Dependencies paragraph or on a line that contains the word
  "supplier" (the dependency check reads such lines as edges).
- **C10. Suggested.lean.** The carriers of 1.1–4.14 (ℝˢ, R_G and scales, length categories and Sub V,
  flags, weak curves and bundles, stations, fixtures and setups) come from board roadmaps and are not in
  the pinned Mathlib or Tau Ceti; those headlines cannot be stated at the pins. What can: the module
  form of G1(i)–(ii) (any ring R, R-modules M, N, a linear map f : M →ₗ[R] N, submodules A, A′ of M and
  B ≤ B′ of N), with Mathlib's `Submodule.prod`, `LinearMap.graph`, `LinearMap.inl`, `LinearMap.snd`,
  `Submodule.comap` and `Submodule.map`; neither identity is in the pinned Mathlib or Tau Ceti
  (searched). The design states these two with `sorry`, imports only the Mathlib modules they need,
  and says in the README why nothing else is stated.
- **C11. The family as the board has it.** The filed Scope lists the topics of the whole family:
  the exchange and its loss of degree, squared distances by layers and the passage from cuts (this
  part); the vertical lens of a slot and relative ranks across depths (Part II); Frobenius on
  embeddings, local families and the equivariance of the lens (Part III); and binomial matrices on two
  blocks, hypotheses on motion and integer shifts, staircase flags with a lower bound on the degree of
  the exchanging flag, the choice of a prime for comparison, gauge change by approximate transport
  (CalibrationOfShiftedHeightPartII §§8, 10), direct sums and a uniform cost bound on strips, which no
  filed part holds yet. Those later topics are out of this part's Scope and out of its lines of needs;
  the Summary says which part holds what, and that the later topics are not yet filed.

## Scope

**What this part owns.** Four layers as filed (C1), the closing comparison, and G1–G3.
1. *The exchange* (1.1–1.4).
   - 1.1: f_*F (cuts f(F_t)) for surjective f and f^*H (cuts f⁻¹(H_t)) for injective f, as cut maps;
     their laws for passing, composites, ⊔ and ⊓, sums, over, d₁, leak_f and moves; left and right of
     a flag on V × W as inl^* and snd_*.
   - 1.2: indicator flags: lift(1_u, h) = h(u) − h(⊥), tr, pair with a flag, meets, over.
   - 1.3: the three cut identities; E(X, Y, Z; k), ex₁, ex₂; the exchange along a graph as two clamps;
     the radius, distance and graph-approximation bounds; G1 (any map).
   - 1.4: the loss of degree under the exchange, along a graph, and for transported differences of
     degrees; G1's degree bound for any map.
2. *Squared distances by layers* (2.5–2.7): the piece σ_x; the layer density and sq_f; the code
   formula; sq = tail²; projection to views and vanishing outside the moderate region; comparison of
   sq_f across two categories cut by cut at a precision; domination of normalised relative ranks with
   its consequences for ntail, nd, nowe, nd₁, the root lemma and the normalising lemma.
3. *From cuts to flags* (3.8–3.12): drop and stress, picks minimising the stress and their rounding
   bounds; crisp grains and fee profiles bounded above; the passage theorems on a window, for flags
   and only at stable cuts; ceilings and gaps of clipped degrees on a slot (3.11); stability in
   integrated leakage and the comparison of the corrected and raw degrees of a flag on a slot (3.12),
   with G3.
4. *Reduction and flight on a slot* (4.13–4.14): the reduction red_(s,p,m) of a flag on X(s) and its
   cuts; flights at base and coat and the budget of a branch map between corrected slot bundles.
5. *Relation to the manuscript* (filed §15): comparisons only (C8, C9).

**What it leaves to others** (cited, never restated; ids by C2):
- grains, flags, cut maps, +, shift, scale, moves, pieces, lifts, tr, over, d₁, leak_f, frames, codes,
  moment, pair, passing, fitting, charts: HyperfiniteLengthCategoriesPartIV; arenas, views, project,
  read, d, owe, tail, volume units and the normalised functionals: HyperfiniteLengthCategoriesPartVI;
  length categories, Sub V, D, maps, images, preimages, graphs, products: HyperfiniteLengthCategoriesPartIII;
  R_G, scales, moderate and tiny, √, residue sums: HyperfiniteLengthCategoriesPartII; legality:
  HyperfiniteLengthCategories 4.9;
- X × Y, left, right and degrees on a product of bundles: ClippedMotionOfFlags 5.11–5.12;
- dg_a, interleaving, reductions of flags: InterpolationByReferenceFlags 1.2, 2.6, 1.4(b); windows,
  threshold integrals, the clamp: InterpolationByReferenceFlagsPartIII 1.2, 2.3, 3.5;
- weak curves, bundles, products, clipped degrees, volumes, poles, grading, shrinking, budgets:
  InternalWeakCurves; the curve of a station is graded: InternalWeakCurvesPartII 2.12;
- cells, picks, rounding, meshes: ExtractionOfGaussianFlags §3.10; compactness, mass floors, stations:
  RestrictionToSynchronizedIntervals §§3.7, 3.8, 4.12;
- slots, ⊆ₐ[g], fares, matrices, modes, X(s), rad, ver, br, the flight page: the RestrictionSpacesOfStations
  parts; slot bundles, home, paint, tax, twists, Route, branch budgets: SlotBundlesOfStations; stable
  subobjects: HorizontalLengthAndPrimeStencils 3.3(a);
- corrections, fixtures, setups, base, coat, body, Passage, PassagePlus and their proofs: the
  SpecializationToCommonQuotients parts; the class of place data: LocalDifferentsThroughEmbeddings §3.8(b).

**Not here:** the later topics of C11; the approximate graph transport of
CalibrationOfShiftedHeightPartII §8 (compared only); the cut-level comparison of corrected and raw
degrees (SpecializationToCommonQuotientsPartIII 4.3), which 3.12 lifts to flags.

## Final targets

Ids by C1; hypotheses as filed. Locators: filed section and OAI26lib declaration (C8).

1. **The exchange and its bounds (1.3; filed §3; Assembly/Exchange.lean, ExchangeGate.lean).** For
   flags X on V, Y on W, Z on V × W and G-moderate k: E(X, Y, Z; k) = (shift(X, −2k) × shift(Y, −k)) +
   scale(Z, 2k), ex₁ = shift(left E, k), ex₂ = right E, legal and monotone. (c) For an isomorphism
   u : V → W and k > 0, ex₁(X, Y, 1_(graph u); k) = clamp_k(X, move_(u⁻¹)Y) and ex₂ = clamp_k(Y, move_u X).
   (d) For k ≥ 0 and Z within [0, 1], ex₁ is k-interleaved with X and ex₂ with Y. (e) For k ≥ 0,
   d₁(ex₁, ex₁′) + d₁(ex₂, ex₂′) ≤ d₁(X, X′) + d₁(Y, Y′) + 2·res k·d₁(Z, Z′). (f) The two outputs are
   within 2·res k·d₁(Z, 1_(graph u)) of the two clamps in total d₁.
2. **Loss of degree under the exchange (1.4(b); filed §4(b); dg_exchange).** C compact, 𝒲 graded with
   roof ⊥ < r < h < G, bundles a on (V, V′), b on (W, W′), X, Y, Z fitting h, k ≥ 0 h-moderate:
   dg_a(X) + dg_b(Y) ≤ₐ_h dg_a(ex₁) + dg_b(ex₂) + res k·(vol a + vol b − 2·dg_(a×b)(Z)).
3. **Along a graph (1.4(c); filed §4(c); dg_exchange_iso).** For an isomorphism u and k > 0
   h-moderate: dg_a(X) + dg_b(Y) ≤ₐ_h dg_a(clamp_k(X, move_(u⁻¹)Y)) + dg_b(clamp_k(Y, move_u X)) +
   res k·(pole_(a,b)(u) + pole_(b,a)(u⁻¹)); and (1.4(d); dg_relative) for X′ k-interleaved with X,
   |(dg_b(move_u X′) − dg_b(move_u X)) − (dg_a(X′) − dg_a(X))| ≤ₐ_h res k·(pole_(a,b)(u) + pole_(b,a)(u⁻¹)).
4. **Squared distances by layers (2.5–2.7; filed §§5–7; Pas/Pond, PondView, Delta/Spill).**
   sq_f(X, Y) = ∫∫λ for the layer density λ(t, u) = 2·D(f(X_(u+t)), Y_u) (t > 0); sq(X, Y) =
   Σ_i max(res x_i − res y_i, 0)²·m_i in any common frame; sq(X, Y) = tail(X, Y, 0)² and
   sq(X, Y) + sq(Y, X) = d(X, Y)² (2.5(d), for every pair, C6); the comparison 2.6(c) of sq_f across two
   categories from cutwise comparisons of relative ranks at a precision p; and 2.7(b): domination with
   constant c at g gives ntail², ntail, nowe and, both ways, nd², nd, nd₁ bounded at g by c or √c times
   the comparison values.
5. **The passage from cuts to flags (3.10; filed §10; WFlags/Pass.lean).** For φ bounded above at g
   and lift(F, φ) g-moderate: (a) on a window [l, r], a legal B with W-moderate positive part that is
   ≤ₐ_g 0 wherever φ(F_x) is W-moderate has ∫_(l,r] B ≤ₐ_g 0; (b) the same for lift(F, B) with B on
   subobjects, B(⊥), B(⊤) g-tiny; (c) it suffices to know B(F_x) ≤ₐ_g 0 at the cuts that are also
   σ-almost invariant under every endomorphism of q-tiny integrated leakage (dim V g-moderate,
   g ≤ W ≤ σ < q ≤ G).
6. **Corrected and raw degrees of a flag on a slot (3.12(e); filed §12(e); dg_via_stable,
   dg_of_stable, dg_strong).** Given Passage and PassagePlus, for a setup k over a station z, s good at
   f, x f-moderate, F on X(s) fitting f with dg_r(F) f-moderate and a scale q with Ω < q ≤ G: if F is
   stable in integrated leakage at (s, q), then dg_c(F) =ₐ_f dg_r(F); likewise if every cut of F that is
   Ω-almost invariant under all endomorphisms of q-tiny integrated leakage is stable at (s, Ω), in
   particular if every cut is stable at (s, Ω). With 3.12(c), (d) (stability and the upper comparison
   from an f-moderate corrected degree).
7. **The branch budget between corrected slots (4.14(d); filed §14(d); slot_br).** Given place data,
   for a setup, u-moderate s, x, y, ready M, N, OkB A with x + htB A ≤ₐ_u y and Route(s, M, N, A):
   br(s, A) has budget 6·tax(s) at u from S^c(s, x, M) to S^c(s, y, N).

General statements beside the filed ones (principle 3); the filed forms stay final targets as filed.

- **G1 (the exchange along the graph of any map; 1.3(g) and 1.4(e)).** Let f : V → W be any map of C
  and graph f ≤ V × W its graph (HyperfiniteLengthCategoriesPartIII 3.11–3.12).
  (i) For A, A′ ≤ V and B ≤ B′ ≤ W: inl⁻¹((A × B) ⊔ ((A′ × B′) ⊓ graph f)) = A ⊔ (f⁻¹(B) ⊓ A′).
  (ii) For A, A′ ≤ V and any B, B′ ≤ W: snd((A × B) ⊔ ((A′ × B′) ⊓ graph f)) = B ⊔ (f(A′) ⊓ B′).
  (iii) For G-moderate k > 0, the cuts at t of ex₁(X, Y, 1_(graph f); k) and ex₂(X, Y, 1_(graph f); k)
  are X_(t+k) ⊔ (f⁻¹(Y_t) ⊓ X_(t−k)) and Y_(t+k) ⊔ (f(X_t) ⊓ Y_(t−k)).
  (iv) Under the hypotheses of 1.4(b) with Z = 1_(graph f) and k > 0: dg_a(X) + dg_b(Y) ≤ₐ_h
  dg_a(ex₁) + dg_b(ex₂) + res k·(2·pole_(a,b)(f) + vol b − vol a).
  Route: the filed element computation of 1.3(a)(2)–(3) uses only that the pairs (a, f(a)) form the
  graph; the collection's `kernel` and `projection` (Assembly/ExchangeGate.lean) are stated for an
  isomorphism and use invertibility only to rewrite the preimage as the image under the inverse.
  (iii) is the filed route of 1.3(c) with (i)–(ii). (iv) is 1.4(b) at Z = 1_(graph f) with 1.4(a) and
  pole_(a,b)(f) = vol a − d_(a×b)(graph f) (InternalWeakCurves 2.6): the bracket equals
  2·pole_(a,b)(f) + vol b − vol a exactly. For an isomorphism, (i)–(iii) are 1.3(a)(2)–(3) and 1.3(c),
  and (iv) gives 1.4(c) by InternalWeakCurves 3.16(b). Status T1. The module form of (i)–(ii) is the
  acceptance test (C10).
- **G2 (bare setups; reading convention, no new id).** As in SpecializationToCommonQuotientsPartII's
  G1, a bare fixture or setup is one without the clause P(1/2) (C4). 3.11(b), 3.11(e)(1)–(2) and
  4.14(a)–(d) hold for every bare fixture or setup with the filed routes (their suppliers are
  SpecializationToCommonQuotientsPartII 1.4, 1.5, 2.7, 2.8 and the station roadmaps, none of which uses
  P(1/2)); the filed forms follow by forgetting P(1/2). The items that take Passage or PassagePlus keep
  the filed quantification over setups, as SpecializationToCommonQuotientsPartII keeps it for Passage.
  The Conventions say once which items read "setup" as "bare setup".
- **G3 (the slot comparison without class hypotheses; 3.12(f)).** SpecializationToCommonQuotientsPartIII
  4.2 and 4.3 prove Passage and PassagePlus for every station and every setup. Hence 3.11(c),
  3.11(e)(3) and 3.12(c)–(e) hold for every setup with no hypothesis beyond those of the items. Status
  T1 from those items and SpecializationToCommonQuotientsPartIII 4.2, 4.3, at their statuses. The
  consumers then need not carry two class arguments that are theorems.

## Suppliers

**On the board, earlier in the merge order than this roadmap** (ids by C2; citation form by C3).
- *HyperfiniteLengthCategories* (accepted design; ORDER.txt line 530): 4.9 (legality).
- *HyperfiniteLengthCategoriesPartII* (accepted design; line 528): 1.1(a), 1.1, 1.2, 1.4, 2.5, 2.6 (≼, ≤ₐ, =ₐ,
  scales, moderate, tiny, R_G, val, res), 2.6(c) (√), 4.12(b) (residue sums).
- *HyperfiniteLengthCategoriesPartIII* (accepted design; line 531): 2.4, 3.9(b), (c), 3.10(b),
  3.11–3.12, 3.12(a)–(d), 3.13(a), (c), 3.14(b) (length categories, elements, products, graphs, images,
  preimages, rank–nullity, injective and surjective maps, isomorphisms, D).
- *HyperfiniteLengthCategoriesPartIV* (accepted design; line 532): 1.2, 1.3(a), (c), 1.4(d), (e),
  2.5(c)–(f), 2.6(a), (b), 2.7(a), (c), 3.8(d), 3.10(a), (c), (d), 3.11(a), (b), (d), 4.12(a)–(c).
- *HyperfiniteLengthCategoriesPartVI* (accepted design; line 534): 1.1, 1.2(b), 2.5(a), 3.9(b), (c),
  3.10(a)–(c); 2.7(f) in a Relation only.
- *RestrictionSpacesOfStations* (pull request #9131; line 625): §§1.5(b), 1.6, 1.6(a), (b), 1.7(b), (c),
  3.12.
- *ExtractionOfGaussianFlags* (pull request #9330; line 627): §3.10(a), (c), (d).
- *RestrictionSpacesOfStationsPartII* (pull request #9230; line 636): §§1.1(c), 1.2(a)–(c), 1.6, 2.7,
  3.10, 3.16(b).
- *RestrictionSpacesOfStationsPartIII* (pull request #9112; line 637): §§1.2(a), (c), 1.6(b).
- *LocalDifferentsThroughEmbeddings* (pull request #9539; line 638): §3.8(b) (the class of place data).
- *RestrictionToSynchronizedIntervals* (pull request #9486; line 644): §§3.7(a), 3.8(b), (c), 4.12(c).

**On the board, not yet in ORDER.txt** (this roadmap must follow each of them):
- *InterpolationByReferenceFlags* (triage; DESIGN #47862 blocked): Notation, 1.1(b)(3), 1.2(a), (c)(4),
  1.4(b), 2.6(3)–(5); 2.7(3) in a Relation only.
- *InterpolationByReferenceFlagsPartIII* (triage; DESIGN #47929 blocked): 1.2(b)–(c), 2.3(a), 3.5,
  3.5(b)(2).
- *ClippedMotionOfFlags* (triage submitted, board PR #48051): 5.11(a)–(d)(2), 5.12(a), (c), (e).
- *InternalWeakCurves* (triage; DESIGN #43396 blocked): 1.3, 1.3(4), 1.4, 2.6, 2.6(c), 3.13, 3.15(b),
  3.16(b), 4.19, 4.21.
- *InternalWeakCurvesPartII* (triage; DESIGN #43399 blocked): 2.12.
- *SlotBundlesOfStations* (triage; DESIGN #45331 blocked): 3.13, 3.13(d), 3.14(c), 4.15(e), 4.17(b),
  4.19(c), 4.22(d).
- *HorizontalLengthAndPrimeStencils* (triage; DESIGN #47802 blocked): 3.3(a).
- *SpecializationToCommonQuotients* (triage; DESIGN #47856 blocked): 1.1(g), 2.2(b), 2.2(f)(iii), (vi).
- *SpecializationToCommonQuotientsPartII* (triage; DESIGN #47855 blocked): 1.1, 1.4, 1.5(iv)–(vi), 2.6,
  2.7(ii), 2.8(i), 3.1, 3.1(i)–(iii).
- *SpecializationToCommonQuotientsPartIII* (triage; DESIGN #47884 blocked): 4.2, 4.3 (its brief lists
  this target among its consumers).

**Named in the Conventions only:** RankAndOrderOfVanishing §4.1 (pull request #7620; P(1/2), C4); no
section of this part imports it.

**No additions are asked of any supplier.** The filing asks for none, and every cited clause exists
(report, §3).

**Compared only** (no dependency, C9): CalibrationOfShiftedHeightPartII §8 (triage submitted, board PR
#48052); QuadraticDistanceLattices §6(a)–(b) (DESIGN #47316 blocked); in the pinned libraries,
`MeasureTheory.lintegral_rpow_eq_lintegral_meas_lt_mul` (`Mathlib/Analysis/SpecialFunctions/Pow/Integral.lean`),
`TauCeti.intervalIntegral.integral_max_sub_zero_pow`
(`TauCeti/MeasureTheory/Integral/IntervalIntegral/PositivePart.lean`),
`TauCeti.ofReal_rpow_eq_lintegral_mul_ofReal_sub` and `TauCeti.lintegral_edist_rpow_eq`
(`TauCeti/MeasureTheory/Integral/LayerCake.lean`). None of them states a filed clause; the libraries
have no length categories, flags of this kind or ℝˢ.

## Consumers

Filed targets that cite this part by its filed ids (C1):
- GaugeChangeByExchangePartII (#47576): §1(a) (f_*F), §7(a), (b), (d) (domination and its
  consequences, the normalising lemma), the head of §11 (the station setting), §12(b) (stability in
  integrated leakage), §13, §13(a) (reduction of flags on a slot, for every slot).
- GaugeChangeByExchangePartIII (#47618): §1(a), (b) (images of flags and their laws), the head of §11,
  §13.
- StabilityCriterionForTranslations (#47513): §1(a), (b), §12(b) (both clauses of stability in
  integrated leakage, for general radial views and families of endomorphisms).
- StabilityCriterionForTranslationsPartII (#47628): §1(a), (b) (f_*, composites, moves as pushes),
  §13(a), (b).

No other open target or design cites it (searched by name, short form and title). The family's end
goals (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing) are reached through later parts and are out
of Scope and out of the lines of needs.

## Sources

- **OAI26BSD** — OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  December 19, 2026 edition (M1), paper.pdf in the authors' repository openai/math at commit 25d68c0.
  Apache-2.0, `author-page`, certified, read through the sources service. Machine-written, not
  refereed; comparisons only, with the locators of C8.
- **OAI26lib** — the collection's Lean library in the same repository (lean/OAI/NumberTheory/RankCircuits),
  the 19 files of C8, all read at commit 25d68c0 through the sources service (keyed by
  Assembly/Exchange.lean). Apache-2.0, `author-page`, certified. Locators by folder, file and
  declaration; nothing built.
- **OAI26TSF** — OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, December 19, 2026 edition, same repository; M1's reference [34]; §7.3.6 (p. 138), named
  only where M1 points to it. Apache-2.0, `author-page`, certified.
- The pinned Mathlib and Tau Ceti for the comparisons of C9 (names verified at the pins).

All are recorded in `packages/GaugeChangeByExchange/sources.toml`; no text is missing, and no
`needs-references.toml` request is made.

## Risks

- **Every supplier but six is board-only, and most of those are blocked.** HyperfiniteLengthCategories
  I–VI are accepted designs without roadmap pull requests; InterpolationByReferenceFlags and its PartIII,
  InternalWeakCurves and its PartII, SlotBundlesOfStations, HorizontalLengthAndPrimeStencils and the
  three SpecializationToCommonQuotients parts are blocked designs; ClippedMotionOfFlags has a submitted
  triage only. The design waits for them, and an id may move when a supplier design lands (C2, C3).
- **Layer 3's slot items and Layer 4 are T2.** Their routes name the collection's steps and rest on
  the station roadmaps' T2 clauses (SpecializationToCommonQuotientsPartII 1.5, 2.6–2.8, 3.1;
  SlotBundlesOfStations 4.17, 4.19, 4.22; RestrictionSpacesOfStationsPartII 3.10). A change in any of
  them moves these items.
- **Name collisions** (C5) are many and two sit inside one statement (u in 1.3(a); d in 3.10(c)
  beside the station scale d); an unrenamed letter makes 1.3 or 3.10 ambiguous.
- **The acceptance test is thin.** Only G1's module form can be stated at the pins (C10).
- **Sources** are readable and legal (Apache-2.0, the authors' repository) but machine-written and
  unrefereed; every filed route was checked independently (report, §5), and the manuscript enters only
  in comparisons.
- **Comparison-only roadmaps as false edges.** A line naming CalibrationOfShiftedHeightPartII or
  QuadraticDistanceLattices together with the word "supplier", or on a line of needs, would add a
  dependency that does not exist (C9).
