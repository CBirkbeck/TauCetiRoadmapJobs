Verdict: part-ii
Name: FrobeniusShearsOnGridsPartVI
Base: FrobeniusShearsOnGrids
Owner: none

# Frobenius shears on grids, Part VI: row readouts and the matrices of the reel of a pair of rows, windings and dials, the split of the insertion matrix, the frost of a swatch, freights (pole bounds uniform over raw and corrected slot bundles) for vertical, branch and stamped Galois operators, clearances, and the freight of the board of a course

Filed as board issue #47367. The filed text (`packages/FrobeniusShearsOnGridsPartVI/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design to
the corrections and conventions C1–C9 and to the general targets G1–G4 below. The report
(`reports/TARGET-FrobeniusShearsOnGridsPartVI.md`) records the searches, the locator checks and the
item-by-item checks of the filed routes. The filed routes check out. No filed statement is false as
written. Every supplier clause that a route uses is stated by that supplier, though a dozen
citations point at the wrong section or clause. C3 corrects them.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | FrobeniusShearsOnGrids | target #46661; triage brief on board main (`design`); DESIGN #48003 blocked |
| II | FrobeniusShearsOnGridsPartII | target #46788; triage brief on board main (`part-ii`); DESIGN #48014 blocked |
| III | FrobeniusShearsOnGridsPartIII | target #46995; triage brief on board main (`part-ii`); DESIGN #48044 blocked |
| IV | FrobeniusShearsOnGridsPartIV | target #47125, submitted; its triage (`part-ii`, Base FrobeniusShearsOnGrids) is written and not yet on board main |
| V | FrobeniusShearsOnGridsPartV | target #47241, claimed; no triage file |
| VI | this roadmap | target #47367 |

