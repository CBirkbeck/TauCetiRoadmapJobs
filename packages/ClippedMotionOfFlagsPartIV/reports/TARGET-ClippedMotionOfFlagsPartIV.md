# Triage report: TARGET-ClippedMotionOfFlagsPartIV (board issue #47705)

**Verdict: `part-ii`**, name `ClippedMotionOfFlagsPartIV`, base `ClippedMotionOfFlags`. One general
target was added (G1, 1.3(a): the tangent lattice at any standard positive weight). No addition is
asked of any supplier, and no source is missing. The brief is `packages/ClippedMotionOfFlagsPartIV/target.md`.

## What the target is

The filing restates six files of the collection's Lean (RC/Torque/Velocity/Tangent, Realize, Gate and
Flow, and RC/Torque/Ballet/Line and Plane) in three layers.
- Layer 1, §§1–3. For an object V of weight 1 of an arena and a base point B, the points X ∼ B taken
  modulo infinitesimal distance form a lattice with a squared distance in the sense of
  QuadraticDistanceLattices (the seventeen laws).
- Layer 2, §§4–6. It treats the centred pairing β_U, the push T_U by a point U ∼ 0, and the flow Φ_t
  with its exact distance formula on a plane where β_U is active.
- Layer 3, §§7–10. For admissible motion data it proves that the ideal family has uniformly small
  tails. It builds the plane F of the ideal family and gives the rules by which points of the unit
  view represent PL labels, before the ramp and at a ramp level.
- §11 compares the whole with the manuscript's §6.4.1 and the beginning of §6.4.2.

## Searches (consolidation, ownership)

- **Board targets and designs.**
  - I read the briefs of the three siblings: `packages/ClippedMotionOfFlags/target.md`,
    `…PartII/target.md` and `…PartIII/target.md`. Each lists Part IV as "the tangent lattice …, no
    triage file", restating other files of the same folder.
  - I read the briefs of the suppliers: QuadraticDistanceLattices, SimultaneousTranslatedFlagsPartV
    and CalibrationOfShiftedHeight. I read the accepted designs of HyperfiniteLengthCategoriesPartII,
    PartIII and PartVI under `packages/*/design/README.md`.
  - I grepped every `packages/*/{target,filed}.md` and `design/README.md` for "tangent lattice",
    "Tan_B", "nonstandard hull", "Velocity/(Tangent|Realize|Gate|Flow)" and "Ballet/(Line|Plane)".
  - In the open filings the six files appear only in this filing and in QuadraticDistanceLattices'
    brief and filing. There Realize/Tangent are named as an application, which the brief puts out of
    scope: "a family roadmap after HyperfiniteLengthCategoriesPartVI will have to own it".
  - The other "tangent lattice" hits are homonyms:
    - EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII: the log tangent lattice Λ_x;
    - ArcsAndDiscsOnAmbientAbelianVarietiesPartIV and DiophantineApproximationAndTranscendencePartII:
      the tangent lattice at M of a power series.
- **Neighbours checked by object.** None of these is an overlap.
  - SmoothedRampStatesPartIII–V, by grep for stretch, tangent, push, flow, "infinitesimal distance"
    and quotient. They have a push-forward p_*f, Oscillator Cube/Flow and the extension of ∼ to a size
    c. None has a quotient lattice.
  - PresentationsOfRampStates (#48080) has a "push inequality" for functions of log vectors. Its
    Part II has no hit.
  - MinimalCostLifts I–II, CalibrationOfShiftedHeightPartII and GaugeChangeByExchange (the push of a
    cut map).
  - ExtractionOfGaussianFlagsPartV 3.11, read in its design: rays with ≈ and pairings up to =ₐ.
    It has no lattice quotient, no standard parts and no (K1)–(K17).
- **Main and the open roadmap pull requests.** I ran `roadmaps grep -i --fixed` for:
  - "tangent lattice": only #3027, HeightsForLogSingularMetrics (the tangent lattice of a
    semi-abelian scheme), plus cotangent lattices in other #3027/#3292/#4629 roadmaps. All homonyms.
  - "Tan_B": only `cartan_brauer_hua` in CommutativityTheoremsForRings.
  - "nonstandard hull", "infinitesimal distance", "Torque/Velocity", "Ballet/Plane", "Ballet/Line":
    no match.
  - "ideal family": GeometricTopology only, "full ideal family", a homonym.
