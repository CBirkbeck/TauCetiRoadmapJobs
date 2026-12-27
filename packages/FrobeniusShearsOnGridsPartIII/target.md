Verdict: part-ii
Name: FrobeniusShearsOnGridsPartIII
Base: FrobeniusShearsOnGrids
Owner: none

# Frobenius shears on grids, Part III: internal binary forms and the steps between them, congruence of complex 2 × 2 matrices at a scale, the orthogonal normalization of a fitting step, rounded slants with phase corrections and a determinant-one target, and the internal action of the automorphisms of the master pair on cells

Filed as board issue #46995. The filed text (`packages/FrobeniusShearsOnGridsPartIII/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design to
the corrections and conventions C1–C9 and to the general targets G1–G3 below. The report
(`reports/TARGET-FrobeniusShearsOnGridsPartIII.md`) records the searches, the locator checks and the
clause-by-clause checks of the filed routes. The filed routes check out: no filed statement is false
as written, and every supplier clause a route uses is stated where the filing cites it.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | FrobeniusShearsOnGrids | target #46661; triage brief on board main (`design`); DESIGN #48003 blocked |
| II | FrobeniusShearsOnGridsPartII | target #46788, submitted; its triage (`part-ii`, Base FrobeniusShearsOnGrids) is written and not yet on board main |
| III | this roadmap | target #46995 |
| IV | FrobeniusShearsOnGridsPartIV | target #47125, available; no triage file |
| V | FrobeniusShearsOnGridsPartV | target #47241, available; no triage file |
| VI | FrobeniusShearsOnGridsPartVI | target #47367, available; no triage file |

