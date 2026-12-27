Verdict: part-ii
Name: ClippedMotionOfFlagsPartIV
Base: ClippedMotionOfFlags
Owner: none

# Clipped motion of flags, Part IV: the tangent lattice of an object of weight one, pushes and flows along a point, and the plane of the ideal family

## Scope

This target is Part IV of the roadmap ClippedMotionOfFlags, filed as board issue #47705. The filed
text (`packages/ClippedMotionOfFlagsPartIV/filed.md`) is the specification, and the design reads all
of it. This brief gives the verdict and binds the design to the conventions C1–C10 and the general
target G1 below. The report (`reports/TARGET-ClippedMotionOfFlagsPartIV.md`) records the searches,
the locator checks and the hand checks of the filed routes. Every filed route checks out, and no
filed statement is false as written.

| Part | Roadmap | Subject | State on the board (2026-12-27) |
| --- | --- | --- | --- |
| I | ClippedMotionOfFlags | averaging over packed families of points, striped flags, the lane and the vote, sums over registers, products of flags | target #47030, triaged `design`; DESIGN #48057 blocked |
| II | ClippedMotionOfFlagsPartII | motion data, costs and the statement of the motion theorem; interleaving at a real radius, marked pairs, the height term, averages over the lane | target #47379, triaged `part-ii`; DESIGN #48067 blocked |
| III | ClippedMotionOfFlagsPartIII | the update by a flag and runs; the reduction of the motion theorem to the existence of runs | target #47492, triaged `part-ii`; DESIGN #48086 blocked |
| IV | ClippedMotionOfFlagsPartIV | this target | #47705 |
| later | not filed | the construction of a run for every admissible (p, z, K), through the approximation theorem for clipped paths (QuadraticDistanceLattices 4.9–4.10) applied to the classes of flags that the steps reach | named in the filed Scope and in Part III 2.9 |

**Why `part-ii`.** The target continues ClippedMotionOfFlags in that roadmap's own direction. It is
filed under the name `ClippedMotionOfFlagsPartIV`, it cites Parts II and III by section, and it
restates none of their items. It starts where Part III stops: Part III reduces the motion theorem to
the existence of runs, and this part builds the space in which the later part constructs them (the
tangent lattice, a lattice with a squared distance) together with the pushes and flows that move its
points and the plane on which the ideal family lives. Base is the roadmap's Part I, as for Parts II
and III.

