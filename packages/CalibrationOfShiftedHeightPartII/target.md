Verdict: part-ii
Name: CalibrationOfShiftedHeightPartII
Base: CalibrationOfShiftedHeight
Owner: none

## Scope

This is Part II of the roadmap CalibrationOfShiftedHeight, filed as board issue #47029. The filed text
(`packages/CalibrationOfShiftedHeightPartII/filed.md`) is the specification, and the design reads all
of it. This brief records the verdict and binds the design to the conventions C1–C10 and the general
targets G1–G3 below. The report (`reports/TARGET-CalibrationOfShiftedHeightPartII.md`) records the
searches, the locator checks and the hand checks of the filed routes. The filed routes check out, and
no filed statement is false as written.

Filed clause labels keep their parentheses in this brief: (C1)–(C5) of 1.4 (compatibility),
(G1)–(G4) of 2.8 (graph transport), (R1)–(R6) of the base's 2.6, (F1)–(F6) and (D1)–(D12) of the
suppliers. The bare labels C1–C10 and G1–G3 are this brief's own.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | CalibrationOfShiftedHeight | target #46787 triaged `design` (brief on board main); DESIGN #48012 blocked |
| II | CalibrationOfShiftedHeightPartII | this target, #47029 |
| later | palettes with a family of isometric charts | named in both filed scopes; not filed |

**Why `part-ii`.** The two filings carry the same scope sentence, and this entry starts where Part I
stops. It is written in Part I's terms and cites Part I by section:
- Part I's Notation and 1.1 (x ⊴ a), used in 2.8 (graph transport);
- 1.2(b), (c), (c)(iii) (panels pan_n, internal points, standard parts of σ_r), used in 3.9;
- 2.5 (test data, approximation within (D, H), recovery at H, penalized lower bounds), used in 3.11;
- 2.6 with (R4) and (R5) (the calibration hypotheses), compared in 3.11(a);
- 3.12(a) (the internal bands B*(x, l)), used in 3.10(c);
- the section "Relation to the manuscript", items (1) and (2), in the relation section here.

The three conditions of 3.10–3.12 are the inputs under which the collection derives the shifted
bounds that Part I calibrates. Part I cites nothing of this part (its brief, "No merge"), so the
supply runs one way. Part I's brief already names this target as its next part.

Layer 1 (filed §§1–5) rests on IndexBoundsOnSubquotientsPartII, SimultaneousTranslatedFlagsPartIV,
RestrictionSpacesOfStationsPartII–III and SimultaneousVerticalRestriction, not on Part I. It stays here.
Layer 3 needs it (3.9–3.11 use the glide and the mast of 1.5), and GaugeChangeByExchangePartIII
already cites it here. It is no second owner:
- IndexBoundsOnSubquotientsPartII owns representation data, diagonal actions and tuned pairs (its
  2.6–2.7);
- SimultaneousTranslatedFlagsPartIV owns the Galois families, ρ_T, μ_T, π_T and gl_T (its 1.1–2.6);
- this part owns integral matrix representations, the cold and hot data built from them, tuned
  triples and the compatibility of a map on Galois families.

**No merge.** I compared the target object by object with every open target and design on the board.
- *CalibrationOfShiftedHeight* (DESIGN #48012) is the base. Its content is disjoint (calibration
  hypotheses, strips, gears, layouts).