**Why `part-ii`.** This entry is the third part of the six-part roadmap FrobeniusShearsOnGrids and
continues it in its own direction. It builds on Part I (dilations, orthogonality in the internal
general linear group, the internal cone P(I)ˢ with its congruence and the Remark F(dil(x)·g, y) =
F(g, x + y), the internal maps End(G_n)ˢ and Aut(G_n)ˢ) and on Part II (pairs of rows, blocks and
insertions, twirl, spin, playNote, the horizontal maps P_A and the product shears S_L, and their
commutation with paints, all finite). It adds the internal (transferred) forms of Part II's action
and the analytic preparation of the Frobenius shear that Part IV states. Part I's brief already asks
that Parts II–VI be triaged `part-ii` with Base FrobeniusShearsOnGrids, and Part II's triage did so.
The base is Part I under the family convention (every later part's Base is Part I).

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the 182 open roadmap pull requests and with the pinned Mathlib
and Tau Ceti (report).
- *No other filing restates the five files* (RankCircuits/Crystal/{Maneuver, Mesh, Sole, Occlusion,
  Wave}). Among the open board issues only this one names Maneuver, Mesh and Sole. Part IV (#47125)
  names Occlusion and Wave only in its list of files "cited as support, not restated", and it cites
  this part by id (Consumers). No roadmap on main or at an open head names the five files or this
  roadmap.
- *Neighbours, not overlaps.*
  - Part II (#46788) owns the finite constructions on cells (its 1.1–1.3, 3.8). Its triage says
    that their internal forms are this part's. §5 here transfers them and restates no finite clause.
  - Part IV (#47125) owns the Frobenius on the grid, the shear identity and the reels; Part VI
    (#47367) owns row readouts and pole bounds; Part V (#47241) owns the port and the integer
    columns. Each cites this part or nothing of it.
  - GeometryOfPositiveForms (brief on board main; DESIGN #47315) owns the binary coordinates
    h(a, b, θ) of P(2) (its §3(c)) in the standard world. §1 here transfers them and adds the steps
    and the fitting condition. GeometryOfPositiveFormsPartII (#45758; DESIGN #47783) and CalibrationOfShiftedHeight
    (#46787) use the same coordinates for other theorems (shear-invariant pseudodistances, a
    four-parameter space of forms).
  - SimultaneousTranslatedFlags (brief on board main; DESIGN #47923) owns closeness of internal
    real matrices (its 2.11). §2 here is a different relation, entrywise congruence of complex
    matrices modulo tiny elements, and its Remark compares the two.
  - LiftedTorsionGridInterpolation (brief on board main; DESIGN #47867) owns the quadratic order of
    a trace (its 1.8, which restates Crystal/Burst). §4 transfers it.
  - ValuationsOfOrderedFields (#8690) owns P_g and m_g in any ordered field; HyperfiniteLengthCategoriesPartII
    owns moderate and tiny elements at a scale. §2 uses them for moduli of complex numbers.
- *Libraries.*
  - Mathlib has the general linear, orthogonal and unitary groups (`Matrix.GeneralLinearGroup`,
    `Matrix.orthogonalGroup`, `Matrix.unitaryGroup`, `Matrix.mem_orthogonalGroup_iff'`,
    `Matrix.mem_unitaryGroup_iff'`, `entry_norm_bound_of_unitary`), transvections
    (`Matrix.transvection`, `Matrix.transvection_mul_transvection_same`), diagonal matrices and
    determinants, floors (`Int.floor_le`, `Int.fract_lt_one`, `Int.floor_intCast`), `round` with
    `round_eq`, `Complex.sqrt` (Analysis/RCLike/Sqrt.lean) with `Complex.sqrt_zero` and
    `Complex.sqrt_one`, `QuadraticAlgebra` with `QuadraticAlgebra.omega`, `.lift`, `.star_mk`,
    `.norm`, `AddAut` (written additively: addition is composition), and the congruence of an ideal
    with its lift to matrices (`Ideal.Quotient.ringCon`, `RingCon.matrix`, `RingCon.matrix_apply`).
  - Tau Ceti has `TauCeti.conjTranspose_mul_self_eq_iff_exists_unitary_mul` (equal Gram matrices
    differ by a unitary factor, over `RCLike`), the Cholesky factor (`TauCeti.cholesky`,
    `TauCeti.eq_cholesky_of_mul_transpose_self_eq`) and `Complex.sq_sqrt`
    (Analysis/Complex/Sqrt.lean).
  - Tau Ceti's `AbsoluteValue.valuationSubring` is {x : w(x) ≤ 1} for a nonarchimedean absolute
    value. The moderate ring of §2 pulls back a convex ring of the value field along an archimedean
    modulus; it is another object, and G1 states it (comparison only).
  - Neither library has anything internal, the fitting condition, the congruence at a scale, the
    stretch, the speeds, rounded slants or the master pair.

## Corrections and conventions (binding)

- **C1 — ids.** Two consumers cite this part by filed §k(x) (Consumers). Number the sections `L.k`
  with the filed number k as minor id, and keep every clause and sub-clause label ((c1)–(c4),
  (d1)–(d3), (e1)–(e3), (a1), (a2)), the Definitions/Statement split of the filed §4(a)–(e), and both
  Remarks marked "argued here".
  - Layer 1 = 1.1–1.2 (filed §§1–2). Layer 2 = 2.3–2.4 (filed §§3–4). Layer 3 = 3.5 (filed §5).
  - Filed §6 becomes the section "Relation to the manuscript" after Layer 3, with its items (1)–(8)
    kept: Part IV cites "Part III §6(6), (7)". Say there that it is filed §6.
  - The Conventions carry the table "filed §k(x) ↦ L.k(x)" once, and say that "§n(x)" in the
    family's numbering is clause (x) of the section with minor id n.
  - The nine headlines keep their filed numbers, written H1–H9 in this brief: H1 = 2.3(b); H2, H3 =
    2.4(d2), (d3); H4, H5 = 2.4(e2), (e3); H6 = 3.5(a2); H7 = 3.5(c3); H8 = 3.5(c4); H9 = 3.5(d).
  - New clauses take the next free letter of their section and are never inserted between filed
    clauses: G1 is 1.2(h), G2 is 2.3(j), G3 is 3.5(e).
  - Name the layers by their mathematics, for example Layer 1 "Internal binary forms and congruence
    of complex matrices at a scale", Layer 2 "The orthogonal normalization of a fitting step, rounded
    slants and the determinant-one target", Layer 3 "The internal action of the automorphisms of the
    master pair on cells".
  - Dependencies inside the part: 1.2 uses 1.1(a); 2.3 uses 1.1–1.2; 2.4 uses 1.1–2.3; 3.5 uses only
    suppliers (and 1.1(a) for 2ˢ). The filed order respects this; keep it.
- **C2 — supplier ids.** The filing cites its suppliers in the family's §k numbering. Translate each
  citation once, to the ids of the Suppliers table. Every cited id exists there with the content the
  filed routes use (report). Two completions:
  - The filed Notation takes ℝˢ, ℤˢ, ℕˢ and ℂˢ from HyperfiniteLengthCategories §§5–7, but the
    standard internal type αˢ (2ˢ, the standard type of Fin 2) is that roadmap's 2.4. Add
    HyperfiniteLengthCategories 2.4 to the needs of 1.1, as Part I's brief does (its C2).
  - The filed citations of GeometryOfPositiveForms are its "Notation and conventions" (p∘g, E(a),
    F(g, a), log det F(g, a) = 2 log|det g| + Σa_i) and §3(c)(i), (ii). That roadmap's brief freezes
    its filed numbers (its C1); §3 lies in its Layer 2. Cite the Conventions by their labels and
    §3(c) at the id its design gives filed §3 (minor id 3), never by a new number.
- **C3 — one symbol, one meaning.** The filing reuses letters inside this part, against its base and
  against its suppliers. The Conventions rename each clash once, mention the filed letter, and keep
  the letters that consumers cite in the sense used here. Kept, because Parts IV and VI cite them:
  b, q_b, Ord_b, γ_b for order data (2.4(a)); D and Aut(D)ˢ for the master pair, P_A, S_L, spin_a,
  F ∈ Aut(D)ˢ (3.5). To be renamed:
  - *step*: an element f of the transferred step type (1.1) and step(E) = p, the step of job(E)
    (RestrictionToSynchronizedIntervalsPartII 1.3(c), (d)), used in 2.3(i). The checks of filed §4
    already call out and in "local transitions"; call the elements of the type transitions, or write
    the job's step only as step(E).
  - *p*: step(E) (2.3(i)), a form p ∈ P(I)ˢ in the congruence p∘g (Part I 2.6(a)), and the
    manuscript's dyadic factor in the Relation item (4). Write step(E) in 2.3(i).
  - *P*: P_i(c) and P(c) (2.3; the Lean's pulse and tempo), the ring P_r at a scale (1.2), the cone
    P(I)ˢ (Part I 2.6(a)), the horizontal map P_A (3.5, cited by Parts IV and VI) and the manuscript's
    n^10000 (item (4)). Rename P_i(c) and P(c).
  - *S*: S₀ = expU(4095), the lower shear S_z ∈ GL₂(ℝ)ˢ (2.3; GeometryOfPositiveForms' S_θ), the
    product shear S_L ∈ Aut(D)ˢ (3.5, cited) and the size S = expJ(3) of
    RestrictionToSynchronizedIntervalsPartII 1.2. Keep S_L; give the internal lower shear another
    letter outside the citation of GeometryOfPositiveForms §3(c).
  - *λ*: the stretch vector (R₀, 1) (2.3(h)–(i), 2.4) and the last active marker λ(k) of Part I 1.2.
    Rename the stretch vector (the Lean's lasting).
  - *D*: the master pair D (kept), the correction D(x) ∈ V and D_r (2.4(c); the Lean's tulle and
    lace) and the manuscript's diag(d_h, d_v) (item (4)). Rename D(x) and D_r.
  - *r*: a scale r ∈ ℝˢ (1.2), a Boolean r ∈ ★Bool (2.4(b)–(e)), a rack (Part II) and the manuscript's
    resolution matrices r, r′ (item (7)). Rename the Boolean.
  - *E*: the environment E (2.3(i), 3.5) and the diagonal exponential E(a) of GeometryOfPositiveForms
    and Part I (1.1, 2.3(a)). Fix one reading per letter in the Conventions.
  - *N*: the lower transvection N(x) (1.2), the manuscript's n^500 (items (4), (6), (7)) and Part II's
    kernel count N_f. *h*: the binary form h(c, z), the matrices g, h of the Remark of 1.2 and the
    manuscript's resolution h (item (3)). *u, v*: the frequency u ∈ ℝˢ (2.4(b)), vectors u, v ∈ V
    (1.2), v ∈ Cord (3.5), the speeds v_ij (2.3(i)) and the value v(G) of a scale. *k*: the shear
    amount k(u, z), a row k (3.5) and the depth of a job. *m*: the homomorphism m of
    RestrictionToSynchronizedIntervalsPartII 1.1(b), the size m = Q_500^1000 and the ideal m_r: as in
    Part I's brief (its C3), keep m for the size and write the homomorphism with the symbol
    SimultaneousTranslatedFlags' design uses.

  Words that clash, kept as filed with one Conventions sentence each:
  - *shear*: the lower shear S_z, the product shear S_L, the shear amount k(u, z), the Frobenius
    shear of M1 Theorem 4.121, Part I's block shear sh(D) (its 1.4(b)) and shear(p, f) of
    RestrictionToSynchronizedIntervalsPartII 2.7(d) (Mathlib `Equiv.prodShear`).
  - *slant*: z ∈ ℝˢ in h(c, z), and the rounded slant e_r(z) ∈ Ord_b. The Lean's slant is N(x); write
    N, never "slant", for the matrix.
  - *orthogonal*: for o ∈ M₂(ℝ)ˢ, oᵀo = 1 (2.3); for g ∈ HGL, Part I 1.1(b). They agree on o = m(g)
    by Part I 1.1(b1), as filed.
  - *unit at r*: a unit of the ring of moderate elements (1.2(g)), consistent with Mathlib's `IsUnit`
    in that ring; not a unit of ℂˢ.
- **C4 — the form of the definitions.** Use the owners' definitions and state once, as filed, the
  identifications the collection uses:
  - h(c, z) is the transfer of GeometryOfPositiveForms' h(a, b, θ) = F(S_θ, (a, b)) at (c₀, c₁, z).
  - tilt(t) and dil(c) are Part I 1.1(c)'s dil at the vectors (t, −t) and i ↦ c_i. The collection
    builds them as transfers of the diagonal exponential E(x/2) in GL₂(ℝ); the two agree because m is
    injective (RestrictionToSynchronizedIntervalsPartII 1.1(b)).
  - N(x) is the transfer of Mathlib's `Matrix.transvection 1 0 x`; diag(u) of `Matrix.diagonal`;
    A_ℂ of `Matrix.map` along `Complex.ofRealHom`; √ on ℂˢ of `Complex.sqrt`, with √0 = 0.
  - The congruence ≡_r of 1.2 is, on moderate elements, the congruence of the tiny ideal in the
    moderate ring (`Ideal.Quotient.ringCon`), lifted to matrices by `RingCon.matrix`; G1 states this
    at full generality, and 1.2(b)–(c) may be derived from it.
- **C5 — routes.**
  - Headline H1 (2.3(b)). The filed route, through `TauCeti.conjTranspose_mul_self_eq_iff_exists_unitary_mul`
    over ℝ (where the unitary group is the orthogonal group), is correct. The collection's own proof
    (Crystal/Sole, Fits.isO) is shorter: pull the identity form back along Θ,
    1∘Θ = ((1∘B(c, z))∘turn f)∘B(d, w)⁻¹ = h(d, w)∘B(d, w)⁻¹ = 1, by 2.3(a), the second clause of
    Fits and (p∘g)∘k = p∘(gk). Either may be written. This is the "only if" half of G2.
  - The determinant clause of Fits enters only 1.1(e) (the clock sums and the inverse step) and
    2.4(e3). Headlines H1–H4 do not use it; say so where filed.
  - The Remark of 1.2 is the only place that needs SimultaneousTranslatedFlags 2.10(c), 2.11(c), (d);
    keep those citations on the Remark's own needs.
- **C6 — locators.**
  - The manuscript (key OAI26BSD) is cited by printed number and page: Definition 4.120 and
    Theorem 4.121 (p. 286); clause (1) of Theorem 4.121 (p. 287); Section 4.12.1, "Matching the
    shifts on neighboring torsion grids" (pp. 287–290), which opens the proof of Theorem 4.121
    (pp. 287–298). Printed pages equal page positions in this file.
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap. Cite
    OAI26lib by folder, file and declaration name in plain type, for example: Maneuver (Legs, Clocks,
    shape, slide, Room, Step, Foot, via, outwards, inwards, Fits, shape_inj, fits_one, Fits.slide,
    Fits.sum_eq, Fits.back, tiltTurn, fits_tilt, shearAmount, shearAmount_exact); Mesh (Foggy,
    NearSide, Mesh, Mesh.mul, Mesh.descend, Mesh.grow, diagM, recipV, wrap, wrap_det, Pearl, Strand,
    slant, wrap_slant); Sole (dial, pulse, tempo, slope, shoe, gait, IsO, Fits.isO, IsO.entry,
    Fits.silver, Fits.gait_one, reach, span, lasting, speed, Room.speed_gap, Room.speed_legs,
    speed_entry); Occlusion (Ore, primePower, normRoot, coin, bulk, Flashes, freq, rayOre, slantOre,
    strandRatio, Tinsel, tulle, lace, round_slant, Flashes.slant_near, Flashes.slant_mesh,
    Flashes.slant_inv_mesh, silken, satin, Tour, Tour.satin_mesh, Fits.satin_det); Wave (Couple,
    Cord, CoupleAut, plain, inclineBy, inclineBy_plain, block, FlatOn, thread, twirl, castCord, spin,
    spin_shift, spin_move, spin_plain_eq, spin_plain_flat, Note, note, playCell, spin_obs). The finite
    declarations transferred in 3.5 are Part II's (Crystal/Wire, Crystal/Spin, and painted_spin in
    Crystal/Hue); moveCell is in Marker/Move.
- **C7 — the comparison with the manuscript.** Filed §6 checks out against M1 (report): item (1)
  reads Definition 4.120; (2) the rounding of Theorem 4.121 with ties upward and the hypotheses on
  q/Q − 1 and log Q; (3) clause (1) and the inverse shear of the proof (p. 289); (4) the passage to
  E[M/p] with p = n^10000, N = n^500 and the global determinant-one congruence (pp. 287–288); (5) the
  global ring ℤ, the local imaginary quadratic order, Hasse's bound and the phases ζ, ζ′ with
  ρ² = ζ′/ζ (p. 288); (6) the matrix H with det(H/√N) = 1 within n^(−40), the three shear factors,
  rounding in the order divided by n^70 and √N = n^250 (p. 288); (7) HGT = pG′, the normalized matrix
  r^(1/2)(T/p)(r′)^(−1/2), the kernel count N² and the coset count p⁴/N² (pp. 288–289); (8) the repeat
  register w with Twt and pwt (pp. 289–290). It stays a comparison in the author's words, introduced
  by "the manuscript states", with no status, and translates Part II's filed ids by Part II's C1
  (2.4(c), (d), 2.5(c)–(e), 3.6(a)–(c), (e), 3.7(b3), (d), and its Relation items (1)–(7)).
- **C8 — status words and Suggested.lean.**
  - Every filed section is "definitions; T1", as filed; the nine headlines are T1; the two Remarks are
    "argued here". G1–G3 are argued here, T1.
  - Nothing of §§1–5 is statable at the pins: every object is internal (HyperfiniteLengthCategories),
    and the steps, the rack, the cells and the master pair are roadmap definitions far from simple.
    `Suggested.lean` states G1 and G2, both statable with Mathlib alone and simple definitions:
    - G1 with an absolute value `AbsoluteValue K F` into a linearly ordered field and a convex subring
      A of F (a `Subring F` whose carrier is `Set.OrdConnected`), concluding the existence of a
      `ValuationSubring K` with the stated membership and units;
    - G2 over a commutative star ring with `Matrix.unitaryGroup`, B, C in `Matrix.GeneralLinearGroup`.

    The design may add the standard (untransferred) form of Headline H1 at n = 2 over ℝ, with
    h(a, b, θ) and B(a, b, θ) = diag(e^(a/2), e^(b/2))·[1, 0; θ, 1] as matrices, if it costs little;
    it is G2 at one instance. No sorry'd data: state existence rather than define a valuation subring.
    Say in "How to read the build" that the nine headlines stay in the README.
- **C9 — boundaries in the Summary.** Say what this part does not state:
  - the internal universe, transfer, internal types, index data, ℝˢ and ℂˢ with their functions
    (HyperfiniteLengthCategories); orders of magnitude, scales, moderate and tiny elements, Q_i and
    internal permutations (HyperfiniteLengthCategoriesPartII); the ring at a scale
    (ValuationsOfOrderedFields);
  - internal matrices and HGL, the named sizes, the rack, the job and its step, packets, cells,
    cellShift, observe, hear, paints and moves (RestrictionToSynchronizedIntervalsPartII);
  - the clock bound (SimultaneousTranslatedFlagsPartII 1.3(d)); internal norms and closeness
    (SimultaneousTranslatedFlags 2.10, 2.11);
  - the standard binary coordinates (GeometryOfPositiveForms §3(c)); the quadratic order of a trace
    (LiftedTorsionGridInterpolation 1.8); environments (EllipticCurveEnvironments §4.13);
  - dilations, orthogonality, internal forms and internal grid maps (Part I 1.1, 2.6); the finite
    action of the master pair (Part II 1.1–1.3, 3.8);
  - the Frobenius on the grid, the shear identity and the reels (Part IV); the rounding of the target
    in four factors over the order (Part II 2.4 and its application in later parts); the raw flag,
    description lengths and distance conclusions of M1 Theorem 4.121.

## Scope

**What this part owns.** Three layers, in the filed order (C1).
1. *Layer 1, internal binary forms and congruence of complex matrices at a scale* (1.1–1.2).
   - 1.1: pairs of clocks and slants; the binary form h(c, z) (transferred from
     GeometryOfPositiveForms §3(c)); the range condition; the transferred step type with main(L),
     out, in, src, dst and turn; the fitting condition Fits(f; c, z; d, w); the tilt; the shear amount
     k(u, z) = ⌊z·(H₀·√u)⌋; statements (a)–(g).
   - 1.2: the transferred modulus on ℂˢ; moderate and tiny complex numbers at r; x ≡_r y and its
     entrywise lift to M₂(ℂ)ˢ; units at r; complexification, diagonals, Δ(u, v) and N(x); statements
     (a)–(g) and the Remark comparing ≡_r with closeness; G1 as (h).
2. *Layer 2, the orthogonal normalization of a fitting step, rounded slants and the determinant-one
   target* (2.3–2.4).
   - 2.3: P_i(c), S_z, B(c, z) = dil(c)·S_z, the normalized matrix Θ, orthogonality, L_ℂ(f);
     (a)–(g) with Headline H1 as (b); the stretch (R₀, 1) as (h) and the speeds v_ij as (i); the
     Cholesky Remark; G2 as (j).
   - 2.4: (a) internal order data, Ord_b, γ_b, ι_b, size_b; (b) matched frequencies, rounded slants
     e_r(z) and ratios ξ_r; (c) moduli near one and the correction D(x), with (c1)–(c4); (d) rounded
     slants against corrected real slants, (d1) and Headlines H2, H3 as (d2), (d3); (e) the targets Y(f)
     and Z(f), (e1) and Headlines H4, H5 as (e2), (e3).
3. *Layer 3, the internal action of the automorphisms of the master pair on cells* (3.5): Cord,
   Aut(D)ˢ, P_A, S_L, ι_a, block_a, flatness, F_*, twirl_a, spin_a, Note_a, note_a, playNote_a;
   (a1), (a2) with Headline H6, (b), (c1)–(c4) with Headlines H7, H8, and (d), Headline H9; G3 as (e).
4. *Relation to the manuscript* (filed §6), items (1)–(8) (C7).

**What it does not own** (C9). Everything that the filed "Owned elsewhere" paragraph lists, at the
ids of the Suppliers table.

**Additions to suppliers.** None. The filed sentence "It adds to GeometryOfPositiveForms,
RestrictionToSynchronizedIntervalsPartII and the first two parts of this roadmap: …" lists what this
part contributes, not statements for those roadmaps to write. I checked every object the routes take
from a supplier; each is stated where the filing cites it, with the clause letters used (report).

## Final targets

Notation is the filed text's, before the renamings of C3. Clocks c, d ∈ ℝˢ ×ᵢ ℝˢ; slants z, w ∈ ℝˢ;
f an internal step; S₀ = expU(4095), H₀ = shearBase = expU(5119), A₀ = anchorFreq = Q_2000000,
κ₀ = Q_1000000, R₀ = H₀·√A₀ and λ = (R₀, 1), with the sizes of RestrictionToSynchronizedIntervalsPartII
1.2. The other numbered statements of filed §§1–5 are targets of their sections as filed.

1. **Headline H1, the normalized step is orthogonal** (filed §3(b), item 2.3(b)). If h(c, z)∘turn(f) =
   h(d, w) (the second clause of Fits(f; c, z; d, w)), then Θ(f; c, z; d, w) = m(B(c, z)·turn(f)·B(d, w)⁻¹)
   satisfies Θᵀ·Θ = 1. No range is assumed. Status: T1. Locator: OAI26lib Crystal/Sole (gait, IsO,
   Fits.isO).
2. **Headline H2, rounded slants against corrected slants** (filed §4(d2), item 2.4(d2)). Let b be
   internal order data and u ∈ ℝˢ with Matched(b, u): 0 < u, q_b ≼_(S₀) 1 and q_b·u/A₀ =ₐ_(κ₀) 1. Let
   |z| ≤ S₀ and r ∈ ★Bool. Then Δ(λ, λ)N(ι_b(e_r(z))) ≡_(S₀) Δ(D_r, D_r)N(z), where e_r(z) =
   k(x_r, z)·α_r, (x_r, α_r) = (u, γ_b) at r = std(true) and (A₀, 1) otherwise, D_r = ((√ξ_r)⁻¹, √ξ_r)
   and ξ_r = (√x_r/√A₀)·ι_b(α_r). Status: T1. Locator: Crystal/Occlusion (Flashes.slant_mesh).
3. **Headline H3, the same with the opposite sign** (filed §4(d3), item 2.4(d3)). Under the hypotheses
   of 2: Δ(λ, λ)N(−ι_b(e_r(z))) ≡_(S₀) Δ(D_r, D_r)N(−z). The sign is taken after the floor. Status: T1.
   Locator: Crystal/Occlusion (Flashes.slant_inv_mesh).
4. **Headline H4, the target is moderate at shearBase** (filed §4(e2), item 2.4(e2)). If
   Fits(f; c, z; d, w), (c, z) and (d, w) are in range and Matched(b, u), then
   Y(f) = Δ(D_(src f), D_(dst f))L_ℂ(f) satisfies Y(f) ≡_(S₀) Y(f), and Z(f) = Δ(1/λ, 1/λ)Y(f) satisfies
   Z(f) ≡_(H₀) Z(f). Status: T1. Locator: Crystal/Occlusion (Tour.silken_mesh, Tour.satin_mesh).
5. **Headline H5, the target has determinant one** (filed §4(e3), item 2.4(e3)). If Fits(f; c, z; d, w)
   and Matched(b, u), then det Z(f) = 1. No range is assumed. Status: T1. Locator: Crystal/Occlusion
   (Fits.satin_det).
6. **Headline H6, the exchange rule** (filed §5(a2), item 3.5(a2)). For A ∈ Aut(G)ˢ and L ∈ End(G)ˢ,
   G the internal master grid of an environment E: S_L + P_A = P_A + S_(L∘end(A)) in Aut(D)ˢ (addition
   being composition, the right factor acting first). Also P_(A+B) = P_A + P_B, S_(L+M) = S_L + S_M and
   S_0 = 0. Status: T1. Locator: Crystal/Wave (plain_add, inclineBy_add, inclineBy_plain,
   inclineBy_zero).
7. **Headline H7, spin commutes with moves** (filed §5(c3), item 3.5(c3)). For every internal pair of
   rows a, every F ∈ Aut(D)ˢ, every move s ∈ Move and every tile, spin_a(F) commutes with
   moveCell(E, s, ·) at that tile. Status: T1. Locator: Crystal/Wave (spin_move).
8. **Headline H8, horizontal maps ignore the vertical row** (filed §5(c4), item 3.5(c4)). If a₀ = a′₀,
   then spin_a(P_A) = spin_(a′)(P_A). If ρ(a₀, j) = 0 for every column j, then spin_a(P_A) commutes
   with cellShift(ρ). Status: T1. Locator: Crystal/Wave (spin_plain_eq, spin_plain_flat).
9. **Headline H9, the law of observation** (filed §5(d), item 3.5(d)). For every cell y,
   observe(spin_a(F)y) = hear(playNote_a(F))(observe y). Status: T1. Locator: Crystal/Wave (spin_obs).
10. **G1 — the moderate ring of an absolute value** (new clause 1.2(h); general form of 1.2(b), (c),
    (g)). Let K be a field, F a linearly ordered field, v : K → F an absolute value (Mathlib
    `AbsoluteValue`), and A ⊆ F a convex subring with maximal ideal m_A (ValuationsOfOrderedFields
    §2.1). Put O = {x ∈ K : v(x) ∈ A} and I = {x ∈ K : v(x) ∈ m_A}.
    - (i) O is a valuation subring of K (Mathlib `ValuationSubring`), its nonunits form I, and
      x ∈ O is a unit of O if and only if x ≠ 0 and v(x)⁻¹ ∈ A.
    - (ii) For x, y ∈ K, write x ≡ y when y ∈ O and x − y ∈ I. Then x ≡ y if and only if x, y ∈ O and
      they have the same residue in O/I.
    - (iii) For every finite type n, the entrywise relation X ≡ Y on Matrix n n K is, on matrices
      with entries in O, the lift `RingCon.matrix` of the congruence of I in O; so X ≡ Y and Z ≡ T give
      XZ ≡ YT, and X ≡ Y gives diag(u)·X·diag(w)⁻¹ ≡ diag(u)·Y·diag(w)⁻¹ when every u_i, w_i is a
      unit of O.
    - (iv) If A ⊆ A′ are convex subrings, then m_(A′) ⊆ m_A, entries in A lie in A′ (growth), and
      X − Y with entries in m_(A′) and Y with entries in A give X ≡_A Y (descent).

    Relation to the filed clauses: 1.2 is the case K = ℂˢ, F = ℝˢ, v the transferred modulus (1.2(a)),
    A = P_r (ValuationsOfOrderedFields §2.3(a); P_s ⊆ P_r when s ≼_r 1), n = 2ˢ read as Fin 2 (1.1(a)).
    Route: v(x + y) ≤ v(x) + v(y), multiplicativity and v(x⁻¹) = v(x)⁻¹; A and m_A are convex and A is
    a valuation ring of F (ValuationsOfOrderedFields §2.1), so x ∉ O gives v(x)⁻¹ ∈ m_A and x⁻¹ ∈ O;
    the rest is the filed route of 1.2(b), (c), (g) with `Ideal.Quotient.ringCon` and `RingCon.matrix`.
    Checks: K = F = ℝ(t) ordered with t above ℝ, v = |·| and A = P_2 = O_fin: t ∉ O and t⁻¹ ∈ I; at
    A = P_t = F (ValuationsOfOrderedFields §2.3, Checks) O = K, I = {0}, and ≡ is equality.
    Status: T1. Statable at the pins; a Suggested.lean statement.
11. **G2 — fitting steps form a torsor of the unitary group** (new clause 2.3(j); general form of
    2.3(b)). Let R be a commutative ring with an involution (Mathlib `CommRing`, `StarRing`), n a
    finite type with decidable equality, and B, C ∈ GL_n(R). Put p = B*·B and q = C*·C. Then for every
    g ∈ GL_n(R): g*·p·g = q if and only if B·g·C⁻¹ ∈ `Matrix.unitaryGroup` n R. So the g with g*pg = q are
    exactly the B⁻¹·U·C with U unitary; with the trivial involution, the unitary group is
    `Matrix.orthogonalGroup`.
    Relation to the filed clauses: Headline H1 is the transfer of the "only if" at n = Fin 2, R = ℝ,
    B = m(B(c, z)), C = m(B(d, w)) and g = m(turn f), by 2.3(a) (mat h(c, z) = m(B)ᵀm(B)). The "if" half
    describes every turn L with h(c, z)∘L = h(d, w) as B(c, z)⁻¹·o·B(d, w) with o orthogonal; its
    determinant is det(o)·exp((d₀ + d₁ − c₀ − c₁)/2) with det(o) = ±1, so the determinant clause of Fits
    holds exactly when c₀ + c₁ = d₀ + d₁ and det(o) = 1.
    Route: for U = BgC⁻¹, U*U = (C⁻¹)*·(g*pg)·C⁻¹, which is 1 exactly when g*pg = C*C; a one-sided
    inverse of a square matrix over a commutative ring is two-sided (Mathlib `mul_eq_one_comm`), so
    `Matrix.mem_unitaryGroup_iff'` applies. Comparison: over `RCLike` scalars G2 also follows from Tau
    Ceti `TauCeti.conjTranspose_mul_self_eq_iff_exists_unitary_mul`, an equivalence that allows
    rectangular, possibly singular factors. Checks: n = 1, R = ℤ, trivial involution, B = C = 1: g² = 1
    if and only if g = ±1, the orthogonal group O₁(ℤ); R = ℂ, B = C = 1: g*g = 1. Status: T1. Statable
    at the pins; a Suggested.lean statement.
12. **G3 — the exchange rule at every internal grid** (new clause 3.5(e); general form of 3.5(a)). For
    every n ∈ ℕˢ, (a1) and (a2) hold in the transfer at n of the family d ↦ AddAut(G(d) × G(d)), for
    A ∈ Aut(G_n)ˢ and L ∈ End(G_n)ˢ (Part I 2.6(c)), with P_A and S_L the transfers of Part II's. Filed
    3.5(a) is n = masterN(E). Route: transfer (HyperfiniteLengthCategories 2.5) of Part II 1.3(d),
    (d1) for every d (Part II's triage states (d1) for every abelian group). Status: T1. README only.

## Suppliers

**Merge order.** The suppliers that ORDER.txt places are EllipticCurveEnvironments (93),
ValuationsOfOrderedFields (527), HyperfiniteLengthCategoriesPartII (528), HyperfiniteLengthCategories
(530) and RestrictionToSynchronizedIntervalsPartII (656). FrobeniusShearsOnGrids (Part I),
FrobeniusShearsOnGridsPartII, SimultaneousTranslatedFlags, SimultaneousTranslatedFlagsPartII,
GeometryOfPositiveForms and LiftedTorsionGridInterpolation have triage briefs (Part II's not yet on
board main) and no ORDER line. Place this roadmap after all of them and before Parts IV and VI. No
supplier cites this part except in prose (Part II's triage names it as the owner of the internal
forms; the briefs of GeometryOfPositiveForms, SimultaneousTranslatedFlags and LiftedTorsionGridInterpolation
list it as a consumer), so there is no cycle.

| Supplier | Where it is | Filed citation → id at the supplier |
| --- | --- | --- |
| FrobeniusShearsOnGrids (Part I) | triage brief on board main; DESIGN #48003 blocked | Notation; §1(b), (b1), (c) → 1.1(b), (b1), (c); §6(a), (c) → 2.6(a), (c); "§6, Remark" → the Remark of 2.6 |
| FrobeniusShearsOnGridsPartII | triage written (`part-ii`, ids L.k with k the filed §), not yet on board main | Notation; §1(c) → 1.1(c); §2(b), (c) → 1.2(b), (c); §3(b)–(d) → 1.3(b)–(d), with (c2), (c4)–(c6), (d1), (d3), (d4); §8(d) → 3.8(d); for the comparison §§4(c), (d) → 2.4(c), (d), §§5(c)–(e) → 2.5(c)–(e), §6(a)–(c), (e) → 3.6(a)–(c), (e), §7(b3), (d) → 3.7(b3), (d), §9(n) → its Relation item (n) |
| HyperfiniteLengthCategories | accepted board design, no PR | §5(a)–(e) → 2.5(a)–(e); §6(a)–(c) → 3.6(a)–(c); §7(a)–(d) → 3.7(a)–(d) (ℂˢ, the norm, √, exp, ⌊·⌋, index data); add 2.4 (C2) |
| HyperfiniteLengthCategoriesPartII | accepted board design, no PR | §1(a), (b) → 1.1(a), (b); §2(a), (b), (d) → 1.2(a), (b), (d) (horizon, of(r), moderate and tiny); §14(b), (f) → 5.14(b), (f) (Q_i, internal permutations) |
| ValuationsOfOrderedFields | open PR #8690 | §5(a), (d) → §2.3(a), (d) (P_r, m_r, the relations); §2.1 for G1 |
| RestrictionToSynchronizedIntervalsPartII | board package, no PR | §1(a), (b) → 1.1(a), (b); §2(b), (c) → 1.2(b), (c); §3(a), (c)–(e) → 1.3(a), (c)–(e); §4(d) → 1.4(d); §7(b), (c) → 2.7(b), (c) |
| SimultaneousTranslatedFlags | triage brief; DESIGN #47923 blocked | §10(c) → 2.10(c); §11(c), (d) → 2.11(c), (d) (Remark of 1.2 only) |
| SimultaneousTranslatedFlagsPartII | triage brief; DESIGN #47953 blocked | §3(d) → 1.3(d) (the clock bound) |
| GeometryOfPositiveForms | triage brief; DESIGN #47315 blocked | Notation and conventions; §3(c)(i), (ii) as filed (C2) |
| LiftedTorsionGridInterpolation | triage brief; DESIGN #47867 blocked | §8(a), (b) → 1.8(a), (b) |
| EllipticCurveEnvironments | open PR #9292 (draft) | §13(c) → §4.13(c) (environments and jobs) |

**Citation form.**
- Sign the names that have an open PR (`ValuationsOfOrderedFields §2.3(a)`,
  `EllipticCurveEnvironments §4.13(c)`).
- Board-only suppliers take the board's bare form (`RestrictionToSynchronizedIntervalsPartII 1.3(d)`,
  `FrobeniusShearsOnGridsPartII 1.3(d)`) on the Needs lines and in the Dependencies, while they have
  no PR: Part I, Part II, HyperfiniteLengthCategories and its Part II,
  RestrictionToSynchronizedIntervalsPartII, SimultaneousTranslatedFlags and its Part II,
  GeometryOfPositiveForms and LiftedTorsionGridInterpolation.
- Re-check `open-pull-requests.md` each round and sign a name once its PR opens.

**Additions to suppliers.** None (Scope).

**Library, cited and not restated** (each name found in the pinned sources).
- Mathlib:
  - matrices, determinants and groups: `Matrix.GeneralLinearGroup`, `Matrix.det_mul`,
    `Matrix.det_transpose`, `Matrix.det_diagonal`, `Matrix.mul_apply`, `Matrix.diagonal`,
    `Matrix.diagonal_apply`, `Matrix.diagonal_mul`, `Matrix.mul_diagonal`,
    `Matrix.diagonal_mul_diagonal`, `Matrix.map_mul`, `Matrix.map_one`, `RingHom.map_det`,
    `Matrix.transvection`, `Matrix.transvection_zero`, `Matrix.transvection_mul_transvection_same`,
    `Matrix.orthogonalGroup`, `Matrix.mem_orthogonalGroup_iff'`, `Matrix.unitaryGroup`,
    `Matrix.mem_unitaryGroup_iff'`, `entry_norm_bound_of_unitary`, `mul_eq_one_comm`,
    `Fin.sum_univ_two`, `Fin.prod_univ_two`;
  - norms: `norm_nonneg`, `norm_zero`, `norm_one`, `norm_eq_zero`, `norm_neg`, `norm_add_le`,
    `norm_sub_le`, `abs_norm_sub_norm_le`, `norm_mul`, `norm_inv`, `norm_div`, `Complex.norm_real`,
    `Real.norm_eq_abs`, `Complex.ofRealHom`;
  - congruences and valuations: `Ideal.Quotient.ringCon`, `RingCon.matrix`, `RingCon.matrix_apply`,
    `isUnit_iff_exists_inv`, `ValuationSubring`, `AbsoluteValue`, `Set.OrdConnected` (G1);
  - real and complex functions: `Real.exp_zero`, `Real.exp_pos`, `Real.exp_add`, `Real.sqrt_pos`,
    `Real.sq_sqrt`, `Real.sqrt_sq`, `Real.sqrt_eq_zero_of_nonpos`, `Complex.sqrt`,
    `Complex.sqrt_zero`, `Complex.sqrt_one`, `Int.floor_intCast`, `Int.floor_le`, `Int.fract_lt_one`,
    `round`, `round_eq`;
  - quadratic orders and automorphisms: `QuadraticAlgebra`, `QuadraticAlgebra.omega`,
    `QuadraticAlgebra.lift`, `QuadraticAlgebra.star_mk`, `QuadraticAlgebra.norm`, `AddAut`,
    `Equiv.Perm.mul_apply`, `Commute`.
- Tau Ceti: `TauCeti.conjTranspose_mul_self_eq_iff_exists_unitary_mul`, `TauCeti.cholesky`,
  `TauCeti.eq_cholesky_of_mul_transpose_self_eq`, `Complex.sq_sqrt`; for comparison only,
  `AbsoluteValue.valuationSubring`.

## Consumers

These board targets cite this part by filed id. Both are open and come later; their designs should
translate the ids by C1.
- **FrobeniusShearsOnGridsPartIV** (#47125): §4(a) (internal order data, for its gust(E, p)), §5 with
  (a1), (a2), (c1), (c3), (c4), and the Relation items §6(6), (7).
- **FrobeniusShearsOnGridsPartVI** (#47367): §5 with (a1), (c4) (P_A and spin_a(F)).

FrobeniusShearsOnGridsPartV (#47241) and FrobeniusShearsOnGridsPartII (#46788) cite nothing of this
part. Further up, the programme ends in ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, which
are named only.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*,
  OpenAI Math Release preprint, December 19, 2026 edition. It comes from the authors' repository
  openai/math at commit 25d68c0 (Apache-2.0; licence class author-page, certified; recorded in
  `sources.toml`, same key and file as the family's other manifests). Cited for the Relation to the
  manuscript only (C6, C7): Definition 4.120 and Theorem 4.121 (p. 286), Theorem 4.121(1) (p. 287),
  Section 4.12.1 (pp. 287–290).
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits, at the
  same commit (author-page, certified). The five restated files are Crystal/{Maneuver, Mesh, Sole,
  Occlusion, Wave}; their direct imports and the files named in the Source lines were read as
  support. None of the five contains sorry, admit, an axiom or native_decide; every filed line
  locator points at the named declaration (report). Cited by path and declaration name.
- No other book or paper is cited, and no text is missing: no `needs-references.toml` request.

## Risks

- *Sequencing.* Nine suppliers are board-only. Six of them (Part I, Part II,
  SimultaneousTranslatedFlags and its Part II, GeometryOfPositiveForms, LiftedTorsionGridInterpolation)
  have no ORDER line, and Part II's ids come from a triage not yet on board main. The design's Needs
  lines take the bare form and stay unresolved for the section check until those reach pull requests.
  If a supplier design renumbers 1.3 (Part II), 2.6 (Part I), 1.3(d) (STF II), 2.11 (STF I) or 1.8
  (LGI I), translate again. This is a matter of scheduling, not of mathematics.
- *Distance from the pinned library.* The internal universe is far above the pins, so the nine
  headlines stay in the README and `Suggested.lean` holds only G1 and G2 (C8).
- *Notation.* The filing's letters collide often (C3), and two consumers cite b, D, P_A, S_L and
  spin_a. A design that renames those, or keeps the other clashes, will be ambiguous.
- *Part II's choices.* The finite objects transferred in 3.5 come from Part II, whose triage asks
  that two bijections chosen in its §6 become parameters. 3.5 uses none of them (its objects are
  those of Part II 1.1–1.3 and 3.8(d)); if Part II's design changes the definitions of spin or
  playNote, re-read 3.5.
- *Sources.* None: both works are read legally and recorded.