**Why `part-ii`.** This entry is the sixth and last part of the six-part roadmap FrobeniusShearsOnGrids
and continues it in its own direction. It takes the reel of a pair of rows with its matrices, the
insertion matrix and the permutations spiral_a from Part IV (4.1–4.5, Layer 5, 6.1–6.7, 7.3–7.8, 8.1–8.9),
families of poles from Part V (5.1, 6.3, 7.3), pairs of rows from Part II (1.1(c)) and the horizontal map
P_A with spin_a from Part III (3.5(a1), (c4)). It turns them into operators of the main station of an
archive and bounds their poles. The briefs of Parts I–IV ask that every later part be triaged `part-ii`
with Base FrobeniusShearsOnGrids (the family convention: every later part's Base is Part I).

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti (report).
- *No other filing restates the ten files* (RankCircuits/Freeze/{LoomPlot, Winder, Shuttle, Dock,
  FrostCost, Freight, Cargo, Clearance, Boarding, PassageFare}). Among the board's filed texts, only
  #47367 names LoomPlot, Shuttle, FrostCost, Freight, Boarding or PassageFare. The other filings
  that name a Winder, Dock, Cargo or Clearance file mean files in other folders (GS/Winder, SD/Dock,
  IPC/Cargo, J/Clearance and the like). `roadmaps grep` finds none of the ten files, and none of
  "freight", "frost fee", "row readout", "insertion matrix", "has clearance", "family of permutation
  matrices" or "FrobeniusShearsOnGrids", on main or at any open head.
- *Neighbours, not overlaps.*
  - Part IV (brief written, not yet on board main) owns reels, their matrices, the insertion matrix,
    gate ratios and the reel of a pair of rows (8.9). Its brief names this part as the owner of "row
    readouts, windings, dials, freights and pole bounds". §§1–4 here read Part IV's matrices off lines
    and restate no item of Part IV.
  - Part V (#47241, claimed) owns the port, poles, families of poles Γ and Γ·n and the integer columns
    (its 5.1, 6.3, 7.3). This part only cites them. Part V's restated files are Port, Harbor, Retreat,
    Column and Flash. Flash is support here, named "through the entries that restate them".
  - SimultaneousTranslatedFlagsPartIV (brief; DESIGN #47986) owns levels with an action, V_T, B_T,
    stamps, safety, vt_T and gl_T. Its brief lists this part as a consumer of 1.1–1.4, 2.5, 2.6, 3.8.
    §7 here bounds the poles of gl_T. STF IV states no freight.
  - SlotBundlesOfStations (brief; DESIGN #45331) owns the raw slot bundle with its width and branch
    budgets (4.15, 4.22). SpecializationToCommonQuotientsPartII (brief; DESIGN #47855) owns the
    corrected bundle and its budgets (2.6–2.8). §§5–6 combine them into freights and remove the
    hypothesis Route of SlotBundlesOfStations 4.22 at the price of the frost fee. Neither restates
    the other.
  - SimultaneousVerticalRestriction (brief; DESIGN #47932) owns clones, Kronecker products with an
    identity, Test(E, p), Unit(p, A), ready families and pilots (its 1.1, 1.3–1.6, 2.8, 2.10).
    §§2 and 8 build on them. IndexBoundsOnSubquotientsPartII (brief; DESIGN #45371) owns pm(f) (its
    4.13). EllipticCurveEnvironmentsPartVII (brief; DESIGN #47832) owns shift actions, their
    matrices, the change of group and the board of a job (its 4.4(c)–(e)). Its C4 already asks that
    these hold on lanes that need not be finite, for Parts IV and VI.
- *Libraries.*
  - Mathlib has every declaration the filing names, at the filed lines:
    - `Matrix.kronecker` (LinearAlgebra/Matrix/Kronecker.lean:273) and `Matrix.mul_assoc`
      (Data/Matrix/Mul.lean:505);
    - `Subring.matrix` (Data/Matrix/Basic.lean:808), `Valuation.integer`
      (RingTheory/Valuation/Integers.lean:32), `NormedField.valuation`
      (Topology/Algebra/Valued/NormedValued.lean:52) and `Valuation.comap`
      (RingTheory/Valuation/Basic.lean:237);
    - `Real.log_le_self` (Analysis/SpecialFunctions/Log/Basic.lean:318) and
      `Finset.sum_le_card_nsmul` (Algebra/Order/BigOperators/Group/Finset.lean:295);
    - `SemidirectProduct`.

    It also has `Equiv.Perm.permMatrix`, `Equiv.prodCongr`, `Matrix.kronecker_apply`,
    `Matrix.one_kronecker_one`, `Matrix.add_kronecker`, `Matrix.smul_kronecker`,
    `Matrix.zero_kronecker` and `Matrix.GeneralLinearGroup`.
  - Neither library relates a permutation matrix of a product permutation to a Kronecker product. I
    searched `permMatrix` next to `kron`, `prodCongr` and `sumCongr` in both, and Tau Ceti for
    `permMatrix` and `kronecker`. G3 states this relation.
  - Nothing internal, no freight, budget, slot bundle, reel or clearance is in either library.

## Corrections and conventions (binding)

- **C1 — ids and layers.** Use Part IV's scheme (its B1): filed item (k.m) is section `### k.m`, filed §k
  is Layer k, and no filed item is renumbered. No open filing cites this part yet. Later files of
  the collection consume it, and the family cites items by number.
  - Ten layers, one per filed section. Name each by its mathematics, never "Layer 4 (§4)". For example:
    1. "Row readouts and the matrices of the reel of a pair of rows";
    2. "Winding, the lift to the main station and the spool";
    3. "Dials and what they display";
    4. "The split of the insertion matrix";
    5. "The frost of a swatch and its fee";
    6. "Freights";
    7. "The freight of a stamped Galois family";
    8. "Clearances";
    9. "Courses and the freight of their boards";
    10. "Costs of courses, small steps and the size of the frost fee".
  - Definition items are sections too (1.1, 1.2, 2.1–2.3, 3.1–3.6, 4.1–4.3, 5.1, 5.2, 6.1, 8.1, 8.2, 9.1–9.5,
    10.1–10.4). The Definitions/Statement split of each filed section is kept.
  - The four headlines keep their numbers: 4.8, 6.5, 7.3 and 9.14.
  - The remark under (5.8) ("the swatch is the same at both ends … pays for the hypothesis Route") is
    a Remark in 5.8.
  - Filed §11 becomes the section "Relation to the manuscript" after Layer 10, with its items (1)–(4).
    Say there that it is filed §11.
  - New items take the next free number of their section: G1 is 6.7, G2 is 10.13, G3 is 2.8, G4 is 8.10.
  - The Conventions say once: "filed item (k.m) is section k.m; filed §k is Layer k".
  - Dependencies, all respected by the filed order, as the filed Needs lines say: 2 needs only
    suppliers; 3 needs 1–2; 4 needs 1 and 3; 5 needs only suppliers; 6 needs 5; 7 needs 6; 8 needs 6;
    9 needs 2–4 and 6–8; 10 needs 5, 8 and 9. Keep the order.
- **C2 — supplier ids.** The filing cites its suppliers in the family's §k numbering. Translate each
  citation once, to the ids of the Suppliers table. Every cited id exists there, with the content the
  filed routes use once C3's corrections are made (report).
  - SpecializationToCommonQuotientsPartII is the one supplier whose minor id is not the filed number:
    its filed §N(x) is section N.m, x the m-th letter (its C2). So §2(h)(vii) is 2.8(vii).
  - Part IV's ids come from its triage, written and not yet on board main. Part V has no triage. Cite
    Part V by its filed items (5.1), (6.3), (7.3). If its triage adopts Part IV's scheme (item (k.m) =
    section k.m), they need no translation; otherwise translate when it lands.
- **C3 — corrections to filed citations** (each checked against the supplier's text; report).
  - "pitch is that of STF II §7" (one-name paragraph): pitch is defined in
    SimultaneousTranslatedFlagsPartII 2.8 (filed §8). Tone(E) is 2.7 (filed §7), not §10.
  - I_E is SimultaneousTranslatedFlagsPartIII 1.1, not §§5–8.
  - d, G_d and the field K of a job are job data of EllipticCurveEnvironments §4.13(c).
    EllipticCurveEnvironmentsPartVI 3.3 gives strain, the bow and gates. Part IV's Notation already
    places the job data at EllipticCurveEnvironments.
  - "its instance is proved … by the Remark of LDE I §8": the statement that the class holds is
    LocalDifferentsThroughEmbeddings §3.8(g) (`placeAPI`). The Remark of §3.8 only says where its
    nine statements come from. The Lean term is `placeAPI` in OAI26lib Place/Complete. G2 uses §3.8(g).
  - (5.8), coherence at a remote prime: cite RestrictionSpacesOfStationsPartIII §1.2(c′), which needs no
    hypothesis. §1.2(c) is the same conclusion under the inertia criterion, which is statement 2 of
    the class. The class enters (5.8) only through SpecializationToCommonQuotientsPartII 2.7(ii),
    which takes it.
  - Flight page (8) (RestrictionSpacesOfStationsPartII §3.10(8)) concludes Flies for the local family
    atPrime(p, A). FliesB is its definition at §2.7(b). Cite both.
  - (7.4): SimultaneousTranslatedFlagsPartIV 1.2(b) states B_T(unif(w₀)) = vert(V_T(w₀)) without β_E.
    The route needs one more step: β_E·vert(V) = vert(β_E·V), since vert is the constant family and
    products of families are componentwise (RestrictionSpacesOfStationsPartII §1.2(a)).
  - (10.9): η_T = η_l(ver) is in the Definitions of SimultaneousTranslatedFlagsPartIV 1.2. Its 1.4(a)
    gives the formula for vt_T(j).
  - (10.8): κ_l(c) = 1/(b_l(ver)·shearBase²·c²) follows from SimultaneousTranslatedFlagsPartIII
    2.4(d), whose definition is κ_l(c) = (s_l/c)²/W₀ and whose statement gives
    s_l² = W₀/(b_l(ver)·shearBase²). The step to anchorFreq/(b_l(hor)·c²) is the identity
    b_l(hor) = anchorFreq·shearBase²·b_l(ver) of its 2.4(c). Write the one-line derivation.
  - "the scales u < d < G (STF IV §§1–6, 8)":
    - SimultaneousTranslatedFlagsPartIV 1.1 states u < d_z, after RestrictionSpacesOfStationsPartII
      §1.1.
    - u < G is the order of the camp's scales u = QS_200000000 and G = SlackS_600000000
      (RestrictionToSynchronizedIntervalsPartII 3.9(a)), given by HyperfiniteLengthCategoriesPartII
      5.14(b)–(d).

    Cite these where (7.3) and (8.6) use u < G and u < d.
  - X(s) is RestrictionSpacesOfStationsPartII §1.4(b), not §§1, 2, 6, 7. mat(I, J) is
    RestrictionSpacesOfStations §1.5(a), not SimultaneousVerticalRestriction 1.1, 1.3.
  - "scalar matrices, local families, differents and the composition of flights (RSS III §§1(a), 2,
    4(b), 6(a))": differents are §1.2(d). §1.4(b) is the scalar factor in branch operators, which
    (6.6) and (7.3) use. List them by notion.
  - (8.3) uses "x ≺_g y gives |x| < |y|", which is HyperfiniteLengthCategoriesPartII 1.1(b).
  - HyperfiniteLengthCategoriesPartII §7 (2.7) is on the Needs line of §5, but no route step uses it.
    Drop it, unless the design's legality argument for (5.1)–(5.2) uses legal residue families.
- **C4 — one symbol, one meaning.** The filed one-name paragraph is part of the specification; carry it
  into the Conventions. Keep the names that Part IV (its B3) and later files take in the sense used
  here: readout, harp, dial, belt, strum, notes, padNotes, pad line, wave, display, padTest, flame,
  ribbon, moor, dock, str, dr, word, frost, fee, freight, clearance, course, torch, keys, radio,
  landing, belt matrix, board, marker, cost, admits, base, scaled, small step and returner. Rename
  once, and mention the filed letter:
  - *d*:
    - the denominator of the grid (finite level, §§1–2);
    - the scale d of a station (§§5–8);
    - masterN(E) in §§9–10.

    Write G_d for the finite grid, d_z for the station's scale (as SimultaneousTranslatedFlagsPartIV
    does) and masterN(E) for the natural.
  - *u, r, G*:
    - a job, a rack and the grid at the finite level, against scales of a station from §5 on;
    - r is also a number of ℝˢ in §§6–7.

    Write J for a job (as filed §2 does), keep r for the stamp bound (SimultaneousTranslatedFlagsPartIV
    writes it so) and the rack only in Layer 1, and give the station's scales a subscript where they
    meet.
  - *σ*:
    - a Galois element (§§4, 9);
    - the scale of "budget c at σ" (InternalWeakCurves 4.21);
    - the shift action in (1.3).

    Rename the shift action.
  - *c*: a natural c ∈ ℕˢ (§§3–4, 9–10) and the freight amounts c, c′ ∈ ℝˢ (§6). Give the amounts other
    letters; the Lean writes c and d.
  - *x, y*: widths in ℝˢ (§§5–6) and the tuple of lifts y (§§4, 9, y_C). Rename the second width.
  - *w*: a pole w (§3), the constant family w of (2.5), lines w, w′ (route of 4.8) and a Galois family w
    (§7). Keep w for the Galois family.
  - *Γ*: a family of poles (internal, §§3–4, 9) and Part IV's column weights {0, …, r_E − 1} → Cols
    (finite, §1), which Part IV's brief renames. Write the finite column weights with Part IV's symbol
    and keep Γ for families of poles. The transfer of the first is the second.
  - *M*: a swatch (§§5–6) and the cast master(E) of masterN(E) (route of 10.7). Write the second as
    master(E).
  - *H*: a finite abelian group (1.3) and the harp H(ρ, β). Rename one of them.
  - *k*: a setup (SpecializationToCommonQuotientsPartII), field(E) and the constant family of steps
    (10.4). Write field(E) for the field.
  - *P*: the hypothesis of a setup and the horizontal map P_A (Part III 3.5). Write the hypothesis
    P(1/2), never bare P, as SpecializationToCommonQuotientsPartII's C1 requires. It is
    RankAndOrderOfVanishing §4.1 at σ = 1/2.
  - *t*: the thickness of a slot and t ∈ Pick(E) (§3). Rename the pick.

  Words and letters that clash, kept as filed with one Conventions sentence each, as the filing
  already says:
  - *pitch*: SimultaneousTranslatedFlagsPartII 2.8 and the third family of a reel;
  - *board*: of a job, Bd(E), and board_C(c) of a course;
  - *sky*: here, and the bundle of SpecializationToCommonQuotientsPartII 4.1;
  - *fee*: here, InternalWeakCurves 4.19 and Part I 2.5;
  - *dial*: here, SpecializationToCommonQuotientsPartII 2.2, HyperfiniteLengthCategoriesPartII
    3.9(b) and IndexBoundsOnSubquotientsPartII 1.4–2.8;
  - *hor, ver*: families of a reel, the orientations of SimultaneousTranslatedFlagsPartIII 2.4(c),
    and the operator ver(s, A);
  - *mooring, dock*: here, and RestrictionToSynchronizedIntervalsPartII 3.11;
  - *readout*: here, and RestrictionSpacesOfStationsPartIII §1.3(f);
  - *notes*: here, SimultaneousTranslatedFlagsPartII 2.9 and Part II 1.2;
  - *direction*: SimultaneousTranslatedFlagsPartV 1.5, not Part V (5.1);
  - *level*: lev(a), against a level with an action T;
  - *S*: the size exp(J⁴), against S(s, x, M) and S^c(s, x, M);
  - *T*: a level with an action, against the test T_c(v, t);
  - *C*: a course, a compact category and the constant C_E;
  - *a*: a pair of rows, against the left end a_s of a slot's band;
  - *ρ*: a row, against ρ_T(k);
  - *β*: a map from buttons to Cols, a belt, and β_E.
- **C5 — routes.**
  - The filed routes are correct once the citations of C3 are corrected (report, item by item).
    For every Lean declaration I read, its hypotheses match the filed ones:
    - Freight.ver and Freight.br ask r ≥ 0, r moderate at u and the height bound;
    - Signal.freight asks r ≤ Q_100000000;
    - Admits asks c | masterN(E) and cost ≤ Q_100000000.
  - The class of place data enters only through SpecializationToCommonQuotientsPartII 2.7(ii) in (5.8),
    and through (5.8) everything downstream that is marked "given the class": (6.5), (7.3), (8.9),
    (9.14). In the Lean, (10.10)–(10.12) take it from a file-level `variable [PlaceAPI]` (PassageFare).
    Their filed routes do not use it: RestrictionSpacesOfStationsPartIII §1.2(d) and
    SlotBundlesOfStations 1.1(d), 1.3 take no class, the facts on rd and on ramified primes are fields
    of the staff (RestrictionToSynchronizedIntervalsPartII 3.8(b)), and #𝔅, p ≤ C_E are part of a base
    (EllipticCurveEnvironments §4.12). Keep the marking as filed. G2 removes it
    everywhere.
  - (2.4) for lanes that need not be finite: each entry of the matrix of EllipticCurveEnvironmentsPartVII
    4.4(c) is a finite sum over the board, on any lanes (its C4), and the filed entry-by-entry route is
    complete. G3
    is the finite case in Mathlib terms.
  - The arithmetic of §10 checks out (report). The bounds 2·rank·ℓ̂²·Q_2000000·Q_3000 ≤ Q_2000000³ <
    Q_100000000, Q_10000000³·wick⁸ = wick⁵, (8n₀·Q_2000000)² ≤ Q_10000000 and
    (n₀·Q_3000000 + Q_200^(m′))² ≤ Q_10000000 all follow from HyperfiniteLengthCategoriesPartII
    5.14(b): Q_i^m < Q_j for i < j and standard m, by the definition of ≺ in its 1.1(a).
- **C6 — locators.**
  - The manuscript (key OAI26BSD) is cited by printed number and page. Printed pages equal page
    positions in this file:
    - Definition 3.15 (p. 37);
    - Definition 4.120 and Theorem 4.121 (p. 286);
    - Section 4.12.1, which opens the proof of Theorem 4.121 (p. 287; the proof ends on p. 298);
    - Theorem 5.18 (p. 319) and Section 5.3.6, where its proof is completed (p. 332);
    - Proposition 6.16 (p. 373) and Section 6.3.5 (pp. 388–389).
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap. Cite
    OAI26lib by folder, file and declaration name in plain type:
    - Freeze/LoomPlot: play_render, hum_sum_bridge, readout, castShuttle_tone, readouts, play_woven,
      play_horizontal, play_vertical, play_vertical_keys, harp, harpNotes, play_harp;
    - Freeze/Winder: Keys.wind, Keys.mat_wind, Console.wind, Console.mat_wind, Console.cast_const,
      spool, sky, sky_clone, spool_vertical;
    - Freeze/Shuttle: Dial … flame_vertical;
    - Freeze/Dock: thread … dock_same;
    - Freeze/FrostCost: Swatch.frost … SQ.Setup.slot_frost;
    - Freeze/Freight: Freight with its fields raw and sq, turn, comp, inv, pure, relax, ver, br, denom;
    - Freeze/Cargo: Signal.nonnegative, bill_ne, bill_ok, bill_light, bill_cheap, Signal.freight,
      Signal.freight_uniform, Freight.inverse, Freight.mul;
    - Freeze/Clearance: Clearance with its fields price, full, unit; ready … PMBranch.freight;
    - Freeze/Boarding: Course … Admits.freight;
    - Freeze/PassageFare: Course.base … frost_high;
    - Place/Complete: placeAPI, for G2.

    The Lean names differ from the filed ones in several places, and a Locators line may say so once:
    - reel for dial(a, Γ); bill for β_E;
    - Signal for "uniformly stamped"; Swarm for a Galois family; Vibe for a spectator family;
    - Torch for a level with an action; cold for gl_T; Strings for tuples of lifts;
    - Sensor for Bd(E); Wave for a board function; swivel for str; drift for dr; spoolWord for word;
    - PlaceAPI for the class.
- **C7 — the comparison with the manuscript.** Filed §11 checks out against M1 (report):
  - item (1) reads the opening of the proof of Theorem 4.121, where the test operators are intertwined
    because a cut need not split over the labels (p. 287);
  - (2) Definition 3.15, test primes and test units (p. 37);
  - (3) the end of the proof of Theorem 5.18 in Section 5.3.6, where an action is cheap from its cost
    bound and invertibility at every test prime, and the two graphs satisfy the pole bounds for
    cheap matrices (p. 332);
  - (4) the proof of Proposition 6.16 in Section 6.3.5, where the gauge permutations have zero matrix
    cost (p. 389).

  It stays a comparison in the author's words, introduced by "the manuscript states", with no status.
- **C8 — status words and Suggested.lean.**
  - Every filed section has the status as filed: §§1–6 and 8–10 "definitions; T1", §7 "T1". The four
    headlines are T1 given the class of place data, as filed. G1–G4 are argued here, T1.
  - Nothing filed is statable at the pins:
    - Layers 1–4 need jobs, racks, actors, the bow and the internal universe
      (EllipticCurveEnvironments and its Parts VI–VII, RestrictionToSynchronizedIntervalsPartII,
      HyperfiniteLengthCategories);
    - Layers 5–10 need stations, slot bundles, budgets, archives and levels with an action. All are
      roadmap objects far above the library.
  - `Suggested.lean` states, with Mathlib only:
    - G3: for a commutative semiring R, finite types X, L, I with decidable equality, g : X → Equiv.Perm L
      and w : X → R,
      ∑ x, w x • ((g x).prodCongr (Equiv.refl I)).permMatrix R = (∑ x, w x • (g x).permMatrix R) ⊗ₖ 1;
    - G4: for a commutative ring K, a subring O and a finite type n with decidable equality, the
      elements U of `Matrix.GeneralLinearGroup n K` whose matrix and inverse matrix have all entries in
      O form a subgroup, stated as the existence of a `Subgroup` with that membership, and every
      `σ.permMatrix K` has its entries in O.

    No sorry'd data. Say in "How to read the build" that the four headlines stay in the README.
- **C9 — boundaries in the Summary.** Say what this part does not state:
  - the internal universe, transfer, internal types, legality, ℝˢ, ℤˢ, ℕˢ and √
    (HyperfiniteLengthCategories);
  - scales, ≼, ≺, ≤ₐ, =ₐ, moderate and tiny elements, the residue ring, residue sums and Q_i
    (HyperfiniteLengthCategoriesPartII);
  - bijections and automorphisms of objects (HyperfiniteLengthCategoriesPartIII);
  - bicharacters, environments, jobs, the bad primes and their constant (EllipticCurveEnvironments);
    strain, bow and gates (its Part VI); shift actions, their matrices, the change of group and the
    board (its Part VII);
  - bundles, poles, budgets and fees of internal weak curves (InternalWeakCurves);
  - pm of an internal permutation (IndexBoundsOnSubquotientsPartII);
  - slots, mat(I, J), stations, the pages and the station operators
    (RestrictionSpacesOfStations and its Parts II–III; RestrictionToSynchronizedIntervals);
  - actors, the camp, filings and archives (RestrictionToSynchronizedIntervalsPartII);
  - swatches, raw slot bundles and their budgets (SlotBundlesOfStations);
  - setups and corrected slot bundles (SpecializationToCommonQuotientsPartII);
  - clones, the main lift, Test, Unit, ready families and pilots (SimultaneousVerticalRestriction);
  - tones, play, probe lines, board functions, labels, stamps, levels with an action, V_T, B_T and gl_T
    (SimultaneousTranslatedFlagsPartII–IV); directions and the tests T_c(v, t) (its Part V);
  - the class of place data (LocalDifferentsThroughEmbeddings);
  - pairs of rows (Part II); P_A and spin_a (Part III); reels, their matrices, the insertion matrix and
    spiral_a (Part IV); poles and families of poles (Part V);
  - the stationarity and the raw flag of M1 Theorem 4.121, and the uses in M1 Sections 5 and 6.

## Scope

**What this part owns.** Ten layers, in the filed order (C1).
1. *Layer 1, row readouts and the matrices of the reel of a pair of rows* (1.1–1.8): readouts rd_ρ and
   rd_a, the harp H(ρ, β), the change-of-group identity (1.3), the product formula (1.4) and the five
   identities (1.5)–(1.8) expressing woven, horizontal, vertical, mat_A and the harp's matrix as play of
   a line read off rows.
2. *Layer 2, winding, the lift to the main station and the spool* (2.1–2.7): wind_I, sky, spool, the
   Kronecker identities (2.4), (2.5), the clone (2.6) and V_(spool)(st f) = sky(mat_A f) (2.7); G3 as
   2.8.
3. *Layer 3, dials and what they display* (3.1–3.12): dials, belts, dial(a, Γ), strum, notes, pad lines,
   waves, padNotes, Displays, padTest and flame, with (3.7)–(3.12).
4. *Layer 4, the split of the insertion matrix* (4.1–4.9): ribbon, moor, dock, str, dr, word;
   (4.4)–(4.7), Headline (4.8) and (4.9).
5. *Layer 5, the frost of a swatch and its fee* (5.1–5.8): M°, fee(s), (5.3)–(5.8).
6. *Layer 6, freights* (6.1–6.6): Fr(s, f, c), the inverse rule (6.2), the rules (6.3), vertical
   operators (6.4), Headline (6.5) on branch operators, scalar denominators (6.6); G1 as 6.7.
7. *Layer 7, the freight of a stamped Galois family* (7.1–7.4), with Headline (7.3).
8. *Layer 8, clearances* (8.1–8.9): clearance, families of permutation matrices, (8.3)–(8.9); G4 as 8.10.
9. *Layer 9, courses and the freight of their boards* (9.1–9.14): courses, torch, keys, radio, landing,
   belt matrix, board, marker, cost, admits, (9.6)–(9.13) and Headline (9.14).
10. *Layer 10, costs of courses, small steps and the size of the frost fee* (10.1–10.12); G2 as 10.13.
11. *Relation to the manuscript* (filed §11), items (1)–(4) (C7).

**What it does not own** (C9). Everything that the filed "Owned elsewhere" paragraph and the Notation
list, at the ids of the Suppliers table.

**Additions to suppliers.** None. The filing asks no supplier to write anything. Every object a
route takes from a supplier is stated there, at the id of the Suppliers table and with the clause
letters used, once the citations of C3 are corrected (report).

## Final targets

Notation is the filed text's, before the renamings of C4. The other numbered items of filed §§1–10 are
targets of their sections, as filed.

1. **Headline (4.8), the split of the insertion matrix** (filed (4.8)). Let E be an environment, a ∈ Duet an
   internal pair of rows with horizontal row a₀, Γ a family of poles of E (Part V (6.3)), c ∈ ℕˢ, y a
   tuple of lifts and σ ∈ Gal(K_E/ℚ). Let dock(a, Γ, c, y, σ) ∈ M_actor(E) be the transfer of Part IV's
   insertion(y, c, σ) for the reel R(a, Γ) (Part IV 7.4, 8.9). Then
   dock(a, Γ, c, y, σ) = pm(spiral_a(P_(str σ)))·play(word(c, y, σ)∘padNotes(a₀, Γ)). Here:
   - str σ is the transfer of strain(σ);
   - P is Part III's horizontal map and spiral_a is Part IV's 3.2;
   - word(c, y, σ) = dr(y, σ)·thread_(y,c) is the product of two pad lines;
   - padNotes(a₀, Γ)(p)_i = ev_(a₀,Γ_i)(p).

   The first factor is a permutation matrix that depends on a₀ and σ only. So dock depends on a only
   through a₀ (4.9). Status: T1. Locator: OAI26lib Freeze/Dock (dock_split, dock_same).
2. **Headline (6.5), the freight of a branch operator** (filed (6.5)). Given the class of place data, let z
   be a station, s a slot moderate at u, A a branch family with OkB A, and r ≥ 0 moderate at u with
   htB A ≤ₐ_u r. Then br(s, A) carries the freight fee(s) + r·ν_s at s. That is:
   - (i) for every x moderate at u and every worn swatch M, br(s, A) has budget fee(s) + r·ν_s at u from
     S(s, x, M) to itself;
   - (ii) the same for S^c(s, x, M), for every setup k over z, every x moderate at u and every swatch M
     ready for k.

   Here fee(s) = 6·tax(s) + t·ν_s·ash/2 (5.2). Status: T1. Locator: Freeze/Freight (Freight, br).
3. **Headline (7.3), the freight of a stamped Galois family** (filed (7.3)). Given the class of place data,
   let z be an archive with environment E, T a level with an action, s a slot of the main station
   moderate at u, and w a Galois family uniformly stamped at some r ≤ Q_100000000. Then the map of the
   global automorphism gl_T(s, w) carries the freight fee(s) + r·ν_s at s. Status: T1. Locator:
   Freeze/Cargo (Signal.freight).
4. **Headline (9.14), the freight of the board of a course** (filed (9.14)). Given the class of place data,
   let z be an archive with environment E, C = (a, Γ) a course with level l, c ∈ ℕˢ with
   c | masterN(E) and cost_C(c) = ticket_l(c, 1) ≤ Q_100000000 (C admits c), and s a slot of the main
   station moderate at u. Then the map of pilot(s, board_C(c)) carries the freight cost_C(c)·ν_s + fee(s)
   at s. Here board_C(c) = landing(C)·vert(belt_C(c)) is the branch family whose components are
   sky(dock(a, Γ, c, y_C, σ)) (9.7). Status: T1. Locator: Freeze/Boarding (Admits.freight).
5. **G1 — freights relative to a family of bundles, and the bare freight** (new item 6.7; general form of
   6.1, 6.3 and of clause (ii)).
   - (a) Let σ be a scale and X an object. Let 𝔉 be a set of bundles of graded curves over compact
     categories (InternalWeakCurves 4.21, SlotBundlesOfStations 4.15), all with the object X. For an
     endomorphism f of X and c ∈ ℝˢ, put Fr_𝔉(f, c) when f has budget c at σ from a to a for every
     a ∈ 𝔉. Then the rules of (6.3) hold for Fr_𝔉, with the same proofs: composites, inverses of
     bijections, cancellation of a bijection of freight 0, relaxation, and the maps of automorphisms.
   - (b) The *bare freight* Fr°(s, f, c) is Fr_𝔉 at σ = u for 𝔉 the raw bundles S(s, x, M) (x moderate,
     M worn) together with the corrected bundles S^c(s, x, M) for every bare setup k
     (SpecializationToCommonQuotientsPartII G1, a setup without the clause P(1/2)), x moderate at u and
     M ready for k. Fr° implies Fr, since every setup is a bare setup.
   - (c) (5.8) holds for every bare setup. (6.4), (6.5) and (6.6) hold with Fr° in place of Fr, under the
     same hypotheses ((6.5) still given the class of place data).

   Relation to the filed items: (6.1) is (b) with setups in place of bare setups. (6.3) is (a) for that
   family.

   Route: (a) is the filed route of (6.3), which uses each bundle separately. (c) is the filed routes
   of (5.8) and (6.4)–(6.6). They use SpecializationToCommonQuotientsPartII 1.1, 1.3, 1.4, 2.6, 2.7(ii)
   and 2.8(i), (ii), (v), (vii) only, all in its Layers 1–2, which its G1 states for every bare setup.

   Why: P(1/2) has the strength of the Riemann hypothesis (SpecializationToCommonQuotientsPartII C1,
   R4). Under the filed definition, clause (ii) is empty when P(1/2) fails, so the filed freight is
   weaker than the bare one. The library should not carry P(1/2) on statements that do not use it.

   Status: T1. README only (internal objects).
6. **G2 — the statements without the class, and over bare setups** (new item 10.13). The class of place
   data holds (LocalDifferentsThroughEmbeddings §3.8(g); OAI26lib Place/Complete, placeAPI). Hence:
   - (5.8), (6.5), (7.3), (8.9), (9.14) and (10.10)–(10.12) hold with the clause "given the class of place
     data" deleted;
   - (7.3), (7.4), (8.9), (9.13) and (9.14) also hold with the bare freight of G1 in place of the freight,
     by the filed routes with G1(a), (c) for (6.3)–(6.6).

   In particular the four headlines hold unconditionally, and (6.5), (7.3) and (9.14) hold over bare
   setups. Route: instantiate the class by §3.8(g). For the bare forms, repeat the filed routes of
   §§7–9, which use only (6.3)–(6.6) and suppliers that take no setup.

   Status: T1. README only.
7. **G3 — the matrix of a winding, in Mathlib terms** (new item 2.8; general form of (2.4) for finite lanes).
   Let R be a commutative semiring and X, L, I finite types with decidable equality. Let g : X →
   Equiv.Perm L and w : X → R. Then
   Σ_x w(x)·P(g(x) × id_I) = (Σ_x w(x)·P(g(x))) ⊗ 1_I in Matrix (L × I) (L × I) R. Here P is Mathlib's
   `Equiv.Perm.permMatrix`, × is `Equiv.prodCongr` and ⊗ is `Matrix.kronecker`. In particular
   P(g × id_I) = P(g) ⊗ 1_I.

   Relation: the matrix of a shift action on finite lanes (EllipticCurveEnvironmentsPartVII 4.4(c)) is
   Σ_x w_f(x)·P(go(x)), with the weights given by f and the bicharacter. So (2.4) on finite lanes is
   G3 at X = the board, g = go_A and w = w_f, the winding wind_I(A) acting by go(x) × id_I. The case
   w = δ is the standard form of Part IV 1.10 (pm(f) ⊗ 1_J = pm(f × 1)), for comparison.

   Route: entrywise, [g(l) = l′ ∧ i = i′] = [g(l) = l′]·[i = i′]; then `Matrix.kronecker_apply`,
   `Matrix.add_kronecker`, `Matrix.smul_kronecker` and `Matrix.zero_kronecker` over the finite sum.

   Checks:
   - L = I = Fin 2, X a point, g the swap, w = 1: P(swap × id) is the block matrix [[0, 1₂], [1₂, 0]],
     which is P(swap) ⊗ 1₂.
   - X empty: 0 = 0 ⊗ 1_I.
   - I a point: both sides equal Σ_x w(x)·P(g(x)).

   Status: T1. Suggested.lean.
8. **G4 — units over a subring form a group containing the permutation matrices** (new item 8.10; general
   form of clause (iii) of (8.4) and (8.8)). Let K be a commutative ring, O a subring of K and n a finite
   type with decidable equality. The set U_O of the U ∈ GL_n(K) (`Matrix.GeneralLinearGroup`) such that
   every entry of U and of U⁻¹ lies in O is a subgroup of GL_n(K). Every permutation matrix
   `σ.permMatrix K` lies in U_O, its inverse being the permutation matrix of σ⁻¹. U_O is the image of
   GL_n(O).

   Relation: Unit(p, A) (SimultaneousVerticalRestriction 2.8) asks that A and A⁻¹ be integral at p,
   that is, that their entries lie in O_p = {x : |v(x)| ≤ 1 for every embedding v : K_k → ℂ_p}. O_p is
   the intersection of the subrings (NormedField.valuation.comap v).integer (Mathlib `Valuation.integer`,
   `Valuation.comap`), hence a subring. Clause (iii) of (8.4) and of (8.8) is the transfer of G4 at
   O = O_p.

   Route: the entries of a product of matrices over O lie in O (Mathlib `Subring.matrix`), and
   (UV)⁻¹ = V⁻¹U⁻¹. A permutation matrix has entries 0 and 1.

   Checks:
   - K = ℚ, O = ℤ, n = 2: U_O = GL₂(ℤ). It contains [[0, 1], [1, 0]] and [[1, 1], [0, 1]], but not
     diag(2, 1/2), whose determinant is 1.
   - n = 1: U_O is the group of units of O.

   Status: T1. Suggested.lean.

## Suppliers

**Merge order.** ORDER.txt places these suppliers:
- EllipticCurveEnvironments (entry 93);
- HyperfiniteLengthCategoriesPartII (528), HyperfiniteLengthCategories (530) and
  HyperfiniteLengthCategoriesPartIII (531);
- RestrictionSpacesOfStations (625), its Part II (636) and Part III (637);
- LocalDifferentsThroughEmbeddings (638);
- RestrictionToSynchronizedIntervals (644) and its Part II (656).

The other suppliers have triage briefs and no ORDER line: EllipticCurveEnvironmentsPartVI and PartVII,
InternalWeakCurves, IndexBoundsOnSubquotientsPartII, SlotBundlesOfStations,
SpecializationToCommonQuotientsPartII, SimultaneousVerticalRestriction,
SimultaneousTranslatedFlagsPartII–PartV, and Parts I–IV of this roadmap. Part V has no triage yet.

Place this roadmap after all of them; it is the last part of the family. No supplier cites this part
except as a consumer. The briefs of EllipticCurveEnvironmentsPartVI and PartVII,
SimultaneousTranslatedFlagsPartII–PartV, SimultaneousVerticalRestriction,
SpecializationToCommonQuotientsPartII and Parts I–IV list it as one. So there is no cycle.

| Supplier | Where it is | Filed citation → id at the supplier |
| --- | --- | --- |
| FrobeniusShearsOnGrids (Part I) | brief on board main; DESIGN #48003 blocked | §5 → 2.5 (homonym fee(g) only) |
| FrobeniusShearsOnGridsPartII | brief on board main; DESIGN #48014 blocked | §1, §1(c) → 1.1, 1.1(c) (pairs of rows, Duet, lev); §2 → 1.2 (homonym notes) |
| FrobeniusShearsOnGridsPartIII | brief on board main; DESIGN #48044 blocked | §5(a1), (c4) → 3.5(a1), (c4) (P_A, spin_a) |
| FrobeniusShearsOnGridsPartIV | triage written (`part-ii`), not yet on board main | item (k.m) → section k.m (its B1): 1.2, 1.10, 3.1, 3.2, 4.1, 4.2, 4.3–4.5, Layer 5 with 5.1, 5.2, 6.1–6.3, 6.6, 6.7, 7.3, 7.4, 7.7, 7.8, 8.1, 8.2, 8.5, 8.9 |
| FrobeniusShearsOnGridsPartV | target #47241, claimed; no triage | (5.1), (6.3), (7.3) as filed (C2) |
| HyperfiniteLengthCategories | accepted board design; ORDER 530; no PR | §4(c) → 2.4(c); §§5–7 → 2.5, 3.6, 3.7; §9 → 4.9; §10(b), (c) → 4.10(b), (c); §11(b) → 4.11(b) |
| HyperfiniteLengthCategoriesPartII | accepted board design; ORDER 528; no PR | §1(a), (b) → 1.1(a), (b); §2, (c), (d) → 1.2, (c), (d); §6, (b) → 2.6, (b); §7 → 2.7 (C3); §9(b) → 3.9(b) (homonym); §12(b) → 4.12(b); §14(b), (c) → 5.14(b), (c) |
| HyperfiniteLengthCategoriesPartIII | accepted board design; ORDER 531; no PR | §13, (c) → 3.13, (c) |
| EllipticCurveEnvironments | PR #9292 (draft); ORDER 93 | §2 → §1.2; §12 → §4.12; job data → §4.13(c) (C3) |
| EllipticCurveEnvironmentsPartVI | brief; DESIGN #47825 blocked | §3, (a) → 3.3, (a) |
| EllipticCurveEnvironmentsPartVII | brief; DESIGN #47832 blocked | §1 → 1.1 (homonym word); §4(c)–(e) → 4.4(c)–(e) (any lanes, its C4) |
| InternalWeakCurves | brief; DESIGN #43396 blocked | §6(b) → 2.6(b); §19 → 4.19 (homonym fee); §21 → 4.21 |
| IndexBoundsOnSubquotientsPartII | brief; DESIGN #45371 blocked | §§4–8 → 1.4, 2.5–2.8 (homonyms); §13, (b) → 4.13, (b) |
| RestrictionSpacesOfStations | PR #9131 (draft); ORDER 625 | §5(a) → §1.5(a) (mat(I, J), C3); §6(a), (b) → §1.6(a), (b) |
| RestrictionSpacesOfStationsPartII | PR #9230 (draft); ORDER 636 | §1, (c) → §1.1, (c); §2(a)–(c) → §1.2(a)–(c); §4(b) → §1.4(b) (X(s)); §6, (a) → §1.6, (a); §7 → §2.7; §9 page (5) → §3.9 (5); §10 pages (7), (8), (10) → §3.10 (7), (8), (10); §11 pages (21), (22) → §3.11 (21), (22); §16(b) → §3.16(b) |
| RestrictionSpacesOfStationsPartIII | PR #9112 (draft); ORDER 637 | §1(a) → §1.1(a); §2(a), (c), (d) → §1.2(a), (c′) (C3), (d); §3(f) → §1.3(f) (homonym); §4(b) → §1.4(b); §6(a) → §1.6(a) |
| RestrictionToSynchronizedIntervals | PR #9486 (draft); ORDER 644 | §12(c) → §4.12(c) (stations, factories) |
| RestrictionToSynchronizedIntervalsPartII | board package, no PR; ORDER 656 | §2, (b) → 1.2, (b); §4 → 1.4 (homonyms); §7(d) → 2.7(d); §8(b) → 3.8(b); §9(a)–(c) → 3.9(a)–(c); §10(a), (b) → 3.10(a), (b); §11 → 3.11 (archives; homonyms mooring, dock) |
| SlotBundlesOfStations | brief; DESIGN #45331 blocked | Conventions; §1(a), (d), (e) → 1.1(a), (d), (e); §2, (b) → 1.2, (b); §3, (e) → 1.3, (e); §13(b), (d) → 3.13(b), (d); §15, (c), (e) → 4.15, (c), (e); §19(c) → 4.19(c); §22, (d) → 4.22, (d) |
| SpecializationToCommonQuotientsPartII | brief; DESIGN #47855 blocked | §N(x) → N.m (C2): §1(a), (c), (d) → 1.1, 1.3, 1.4; §2(b) → 2.2 (homonym); §2(f) → 2.6; §2(g)(ii) → 2.7(ii); §2(h)(i), (ii), (v), (vii) → 2.8(i), (ii), (v), (vii); §4(a) → 4.1 (homonym); its G1 (bare setups) for G1 here |
| SimultaneousVerticalRestriction | brief; DESIGN #47932 blocked | §1, Definition (2) → 1.1, Definition (2); §3(b) → 1.3(b); §4 → 1.4; §5 → 1.5; §6, (a) → 1.6, (a); §8(b)(iii), (d)(iii) → 2.8(b)(iii), (d)(iii); §10, (a), (c) → 2.10, (a), (c) |
| SimultaneousTranslatedFlagsPartII | brief; DESIGN #47953 blocked | §3(c), (e) → 1.3(c), (e); §7, (a) → 2.7, (a) (Tone(E), C3); §8(a)–(c) → 2.8(a)–(c) (pitch, C3); §9 → 2.9 (homonym); §10, (b), (e) → 2.10, (b), (e) |
| SimultaneousTranslatedFlagsPartIII | brief; DESIGN #47982 blocked | §1 → 1.1 (sizes, I_E, C3); §4(b)–(d) → 2.4(b)–(d); §5 → 2.5; §6, (a) → 3.6, (a); §7, (a), (f) → 3.7, (a), (f); §8(a) → 3.8(a) |
| SimultaneousTranslatedFlagsPartIV | brief; DESIGN #47986 blocked | §1 → 1.1; §2, (b), (c) → 1.2, (b), (c); §3(a)–(c), (e), (f) → 1.3(a)–(c), (e), (f); §4(a), (d) → 1.4(a), (d); §5(a), (b), (e) → 2.5(a), (b), (e); §6, (c) → 2.6, (c); §8 → 3.8 |
| SimultaneousTranslatedFlagsPartV | brief; DESIGN #47996 blocked | §5 → 1.5 (directions, the test T_c(v, t)) |
| LocalDifferentsThroughEmbeddings | PR #9539 (draft); ORDER 638 | §8(b) → §3.8(b); "the Remark of §8" → §3.8(g) (C3, G2) |

**Citation form.**
- Sign the names that have an open PR: `EllipticCurveEnvironments §4.13(c)`,
  `RestrictionSpacesOfStationsPartII §3.10(8)`, `LocalDifferentsThroughEmbeddings §3.8(g)`.
- Board-only suppliers take the board's bare form (`SimultaneousTranslatedFlagsPartIV 1.3(f)`,
  `FrobeniusShearsOnGridsPartIV 7.8`) on the Needs lines and in the Dependencies while they have no
  PR.
- Re-check `open-pull-requests.md` each round and sign a name once its PR opens.

**Additions to suppliers.** None (Scope).

**Library, cited and not restated** (each name found in the pinned sources; the filed ones at the
filed lines).
- Mathlib, as filed: `Matrix.kronecker`, `Matrix.mul_assoc`, `Subring.matrix`, `Valuation.integer`,
  `NormedField.valuation`, `Valuation.comap`, `Real.log_le_self`, `Finset.sum_le_card_nsmul`,
  `SemidirectProduct`.
- Mathlib, for G3 and G4: `Equiv.Perm.permMatrix`, `Equiv.prodCongr`, `Equiv.refl`,
  `Matrix.kronecker_apply`, `Matrix.one_kronecker_one`, `Matrix.add_kronecker`,
  `Matrix.smul_kronecker`, `Matrix.zero_kronecker`, `Matrix.GeneralLinearGroup`, `Subring`,
  `Subgroup`.
- Tau Ceti: none.

## Consumers

- No open filing cites this part. I read the bodies of the twenty open targets that have no board file.
  Three of them cite Part I only: SmoothedRampStatesPartIII (#47025), PresentationsOfRampStates (#47431)
  and its Part III (#47658).
- The filing says that later files of the collection take from it:
  - the pad notes and the split insertion matrix;
  - courses;
  - clearances and the board of a course at its base resolution, with pilots at the high slot;
  - the freight of a stamped family with the rules of freights;
  - the bound on the ash.

  Their filings would cite the ids of C1.
- The programme ends in ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (open roadmap pull
  requests), which are named only.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*,
  OpenAI Math Release preprint, December 19, 2026 edition.
  - It comes from the authors' repository openai/math at commit 25d68c0 (Apache-2.0; licence class
    author-page, certified). It is recorded in `sources.toml`, with the same key and file as the
    family's other manifests.
  - It is cited for the Relation to the manuscript only (C6, C7): Definition 3.15 (p. 37), Definition
    4.120 and Theorem 4.121 (p. 286), Section 4.12.1 (p. 287), Theorem 5.18 (p. 319) and Section 5.3.6
    (p. 332), Proposition 6.16 (p. 373) and Section 6.3.5 (pp. 388–389).
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits, at the
  same commit (author-page, certified).
  - The ten restated files are Freeze/{LoomPlot, Winder, Shuttle, Dock, FrostCost, Freight, Cargo,
    Clearance, Boarding, PassageFare}.
  - The support files Place/Complete, Archive/Frequency, Archive/Palette, Archive/Lift, Freeze/Price,
    Freeze/Torch and Freeze/Wind were read too.
  - None of these contains sorry, admit, an axiom or native_decide. All 145 filed line positions point
    at the named declarations (report). Place/Complete:84 is `placeAPI`.
  - It is cited by path and declaration name.
- G1–G4 cite no outside work.
- No text is missing: no `needs-references.toml` request.

## Risks

- *Sequencing.*
  - Twenty of the twenty-six suppliers are board-only (no content PR), and sixteen of them have no
    ORDER line.
  - Part IV's ids come from a triage not yet on board main, and Part V has no triage. The design's
    Needs lines take the bare form and stay unresolved for the section check until these reach pull
    requests.
  - If a supplier design renumbers any of the ids below, translate again:
    - Part IV's items, or Part V's 5.1, 6.3, 7.3;
    - SimultaneousTranslatedFlagsPartIV 1.1–1.4, 2.5, 2.6;
    - SlotBundlesOfStations 4.15, 4.22;
    - SpecializationToCommonQuotientsPartII 2.6–2.8;
    - SimultaneousVerticalRestriction 2.8, 2.10.

  This is a matter of scheduling, not of mathematics.
- *Distance from the pinned library.* Every filed object is a roadmap object far above the pins
  (internal universe, jobs, stations, slot bundles, archives). So the four headlines stay in the
  README, and `Suggested.lean` holds only G3 and G4 (C8).
- *Size.* About ninety filed items in ten layers, most of them one-line definitions or identities. The
  design should keep each section short. Section-per-item ids (C1) keep the later files' citations
  stable.
- *Notation.* The filing's letters collide often (C4): d, u, r, G, σ, c, w, Γ, M, H, k, P, t. A design
  that keeps the d, c or σ clashes will be ambiguous. Part IV's renamings of Γ and of hor/ver must be
  followed.
- *P(1/2).* A design that keeps the filed freight without G1 lets the Riemann-hypothesis-strength
  clause P(1/2) restrict a pole bound that does not use it. G1 and G2 are the fix.
- *Sources.* None: both works are read legally and recorded. One support file (Freeze/Loom, restated by
  Part IV) did not fetch ("network trouble"). Nothing here depends on it.
