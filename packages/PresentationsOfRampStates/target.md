Verdict: design
Name: PresentationsOfRampStates
Base: none
Owner: none

# Presentations of ramp states, Part I: midpoint inequalities in arenas, plane rotations and transvections in internal general linear groups, admissible log vectors and the amplification lemma, and the cross-distance identity for an action of the moves

Filed as board issue #47431. The filed text (`packages/PresentationsOfRampStates/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design
to the corrections and conventions C1–C9 and to the general targets G1–G5 below. The report
(`reports/TARGET-PresentationsOfRampStates.md`) records the searches, the locator checks and the
clause-by-clause checks of the filed routes. The filed routes check out: no filed statement is false
as written. One cited library family is not at the pins (C3).

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | this roadmap | target #47431 |
| II | PresentationsOfRampStatesPartII | target #47506, available; no triage file |
| III | PresentationsOfRampStatesPartIII | target #47658, available; no triage file |
| later | the smoothing input, subgrids, the presentation and visibility (filed scope) | not filed yet |

**Why `design`.** This entry opens a new roadmap and continues no existing one in its own direction.
It applies the arenas of HyperfiniteLengthCategoriesPartVI and the realization relation and moves of
FrobeniusShearsOnGrids, and its objects are new:
- the midpoint, quadrilateral and tail inequalities for two points of an arena object and an
  automorphism, read in ℝˢ (§1);
- the internal units gl(A), the matrices W(i, j; a, b; c, d), plane rotations and transvections in
  HGL(I, ℝ) (§2);
- the Hamming weight σ and the ℓ¹ norm of internal log vectors, log-admissibility, the action of
  internal permutations and the separation of supports (§3);
- log-regular functions, the push inequality, the amplification lemma and log pair tests (§4);
- the factorization of a transvection into an orthogonal element, a dilation and an orthogonal element,
  with an explicit dilation (§5);
- for a group homomorphism from the moves to the automorphisms of an arena object: steady points, the
  cross square, reference points, echo points, the cross residual, pairs of moves presenting a log
  vector and onset points, with the cross-distance identity and the transvection move (§§6–9).

Parts II and III are separate targets. Each is later than this part and should be triaged `part-ii`
with Base PresentationsOfRampStates (Consumers).

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti. The report has the detail.
- *No other filing restates the ten files* (RankCircuits/Marker/{SyncMetric, Plane, Score, Variation,
  Amplify, Shear, Orbit, Cross, Passage, Slide}). In the open board issues only
  PresentationsOfRampStatesPartIII names two of them (Marker/Slide, Marker/Variation), among the files
  it cites through this part and does not restate. No roadmap on main or at an open head names any
  of them, the name of this roadmap, "log-admissible", "echo point", "steady point", "onset point" or
  "cross-distance identity" in this sense.
- *The later parts are not overlaps.* PresentationsOfRampStatesPartII holds losses carried by sets of
  automorphisms, scores on the alphabet of notes, the charges of a row, instruments and clock
  certificates; it cites nothing of this part. PresentationsOfRampStatesPartIII holds prices of note
  matrices, reachability with a cap, tags and permits, permitted proximal steps and the conditional
  distance and tail laws; it cites this part by filed id (Consumers).
- *One clause-level overlap, settled here: SmoothedRampStatesPartVI §2* (#47626, available, no triage
  file). For four arbitrary points a, b, c, e of an arena object it states Δ ≥ 0, the bound Δ ≤ 4δ
  (Δ the quadrilateral gap, δ the midpoint loss) and the tail bound
  (tail(a, c, t) − tail(b, e, t))² ≤ 4δ, from the same HyperfiniteLengthCategoriesPartVI sections and
  the same CATZeroSpaces addition. Filed §1(b), (d) and (f) here are these statements at the points
  (X, Y, rX, rY) for an automorphism r. This is two clauses of two targets, not two theories, so no
  merge. One owner: this roadmap states the four-point forms as G1 (item 1.1(g)). It was filed first,
  it needs nothing of SmoothedRampStatesPartVI, and nothing it cites depends on that part, so no cycle
  arises. SmoothedRampStatesPartVI's triage should cite 1.1(g) for its §2(a) and the tail bound of its
  §2(d), and keep the rest of its §2 (Consumers).
