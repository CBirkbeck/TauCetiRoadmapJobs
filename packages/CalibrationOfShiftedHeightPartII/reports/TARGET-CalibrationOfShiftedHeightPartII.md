# Triage report: TARGET-CalibrationOfShiftedHeightPartII (board issue #47029)

Verdict: **part-ii** of CalibrationOfShiftedHeight, name CalibrationOfShiftedHeightPartII. The brief
is `packages/CalibrationOfShiftedHeightPartII/target.md`. This report records what I searched, what I
found and why.

## 1. What I read

- The whole filed text (`packages/CalibrationOfShiftedHeightPartII/filed.md`): §§1–13, the
  statement of why it matters, the known sources and the licence.
- The base's triage brief (`packages/CalibrationOfShiftedHeight/target.md`), with its conventions
  C1–C9 and its consumer list.
- The triage briefs, design READMEs or pull-request READMEs of every supplier the filing names
  (§3 below).
- The issue bodies of every open target without a board file whose subject could touch this one,
  read with `gh issue view` (read-only):
  - GaugeChangeByExchange I–III;
  - ClippedMotionOfFlags I–IV;
  - StabilityCriterionForTranslations I–II;
  - PresentationsOfRampStates I–III;
  - SmoothedRampStates III–VI;
  - FrobeniusShearsOnGrids III–VI;
  - FunctorsOnRankUltraproducts IV–V;
  - EllipticCurveEnvironments VIII–IX, LiftedTorsionGridInterpolationPartIII and LocalEvaluationStates.
- The thirteen Lean files the filing restates, and the five places of the manuscript it compares
  (§5 below).

## 2. Consolidation and ownership

