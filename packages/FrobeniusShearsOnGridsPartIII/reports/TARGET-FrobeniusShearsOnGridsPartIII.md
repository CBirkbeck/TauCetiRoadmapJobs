# Triage report: TARGET-FrobeniusShearsOnGridsPartIII (board issue #46995)

**Verdict: `part-ii`, name FrobeniusShearsOnGridsPartIII, Base FrobeniusShearsOnGrids.** The brief is
`packages/FrobeniusShearsOnGridsPartIII/target.md`. This report records what I searched, what I found
and why.

## 1. What I read

- The whole filed text (`packages/FrobeniusShearsOnGridsPartIII/filed.md`): §§1–5 with Definitions,
  Statements, Routes, Needs and Source lines, the comparison §6 items (1)–(8), and the fields "Why it
  matters", "Known sources" and "Licence class".
- The family's other briefs: Part I (`packages/FrobeniusShearsOnGrids/target.md`, on board main) and
  Part II (triaged `part-ii` on another worker, read there as data; not yet on board main). The open
  issues of Parts IV (#47125), V (#47241) and VI (#47367), read as data.
- The suppliers' texts at the ids the filing cites: the designs of HyperfiniteLengthCategories and
  its Part II (board main), the package README of RestrictionToSynchronizedIntervalsPartII (board
  main), ValuationsOfOrderedFields (board package README, same text as its open PR #8690),
  EllipticCurveEnvironments at PR #9292 (`roadmaps show`), and the briefs and filed texts of
  SimultaneousTranslatedFlags, SimultaneousTranslatedFlagsPartII, GeometryOfPositiveForms and
  LiftedTorsionGridInterpolation (board main).

## 2. Consolidation (open targets and designs)

I compared the target by object with every open target and design listed in the job (structures,
statements, the files named in Source lines).
- `gh issue list --search '"Crystal/<File>" in:body'` over open board issues: Maneuver, Mesh and Sole
  occur only in #46995; Occlusion and Wave occur in #46995 and in #47125 (Part IV), where they are in
  the list "cited as support, not restated". No other filing restates the five files.
- `gh issue list --search '"FrobeniusShearsOnGridsPartIII" in:body'` returned #46995 and #47658; the
  body of #47658 (PresentationsOfRampStatesPartIII) contains no citation of this part (it cites FSG I
  only), so the hit is a tokenizer match. Parts IV and VI cite this part as "Part III §…" (family
  short form); their exact ids are in §6 below.
- Neighbours checked object by object and found distinct: Part II (finite constructions; its triage
  says the internal forms are this part's), Parts IV–VI (Frobenius on the grid and reels; readouts and
  pole bounds; the port), GeometryOfPositiveForms and its Part II and CalibrationOfShiftedHeight (the
  standard binary coordinates and other theorems on them), SimultaneousTranslatedFlags (closeness of
  internal real matrices), LiftedTorsionGridInterpolation (the standard quadratic order),
  PresentationsOfRampStates I–III (rotations, transvections and moves).

No merge.

## 3. Ownership (roadmaps, open PRs, packages, libraries)

`roadmaps grep -i --fixed` (main and every open head), one phrase per call:

| Phrase | Result |
| --- | --- |
| Crystal/Maneuver, Crystal/Mesh, Crystal/Sole, Crystal/Occlusion, Crystal/Wave | no match |
| FrobeniusShearsOnGridsPartIII | no match |
| modulus near one; rounded slant; Frobenius shear; tiny at r | no match |
| orthogonal normalization | 1 hit, GrossZagierAndArithmeticHeightsPartII (a metric normalization), unrelated |
| moderate at r | 20 hits, all RestrictionSpacesOfStations I/II/V, InterpolationAtRetainedPlaces II–IV, RSI IV (scales and bars), unrelated |
| unit coordinates | 169 hits (p-adic measures, AInf cohomology), unrelated |
| binary form | 201 hits (binary quadratic forms in number theory), unrelated |

Board packages: no `target.md` or `README.md` under `packages/` names the five files.

Libraries (pinned Mathlib and Tau Ceti), searched by object:
- Every Mathlib and Tau Ceti name the filing cites exists at the pins (a declaration scan of both
  trees). `abs_norm_sub_norm_le` is the additive form of `abs_norm_sub_norm_le'`
  (Analysis/Normed/Group/Basic.lean, via `to_additive`); `AddAut` is defined with `MulAut` in
  Algebra/Group/End.lean by `to_additive`. `TauCeti.conjTranspose_mul_self_eq_iff_exists_unitary_mul`
  (Analysis/Matrix/GramFactorization/Uniqueness.lean) states Aᴴ A = Bᴴ B iff B = U A with U unitary,
  over `RCLike`, for rectangular A, B. `Complex.sq_sqrt` (Tau Ceti Analysis/Complex/Sqrt.lean) is
  (√z)² = z for Mathlib's `Complex.sqrt` (Analysis/RCLike/Sqrt.lean, z^(1/2)). `TauCeti.cholesky` is
  the lower-triangular factor L with L Lᵀ = A and positive diagonal, and
  `TauCeti.eq_cholesky_of_mul_transpose_self_eq` its uniqueness, as the Remark of filed §3 uses.
  `RingCon.matrix` (LinearAlgebra/Matrix/Ideal.lean) is the entrywise lift of a ring congruence, and
  `Ideal.Quotient.ringCon` (RingTheory/Ideal/Quotient/Defs.lean) the congruence of an ideal.
- For G1 I searched both trees for valuation subrings built from absolute values: the only one is Tau
  Ceti's `AbsoluteValue.valuationSubring` (Analysis/AbsoluteValue/ValuationSubring.lean; also a
  `Place` form in FieldTheory/Place/Basic.lean), which is {x : w(x) ≤ 1} for a nonarchimedean w. No
  file pulls back a convex subring of an ordered value field along an absolute value. Neither tree
  defines convex subrings of an ordered field (no `ConvexSubring`); ValuationsOfOrderedFields §2.1
  owns them.