- *InterpolationByReferenceFlagsPartIII* (DESIGN #47929, brief on board main) owns the clamp of a flag
  about a flag (its 3.5). Its general target G1 (its 0.8) also owns the clamp cl_ρ and the Huber
  penalty in every pair-law cone, hence at arena points. Filed §6 here defines the same clamp for
  arena points.
  - The overlap is the definition and two laws: the order bounds and the contraction for d at equal
    centres.
  - The truncated hinge, the truncated L¹ distance, their laws, the contraction of the clamp for the
    truncated distance, the tail identity and the d₁ bounds of filed §6 are not in that part.
  - So this part is that part's consumer, as its brief (R3) asks, and C8 makes it cite 0.8. That
    part's subject (windows, threshold integrals, the recoil inequality) is another theory, so there
    is nothing to merge.
- *GaugeChangeByExchange* I–III (#47419, #47576, #47618) are consumers (Consumers).
  - Part III cites filed §§1, 2, 4, 5 and restates other files of the same folder (Tint, Table,
    Deck, Depth, Hot, Across, Land, Taxi, Caravan). Its datum b_D (its §6(c)), built from an action
    at a prime, is in its own words "another construction" than the hot datum of 1.2.
  - Part I compares §8. The roadmap's scope sentence plans, in a part not yet filed, "change of
    gauge by approximate transport of points under automorphisms" citing filed §§8, 10. That is the
    proof of the transport condition, a consumer.
- *ClippedMotionOfFlags* I–III (#47030, #47379, #47492) cite filed §6(b) and §7. They are consumers.
- *Suppliers that restate neighbouring files.* SimultaneousTranslatedFlagsPartIV and
  SimultaneousVerticalRestriction restate Pas/Cockpit/Pilot (the pilots). SimultaneousTranslatedFlagsPartVI
  (brief merged by board PR #48029) owns legal families of outputs with (F1)–(F6) and states no law of
  an output. InterpolationByReferenceFlags owns dg_a and the height on the bundle globalSec (its 1.2,
  3.11(a)); its brief records filed §7 here as later and not cited. None restates the thirteen files
  of this part.
- *Homonyms only.* InterpolationByReferenceFlagsPartVI notes "trio" (filed §4 here) as a homonym of
  its own trios. PointInsertionForFlagsPartVI notes the word "coupon" (Assembly/Coupon here).

**Not a duplicate.** Main, the 557 open roadmap pull requests and the pinned Mathlib and Tau Ceti own
none of the following objects (report, "Ownership"):
- integral matrix representations with the row-height bound, and the cold and hot representation data;
- tuned triples and compatible maps on Galois families;
- the truncated hinge, the truncated L¹ distance and the contraction laws of the clamp;
- the general flag height, approximate graph transport and output families with spectator factors;
- slots of thread size, slack slots and the slot s₀;
- the transport, recovery and existence conditions.

`roadmaps grep` finds no "tuned triple", "truncated hinge", "thread size" or any of the thirteen
Lean files. Mathlib supplies the tools the filing names (Kronecker products, ring homomorphisms,
`SemiconjBy`, `Commute`, positive parts, `Set.projIcc`). Tau Ceti's `TauCeti.huberScore`
(max(−k, min(k, x))) is the clamp at centre 0 on ℝ, a comparison.

**What the roadmap owns.** Four layers and the relation section. The ids are fixed by C1.
- *Layer 0, the truncated hinge, the truncated L¹ distance and the clamp in a pair-law cone* (0.14,
  G1). It needs only suppliers.
- *Layer 1, integral representations of integer matrices at a station and three commuting diagonal
  actions* (1.1–1.5):
  - 1.1, integral matrix representations at a station;
  - 1.2, the cold and the hot representation datum;
  - 1.3, the count of the standard index set, and filings with a frame;
  - 1.4, tuned triples and compatible maps on Galois families;
  - 1.5, the three actions at a live slot of an archive.
- *Layer 2, truncated distances and the clamp at arena points, heights of flags, approximate graph
  transport* (2.6–2.8).
- *Layer 3, the output family with spectator factors, translates and the three conditions*
  (3.9–3.12).
- *Relation to the manuscript*: filed §13, with no status.

The dependencies are:
- Inside Layer 1, 1.2 needs 1.1 and 1.5 needs 1.2 and 1.4. 1.1, 1.3 and 1.4 need only suppliers.
- Layer 2 needs nothing of Layer 1. 2.6 needs 0.14, 2.7 needs only suppliers, and 2.8 needs 2.6.
- In Layer 3, 3.9 needs 1.3–1.5; 3.10 needs 1.5, 2.8 and 3.9; 3.11 needs 2.7, 3.9 and 3.10;
  3.12 needs 1.3.

The filed order of Layers 1 and 2 is not forced, but it is kept: consumers cite the filed numbers.

**Boundaries.** This part does not do the following:
- prove the transport, recovery or existence condition. 3.10–3.12 define them, and nothing here
  assumes or discharges them. Their proofs belong to later work: a later part of
  GaugeChangeByExchange (transport), the later calibration part on palettes and isometric charts
  (recovery), and, for existence, no filed roadmap yet. The design names them in prose only.
- state the arithmetic argument that combines the three conditions (filed §12, last sentences).
  That is prose about the collection, with no status.
- state any statement of the manuscript. Theorem 4.16, Proposition 7.9 and Corollary 7.32 are
  compared, never used.
- restate a law of its suppliers: representation data, gl_T, pilots, outputs, legal families of
  outputs, Passage, the class of place data.

### Corrections and conventions (binding on the design)

- **C1, ids.** Consumers cite this part by filed §k(x) (Consumers). So number the sections `L.k`
  with the filed number k as minor id, keep every clause letter and every numbered definition, and say
  in the Conventions that "§k(x)" in the family's numbering is clause (x) of the section with minor
  id k.

  | filed | id | layer |
  | --- | --- | --- |
  | §§1–5 | 1.1–1.5 | integral representations and three commuting diagonal actions |
  | §§6–8 | 2.6–2.8 | truncated distances, the clamp, heights, graph transport |
  | §§9–12 | 3.9–3.12 | the output family and the three conditions |
  | — | 0.14 | the truncated distances and the clamp in a pair-law cone (G1) |
  | §13 | section "Relation to the manuscript", items (1)–(4) | after Layer 3 |

  - Keep these named parts readable:
    - the two Definitions of 1.2 (cold, hot) and the two Definitions of 1.4, a tuned triple with
      fields (i)–(xi) and compatibility with (C1)–(C5);
    - the clauses (G1)–(G4) of 2.8;
    - the two fields (thread size, slack) of the transport condition, 3.10;
    - the fields (sharp, loose), (recover, ray) and (thread size, prescribed sizes) of 3.11.
  - The filed Notation becomes the Conventions.
  - New clauses take the next free letter and are never inserted between filed clauses: G2 is
    1.3(e) and G3 is 3.9(f) and 3.12(a).
  - If a check refuses a Layer 0, G1 becomes clause 2.6(g), and 2.6 states the pair-law cone form
    first.
  - Never name a layer "Layer 1 (§§1–5)".
- **C2, supplier ids.** The filing cites its suppliers in their families' short numbering. Translate
  each citation once, to these ids. Every id below exists in the supplier's design, brief or pull
  request with the content the filing uses (report, "Supplier ids").

  | Supplier (filed short form) | filed | id |
  | --- | --- | --- |
  | CalibrationOfShiftedHeight (Part I) | Notation; §1; §2(b), (c), (c)(iii); §5; §6 with (R4), (R5); §12(a); §13 (1), (2) | Conventions; 1.1; 1.2(b), (c), (c)(iii); 2.5; 2.6; 3.12(a); "Relation to the manuscript" (1), (2) |
  | HyperfiniteLengthCategories (HLC I) | §5; §7(d); §9(c), (d); §10(a); §11(a), (c) | 2.5; 3.7(d); 4.9(c), (d); 4.10(a); 4.11(a), (c) |
  | HyperfiniteLengthCategoriesPartII | §1; §2(b)–(d); §6; §7(c); §14(a)–(c) | 1.1; 1.2(b)–(d); 2.6; 2.7(c); 5.14(a)–(c) |
  | HyperfiniteLengthCategoriesPartIII | §10; §12(a); §13(c) | 3.10; 3.12(a); 3.13(c) |
  | HyperfiniteLengthCategoriesPartIV | §§2–4; §3(a), (c); §4(d)–(f); §6(d); §7 | 1.2–1.4; 1.3(a), (c); 1.4(d)–(f); 2.6(d); 2.7 |
  | HyperfiniteLengthCategoriesPartVI | §1; §2(b); §5(b), (d), (e); §6(e); §7(a), (c); §10(a); §13(d) | 1.1; 1.2(b); 2.5(b), (d), (e); 2.6(e); 2.7(a), (c); 3.10(a); 4.13(d); in 0.14: 0.17(b), 0.18(b), (d), (e), 0.19(e), 0.20(a), (c) |
  | IndexBoundsOnSubquotients | §11; §14(a), (b) | 3.11; 3.14(a), (b) |
  | IndexBoundsOnSubquotientsPartII | §2; §3(a), (c); §4(c); §5; §6(a); §7(c) | 1.2; 1.3(a), (c); 1.4(c); 2.5; 2.6(a); 2.7(c) |
  | IndexBoundsOnSubquotientsPartIII | §3(b); §19 | 1.3(b); 6.19 (prose of 3.10 only) |
  | RestrictionSpacesOfStations | §4; §5(a); §6(a), (b); §7(c) | §1.4 (Calibrates); §1.5(a); §1.6(a), (b); §1.7(c); rowHt is §1.1 |
  | RestrictionSpacesOfStationsPartII | §1; §2(b), (c); §6; §7; §§9–11; §16(a) | §1.1; §1.2(b), (c); §1.6; §2.7; §§3.9–3.11; §3.16(a) |
  | RestrictionSpacesOfStationsPartIII | §4(a); §6(a) | §1.4(a); §1.6(a) |
  | RestrictionToSynchronizedIntervals | §12(c); §18 | §4.12(c); §6.18 |
  | RestrictionToSynchronizedIntervalsPartII | §§2, 3(c); §8(e); §10(a); §11(c) | 1.2, 1.3(c); 3.8(e), and 3.8(e′) for G2; 3.10(a); 3.11(c) |
  | SimultaneousVerticalRestriction | §2, (c)–(e), Definition (3); §4(b); §10, Definitions (1)–(3), (5), (a)–(c), (e) | 1.2 likewise; 1.4(b); 2.10 likewise |
  | SimultaneousVerticalRestrictionPartII | §1 Definition (2); §§2–3; §4 Statement (b); §5; §7(4); §17(5); §18 Theorem 2 | 1.1 Definition (2); 1.2–1.3; 1.4 Statement (b); 1.5; 1.7 Definition (4); 3.17 Definition (5); 3.18 Theorem 2 |
  | SimultaneousVerticalRestrictionPartIV | §13(b) | 4.13(b) (prose of 3.12 only) |
  | SimultaneousTranslatedFlagsPartIII | §6 | 3.6 |
  | SimultaneousTranslatedFlagsPartIV | §1; §2 Definitions, (d)–(f); §3(e); §4(c), (e); §6(b)–(g); §10 (2), (4) | 1.1; 1.2 likewise; 1.3(e); 1.4(c), (e); 2.6(b)–(g); "Relation to the manuscript" (2), (4) |
  | SimultaneousTranslatedFlagsPartV | §6 Definition (1) | 2.6 Definition (1) |
  | SimultaneousTranslatedFlagsPartVI | §6 (Definition (2)); §7 Definitions (1), (2) | 3.6 Definition (2); 3.7 Definitions (1), (2) |
  | SpecializationToCommonQuotientsPartII | §2(f); §3 | 2.6; 3.1 |
  | SpecializationToCommonQuotientsPartIII | §4(b), (c) | 4.2, 4.3 (prose only) |
  | InterpolationByReferenceFlags | §2; §11(a) | 1.2; 3.11(a) |
  | InterpolationByReferenceFlagsPartIII | §§4, 5 | 3.4, 3.5; and 0.8 (C8) |
  | InternalWeakCurves | §3 item (4); §6(c) | 1.3 item (4); 2.6(c) |
  | MinimalCostLiftsPartII | §2(c), (d) | 1.2(c), (d) |
  | GeometryOfPositiveForms | §1(b); §6 | §1(b); §6 (filed ids, frozen by its brief) |
  | GeometryOfPositiveFormsPartII | §1 | §1 (filed ids) |
  | ExtractionOfGaussianFlags | §9(b) | §2.9(b) |
  | LocalDifferentsThroughEmbeddings | §8(b) | §3.8(b); §3.8(g) for G3 |
  | EllipticCurveEnvironments | §1(b); §12; §13(c) | §1.1(b); §4.12; §4.13(c) |
  | RankAndOrderOfVanishing | "§5" | §4.1, as P(1/2) (C6) |

  - "SimultaneousVerticalRestriction §§2, 10, likewise" means the filed clause letters and numbered
    definitions, unchanged, under 1.2 and 2.10.
  - In the filing's prose, "RFL III ... (§§4, 5), compared in §6" means compared in this part's §6.
    It is no citation of that part's 4.6.
  - The filed Notation reads GeometryOfPositiveForms §1 (near points) in the collection's universe.
    As that brief's C5 and the base's C2 require, add NonstandardExtensionsAndTransfer §1.14(d) to
    the needs of 3.9.
- **C3, the citation form of board-only suppliers.** Sign only the names with an open roadmap pull
  request on 2026-12-27. These are RestrictionSpacesOfStations (#9131), its PartII (#9230), its
  PartIII (#9112), RestrictionToSynchronizedIntervals (#9486), EllipticCurveEnvironments (#9292),
  ExtractionOfGaussianFlags (#9330), LocalDifferentsThroughEmbeddings (#9539),
  NonstandardExtensionsAndTransfer (#8484) and RankAndOrderOfVanishing (#7620).
  - Every other supplier is a board package only. Cite those in the board's bare form (`Name 2.6`)
    on every Needs line and in every Dependencies paragraph, as the base's brief (C3) does:
    - CalibrationOfShiftedHeight;
    - HyperfiniteLengthCategories and its Parts II–IV, VI;
    - IndexBoundsOnSubquotients and its Parts II–III;
    - RestrictionToSynchronizedIntervalsPartII;
    - SimultaneousVerticalRestriction and its Parts II, IV;
    - SimultaneousTranslatedFlags Parts III–VI;
    - SpecializationToCommonQuotients Parts II–III;
    - InterpolationByReferenceFlags and its PartIII;
    - InternalWeakCurves, MinimalCostLiftsPartII, GeometryOfPositiveForms and its PartII.
  - Never write a board-only name followed by ", Part …", "Theorem" or a similar locator word.
  - Never put an italic *Needs:* label in prose (only on the Needs lines).
  - Recheck each round, since supplier pull requests open.
- **C4, one symbol, one meaning.** The filing reuses letters across its own sections and against its
  suppliers. The Conventions rename each clash once and mention the filed letter.
  - *ρ* is the first map of a representation datum (1.2, 1.4), the root ρ_r′(p, q) = √σ_r′ of
    GeometryOfPositiveFormsPartII (3.9), and the family ρ_T(k) of SimultaneousTranslatedFlagsPartIV
    (1.4–1.5). All three meet in 3.9.
  - *T* is a level with an action (1.4–1.5, 3.9) and the station setting T of
    RestrictionSpacesOfStations §1.7(c), used in the route of 1.2(b) (T⁴ ≺ n).
  - *u* is the scale u of a station (1.1), a real shear target (3.10), a Galois family (1.4) and an
    automorphism (2.8).
  - *P, Q* are integer matrices (1.1–1.4). P is also the effective prime count (1.3, C6). P is a
    panel in W(n_E) (3.11), and Q is GeometryOfPositiveForms' trace functional (3.11(a)), beside
    "QP = 1". Write the trace functional as tr_Q or similar.
  - *c* is the radius of 2.6, the coordinate c of p, the function c : ℝ → ℝ of the slack field
    (3.10) and the map c from filings to concerts (3.12).
  - *a, b* are the radius bounds of 2.6, the coordinates a, b of p, the endpoint a_s of a slot, the
    bundle a of 2.7–2.8 and the representation datum b (1.4).
  - *g, m, y* are the three diagonal actions (1.4). g is also a scale, m a mode and the weight
    m(V), and y the point y_v and *y_0 of GeometryOfPositiveFormsPartII.
  - *δ, ζ* are 1/Q_100000 and 1/Q_50000 (3.10). They are not δ_q of the base's 3.10, the ζ = ±1 of
    its returns, or δ_e of GaugeChangeByExchangePartIII.
  - *W* is Q_1000000000 (IndexBoundsOnSubquotientsPartII 1.3) and W(n_E) is the panel space.
    *Λ* is the standard index set Λ(n, T) and the constant Λ of the tunability route (1.4(b)).
  - *D* is masterN(E) (1.3) and the test data D(s, N, C) (3.11), beside the allowance D of the
    base's 2.5.
  - *K* is K0 = K (1.3) and the factor K ≥ 1 of the field (loose) (3.11).
  - *x* is a Cartesian factor of Spect (1.4–1.5), the wings x₂, x₈ (1.3, 3.9) and the real x of
    shifted recovery (3.11).
  - *Words.*
    - *gap*: gap_c is not the return gap of the base's 3.9, the quadrilateral gaps of
      HyperfiniteLengthCategoriesPartVI 4.13 or the gap bills of RestrictionSpacesOfStationsPartIII.
    - *height*: height_a(X) (2.7) is not ht(P) of matrices (IndexBoundsOnSubquotientsPartII 1.2,
      RestrictionSpacesOfStationsPartII §1.2).
    - *tuned*: a tuned pair (IndexBoundsOnSubquotientsPartII 2.7) is not a tuned triple (1.4).
    - *move*: mv(s, w, p) of 3.9 is move_u of HyperfiniteLengthCategoriesPartIV 1.4(e), not move(u)
      on points (MinimalCostLiftsPartII 1.2(c)).
    - *frame*: a frame of S onto Λ(n, T) (IndexBoundsOnSubquotients 3.14(b)) is not a frame of
      HyperfiniteLengthCategoriesPartIV 3.8 or a frame matrix of GeometryOfPositiveForms. The Lean's
      Cab.frame is the translate trl.
    - *trio*, *coupon*: homonyms of other packages (No merge).
- **C5, locators.** The filed `file:line` Source lines and the filed "l." numbers of build/main.tex
  may not appear in the roadmap.
  - Cite OAI26lib by folder, file and declaration name in plain type, with RC =
    lean/OAI/NumberTheory/RankCircuits and ER = lean/OAI/NumberTheory/EllipticRank. Every declaration
    the filing names stands where it says (report, "Locators").
    - Pas/Cockpit/Hawser: Strand, strandProduct, Hawser, ht, price, FitsSeat, cheap, fits_of_loads,
      full, cold, legal_cold, cold_covers, cold_fueled, flies, hot, legal_hot, hot_covers, hot_fueled.
    - Pas/Cockpit/Manifest: the finiteness instance, cabin_nonempty, cabin_even, log_cabin,
      cabin_mod, Air.long, Air.home, Air.extra.
    - Pas/Cockpit/Archive: Archive.Air, hawser, cold_fueled, Filing.Air, Filing.exists_air.
    - Pas/Cockpit/Trio: Trio, yaw_neg, yaw_sub, gun_eq', gun_mul, move_zero, LoadsRaw.tunable,
      safe_rock, safe_flag, Harmonic, Fits.harmonic_rock, harmonic_flag, harmonic_pivot, Rigged,
      Rigged.trio.
    - Pas/Cockpit/Cold: Archive.helm, legal_helm, helm_seat, gun, mast, yaw, roll, swing with their
      legality, roll_eq, swing_eq, rigged, trio, gun_eq, mast_eq, yaw_eq, gun_hom, mast_hom, yaw_hom.
    - Assembly/Grab: oweCut, gap, grab and their lemmas. Assembly/Height: height, legal_height.
      Assembly/Gauge: Gauge.
    - Assembly/Cab: rankR, dome, ρ, ns_dome, diagonal, dome_shear, ρ_near, y₀, dome_y₀, Cab, ret,
      lamp, glide, move, orbit, their legality, dawn_ret, lamp_shear, lamp_box, move_box, orbit_box,
      glide_zero, move_zero, orbit_zero.
    - Assembly/Post: deskScale, thread, Needle, Limp, aim, aim_zero, phase_aim, rod, frame,
      frame_zero, frame_self, Gauges. Assembly/Boot: needle_exists, strap, boot, boot_spec,
      boot_small, boot_good, Needle.good, Needle.tiny.
    - Assembly/Coupon: couponCap, testCap, voucher, owned, Rent, Coupon, Coupons.
    - ER/Down/Activate: Activate.
    - Located only: Pas/Board/Core, Assembly/Param, Freeze/Label, Torque/Keel/Gauges, Pas/Seam,
      Pas/PFSeam, ER/Down/Guard, MW/Breeze/Coupons, ER/Oscillator/Completion, ER/Down/Test.
  - Cite the manuscript OAI26BSD by printed number and page, read from the running heads:
    - Definition 4.1 (p. 118);
    - Definitions 4.2 and 4.3 and the paragraph after Definition 4.3 (p. 119);
    - Theorem 4.16 (p. 125);
    - Definition 7.8 and Proposition 7.9 (p. 430);
    - Definition 7.31 and Corollary 7.32 (p. 452).
  - Cite the base's relation section as "CalibrationOfShiftedHeight, Relation to the manuscript,
    item (2)", and SimultaneousTranslatedFlagsPartIV's the same way (items (2), (4)), in prose.
- **C6, the estimate P is RankAndOrderOfVanishing 4.1, not "§5".**
  - At the head of #7620, §4.1 defines P(σ). The filed P is P(1/2), and §5 is that roadmap's
    Layer 5. Cite `RankAndOrderOfVanishing §4.1` and write the hypothesis P(1/2), never bare P.
    This is the family's convention (InterpolationByReferenceFlags C2, SpecializationToCommonQuotientsPartII
    C1).
  - P(1/2) is a field of a filing (RestrictionToSynchronizedIntervalsPartII 3.10(a)), so 1.3(d) and G2
    need it. It is "stored and not used", as filed. No statement may import RankAndOrderOfVanishing
    4.1(c) silently.
- **C7, the class of place data.** It is LocalDifferentsThroughEmbeddings §3.8(b).
  - Keep it as filed on 1.3(d), on the Definition of 3.9 with 3.9(a)–(e), and on 3.12.
  - G2 removes it from 1.3(d) by another route, and G3 records the unconditional forms at the instance
    §3.8(g). No statement may discharge the hypothesis silently.
  - This follows SimultaneousTranslatedFlagsPartVI's brief (C4, G3) and the G1 of
    SimultaneousVerticalRestriction and its PartII.
- **C8, the owner of the clamp.** InterpolationByReferenceFlagsPartIII 0.8 (its G1) owns the clamp in
  every pair-law cone. Its cl_ρ(Y, X) = (X ⊓ shift(Y, ρ)) ⊔ shift(Y, −ρ) has the centre first.
  - Define cl_c(X; Y) by citing 0.8: it is 0.8's cl_c(X, Y). Keep the filed formula as a remark
    that the two agree (⊔ is commutative).
  - Cite 0.8(b) for shift(X, −c) ≤ cl_c(X; Y) ≤ shift(X, c) when c ≥ 0 (filed (e) third clause,
    (f) first clause). For c < 0 the lower bound is the first term of the join.
  - Cite 0.8(h) at equal centres for d(cl_c(Z; X), cl_c(Z; Y)) ≤ d(X, Y) (filed (e) second clause).
  - Cite 0.8(g) for the stronger form c·d₁(cl_c(X; Y), Y) ≤ d(X, Y)²/2 of the last clause of (f).
    The filed form stays.
  - The rest of filed §6 is this part's own: tcut, gap, their laws (a)–(d), the contraction of the
    clamp for gap, the shift bound of (f), the two d₁ and d bounds of (f) and the tail identity.
  - If InterpolationByReferenceFlagsPartIII's design drops its G1, define the clamp here as filed and
    say so.
- **C9, statuses.**
  - The filed statuses stand:
    - "definitions and T1" for 1.1, 1.2, 1.4, 1.5, 2.6 and 3.9;
    - T1 for 1.3;
    - "definitions and T1 for legality" for 2.7;
    - definitions for 2.8 and 3.12;
    - "definitions and T1 for legality and (a)–(d)" for 3.10;
    - "definitions and T1 for (a)" for 3.11;
    - no status for the relation section.
  - 2.6 becomes "T1: 0.14 at the points of an object of an arena; legality as filed".
  - The three conditions are propositions here. No statement of this part may assume one or claim
    one, and the design says once where each is proved in the collection, by Source line only.
  - The triage checked by hand: every two-point clause of filed §6 pointwise; 1.3(a), (d); 1.4(a),
    (d); 3.10(c), (d); 3.11(a) (report, "Hand checks"). The design rechecks 1.1, 1.2, 1.5, 3.9 and
    3.10(a) line by line.
- **C10, `Suggested.lean` and Checks.**
  - The carriers of 1.1–3.12 (ℝˢ, R_g and scales, stations, slots, archives, arenas, flags,
    bundles, outputs) are board roadmaps' definitions and are not in the pinned Mathlib or Tau Ceti.
    So the filed forms stay in the README, the module docstring says so, and "How to read the build"
    says so.
  - `Suggested.lean` states, each with `sorry`, only what the pins can state with simple definitions:
    1. G1 (0.14) in the weighted model over ℝ, a pair-law cone by HyperfiniteLengthCategoriesPartVI
       0.17 (Checks): a Fintype A, weights w : A → ℝ with w > 0, points A → ℝ, with owe, tail, d,
       d₁, tcut, gap and cl as weighted sums of the scalar formulas. State the headline clauses
       (e), (f) and the tcut triangle of (d). The design may instead state G1 over a pair-law cone,
       with a local copy of HyperfiniteLengthCategoriesPartVI 0.17 marked as a copy, as
       InterpolationByReferenceFlagsPartIII (C8) does.
    2. Filed 1.3(a) at the standard level: for n : ℕ and a Fintype T, the cardinality of
       ((Fin n × Bool) × Bool) × T × (Fin 12 → Fin (n·n)) is 4·|T|·n²⁵ and even. For n > 0 and T
       nonempty, its logarithm is 25·log n + 2·log 2 + log|T|.
    3. Filed 1.1(a), (e) at the standard level: P ↦ (P.map (Int.castRingHom k)) ⊗ₖ 1 is a unital ring
       homomorphism Matrix S S ℤ →+* Matrix (S × I) (S × I) k (Mathlib `Matrix.add_kronecker`,
       `Matrix.mul_kronecker_mul`, `Matrix.one_kronecker_one`), and Q·P = 1 makes its mulVec
       injective (`Matrix.mulVec_mulVec`, `Matrix.one_mulVec`).
  - Imports: the Mathlib modules used only. No Tau Ceti import is needed. No sorry'd data and no
    `set_option`.
  - Checks the design adds (the filed Checks stay):
    - *Pointwise §6 in the one-point weighted model* (weight 1), x = 3, y = 0, c = 1:
      - tcut_1 = 3 − 2 = 1 = min(3, 1) and gap_1 = 1;
      - cl_1(X; Y) = max(2, min(0, 4)) = 2;
      - d(cl, Y)² = 4 = tail(X, Y, −1)² + tail(Y, X, −1)² = 4 + 0;
      - c·d₁(cl, Y) = 2 ≤ 9 = d(X, Y)², and 0.8(g) gives 2 ≤ 9/2.
    - *Sharpness of (f)* at Z = 0, c = 1, X = 3, Y = −2. The clamped points are 1 and −1:
      - d₁ = 2 = gap_2(X, Y) = min(5, 2);
      - d² = 4 = 2c·gap_2(X, Y);
      - gap_1(1, −1) = 1 = gap_1(X, Y).
    - *1.3(a) at n = 1, |T| = 1*: 1·2·2·1·1 = 4 = 4·1·1²⁵, and log 4 = 25·0 + 2·log 2 + 0.
    - *3.10(c)*: x/2 ≤ 1 − e^{−x} ≤ x at x = 1 reads 0.5 ≤ 0.632… ≤ 1.
    - *3.11(a) at p = (0, 0, θ, 0), r = 1*: Q(pan(p)) = 1, J_1(p) = 1 + θ², L_1(p) = θ². So
      (recover) asks recovery at 1 + θ² at α = 1, and at θ² at α = 0.

## Final targets

**Notation, as filed.**
- ℝˢ, ℤˢ, ℕˢ, internal types and transfer are those of HyperfiniteLengthCategories. Scales,
  moderate and tiny elements, R_g, Q_i and QS_i are those of HyperfiniteLengthCategoriesPartII 1.1,
  1.2, 2.6 and 5.14. x ⊴ a is the base's 1.1.
- A station z (RestrictionToSynchronizedIntervals §4.12(c)) has a field k, lanes L, n > 0 and scales
  u < d (RestrictionSpacesOfStationsPartII §§1.1, 1.2), and satisfies the pages of
  RestrictionSpacesOfStationsPartII §3.16(a).
- An archive z (RestrictionToSynchronizedIntervalsPartII 3.11(c)) has:
  - an environment E with r_E ≥ 1;
  - a filing with Spect;
  - a main station main(z) with lanes Spect ×ᵢ Rest, n of cast W and scale u₀ = QS_200000000;
  - top scale G, gS = QS_1000000, n_E = {0, …, r_E − 1} and r = r_E read in ℝ.
- M, p = (a, b, θ, c), h_p, σ_r, J_r, L_r, λ_r, p^k, s_t and y_v are those of
  GeometryOfPositiveFormsPartII §1. W(n), diagonality and the trace functional are those of
  GeometryOfPositiveForms §6.

**The filed targets** (filed §k(x) = L.k(x); the OAI26lib file in brackets):

1. **1.1, integral matrix representations at a station** (filed §1; Pas/Cockpit/Hawser).
   - *Definition* (seven fields). An integral matrix representation of Mat(S) over an internal
     Galois number field k on an internally finite internal type L of level 0 is a legal map
     Θ : Mat(S) → Mat_L(k). It is additive, multiplicative and unital, its values are OK, and
     rowHt(Θ(P)) ≤ ht(P), with rowHt before the division by n. Θ is a unital ring homomorphism.
   - P fits z if ht(P)/n ≤ v(d).
   - (a) For an internally finite I of level 0, the integer inflation E_I (SimultaneousVerticalRestriction
     1.2, Definition (3)) is such a representation on S ×ᵢ I.
   - (b) ht(Θ(P)) and price(Θ(P)) are ≤ ht(P)/n.
   - (c) If P fits z, Θ(P) is Cheap.
   - (d) For any S of level 0, if Φ is moderate at u and W ≼_v(u) n, every P in the working range
     fits z.
   - (e) If QP = 1, then Θ(P) is Full.
2. **1.2, the cold and the hot representation datum** (filed §2; Pas/Cockpit/Hawser, Archive, Cold).
   - *Definitions.* The cold datum C_Θ(s) on X(s) has ρ(P) = ver(s, Θ(P)) and
     ρ^×(P, Q) = pilot(s, vert Θ(P)). The hot datum H_Θ(s, p, m) on Y(s, p, m) has
     ρ(P) = verY(s, p, m, m, Θ(P)) and ρ^×(P, Q) = pilot_Y(s, p, m, vertical(p, Θ(P))). Both are
     legal.
   - (a) FliesV(s, p, m, m, Θ(P)) for all s, p, m and P.
   - (b) **Headline.** At a live slot, C_Θ(s) represents "P fits z".
   - (c) It is fueled if moreover Φ is moderate at u and W ≼_v(u) n.
   - (d) At a live slot, a menu prime and a mode with M_ok, H_Θ(s, p, m) represents the true
     predicate and is fueled.
   - (e) For an archive, Θ_z = E_Rest is such a representation at main(z) on Spect, and b_z(s) =
     C_(Θ_z)(s) is fueled at every live slot.
3. **1.3, the standard index set and filings with a frame** (filed §3; Pas/Cockpit/Manifest, Archive).
   - (a) |Λ(n, T)|ₕ = 4·|T|ₕ·n²⁵ is even for every n and T.
     - Λ(n, T) is nonempty for n > 0 and T nonempty, and internally finite for T internally finite.
     - With all three, log|Λ(n, T)|ₕ = 25·log n + 2·log 2 + log|T|ₕ.
     - For log|T|ₕ moderate at gS, log|Λ(W_ℕ, T)|ₕ is moderate at gS.
   - (b) For a frame of S onto Λ(W_ℕ, T), the long wings are (i, volLong), i < 12. The tank is
     orthogonal to x₂ = (2, volLong), and x₂ is orthogonal to x₈ = (8, volExtra).
   - (c) A frame of a filing or archive with environment E is a frame of its Spect onto
     Λ(W_ℕ, Pad(E)).
   - (d) **Headline.** Assume the class of place data, Calibrates (RestrictionSpacesOfStations §1.4)
     and P(1/2) (C6). Then for every environment E and every K ∈ ℝˢ with 1 ≤ K ≼ 1 there is a filing
     with environment E, K0 = K and a frame.
4. **1.4, tuned triples and compatible maps** (filed §4; Pas/Cockpit/Trio).
   - *Definition* (eleven fields). Let b be a representation datum and g, m, y diagonal actions.
     (g, m, y) is a tuned triple for b if:
     - (i)–(iii) the pairs of b with g, with m and with y are tuned;
     - (iv)–(vi) the actions are pairwise in amity;
     - (vii) g(k) = y(k)·m(k) on the dial range;
     - (viii)–(x) the three actions are 1 at 0;
     - (xi) y is additive on all steps.
   - (a) On the dial range g(k) = m(k)·y(k) and g(k)g(l) = y(k + l)·m(k)m(l). Also φ^g(x, 0) = 1.
   - *Definition* (five fields). For an archive z, f from the Galois families to Aut(X) is compatible
     with b if:
     - (C1) b is fueled;
     - (C2) f(1) = 1;
     - (C3) f is multiplicative on safe products;
     - (C4) f(u) and f(v) commute for safe u, v;
     - (C5) ρ(P)∘f(u) = f(v)∘ρ(P) for P in the working range, safe u, v and the entry condition.
   - (b) Steps in the dial range are tunable, and ρ_T(k) and unif(μ_T(k)) are safe.
   - (c) If P carries k to l, the entry condition holds for the three pairs of families.
   - (d) **Theorem.** If f is compatible with b, then (f∘ρ_T, f∘unif∘μ_T, f∘π_T) is a tuned triple
     for b.
5. **1.5, the three actions at a live slot** (filed §5; Pas/Cockpit/Cold).
   - *Definitions.*
     - g_s = gl_T(s, ρ_T(·)), m_s = gl_T(s, unif(μ_T(·))) and y_s = gl_T(s, π_T(·)).
     - The synthetic shift φ_s and the glide γ_s are those of IndexBoundsOnSubquotientsPartII 2.7
       for b_z(s) and g_s.
     - All five are legal.
   - (a) At a live slot, u ↦ gl_T(s, u) is compatible with b_z(s).
   - (b) **Headline.** (g_s, m_s, y_s) is a tuned triple for b_z(s).
   - (c) The maps of g_s(k) and m_s(k) on the dial range are br(s, B_T(ρ_T(k))) and
     ver(s, V_T(μ_T(k))). The map of y_s(k) is br(s, B_T(π_T(k))) for every k.
6. **2.6, the truncated hinge, the truncated L¹ distance and the clamp at arena points** (filed §6;
   Assembly/Grab). This is 0.14 (G1) read at the points of an object V of an arena at a scale g,
   with legality as filed:
   - tcut_c(X, Y) = owe(X, Y, 0) − owe(X, Y, −c⁺);
   - gap_c = tcut_c(X, Y) + tcut_c(Y, X);
   - cl_c(X; Y) = shift(X, −c) ⊔ (Y ⊓ shift(X, c)) (C8);
   - clauses (a)–(f) as filed;
   - (e) **Headline:** gap_c(cl_k(Z; X), cl_k(Z; Y)) ≤ gap_c(X, Y) for all c, k, and the clamp
     contracts d;
   - (f) **Headline,** for c ≥ 0: the shift bound, d₁(cl_c(Z; X), cl_c(Z; Y)) ≤ gap_2c(X, Y),
     d² ≤ 2c·gap_2c, the tail identity d(cl_c(X; Y), Y)² = tail(X, Y, −c)² + tail(Y, X, −c)², and
     c·d₁(cl_c(X; Y), Y) ≤ d(X, Y)².
7. **2.7, the height of a flag on a bundle** (filed §7; Assembly/Height). height_a(X) = −dg_a(X)/u_V
   for every weak curve, bundle a on (V, V′) and flag X on V. It is legal when C is compact.
8. **2.8, approximate graph transport** (filed §8; Assembly/Gauge). P is carried to Q within (e, h)
   for a if, for every real κ > 0, some u ∈ Aut(V) and flag Z on V × V satisfy:
   - (G1) gap_κ(u·P, Q) ⊴ e;
   - (G2) Z is within [0, 1];
   - (G3) d₁(Z, 1_Γ(u))/u_V ≺ 1;
   - (G4) −dg_(a×a)(Z)/u_V ⊴ h.
9. **3.9, the output family with spectator factors** (filed §9; Assembly/Cab).
   - (a) The panel facts for r > 0.
   - *Definition.* Given the class of place data: an output family with spectator factors is a
     legal family of outputs (T, 𝒴) with (F1)–(F6) (SimultaneousTranslatedFlagsPartVI 3.7,
     Definition (2)) together with a frame (1.3(c)). It has:
     - out(p) = 𝒴(pan(p)), Y(s, p) and gl(s, w) = γ_s(x₂, const w);
     - mv(s, w, p) = gl(s, w)·Y(s, p) and orb(s, p) = mv(s, θ_p·√a_s, p).
   - (b) These are legal.
   - (c) At near-standard p, out(p) satisfies (D1)–(D12), and Y, mv and orb have box Q_1100.
   - (d) Y(s, p^k) = Y(s, p).
   - (e) At a live slot gl(s, 0) = 1, mv(s, 0, p) = Y(s, p), and orb(s, p) = Y(s, p) when θ_p = 0.
10. **3.10, slots of two classes, s₀, translates and the transport condition** (filed §10;
    Assembly/Post, Boot).
    - *Definitions.*
      - Thread size and slack slots; j_s(u) = drive·ticks(*u·√a_s); R_s(j) = m_s(const j);
        trl(s, u, p) = R_s(j_s(u))·orb(s, *(p^(−u))).
      - The transport condition, with two fields, through 2.8 for β_s = body(s, 0)
        (SpecializationToCommonQuotientsPartII 2.6) of the setup torque(z).
    - (a) j_s(0) = 0. At thread size, θ(a_s, j_s(u)) has standard part u.
    - (b) At a live slot, R_s(0) = 1, trl(s, 0, p) = orb(s, *p) and
      trl(s, θ_p, p) = R_s(j_s(θ_p))·Y(s, *p).
    - (c) Thread-size slots exist, and s₀ with (a, ℓ, t) = (ζ¹⁶, ζ, ζ¹⁰) has μ, self and 1/ν tiny at
      QS_30000 and is Good at QS_50000.
    - (d) A thread-size slot is Good at QS_100000 with self ≺_v(QS_30000) μ.
11. **3.11, test data on flags; unshifted and shifted recovery; the recovery condition** (filed §11;
    Assembly/Coupon).
    - *Definitions.*
      - Test data D(s, N, C) on V(s) (SimultaneousTranslatedFlagsPartV 2.6, Definition (1)), in the
        sense of the base's 2.5. Their admissible flags have box C, and their cost is
        −dg_(β_s)(flag)/N.
      - Unshifted recovery (sharp, loose) and shifted recovery (recover, ray), with caps
        C₁ = Q_1500 and C₂ = 100·Q_30000.
      - The recovery condition (thread size, prescribed sizes).
    - (a) Q(pan(p)) = r·e^(a+c). At α = 1 the value of (recover) is J_r(p).
12. **3.12, the existence condition** (filed §12; ER/Down/Activate). Given the class of place data:
    some map c from filings to concerts (ExtractionOfGaussianFlags §2.9(b)) is such that every archive
    z with an album of main(z) for c(filing of z) (RestrictionToSynchronizedIntervals §6.18) and a
    frame has a legal family of outputs with (F1)–(F6).
13. **Relation to the manuscript** (filed §13), items (1)–(4), with the locators of C5 and no status.

**General targets** (each beside the filed ones, which stay final targets as filed):

- **G1, 0.14: the truncated distances and the clamp in a pair-law cone.**
  - *Setting.* Let P be a pair-law cone over a linearly ordered field K with square roots
    (HyperfiniteLengthCategoriesPartVI 0.17), with weight m. Take X, Y, Z, W ∈ P, a, b, c, k ∈ K
    and c⁺ = max(c, 0). Define tcut_c, gap_c and cl_c by the filed formulas, cl_c being
    InterpolationByReferenceFlagsPartIII 0.8's clamp (C8).
  - *Statement.* Filed §6(a)–(e) hold verbatim in P for every c, and (f) for c ≥ 0. In a joint law
    of X and Y the three are represented by:
    - min(max(x − y, 0), c⁺) for tcut_c;
    - min(|x − y|, c⁺) for gap_c;
    - max(x − c, min(y, x + c)) for cl_c.
  - *Route.* The filed route, with HyperfiniteLengthCategoriesPartVI's arena clauses read in Layer 0:
    §2(b) is 0.17(b), §5(b), (d), (e) are 0.18(b), (d), (e), §6(e) is 0.19(e), and §7(a), (c) are
    0.20(a), (c).
    - Clauses about two elements are scalar facts at every point of the joint law (0.17(b), (c)).
      The triage checked each pointwise (report).
    - The meet, join and triangle laws of (d) and the contraction of (e) involve three elements,
      which have no joint law. Their filed route uses only (A), the monotonicity and triangle
      inequality of owe and the meet and join law at thresholds ≤ 0 (0.20(a), (c)), and sorting
      (0.19(e)). All of these hold in every pair-law cone.
  - *Instances.*
    - The points of every object of an arena at a scale (HyperfiniteLengthCategoriesPartVI 1.1).
      This gives 2.6 and the views of a length category (its 3.9).
    - The weighted models over a finite set (its 0.17, Checks), at K = ℝ in particular. There tcut,
      gap and cl are weighted sums of the scalar formulas, and cl_c(x; y) = x +
      `TauCeti.huberScore` c (y − x) pointwise (a comparison).
- **G2, 1.3(e): filings with a frame without the class of place data.**
  - *Statement.* Assume Calibrates (RestrictionSpacesOfStations §1.4) and P(1/2)
    (RankAndOrderOfVanishing §4.1). Then for every environment E (EllipticCurveEnvironments §4.13(c))
    and every K ∈ ℝˢ with 1 ≤ K ≼ 1 there is a filing with environment E, K0 = K and a frame (1.3(c)).
  - *Route.* The filed route of 1.3(d), with RestrictionToSynchronizedIntervalsPartII 3.8(e′) (a staff
    exists given Calibrates alone, T1) in place of its 3.8(e).
    - The class enters 1.3(d) only through that staff.
    - Pad(E), the count of Spect and the identity frame use no hypothesis.
    - LocalDifferentsThroughEmbeddings §3.8(g) gives the same through the class.
  - Calibrates and P(1/2) stay. No roadmap proves Calibrates (RestrictionToSynchronizedIntervalsPartII
    brief, C6), and P(1/2) is a field of a filing.
- **G3, 3.9(f) and 3.12(a): the items given the class, unconditionally** (README only).
  - LocalDifferentsThroughEmbeddings §3.8(g) proves the class of place data. Read at that instance:
    - output families with spectator factors are defined for every archive, and 3.9(a)–(e) hold for
      them with no hypothesis;
    - the existence condition is a proposition with no hypothesis.
  - The filed forms stay (C7).

## Suppliers

All suppliers are earlier in the merge order or must be placed before this roadmap. None of them
cites this part: the briefs of InterpolationByReferenceFlags, its PartIII,
SimultaneousTranslatedFlagsPartVI and SimultaneousVerticalRestrictionPartIV say so. ORDER.txt
holds the HyperfiniteLengthCategories family (lines 528–534), RestrictionSpacesOfStations and its
PartsII–III (625, 636, 637), RestrictionToSynchronizedIntervals and its PartII (644, 656),
EllipticCurveEnvironments (93), ExtractionOfGaussianFlags (627), LocalDifferentsThroughEmbeddings
(638), NonstandardExtensionsAndTransfer (529) and RankAndOrderOfVanishing (61). The rest are not in ORDER.txt, and this roadmap goes after
all of them.

- **CalibrationOfShiftedHeight** (base; DESIGN #48012 blocked; brief on board main): Conventions,
  1.1, 1.2(b), (c), (c)(iii), 2.5, 2.6 with (R4) and (R5), 3.12(a), the relation section.
- **HyperfiniteLengthCategories** (design on the board, ORDER 530): 2.5, 3.7(d), 4.9(c), (d),
  4.10(a), 4.11(a), (c). **PartII** (528): 1.1, 1.2(b)–(d), 2.6, 2.7(c), 5.14(a)–(c). **PartIII**
  (531): 3.10, 3.12(a), 3.13(c). **PartIV** (532): 1.2–1.4, 2.6(d), 2.7.
- **HyperfiniteLengthCategoriesPartVI** (design on the board, ORDER 534): 0.17–0.20 (G1); 1.1, 1.2(b);
  2.5(b), (d), (e), 2.6(e), 2.7(a), (c); 3.10, 3.10(a); 4.13(d) (excess, in the comparison).
- **IndexBoundsOnSubquotients** (brief on the board; DESIGN #45379 blocked): 3.11, 3.14(a), (b).
  **PartII** (DESIGN #45371): 1.2, 1.3(a), (c), 1.4(c), 2.5, 2.6(a), 2.7(c). **PartIII** (DESIGN
  #45418): 1.3(b), 6.19, prose of 3.10 only.
- **RestrictionSpacesOfStations** (#9131): §§1.1, 1.4, 1.5(a), 1.6(a), (b), 1.7(c). **PartII**
  (#9230): §§1.1, 1.2(b), (c), 1.6, 2.7, 3.9–3.11, 3.16(a). **PartIII** (#9112): §§1.4(a), 1.6(a).
- **RestrictionToSynchronizedIntervals** (#9486): §§4.12(c), 6.18. **PartII** (README on the board,
  no pull request; ORDER 656): 1.2, 1.3(c), 3.8(e), (e′), 3.10(a), 3.11(c).
- **SimultaneousVerticalRestriction** (DESIGN #47932 blocked): 1.2 with (c)–(e) and Definition (3);
  1.4(b); 2.10 with Definitions (1)–(3), (5) and (a)–(c), (e). **PartII** (DESIGN #47947): 1.1
  Definition (2), 1.2–1.5, 1.4 Statement (b), 1.7 Definition (4), 3.17 Definition (5), 3.18 Theorem 2
  (the last three in the prose of 3.12). **PartIV** (DESIGN #47993): 4.13(b), prose of 3.12 only. Its
  G3 (4.13(c)) drops the four assumptions, and that prose may say so.
- **SimultaneousTranslatedFlagsPartIII** (DESIGN #47982): 3.6 (Pad(E)). **PartIV** (DESIGN #47986):
  1.1–1.4 with 1.2(d)–(f), 1.3(e), 1.4(c), (e); 2.6(b)–(g); its relation section, items (2), (4).
  **PartV** (DESIGN #47996): 2.6 Definition (1). **PartVI** (target #46808 done; brief merged by board
  PR #48029): 3.6 Definition (2), 3.7 Definitions (1), (2).
- **SpecializationToCommonQuotientsPartII** (DESIGN #47855): 2.6 (body(s, x)), 3.1 (Passage). **PartIII**
  (DESIGN #47884): 4.2, 4.3, prose only.
- **InterpolationByReferenceFlags** (DESIGN #47862): 1.2, 3.11(a). **PartIII** (DESIGN #47929): 3.4,
  3.5 (the comparison of 2.6) and 0.8 (C8).
- **InternalWeakCurves** (DESIGN #43396): 1.3 item (4), 2.6(c). **MinimalCostLiftsPartII** (DESIGN
  #47010): 1.2(c), (d).
- **GeometryOfPositiveForms** (DESIGN #47315): §1(b), §6. **PartII** (DESIGN #47783): §1.
  **NonstandardExtensionsAndTransfer** (#8484): §1.14(d) (C2).
- **ExtractionOfGaussianFlags** (#9330): §2.9(b). **LocalDifferentsThroughEmbeddings** (#9539):
  §§3.8(b), (g). **EllipticCurveEnvironments** (#9292): §§1.1(b), 4.12, 4.13(c).
  **RankAndOrderOfVanishing** (#7620): §4.1.
- **Mathlib** (names checked in the pinned source):
  - `Matrix.kronecker`, `Matrix.kronecker_one`, `Matrix.one_kronecker_one`,
    `Matrix.mul_kronecker_mul`, `Matrix.add_kronecker`, `Matrix.mulVec_mulVec`, `Matrix.one_mulVec`,
    `Int.castRingHom`, `RingHom`, `MonoidHom`;
  - `SemiconjBy`, `Commute`, the positive part of Algebra/Order/Group/PosPart, `Set.projIcc`;
  - `Real.continuous_sqrt`, `Real.log_mul`, `Real.log_pow`, `Real.log_le_log`, `Real.log_nonneg`,
    `Real.le_log_iff_exp_le`, `Real.one_sub_inv_le_log_of_pos`, `Real.exp_neg`,
    `Real.add_one_le_exp`.
  - Compared only: `Matrix.kroneckerTMulAlgEquiv` (the tensor form; it has no inflation P ↦ P ⊗ₖ 1
    from integer matrices).
- **Tau Ceti**: `TauCeti.huberScore`, compared only (G1).
- **Additions.** The filing asks no supplier for a new statement. Two conditions it relies on are
  binding on supplier designs:
  - InterpolationByReferenceFlagsPartIII's G1 (0.8), for C8;
  - RestrictionToSynchronizedIntervalsPartII 3.8(e′), already in that README, for G2.

## Consumers

On the board, by filed § of this part:
- **GaugeChangeByExchangePartIII** (#47618): §§1, 1(a), 1(b)–(d), 2, 2 Definitions, 2(e), 4, 4
  Definitions, 4(a), (b), (d), 5. That is 1.1, 1.2, 1.4 and 1.5. Its 6(d) uses (C5) of 1.4 with no
  size condition.
- **GaugeChangeByExchange** (#47419): §8 (its §15(d), a comparison). Its scope sentence plans a later
  part that proves the transport condition (filed §§8, 10).
- **GaugeChangeByExchangePartII** (#47576): named in the shared scope sentence only.
- **ClippedMotionOfFlags** (#47030): §6(b) (d² ≤ c·d₁ for points).
- **ClippedMotionOfFlagsPartII** (#47379) and **PartIII** (#47492): §7, the height of a flag on a
  bundle.
- **The later calibration part on palettes and isometric charts** (not filed). It proves the
  recovery condition (MW/Breeze/Coupons).

In prose only, since they are earlier in the merge order: RankAndOrderOfVanishing (#7620) and
ZerosOfEllipticLFunctions (#7622), the end goals named in the filing.

## Sources

- **OAI26BSD (M1).** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Repository openai/math, commit 25d68c0, the preprint's folder, file paper.pdf.
  - Apache-2.0, licence class author-page, certified (`sources.toml`). Same key as the base.
  - Locators, read in the text: Definition 4.1 (p. 118); Definitions 4.2, 4.3 and the paragraph
    after 4.3 (p. 119); Theorem 4.16 (p. 125); Definition 7.8 and Proposition 7.9 (p. 430);
    Definition 7.31 and Corollary 7.32 (p. 452). Printed pages equal page positions.
  - Used only in the relation section.
- **OAI26lib.** The formal library in the same repository, at commit 25d68c0, Apache-2.0, author-page,
  certified. Same key as the base.
  - Files under RC: Pas/Cockpit/Hawser, Manifest, Archive, Trio, Cold; Assembly/Grab, Height, Gauge,
    Cab, Post, Boot, Coupon. Under ER: Down/Activate.
  - All thirteen were read at that commit. None contains `sorry`, an axiom or `native_decide`, and
    every filed locator names the declaration the filing says (report).
  - Machine-written and unrefereed; consulted as text.
- No other text is needed. `needs-references.toml` is not written.

## Risks

- **R1, board-only suppliers.** Most suppliers are board packages without a roadmap pull request (C3),
  and many are not yet in the merge order: the base, IndexBoundsOnSubquotients I–III,
  SimultaneousVerticalRestriction I, II, IV, SimultaneousTranslatedFlags III–VI,
  SpecializationToCommonQuotients II–III, InterpolationByReferenceFlags and its PartIII,
  InternalWeakCurves, MinimalCostLiftsPartII and GeometryOfPositiveForms I–II.
  - The section check and the depcheck cannot see them, so the bare form keeps the README clean.
  - This roadmap cannot be merged before them. Placement is the intake's job.
- **R2, supplier ids may still move.** Most ids above come from triage briefs, and
  SimultaneousTranslatedFlagsPartVI's from a brief merged after this checkout. The design rechecks
  each cited id against the supplier's design README when it lands.
  - SimultaneousTranslatedFlagsPartIV's consumer list in its brief names only 2.6(b)–(d). This part
    also uses 2.6(e)–(g), which exist in that filing.
- **R3, the clamp's owner.** If InterpolationByReferenceFlagsPartIII's design drops its G1, C8 falls
  back to defining the clamp here. If it keeps G1 with another letter or argument order, the design
  translates once.
- **R4, conditions only.** 3.10–3.12 define three propositions that nothing on the board proves yet.
  - The transport proof is planned by GaugeChangeByExchange's scope. The recovery proof belongs to
    an unfiled part. The existence proof belongs to no filing.
  - A reviewer may ask what the definitions buy. The answer is the consumers and the collection's
    arithmetic argument, which takes all three as hypotheses.
- **R5, hypotheses of strength.** 1.3(d) and G2 need P(1/2), which has the strength of the Riemann
  hypothesis (C6), and Calibrates, which no roadmap proves. They are hypotheses, kept as filed.
- **R6, route-specific constants.** Q_1500, 100·Q_30000, δ = 1/Q_100000, ζ = 1/Q_50000, the desk scale
  QS_30000, s₀ and the box Q_1100 are definitions of one development's tests, not shortcuts. Keep them
  as named constants and recheck each.
- **R7, a thin acceptance test.** Only G1's real model and the standard shadows of 1.1 and 1.3(a)
  are statable at the pins (C10). Every other statement needs board carriers.
- **R8, unrefereed sources.** Both texts are machine-written. The triage rechecked §6 pointwise and
  1.3, 1.4, 3.10 and 3.11(a) by hand and found no error (report).
- **R9, homonyms.** ρ, T, u, P, Q, c, a, b, g, m, y, δ, ζ, W, Λ, D, K and x each carry two to four
  meanings (C4). "Gap", "height", "tuned", "move", "frame", "trio" and "coupon" carry other meanings
  in suppliers and neighbours. A README that keeps them unglossed will be misread.