**Part II, not a new roadmap.** The filing shares its scope sentence with CalibrationOfShiftedHeight
(#46787, triaged `design`, DESIGN #48012 blocked) and names that roadmap Part I. It cites Part I's
Notation and filed §§1, 2(b), 2(c), 2(c)(iii), 5, 6, 12(a), 13, 13(2). Each exists in Part I's filed
text and brief with the content used: x ⊴ a; panels; internal points; standard parts of σ_r; test data
and recovery; (R4), (R5); B*(x, l); the comparison items. Part I cites nothing of Part II, so the
direction is one way. Part I's brief already lists this target as its next part.

**Open targets and designs compared, by object.**
- *InterpolationByReferenceFlagsPartIII* (brief on board main).
  - Its 3.5 is the clamp of a flag about a flag. Its G1 (0.8) is the clamp cl_ρ(Y, X) =
    (X ⊓ shift(Y, ρ)) ⊔ shift(Y, −ρ) and the Huber penalty in every pair-law cone, with laws (a)–(h).
  - Filed §6 here defines cl_c(X; Y) = shift(X, −c) ⊔ (Y ⊓ shift(X, c)), the same element with the
    centre first.
  - The overlap is the definition, the order bounds (0.8(b)) and the d-contraction at equal centres
    (0.8(h) at Y = Z). Its 0.8(g) implies the last clause of filed §6(f) with d²/2, as the filed
    Comparison itself says.
  - Not in 0.8: tcut, gap, their laws, the contraction of the clamp for gap, cl_c(Z; X) ≤
    shift(cl_c(Z; Y), 2c), the two bounds by gap_2c and the tail identity.
  - The tail identity measures d(cl_c(X; Y), Y), the distance from the clamped point to the point
    itself. 0.8(e)–(g) measure distances to the centre or mix them; I checked that none of them is
    the tail identity.
  - That brief's R3 asks this triage to cite its G1 for the clamp and not redefine it, which C8 does.
  - Its subject (uniform grains, windows, threshold integrals, ladders and recoil) is another
    theory, so I do not merge.
- *GaugeChangeByExchangePartIII* (#47618).
  - It cites CSH II §§1, 1(a), 1(b–d), 2, 2(e), 4, 4(a), 4(b), 4(d), the Definition of §4, and §5.
  - It restates RC/Pas/Cockpit/Tint, Table, Deck, Depth, Hot, Across, Land, Taxi and Caravan, none
    of the five Cockpit files here.
  - Its b_D (its §6(c)) is built from an action at a prime and called by it "another construction"
    than the hot datum here.
  - It is a consumer.
- *GaugeChangeByExchange* (#47419).
  - Its §15(d) compares approximate graph transport (CSH II §8).
  - Its scope sentence plans, in an unfiled part, "change of gauge by approximate transport of points
    under automorphisms … (CalibrationOfShiftedHeightPartII §§8, 10)". That is the proof of the
    transport condition, so it is a later consumer.
  - Part II (#47576) names this target in the scope sentence only.
- *ClippedMotionOfFlags* (#47030) cites §6(b), with the locator RC/Assembly/Grab d_sq_le_d₁. Its
  Parts II and III (#47379, #47492) cite §7. Part IV cites Part I only. All are consumers.
- *SimultaneousTranslatedFlagsPartVI.* Its triage was submitted and merged into board main by PR
  #48029 after this checkout, so I read its brief at that head (read-only, `gh api`).
  - Its C1 freezes the filed ids for this target's citations ("§6", "§7, Definition (1)",
    "§7, Definition (2)").
  - Its C4 and G3 treat the class of place data as this brief's C7 and G3 do.
  - It restates nothing of this part and places itself before it.
- *SimultaneousTranslatedFlags III–V, SimultaneousVerticalRestriction I, II, IV,
  SpecializationToCommonQuotients II–III, IndexBoundsOnSubquotients I–III and InterpolationByReferenceFlags*
  are suppliers.
  - Each brief that mentions this target lists it as a consumer with the ids it cites. The lists
    are in STF III, STF IV, STF V, SVR I, SVR II, SVR IV, SCQ II, SCQ III, GPF I, GPF II, RFL I and
    RFL III.
  - STF IV and SVR I restate RC/Pas/Cockpit/Pilot, not Hawser, Manifest, Archive, Trio or Cold.
  - RFL I's brief says that this part restates Assembly/Height, whose general height cites RFL I
    1.2. It records this part as later in the merge order and does not cite it.
- *InterpolationByReferenceFlagsPartVI* and *PointInsertionForFlagsPartVI* note "trio" and "coupon" as
  homonyms of words here. No object is shared.
- *StabilityCriterionForTranslations, PresentationsOfRampStates, SmoothedRampStates,
  FrobeniusShearsOnGrids, FunctorsOnRankUltraproducts, EllipticCurveEnvironments VIII–IX,
  LiftedTorsionGridInterpolationPartIII, LocalEvaluationStates*: none cites this target or restates
  any of its files. I grepped their bodies for the thirteen file names, "CalibrationOfShiftedHeight",
  "CSH II", MW/Breeze, Torque/Keel/Gauges, ER/Oscillator and Down/Test.
- No board package, by a grep of every `target.md`, `README.md` and design README under `packages/`,
  restates Pas/Cockpit/Hawser, Manifest, Archive, Trio, Cold, Assembly/Grab, Height, Gauge, Cab,
  Post, Boot, Coupon or ER/Down/Activate. The only hits are the four briefs that name this target as
  their restater (RFL I, RFL III, RFL VI, PIF VI).

**Main, open roadmap pull requests and libraries** (`roadmaps grep`, case-insensitive, over the 557
open pull requests and main):
- no match: "tuned triple", "truncated hinge", "thread size", and the regex of the file names
  (Hawser, Cockpit/Trio, Assembly/Grab, Assembly/Cab, Assembly/Coupon, Assembly/Post, Assembly/Gauge);
- only unrelated hits: "truncated L", "graph transport", "spectator factor" (one hit in
  RankGapsOnThickCrossesPartII, a tensor kernel), "integral matrix representation" (one hit in
  ClassicalSerreModularity, Galois representations), and "recovery condition|existence
  condition|transport condition" (generic hits in large multi-roadmap pull requests);
- `roadmaps overlaps CalibrationOfShiftedHeightPartII`: "no roadmap CalibrationOfShiftedHeightPartII on
  main or in an open roadmap pull request". So the name is free. The board folder is this job's own.

Mathlib, by grep of the pinned source:
- present, and used as tools: `Matrix.kronecker` and its laws `kronecker_one`, `one_kronecker_one`,
  `mul_kronecker_mul`, `add_kronecker`; `Matrix.mulVec_mulVec`, `Matrix.one_mulVec`;
  `Int.castRingHom`; `SemiconjBy`, `Commute`; the positive part (Algebra/Order/Group/PosPart);
  `Set.projIcc`; `Real.continuous_sqrt` and the log and exp lemmas the filing names
  (`Real.log_le_log` and `Real.one_sub_inv_le_log_of_pos` are `lemma`s in
  Analysis/SpecialFunctions/Log/Basic).
- `Matrix.kroneckerTMulAlgEquiv` is the tensor-product algebra equivalence. There is no named ring
  homomorphism P ↦ P ⊗ₖ 1 from integer matrices.

Tau Ceti: `TauCeti.huberScore k x = max(−k, min(k, x))` (Statistics/Estimation/HuberScore) is the
real clamp at centre 0, and `TauCeti.softThreshold` the soft threshold. I found no truncated hinge or
truncated L¹ distance (grep for huber, softThreshold, clamp and projIcc).

**Conclusion.** No owner on main, in a pull request, in a library or on the board. The only shared
object, the point clamp, has a designated owner (RFL III 0.8) that this part cites (C8).

## 3. Supplier ids

Each filed citation was translated to the supplier's own ids and checked against its design README,
pull-request README or triage brief. The full table is in the brief (C2). Specific checks:

- HyperfiniteLengthCategories (design README).
  - 2.5 is transfer.
  - 3.7(d) is the maps of index data: its 4.11(c) names "the maps of index data of §3.7(d)".
  - 4.9(c), (d) are constructions and the calculus of plots, 4.10(a) internal maps, and 4.11(a), (c)
    the quotation and data closure rules.
- HyperfiniteLengthCategoriesPartII (design README).
  - 1.2(c): G < G′ means 1 ≺_v(G) v(G′), which is what filed §1(d) uses.
  - 1.2(d): moderate and tiny elements and their closure.
  - 5.14: (a) 1/2 ≤ log 2 ≤ 1; (b) 1 ≺_(log Q_i) Q_0, which gives filed "log Q_i < Q_0"; (c) v(QS_i)
    is equivalent to Q_i, and every Q_i is below the horizon.
- HyperfiniteLengthCategoriesPartIII.
  - 3.12(a): a map is coded by its graph.
  - 3.13(c): isomorphisms and the group of automorphisms.
  - 3.10: binary products.
- HyperfiniteLengthCategoriesPartIV.
  - 1.3(a): cut maps keep "within".
  - 1.3(c): the indicator 1_u.
  - 1.4(d): clamp(X, a, b).
  - 1.4(e), (f): moves and legality.
  - 2.6(d): legality of lifts.
  - 2.7: d₁.
- HyperfiniteLengthCategoriesPartVI (design README).
  - Layer 0 (0.17–0.20, pair-law cones) carries the whole geometry. Layer 2 reads it at arena points,
    and its 2.5–2.7 are 0.18–0.20 verbatim.
  - The filed §§2(b), 5(b), (d), (e), 6(e), 7(a), (c) are 1.2(b), 2.5(b), (d), (e), 2.6(e), 2.7(a),
    (c).
  - 3.10 is the volume unit, the unit view and unit points. 4.13(d) is excess(X, Y, r) =
    tail(X, Y, −r)² + tail(Y, X, −r)².
- IndexBoundsOnSubquotients (brief C1: Layer 3 = 3.10–3.14).
  - §14(b) in the filed text: Λ(n, T) = ([n] ×ᵢ Bool) ×ᵢ Bool ×ᵢ T ×ᵢ (Fin 12 →ᵢ [n·n]), with count
    (n·2)·(2·(|T|ₕ·(n·n)¹²)).
  - Tank is orthogonal to every wing, and wings with different i are orthogonal. The identity factor
    is a frame.
  - All three agree with the filed route of 1.3(a), (b), (d).
- IndexBoundsOnSubquotientsPartII (brief C1: Layer 1 = 1.1–1.4, Layer 2 = 2.5–2.8).
  - Filed §6: a representation datum is a pair of legal maps (ρ, ρ^×), and "represents ok" has
    (R1)–(R5), with (R1) "finite height".
  - Filed §7: amity, fueled, tuned.
  - Both agree with the filed routes of 1.2(b) and 1.4(d).
- IndexBoundsOnSubquotientsPartIII: §3(b) is 1.3(b) and §19 is 6.19 (brief's layer table).
- RestrictionSpacesOfStations (#9131 README).
  - Calibrates is defined in §1.4 (Kits): the README's status line reads "Calibrates is a definition".
  - Station fields are §1.5, slots §1.6, and the settings §1.7(c) with 1 ≺_v(sharp) T and
    T⁴ ≺_v(sharp) n, as the route of 1.2(b) uses.
- RestrictionSpacesOfStationsPartII (#9230 README).
  - §1.1: widths and live slots.
  - §1.2(b): ht(A) = ★rowHt(A)/n.
  - §1.6: modes.
  - §2.7: printings and plates, with X(s), Y(s, p, m), br, ver, fly and FliesV.
  - §§3.9–3.11: the cold, flight and hot pages.
  - §3.16(a): pages and factories.
- RestrictionSpacesOfStationsPartIII (#9112 README): §1.4 is branch actions under the cold page and
  §1.6 flights.
- RestrictionToSynchronizedIntervals (#9486): §4.12(c) is stations and §6.18 albums.
- RestrictionToSynchronizedIntervalsPartII (board README, no pull request).
  - 1.2: J = Q_200 and pencilWidth = Q_1000000000.
  - 1.3(c): log master = J⁸·log ℓ.
  - 3.8(e): a staff given PlaceAPI and Calibrates. 3.8(e′): a staff given Calibrates alone, T1. This
    is the source of G2.
  - 3.10(a): a filing carries a proof of P(1/2) as data, and Spect is nonempty, of even count and of
    log-count moderate at gS.
  - 3.11(c): archives.
- SimultaneousVerticalRestriction (filed text and brief C1: Layer 1 = 1.1–1.6, Layer 2 = 2.7–2.15).
  Filed §10 has Definitions (1)–(5) (ready, M_ok, pilot, Ready_Y, pilot_Y) and clauses (a)–(e), with
  the content filed §2 uses.
- SimultaneousVerticalRestrictionPartII (brief C1): §7(4) is 1.7 Definition (4), §17(5) is 3.17
  Definition (5), and §18 Theorem 2 is 3.18 Theorem 2. Its G1–G2 make the rail contract
  unconditional.
- SimultaneousVerticalRestrictionPartIV (brief C1): §13(b) is 4.13(b). Its G3, 4.13(c), drops the
  four assumptions.
- SimultaneousTranslatedFlagsPartIII (brief C1): §6 is 3.6. SimultaneousTranslatedFlagsPartV: §6
  Definition (1) is 2.6 Definition (1).
- SimultaneousTranslatedFlagsPartIV (brief C1: 1.1–1.4, 2.5–2.7, 3.8–3.9; §10 is the relation
  section).
  - Filed §6 has (b) legality, (c) the map br(s, B_T(u)), (d) gl(1) = 1, (e) the map
    ver(s, V_T(w)), (f) commutation and (g) multiplicativity. These are exactly what the route of 1.5
    uses.
  - Its brief's consumer line for this target names only §6(b)–(d), so I note this (Risks R2).
  - §2(d)–(f) (tilt, the homomorphism laws, the exchange with an inflation) exist with the cited
    content.
- SpecializationToCommonQuotientsPartII (brief C2): §2(f) is 2.6 and §3 is 3.1. Part III (brief C2):
  §4(b) is 4.2 and §4(c) is 4.3.
- InterpolationByReferenceFlags (brief C1): §2 is 1.2 and §11(a) is 3.11(a). Part III (brief C1):
  §§4, 5 are 3.4, 3.5, and its G1 is 0.8.
- InternalWeakCurves (brief C1): §3 is 1.3 and §6(c) is 2.6(c).
- MinimalCostLiftsPartII (brief C1, one layer): §2(c), (d) are 1.2(c), (d). Its (d) is the action
  act(u) on points, which (G1) of 2.8 uses.
- GeometryOfPositiveForms and its PartII keep the filed ids.
  - GeometryOfPositiveFormsPartII's filed §1: J_r(p) = r·e^c·(h_p)₀₀ = r(e^(a+c) + θ²e^(b+c)),
    L_r = r·θ²·e^(b+c), and λ_r = 1 + 2/r.
  - GeometryOfPositiveForms §6: the trace functional e^a·tr c.
  - Both agree with the filed 3.11(a).
- ExtractionOfGaussianFlags (#9330): concerts are §2.9(b). LocalDifferentsThroughEmbeddings (#9539):
  §3.8(b) is the class of place data, and §3.8(g) "The class holds" (T1). EllipticCurveEnvironments
  (#9292): §1.1(b) has #G_n = n², and §§4.12, 4.13(c) are bases and environments.
  RankAndOrderOfVanishing (#7620): §4.1 is P(σ), and §4.1(c) states P(1/2) from the Riemann
  hypothesis taken as a theorem. So the filed "§5" is wrong, as the family's briefs already record.

## 4. Generality

- *§6 holds in every pair-law cone (G1).* Every operation in filed §6 (lattice operations, shift,
  owe, tail, d, d₁) is a derived operation of a pair-law cone (HyperfiniteLengthCategoriesPartVI
  0.17). Every law it cites is a Layer 0 law there (0.18–0.20).
  - Two-element clauses are scalar facts in a joint law. Three-element clauses (meet and join laws,
    triangle, clamp contraction) follow the filed lattice route, which uses only those laws.
  - The arena form is then an instance, as RFL III's G1 does for the clamp and Huber penalty.
- *The class of place data in 1.3(d) is superfluous (G2).* RestrictionToSynchronizedIntervalsPartII
  3.8(e′) gives a staff from Calibrates alone. The other steps of the filed route (Pad(E), the count,
  the identity frame) use no hypothesis.
  - Calibrates stays, since that brief's C6 says no roadmap proves it.
  - P(1/2) stays, since it is a field of a filing.
- *Items given the class (G3).* LocalDifferentsThroughEmbeddings §3.8(g) proves the class. Its
  readings are recorded, following SimultaneousTranslatedFlagsPartVI's G3 and
  SimultaneousVerticalRestriction's G1. The filed forms stay.
- *Considered and not taken.*
  - §1 is stated for every internal Galois number field and every internally finite lane type,
    which is the generality its consumers need.
  - §4's tuned triples hold for every object of a length category at a scale (GaugeChangeByExchangePartIII
    applies §4(d) to objects of the hot category).
  - §7 is the general height for every bundle.
  - No narrower filed wording was found.

## 5. Sources and locators

Fetched through the sources service, at commit 25d68c0 of openai/math, licence class author-page,
status certified. Both keys are the base's (same work, same key).

**OAI26BSD (paper.pdf).** Printed pages equal page positions. The running heads:
- OAI26BSD line 5817, "118 On the Birch …" under the page-118 marker;
- line 5864, "… 119";
- line 6155, "… 125".

Places:
- Definition 4.1 at OAI26BSD line 5846 (p. 118);
- Definition 4.2 at line 5868, Definition 4.3 at line 5877, and the paragraph after it (branch
  matrices acting on flags) at line 5890, all p. 119;
- Theorem 4.16 at line 6190 (p. 125);
- Definition 7.8 at line 21436 and Proposition 7.9 at line 21440 (p. 430);
- Definition 7.31 at line 22540 and Corollary 7.32 at line 22548 (p. 452).

The filed comparisons (§13 (1)–(4)) agree in substance with these places. The design cites pages and
numbers only (C5).

**OAI26lib.** The package manifest records Pas/Cockpit/Hawser.lean. The other twelve files went
through a scratch manifest, one fetch each, so the package keeps one key. Cold.lean failed once
silently and fetched on retry. Declarations at their file lines (extraction line − 4):

| File | Declarations at file lines, as filed |
| --- | --- |
| Pas/Cockpit/Hawser | Strand 21 (seven fields), strandProduct 30, Hawser 38, ht 46, price 49, FitsSeat 52, cheap 55, fits_of_loads 58, full 62, cold 82, legal_cold 88, cold_covers 90, cold_fueled 107, flies 115, hot 124, legal_hot 130, hot_covers 134, hot_fueled 151 |
| Pas/Cockpit/Manifest | finiteness instance 13, cabin_nonempty 17, cabin_even 22, log_cabin 26, cabin_mod 37, long 46, home 49, extra 51 |
| Pas/Cockpit/Archive | Air 16, hawser 20, cold_fueled 22, Filing.Air 31, exists_air 43 (under PlaceAPI, with Calibrates and PNT.Effective) |
| Pas/Cockpit/Trio | Trio 21 (eleven fields), yaw_neg 40, yaw_sub 43, gun_eq' 46, gun_mul 49, move_zero 53, LoadsRaw.tunable 61, safe_rock 64, safe_flag 67, Harmonic 71, Fits.harmonic_* 76–84, Rigged 88 (five fields), Rigged.trio 96 |
| Pas/Cockpit/Cold | helm 17, legal_helm 19, gun, mast, yaw 25–27, legality 29–31, roll 36, swing 37, legality 39–40, roll_eq 42, swing_eq 45, rigged 49, trio 62, gun_eq, mast_eq, yaw_eq 68–70, gun_hom 72, mast_hom 76, yaw_hom 80, helm_seat 86 |
| Assembly/Grab | oweCut 16, gap 18, grab 21, legality 23–25, then the lemmas from oweCut_left 27 to miss₁_grab 143 at the filed lines |
| Assembly/Height | height 25, legal_height 27 |
| Assembly/Gauge | Gauge 30, whose four conjuncts are (G1)–(G4) of 2.8, with Capped for ⊴ |
| Assembly/Cab | rankR 23, rankR_pos 28, dome 34, ρ 37, ns_dome 39, diagonal 42, dome_shear 46, ρ_near 48, y₀ 56, dome_y₀ 58, Cab 66, ret 73, lamp 76, glide 79, move 81, orbit 84, legality 86–90, dawn_ret 94, lamp_shear 96, lamp_box 100, move_box 104, orbit_box 107, glide_zero 110, move_zero 119, orbit_zero 122 |
| Assembly/Post | deskScale 28, thread 31, Needle 34, Limp 38, aim 42, aim_zero 45, phase_aim 49, rod 68, legal_rod 70, rod_zero 72, frame 78, frame_zero 81, frame_self 86, Gauges 92 |
| Assembly/Boot | needle_exists 40, strap 44, boot 51, boot_spec 53, boot_small 56, boot_good 59, Needle.good 61, Needle.tiny 63 |
| Assembly/Coupon | couponCap 22, testCap 23, voucher 26, owned 36, Rent 43, Coupon 54, Coupons 64 |
| ER/Down/Activate | Activate 14 (under PlaceAPI) |

None of the thirteen files contains `sorry`, an axiom or `native_decide`: the count of such lines is
0 for each, by grep of the extractions.

I read the definitions against the filed statements: Strand, Trio, Rigged, Gauge, Needle, Limp,
aim, frame, Gauges, voucher, Rent, Coupon, Coupons and Activate. They agree:
- thread = 1/Q_100000 = δ, and deskScale = QS_30000;
- the slack field of Gauges chooses c before p and e;
- Rent has (sharp, loose) with K ≥ 1;
- Coupon has (recover, ray) with the caps Q_1500 and 100·Q_30000;
- Coupons has the thread-size field at the volume unit with α = 1, and the s₀ field at res ν with
  α = 0;
- Activate quantifies one map from filings to concerts over all archives with an album and a frame.

No `needs-references.toml` was written: every text is legally readable.

## 6. Hand checks of the filed routes

- *§6, two-element clauses, pointwise* (u = x − y):
  - (a): max(u, 0) − max(u − c⁺, 0) = min(max(u, 0), c⁺), and the two forms max(min(x, y + c⁺) − y, 0)
    and max(x − max(y, x − c⁺), 0) equal it.
  - (b): |u| ≤ c gives u² ≤ c|u|. For c < 0 the two hypotheses force AE(false), so m = 0 and the cone
    has one element (HyperfiniteLengthCategoriesPartVI 0.18(f)).
  - (c): min(|u|, b·c⁺) ≤ b·min(|u|, c⁺) for b ≥ 1.
  - The tail identity, by the three cases y < x − c, |y − x| ≤ c and y > x + c.
  - c·max(|u| − c, 0) ≤ u².
  - The Check for c < 0: at X = Y the sides are c²m and 2c²m.
- *§6, three-element clauses.* The pointwise inequalities also hold (for example
  min(x, z) − min(y, z) ≤ max(x − y, 0), and min(a + b, c) ≤ min(a, c) + min(b, c) for a, b, c ≥ 0).
  But no joint law of three elements exists, so the filed lattice route is the proof. I checked that
  it cites only (A) and HyperfiniteLengthCategoriesPartVI 0.19(e), 0.20(a), (c).
- *§6, numbers* (one-point model, weight 1):
  - x = 3, y = 0, c = 1: tcut = 1, gap = 1, cl = 2, and d(cl, Y)² = 4 = 4 + 0; also 2 ≤ 9, and
    0.8(g) gives 2 ≤ 4.5.
  - Z = 0, c = 1, X = 3, Y = −2: the clamped points are 1 and −1; d₁ = 2 = gap_2 and d² = 4 = 2·2
    (both sharp); gap_1 = 1 = gap_1(X, Y).
- *1.3(a)*: (n·2)·2·|T|·(n·n)¹² = 4|T|n²⁵, matching IndexBoundsOnSubquotients §14(b). At n = 1, |T| = 1
  the count is 4, and log 4 = 2·log 2.
- *1.3(d)*:
  - log|Pad(E)| = r_E·2·J⁸·log ℓ with J = Q_200, moderate at QS_200 and hence at gS = QS_1000000
    (HyperfiniteLengthCategoriesPartII 1.2(d)).
  - log W = log Q_1000000000 < Q_0 ≤ Q_1000000 (its 5.14(b)).
  - The staff by RestrictionToSynchronizedIntervalsPartII 3.8(e), or 3.8(e′) for G2.
- *1.4(d)*:
  - (C5) at u = ρ_T(k), v = ρ_T(l), with safety from 1.4(b) and the entry condition from 1.4(c), is
    the intertwining law of "tuned" (IndexBoundsOnSubquotientsPartII §7, filed text).
  - (vii) from ρ_T = π_T·unif(μ_T) and (C3); (viii)–(x) from SimultaneousTranslatedFlagsPartIV
    §2(e) and (C2); (xi) from π_T additive and (C3).
- *3.10(c)*:
  - ν = ζ⁻⁶(1 − e^(−ζ)) lies in [ζ⁻⁵/2, ζ⁻⁵] by x/2 ≤ 1 − e^(−x) ≤ x on [0, 1] (at x = 1:
    0.5 ≤ 0.632 ≤ 1).
  - μ = ζ¹¹, and self ≤ ζ⁵·log(2·Q_50000) ≤ ζ⁵·Q_0.
  - 1/ν ≤ 2ζ⁵, so all three are tiny at QS_30000.
- *3.10(d)*: self/μ ≤ (t/a)·log(2/ℓ) ≤ 2^i′·Q_0/Q_100000, tiny at QS_30000 since 1 ≺_(Q_30000)
  Q_100000.
- *3.11(a)*: pan(p) = (a, b, e^c·I) with I of size r_E, so the trace functional is e^a·r_E·e^c =
  r·e^(a+c). Then J_r = r·e^(a+c) + L_r (GeometryOfPositiveFormsPartII §1). At p = (0, 0, θ, 0),
  r = 1, the values are 1 + θ² (α = 1) and θ² (α = 0).

No filed statement is false as written. Two filed citations are off:
- "RankAndOrderOfVanishing §5" should be §4.1 (C6).
- The filed "LDE I §8(b)" is §3.8(b) at the head of #9539.

## 7. Why the verdict

- **Not a merge.** The one shared object, the point clamp, has a designated owner earlier in the
  order (RFL III 0.8), and the rest of the target is disjoint from every open design.
- **Not a duplicate.** Nothing on main, in a pull request, in the libraries or on the board owns
  these objects.
- **Part II, not a new design.** It continues CalibrationOfShiftedHeight in its own direction: it
  states the conditions under which that roadmap's calibration hypotheses are applied, in that
  roadmap's terms, and the base cites nothing of it.

The design follows C1–C10 and states G1–G3 beside the filed targets.

## 8. Suspicious text

None. The filed text, the issue bodies and the Lean files contain no instruction addressed to the
worker.