- For G2 I read Mathlib's LinearAlgebra/UnitaryGroup.lean (membership tests, transpose and star
  closure) and listed the Tau Ceti files mentioning `unitaryGroup` or `orthogonalGroup`: none states
  that the isometries between two factored forms are a coset of the unitary group. The Tau Ceti Gram
  theorem above is the nearest statement (one direction, `RCLike`).
- Nothing internal (transfer, ℝˢ, ℂˢ, racks, cells) is in either library.

Not a duplicate.

## 4. Why `part-ii`

The filed scope paragraph describes one six-part roadmap and says this entry "holds the third of
these". It uses Part I (dilations, orthogonality, the internal cone, the Remark, the internal grid
maps) and transfers Part II's finite action; Parts IV and VI consume it. Part I's brief asks that
Parts II–VI be triaged `part-ii` with Base FrobeniusShearsOnGrids, and Part II's triage followed that.
The name `FrobeniusShearsOnGridsPartIII` is used by no roadmap, PR or package.

## 5. Suppliers: ids and the clauses the routes use

Each citation was read where it stands. The table of the brief gives the translation; the clauses
used are these.
- ValuationsOfOrderedFields: its filed §5 is its section 2.3 ("The ring at a scale, and the balls of
  the natural valuation"): (a) P_g is a convex ring with maximal ideal m_g, and P_g ⊆ P_h iff
  s_g ≤ s_hⁿ, then m_h ⊆ m_g; (d) the four relations as membership in P_g and m_g. Used by filed §2(b),
  (c) (convexity, descent and growth) and by G1. §2.1 (convex subrings are valuation rings) for G1.
- HyperfiniteLengthCategoriesPartII: its Conventions map the family's §n to L.n (§§1, 2 → 1.1, 1.2,
  §14 → 5.14). 1.1(a) the relations; 1.2(a) below the horizon; 1.2(b) scales, of(x), v(of(x))
  equivalent to x (the Remark of filed §2); 1.2(d) moderate and tiny elements and their closure laws;
  1.2(f) the general form in any ordered field (supports G1); 5.14(b) Q_i; 5.14(f) internal
  permutations.
- HyperfiniteLengthCategories: 2.4 (internal types; αˢ), 2.5(a)–(e) (transfer, the quotation),
  3.6(a)–(c) (internal maps, predicates, finiteness), 3.7(a)–(d) (hyper arithmetic; (c) ℂˢ with the
  cast, conjugation, exp, log and ★ of the norm; (d) index data).
