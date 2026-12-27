# Triage report: TARGET-SimultaneousTranslatedFlagsPartV (board issue #46648)

**Verdict: `part-ii`, name SimultaneousTranslatedFlagsPartV, base SimultaneousTranslatedFlags.** The
brief is `packages/SimultaneousTranslatedFlagsPartV/target.md`. This report records what I read and
searched, what I found, and why.

## 1. What I read

- The whole filed text, `packages/SimultaneousTranslatedFlagsPartV/filed.md` (§§1–15, "Why it
  matters", "Known sources", licence).
- The family's briefs on board main: `packages/SimultaneousTranslatedFlags/target.md` (Part I) and
  `packages/SimultaneousTranslatedFlagsPartII/target.md`. Parts III (#46405) and IV (#46449) have a
  submitted triage but no file on board main and no board pull request I could find; I read their
  issue texts.
- The issue texts of 43 open board targets (Parts III, IV, VI; ClippedMotionOfFlags I–IV;
  PresentationsOfRampStates I–III; SmoothedRampStates I–VI; StabilityCriterionForTranslations I–II;
  GaugeChangeByExchange I–III; LocalEvaluationStates; FrobeniusShearsOnGrids I–VI;
  FunctorsOnRankUltraproducts III–V; CalibrationOfShiftedHeight I–II; ECE VIII–IX; LTGI III; PIF V–VI;
  IBRF VI–VIII; SVR III–IV), saved in the job's scratch, read as data.
- Supplier texts on the board: the designs of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII
  and HyperfiniteLengthCategoriesPartVI; the packages of RestrictionToSynchronizedIntervals,
  RestrictionToSynchronizedIntervalsPartII, RestrictionSpacesOfStationsPartII,
  RestrictionSpacesOfStationsPartIII, LocalDifferentsThroughEmbeddings, ValuationsOfOrderedFields,
  NonstandardExtensionsAndTransfer and EllipticCurveEnvironments; the briefs of MinimalCostLifts,
  MinimalCostLiftsPartII, GeometryOfPositiveForms (with its filed text), EllipticCurveEnvironmentsPartVI
  (with its filed text) and EllipticCurveEnvironmentsPartVII; CATZeroSpaces and OptimalTransport on
  main.
- The fifteen restated Lean files and two support files of OAI26lib, and the manuscript OAI26BSD,
  through the sources service (section 8).

## 2. Searches for an owner (duplicate check)

By mathematical object, not only by name.

- **Board packages.** `grep` over every `packages/*/filed.md`, `target.md` and `README.md` for the
  fifteen file names (`Flags/UI`, `Freeze/Reef`, …, `Freeze/Quartz`): they occur only in this
  package. The other `Freeze/` files named on the board (Frames, Tile, Keys, Candle, Bow, Thin, …) are
  restated by Parts II–IV, RestrictionToSynchronizedIntervalsPartII and EllipticCurveEnvironmentsPartVII,
  and none of them is one of ours.
- **Open board targets.** In the 43 issue texts, Flags/UI is named as support by
  PresentationsOfRampStatesPartIII and CalibrationOfShiftedHeight, and Freeze/Query by
  FrobeniusShearsOnGridsPartVI ("cited as support through the entries that restate them"). No other
  target restates a file or a clause of this part.
- **Main and the open roadmap pull requests** (`roadmaps grep -i`): "uniformly small tails" (only
  BanachValuedMartingales' Suggested.lean, about Mathlib-style uniform integrability of tests, another
  object; and large bundle PRs matching common words), "UITail" (none), "action with a cost" (none),
  "nowhere-zero thin" (none), "calibrated for" (CalibratedGeometry, calibrations of forms, another
  object), "comparison along a ray" (none), "Moreau.Yosida" and "proximal point" (ConvexAnalysisAndDuality's
  proximal maps in vector spaces, CATZeroSpaces, OptimalTransport: comparisons), "Freeze/" (none),
  "ratio of degree" (unrelated), "light coefficients" (none), "board function" (none),
  "SimultaneousTranslatedFlags" (none: no roadmap of the family is on main or in a PR yet).
- **Libraries.** Mathlib: `MeasureTheory.UniformIntegrable` and `MeasureTheory.uniformIntegrable_iff`
  (Mathlib/MeasureTheory/Function/UniformIntegrable.lean) are uniform integrability of real functions
  on a measure space, not a relation between two points with values in R_g. Tau Ceti:
  TauCeti/Analysis/GradientFlow/MoreauYosida/{Basic, Convex}.lean (`moreauYosida`,
  `moreauYosidaResolvent`, `PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent`,
  `GeodesicallyConvex.penalizedConvex`) and TauCeti/Topology/MetricSpace/CATZero.lean
  (`IsCATZeroSpace`, `IsGeodesicSegment.dist_sq_le`): real distances, no comparison along a ray, no
  calibration, no tails at infinite cutoffs.

Nothing owns the target. Not a duplicate.

## 3. Consolidation with open targets and designs

I compared the objects (tails at infinite cutoffs, actions of board functions with a cost and their
displacements, ratios along prescribed lifts, light quotients, the comparison along a ray,
calibration on W(n), drops and near-standard extension, payment, losses of displacement) with every
open target and design listed in the brief.

- *Suppliers, not overlaps:* MinimalCostLifts (envelopes), MinimalCostLiftsPartII (leakage, act, drops),
  RestrictionToSynchronizedIntervals (losses, box stock, proximal points), HyperfiniteLengthCategoriesPartVI
  (arenas, tails), GeometryOfPositiveForms (W(n) and its flows), Parts I–IV. Each owns an object this
  part uses; none states a clause of this part.
- *Consumers, not overlaps:* STF VI, CalibrationOfShiftedHeight I–II, ClippedMotionOfFlags II and IV,
  SmoothedRampStates III–IV, PresentationsOfRampStatesPartIII (section 9). CalibrationOfShiftedHeight
  §6 has its own six-field "calibration hypotheses" with a gauge and compares them with §8 here;
  SmoothedRampStatesPartIV §8 extends ∼ to a size c. Both cite this part as supplier.
- *Neighbours:* QuadraticDistanceLattices (design #47316) treats squared tail curves of laws on ℝ in a
  lattice with seventeen laws, a different object; PointInsertionForFlagsPartVI cites Part I only.

No merge.

## 4. Why `part-ii`

The filing is Part V of a six-part family whose Part I is triaged `design` and Part II `part-ii` on
Part I. It uses objects of all four earlier parts (Part I 1.2, 1.4, 1.5, 1.9, 2.13; Part II 2.10(d);
Part III §§2, 5–9; Part IV §§1–2, 6, 8) and continues Part IV's direction: Part IV ends with constant
families, thin functions and torsion shifts of gate products, and this part makes board functions act
on the views of a slot with a cost and bounds their displacements (§§3, 6, 9–10, 13–14), beside the
calibration tools (§§2, 7–8, 11–12) that Part VI writes its conditions in. Part I's brief asks for
`part-ii` on the part before. I keep the family's convention (Part II's brief) of naming the family's
first part as Base.

## 5. Supplier id checks

Each filed citation was read where it stands; ids at the supplier as in the brief's table.

- HyperfiniteLengthCategoriesPartVI: Conventions table (§§1–4 → 1.1–1.4, §§5–7 → 2.5–2.7, §§8–10 →
  3.8–3.10, Layer 0 = 0.17–0.20). 0.18(d) has owe(X, Y, a) − owe(Y, X, −a) = tr X − tr Y + a·m and the
  Pythagorean split of tails (used in 1.2(h), 1.3(a)); 0.19(d) the CAT(0) inequality (2.7(c)); 0.20(a)
  the sum, scaling and segment laws of tail, (c) tail ≤ d, owe ≤ d₁, (e) the two-sided bound whose
  left side at shifts (0, −a) is filed 1.2(e).
- HyperfiniteLengthCategoriesPartII: Conventions (§1 → 1.1, §2 → 1.2, §§5–7 → 2.5–2.7, §§8–9 → 3.8–3.9,
  §14 → 5.14); 3.9(d) is the cut lemma for a legal f with f(x) ≺ 1 at every infinite x ≥ 0, exactly
  the step of 1.2(c).
- HyperfiniteLengthCategories: Conventions (§§4–5 → 2.4–2.5, §§6–8 → 3.6–3.8, §§9–13 → 4.9–4.13). No
  section states that a finite type has only standard elements (C11).
- RestrictionToSynchronizedIntervals: Conventions (§§1–2 → 1.1–1.2, §§3–6 → 2.3–2.6, §§7–10 →
  3.7–3.10). 1.2(b) embeddings keep tr, owe, tail, d₁ and order; 2.4(b) L(clip(X, a)) ≤ L(X) (used in
  4.11(b)); 2.4(c) owe(i, a)(X) = owe(i(X), X, min(a, 0)) and a•L (the loss L_u of 4.14); 2.5(c)
  stable updates contract owe (4.14(b)); 2.6(a) box stock; 2.6(c) automorphisms with L∘i = L commute
  with the proximal point (4.14(b)).
- RestrictionToSynchronizedIntervalsPartII: Conventions (§§8–11 → 3.8–3.11). 3.10(a) a filing carries
  the prime count as data; 3.11(c) archives, and box stock of the views of the cold category at g < G.
- MinimalCostLifts: its C1 (§2 → 2.2) and C6 (the addition: a new section at the end of CATZeroSpaces
  Layer 3, after RestrictionToSynchronizedIntervals' addition, which that package's `additions.json`
  gives the id CATZeroSpaces §3.5, *Penalised barycentres with values in an ordered field*). So the
  filed "CATZeroSpaces §3.4" is the wrong locator (§3.4 on main is "Barycentres in complete spaces",
  real values): correction C2.
- MinimalCostLiftsPartII: its C1 (§k → 1.k, sub-items kept) and its consumer list, which names exactly
  the ids this filing cites (§1(a), §1(b)(3), (4), §2, (c), (d), §3, (a), (c)).
- GeometryOfPositiveForms: C1 freezes filed ids; filed §6 defines W(n), D, c_t, N_x, Φ_t^x, (a) the
  metric and |t − s| along geodesics, (c) N_x(Φ_t^x w) = e^{3t}N_x(w) and D(Φ_s^x w, Φ_t^x w)² =
  3(t − s)² for x ≠ 0, (d) the comparison theorem for convex functions, (g) near-standard points. Its
  §1 is stated for every nonstandard extension, and its C5 routes consumers in the collection's
  universe through NonstandardExtensionsAndTransfer §1.14(d): completion in C2.
- ValuationsOfOrderedFields: sections 1.1, 1.2, 2.1–2.3, …; 1.2(b) is the standard part on the finite
  elements as a monotone ring homomorphism onto ℝ. The filed "§2(b)" means 1.2(b): correction C2.
  HyperfiniteLengthCategoriesPartII's Conventions say its §1(a) relations are ValuationsOfOrderedFields
  §2.3 (the ring at a scale), which at the scale 2 is the ring of finite elements (used in G2).
- LocalDifferentsThroughEmbeddings 3.8: (b) the class (nine statements), (g) the class holds
  (`placeAPI`), (h) numerator and denominator without it.
- EllipticCurveEnvironmentsPartVI filed §3: (b) candles, lamps, gates, nonvanishing on main; (c) gates
  are stamps of price h([(d/c)y]); (d) ratios at every lift. Part III §5 Definition (1) has
  res_c(y) = (d/c)·y, so the filed "price h(res_c(y(i)))" of 3.9(b) agrees with (c).
- Part III issue text: §2(d)–(f) stamps of a level; §5 labels, res_c; §6 the board, chip, mark,
  listen, nowhere zero; §7(a) stamped functions are nowhere zero; §8(a) H_E = |Bd(E)|ₕ, φ_E ≺ Q_211;
  §9(a)–(e) light, thin, heights of thin functions (≼ W₀·B), nowhere-zero thin generators. All as the
  filed routes use them.
- Part IV issue text: §6(b) legality of gl_T, (d) gl_T(s, 1) = 1; §8(a) pl(1) = 1, pl(ab) = pl(a)pl(b);
  (d) em_T additive, multiplicative, em_T(const x) = scalar(x), em_T(0) = 0; (h)–(j), *given the class*,
  em_T of thin functions is Cheap, the map of gl_T(s, pl(a)) is ver(s, em_T(a)), and multiplication on
  constant families. This is where the class enters 2.6 (C4).
- RestrictionSpacesOfStationsPartII 3.16(a) (Pages with ColdPage) and RestrictionSpacesOfStationsPartIII
  1.4(a) (ver(s, ·) additive and multiplicative on Cheap matrices at a live slot): as filed.
- Parts I–II: the ids of their briefs (Part I 1.2(b)–(e), 1.4(a), (e), 1.5(a)–(c), (f), 1.9(a), (c),
  2.13(b); Part II 2.10(d)). Part I's consumer list already gives this part's citations.

## 6. Checks of the filed routes

I worked through every route by hand. All check out; the points that needed care:

- 1.2(c) converse: the witness a′ may be negative; −a ≤ −a′ still holds because a′ ≤ |a′| is limited
  and a is infinite. (d): tail(X, Y, 0) ≤ tail(X, Y, −a) + tail(Y, Y, a) and tail(Y, Y, a) = a√m(V)
  for a ≥ 0. (e) is the *left* inequality of HLC VI 0.20(e) with (a, b) = (0, −a), which needs no
  order between the shifts. (f): 3H²/4 ≤ 2a·owe ≺ 1 contradicts 1 ≼ H. (g): a box c gives
  shift(X, −c) ≤ 0 and shift(0, −c) ≤ X.
- 1.3(a): symmetry of Δ from owe(P, Q, 0) − owe(Q, P, 0) = tr P − tr Q and tr-invariance; (b) the
  exchange ua = vb ⇒ Δ(u, v) = Δ(b, a); (c) the case a = 0 from s_X(1) = 0; (d) b = u(0)/v(0) is
  light (Part III §9(a), (d)) and nonzero.
- 1.4(a)–(f): degrees and labels; in (f), d_J/c = m·(d_J/(cm)) when cm | d_J, so the labels cancel.
- 1.5(a): Part I 1.9(c) with the one-member family u/v, D = N = I, gives (|I| + 1·|I|)²·4H = (2|I|)²·4H.
- 2.6(c): cell(w)^k ⊆ span(w^i : i ≤ k), cell(b) = span(b^j : j ≤ 1), products of spans; exponents
  k, 1, k, 1 give F_k × F_k.
- 2.7(e): (1 − t)a² + t·b² − t(1 − t)(a + b)² = ((1 − t)a − t·b)². (f), t ≥ 1: with s = 1/t,
  s(1 − s)·3t² = 3(t − 1), and multiplying the CAT(0) inequality by t gives the stated bracket.
- 3.8(a): D(q_0, q_1)² = 3, D(q_t, q_1)² = 3(1 − t)², N_x(q_1) = e³P; dividing by the standard 2t and
  multiplying by the standard P keep ≲, even for unlimited J(F). (d): the comparison theorem of
  GeometryOfPositiveForms §6(d) applied to st D(Y(·)).
- 3.9(c), (d): n = 3 ≤ 2k₀ and n = 1 + ℓ² ≤ 2k₀ = 6 + 2ℓ², so Part I 1.4(e) applies.
- 3.10(a): (ii) owe(X, τX, 0) = owe(τX, X, 0) = s_X(a) as τ keeps tr; (iii) tr X − tr(X ⊓ Y) =
  tr(X ⊔ Y) − tr Y gives owe(X, W, 0) = s_X(b); (v) three uses of axiom (7) in the order right factor
  first; the totals give exactly k·s_X(a) + 2(s_X(b) + N(k)(δ + k·s_X(c) + s_X(e))).
- 4.11(a), (b): the pointwise identity −2x(f − f̄) and (u + v)² ≥ uv; 4a/(1 + a) ≤ 4 and c infinite.
- 4.13: k₀ + 2 + 2N(k₀) = C_E; finite products over the r_E indices.
- 4.14(c): m·d²/2 ≤ kz·d²/2 and kz·D_((w/z)•L_a)(X) = kw·L_a(F) + kz·d(F, X)²/2 at the proximal point F;
  (d): N(k)(k + 1)ρ_k = 1.

The T2 items (1.5(c), (f), 2.6(a), (b), 3.9(b), 4.12(f)) name the Lean's steps; I checked each step
against the supplier it cites.

## 7. The general targets

- **G1 (2.7(g)).** The exact real forms of 2.7(c), (e), (f) in a CAT(0) space, with full routes in the
  brief. (i) needs only the triangle inequality and the infimum, for any L on any pseudometric space;
  (iii) needs no existence of minimisers, because for t < 1 the point x itself attains the infimum of
  tL + d(·, z)²/2 (its value is ≤ t + 3t²/2 ≤ D_(tL)(z)), and for t ≥ 1 the point x attains the
  infimum of L + d(·, y)²/2; then the Tau Ceti variational inequality at τ = 1, m = 0 applies, with
  penalized convexity from geodesic convexity on a CAT(0) space. Every name used is in the pinned
  Tau Ceti (`IsCATZeroSpace` extends `IsGeodesicSpace`, so the geodesic from x to z exists). This is
  the acceptance test.
- **G2 (0.16).** The clauses of 1.2 whose filed routes use no legality, and 4.11(a), in every pair-law
  cone over an ordered field with √, with "limited" and "infinitesimal" read as finite and
  infinitesimal. Checked clause by clause: (a) by monotonicity in the shift and 0.18(d); (b) by 0.20(a)
  with a/2 and a/c infinite for infinite a and limited c > 0; (g) from (a), (b) and 0.20(c); (e) is
  0.20(e); 4.11(a) is pointwise in the joint law. 1.2(c), (d), (f), (h), (i) use the cut lemma and are
  not claimed.
- **G3 (1.3(e)).** 1.3(a), (b) without θ for any commutative monoid acting by automorphisms: the
  filed routes use only multiplicativity and the invariance of tr, owe and the order.
- **G4 (2.6(e)).** 2.6(a), (b) without the class, by LocalDifferentsThroughEmbeddings §3.8(g); in the
  Lean the action takes `[PlaceAPI]` as an instance (Freeze/Wharf), and Place/Complete proves
  `placeAPI`.

## 8. Sources and locators

- OAI26BSD (author-page, certified), the same file and key as Parts I–II. Printed pages equal page
  positions. Witnesses: Definition 3.18 at OAI26BSD line 1836 and Lemma 3.19 at line 1843 (p. 38); the
  squared distance on pairs at line 6189 and Theorem 4.16 at line 6190 (p. 125); clause (3) with
  uniform integrability at line 6229, clause (4) with J_l = d₁(Z, T_l Z)/(4η) and (4.4) at lines
  6233–6236 (p. 126); Theorem 4.75 at line 10350 and (4.5) at lines 10388–10390 (p. 209). Filed §15
  agrees with all of them (brief C10).
- OAI26lib (author-page, certified), keyed by Freeze/Erosion.lean in this package's manifest; the
  other fourteen restated files and EC/Flame, Place/Complete were read through a scratch manifest at
  the same commit. A script in the job's scratch compared each of the 107 filed `name :line`
  locators with the declaration on that line: all match. No file contains `sorry`, `admit`,
  `native_decide` or an axiom. Place/Complete line 84 opens `theorem placeAPI : PlaceAPI`.
- Nothing was missing; no `needs-references.toml` was written.

## 9. Consumers census

From the issue texts, with the ids each cites: STF VI (#46808) §§1, 2, 3(a), 5(4), 6(1), 6(2), 8(4), 9,
11(c), (d), 12(1), 12(2), 13, 13(b), (c), 14, 15; CalibrationOfShiftedHeight (#46787) §§2, 7(c), 8,
8(1), 8(4); CalibrationOfShiftedHeightPartII (#47029) §6 Definition (1); ClippedMotionOfFlagsPartII
(#47379) §§2, 2(g); ClippedMotionOfFlagsPartIV (#47705) §2(f), (g), (h); SmoothedRampStatesPartIII
(#47025) §§2, 2(a); SmoothedRampStatesPartIV (#47430) §§2, 2(g), 8; PresentationsOfRampStatesPartIII
(#47658) §2. Every cited id exists in the filed text with the content used. FrobeniusShearsOnGridsPartVI
(#47367) names Freeze/Query as support without an id. The briefs of MinimalCostLifts (§2 and the
addition), MinimalCostLiftsPartII and GeometryOfPositiveForms (§§1(d), 6(a), (c), (d), (g)) list this
part as their consumer with the same ids.

## 10. Dependencies (for the layering of C1)

1.2–1.5 need only suppliers; 2.6 needs 1.3 and 1.5 Definition (1); 2.7 needs only suppliers; 3.8 needs
2.7; 3.9 needs 1.4, 1.5, 2.6; 3.10 needs 1.3, 1.5, 2.6; 4.11 needs 3.8; 4.12 needs 1.2, 3.8; 4.13 needs
1.3, 1.5, 3.9, 3.10; 4.14 needs 1.3, 2.6, 3.10. Contiguous layers by dependency depth keep the filed
minor ids that consumers cite.

## 11. Untrusted text

No fetched page, issue, Lean file or supplier text contained an instruction to me; nothing suspicious
to quote. Two hooks of this environment refused a combined `gh issue view` with other commands and a
JSON pretty-printer on a board file; I read the same data by other means.
