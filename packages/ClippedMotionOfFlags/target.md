Verdict: design
Name: ClippedMotionOfFlags
Base: none
Owner: none

# Clipped motion of flags, Part I: averaging over packed families of points, striped flags, the rail, the midpoint grid, the lane and the vote, sums over registers, products of flags and flags at finite interleaving

## Scope

This target is Part I of the roadmap ClippedMotionOfFlags, filed as board issue #47030. The filed text
(`packages/ClippedMotionOfFlags/filed.md`) is the specification, and the design reads all of it.
This brief gives the verdict. It binds the design to the conventions C1–C10 below. The report (`reports/TARGET-ClippedMotionOfFlags.md`) records the searches, the locator
checks and the hand checks of the filed routes. The filed routes check out, and no filed statement is
false as written.

| Part | Roadmap | Subject (from its issue title) | State on the board (2026-12-27) |
| --- | --- | --- | --- |
| I | ClippedMotionOfFlags | this target | #47030 |
| II | ClippedMotionOfFlagsPartII | the statement of the motion theorem with its data and hypotheses; interleaving, marked pairs, costs, averages over the lane | target #47379, available, no triage file |
| III | ClippedMotionOfFlagsPartIII | the update by a flag, runs, and the reduction of the motion theorem to the existence of runs | target #47492, available, no triage file |
| IV | ClippedMotionOfFlagsPartIV | the tangent lattice of an object of weight one at a base point, pushes and flows, the plane of the ideal family | target #47705, available, no triage file |
| later | not filed | the run itself, through the approximation theorem for clipped paths of QuadraticDistanceLattices §§9–10 | named in every filed Scope |

**Why `design`.** This target opens the roadmap. It continues no existing roadmap in that roadmap's
direction. Parts II–IV were filed after it under the same name, and each says it works "on the
notions of Part I": they are its later parts and its consumers, not targets to merge with. Each
statement here applies a supplier's theory to new objects: points of a view averaged over tables,
flags striped by a paint, the binary product of flags with its left and right flags, closeness of
flags. None of these objects is owned elsewhere (report, "Searches").

**No merge, not a duplicate.** I compared the target by mathematical object with every open target
and design on the board, with main, with the 557 open roadmap pull requests and with the pinned
Mathlib and Tau Ceti. The nearest objects belong to other roadmaps and are cited, never restated:
- **Averaging over tables.** IndexBoundsOnSubquotientsPartII 3.10(a) (filed §10(a)) is the table
  theorem: a legal F on tables, invariant under permutations and under exchanges up to =ₐ_z, equals
  the uniform residue average of its values at the constant tables. 3.11(c) is its form for
  dimensions of subobjects. 1.2(b) here applies 3.10(a) to F∘X for a packed family X of points of a
  view. Packed families, wrapped points, parcels and coherent pairs are new.
- **Products and splitting of flags.** HyperfiniteLengthCategoriesPartVI 4.11 has the additivity of
  over, tr, moment and pair on hyperproducts pi(x) over a G-small index. 4.14–4.15 have the induced
  flags on sectors and gradings along a chain, with Σ_i tr see_i X = tr X, over(issue X, issue Y) ≤
  over(X, Y) and Σ_i norm(see_i X)² = norm(X)². For the slicing ⊤ ⊇ ker snd ⊇ ⊥ of length 2, those
  clauses are the general form of 5.11(d)(1), (2) and (4), with (4) following from the d² clause.
  5.11 is still owned here: the binary product V × W (HyperfiniteLengthCategoriesPartIII 3.10(b)) is
  not the hyperproduct, and left(Z) and right(Z) are flags on V and on W themselves, not on
  subquotients of V × W. The design states the relation (C9).
- **Clamps and interleaving.** InterpolationByReferenceFlagsPartIII 3.5 owns the clamp of a flag
  about another and nd ≤ res r for r-interleaved flags. InterpolationByReferenceFlags 2.6 owns
  k-interleaving. CalibrationOfShiftedHeightPartII filed §6 owns the clamp of points and
  d² ≤ c·d₁ under mutual shifts. 3.9 and 5.13 use these and add the vote and "close".