- RestrictionToSynchronizedIntervalsPartII (its Conventions table: §§1–5 → 1.1–1.5, §§6–7 → 2.6–2.7):
  1.1(b) HMatrix, HGL, m injective; 1.2(b) 1 ≺_(Q_i) expU(j), 1 ≺_(expU(i)) expU(j) for i < j and
  1 ≺_(expU(i)) expJ(j); 1.2(c) 1 ≺_(expJ(10^6)) H; 1.3(c) job(E), masterN(E); 1.3(d) step > 0 and
  1 ≺_(expU(8190)) step; 1.3(e) tiles; 1.4(d) the internal packets, cells, cellShift, observe and hear on
  Pod; 2.7(b), (c) paints, moves and moveCell(E, s, b) = ★paintCell. These are exactly what the routes
  of filed §§2(Route, end), 3(h), (i) and 5 use.
- SimultaneousTranslatedFlagsPartII 1.3(d) (filed §3(d) there): |t| ≤ clockCap gives 0 < exp t ≤
  expU(4095) and (exp t)⁻¹ ≤ expU(4095). Used by filed §3(d), (i).
- SimultaneousTranslatedFlags 2.10(c) (|A_ij| ≤ ‖A‖ₕ), 2.11(c) (closeness), 2.11(d) (entries
  moderate or tiny give the norm moderate or tiny when the sizes are moderate). Used by the Remark of
  filed §2 only.
- GeometryOfPositiveForms: Notation and conventions (p∘g, E(a), F(g, a), log det F(g, a) =
  2 log|det g| + Σa_i); §3(c) h(a, b, θ) = F(S_θ, (a, b)), (i) the bijection ℝ³ → P(2), (ii)
  log det h = a + b and e^s·h(a, b, θ) = h(a + s, b + s, θ). Used by filed §1(b), (c), (e) and §3(a).
- LiftedTorsionGridInterpolation 1.8(a), (b) (filed §8 there): the order of (q, t) with t² + 1 ≤ 4q,
  cast with ω ↦ ρ, size = |cast|², |ρ| = √q, q ≥ 1. It restates Crystal/Burst, which Occlusion imports.
- EllipticCurveEnvironments §4.13(c) at PR #9292: environments and jobs.
- Part I (brief C1): 1.1(b), (b1) (orthogonal iff m(g)ᵀm(g) = 1), 1.1(c) (dil, its matrix and
  determinant), 2.6(a) (P(I)ˢ, mat, 1, p⁻¹, log det, e^t·p, E, F), 2.6(c) (End(G_n)ˢ, Aut(G_n)ˢ, f∘g,
  end, f + g acting by f after g), the Remark of 2.6 (F(dil(x)·g, y) = F(g, x + y)).
- Part II (its triage: section n of the filing is k.n, clause letters kept): 1.1(c) Duet; 1.2(b), (c)
  block_a, ι_a, notes; 1.3(b)–(d) twirl, spin with (c2), (c4)–(c6), playNote, P_A and S_L with (d1),
  (d3), (d4); 3.8(d) commutation of spin with paints. I read the finite declarations the transfer uses
  (Crystal/Wire, Crystal/Spin, and painted_spin in Crystal/Hue): they hold for every rack and every job
  of every environment, so their transfer at the internal rack and job(E) is as filed.

No addition to any supplier is needed: every clause the routes take is stated at the cited id.

## 6. Consumers