- **NonstandardExtensionsAndTransfer (#8484), read at its head.** It has Layer 0 convex subrings and
  Layer 5 standard parts on *ℝ and of hyperfinite sums. It has no nonstandard hull of a metric space
  and no quotient by infinitesimal distance.
- **ValuationsOfOrderedFields (#8690), read at its head.** §1.2 is the standard part, which this part
  cites.
- **Pinned Tau Ceti.**
  - No `stdPart`, no arena, nothing hyperfinite: `grep -rl stdPart` is empty.
  - `TauCeti.IsCATZeroSpace` (Topology/MetricSpace/CATZero.lean:70) is the real CAT(0) class that
    QuadraticDistanceLattices 1.1(b0) bridges to.
  - `SeparationQuotient` occurs only in adic spaces.
- **Pinned Mathlib.** It has the standard part on an ordered field, the separation quotient of a
  pseudometric space and the real square root (names under "Supplier checks"). It has no arena, no
  R_g and no lattice with a squared distance.

**Why no merge.** No open target or design plans Tan_B(V), the push T_U or the flow, or the plane of
the ideal family. QuadraticDistanceLattices plans the class this part instantiates and leaves the
instance to a family roadmap. HyperfiniteLengthCategoriesPartVI excludes standard parts. The
siblings' designs (#48057, #48067, #48086, all blocked) restate other files.

**Why part-ii and not design.**
- The filing is "Part IV" of ClippedMotionOfFlags by name.
- It cites Parts II and III by section, and Part III's 2.9 needs the run, which the later part will
  build in this tangent lattice.
- Layers 1–2 are general, and I considered a separate roadmap for them. QuadraticDistanceLattices
  assigns them to this family, and Layer 3 is their only filed consumer. The brief has the README say
  that Layers 1–2 need neither Part II nor Part III.

## Supplier checks (every cited id read where it stands)

- **HyperfiniteLengthCategoriesPartVI** (accepted design; `packages/HyperfiniteLengthCategoriesPartVI/design/README.md`).
  Its Conventions map §k → L.k.
  - 1.1: the axioms (J), (A), (O).
  - 1.2(b): the joint calculus, representations of 0, shift, seg, and the integrals of tr, d², owe,
    tail².
  - 2.5:
    - (a) symmetry, π(X, 0) = 0, tr 0 = 0;
    - (b) X + 0 = X, 0•X = 0, seg(B, B, t) = B, shift(X, a) + Y = shift(X + Y, a);
    - (c) tr shift, π(X, shift(Y, a)), π(X, a•Y) = max(a, 0)π(X, Y), tr(X + Y);
    - (d) owe(X, Y, a) − owe(Y, X, −a) = tr X − tr Y + a·m, and tail² + tail² = d(shift(X, a), Y)²;
    - (e) shift and seg monotone.
  - 2.6:
    - (a) d(shift(X, a), Y)² and the last inequality d(X + Z, Y + W)² ≤ … ;
    - (b) the four-point estimate, second form;
    - (c) the triangle inequality, |π(X, Z) − π(Y, Z)| ≤ d·norm Z, |tr X − tr Y| ≤ d·√m and
      d(X + Z, Y + Z) ≤ d(X, Y);
    - (d) concavity of π along seg, the CAT(0) inequality, d along one segment, the diagonal bound;
    - (e) sorting.
  - 2.7:
    - (a) sorting for tail², the triangle clause, monotonicity in the shift;
    - (c) owe ≤ tail·√m and |tail − tail| ≤ d + d;
    - (e) the two-sided bound on tail² between two shifts.
  - 3.9(c): boxes of projections. 3.10(a): unit points commute with boxes.
  - Its Scope says that standard parts and completion are not treated.
- **HyperfiniteLengthCategoriesPartII** (accepted design):
  - 1.1(a): ≼_g, ≺_g; 1.1(b): the laws;
  - 1.2(d): moderate and tiny;
  - 2.6(a), (b): R_G and res;
  - 5.14(c): QS_i.
- **HyperfiniteLengthCategoriesPartIII:** 1.2 signatures, 2.4 length categories at a scale (section
  headings read).
- **SimultaneousTranslatedFlagsPartV** (brief; filed §2 read in its `filed.md`):
  - definitions of T and ∼;
  - (c) the cutoff;
  - (f) owe ≺ 1 ⇒ tail(·, ·, 0) ≺ 1;
  - (g) the closure rules, including shift(X, c) ∼ X and c•X ∼ c•Y for c ≼ 1;
  - (h) X ∼ Y, m ≼ 1 ⇒ d ≼ 1.

  Its C1 maps filed §2 to 1.2. Its consumer list names CMF IV for §2(f), (g), (h); (c) is used as well,
  in (K17).
- **QuadraticDistanceLattices** (brief, G1 ids; `filed.md` §§1, 2, 4, 8 read):
  - 1.1(a): (K1)–(K17) as the routes use them. The unit parameters are in (K4)–(K6) and (K11), the fold
    in (K11), (K16) has its absolute value, (K17) is for every ε > 0.
  - 1.1(b0): the CAT(0) bridge, written there.
  - 1.2(a): flats.
  - 2.4(a)–(d): PL; planes; A(a, b) reads az₁ + bz₂; rendering carries max, min, segments and + c;
    A⟦c⟧ = 0 ⊕ c; the trace is linear.
  - 3.8(a): tilt, active.
  - 3.8(c): the test (c3).
  - 3.8(d): D([x, y]_t, x) ≤ t²D(x, y).
  - 3.8(e): order contractions.
  - 3.8(f): a push is an order contraction with D(Tx, x) = K and the upper bound.
  - 3.8(g): the first claim, the isometry and the last claim.
- **ValuationsOfOrderedFields §1.2(b)** at #8690: st restricted to the finite elements is a monotone
  ring homomorphism onto ℝ with kernel the infinitesimals, given an ordered embedding of ℝ.
- **CalibrationOfShiftedHeight** (`filed.md`):
  - §1 is ⊴;
  - §7 recipes and strips;
  - §10(a) δ_q > 0.

  Its brief lists CMF IV for 1.1, 3.7, 3.10, 3.10(a), which matches.
- **ClippedMotionOfFlagsPartII** (`filed.md`):
  - §1(i), (ii): phased families, motion data.
  - §3: Pack, with "P has box 1/2".
  - §4: Metric, with the clause (tail): ntail(y⟨std s⟩, y⟨0⟩, ι(−δc)) ⊴ δK/(1 + c)² in both orders.
  - §6: the admissible (p, z, K) exactly as the filing recalls it.
  - §6(b): wide ⇒ the unit view has weight 1.
  - §7(c): pt X ∼ 0.
  - §11: live families.
  - §11(b): P and 0 are (1/2)-interleaved.
  - §11(c): s⟨0⟩ = s₀ and npair(P, s⟨θ⟩) ≺ 1.
- **ClippedMotionOfFlagsPartIII §5(a)** (`filed.md`): some real A with 0 ≤ A ≤ K has
  st nd(y⟨u⟩, y⟨v⟩) = A·δ·|st u − st v|.
- **Mathlib at the pin.**
  - Algebra/Order/Ring/StandardPart.lean, namespace ArchimedeanClass:
    - `stdPart` :274, `stdPart_monotoneOn` :298, `stdPart_neg` :314, `stdPart_add` :335;
    - `stdPart_sub` :350, `stdPart_mul` :360, `stdPart_map_real` :388;
    - `mk_sub_pos_iff` :411, `lt_of_stdPart_lt` :429, `stdPart_le_of_le` :433.
  - Order/Defs/Lattice.lean:225, `Lattice`.
  - Topology/MetricSpace/Basic.lean: `SeparationQuotient.dist_mk` :207 and
    `SeparationQuotient.instMetricSpace` :211.
  - Analysis/Real/Sqrt.lean, namespace Real: `sq_sqrt` :177, `sqrt_pos` :285.

## Hand checks of the filed routes

All of the following hold as filed.
- **1.1.**
  - (a): the transitivity of ∼ and |d(W, X′) − d(W, X)| ≤ d(X′, X).
  - (e):
    - independence by 2.7(c);
    - reflexivity from X ≤ X;
    - transitivity by the triangle clause of 2.7(a);
    - antisymmetry by 2.5(d) at a = 0.
  - (f): the least upper bound and the greatest lower bound by the tail² sorting clause of 2.7(a), at
    (X, Y, Z, Z) and at (X, X, Y, Z).
  - (g): Y = X ⊔ Y′.
- **1.2.**
  - (e): owe ≤ tail·√m, and STF V 1.2(f) for the converse.
  - (f): S = shift(X, ι c) ⊔ Y represents (x ⊕ c) ∨ y.
  - (g): st of a pseudometric; zero distance exactly for equal classes by 1.1(b).
- **1.3, law by law.**
  - (K2): st d = 0 ⇔ d ≺ 1 for finite d ≥ 0.
  - (K11), the scores:
    - p − p′ = (1 − 2τ)(ξ − η);
    - q = p where ξ ≤ η and q = p′ where ξ ≥ η;
    - min(p, p′) = q for τ < 1/2 and max(p, p′) = q for τ ≥ 1/2, with ι(t) < 1/2 ⇔ t < 1/2 since
      ι(1/2 − t) is a positive standard copy.
  - (K12), (K13): from 2.6(a) and 2.5(c) at m = 1.
  - (K15): owe(Y, X, 0) = owe(X, Y, 0) + tr Y − tr X is finite, ≥ 0 and not infinitesimal.
  - (K16): 2.7(e) at a = 0, b = ι c; st at c and at 0 gives 0 ≤ remainder ≤ c².
  - (K17): the cutoff at r = ι(√ε); a ≤ ι(2ⁿ); monotonicity in the shift.
  - The corollary: D(0 ⊕ (−1), 0) = 1.
- **2.4.**
  - (a): |π(X, U) − π(Y, U)| ≤ d·norm U.
  - (b): zero, concavity by 2.6(d), supermodularity by (O) at (X, U, Y, U).
  - (c): |tr U| ≤ norm U·√m.
  - (d): β_U(0 ⊕ r) + β_U(0 ⊕ −r) = 0, so (c3) holds.
  - (e): π(X, a•U) = max(a, 0)π(X, U).
  - (f): monotone by (A); contraction by 2.6(c); displacement ((ξ + η) − ξ)² = η²; the upper bound is
    the last inequality of 2.6(a) at (X, Y, U, 0).
- **2.5.**
  - (a): the last inequality of 2.6(a) at (X, Y, U, W).
  - (b): 2.6(b), second form, at (X + U, X, Y + W, Y), with 3.8(g)'s first claim for both pushes. The
    remaining quadratic term is n_U² + n_W² − 2n_U n_W = (n_U − n_W)².
- **2.6.**
  - For t ≤ 0, ι(t)•U = 0 (truncated action).
  - (b): scores aη, bη give d² = (a − b)² norm².
  - (c): the upper bound by 2.5(a) and the lower bound by 2.5(b) coincide, since (t·n_U − s·n_U)² =
    (t − s)²n_U².
  - (d): with t_r = (1 − r)t + rs, the corrections are r²(t − s)²n² + 2r²(t − s)b and
    (1 − r)²(t − s)²n² + 2(1 − r)²(t − s)b. Their combination has coefficient
    ρ = (1 − r)r² + r(1 − r)² − r(1 − r) = 0. The bracket is ≤ 0 by 3.8(d).
  - (f): shift(X, ι c) + ι(t)•U = shift(X + ι(t)•U, ι c).
- **3.7.**
  - (a): tail(S, X, −ar)² = a²·tail(Y, X, −r)² and tail(X, S, −ar)² = a²·tail(X, Y, −r)², pointwise.
  - (c): δK = e·c, so δK/(1 + c)² = e·c/(1 + c)² < e. With b = δK/(1 + c)², max(H − ι b, 0) ≺ 1
    gives H < ι(e).
  - (d): (1 − a)(Aδau)² + a(Aδ(1 − a)u)² − a(1 − a)(Aδu)² = A²δ²u²·a(1 − a)·0.
  - (e): both cases |u| ≤ 1 and |u| ≥ 1.
  - (f): Part III 2.5(a) at u and std(st u).
- **3.8.**
  - (b): (Aδ|v₁/δ − w₁/δ|)² = (A(v₁ − w₁))², since δ > 0.
  - (e): both centred pairings are infinitesimal.
- **3.9.**
  - (b): F⟦δ·st(u)·v₁⟧ = F(δ·st u, 0).
  - (d): (c − ι(st c))²·m ≺ 1.
- **3.10.**
  - (c): the trace terms δa·st(ntr P) cancel.
  - (d): (α − λ)η ≤ |α − λ|·|η| ≤ ι(γ) with |η| ≤ 1/2; a factor 2 of slack.

The new Checks of C10 were computed by hand.
- *The ∼ condition is needed.*
  - Take two atoms with weights 1 − w and w, w infinitesimal, and X with scores 0 and 1/√w.
  - Then norm² = 1 and tr X = √w, and tail(X, 0, −a)² = (1 − a√w)² for 0 ≤ a ≤ 1/√w, which is 1/4 at
    a = 1/(2√w).
  - So T(X, 0) fails. In the quotient by infinitesimal distance, (K17) would fail with value 1 at every
    real t ≥ 0, and owe(X, 0, 0) = √w ≺ 1 while tail(X, 0, 0) = 1.
- *G1 at weight 2:* D_μ(x ⊕ c, y) = (x + c − y)² and tr_μ(x ⊕ c) = tr_μ x + c.

## Locator checks (OAI26lib, commit 25d68c0)

- **Fetching.** The sources service fetched the five files missing from the cache: Tangent, Gate, Flow,
  Line and Plane. Realize was already cached. The fetches used scratch keys in a scratch manifest,
  which I deleted afterwards. Only OAI26lib (fetched file Tangent) and OAI26BSD are in the package
  manifest.
- **Offset.** The filed `File:N` numbers are file lines. Extraction line = N + 4, as in Parts II and
  III.
- **Every filed range stands on the declarations it names.**
  - Tangent:
    - 17 Focus, with 19 `mass : V.mass = 1`;
    - 27 Tang, 36 proj, 42 seen_proj, 55 seen_zero, 60 unique, 75 bdd;
    - 81 the LE instance, 104 Max, 118 Lattice;
    - 137 reps_le, 141 segment, 155 translate;
    - 165–167 delta, square, trace; 171 delta, 178 trace, 187 le_owe.
  - Realize:
    - 14 UnitSeg.cast, 26 folded, 59 taylor, 71 tight;
    - 92 `instance : Kit C.Tang`;
    - 163–181 Seen.seg, shift, D, tr, owe, tail.
  - Gate:
    - 20 beta, 23 and 29 Seen.beta and betaDiff, 33 tilt_beta;
    - 48 tr_bdd, 53 beta_shift, 59 norm_bdd, 61 push, 64 Seen.push, 70 push_ok, 90 tr_push;
    - 97 beta_smul, 104 active_smul, 108 active_axes.
  - Flow:
    - 18 D_push_le, 26 d_push, 38 D_push_ge;
    - 57 scaled, 61 flow, 65 Seen.flow, 68 flow_zero;
    - 74 scaled_norm, 81 scaled_d_sq, 93 scaled_beta, 98 scaled_active;
    - 103 D_flow, 117 flow_chord, 135 flow_sup, 141 flow_inf, 147 flow_shift, 153 tr_flow.
  - Line:
    - 14–17 the variables, 46 `hp : Fit p z K`;
    - 23 ui_stretch, 49 Y_zero, 52 ui_sign, 71 line_seg, 91 ui_line, 109 line_tiny.
  - Plane:
    - 27 focus, 30 baseLine, 33 base_seen, 36 base_D, 47 see_zero, 49 base_zero;
    - 55 plane, 66 ramp_ui, 68 active;
    - 80 Draw, 84 ramped, 89 Read;
    - 94 draw_zero, 97 draw_line, 110 congr, 113 read, 118 shift, 128 inf, 132 sup, 137 seg;
    - 148 at_nn, 150 ui, 152 congr, 154 inf, 160 sup, 167 seg, 175 trace, 183 distance, 190 order.
- **Witnesses in the extractions.** OAI26lib (Tangent) line 21 is `structure Focus`, line 23 is
  `mass : V.mass = 1`, line 31 is `structure Tang`. Realize's extraction line 96 is the `Kit` instance.
- **Namespaces.** OAI.NumberTheory.RankCircuits.Velo (Focus, Focus.Tang, Tang.Seen) and
  OAI.NumberTheory.RankCircuits.Ballet (Fit, Fit.Draw, Fit.Read).
- **Closed terms.** None of the six files contains sorry, axiom, admit or native_decide. Line and
  Plane set `synthInstance.maxSize 4096` (Line extraction line 16, Plane extraction line 18). The brief
  says not to copy it.

## Page checks (OAI26BSD)

Printed pages equal page positions: the running head reads "392" at OAI26BSD line 19520, under the
`=== page 392 ===` marker at line 19519.

| Item | Printed page | Witness (OAI26BSD line) |
| --- | --- | --- |
| Theorem 6.8 | p. 356 | 17717 (page marker 17690) |
| δ = ε/(N√S) | p. 356 | 17723–17727 |
| §6.4.1 | p. 392 | 19527 |
| Definition 6.35 | p. 392 | 19539 |
| Definition 6.36 | p. 393 | 19569 |
| Definition 6.37 | p. 393 | 19583 |
| Lemma 6.38 | p. 393 | 19588 |
| Proposition 6.39 | p. 393 | 19605 |
| Definition 6.42 | p. 395 | 19689 |
| Definition 6.43 | p. 395 | 19695 |
| Corollary 6.44 | p. 395 | 19699 |
| "β is supermodular on a chart" | p. 396 | 19717 |
| Definition 6.45 | p. 396 | 19720 |
| Definition 6.46 | p. 396 | 19741 |
| §6.4.2 | p. 399 | 19872 |
| The coordinates "in units of δ = ε/(N√s∗)" | p. 399 | 19890 |
| Definition 6.51 | p. 399 | 19905 |

The filed "l.N" numbers (18741–19122, 17003–17062) come from another extraction and are about 700–800
lines lower. The roadmap cites numbers and pages only.

## Generality

- **G1 (1.3(a)).** The collection fixes m(V) = 1 in `Focus`. Every route of 1.1–1.3 needs only
  m(V) ≼ 1, for 1.1(d) and 1.2(d), and st m(V) > 0, to normalise (K12), (K13) and (K16). Dividing D
  and tr by μ = st m(V) gives the seventeen laws at any standard positive weight. The filed theorem is
  the case m(V) = 1 and stays as filed.
- **Rejected:**
  - a pair-law cone over a general ordered field. STF V 1.2(c), (f), (h) need the cut lemma, and its
    own G2 excludes them.
  - completion and maximal flats: manuscript-only, and asked by no consumer.
  - a change of base point: true, but no consumer; offered as a Check.
  - pushes and flows at any weight: no consumer.
  - a separate roadmap for Layers 1–2: see "Why part-ii".

## Suspicious passages

None. The filed text gives no instruction to the agent. Its "Owned elsewhere" and "Known sources"
paragraphs are citations, read as data.

## Not done

- No Lean was run. The six library files were read as text, as the family's briefs do.
- Nothing is statable at the pins (C8).