**No merge, not a duplicate.** I compared the target by mathematical object with every open target
and design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib
and Tau Ceti (report, "Searches").
- *QuadraticDistanceLattices* (DESIGN #47316, blocked; triage brief on the board) owns the class of a
  lattice with a squared distance, flats, planes, labels, tilts and pushes. Its brief puts out of
  scope "the realization of the seventeen laws on the standard-part space of an arena" and says that
  a family roadmap after HyperfiniteLengthCategoriesPartVI will have to own it. That realization is
  1.1–1.3 here. This part instantiates the class and applies its theorems; it restates none of them.
- *HyperfiniteLengthCategoriesPartVI* (accepted board design, ORDER 534) owns arenas, joint laws,
  the CAT(0), four-point and sorting estimates, owe and tail, and the unit view. Its Scope states
  that standard parts and completion "are not treated: the library does not complete". The quotient
  by infinitesimal distance with standard parts is therefore nobody's but this part's.
- *SimultaneousTranslatedFlagsPartV* (triage brief; DESIGN #47996 blocked) owns T(X, Y) and X ∼ Y
  (its 1.2). This part uses that relation as the defining condition of Tan_B(V) and builds no
  relation of its own; 3.7(a) (stretching) is a converse of its closure under segments, which it does
  not state.
- *Parts I–III* restate other files of the same library folder (Part I: Pas, Prism, Game, Assembly;
  Part II: Ballet/Seams, Base, Flags, Duet, Prices, Pack, Signals; Part III: Ballet/Alignment, Kick,
  Run, Budget, Spots, Keys, Threshold, Session, Chain). This part restates RC/Torque/Velocity/
  Tangent, Realize, Gate, Flow and RC/Torque/Ballet/Line, Plane; no file is shared, and no other
  filing names these six files.
- *Neighbours, not overlaps.* ExtractionOfGaussianFlagsPartV 3.11 (rays of a Gaussian ensemble with
  the nearness ≈ and pairings up to tiny errors: no lattice quotient, no standard parts, no laws
  (K1)–(K17)); SmoothedRampStatesPartIV (extends ∼ to a size c; a consumer of SimultaneousTranslated
  FlagsPartV, not of this part); NonstandardExtensionsAndTransfer (#8484; standard parts on *ℝ and of
  hyperfinite sums, no nonstandard hull of a metric space); SimultaneousGaussianFrames and
  GeometryOfPositiveForms (real metric cones and positive forms).
- *Homonyms only:* the "tangent lattice" of a semi-abelian scheme (open pull request #3027,
  HeightsForLogSingularMetrics), the log tangent lattice Λ_x (EffectiveCountsOfNumberFieldsAndClass
  GroupTorsionPartII), the tangent lattice at M of a power series (ArcsAndDiscsOnAmbientAbelian
  VarietiesPartIV, DiophantineApproximationAndTranscendencePartII); the "push inequality" of
  PresentationsOfRampStates, the push-forward p_*f of SmoothedRampStatesPartV and the push of a cut map
  in GaugeChangeByExchange.
- Neither pinned library has arenas, the residue fields R_g, T and ∼, or the class of a lattice with a
  squared distance (report). Mathlib's `ArchimedeanClass.stdPart` and `SeparationQuotient` are
  suppliers, not owners.

**What this part owns.** Three layers and the relation section, under the filed numbers (C1). The
layers are forced by the dependencies: Layer 2 uses the lattice of Layer 1, Layer 3 applies Layers 1
and 2 at the unit view of V.
- *Layer 1, the tangent lattice in an arena (1.1–1.3).* For an object V of weight 1 of an arena at a
  scale g and a base point B: Tan_B(V), the classes of the points X ∼ B modulo infinitesimal distance,
  with its order and lattice operations (1.1); segments, shifts, the squared distance D, the trace, and
  the isometry with the metric quotient (1.2); the headline, Tan_B(V) is a lattice with a squared
  distance, with its corollary 0 ⊕ (−1) < 0 (1.3), and G1 (1.3(a)).
- *Layer 2, the centred pairing, pushes and flows (2.4–2.6).* β_U for norm U ≼ 1, a tilt, with the
  axis criterion and multiples, and the push T_U for U ∼ 0 (2.4); two pushes, upper and lower bounds
  (2.5); the flow Φ_t along U with the distance formula at nonnegative times on a plane where β_U is
  active, the chord rule, joins and meets, shifts and the trace (2.6, headline).
- *Layer 3, the ideal family (3.7–3.10).* Stretching, and uniformly small tails of the unit points of
  the ideal family at finite times against its base (3.7, headline (e)); the plane F of the ideal
  family in Tan at pt y₀, the ramp point pt P ∼ 0 and the vanishing of β_P on F (3.8); points
  representing labels before the ramp (3.9); points representing labels at a ramp level, with the
  order across two levels (3.10, headline).
- *Relation to the manuscript* (filed §11), a comparison without status.

Layers 1 and 2 are general mathematics on arenas: they use neither Part II nor Part III, and a later
consumer may import them by name without the motion data. Dependencies inside the part (the filed
Needs lines): 1.2 uses 1.1; 1.3 uses 1.1–1.2; 2.4 uses 1.1–1.3; 2.5 uses 1.1–2.4; 2.6 uses 1.1–2.5;
3.7 uses no section of this part; 3.8 uses 1.1–1.3, 2.4 and 3.7; 3.9 uses 1.1, 1.2, 2.6, 3.7 and 3.8;
3.10 uses 1.1, 1.2, 2.4, 2.6, 3.8 and 3.9. No section cites a later one.

**Not in this part.** The class of a lattice with a squared distance, its CAT(0) bridge, planes,
renderings, tilts, pushes and the approximation theorem for clipped paths (QuadraticDistanceLattices).
The relation ∼ and the cutoff (SimultaneousTranslatedFlagsPartV 1.2). The construction of runs, which
the later part makes from QuadraticDistanceLattices 4.9–4.10 at this tangent lattice. Completion of
the tangent lattice, maximal flats and their L² models (the manuscript's Definition 6.35 and
Proposition 6.39): the filing asks neither, and the relation section introduces them by "the
manuscript states". No clause of the manuscript's Theorem 6.8 is a conclusion of this part.

### Corrections and conventions (binding on the design)

- **C1, ids.** Item L.k is filed §k, with every clause letter, the named items (Definition, Theorem,
  Corollary, Check, Classification), the laws (K1)–(K17) and the sub-claims of §8(e) kept.

  | Filed | Id | Subject |
  | --- | --- | --- |
  | §§1–3 | 1.1–1.3 | the tangent lattice; segments, shifts, D and trace; the laws (headline) |
  | §§4–6 | 2.4–2.6 | the centred pairing and the push; two pushes; the flow (headline 2.6(c)) |
  | §§7–10 | 3.7–3.10 | uniformly small tails along the ideal family; the plane of the ideal family; labels before the ramp; labels at a ramp level (headline) |
  | §11 | — | the closing section "Relation to the manuscript", with its labelled items (The space, Trace and pairing, Flats, Laws and charts, Compatibility, Coordinates, Units and destination) |

  - The Conventions carry this table once and say that "§k(x)" in the family's numbering is clause
    (x) of the item with minor id k, and that "§11" is the relation section.
  - New clauses take the next free letter of their item and are never inserted between filed
    clauses: G1 is 1.3(a), the filed 1.3 having no lettered clause; the filed Theorem and Corollary
    of 1.3 keep their names.
- **C2, supplier ids.** The filing cites each supplier in its short numbering. In the family's designs
  and briefs, filed §k of a part is item L.k of that part, clause letters kept. Write
  `Supplier L.k(x)`:

  | Filed | Cite as | Where the ids stand (2026-12-27) |
  | --- | --- | --- |
  | HLC II §§1, 1(a), (b), 2(d), 6, 6(a), (b), 14(c) | HyperfiniteLengthCategoriesPartII 1.1, 1.1(a), (b); 1.2(d); 2.6, 2.6(a), (b); 5.14(c) | accepted design, ORDER 528 |
  | HLC III §§2(c), 4 | HyperfiniteLengthCategoriesPartIII 1.2(c); 2.4 | accepted design, ORDER 531 |
  | HLC VI §§1, 1(J), (A), (O), 2, 2(b), 5(a)–(e), 6(a)–(e), 7(a), (c), (e), 9(c), 10, 10(a) | HyperfiniteLengthCategoriesPartVI 1.1, its axioms (J), (A), (O); 1.2, 1.2(b); 2.5(a)–(e); 2.6(a)–(e); 2.7(a), (c), (e); 3.9(c); 3.10, 3.10(a) | accepted design, ORDER 534 |
  | STF V §§2, 2(c), (f), (g), (h) | SimultaneousTranslatedFlagsPartV 1.2, 1.2(c), (f), (g), (h) | its brief, C1 (filed §2 → 1.2); DESIGN #47996 blocked |
  | QDL I §§1(a), (b0), 2(a), 4(a)–(d), 8(a), 8(c) (c3), 8(d)–(g), and §§9–10 (Scope) | QuadraticDistanceLattices 1.1(a), 1.1(b0); 1.2(a); 2.4(a)–(d); 3.8(a); 3.8(c), its test (c3); 3.8(d)–(g); 4.9–4.10 | its brief, G1 (§1 → 1.1, §2 → 1.2, §§3–7 → 2.3–2.7, §8 → 3.8, §§9–10 → 4.9–4.10); DESIGN #47316 blocked |
  | ValuationsOfOrderedFields §2, 2(b) | ValuationsOfOrderedFields §1.2, §1.2(b) | open pull request #8690 |
  | CSH I §§1, 7, 10, 10(a) | CalibrationOfShiftedHeight 1.1; 3.7; 3.10, 3.10(a) | its brief, C1 |
  | Part II §§1(i), (ii), 3, 4, 6, 6(b), 7(c), 11, 11(b), (c), 12 | ClippedMotionOfFlagsPartII 1.1(i), (ii); 1.3; 1.4; 1.6, 1.6(b); 2.7(c); 2.11, 2.11(b), (c); its relation section | its brief, C1 |
  | Part III §§5(a), 10 | ClippedMotionOfFlagsPartIII 2.5(a); its relation section | its brief, C1 |

  Recheck each id against the supplier's README when the design is written; for the briefs whose
  designs are not written the ids are recommendations. "HLC VI §6(b), second form" is the second
  (equivalent) form of HyperfiniteLengthCategoriesPartVI 2.6(b); "HLC VI §7(a), last clause" is the
  triangle clause of 2.7(a); "tail is nondecreasing in its shift" is the monotonicity clause of 2.7(a).
  "QDL I" is QuadraticDistanceLattices, a roadmap of one part: write its name without a part number.
- **C3, the citation form.**
  - On 2026-12-27 the HyperfiniteLengthCategories parts II, III and VI, SimultaneousTranslatedFlags
    PartV, QuadraticDistanceLattices, CalibrationOfShiftedHeight and ClippedMotionOfFlags Parts I–III
    are board designs or briefs only, with no roadmap pull request. Cite these in the board's bare form
    (`Name 2.6; Name 2.7`, the full name before every id) on every Needs line and in every Dependencies
    paragraph. Do not write a board-only name followed by ", Part …" or another locator word, and do not
    give a signed example of such a name in a Conventions bullet that contains the Needs marker.
  - Sign ValuationsOfOrderedFields (#8690).
  - CATZeroSpaces (Reshetnyak's inequality behind HyperfiniteLengthCategoriesPartVI 2.6(b)), Mathlib's
    uniform integrability and the manuscript are compared in prose only, never on a Needs line.
  - Prose citations may keep `§`. Recheck each round, since supplier pull requests open.
- **C4, one symbol, one meaning.** Resolve each clash once in the Conventions:
  - *A.* The plane A of 2.4–2.6 (any plane in Tan_B(V)) and the real A of ClippedMotionOfFlagsPartIII
    2.5(a) in 3.7–3.10 and the relation section, as filed ("the plane called A in §§4–6 is then F of
    §8"); a card A = (β, μ) of ClippedMotionOfFlagsPartII 2.11 is never used here.
  - *β.* β_U is always written with its point; the card entries β_i of Part II 2.11 and the tilt b of
    QuadraticDistanceLattices 3.8 are other objects.
  - *K.* K is the admissibility constant (ClippedMotionOfFlagsPartII 1.6) only. The constant of a push
    (QuadraticDistanceLattices 3.8(f), filed "K = (st norm U)²" in §4(f)) is written n_U² with
    n_U = st norm U, and HyperfiniteLengthCategoriesPartVI's ordered field K is not named.
  - *P.* P is the ramp flag. QuadraticDistanceLattices calls its lattice P: here it is "a lattice
    with a squared distance", never P.
  - *D, d.* D is the squared distance of Tan (QuadraticDistanceLattices' D), not a direction
    D = (ς, e) (Part III) nor D_q (CalibrationOfShiftedHeight 3.10); d(·, ·) is the distance of points
    and d the recipe, distinguished by their arguments, as filed.
  - *T, Φ, F, B.* T(X, Y) is SimultaneousTranslatedFlagsPartV's relation, T_U the push; Φ_t is the
    flow, not SimultaneousTranslatedFlagsPartV's Φ_t^x; F is the plane of 3.8, not a flag F, F₀ of
    Part III 2.8; B is the base point, not the datum b of Part II nor the bank b of the strip.
  - *U, W, m, r, s, t, ι.* U, W are points in 2.4–2.6 (Part I's lane U and Part III's comparator U
    are other objects). m is the weight m(V) in 1.1–2.6 (1 unless G1), not the cost weight m of Part
    II 1.1(iv) nor the strip's m. r is a unit parameter in 2.6(d), a real in 1.3 (K17) and an infinite
    cutoff in 3.7; s is a time in 2.6 and a sign in 3.7; t is a time or a unit parameter, never the
    roof. ι is the copy of ℝ in R_g in Layers 1–2 and in R_G in Layer 3, as filed.
  - *reads, represents.* "x reads f" is QuadraticDistanceLattices 2.4(b)'s relation. The Lean's
    relations of Ballet/Plane are written "X represents f before the ramp" (`Draw`) and "X represents
    f at ramp level a" (`Read`); never "reads" for them.
  - *Homonyms outside the family.* One Conventions sentence names the other "tangent lattices" and
    "pushes" listed under "No merge" above and says they are unrelated.
- **C5, borrowed vocabulary.**
  - T(X, Y), X ∼ Y, the cutoff and the tail at shift 0 are SimultaneousTranslatedFlagsPartV 1.2,
    1.2(c), (f); the closure rules of ∼ and d ≼ 1 at finite weight are its 1.2(g), (h).
  - st is ValuationsOfOrderedFields §1.2(b), at the embeddings std and ι of ℝ (HyperfiniteLength
    CategoriesPartII 1.2(d), 2.6(a), (b)); it rests on Mathlib `ArchimedeanClass.stdPart`. "≼ and ≺ at
    2" are HyperfiniteLengthCategoriesPartII 1.1(a) at g = 2 (finite and infinitesimal).
  - Lattices with a squared distance, (K1)–(K17), (b0), flats, planes, labels, PL, reading,
    renderings A⟦f⟧, tilts, "active on a plane", the test (c3), order contractions and pushes are
    QuadraticDistanceLattices 1.1(a), (b0), 1.2(a), 2.4(a)–(d), 3.8(a)–(g).
  - Arenas, joint laws and the axioms (J), (A), (O), tr, shift, seg, d, norm, π, owe, tail, the joint
    calculus, the unit view and unit points with nd, npair, ntail, ntr are HyperfiniteLengthCategories
    PartVI 1.1, 1.2, 1.2(b), 3.9, 3.10.
  - x ⊴ a, recipes, strips and δ_q are CalibrationOfShiftedHeight 1.1, 3.7, 3.10, 3.10(a).
  - Phased families, motion data, the ramp flag P and the ideal family y, Pack, the tempo τ, s⟨u⟩,
    Metric with its clause (tail), wideness, admissible (p, z, K), r-interleaving and live families are
    ClippedMotionOfFlagsPartII 1.1(i), (ii), 1.3, 1.4, 1.6, 2.7, 2.11; the real A is
    ClippedMotionOfFlagsPartIII 2.5(a).
- **C6, statuses.**
  - The filed statuses stand: "definitions; T1" for 1.1, 2.4, 3.9; "definitions and T1, including the
    deduction (g)" for 1.2; T1 for 1.3 (laws and corollary), 2.5, 3.7, 3.10; "definition; T1; the
    remark on t ≤ 0 written here" for 2.6; "definitions and T1, including the corollary" for 3.8; the
    relation section is a comparison only. The consequence (b0) in 1.3 is cited.
  - Layers 1–2 rest on T1 sections only (HyperfiniteLengthCategoriesPartVI 1.1–2.7,
    SimultaneousTranslatedFlagsPartV 1.2 with (e) cited there, QuadraticDistanceLattices 1.1–3.8).
    Layer 3 uses the arena of views (HyperfiniteLengthCategoriesPartVI 3.9, which takes
    HyperfiniteLengthCategoriesPartIV 4.13(c) and HyperfiniteLengthCategoriesPartV 4.17 at their
    statuses T2) and ClippedMotionOfFlagsPartII 2.7(c), which rests on InterpolationByReferenceFlags
    2.6(7) (T2 where it stands). Say "T1 relative to sections that are T2 where they stand" for 3.7–3.10,
    as Parts II and III do.
  - The triage checked by hand (report): 1.1(a)–(g); 1.2(a)–(g); every law of 1.3 and the corollary;
    2.4(a)–(f); 2.5(a), (b) (the expansion to (n_U − n_W)²); 2.6(b)–(f) (the coefficient ρ = 0 of
    2.6(d)); 3.7(a)–(f); 3.8(b), (e); 3.9(b), (d); 3.10(c), (d). The design checks the rest line by
    line.
- **C7, locators.**
  - The filed `file:line` Source lines must not appear in the roadmap, and the filed abbreviations W
    and Bt must not either (W is also a point). Cite OAI26lib by folder, file and declaration name in
    plain type, with RC = lean/OAI/NumberTheory/RankCircuits; the files are RC/Torque/Velocity/
    {Tangent, Realize, Gate, Flow} (namespace Velo) and RC/Torque/Ballet/{Line, Plane} (namespace
    Ballet). The declarations at the filed lines are:
    - Tangent (1.1, 1.2): Focus (with its field mass = 1), Tang, proj, seen_proj, the zero, seen_zero,
      unique, eq, of_tiny, tiny, to_out, from_out, ui, ui₂, bdd, the order instance, Seen.le,
      Seen.mono, the lattice instance, Seen.sup, Seen.inf, reps_le, segment, Seen.segment, translate,
      Seen.translate, delta, square, trace, and the lemmas delta, sq, trace, diff, le_owe;
    - Realize (1.2, 1.3): UnitSeg.cast, folded ((K11)), taylor ((K16)), tight ((K17)), the instance
      `Kit C.Tang` ((K1)–(K17) in order), Seen.seg, Seen.shift, Seen.D, Seen.tr, Seen.owe, Seen.tail;
    - Gate (2.4): beta, Tang.Seen.beta, Tang.Seen.betaDiff, tilt_beta, tr_bdd, beta_shift, norm_bdd,
      push, Tang.Seen.push, push_ok, tr_push, beta_smul, active_smul, active_axes;
    - Flow (2.5, 2.6): D_push_le, d_push, D_push_ge, scaled, flow, Tang.Seen.flow, flow_zero,
      scaled_norm, scaled_d_sq, scaled_beta, scaled_active, D_flow, flow_chord, flow_sup, flow_inf,
      flow_shift, tr_flow;
    - Line (3.7): ui_stretch, Fit.Y_zero, Fit.ui_sign, Fit.line_seg, Fit.ui_line, Fit.line_tiny;
    - Plane (3.8–3.10): Fit.focus, baseLine, base_seen, base_D, see_zero, base_zero, plane, ramp_ui,
      active; Draw, ramped, Read; draw_zero, draw_line; Draw.congr, read, shift, inf, sup, seg;
      Read.at_nn, ui, congr, inf, sup, seg, trace, distance, order.
  - The collection's dictionary, for the README's Locator lines: Focus = (V, B) with m(V) = 1;
    Tang = Tan_B(V); "x.Seen X" = X is a representative of x; proj = [X]; UI = ∼ (RC/Flags/UI); sts
    and HasSt = the standard part; segment = [·, ·]_t; translate = ⊕; delta = st d; square = D;
    trace = tr; Kit = the class of QuadraticDistanceLattices 1.1(a); beta = β_U; push = T_U;
    flow = Φ_t; Play = motion data; Fit = admissible (p, z, K); Y u = y⟨u⟩; unitPt = pt; plane = F.
  - The manuscript OAI26BSD (the filing's M1) is cited by printed number and page, never by line.
    Printed pages equal page positions: Theorem 6.8 on pp. 356–358, with the unit δ = ε/(N√S) in its
    statement on p. 356; §6.4.1 from p. 392 with Definition 6.35 (p. 392), Definitions 6.36, 6.37,
    Lemma 6.38 and Proposition 6.39 (p. 393), Definitions 6.42, 6.43 and Corollary 6.44 (p. 395), the
    supermodularity of the pairing on a chart and Definitions 6.45, 6.46 (p. 396); §6.4.2, its
    coordinates for the registers and Definition 6.51 (p. 399).
- **C8, `Suggested.lean`.**
  - Every statement of this part lives in an arena of the HyperfiniteLengthCategories family and
    instantiates the class of QuadraticDistanceLattices; neither pinned library has either (report).
    No headline is statable at the pins.
  - `Suggested.lean` therefore states no theorem. Its module docstring names the statements that
    become statable once HyperfiniteLengthCategories I–VI, SimultaneousTranslatedFlagsPartV,
    QuadraticDistanceLattices, CalibrationOfShiftedHeight and Parts II and III are on main: 1.3 with
    G1, 2.6(c), 3.7(e) and 3.10(b)–(d). It has no sorry'd data and no `set_option` (Ballet/Line and
    Ballet/Plane set one; do not copy it).
  - Do not substitute the L² Check of 2.6 (an identity of real integrals, statable in Mathlib) for a
    headline: it is a Check, not the acceptance test.
- **C9, relations stay comparisons or citations.** One sentence each, below the item concerned:
  - *1.3* is the realization that QuadraticDistanceLattices names among its applications (its filed
    §11(a)) and leaves to a family roadmap; its Classification (one joint law per pair, no common
    probability space) stays as filed.
  - *1.2(g)* passes to the metric quotient with Mathlib `SeparationQuotient.dist_mk` and
    `SeparationQuotient.instMetricSpace` (Topology/MetricSpace/Basic.lean).
  - *2.5's Classification:* the estimate is HyperfiniteLengthCategoriesPartVI 2.6(b), Reshetnyak's
    inequality over an ordered field through the CATZeroSpaces section that its package adds; prose
    only.
  - *3.7's Classification:* T and ∼ against Mathlib `MeasureTheory.UniformIntegrable` as
    SimultaneousTranslatedFlagsPartV 1.2 compares them; prose only.
  - *The relation section* compares line by line, with no object of one side identified with one of
    the other, and introduces completeness (Definition 6.35), maximal flats (Proposition 6.39) and the
    uniqueness of the velocity law (Corollary 6.44) by "the manuscript states".
- **C10, Checks the design adds** (each worked in the report):
  - *Why ∼ and not finite distance.* In a two-atom weighted pair-law cone over R_g (HyperfiniteLength
    CategoriesPartVI 0.17, Checks) with weights 1 − w and w, w > 0 infinitesimal, B = 0 and X with
    scores 0 and 1/√w: norm X = 1 and tr X = √w ≺ 1, but tail(X, 0, −a)² = (1 − a√w)² for 0 ≤ a ≤
    1/√w, so at the infinite a = 1/(2√w) it is 1/4, and T(X, 0) fails. The class of X modulo
    infinitesimal distance would give D((x ⊕ (−t)) ∨ 0, 0) = 1 for every real t ≥ 0, against (K17),
    and owe(X, 0, 0) ≺ 1 with tail(X, 0, 0) = 1, against 1.2(e).
  - *The order is up to infinitesimals.* For an infinitesimal a > 0, shift(X, a) ≰ X (at weight 1
    the joint law cannot make "a ≤ 0" hold almost everywhere), while [shift(X, a)] = [X], since
    d(shift(X, a), X) = a.
  - *0 is not least.* D(0 ⊕ (−1), 0) = 1 by (K12) at x = y = 0, c = −1.
  - *(K16) at equal scores.* For ξ = η the remainder is max(c, 0)², which lies in [0, c²] for either
    sign of c.
  - *The chord coefficient.* (1 − r)r² + r(1 − r)² − r(1 − r) = r(1 − r)(r + (1 − r) − 1) = 0.
  - *3.7(c) at K = 1, e = δ.* Then c = 1 and δK/(1 + c)² = δ/4 < δ.
  - *3.10(d) has a factor 2 of slack.* Box 1/2 gives |α − λ|·|η| ≤ ι(γ)/2; the route needs only
    |η| ≤ 1.
  - *G1 in a one-atom model.* One atom of weight 2 (m = 2) with scores x, y: D_μ = 2(x − y)²/2 =
    (x − y)², D_μ(x ⊕ c, y) = (x + c − y)² and tr_μ(x ⊕ c) = tr_μ x + c, as (K12) and (K13) ask.

## Final targets

**Filed targets** (C1 ids; statuses C6; the class hypotheses as filed: none beyond admissibility from
3.7(b) on). Each restates the declarations C7 lists for its file.

| Id | Content | Status |
| --- | --- | --- |
| 1.1 | Tan_B(V) for m(V) = 1; (a) [X]; (b) equality; (c) 0 = [B]; (d) X ∼ Y, d(X, Y) ≼ 1; (e) the order; (f) the lattice; (g) ordered representatives | definitions; T1 |
| 1.2 | (a) [x, y]_t; (b) x ⊕ c; (c) D; (d) tr; (e) x ≤ y iff owe(X, Y, 0) ≺ 1; (f) owe and tail at ι(c) read in Tan; (g) the isometry with the metric quotient of S_B | definitions; T1, (g) written here |
| 1.3 | Theorem: (K1)–(K17); consequence by QuadraticDistanceLattices 1.1(b0); Corollary 0 ⊕ (−1) < 0 | T1 |
| 2.4 | (a) β_U; (b) a tilt; (c) shifts; (d) axis criterion; (e) multiples; (f) the push T_U | definitions; T1 |
| 2.5 | (a) the upper bound; (b) the lower bound on a plane where β_U, β_W are active | T1 |
| 2.6 | Φ_t; (a) representatives; (b) scaled norms, tilts, activity; (c) the distance formula; (d) the chord; (e) joins and meets; (f) shifts and trace | definition; T1 |
| 3.7 | (a) stretching (any arena, any object); (b) y⟨0⟩ = y₀; (c) signs; (d) segments of the line; (e) every real time; (f) finite times | T1 |
| 3.8 | (a) Tan at pt y₀, F(v); (b) D(F(v), F(w)) = (A(v₁ − w₁))²; (c) F is a plane; (d) pt P ∼ 0; (e) β_P = 0 on F and active, corollary β_P(F⟦c⟧) = c·st(ntr P) | definitions; T1 |
| 3.9 | represents f before the ramp; at ramp level a; (a), (b), (b′), (c)–(e) | definitions; T1 |
| 3.10 | (a) X ∼ pt y₀; (b) closure at one level; (c) traces and distances; (d) order across levels | T1 |

**Headlines, stated precisely.**

- **1.3, the tangent lattice is a lattice with a squared distance.** For every scale g, every arena
  at g, every object V with m(V) = 1 and every point B of V, the set Tan_B(V) of 1.1, with 0 = [B],
  the lattice operations of 1.1(f) and D, [·, ·]_t, ⊕ and tr of 1.2, satisfies (K1)–(K17) of
  QuadraticDistanceLattices 1.1(a). So D^(1/2) is a CAT(0) metric on Tan_B(V) with geodesic segments
  t ↦ [x, y]_t on [0, 1] (QuadraticDistanceLattices 1.1(b0)); no completeness is claimed. And 0 is not
  least: 0 ⊕ (−1) < 0. OAI26lib Velocity/Realize, the instance `Kit C.Tang`.
- **2.6(c), the distance formula of the flow.** Let U ∼ 0 with n_U = st norm U, let A be a plane in
  Tan_B(V) on which β_U is active, f, h ∈ PL and t, s ≥ 0 real. Then D(Φ_t A⟦f⟧, Φ_s A⟦h⟧) =
  D(A⟦f⟧, A⟦h⟧) + (t − s)²·n_U² + 2(t − s)·(β_U(A⟦f⟧) − β_U(A⟦h⟧)). OAI26lib Velocity/Flow, D_flow.
- **3.7(e), the ideal family has uniformly small tails.** If (p, z, K) is admissible
  (ClippedMotionOfFlagsPartII 1.6), then pt y⟨std u⟩ ∼ pt y₀ for every real u. OAI26lib Ballet/Line,
  Fit.ui_line.
- **3.10, labels at a ramp level.** Let (p, z, K) be admissible, X represent f at ramp level a and Y
  represent h at ramp level b (3.9). (b) If b = a, then X ⊓ Y, X ⊔ Y and seg(X, Y, ι(t)) for unit t
  represent min(f, h), max(f, h) and (1 − t)f + th at ramp level a. (c) If b = a, then tr X − tr Y
  and d(X, Y) are finite, st(tr X − tr Y) = tr F⟦f − h⟧ and st(d(X, Y)²) = D(F⟦f⟧, F⟦h⟧). (d) If
  f(v) + δ·|b − a| ≤ h(v) for every v ∈ ℝ², then tail(X, Y, 0) ≺ 1, equivalently Φ_(δa)(F⟦f⟧) ≤
  Φ_(δb)(F⟦h⟧) in Tan. OAI26lib Ballet/Plane, Fit.Read.inf, sup, seg, trace, distance, order.

**New general target** (a final target beside the filed one, which stays as filed).

- **G1 (1.3(a), the tangent lattice at any standard weight).** Let V be an object of an arena at g
  with m(V) ≼ 1 and 1 ≼ m(V) (finite and not infinitesimal), B a point of V and μ = st m(V) > 0. Then
  Tan_B(V), defined as in 1.1 (its definition does not use the weight), with 0 = [B], the lattice
  operations of 1.1(f), the segments and shifts of 1.2(a), (b), the normalised squared distance
  D_μ(x, y) = st(d(X, Y)²)/μ and the normalised trace tr_μ x = st(tr X − tr B)/μ, satisfies
  (K1)–(K17). At m(V) = 1 this is the filed theorem. Route (T1): the filed route of 1.1–1.3, with
  1.1(d) from SimultaneousTranslatedFlagsPartV 1.2(h) at m(V) ≼ 1, 1.2(d) from |tr X − tr X′| ≤
  d(X, X′)·√m(V), and (K12), (K13), (K16) divided by μ: the terms a²·m(V) of HyperfiniteLength
  CategoriesPartVI 2.6(a), a·m(V) of 2.5(c) and (b − a)²·m(V) of 2.7(e) become c², c and c²; the
  other laws are homogeneous in D or use only the order. Why: the collection fixes m(V) = 1 in its
  Focus, but nothing in the routes needs more than a standard positive weight; it covers the unit
  view of an object that is not wide but has unit weight of standard part in (0, 1], and the fine
  view of an object of finite, non-infinitesimal dimension. 2.4–2.6 stay at weight 1 as filed: no
  consumer asks for them at another weight.

**Considered and rejected** (report, "Generality"):
- *A separate roadmap for Layers 1–2, or a Part VII of HyperfiniteLengthCategories.* They are general,
  and the README says so, but the filer made them Part IV, QuadraticDistanceLattices leaves them to a
  roadmap of this family, HyperfiniteLengthCategoriesPartVI excludes standard parts, and Layer 3 is
  their only filed consumer. A later consumer imports 1.1–2.6 by name.
- *The tangent lattice of a pair-law cone over any ordered field with ℝ embedded.* The routes of
  (K17), 1.2(e) and 1.1(d) use SimultaneousTranslatedFlagsPartV 1.2(c), (f), (h), which rest on the cut
  lemma and so on legality; that brief's own G2 (its 0.16) does not claim them in a pair-law cone.
- *Completion, maximal flats and L² models.* Asked by no consumer and by neither QuadraticDistance
  Lattices nor this filing; the manuscript's statements stay in the relation section.
- *Change of base point* (Tan_B′(V) = Tan_B(V) for B′ ∼ B, the trace moving by a constant). True by
  1.1(a), (d) and 1.2(d), but no consumer uses it; the design may add it as a Check.
- *Pushes and flows at any weight, and flows at negative times.* At weight μ the push constant is
  (st norm U)²/μ by the same normalisation; no consumer. For t ≤ 0 the flow is the identity (2.6,
  remark), as filed.

## Suppliers

All must be earlier in the merge order (Risks R1). Ids per C2.

- **ClippedMotionOfFlags** (base; brief on the board's main): no item is cited; it is the base of the
  family.
- **ClippedMotionOfFlagsPartII** (brief, board issue #47379): phased families and motion data with the
  ramp flag P and the ideal family y (1.1(i), (ii)); Pack, with P of box 1/2 (1.3); the tempo, s⟨u⟩
  and Metric with its clause (tail) (1.4); wide objects and admissible (p, z, K) (1.6), with the unit
  view of weight 1 (1.6(b)); pt X ∼ 0 for X and 0 r-interleaved (2.7(c)); live families, P and 0
  (1/2)-interleaved, s⟨0⟩ = s₀ and npair(P, s⟨θ⟩) ≺ 1 (2.11, 2.11(b), (c)); its relation section
  ("Units"), in prose.
- **ClippedMotionOfFlagsPartIII** (brief, board issue #47492): the real A with st nd(y⟨u⟩, y⟨v⟩) =
  A·δ·|st u − st v| (2.5(a)); its relation section, in prose.
- **HyperfiniteLengthCategoriesPartII** (accepted design, ORDER 528): ≼, ≺ (1.1(a), (b)); moderate
  copies of reals (1.2(d)); R_g with val and res (2.6(a), (b)); the scales QS_i (5.14(c)).
- **HyperfiniteLengthCategoriesPartIII** (accepted design, ORDER 531): signatures (1.2(c)); length
  categories at a scale (2.4).
- **HyperfiniteLengthCategoriesPartVI** (accepted design, ORDER 534): arenas and the axioms (J), (A),
  (O) (1.1); the derived operations and the joint calculus (1.2, 1.2(b)); identities and order
  (2.5(a)–(e)); the metric, the four-point estimate, the CAT(0) inequality and sorting (2.6(a)–(e));
  the hinge functionals (2.7(a), (c), (e)); boxes of projections (3.9(c)); the unit view and unit
  points (3.10, 3.10(a)).
- **SimultaneousTranslatedFlagsPartV** (brief; DESIGN #47996 blocked): T(X, Y) and X ∼ Y (1.2); the
  cutoff (1.2(c)); the tail at shift 0 (1.2(f)); the closure rules of ∼ (1.2(g)); d ≼ 1 at finite
  weight (1.2(h)).
- **QuadraticDistanceLattices** (brief; DESIGN #47316 blocked): the class and its laws (1.1(a)); the
  CAT(0) bridge (1.1(b0)); flats (1.2(a)); labels, PL, planes, reading and renderings (2.4(a)–(d));
  tilts and activity (3.8(a)); the test (c3) of 3.8(c); the segment bounds (3.8(d)); order
  contractions (3.8(e)); pushes (3.8(f)); pushes on a plane (3.8(g)); 4.9–4.10 named in the Scope only.
- **ValuationsOfOrderedFields** (open pull request #8690): finite elements, infinitesimals and the
  standard part (§1.2), st a monotone ring homomorphism onto ℝ with kernel the infinitesimals (§1.2(b)).
- **CalibrationOfShiftedHeight** (brief): x ⊴ a (1.1); recipes and strips (3.7); δ_q > 0 (3.10,
  3.10(a)).
- **Mathlib** (names checked in the pinned source): `ArchimedeanClass.stdPart`,
  `ArchimedeanClass.stdPart_monotoneOn`, `stdPart_add`, `stdPart_sub`, `stdPart_mul`, `stdPart_neg`,
  `stdPart_map_real`, `mk_sub_pos_iff`, `lt_of_stdPart_lt`, `stdPart_le_of_le`
  (Algebra/Order/Ring/StandardPart.lean, behind ValuationsOfOrderedFields §1.2(b)); `Lattice`
  (Order/Defs/Lattice.lean); `SeparationQuotient.dist_mk`, `SeparationQuotient.instMetricSpace`
  (Topology/MetricSpace/Basic.lean); `Real.sq_sqrt`, `Real.sqrt_pos` (Analysis/Real/Sqrt.lean).

No addition is asked of any supplier: the filing asks for none, and every cited statement stands where
it says, with the content used (report, "Supplier checks"). Notes for supplier designs and briefs
(consumer lists only, no statement asked):
- *QuadraticDistanceLattices'* brief names "a family roadmap after HyperfiniteLengthCategoriesPartVI"
  as the owner of the realization of the laws: it is this part, which cites its 1.1(a), (b0), 1.2(a),
  2.4(a)–(d), 3.8(a), (c), (d)–(g).
- *SimultaneousTranslatedFlagsPartV's* brief lists this part as a consumer of §2(f), (g), (h); it also
  uses §2(c), the cutoff (in (K17)).
- *ClippedMotionOfFlagsPartII's* brief lists 1.1(i), 1.3, 1.4, 1.6, 1.6(b), 2.7(c), 2.11, 2.11(b), (c)
  and its relation section; this part also uses 1.1(ii) (motion data).
- *HyperfiniteLengthCategoriesPartVI's* downstream list does not name the ClippedMotionOfFlags family.

## Consumers

- **The later part that builds the run** (not filed; the collection's Ballet/Finale): applies
  QuadraticDistanceLattices 4.9–4.10 to the classes of flags that the steps reach, that is to this
  tangent lattice at pt y₀ (1.3), with the pushes and flows of 2.4–2.6 and the plane and the
  representation rules of 3.8–3.10.
- No other board target or design cites this part. ClippedMotionOfFlags (Part I), Parts II and III,
  InterpolationByReferenceFlags and GaugeChangeByExchange cite none of its ids (their briefs say so);
  CalibrationOfShiftedHeight and SimultaneousTranslatedFlagsPartV name it as their consumer.
- In prose only, as the filing's end goals: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing.

## Sources

| Key | Work | Where read | Licence class | Use |
| --- | --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition (the filing's M1) | the authors' repository openai/math at commit 25d68c0, folder preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026, paper.pdf | author-page (Apache-2.0) | Relation to the manuscript only; locators in C7 |
| OAI26lib | OpenAI, formal library of the same repository, lean/OAI/NumberTheory | the same repository and commit; the six files of RankCircuits/Torque listed in C7 | author-page (Apache-2.0) | Source locators of 1.1–3.10 |

Both are recorded in `packages/ClippedMotionOfFlagsPartIV/sources.toml` under the family's keys (as in
ClippedMotionOfFlags and its Parts II and III, CalibrationOfShiftedHeight and QuadraticDistance
Lattices). Both are machine-written and unrefereed. No text is missing and nothing is requested. The
roadmaps cited are read on the board (briefs and accepted designs) or at their pull-request heads
(ValuationsOfOrderedFields #8690, NonstandardExtensionsAndTransfer #8484).

## Risks

- **R1, board-only suppliers and placement.**
  - The base, Parts II and III and three further suppliers are briefs whose designs are not written:
    ClippedMotionOfFlags, ClippedMotionOfFlagsPartII, ClippedMotionOfFlagsPartIII,
    SimultaneousTranslatedFlagsPartV, QuadraticDistanceLattices (design job #47316 blocked) and
    CalibrationOfShiftedHeight. None of them is in the merge order.
  - This part must come after all of them, after HyperfiniteLengthCategories II, III and VI (and so
    I, IV, V), and after ValuationsOfOrderedFields. It must come before the later part that builds runs.
    SimultaneousTranslatedFlagsPartV carries a long supplier chain of its own; Part II already depends
    on it, so this part adds no new constraint.
  - No supplier cites this part, so there is no cycle. Their ids (C2) are recommendations until their
    designs are written.
- **R2, the headline needs the class it instantiates.** 1.3 is an instance of QuadraticDistance
  Lattices 1.1(a), and 2.4–2.6, 3.8–3.10 apply its 2.4 and 3.8. If that design renames the laws or
  reshapes the class (for instance by its G3, flats of every dimension), the C2 ids move; the
  mathematics does not.
- **R3, the acceptance test is empty.** No headline is statable at the pins (C8).
- **R4, homonyms.** A, β, K, P, D/d, T, Φ, F, B, U, W, m, r, s, t, ι, "reads", "tangent lattice",
  "push" (C4). 2.4–2.6 and 3.8–3.10 use most of them together; an unresolved clash there makes the
  routes unreadable, K and P most of all.
- **R5, the sources.** Both texts are machine-written and unrefereed. The filed "l.N" manuscript
  locators come from another text extraction and are offset by several hundred lines from the PDF's
  text; the README cites printed numbers and pages only (C7). The six library files have closed terms
  at 25d68c0 (no sorry, axiom, admit or native_decide).
- **R6, statuses inherited from T2 sections.** Layer 3 rests, through HyperfiniteLengthCategoriesPartVI
  3.9 and ClippedMotionOfFlagsPartII 2.7(c), on sections that are T2 where they stand (C6).