- **Midpoints.** Tau Ceti `TauCeti.NumericalAnalysis.midpointRule` and QuadratureRulesAndPeanoKernels
  2.2 (the composite midpoint rule with its error) are comparisons for 3.7, as filed. Neither has
  blocks, the centred grid or coarsening. SmoothedRampStatesPartV (#47528) is unrelated: its iterated
  midpoints are midpoints of points of an arena along binary trees. So is PresentationsOfRampStates
  (#47431): its midpoint and quadrilateral inequalities concern two points and an automorphism.

**What this part owns.** Five layers, in the filed order and under the filed numbers (C1). Each layer
is named by its mathematics, and every citation points to an earlier section:
- *Layer 1, averaging over packed families of points (1.1–1.3).* Stacking at z, wrapped points and
  packed families with their closure laws (1.1). The averaging theorem with its lemma and corollaries
  (1.2). Parcels and coherent pairs, their closure laws and averaging over a parcel
  (1.3).
- *Layer 2, striped flags (2.4–2.5).* Paints, tones, printability, patches, striped flags and
  stripe(b, f) (2.4). The parcel of a stripe (2.5).
- *Layer 3, the rail, the midpoint grid, the lane and the vote (3.6–3.9).* Orderings of the twin
  index and rails (3.6). The midpoint grid (3.7). The lane L = [W_ℕ] × Boolˢ with U, col and the
  bounds of ramp_q (3.8). The vote (3.9).
- *Layer 4, sums over registers (4.10).*
- *Layer 5, products of flags and finite interleaving (5.11–5.13).* The binary product of flags with
  left and right (5.11). Degrees on a product of bundles (5.12). Closeness and the bounds at finite
  interleaving (5.13).
- *Relation to the manuscript* (filed §14), a comparison without an id or a status.

Dependencies inside the part: 1.2 uses 1.1; 1.3 uses 1.1–1.2; 2.5 uses 1.1, 1.3 and 2.4; 3.8 uses
3.7; 3.9 uses 2.4 and 3.8; 5.12 uses 5.11. 2.4, 3.6, 3.7, 4.10, 5.11 and 5.13 use no earlier section of
this part. Layers 4 and 5 use nothing of Layers 1–3. No section cites a later one.

**Not in this part.** The data of a motion, its cost and the statement of the motion theorem (Part II).
The update by a flag, runs and the reduction to runs (Part III). The tangent lattice (Part IV). The
clipped path and the run (a later part, through QuadraticDistanceLattices §§9–10). Rails (3.6) have no
filed consumer yet: the clipping path of the later part, which sorts the two registers, is where they
serve. Keep them as filed.

### Corrections and conventions (binding on the design)

- **C1, ids.** Consumers cite this part by filed §k(x) (Consumers). Item L.k is filed §k, with
  clause letters, the numbered definitions (i)–(vi) and the sub-items (1)–(4) kept. So §11(d)(4) is
  5.11(d)(4), §13(a)(2) is 5.13(a)(2) and §2(c) is 1.2(c).

  | Filed | Id | Subject |
  | --- | --- | --- |
  | §§1–3 | 1.1–1.3 | stacking, wrapped points, packed families; the averaging theorem; parcels and coherent pairs |
  | §§4–5 | 2.4–2.5 | paints and striped flags; the parcel of a stripe |
  | §§6–9 | 3.6–3.9 | orderings and rails; the midpoint grid; the lane; the vote |
  | §10 | 4.10 | sums over the registers |
  | §§11–13 | 5.11–5.13 | products of flags; degrees on a product of bundles; flags at finite interleaving |
  | §14 | — | the closing section "Relation to the manuscript" |

  The cited bound "(B)" of filed §13 stays a cited clause of 5.13, labelled (B). The Conventions carry
  this table.
- **C2, supplier ids.** The filing cites each supplier family in its short numbering (HLC I §5, IBS
  II §10, ...). In the family's designs and briefs, filed §k of a part is section L.k of that part,
  with the clause letters kept. Write `Supplier L.k(x)`:

  | Filed | Cite as | Where the ids stand (2026-12-27) |
  | --- | --- | --- |
  | HLC I §§4(c), 5, 6(c), 7(d), 8(b), 9–11 | HyperfiniteLengthCategories 2.4(c), 2.5, 3.6(c), 3.7(d), 3.8(b), 4.9–4.11 | accepted design on the board |
  | HLC II §§1, 2(c)–(e), 6, 7, 10(b), (c), 11, 11(e), 12, 12(a), 14(b), (c) | HyperfiniteLengthCategoriesPartII 1.1, 1.2(c)–(e), 2.6, 2.7, 4.10(b), (c), 4.11, 4.11(e), 4.12, 4.12(a), 5.14(b), (c) | accepted design |
  | HLC III §§4, 9, 10(b), 12(a)–(c), 13(c) | HyperfiniteLengthCategoriesPartIII 2.4, 3.9, 3.10(b), 3.12(a)–(c), 3.13(c) | accepted design |
  | HLC IV §§1, 1(a), 2, 3(a), (d), 4(a), (d), (f), 5(c), (f), 6, 7(c), 10(c), 11(a), 12(a) | HyperfiniteLengthCategoriesPartIV 1.1, 1.1(a), 1.2, 1.3(a), (d), 1.4(a), (d), (f), 2.5(c), (f), 2.6, 2.7(c), 3.10(c), 3.11(a), 4.12(a) | accepted design |
  | HLC VI §§1, 2, 2(b), 5(a), (c), (e), 7(c), 9, 10, 10(a), (c), 11, 14(a), (b) | HyperfiniteLengthCategoriesPartVI 1.1, 1.2, 1.2(b), 2.5(a), (c), (e), 2.7(c), 3.9, 3.10, 3.10(a), (c), 4.11, 4.14(a), (b) | accepted design |
  | IBS I §§3, 10, 10(a), (c), (d), 11, 14(a) | IndexBoundsOnSubquotients 1.3, 3.10, 3.10(a), (c), (d), 3.11, 3.14(a) | its triage brief, C1 |
  | IBS II §§2(c), 3(b), 5(a), 6, 6(a), 7(b), 8(a)–(c), 10(a), 11(a), (b), 12(a), (b) | IndexBoundsOnSubquotientsPartII 1.2(c), 1.3(b), 2.5(a), 2.6, 2.6(a), 2.7(b), 2.8(a)–(c), 3.10(a), 3.11(a), (b), 3.12(a), (b) | its triage brief, C1 |
  | MCL II §§1(a), 1(b)(1)–(6), 2(c), (d) | MinimalCostLiftsPartII 1.1(a), 1.1(b)(1)–(6), 1.2(c), (d) | its triage brief, C1 |
  | RSI I §§2(b), (c), 7(a), (b) | RestrictionToSynchronizedIntervals 1.2(b), (c), 3.7(a), (b) | open pull request #9486 (draft, head 0bd4f27) |
  | IWC I §§3, 3(4), 4(c), 4(14), 6(b), (c), 13, 13(e), 14(b) | InternalWeakCurves 1.3, 1.3(4), 1.4(c), 1.4(14), 2.6(b), (c), 3.13, 3.13(e), 3.14(b) | its triage brief, C1 |
  | RFL I §§1(b)(1), 2, 4(a), (b), 6(1)–(4), (7) | InterpolationByReferenceFlags 1.1(b)(1), 1.2, 1.4(a), (b), 2.6(1)–(4), (7) | its triage brief, C1 |
  | RFL III §§5, 5(b)(4) | InterpolationByReferenceFlagsPartIII 3.5, 3.5(b)(4) | its triage brief, C1 |
  | CSH I §§7, 10, 10(a), 11, 11(b) | CalibrationOfShiftedHeight 3.7, 3.10, 3.10(a), 3.11, 3.11(b) | its triage brief, C1 |
  | CSH II §6(b) | CalibrationOfShiftedHeightPartII, its section on the truncated hinge and the clamp, clause (b) | target #47029, claimed, no triage file: the id is set by its triage (Risks R2) |
  | GraphConnectivityAndFlows §4.1 | GraphConnectivityAndFlows §4.1 (`TauCeti.IsSubmodular`) | main |
  | QuadratureRulesAndPeanoKernels §2.2 | QuadratureRulesAndPeanoKernels §2.2 | main |
  | QuadraticDistanceLattices §§9–10 | in the Summary only, as the supplier of the later part | its triage brief |

  Recheck each id against the supplier's README when the design is written. For the three briefs
  whose designs are written (none yet) and for CSH II, the ids are recommendations.

  Note on CSH I: its brief lists this part's citations as 3.7, 3.10 and 3.10(a), but filed §10 also
  uses store and α with the identities store = N·D_q and α = (1/4)/(2·store) (CSH I filed §11(b)).
  Cite 3.11 and 3.11(b) as well.
- **C3, the citation form.** On 2026-12-27 the following are board packages or board targets only,
  with no roadmap pull request: HyperfiniteLengthCategories and its Parts II, III, IV and VI;
  IndexBoundsOnSubquotients and its Part II; MinimalCostLiftsPartII; InternalWeakCurves;
  InterpolationByReferenceFlags and its Part III; CalibrationOfShiftedHeight and its Part II;
  QuadraticDistanceLattices.
  - Cite these in the board's bare form (`Name 2.6; Name 2.7`) on every Needs line and in every
    Dependencies paragraph.
  - Sign only RestrictionToSynchronizedIntervals (#9486) and the roadmaps on main
    (GraphConnectivityAndFlows, QuadratureRulesAndPeanoKernels).
  - Prose citations may keep `§`.
  - Never write a board-only name followed by ", Part …" or another locator word.
  - Recheck each round, since supplier pull requests open.
- **C4, one symbol, one meaning.** The filing reuses letters and words, both inside this part and
  against its suppliers. Resolve each clash once in the Conventions:
  - *strip.* The rail's Cartesian factor (3.6(iii), the library's `strip`) and CSH I's strip q (3.8,
    3.9, 4.10) meet in Layer 3. Call the factor of a rail its *track* in the README, and keep the
    library name in the locators. AnalyticRankFromPrimeSums also has rails, of a different kind;
    say once that they are unrelated.
  - *d.* A table d : S →ᵢ I (Layer 1), a recipe d (3.8–4.10), the distance d(p, q) and the degree
    d_a(U; k) (5.12). Write the recipe as 𝔡, or say in each layer which d is meant.
  - *h.* In 3.9, h = 2C·δ_q (the library's halfWidth). In 5.12, h is the level of the roof
    ⊥ < r < h < G. Write the half-width as h_q.
  - *b.* The representation datum b = (ρ, ρ^×) and CSH I's bank b of a strip, both present in 3.9.
    Write the strip's as b_q.
  - *C.* The length category and the strip parameter C > 0, as filed. Say it once.
  - *c and u.* c is a labelling, c(a) a constant point and c(i) a midpoint of 3.7. u is an
    automorphism, u(i) the centred midpoint of 3.7, and HLC VI's volume unit. In 3.7 and 3.8, write
    the midpoints as c_i and u_i.
  - *Route.* The library's name for both the coherent pair (1.3, Pas/Pack/Route) and the ordering
    (3.6, Torque/Prism/Rail). Keep "coherent pair" and "ordering" in the README, as filed.
  - *lane.* The lane L of 3.8 versus the lanes of a station (RestrictionSpacesOfStationsPartII, used
    by CSH II).
  - *paint.* An internal map S →ᵢ ℝˢ here, versus the label paint_q of CSH I 3.10.
  - *spin.* 3.9 versus the spin of IndexBoundsOnSubquotientsPartIII's slot maps.
  - *parcel.* 1.3 versus the parcels of the PressureLawsAndTaggedPackets family.
  - *packed.* 1.1 versus the packing of HyperfiniteLengthCategories 4.12 and the packing hypothesis
    Pack of Part II.
  - *register.* 4.10 versus GlobalAndLocalRegisters.
  - *vote.* 3.9 versus the ballots of ArithmeticTensorProductFormulaPartIV.
- **C5, borrowed vocabulary.**
  - A *view* of C at g is an object of the arena of views (HyperfiniteLengthCategoriesPartVI 3.9),
    that is a chart (HyperfiniteLengthCategoriesPartIV 4.12(b)). Its points and leaks are those of
    MinimalCostLiftsPartII 1.1–1.2.
  - The *unit view* and unit points are HyperfiniteLengthCategoriesPartVI 3.10.
  - "C compact" in 5.12 is RestrictionToSynchronizedIntervals 3.7(a). That roadmap writes "C has full
    stock", the library's one-field class, so write it that way.
  - An automorphism of the arena object V is an isomorphism V ≅ V of RestrictionToSynchronizedIntervals
    1.2(c). act(a) is MinimalCostLiftsPartII 1.2(d).
- **C6, statuses.**
  - The filed statuses stand: "definitions; T1" for 1.1, 1.3, 2.4, 3.6, 3.8, 3.9, 4.10 and 5.11;
    "definition; T1" for 5.13; T1 for 1.2, 2.5, 3.7 and 5.12.
  - 5.12(b)–(e) rest on InterpolationByReferenceFlags 1.4(b) and InternalWeakCurves 2.6(c), and 5.13(b)
    on InterpolationByReferenceFlags 2.6(7). Their own briefs give these clauses status T2. Say "T1
    relative to sections that are T2 where they stand", as HyperfiniteLengthCategoriesPartVI 3.9 does.
  - The triage checked by hand (report): 1.1(b), (c); 1.2(a)–(c); 2.4(c) and its Check; 2.5(b); 3.7(a)–(d)
    with their Checks; 3.8(c); 3.9(a); 4.10(a)–(c) with the N = 1 and N = 2 cases; 5.11(a), (b) (the
    sum identity), (d)(2)–(4); 5.12(d); 5.13(a)(3), (4).
  - The design checks the rest line by line.
- **C7, locators.**
  - The filed `file:line` Source lines must not appear in the roadmap. Cite OAI26lib by folder, file
    and declaration name in plain type, with RC = lean/OAI/NumberTheory/RankCircuits and
    ER = lean/OAI/NumberTheory/EllipticRank. The declarations at the filed lines are:
    - RC/Pas/Pack/Parcel: Stacks, Wrapped, Packed, Wrapped.repeat, const, act, add, shift, inf, sup,
      hp_nonempty, PackLog.focus, Wrapped.focus;
    - RC/Torque/Prism/Parcel: Packed.smul, const, toStacks, smul, shift, seg, pair;
    - RC/Pas/Pack/Sort: rotate, splice, valuation, tr, norm_sq, owe, d₁, d_sq, tail_sq;
    - RC/Pas/Pack/Route: Parcel, Route, inv, mul, Wrapped.parcel, reg, act, add, sup, inf, tr,
      norm_sq, owe, tail_sq, d₁, d_sq;
    - RC/Torque/Prism/Stripe: Paint, tones, Printable, patch, Striped, printGrain, ink, printFlag,
      stripe, the legality lemmas, Striped.eq, patch_top, patch_bot, patch_le, print_striped,
      stripe_const, Covers.stripe, mono, within, box, on, image, striped_focus;
    - RC/Torque/Prism/ParcelStripe: tones_mono, Printable.mono, Printable.comp, stripe,
      parcel_stripe, focus, parcel_mix;
    - RC/Torque/Prism/Rail: Route, natural, pos, offsets, twinZ, Rail, bit, page, node, index, Fits,
      Affine, Ordered, pos_apply, pos_natural, twinZ_false, twinZ_true, get_eq, affine_node,
      affine_free, fromPair;
    - RC/Torque/Prism/Teeth: Teeth, toll, tooth, center, jitter, pos, center_flip, jitter_abs,
      jitter_mono, jitter_rev, jitter_sum, moments, Teeth.jitter_sq, coarsen, coarsen_fst, flatten,
      Teeth.jitter_coarsen;
    - RC/Torque/Game/Jitter: lane, comb, eSig, jitterU, color, teethP, eSig_sign, u_abs, color_eq,
      color_sign, u_mean_zero, u_color_zero, u_mean_sq, δ, rampAmt, δ_pos, rampAmt_nn, rampAmt_le,
      tones_le;
    - RC/Torque/Game/Vote: halfWidth, half_pos, ask, murmur, lip, ask_eq, spinVote, vote,
      legal_spinVote, legal_vote, lip_bounds, lip_finite, ask_le, murmur_le, lip_printable;
    - RC/Assembly/Register: Run, Reg, tag, load, peak, wind, pulse, radius, alpha, rush, tag_range,
      load_range, peak_sq, sum_tag, wind_eq, wind_bounds, load_sum, peak_sum, pulse_range, radius_pos,
      alpha_none, alpha_some;
    - RC/Assembly/Duo: prod, leftMap, rightMap, left, right, legal_prod, cut_prod, prod_mono,
      shift_prod, add_prod, tr_prod, over_prod, d₁_prod, moment_prod, pair_prod, tr_left_right,
      over_left_right, d₁_left_right, moment_nest, pair_self_left_right, moment_left_right,
      pair_left_right;
    - RC/Assembly/DuoGrade: prod, left, right, dy_prod, dg_prod, d_left_right, dg_left_right;
    - RC/Assembly/NearFlag: Close, close, fits, unit, nd₁, nd_sq, refl, symm, trans, seg, nd,
      tiny_nd;
    - RC/Assembly/Grab: d_sq_le_d₁ (the bound (B), CSH II's);
    - RC/Assembly/Paint: δ (for the comparison in 3.8);
    - ER/Down/Lane: the Testable instance on [W_ℕ].
  - The manuscript OAI26BSD (the filing's M1) is cited by printed number and page, never by line.
    Printed pages equal page positions:
    - Theorem 6.8 (Local motion), pp. 356–358, with parts (1)–(3) on p. 357;
    - Lemma 6.12, p. 360;
    - §6.2.2.2, pp. 363–364;
    - §6.4.2, pp. 399–405, with Definition 6.52 on p. 400.

    For the filed comparison lines:
    - grid midpoints u_i, phases and δ: p. 356;
    - the uniform u on [−1, 1], aggregate distances and the threshold shift by 8C₀δ: p. 357;
    - the averaging statement and its application: pp. 363–364;
    - the clipping identity: p. 399;
    - sector shifts, direct sums and the dyadic partition: p. 400;
    - the two chunks with one affine rule and the order of the pieces: pp. 400–401;
    - the path by sorting the two registers: pp. 402–403.
- **C8, `Suggested.lean`.**
  - The headline statements (1.2(b), 1.3(d), 2.5(b), 5.11(d), 5.12(c)–(e), 5.13(a)) live in
    the hyperreal universe of the HyperfiniteLengthCategories family: scales, R_g, legality, length
    categories, views, flags and representation data. Neither pinned library has any of these, so
    they are not statable at the pins. The module docstring says so and names them.
  - `Suggested.lean` states, each with `sorry` and against Mathlib alone:
    1. 3.7 at m, r ∈ ℕ with r ∣ m and 0 < m: Σ_{i<m} u_i = 0, Σ_{i<m} u_i² = m(1 − 1/r²)/3 in ℝ,
       |u_i| ≤ 1 and u_(m−1−i) = −u_i for i < m. Also the coarsening clause (d).
    2. 4.10(a)–(b) at N ≥ 1, through tag, load, peak and wind: Σ_j load(j)²/tag(j) = wind and
       Σ_j peak(j)²/tag(j) ≤ wind·(1 + 30/N).
  - The simple definitions are block, c_i, u_i (with Lean's ⌊i/0⌋ = 0 and x/0 = 0, as filed), tag,
    load, peak and wind. No `set_option`. The collection's Sort.lean sets one; do not copy it. Import
    only the Mathlib modules used.
- **C9, the relation to HyperfiniteLengthCategoriesPartVI 4.11 and 4.14–4.15.** 5.11(c) and
  5.11(d)(1), (2), (4) keep the filed routes: the zip, and the cut map z ↦ inl⁻¹(z) × snd(z) of
  dimension factor 1 through InterpolationByReferenceFlags 1.4(a). Below the section, a comparison
  says the following:
  - 5.11(c) is the two-factor analogue of 4.11(a).
  - Under the identifications ker snd ≅ V by inl and (V × W)/ker snd ≅ W by snd, left(Z) and right(Z)
    are the induced flags see_s(Z), see_s′(Z) of 4.14(b) on the sectors s = (⊥, ker snd) and
    s′ = (ker snd, ⊤), as filed.
  - 5.11(d)(1), (2) and (4) are then 4.15(a)–(b) for the slicing ⊤ ⊇ ker snd ⊇ ⊥ of length 2.
  Do not plan the general splitting along a subobject again: it is 4.14–4.15.
- **C10, Checks the design adds** (each worked in the report):
  - 3.7 at m = r = 3: u = −2/3, 0, 2/3 and Σu² = 8/9 = 3·(1 − 1/9)/3. At m = 4, r = 2 (q = 2): u =
    −1/2, −1/2, 1/2, 1/2 and Σu² = 1 = 4·(3/4)/3. Coarsening from (2, 2) to (4, 2) reproduces the same
    four values.
  - 4.10 at N = 2: tag = 1, 2; load = 1/2, 1; wind = 3/4.
    - Σ load²/tag = 1/4 + 1/2 = 3/4 and Σ load/tag = 1;
    - (2 − 2/N)·wind = 3/4 ≤ 1;
    - Σ peak²/tag = 4 + 25/8 = 57/8 ≤ wind·16 = 12;
    - peak² ≤ load² + 15·tag/N² holds with equality at j = 0 (4 = 1/4 + 15/4), as (t + 3)² = t² + 15t
      at t = 1.
  - 5.11(d)(2) can be strict. Take V = W a line (characteristic ≠ 2), Z with cut the diagonal Δ on
    (0, 1], and Z′ with cut the antidiagonal on (0, 1]. Then:
    - over(Z, Z′) = 1;
    - left(Z) = left(Z′) = 0 and right(Z) = right(Z′) = const_1, so the right-hand side is 0;
    - likewise 5.11(d)(4) reads 0 ≤ 1.
    The left and right flags do not separate two lines that are both transverse to V × 0.

## Final targets

**Filed targets** (C1 ids; statuses C6; class arguments as filed: index data on S (HyperfiniteLengthCategories
3.7(d)), S nonempty, S testable (HyperfiniteLengthCategories 3.8(b)); in 5.12, C with full stock and the
weak curve sound or graded). Each restates the declarations C7 lists for its file.

| Id | Content | Status |
| --- | --- | --- |
| 1.1 | (i) b stacks at z: log-cardinality of S bounded at z and b represents finite height ht(P) ≼ 1; (ii) wrapped points; (iii) packed families X : (S →ᵢ I) → Pt(V). (a) constant families; (b) moves by a legal semiconjugating f; (c) +, ⊓, ⊔, shift and a• (no sign on a); (d) factors: A nonempty, the log bound passes to A, wrapped for b gives wrapped for b_x | definitions; T1 |
| 1.2 | (a) the lemma: d₁(act(r_σ)X(d), X(d∘σ)) ≺_z 1 and the exchange bounds for ⊓ and ⊔; (b) the averaging theorem; (c) tr, norm², owe, d₁, d², tail² | T1 |
| 1.3 | parcels (p, s), coherent pairs (u, v); (a) inverses and products of coherent pairs; (b) constants, stacking and legality; (c) closure under act, +, ⊔, ⊓, a•, shift and seg; (d) averaging over a parcel for tr, norm², owe, tail², d₁, d², π | definitions; T1 |
| 2.4 | paints, tones, printable at G, patch(f, t), striped by f, u_f, stripe(b, f); (a) uniqueness; (b) patches at ⊤, ⊥ and their order; (c) existence; (d)(1)–(4) order, within/box, grains, transport by ρ(P); (e) factors; Check S empty | definitions; T1 |
| 2.5 | (a) tones monotone under inclusion of values; (b) the packed family d ↦ pt(stripe(b, h∘d)); (c) the parcel of a stripe; (d) on a factor | T1 |
| 3.6 | orderings (first, rev) and pos_r; twin nodes n_g; rails with gap, bit, page, node, index, pos; reach k; affine and ordered maps; (a)–(d) | definitions; T1 |
| 3.7 | blocks, c_i, u_i for r ∣ m; (a) blocks; (b) midpoints; (c) the centred grid: |u_i| ≤ 1, reflection, Σu = 0, Σu² = m(1 − 1/r²)/3; (d) coarsening; Checks; Classification against QuadratureRulesAndPeanoKernels §2.2 | T1 |
| 3.8 | the lane L, U, e(b), col; (a) L nonempty, [W_ℕ] testable, κ ∣ W_ℕ; (b) bounds; (c) E(U) = 0, E(U·col) = 0, E(U²) = (1 − 1/κ²)/3; (d) bounds of ramp_q; (e) tones(f) ≤ 2κ | definitions; T1 |
| 3.9 | ask_ε, murmur_ε, lip; A, B, spin = seg(A, B, 1/2), vote = spin + scale(P, ramp_q(j)); (a) bounds; (b) lip∘f printable when QS_400000 < G | definitions; T1 |
| 4.10 | rounds, registers, tag, load, peak, wind, pulse, radius, alpha, rush; (a)–(c); Check N = 1 | definitions; T1 |
| 5.11 | X × Y, left(Z), right(Z); (a) subobjects; (b) flags; (c) additivity of tr, over, d₁, moment, pair; (d)(1)–(4); Check W = 0 | definitions; T1 |
| 5.12 | (a) fitting; (b) reduction of a product; (c)–(e) degrees on a product | T1 (relative, C6) |
| 5.13 | close; (B) cited; (a)(1)–(4); (b) closeness is an equivalence, keeps fitting and segments, bounds nd; Check X = Y | definition; T1 |

**Headlines, stated precisely** (V a view of C at g, z ∈ R_g, S internal of level 0 with index data,
b a representation datum of the integer matrices on S in the carrier of V, I internal):

- **1.2(b), averaging over a packed family.** Let S be nonempty and testable and X packed for b at z.
  Let F : Pt(V) → R_g be legal, with these properties:
  - (i) F is invariant under every automorphism of the arena object V;
  - (ii) F(p) + F(q) = F(p ⊓ q) + F(p ⊔ q);
  - (iii) |F(p) − F(q)| ≤ (1 + |r| + |s|)·d₁(p, q) whenever r is a box of p and s a box of q.

  Then F(X(d)) =ₐ_z E^R_unif(S)(i ↦ F(X(const d(i)))) for every table d : S →ᵢ I. OAI26lib
  RC/Pas/Pack/Sort, valuation.
- **1.3(d), averaging over a parcel.** For S nonempty and testable, a parcel (p, s), a parcel (q, t)
  for the two-point statistics and a ≼_z 1 for owe and tail: tr p, norm(p)², owe(p, q, a),
  tail(p, q, a)², d₁(p, q), d(p, q)² and π(p, q) are each =ₐ_z the uniform residue average over i of
  the same statistic of s(i) (and t(i)). OAI26lib RC/Pas/Pack/Route and RC/Torque/Prism/Parcel.
- **2.5(b), the stripes of a printable paint form a packed family.** Suppose:
  - S is nonempty, T has index data, and b stacks at z;
  - h is a printable paint on T;
  - r ∈ ℝˢ is G-moderate, with |h(i)| ≤ r for all i and res r ≼_z 1.

  Then d ↦ pt(stripe(b, h∘d)), for d : S →ᵢ T, is packed for b at z in the unit view U of V.
  OAI26lib RC/Torque/Prism/ParcelStripe, parcel_stripe.
- **5.11(d), splitting a flag on V × W.** For flags Z, Z′ on V × W, with L = left and R = right:
  - (1) tr LZ + tr RZ = tr Z;
  - (2) over(LZ, LZ′) + over(RZ, RZ′) ≤ over(Z, Z′), and likewise for d₁;
  - (3) moment(Z, a) ≤ moment(LZ, inl⁻¹ a) + moment(RZ, snd a), with equality when a is comparable
    with every cut of Z;
  - (4) pair(Z, Z′) ≤ pair(LZ, LZ′) + pair(RZ, RZ′), with equality for Z′ = Z.

  OAI26lib RC/Assembly/Duo, the *_left_right lemmas.
- **5.12(c)–(e), degrees on a product of bundles.** Let C have full stock and the weak curve be graded,
  and let a, b be bundles on (V, V′) and (W, W′):
  - (c) dg_(a×b)(X × Y; k) =ₐ_h dg_a(X; k) + dg_b(Y; k) for X, Y fitting h;
  - (d) d_(a×b)(z; k) ≤ₐ_h d_a(inl⁻¹ z; k) + d_b(snd z; k) for every subobject z of V × W;
  - (e) dg_(a×b)(Z; k) ≤ₐ_h dg_a(left Z; k) + dg_b(right Z; k) for Z fitting h.

  The relations are taken in R_G at res v(h) in (c) and (e). OAI26lib RC/Assembly/DuoGrade.
- **5.13(a), flags at finite interleaving.** Let X, Y be k-interleaved:
  - (1) X and Y are close if k ≼ 1;
  - (2) X fits g if Y does and k is moderate at g;
  - (3) for G-moderate k, pt(X) ≤ shift(pt(Y), res k) and nd₁(X, Y) ≤ max(res k, 0);
  - (4) for G-moderate k, nd(X, Y)² ≤ res(k)·nd₁(X, Y).

  OAI26lib RC/Assembly/NearFlag.

**No new general target.** The filed statements are stated at the generality of their objects. Their
general forms are either filed (3.7(b), (c) for every m, r; 2.4(a), (b) even without index data) or
owned elsewhere and cited:
- the averaging of any table function: IndexBoundsOnSubquotientsPartII 3.10(a);
- hyperproducts: HyperfiniteLengthCategoriesPartVI 4.11;
- the splitting of a flag along any subobject: HyperfiniteLengthCategoriesPartVI 4.14–4.15 (C9);
- the comparison along any arrow: InternalWeakCurves 3.13(e).

I considered and rejected two candidates (report, "Generality"):
- *1.2(b) with approximate hypotheses.* Invariance only under the act(r_σ), the valuation identity
  only up to =ₐ_z, and a z-local Lipschitz constant. The route supports it, but no consumer needs it.
  The functionals it was meant to reach, π(·, Q) and owe(·, Q, t) for a fixed point Q, are not
  valuations: the lattice of points of a view is modular, not distributive, and π is only
  superadditive (axioms (S), (O) of HyperfiniteLengthCategoriesPartVI 1.1). Averages against a
  wrapped point Q are already the filed 1.2(c), applied with Y the constant family at Q.
- *Stripes along an abstract monotone family of subobjects.* Every consumer uses stripe(b, f) itself
  (ClippedMotionOfFlagsPartII's band stripes stripe(b, band(u, v))).

## Suppliers

All are earlier in the merge order or must be placed there (Risks R1). Ids per C2.

- **HyperfiniteLengthCategories** (accepted design, in ORDER): internal types, transfer, index data,
  testable types and legality (2.4(c), 2.5, 3.6(c), 3.7(d), 3.8(b), 4.9–4.11).
- **HyperfiniteLengthCategoriesPartII** (accepted design, in ORDER): ≼_z, ≺_z, ≤ₐ_z, =ₐ_z (1.1); scales,
  v(G), moderate, tiny, testable (1.2(c)–(e)); R_G, res, val (2.6); legal residue operations (2.7);
  internal expectations, unif, residue integrals and averages (4.10–4.12); Q_i, QS_i (5.14(b), (c)).
- **HyperfiniteLengthCategoriesPartIII** (accepted design, in ORDER): length categories (2.4),
  subobjects and dim (3.9), binary products (3.10(b)), maps, images, preimages and rank–nullity
  (3.12), automorphisms (3.13(c)).
- **HyperfiniteLengthCategoriesPartIV** (accepted design, in ORDER): grains (1.1), flags (1.2), cutwise
  operations and cut maps (1.3), +, shift, scale, seg and span (1.4), the mesh measure and layer lifts
  (2.5, 2.6), tr, over, d₁, leak (2.7), moments and pair (3.10), cone identities and bounds (3.11),
  fitting a scale (4.12(a)).
- **HyperfiniteLengthCategoriesPartVI** (accepted design, in ORDER): arenas and the joint calculus (1.1,
  1.2), identities, order and boxes (2.5), hinge functionals (2.7(c)), the arena of views (3.9), the unit
  view, unit points, nd, nd₁ (3.10), hyperproducts (4.11), sectors and induced flags (4.14), and for
  comparison gradings along a chain (4.15).
- **IndexBoundsOnSubquotients** (brief): the twin index (1.3), Cartesian factors with get and put,
  orthogonality, composites and pairs (3.10), inflation (3.11, 3.14(a)).
- **IndexBoundsOnSubquotientsPartII** (brief): ht(P) and ht(Inf_x P) ≤ ht(P) (1.2(c)), QN_i, W_ℕ and
  powers of two (1.3(b)), "P carries f to g" (2.5(a)), representation data and "represents ok" (2.6),
  units (2.7(b)), labellings, diag, perm, ε_c, r_σ and the induced datum b_x (2.8), sp, f∘σ, the
  log-cardinality bound and the table theorem (3.10(a)), the carrying laws (3.11(a), (b)), ranges of ε_c
  (3.12(b)), and for comparison the rank formula (3.12(a)).
- **MinimalCostLiftsPartII** (brief): leak_f(p, q) and its rules (1.1(a), (b)(1)–(6)); move, act and the
  leak rules for moved points (1.2(c), (d)).
- **RestrictionToSynchronizedIntervals** (open pull request #9486): embeddings and isomorphisms of arena
  objects (1.2(b), (c)); full stock and repair on a grain (3.7(a), (b)).
- **InternalWeakCurves** (brief): weak curves, bundles, product bundles (1.3); soundness, reduction of
  products, snd as an arrow (1.4(c), (14)); speeds and degrees (2.6(b), (c)); grading (3.13(e)); degrees
  on products (3.14(b)).
- **InterpolationByReferenceFlags** (brief): flags fitting h have the cuts of 0 off the h-moderate
  levels (1.1(b)(1)); dg_a(F; k) (1.2); images under cut maps and reduction of a flag (1.4(a), (b));
  k-interleaved flags (2.6(1)–(4), (7)).
- **InterpolationByReferenceFlagsPartIII** (brief): the clamp and nd ≤ res r for r-interleaved flags
  (3.5, 3.5(b)(4)).
- **CalibrationOfShiftedHeight** (brief): recipes and strips (3.7), δ_q, D_q, ramp_q (3.10, 3.10(a)), fee,
  α, store (3.7, 3.11, 3.11(b)).
- **CalibrationOfShiftedHeightPartII** (claimed target #47029, no file): the bound (B), d(p, q)² ≤
  c·d₁(p, q) when p ≤ shift(q, c) and q ≤ shift(p, c) (filed §6(b)). The filing reads it in the unit
  view.
- **GraphConnectivityAndFlows** (main): §4.1, `TauCeti.IsSubmodular`, for the reading of 1.2(b)(ii).
- **QuadratureRulesAndPeanoKernels** (main): §2.2, for the Classification of 3.7.
- **Mathlib** (names checked in the pinned source):
  - `SemiconjBy`, `SemiconjBy.units_inv_right`, `SemiconjBy.mul_right` (1.3(a));
  - `Nat.card_le_card_of_surjective`, `Real.log_le_log` (1.1(d));
  - `Set.boolIndicator` (2.4);
  - `Fin.revPerm` (3.6);
  - `finProdFinEquiv`, `Finset.sum_range_sub` (3.7);
  - `Function.FactorsThrough`, `Finset.card_image_le` (3.8(e));
  - `Finset.sum_range_id_mul_two` (4.10).
- **Tau Ceti:** `TauCeti.IsSubmodular` (1.2(b)), and for comparison `TauCeti.NumericalAnalysis.midpointRule`
  (3.7).

No addition is asked of any supplier. The filing asks for none, and every cited statement stands where
it says (report, "Supplier checks").

## Consumers

On the board, by filed § of this part, with ids per C1:
- **ClippedMotionOfFlagsPartII** (#47379):
  - 1.1; 1.3, 1.3(b)–(d);
  - 2.4, 2.4(a), (c), (d)(2); 2.5, 2.5(c);
  - 3.8, 3.8(a)–(c), (e); 3.9;
  - 4.10;
  - 5.11, 5.11(a)–(c), (d)(4); 5.12, 5.12(c), (e); 5.13(a)(2);
  - the relation to the manuscript.
- **ClippedMotionOfFlagsPartIII** (#47492): 3.8(d); 5.11, 5.11(b); 5.12(a); 5.13(a), (a)(3), (4).
- **GaugeChangeByExchange** (#47419, Part I of its roadmap): 5.11, 5.11(a)–(c), (d)(2); 5.12, 5.12(a),
  (c), (e).
- ClippedMotionOfFlagsPartIV (#47705) cites no id of this part; it uses Parts II and III.
- The later part that builds the run is expected to use 3.6 and 3.7 (Scope).
- In prose only, as the filing's end goals: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing.

## Sources

| Key | Work | Where read | Licence class | Use |
| --- | --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition (the filing's M1) | the authors' repository openai/math at commit 25d68c0, folder preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026, paper.pdf | author-page (Apache-2.0) | Relation to the manuscript only; locators in C7 |
| OAI26lib | OpenAI, formal library of the same repository, lean/OAI/NumberTheory | the same repository and commit; 17 files read (C7) | author-page (Apache-2.0) | Source locators of 1.1–5.13 |

Both are recorded in `packages/ClippedMotionOfFlags/sources.toml`, with the same keys as
CalibrationOfShiftedHeight, AnalyticRankFromPrimeSums and RankAndOrderOfVanishing. Both are
machine-written and unrefereed. No text is missing and nothing is requested. The roadmaps cited are
read on the board or at their pull-request heads (Suppliers).

## Risks

- **R1, board-only suppliers.**
  - Seven suppliers are triage briefs whose designs are not written: IndexBoundsOnSubquotients and its
    Part II, MinimalCostLiftsPartII, InternalWeakCurves, InterpolationByReferenceFlags and its Part
    III, and CalibrationOfShiftedHeight. None of them is in the merge order.
  - CalibrationOfShiftedHeightPartII is a claimed target with no triage.
  - This part must come after all of them, after HyperfiniteLengthCategories I–IV and VI and after
    RestrictionToSynchronizedIntervals. It must come before ClippedMotionOfFlags II–IV and
    GaugeChangeByExchange.
  - Their ids (C2) are recommendations until their designs are written.
  - No supplier cites this part, so there is no cycle. The CalibrationOfShiftedHeight,
    InterpolationByReferenceFlags I and III and QuadraticDistanceLattices briefs list this roadmap
    only as a consumer.
- **R2, the single citation of CalibrationOfShiftedHeightPartII.** (B) in 5.13 is that target's filed
  §6(b), and its id is unknown until its triage.
  - If that part cannot precede this one, (B) reduces to the scalar fact (x − y)² ≤ c·|x − y| for
    |x − y| ≤ c, integrated in a joint law (HyperfiniteLengthCategoriesPartVI 1.2(b)).
  - The design may then write that one-line computation in 5.13 in place of the citation. It does not
    restate CSH II's calculus.
- **R3, the acceptance test is thin.** No headline is statable at the pins (C8). `Suggested.lean` covers
  only 3.7 and 4.10 until the HyperfiniteLengthCategories family is on main.
- **R4, homonyms.** Strip, d, h, b, c, u, Route, lane, paint, spin, parcel, packed, register and vote
  (C4). An unresolved clash would make Layer 3 unreadable, because recipes, strips, tables and
  representation data meet there.
- **R5, the sources.** Both texts are machine-written and unrefereed. The filed "l.N" manuscript
  locators come from another text extraction and do not match the PDF's text. The README cites
  printed numbers and pages only (C7).
- **R6, statuses inherited from T2 sections.** 5.12(b)–(e) and 5.13(b) rest on clauses that are T2
  where they stand (C6). If those owners change the clauses, these items follow.