- *Neighbours, not overlaps.*
  - HyperfiniteLengthCategoriesPartVI (accepted design) owns arenas, d, seg, tail, the four-point
    estimate, the CAT(0) inequality and the hinge functionals (its 0.17–0.20, 1.1–1.2, 2.5–2.7, 4.13),
    and its package adds the CATZeroSpaces section on metrics with values in an ordered field.
    §1 here reads these in ℝˢ for one automorphism. Its 4.13(b), (c) state the flag case, as filed §1
    says.
  - SmoothedRampStatesPartIV §1 (#47430) compares tails of a pair and of its translate by a third point.
    That is a different inequality: translation, not an automorphism and a midpoint.
  - SmoothedRampStatesPartIII 1.2 (triage brief on board main) owns X ≈_g Y; §1(e) here is compared with
    its 1.2(c), as filed.
  - FrobeniusShearsOnGrids (triage brief on board main; DESIGN #48003) owns the identity off a predicate,
    orthogonal elements, dil, pm_ℝ, the active markers, "s realizes g", F_a and sh(D). Its brief already
    lists this part as a consumer that restates other files.
  - BackwardErrorAnalysisOfMatrixAlgorithms 4.1 (main) defines a plane rotation matrix (its givens p q c s)
    on Fin m for rounding-error bounds, with the sign convention [c, s; −s, c]. It proves no group law,
    so it is a comparison for §2(c). MatrixFactorizationsAndSparseElimination lists Givens rotations
    as out of scope.
  - ArakelovDegreesOnArithmeticGaussianGeometries 6.3 (#7270) has an "amplification lemma" on degrees of
    step-generated subobjects. It is a homonym and an unrelated statement.
- *Libraries.*
  - Mathlib has `Matrix.transvection`, `Matrix.single`, `hammingNorm`, the ℓ¹ norm of `PiLp` 1, the
    orthogonal group (`Matrix.orthogonalGroup`) and the extension of a partial injection to a permutation
    (`Equiv.Perm.exists_extending_pair`, `Equiv.Perm.extendDomain`).
  - Tau Ceti has the laws of the Hamming norm (`TauCeti.hammingNorm_neg`, `TauCeti.hammingNorm_add_le`,
    `TauCeti.hammingNorm_sub_le`, `TauCeti.hammingNorm_single_le_one`, `Equiv.hammingNorm_comp`),
    transvections as units (`TauCeti.transvectionUnit` and its laws), extension by the identity
    (`Function.Embedding.extendGL`), the rotation of the plane in SO(2)
    (`Matrix.SpecialOrthogonalGroup.planeRotation`), the KAK decomposition and the singular value
    decomposition (Suppliers).
  - Neither library has anything internal, a plane rotation on a general index type with its group laws
    (C3), the separation of supports (G3), or a factorization of a transvection with an explicit
    diagonal factor (G4). The KAK statements give existence and uniqueness of the diagonal only, as the
    filed Known side of §5 says.

## Corrections and conventions (binding)

- **C1 — ids.** PresentationsOfRampStatesPartIII cites this part by filed §k(x), including sub-clauses
  ("Part I §8(b1)", "§8(b2)") and "Part I §10". Number the sections `L.k` with the filed number k as
  minor id, and keep every clause and sub-clause label: the Definitions (1)–(3) of §2 and (1)–(5) of
  §3, (a)(i)–(iv) of §4, (d1)–(d5) of §7, (e1)–(e5) of §6, (f1)–(f3) of §7, (b1)–(b4) of §8, and
  (c)(i)–(iii) of §9.
  - Layer 1 = 1.1–1.5 (filed §§1–5). Name it by its mathematics, for example "Midpoints in arenas,
    plane rotations and transvections, admissible log vectors and amplification".
  - Layer 2 = 2.6–2.9 (filed §§6–9), for example "The cross-distance identity for an action of the
    moves".
  - Filed §10 becomes the section "Relation to the manuscript" after Layer 2, with its items (1)–(9)
    kept. Say there that it is filed §10.
  - The Conventions carry the table "filed §k(x) ↦ L.k(x)" once and say that "§n(x)" in the family's
    numbering is clause (x) of the section with minor id n.
  - New clauses take the next free letter of their section and are never inserted between filed
    clauses: G1 is 1.1(g), G3 is 1.3(g), G2 is 1.4(f), G4 is 1.5(c), G5 is 2.9(e).
  - Dependencies inside the part: 1.1, 1.2 and 1.3 need only suppliers; 1.4 needs 1.3; 1.5 needs 1.2;
    2.6 needs 1.1 and 1.3; 2.7 needs 1.1, 1.3, 1.4 and 2.6; 2.8 needs 1.1, 1.3, 2.6 and 2.7; 2.9 needs
    1.1–1.3, 1.5, 2.6 and 2.8. The filed order respects this; keep it.
- **C2 — supplier ids.** The filed text cites its suppliers in the family's §k numbering. Translate each
  citation once, to the ids of the Suppliers table. Every cited id exists there with the content the
  filed routes use (report). Four completions:
  - The filed Notation takes ℝˢ, ℕˢ and [n] from HyperfiniteLengthCategories §§5–7. The standard
    internal type αˢ is that roadmap's 2.4, so add HyperfiniteLengthCategories 2.4 to the needs of 1.2
    and 1.3, as the FrobeniusShearsOnGrids and SimultaneousTranslatedFlagsPartII briefs do.
  - "The addition to CATZeroSpaces §1.3 written in HLC VI §6" is the section that
    HyperfiniteLengthCategoriesPartVI's package adds at the end of CATZeroSpaces Layer 1, under the title
    *Metrics with values in an ordered field*. Its design records it as the gap
    ordered-field-reshetnyak-quadrilateral. 1.1(d) uses its clause (i), and 1.1(b), (c) use its
    clauses (ii), (iii) through HyperfiniteLengthCategoriesPartVI 2.6(b), (d). Its id is fixed only when
    it lands: open PRs #8409 and #9380 each add a section 1.4 to CATZeroSpaces Layer 1. Cite it by
    roadmap, layer and title until then.
  - The route of filed §6(e4) cites "FSG I §1(d) and §3(d)". That pairs FrobeniusShearsOnGrids 1.1(d)
    (the exchange rule for pm_ℝ) with this roadmap's own 1.3(d) (r·x = m(pm_ℝ(r))x). Write both owners
    explicitly.
  - RestrictionToSynchronizedIntervals has an open PR (#9486), so sign its citations
    (`RestrictionToSynchronizedIntervals §1.2(b)`).
- **C3 — library names at the pins.** The Known side of filed §2 names a Givens rotation of Tau Ceti and
  five lemmas about it (orthogonality, transpose and the three coordinate rules), in a file
  LinearAlgebra/Matrix/OrthogonalGroup/Givens.lean. Neither the file nor any of the six declarations is
  in the pinned Tau Ceti (searched by name and by object; report). Do not cite them. If the design
  mentions them at all, write them in plain type with "not at the pin". At the pins the comparison for
  2.2(c) is this:
  - for an angle θ, the block [c, −s; s, c] at c = cos θ, s = sin θ is the matrix of
    `Matrix.SpecialOrthogonalGroup.planeRotation` θ (`Matrix.SpecialOrthogonalGroup.coe_planeRotation`,
    `Matrix.SpecialOrthogonalGroup.planeRotation_neg`), as filed;
  - the extension to the index type is `Function.Embedding.extendGL` along 0 ↦ i, 1 ↦ j;
  - `TauCeti.Matrix.SpecialOrthogonalGroup.coordinateRotation` is the case c = 0, s = 1;
  - BackwardErrorAnalysisOfMatrixAlgorithms 4.1 defines the matrix on Fin m with the opposite sign of s.

  Every other library name the filing cites is at the pins with the content it uses (Suppliers).
- **C4 — one symbol, one meaning.** The filing reuses letters inside this part and against its
  suppliers. The Conventions rename each clash once, mention the filed letter, and keep the letters
  that PresentationsOfRampStatesPartIII uses in the sense used here (m, N, σ, χ, ρ, F(x), e_ij(r),
  A(k), sh(D), ‖·‖₁).
  - *m*: the size m = Q_500^1000 (§§3, 9), the homomorphism m : HGL(I, R) → HMatrix(I, I, R) (§§2, 3, 5,
    9), and the weight m(V) of an arena object (§1(f), HyperfiniteLengthCategoriesPartVI). Keep m for
    the size. Write the homomorphism with the symbol of the SimultaneousTranslatedFlags and
    FrobeniusShearsOnGrids designs, and the weight as wt(V) or with its argument always.
  - *r*: an automorphism (§1), an internal permutation of Marker (§§3, 4, 6), and a real number (§§5, 9,
    e_ij(r)).
  - *t*: the parameter of tv(i, j; t) (§§2, 5, 9), a move (§8), an internal table (§4) and the shift in
    tail(·, ·, a) of route texts.
  - *s*: the sine in rot(i, j; c, s) (§2) and a move (§§6–9).
  - *u, v*: orthogonal elements (§§5, 8), u ∈ R_topS (§§7(f), 8(d)), and v(i), v(G), the values of an
    index and of a scale.
  - *a*: a level (§§1(e), 4), an element of R_g in tail (§1(f)), and an entry of W (§2).
  - *A*: the active markers A(k), the function A of a log pair test (§4(d)), and matrices A, B (§2).
  - *R*: the reference point R (§7), the residue fields R_g and R_topS, and the ring of G4.
  - *T, E, d, M*:
    - T = [horizonN] (§4) and the ordinary term T(x) of the route of §6(c);
    - E_ij(t) (§9(b)), E = 1/δ in the route of §4(c), and E(a) of GeometryOfPositiveForms;
    - the distance d and the entry d of W;
    - the midpoint M and the manuscript M1.
  - *P*: the action P : Move → Aut(V) (§§6–9). G2 writes its set of active indices Λ for this reason.

  Words that clash. Keep the filed words, with one Conventions sentence each:
  - *log vector*, not "score". The library calls log vectors ScoreVec, log-admissibility ScoreOK and the
    level Q_475 scoreBudget. PresentationsOfRampStatesPartII §6 has scores on the alphabet of notes,
    a different object.
  - *presents* (2.8(a)) is a relation between a pair of moves and a log vector. It is not the
    presentation that later parts construct, nor M1 Theorem 4.45 item 3, as filed §10(9) says. The
    library calls the relation Passage, which is also the name of a statement of
    SpecializationToCommonQuotientsPartII §3 cited across the family. Write "presents", never "Passage",
    outside locators.
  - *push inequality* (1.4(b)) is not the push of SmoothedRampStatesPartIII §14.
  - *reference point* (2.7(a)) is unrelated to the reference flags of InterpolationByReferenceFlags.
  - *amplification lemma* is unrelated to that of ArakelovDegreesOnArithmeticGaussianGeometries 6.3.
  - Library words to keep out of prose (locators only):
    - for log vectors and their norms: voice (σ; SmoothedRampStatesPartIII §14 has a voice), noteCap (N),
      Apart (disjoint supports), reshuffle (r·x), variation (‖·‖₁);
    - for the moves: lap (χ), strike (F(x)), slider (tv), plane (rot), duolog (e_ij), fleck (E_ij);
    - for the frames: Turn (orthogonal), FixedOff (identity off), pool k (A(k)), RetireOK (within the
      budget);
    - for the rest: Sync.half (mid), Heap ([horizonN]), Regular (log-regular), PairTest (log pair test),
      outer and inner (Q_490, Q_483).
- **C5 — hypotheses and definitions.**
  - Reference points, echo points and onset points are definitions, with no instance constructed here,
    as filed. PresentationsOfRampStatesPartIII supplies one.
  - χ depends on the action P; write χ_P wherever two actions could be meant.
  - gl(A) takes the junk value 1 at singular A, and rot and tv are defined for all arguments. Statements
    use them only under the hypotheses of 2.2(c), (d), as filed.
  - The internality claim of 2.6(c) has no declaration of the collection behind it. It is deduced in its
    route from HyperfiniteLengthCategories 2.5(e), 3.6(a), SimultaneousTranslatedFlagsPartII 1.2
    (Definitions (2), (3)), FrobeniusShearsOnGrids 1.1(c), 1.4(a) and
    RestrictionToSynchronizedIntervalsPartII 2.7(c). Keep the filed sentence that says so.
- **C6 — locators.**
  - The manuscript (key OAI26BSD) is cited by printed number and page. Printed pages equal page
    positions in this file.
    - Theorem 4.45: pp. 171–172; item 2's paragraph on shears and item 3 are on p. 172.
    - Section 4.6.2.5: p. 186.
    - Definition 4.66: p. 205.
    - Theorem 4.74: p. 207, invariance under lifts of live rotations.
    - Theorem 4.75 with "Distances and laws" (1): p. 209.
    - Section 4.7.2.2: pp. 216–218, with the marker displacement, the repeated shifts, the function b and
      the quantiles on pp. 216–217 and the short chords on p. 218.
    - Definition 4.82: p. 216.
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap. Cite
    OAI26lib by folder, file and declaration name in plain type: len, dsq, hinge_discrepancy, asGL,
    Window2.mat, plane, slider, voice, ScoreOK, exists_apart_reshuffle, variation, Regular, Push,
    amplify, PairTest, pair_tiny, duolog, slider_factors, Play, Steady, strike, lap, Reference, Echo,
    residual, lap_law, cross, Passage, passage_cross, passage_tail, fleck, Onset, Onset.slide, and so on.
  - Some cited steps are `private`; say so where they are cited:
    - in Marker/Amplify: heap, tree, toll, get_peak, ripens, splitRel, castTree;
    - in Marker/Shear: quadratic, legs;
    - in Marker/Score: displace, the finite lemma behind exists_apart_reshuffle and G3(i);
    - in Marker/SyncMetric: tails, the identity used by hinge_discrepancy.
- **C7 — the comparison with the manuscript.** Filed §10 checks out against M1 (report).
  - Item (1) reads Section 4.7.2.2 (p. 216) with FrobeniusShearsOnGrids' Relation to the manuscript
    (1)–(3).
  - Item (2) reads Definition 4.82.
  - Item (3) reads the last paragraph of Theorem 4.74.
  - Items (4)–(7) read Section 4.7.2.2, pp. 216–217.
  - Item (8) reads Theorem 4.75, "Distances and laws" (1).
  - Item (9) reads Section 4.6.2.5 and Theorem 4.45 items 2–3.

  It stays a comparison in the author's words, with the locators of C6 and no status.
- **C8 — status words and Suggested.lean.**
  - Every filed section is "definitions; T1" (§5: "definition; T1"), as filed. The four headlines are
    T1. G1–G5 are argued here, T1.
  - The headlines (1.4(c), 2.7(e), 2.8(c), 2.9(d)) and G1, G2, G5 need the internal universe, arenas,
    the rack, the moves and the frames. These are roadmap definitions (HyperfiniteLengthCategories
    I–VI, RestrictionToSynchronizedIntervalsPartII, SimultaneousTranslatedFlags, FrobeniusShearsOnGrids)
    far from simple, so they stay in the README. Say so in "How to read the build".
  - Statable at the pins with Mathlib alone, and recommended for `Suggested.lean`:
    - G3(i), the separation of supports on a finite type;
    - G4(i), the factorization of a real transvection with its explicit diagonal factor and the bound
      0 ≤ r ≤ |t|.

    Neither needs sorry'd data. The design picks the minimal Mathlib imports.
- **C9 — boundaries in the Summary.** Say what this part does not state:
  - the internal universe, transfer, index data, legality, scales, residue fields and Q_i
    (HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII);
  - arenas and their geometry over an ordered field (HyperfiniteLengthCategoriesPartVI, with its
    CATZeroSpaces addition);
  - embeddings and automorphisms of arena objects (RestrictionToSynchronizedIntervals);
  - internal matrices, the named sizes, the rack and the moves (RestrictionToSynchronizedIntervalsPartII);
  - internal norms and moderate elements (SimultaneousTranslatedFlags);
  - the frames, wide and the block matrices on the columns (SimultaneousTranslatedFlagsPartII);
  - the identity off a predicate, orthogonal elements, dil, pm_ℝ, active markers, realization, F_a and
    sh(D) (FrobeniusShearsOnGrids);
  - the inequalities of nonpositive curvature for real metrics (CATZeroSpaces);
  - ≈_g (SmoothedRampStatesPartIII);
  - the matters of the later parts: losses carried by sets of automorphisms, scores on notes, charges,
    reachability with a cap, permitted proximal steps, the smoothing input, subgrids, the presentation
    and visibility.

## Scope

**What this part owns.** Two layers, in the filed order (C1).
1. *Layer 1, midpoints in arenas, plane rotations and transvections, admissible log vectors and
   amplification* (1.1–1.5).
   - 1.1: ℓ = val∘d and mid for points of an arena object at a scale g and an automorphism r. It has the
     metric laws (a), the quadrilateral inequality (b), the midpoint bounds (c), the displacement of a
     midpoint (d), squared distances of close pairs at a level (e) and the tail inequality (f); G1 is
     (g). The comparison with HyperfiniteLengthCategoriesPartVI 4.13(b), (c) for flags is kept.
   - 1.2: gl(A), W(i, j; a, b; c, d), rot and tv in HGL(I, ℝ), with (a)–(d) and the Known side corrected
     by C3.
   - 1.3: σ, disjoint supports, log-admissibility at (k, a), r·x and ‖·‖₁, with (a)–(f); G3 is (g).
   - 1.4: log-regularity, the push inequality, the amplification lemma (c), log pair tests (d) and their
     consequence (e); G2 is (f).
   - 1.5: e_ij(r), (a), the factorization (b) with the Known side on KAK and singular values; G4 is (c).
2. *Layer 2, the cross-distance identity for an action of the moves* (2.6–2.9). Throughout, V is an
   object of an arena at topS and P : Move → Aut(V) is a group homomorphism.
   - 2.6: steady points, the cross square χ, (c)–(f).
   - 2.7: reference points, echo points, the cross residual ρ, (d1)–(d5), the identity (e) and (f1)–(f3).
   - 2.8: pairs of moves presenting a log vector, (b1)–(b4), the identity for two moves (c) and tails (d).
   - 2.9: σ(single_i(r)) and the entries of tv (a), tv on the columns (b), onset points (c), the
     transvection move (d); G5 is (e).

**What it does not own** (C9). Everything that the filed "Owned elsewhere" paragraph lists, at the ids
of the Suppliers table.

**Additions to suppliers.** None. The filing asks none. The one statement it uses that a supplier's
text does not yet carry, the CATZeroSpaces section on metrics with values in an ordered field, is
already planned by HyperfiniteLengthCategoriesPartVI's design (C2). I checked every other object that
the routes take from a supplier: each is stated where the filed text cites it, with the clause letters
used (report). The general four-point forms that SmoothedRampStatesPartVI §2 also states are this
roadmap's own (G1).

## Final targets

Notation is the filed text's after C4.
- g is a scale; V is an object of an arena at g (at topS in Layer 2), with ℓ(X, Y) = val d(X, Y),
  mid(X, Y) = seg(X, Y, 1/2) and Aut(V) acting on Pt(V).
- Marker = [m] with m = Q_500^1000, Col = ★(Marker ⊔ Bit), and Move, the group of internal moves, as in
  RestrictionToSynchronizedIntervalsPartII 1.2, 1.3, 2.7(c).
- A log vector is an internal map x : Marker →ᵢ ℝˢ, with σ(x) its Hamming weight and N = log Q_100.
- x is log-admissible at (k, a) if σ(x) ≤ a, Σx = 0, x_i = 0 for i ∉ A(k), and |x_i| ≤ N for all i.
- "Within the budget" is k ≤ Q_451; A(k), dil, pm_ℝ, wide, "s realizes g", F_a and sh(D) are those of
  FrobeniusShearsOnGrids 1.1–1.4.
- ≼_a, ≺_a, ≤ₐ_a and =ₐ_a are the relations of HyperfiniteLengthCategoriesPartII 1.1(a).

Every other numbered statement of filed §§1–9 is a target of its section as filed.

1. **The amplification lemma** (filed §4(c), item 1.4(c); headline). Let T = [horizonN]. f is
   *log-regular at k* if:
   - (i) for every internal table t : T →ᵢ (Marker →ᵢ ℝˢ), some internal g : T →ᵢ ℝˢ has
     g(i) =ₐ_(Q_490) f(t(i)) wherever t(i) is log-admissible at (k, Q_490);
   - (ii) f(0) =ₐ_(Q_490) 0;
   - (iii) f(r·x) =ₐ_(Q_490) f(x) for x log-admissible at (k, Q_490) and every internal permutation r of
     Marker fixing every i ∉ A(k);
   - (iv) f(x)² ≼_(Q_466) 1 + σ(x) for x log-admissible at (k, Q_490).

   f satisfies the *push inequality at (k, a)* if f(x) + f(y) ≤ₐ_a max(f(x + y), f(x − y)) for x, y
   log-admissible at (k, a) with disjoint supports and σ(x) + σ(y) ≤ a.

   Statement: let k be within the budget, f log-regular at k, 0 ≤ a ≤ Q_490, f satisfying the push
   inequality at (k, a), b ≥ Q_466, and δ ≠ 0 with δ ≥ 0, δ ≺_b 1 and 1 ≺_(1/δ) a. Then f(z) ≤ₐ_b 0
   for every z log-admissible at (k, b). Its consequence 1.4(e): for a log pair test (A, f) at k (filed
   §4(d)), f(z) =ₐ_(Q_475) 0 for every z log-admissible at (k, Q_475).
   Status: T1. Locator: OAI26lib Marker/Amplify (Regular, Push, amplify, PairTest, pair_tiny).
2. **The cross-distance identity** (filed §7(e), item 2.7(e); headline). F(x) = F_(dil x) and
   χ(X, Y; x) = ℓ(X, F(x)Y)².
   - X is a *steady point at k* if ℓ(X, 0) is moderate at gS, and ℓ(X, sX) is tiny at gS for every move s
     and every orthogonal u ∈ HGL(Marker, ℝ) that is the identity off A(k) and such that s realizes
     wide(u).
   - R is a *reference point at k* if: k is within the budget; s ↦ P(s) is legal; R is steady at k;
     χ(R, R; x) ≼_(Q_466) 1 + σ(x); and χ(R, R; x + y) =ₐ_(Q_490) χ(R, R; x) + χ(R, R; y). The last two
     hold for x, y log-admissible at (k, Q_490), the additivity for disjoint supports with
     σ(x) + σ(y) ≤ Q_490.
   - X is an *echo point of R at k* if ℓ(X, R) ≼_(Q_466) 1, X is steady at k, and
     χ(X, X; x) ≤ₐ_(Q_490) χ(R, R; x) for x log-admissible at (k, Q_490).

   Statement: for a reference point R at k, echo points X, Y of R at k and every x log-admissible at
   (k, Q_475), χ(X, Y; x) =ₐ_(Q_475) ℓ(X, Y)² + χ(R, R; x). With (f1)–(f3) as filed. Status: T1.
   Locator: Marker/Cross (Reference, Echo, lap_law, cross, pure_sq, tail_eq).
3. **The identity for two moves** (filed §8(c), item 2.8(c); headline). (s, t) *presents x at k* if x is
   log-admissible at (k, Q_475) and some orthogonal u, v ∈ HGL(Marker, ℝ), both the identity off A(k),
   have s⁻¹t realizing wide(u·dil(x)·v). Statement: for R, X, Y as in 2 and (s, t) presenting x at k,
   ℓ(sX, tY)² =ₐ_(Q_475) ℓ(X, Y)² + χ(R, R; x); and 2.8(d) for tails. Status: T1. Locator:
   Marker/Passage (Passage, passage_cross, passage_tail).
4. **The transvection move** (filed §9(d), item 2.9(d); headline). X is an *onset point* if X is steady
   at 0, every move realizing some sh(D) with D ∈ HMatrix(Marker, Bit, ℝ) moves X by a gS-tiny distance,
   and χ(X, X; e_ij(r)) ≼ 1/m for all markers i ≠ j and 0 ≤ r ≤ 2/√m. Statement: for an onset point X,
   a marker i and j ∈ Col with mc(i) ≠ j, some move s realizes tv(mc(i), j; 1/√m) and has
   ℓ(X, sX)² ≼ 1/m. Status: T1. Locator: Marker/Slide (Onset, Onset.slide).
5. **G1 — the four-point forms** (new clause 1.1(g); general form of 1.1(b), (d), (f)).
   - Setting: a pair-law cone P over a linearly ordered field K with square roots
     (HyperfiniteLengthCategoriesPartVI 0.17); a, b, c, e ∈ P; n = seg(a, b, 1/2), n′ = seg(c, e, 1/2);
     t ∈ K.
   - (i) 4d(n, n′)² ≤ d(a, c)² + d(a, e)² + d(b, c)² + d(b, e)² − d(a, b)² − d(c, e)².
   - (ii) (tail(a, c, t) − tail(b, e, t))² + (tail(c, a, −t) − tail(e, b, −t))² + 4d(n, n′)²
     ≤ 2(d(a, c)² + d(b, e)²).
   - In an object of an arena at g, with K = R_g and t ∈ R_g, both read in ℝˢ through val.
   - Relation to the filed clauses: filed (d) is (i), and filed (f) is (ii) without its second square,
     each at (a, b, c, e) = (X, Y, rX, rY), with rM = mid(rX, rY) by (c) and ℓ(rX, rY) = ℓ(X, Y) by (a).
     Filed (b) is (i) at (a, b, c, e) = (X, U, Y, Z), with 4d(n, n′)² ≥ 0.
   - Route. (i) is clause (i) of the CATZeroSpaces addition (C2), with the CN points n and n′ given by
     the CAT(0) inequality at t = 1/2 (HyperfiniteLengthCategoriesPartVI 0.19(d)). For (ii), put
     p = tail(a, c, t), p′ = tail(c, a, −t), q = tail(b, e, t), q′ = tail(e, b, −t), h = tail(n, n′, t),
     h′ = tail(n′, n, −t), all ≥ 0.
     - By 0.18(d) and 0.19(a) there, p² + p′² = d(a, c)² + 2t(tr a − tr c) + t²m, likewise for (b, e)
       and for (n, n′), and tr n − tr n′ is the mean of tr a − tr c and tr b − tr e (0.18(c)).
     - The segment rule for tail (0.20(a)) at the parameter 1/2 gives h ≤ (p + q)/2 and
       h′ ≤ (p′ + q′)/2.
     - The terms in t cancel, so 2d(a, c)² + 2d(b, e)² − 4d(n, n′)² = 2(p² + q²) + 2(p′² + q′²)
       − 4(h² + h′²) ≥ (p − q)² + (p′ − q′)².
     This is the filed route of (f) with (c, e) in place of (rX, rY).
   - Checks. In a real inner product space with its midpoints, (i) is an equality: both sides are
     ‖a + b − c − e‖². In the one-point weighted model (P = K, weight 1,
     tail(x, y, t) = max(x − y + t, 0)), (ii) can be strict: at a = b = 0, c = 1, e = −1 and t = 0 it
     reads 2 ≤ 4.

   Status: T1. README only (C8). SmoothedRampStatesPartVI §2(a), (d) state (i) and the first square of
   (ii) for arena objects (No merge).
6. **G2 — amplification at any levels over any active set** (new clause 1.4(f); general form of
   1.4(c), (e)).
   - Data: an internally finite internal type I with index data; an internal predicate Λ on I; N ∈ ℝˢ
     with N ≥ 0; levels 2 ≤ L₁ ≤ L₂ with L₂ ≤ |Λ|ₕ and L₂ < H, where H is horizonN read in ℝˢ.
   - Definitions: σ, disjoint supports and r·x as in 1.3, for vectors I →ᵢ ℝˢ. x is admissible at
     (Λ, N, a) if σ(x) ≤ a, Σx = 0, x_i = 0 for i ∉ Λ and |x_i| ≤ N. Regularity at (Λ, N; L₁, L₂), the
     push inequality at (Λ, N, a) and pair tests at (Λ, N; L₁, L₂) are 1.4(a), (b), (d) with A(k)
     replaced by Λ, log Q_100 by N, Q_490 by L₂ and Q_466 by L₁.
   - (i) If f is regular, 0 ≤ a ≤ L₂, f satisfies the push inequality at (Λ, N, a), b ≥ L₁, and δ ≠ 0
     with δ ≥ 0, δ ≺_b 1 and 1 ≺_(1/δ) a, then f(z) ≤ₐ_b 0 for every z admissible at (Λ, N, b).
   - (ii) If (A, f) is a pair test and b, d₂, b₁, d₁ ∈ ℝˢ satisfy L₁ ≤ b, 1 ≺_b d₂, 1 ≺_(d₂) b₁,
     1 ≺_(b₁) d₁ and 1 ≺_(d₁) L₂, then f(z) =ₐ_b 0 for every z admissible at (Λ, N, b).
   - Relation to the filed clauses: 1.4(c), (e) are the case I = Marker, Λ = A(k), N = log Q_100,
     L₁ = Q_466, L₂ = Q_490, and in (ii) (b, d₂, b₁, d₁) = (Q_475, Q_478, Q_483, Q_485). L₂ ≤ |Λ|ₕ holds
     there because Q_490 ≤ m/2 ≤ |A(k)|ₕ for k within the budget (FrobeniusShearsOnGrids 1.2(b)), and
     L₂ < H because every Q_i is below the horizon (HyperfiniteLengthCategoriesPartII 5.14(c)).
   - Route: the filed routes with these replacements. The budget enters the filed route of (c) twice.
     - The separation of supports at (x, x) is replaced by G3(ii), since 2σ(x) ≤ a ≤ L₂ ≤ |Λ|ₕ.
     - Q_490 < horizonN is replaced by L₂ < H.

     Neither the size of N nor Σx = 0 is used beyond their closure under x ± r·x. In (ii) the chain gives
     the hypotheses of (i) twice, as in the filed route of (e): first at (a, b, δ) = (L₂, b₁, 1/d₁),
     then at (b₁, b, 1/d₂).

   Status: T1. README only.
7. **G3 — separation of supports** (new clause 1.3(g); general form of 1.3(e)).
   - (i) Let I be a finite type, Λ a predicate on I, M a type with a zero, and x, y : I → M with y_i = 0
     for i ∉ Λ. Assume |{i ∈ Λ : x_i ≠ 0}| + |{i : y_i ≠ 0}| ≤ |Λ|. Then some permutation r of I has
     r(i) = i for i ∉ Λ and, for every i, x_i = 0 or y(r⁻¹(i)) = 0.
   - (ii) Internally: for an internally finite internal type I with index data, an internal predicate Λ
     and internal x, y : I →ᵢ ℝˢ with y = 0 off Λ and σ(x) + σ(y) ≤ |Λ|ₕ, some internal permutation r
     of I fixes every i ∉ Λ, and x and r·y have disjoint supports. Filed 1.3(e) is the case I = Marker,
     Λ = A(k), with m/2 ≤ |A(k)|ₕ (FrobeniusShearsOnGrids 1.2(b)).
   - Route: the filed route of 1.3(e). Λ minus the support of x has |Λ| − |{i ∈ Λ : x_i ≠ 0}| ≥
     |supp y| elements, so the steps go through with `Function.Embedding.nonempty_of_card_le`,
     `Equiv.Perm.exists_extending_pair` and `Equiv.Perm.extendDomain`. (ii) is the transfer of (i)
     (HyperfiniteLengthCategories 2.5).
   - Check: the hypothesis is needed. For I = Λ with one point and x = y = 1, the only permutation is
     the identity, and x_0 ≠ 0 ≠ y_0.

   Status: T1. (i) is statable at the pins; a Suggested.lean statement (C8).
8. **G4 — the factorization of a transvection for every parameter** (new clause 1.5(c); general form of
   1.5(b)).
   - (i) Let n be a finite type with decidable equality, i ≠ j in n, t ∈ ℝ and r = 2·arsinh(|t|/2). Then
     0 ≤ r ≤ |t|. There are u, v in `Matrix.orthogonalGroup` n ℝ with `Matrix.transvection` i j t =
     u·D_r·v, where D_r is the diagonal matrix with e^(r/2) at i, e^(−r/2) at j and 1 elsewhere.
   - (ii) Internally, for an internal type I with index data, i ≠ j in I and every t ∈ ℝˢ:
     tv(i, j; t) = u·dil(e_ij(r))·v, with r the transferred 2·arsinh(|t|/2), 0 ≤ r ≤ |t|, and u, v
     orthogonal in HGL(I, ℝ) (FrobeniusShearsOnGrids 1.1(b)). Filed 1.5(b) is the case t ≥ 0, with its
     weaker bound r ≤ 2t.
   - Route (i):
     - for t ≥ 0, the filed route of 1.5(b) in ordinary matrices, with z = arsinh(t/2):
       e^z − e^(−z) = 2 sinh z = t (`Real.sinh_arsinh`), and z ≤ sinh z (`Real.self_le_sinh_iff`) gives
       r = 2z ≤ t;
     - for t < 0, let ε be the diagonal matrix with −1 at j and 1 elsewhere. It is orthogonal and commutes
       with D_r, and ε·transvection(i, j, t)·ε = transvection(i, j, −t), so the factors for −t give
       transvection(i, j, t) = (εu)·D_r·(vε).

     (ii) is the transfer of (i), with dil(e_ij(r)) as in FrobeniusShearsOnGrids 1.1(c) and 1.5(a).
   - Check: at t = 0, r = 0 and D_0 = 1. The filed route takes u = rot(i, j; 1/√2, 1/√2) and v = u⁻¹.

   Status: T1. (i) is statable at the pins; a Suggested.lean statement (C8).
9. **G5 — the transvection move for every small parameter** (new clause 2.9(e); general form of 2.9(d)).
   Let X be an onset point, i a marker, j ∈ Col with mc(i) ≠ j, and t ∈ ℝˢ with |t| ≤ 1/√m. Then some
   move s realizes tv(mc(i), j; t) and has ℓ(X, sX)² ≼ 1/m.
   - Route, when j = bc(j′): the filed route with E_ij′(t), since |t| ≤ 1 keeps ‖E_ij′(t)‖ₕ moderate.
   - Route, when j = mc(j′) and t ≥ 0: the filed route, with 1.5(b) or G4(ii) at t (r ≤ 2t ≤ 2/√m).
   - For t < 0: take s for −t. Then s⁻¹ realizes tv(mc(i), j; −t)⁻¹ = tv(mc(i), j; t), by 2.2(d) and
     FrobeniusShearsOnGrids 1.3(c3). And ℓ(X, s⁻¹X) = ℓ(sX, X), since automorphisms keep d
     (RestrictionToSynchronizedIntervals §1.2(b)).

   Status: T1. README only.

## Suppliers

**Merge order.**
- ORDER.txt places HyperfiniteLengthCategoriesPartII (entry 528), HyperfiniteLengthCategories (530),
  HyperfiniteLengthCategoriesPartVI (534), RestrictionToSynchronizedIntervals (644) and
  RestrictionToSynchronizedIntervalsPartII (656). CATZeroSpaces is on main.
- SimultaneousTranslatedFlags, SimultaneousTranslatedFlagsPartII, FrobeniusShearsOnGrids and
  SmoothedRampStatesPartIII have triage briefs on board main and blocked designs (#47923, #47953, #48003,
  #48055), but no ORDER line yet.
- Place this roadmap after all of them and before every consumer below.
- No supplier cites this part except as a consumer: the STF I, STF II, FSG I and SRS III briefs list it
  so, and their filed texts do not cite it. So there is no cycle.

| Supplier | Where it is | Filed citation → id at the supplier |
| --- | --- | --- |
| HyperfiniteLengthCategories | accepted board design, no PR | §5(a)–(e) → 2.5(a)–(e); §6(a)–(c) → 3.6(a)–(c); §7(c), (d) → 3.7(c), (d); §8(b) → 3.8(b); §9(d) → 4.9(d); §10(b) → 4.10(b); §11 → 4.11; add 2.4 (C2) |
| HyperfiniteLengthCategoriesPartII | accepted board design, no PR | §1(a), (b) → 1.1(a), (b); §2(a), (d), (e) → 1.2(a), (d), (e); §6(a) → 2.6(a); §7(b), (c) → 2.7(b), (c); §14(b), (c), (f) → 5.14(b), (c), (f) |
| HyperfiniteLengthCategoriesPartVI | accepted board design, no PR | §§1, 2 → 1.1, 1.2; §5(a), (d) → 2.5(a), (d); §6(a)–(d) → 2.6(a)–(d); §7(a), (c) → 2.7(a), (c); §13(b), (c) → 4.13(b), (c) (comparison); 0.17–0.20 for G1 |
| CATZeroSpaces, the section HLC VI's package adds | planned (HLC VI design gap; C2) | "the addition to CATZeroSpaces §1.3", item (i) → that section, clause (i) |
| RestrictionToSynchronizedIntervals | open PR #9486 | §2(b), (c) → §1.2(b), (c) (embeddings keep d, tr, seg and c(0); the group Aut(V)) |
| RestrictionToSynchronizedIntervalsPartII | board package, no PR | §1(b) → 1.1(b); §2 → 1.2 (U = Q_0, m, gS, topS); §3, §3(a) → 1.3, 1.3(a) (the rack, Marker, Bit, Col, mc, bc); §7(c) → 2.7(c) |
| SimultaneousTranslatedFlags | triage brief; DESIGN #47923 blocked | §10(c) → 2.10(c); §11(b), (d) → 2.11(b), (d) |
| SimultaneousTranslatedFlagsPartII | triage brief; DESIGN #47953 blocked | §2 → 1.2 (Definitions (2), (3)); §4(a), (b) → 1.4(a), (b) |
| FrobeniusShearsOnGrids | triage brief; DESIGN #48003 blocked | §1(a), (b), (b1)–(b4), (c), (d) → 1.1(…); §2(a), (b) → 1.2(a), (b); §3(c), (c1)–(c3) → 1.3(…); §4(a), (a4), (b), (b6) → 1.4(…); §7(1)–(3) → its Relation to the manuscript (1)–(3) |
| SmoothedRampStatesPartIII | triage brief; DESIGN #48055 blocked | §2(c) → 1.2(c), compared only |
| CATZeroSpaces | main | §§1.1, 1.3, 2.1, compared only (real metrics) |

**Citation form.**
- Sign the names that have an open PR or are on main (`RestrictionToSynchronizedIntervals §1.2(b)`,
  `CATZeroSpaces §1.3`).
- Board-only suppliers take the board's bare form (`FrobeniusShearsOnGrids 1.4(a)`) on the Needs lines
  and in the Dependencies together, while they have no PR. These are HLC I, II and VI, RTSI II, STF I and
  II, FSG I and SRS III. Cite the CATZeroSpaces addition by layer and title (C2).
- Re-check `open-pull-requests.md` each round and sign a name once its PR opens.

**Additions to suppliers.** None (Scope).

**Library, cited and not restated** (each name found in the pinned sources).
- Mathlib:
  - matrices: `Matrix.transvection`, `Matrix.single`, `Matrix.orthogonalGroup`;
  - the Hamming norm and the ℓ¹ norm: `hammingNorm`, `hammingNorm_zero`, `hammingNorm_nonneg`,
    `PiLp.norm_eq_of_L1`, `PiLp.norm_single`, `PiLp.norm_apply_le`,
    `Finset.sum_sq_le_sq_sum_of_nonneg`;
  - permutations: `Function.Embedding.nonempty_of_card_le`, `Equiv.Perm.exists_extending_pair`,
    `Equiv.Perm.extendDomain`;
  - for G4: `Real.arsinh`, `Real.sinh_arsinh`, `Real.self_le_sinh_iff`.
- Tau Ceti:
  - extension by the identity: `Function.Embedding.extendGL`, `Function.Embedding.extendGL_apply_eq_iff`,
    `Function.Embedding.extendGL_transvectionUnit`, `Function.Embedding.det_extendGL`;
  - the plane: `Matrix.SpecialOrthogonalGroup.planeRotation`,
    `Matrix.SpecialOrthogonalGroup.coe_planeRotation`, `Matrix.SpecialOrthogonalGroup.planeRotation_neg`;
    `TauCeti.Matrix.SpecialOrthogonalGroup.coordinateRotation` for comparison (C3);
  - transvections: `TauCeti.transvectionUnit`, `TauCeti.coe_transvectionUnit_eq_one_add_single`,
    `TauCeti.transvectionUnit_inv`, `TauCeti.transvectionUnit_mulVec`;
  - the Hamming norm: `TauCeti.hammingNorm_neg`, `TauCeti.hammingNorm_add_le`, `TauCeti.hammingNorm_sub_le`,
    `TauCeti.hammingNorm_single_le_one`, `Equiv.hammingNorm_comp`;
  - KAK and singular values (Known side of 1.5):
    `Matrix.GeneralLinearGroup.existsUnique_pos_antitone_and_eq_unitary_mul_diagonal_mul_unitary`,
    `Matrix.SpecialLinearGroup.existsUnique_pos_antitone_and_eq_specialUnitary_mul_diagonal_mul_specialUnitary`,
    `Matrix.exists_unitary_conjTranspose_mul_eq_singularValueDiagonal`,
    `Matrix.singularValues_eq_of_conjTranspose_mul_eq_rectDiagonal`.
- Not at the pins, not to be cited: the Givens rotation of Tau Ceti and its five lemmas (C3).

## Consumers

- **PresentationsOfRampStatesPartIII** (#47658) cites Part I by filed id: §§1, 3, 3(a), (b), (f), 5,
  6(a)–(c), 7(a), (b), 8(a), (b1), (b2), (c), (d), 9(a), (c), and §10. Its design should translate the
  ids by C1. It writes len(X, Y) for ℓ(X, Y), and it constructs a reference point (its §10(a)).
- **PresentationsOfRampStatesPartII** (#47506) belongs to the roadmap and cites no clause of this part.
- **SmoothedRampStatesPartVI** (#47626) should cite 1.1(g) (G1) for its §2(a) and the tail bound of its
  §2(d), instead of stating them again (No merge).
- Further up, the programme ends in ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, which are
  named only.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*,
  OpenAI Math Release preprint, December 19, 2026 edition. From the authors' repository openai/math at
  commit 25d68c0 (Apache-2.0; licence class author-page, certified; recorded in `sources.toml`). Cited
  for the Relation to the manuscript only (C6, C7).
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits, at the
  same commit (author-page, certified). The ten restated files are Marker/{SyncMetric, Plane, Score,
  Variation, Amplify, Shear, Orbit, Cross, Passage, Slide}, and the support files the filing names were
  read with them. None contains sorry, an axiom, admit or native_decide. The filed locators point at the
  named declarations (report). Cited by path and declaration name.
- No other book or paper is cited, and no text is missing: no `needs-references.toml` request.

## Risks

- *Sequencing.* Eight suppliers are board-only. Four of them (SimultaneousTranslatedFlags, its Part II,
  FrobeniusShearsOnGrids and SmoothedRampStatesPartIII) are blocked designs without an ORDER line. The
  CATZeroSpaces section that 1.1(d) uses lands only with HyperfiniteLengthCategoriesPartVI's package, at
  an id that two open CATZeroSpaces PRs may shift. The design's Needs lines take the bare form and stay
  unresolved for the section check until those reach pull requests. If a supplier design renumbers a
  cited section, translate again. This is a matter of scheduling, not of mathematics.
- *Shared clauses.* If SmoothedRampStatesPartVI is triaged as owning its four-point forms, two owners
  arise. Its brief should cite 1.1(g), as Consumers says, or this roadmap should cite it instead, but
  not both.
- *Distance from the pinned library.* The internal universe and arenas are far above the pins. Only
  G3(i) and G4(i) can be stated in `Suggested.lean` (C8); the headlines stay in the README.
- *Library drift.* The Givens declarations the filing names may arrive in a later Tau Ceti. Until the pin
  carries them, the comparison of 2.2(c) uses the declarations of C3.
- *Notation.* The filing's letters collide often (C4), and three meanings of m meet in one route (1.1(f)
  uses the weight, 2.9 the size, 1.2 the homomorphism). A design that keeps them unrenamed will be
  ambiguous.
- *Sources.* None: both works are read legally and recorded.