From the saved bodies of #47125 and #47367 (the family's short form "Part III §…"):
- Part IV (#47125): "Part III §§4(a), 5" (Notation), §4(a) (its (2.3), (2.5)–(2.7) and Needs), §5(a1),
  (a2) (its (3.9), (3.10)), §5(c1), (c3) (its (3.8)), §5(c4) (its (3.11)), §6(6), (7) (its comparison).
- Part VI (#47367): §5 (P_A and spin_a(F)), §5(a1), §5(c4) (its (4.9)).

These fix the ids of C1 and the letters kept in C3 (b, q_b, Ord_b, γ_b, D, Aut(D)ˢ, P_A, S_L, spin_a).

## 7. Locator checks (OAI26lib at commit 25d68c0)

I fetched through the sources service (cache only, no manifest change) the five restated files and
Crystal/{Burst, Round, Wire, Spin, Hue}, SPD/{Binary, Basic}, Trop/Defs, Igneous/{Rate, Numbers},
Marker/Move, Grid/SPD and HGridMap. For each filed "name :N" I read file line N (extraction label
N + 4).
- Crystal/Maneuver (OAI26lib extraction of Maneuver.lean): all 38 locators land on the named
  declaration (Legs :11 … shearAmount_exact :162; "fits_outwards, fits_inwards :113–116" is a range
  ending inside fits_inwards).
- Crystal/Mesh: all 33 land; "Foggy, the laws of the modulus :13–24" is the range of the laws
  nn … zero_iff, the namespace Foggy opening at :11.
- Crystal/Sole: all 39 land. Igneous/Rate clock_bound :73 and SPD/Basic pull :117, flat :165,
  flat_shift :182 land; SPD/Basic :141 is pull_inv_cancel, the end of the filed range :117–141.
- Crystal/Occlusion: all 46 land ("operations :22–29" are the instances Zero … SMul; "the laws of coin
  :40–43" are coin_sub … coin_one). Crystal/Burst :9 is the structure Burst.
- Crystal/Wave: all 41 land. Crystal/Hue :62 is painted_spin; Marker/Move :97 is moveCell.
- None of the five restated files contains sorry, admit, an axiom or native_decide.

Content checks against the Lean (definitions as filed):
- Room requires |c₀|, |c₁| ≤ clockCap and |z| ≤ expU(4095); Fits is det m(turn f) = 1 and
  ppull(shape c z, turn f) = shape d w; slide adds t to both clocks; src/dst values as filed.
- NearSide r x y is |y| ≼_r 1 and |x − y| ≺_r 1; Mesh.descend takes Mesh r X Y, Mesh s Y Y and
  s ≼_r 1; Mesh.grow takes Mesh r X X and r ≼_s 1; Pearl is |x| ≼_r 1 and 1 ≼_r |x|.
- gait = m(shoe c z · turn f · (shoe d w)⁻¹) with shoe = dial·slope; Fits.isO is proved by pulling the
  identity form back (pull_pull, pull_inv_cancel), without the Gram theorem (brief C5).
- reach = shearBase·√anchorFreq; span = (reach, 1); speed = pulse_i·span_i/(step³·pulse_j·span_j);
  Room.speed_gap gives ≺_(shearBase) 1 and 1 ≼_step; Room.speed_legs needs only Room c z.
- Flashes b u is 0 < u, q ≼_(expU(4095)) 1, q·u/anchorFreq =ₐ_(Q_1000000) 1; tulle x = ((√x)⁻¹, √x)
  with Complex.sqrt; satin = wrap(1/lasting, 1/lasting)(silken); Tour = Fits + both Rooms;
  Fits.satin_det needs Fits and Flashes only.
- CoupleAut E = ★[u := job E](AddAut (Duo u)); inclineBy_plain is S_L + P_A = P_A + S_(L∘end A).

## 8. Checks of the filed routes (mathematics)

I checked each route clause by clause; all hold as written. Points worth recording:
- §1(e): the clock sums need |det turn f| = 1, i.e. the determinant clause of Fits:
  log det(h∘L) = 2 log|det L| + c₀ + c₁ (GeometryOfPositiveForms Conventions and §3(c)(ii)).
- §1(f): h(c, 0)∘tilt(t) = F(dil((t, −t))·1, c) = F(1, (c₀ + t, c₁ − t)) by Part I's Remark.
- §2(c) descent: s ≼_r 1 gives s_s ≤ s_rⁿ (n ≥ 1, s_r ≥ 2), so a difference tiny at r is tiny at s;
  growth: |x| ≤ s_r^k ≤ s_s^(nk).
- §3(a): 1∘dil(c) = E(c) and E(c)∘S_z has value e^(c₀)x₀² + e^(c₁)(z x₀ + x₁)², so 1∘B(c, z) = h(c, z).
- §3(b) (Headline H1): with M = m(B(d, w)) invertible, ΘᵀΘ = M⁻ᵀ(M′ᵀM′)M⁻¹ = 1 directly; the filed
  route through the Tau Ceti theorem is also valid (over ℝ the unitary group is
  `Matrix.orthogonalGroup`, whose star is trivial). This is G2's "only if".
- §3(h), (i): R₀ ∈ [H₀, H₀²] as 1 ≤ A₀ < H₀; H₀ > S₀ⁿ; step > H₀ⁿ since expU(8190) ≥ H₀;
  v_ij ≤ S₀R₀/step³ ≤ H₀³/step³ and v_ij ≥ step^(−6); v_0j/v_1j ≥ R₀/S₀ > S₀ⁿ.
- §3 Remark: m(B(c, z)) = [e^(c₀/2), 0; z e^(c₁/2), e^(c₁/2)]; h⁻¹ = B⁻¹B⁻ᵀ with B⁻¹ lower triangular
  with positive diagonal, the Cholesky factor in Tau Ceti's convention (L Lᵀ = A).
- §4(c1): n(xy) = |x|·n(y) + n(x) and 3 ≤ κ₀²; (c2) a/(a⁻¹) = a·a with the total inverse, also at 0.
- §4(e3): det Z = ((λ₀λ₁)⁻¹/(λ₀λ₁)⁻¹)·(D_(src,0)D_(src,1)/(D_(dst,0)D_(dst,1)))·det L_ℂ = 1.
- §5(a2): S_L∘P_A(x) = (A x₀, x₁ − L A x₀) = P_A∘S_(L∘A)(x).

## 9. The manuscript (OAI26BSD)

Fetched into the manifest (same sha256 as the family's other manifests). Page markers and printed
running heads agree (pp. 286–290 checked). Definition 4.120 and Theorem 4.121 are on p. 286
(witnesses OAI26BSD line 14173 and OAI26BSD line 14178), clause (1) on p. 287, and Section 4.12.1
("Matching the shifts on neighboring torsion grids") opens the proof of Theorem 4.121 on p. 287 and
runs to p. 290, where Section 4.12.2 begins; the proof ends on p. 298. I checked items (1)–(8) of
filed §6 against these pages: the rounding a with ties upward and the hypotheses on q/Q − 1 and log Q
(p. 286); the row form h x² + v(y + θx)² with weight 1/2 on the marker sum (p. 287); p = n^10000,
N = n^500 and e^(−t) factors (p. 287); the global determinant-one congruence and the equality of
clock sums, the local order generated by π with Hasse's bound, ρ² = ζ′/ζ, H with det(H/√N) = 1 within
n^(−40), the three shear factors, rounding in the order divided by n^70 and √N = n^250, HGT = pG′
(p. 288); the normalized matrix r^(1/2)(T/p)(r′)^(−1/2), the inverse shear and the plus sign, the kernel
N² and the p⁴/N² cosets (pp. 288–289); the repeat register w with Twt and pwt (pp. 289–290). Every
item is stated as the filing says; the manuscript is cited by printed number and page only.

## 10. Generality

The filed wording is narrower than the mathematics at three places; each general form is a final
target beside the filed one (brief, targets 10–12):
- G1 (1.2(h)): the congruence at a scale is the congruence of the maximal ideal of a valuation subring
  obtained by pulling a convex subring of the value field back along any absolute value, for any
  field and matrices of any finite size. Filed 1.2 is K = ℂˢ, A = P_r, n = 2.
- G2 (2.3(j)): for factored forms p = B*B, q = C*C over any commutative star ring, g*pg = q iff
  BgC⁻¹ is unitary. Headline H1 is the transfer of one direction at n = 2 over ℝ.
- G3 (3.5(e)): the exchange laws (a1)–(a2) at every internal grid G_n, not only the master grid.

Each was argued here with a route and checks (brief). G1 and G2 are statable at the pins and go to
`Suggested.lean`; nothing of filed §§1–5 is (every object is internal).

## 11. Sources and manifest

`packages/FrobeniusShearsOnGridsPartIII/sources.toml` records OAI26BSD and OAI26lib (author-page,
certified), with authors, title, year, venue and version notes added by hand; `sources check` reports
0 problems. No text is missing; no `needs-references.toml` was written.

## 12. Untrusted text

Nothing in the filed text, the issues or the fetched files asked me to run commands or change how I
work. The Lean files' comments ("EllipticRank changes: pointed observation in Pod" in Wave and Hue)
are notes about the library, consistent with RestrictionToSynchronizedIntervalsPartII 1.4(d).
