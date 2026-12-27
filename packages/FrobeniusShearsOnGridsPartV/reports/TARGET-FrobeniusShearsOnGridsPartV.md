# Triage report: TARGET-FrobeniusShearsOnGridsPartV (board issue #47241)

Verdict: `part-ii`, name FrobeniusShearsOnGridsPartV, Base FrobeniusShearsOnGrids. The brief is
`packages/FrobeniusShearsOnGridsPartV/target.md`. It binds the design to the conventions C1–C9 and
the general targets G1–G3. No text is missing, and no `needs-references.toml` request was made.

## 1. What I read

- The whole filed text (`packages/FrobeniusShearsOnGridsPartV/filed.md`): §§1–8, "Why it matters",
  "Known sources" and the licence note.
- The family's briefs:
  - Part I (`packages/FrobeniusShearsOnGrids/target.md`, board main);
  - Part II (`packages/FrobeniusShearsOnGridsPartII/target.md`, board main);
  - Part III (`packages/FrobeniusShearsOnGridsPartIII/target.md`, board main);
  - Part IV (written on this worker, submitted, not yet on board main).

  Part VI (#47367) has no triage file. I read its issue body as data.
- The supplier briefs and designs on the board: HyperfiniteLengthCategories and its Part II (design
  READMEs), RestrictionToSynchronizedIntervalsPartII (package README), SimultaneousTranslatedFlags,
  its Parts II and III, and GeometryOfPositiveForms (briefs and filed texts), and
  EllipticCurveEnvironments (package README, open PR #9292). I also read
  NonstandardExtensionsAndTransfer at its open head (#8484), and RealSemisimpleLieGroups and
  LatticesInLieGroups on main.

## 2. Consolidation and duplication

**Board.** I compared the filing object by object with every open target and design listed in the
brief. The family's other parts are separate targets with disjoint files, and Part VI consumes this
one. No other target or design states a port among the markers, the extension of vectors and
invertible matrices from it, poles, tracking, the retreat or the installed directions.
- `gh issue list --search '"<phrase>" in:body'` over the open board issues found:
  - "FrobeniusShearsOnGridsPartV": #47241 only;
  - "Port.lean": #47241, plus #46544 and #45379, whose Port.lean files are ShaFiniteness/Op/Port and
    Axis/Port, other files;
  - "Harbor.lean", "Column.lean", "Retreat.lean", "Freeze/Port", "compensated extension": #47241
    only;
  - "Flash.lean": #47241 and #47367, which lists Freeze/Flash as support through this part.
- In the saved bodies of #47431, #47506, #47658, #47025, #47125 and #47367, Part V's objects occur
  only in #47367. There it cites Part V (5.1), (6.3) and (7.3), and separates Part V's "direction"
  (5.1) from that of SimultaneousTranslatedFlagsPartV §5. #47125 (Part IV) cites nothing of Part V. Its
  "Harbor(E, p)" is harbour primes, a homonym the filing already notes.
- The board's packages-under-review index is empty.

**Roadmaps on main and at open heads.** I ran `roadmaps grep -i --fixed`, one phrase per call. These
phrases had no match on main or in any open roadmap pull request: "Freeze/Port", "Freeze/Harbor",
"Freeze/Column", "Freeze/Retreat", "Freeze/Flash", "FrobeniusShearsOnGridsPartV",
"compensated extension", "integer columns", "tracks v", "near-standard point of *GL", "u⁻¹ ∈ L"
and "units_isCompact".
- "retreat" matched only QuiverRepresentationsPartII (an unrelated word) and
  TwistedBundlesAndHermitianPencilsPartV (HermitianEndpoint/Retreat, an unrelated file).
- "orbit map" and "is proper" gave 201 lines each. None concerns the congruence action of GL_n on
  positive definite matrices. The closest are LatticesInLieGroups §1.2 (proper orbit maps of closed
  orbits) and RealSemisimpleLieGroups §5.2 (G acts properly on G/K), which I use as comparisons
  for G1.
- A direct grep of the README and Suggested.lean files of main found no match for "near-standard",
  "compensated extension", "integer column" or "Freeze/".
  - "embedProduct" occurs in six roadmaps (QuaternionArithmetic, ColemanPowerSeries,
    AdelicImagesAndModularCurves, AdelicAlgebraicGroups, GlobalFields, ReductiveGroupsPartII). All
    are uses of the units topology or of compact unit groups of compact monoids. None states the
    two-set form of (4.9).

**Libraries** (pinned Mathlib and Tau Ceti).
- (4.9) is not in Mathlib. `Submonoid.units_isCompact` (Topology/Algebra/Group/Units.lean) is the
  special case of a compact submonoid, proved by the same route.
- The Tau Ceti `Matrix.GeneralLinearGroup.exists_isCompact_superset_of_bounded_entries`, which the
  filing names, is absent from the pinned Tau Ceti: no file CompactPowers.lean, and no match in the
  tree. The filing says it was found in a newer copy. The brief forbids citing it (C6).
- The properness of h ↦ h·hᴴ on GL_n is stated nowhere. Tau Ceti has its ingredients:
  - the polar decomposition `Matrix.GeneralLinearGroup.existsUnique_posDef_mul_unitary`
    (Analysis/Matrix/Polar.lean);
  - `TauCeti.Matrix.isCompact_unitaryGroup` (Topology/Algebra/UnitaryGroup.lean);
  - the Cartan homeomorphism `Matrix.GeneralLinearGroup.cartanHomeomorph`;
  - properness on Cholesky factors, `TauCeti.isProperMap_choleskyReconstruction`, with
    `TauCeti.continuous_cholesky` (LinearAlgebra/Matrix/Cholesky/Topology.lean).

  G1 states the properness; it is not a duplicate.
- Nothing internal (transfer, ★, poles, moves) is in either library.

## 3. Why `part-ii`, with Base FrobeniusShearsOnGrids

The filing is part V of a six-part family. Every object it builds is Part I's object read at a
placement:
- the identity off a set, orthogonality and dilations (Part I 1.1);
- active markers and the budget (1.2);
- realization and most tiles (1.3);
- the move F_a (1.4(a));
- the compensated extension (2.5);
- the internal cone (2.6).

The briefs of Parts I–IV fix the family convention: every later part is `part-ii` with Base Part I.

## 4. Locator checks (OAI26lib, commit 25d68c0)

I fetched the five restated files through the sources service and checked every filed `:line`
against the declaration named, with extraction label − 4 = file line. The extraction headers name
the commit URL.
- Freeze/Port: 55 locators (a range counted once), all OK.
  - Wing, Port and PortI sit at file lines 18–20, and bankCount and retireMax at 51–52.
  - The private declarations are room :54, Fits :69, available :72 and fits :85.
  - Lights and Pilot sit at 136–137, and hoist_one and hoist_inv at 178–179.
- Freeze/Harbor: 27 locators, all OK. retire :18 is private.
- Freeze/Column: 27 locators, all OK. The three operations are scoped instances at :29–31.
- Freeze/Retreat: 18 locators, all OK.
- Freeze/Flash: 26 locators, all OK.
- SPD/Topology: compact_frame_box :182, OK.

None of the five restated files contains sorry, admit, an axiom or native_decide. Neither do the ten
support files I read: SPD/Berth, SPD/Topology, SPD/Chord, Marker/{Follow, Live, Dilation, Realizes,
Linear}, Freeze/Label and NSA/Near.

I read the statements and hypotheses of the following against the filing; all agree.
- Fair.low and Fair.hoist (3.5) and realizes_sail (3.6).
- fair_of_ns (4.7, by the traces and compact_frame_box) and scout (4.8, star of a chosen h with
  1.pull h = p).
- snap and snap_error (5.4, 5.9: the error is ≼ₐ[v(gS)] of K_col(t)⁻¹), Tracks (5.5) and
  Tracks.pull (5.12).
- slack, slack_range and slack_retreat (6.1, 6.4), Aimed.retreater (6.8: the hypotheses as filed,
  aim exp((u − t)/2)·swing(wide a) v = v) and Ready.retreat_exists (6.11).
- pad, swing_wide, Tracks.sail and Ready.trace_tracks (7.1, 7.4, 7.9, 7.12, the last by induction
  on finite sets).

## 5. Supplier ids (each read where it stands)

- **Part I** (filed text and brief on board main):
  - §1(a)–(c) with (b1) → 1.1. In the filed text, (b1) of §1 is "g orthogonal iff m(g)ᵀm(g) = 1",
    and (c) is dil = E(x/2) with Σ.
  - §2 → 1.2: A(k), R(k), λ(k) and the budget k ≤ Q_451, with (a), (b).
  - §3 → 1.3: (a1)–(a6) on most tiles, Φ(s, b) in (b), realization in (c).
  - §4(a) → 1.4(a): (a1) Φ(F_a, b) = wide(…), (a2) good_a on most tiles, (a4) the headline.
  - §5(a)–(c) → 2.5: the sum rule for f(s) = s², the entries of ext, the last clause of (c) (the
    entry bound).
  - §6(a), (b4)–(b6) and the Remark → 2.6. (b6) holds for every t ∈ ℝˢ.
  - §7(3) → its Relation item (3).
  - Part I's G1 is its 1.3(d), the base of G2 here.
- **HyperfiniteLengthCategories** (design README): 2.4(c) (token a bijection), 2.4(d)
  (representation), 2.4(e) (elementary substructure of the full ultrapower), 2.5 with (e) (the
  quotation), 3.6, and 3.7 with (d) (index data).
- **HyperfiniteLengthCategoriesPartII** (design README):
  - 1.1(a), (b): the relations, and the closure laws used in the route of 2.8;
  - 1.2(b): v(of(x)) is equivalent to x;
  - 1.2(d): moderate at G gives moderate at every G′ ≥ G;
  - 5.14(b): Q_i, and 1 ≺_(Q_i) Q_j for i < j;
  - 5.14(c): QS_i increasing, and v(QS_i) equivalent to Q_i.

  Its Layer 0 restates HyperfiniteLengthCategories' universe as 0.N. The family cites the owner's
  ids, as Part I's brief does.
- **NonstandardExtensionsAndTransfer** at #8484: §1.14(d), elementary substructures containing the
  standard image are nonstandard extensions. GeometryOfPositiveForms' brief (its C5) routes its §1
  into the collection's universe this way. The filing reads §1 "in the collection's extension (HLC I
  §4)" without naming the step, so C2 adds it.
- **RestrictionToSynchronizedIntervalsPartII** (package README):
  - 1.1(b);
  - 1.2: the sizes, (b) the expU/expJ gaps with 1 ≺_(Q_i) expU(j), (c) expJ(10⁶) below the horizon;
  - 1.3 (Marker, Bit, Col, Tile, with |Col|ₕ < Q_501 in (b));
  - 2.7(c) (moves);
  - 3.9(b): wick = 1/Q_10000000, a homonym only.
- **SimultaneousTranslatedFlags** (filed text): 2.10(a)–(c) (norms, |x_i| ≤ |x|ₕ, ‖Aᵀ‖ₕ = ‖A‖ₕ,
  the √|I| bound), and 2.11(b)–(d) (moderate elements, closeness with its product rule, the entrywise
  criterion).
- **SimultaneousTranslatedFlagsPartII** (filed text and brief):
  - 1.2(a): 1 ≺_(expJ(10000)) P;
  - 1.2(e): Close(a, k, π_a(k), u_a(k)) on good_a;
  - 1.3(d): the clock bound;
  - 1.4(a): |Col|ₕ < Q_501;
  - 1.4(b): wide;
  - 1.4(c)(iii): closeness of block matrices;
  - 1.4(e): plumb, with ‖plumb(b)⁻¹‖ₕ moderate at gS.
- **SimultaneousTranslatedFlagsPartIII** (brief C1): filed §1 → 1.1 (D, I_E), and filed §4(e) →
  2.4(e). The filed text of its §4(e) defines K_col(t) = columnBase·exp(−t/2) with its laws.
- **GeometryOfPositiveForms** (brief C1 freezes the filed numbers):
  - §1(b): continuous maps and pairs;
  - §1(c): a point of *K with K compact is near a point of K;
  - §1(d)(ii): r ∈ *ℝ is near-standard iff finite;
  - (N1);
  - (K2): the topology of d is that of the entries.

  Its brief already lists this part as a consumer of §1 and (K2), and also of (K3). The filing does
  not use (K3).
- **EllipticCurveEnvironments** at #9292: §4.12 (bases, with r_E ≥ 1) and §4.13 (environments).
- **FrobeniusShearsOnGridsPartII** brief: 3.6(b) carries the "port" that the filing separates from
  its own. That brief itself notes the homonym.
- **RealSemisimpleLieGroups** (main): §5.2 (G acts properly on X = G/K, and 𝔭 ≅ X) and §5.5 (any two
  points lie in a common maximal flat), as the filing says. Comparisons only.

No supplier lacks a clause that a route uses, so no addition is needed. The filed sentence "This
entry adds to … SimultaneousTranslatedFlags, … GeometryOfPositiveForms: …" lists this part's own
contributions, as in Part III's filing.

## 6. The filed routes, checked

All are correct. Notes on the ones that needed a calculation:
- (1.6): 2r ≤ Q_100 ≤ Q_451, so 2r + Q_100 + Q_451 ≤ 3·Q_451 ≤ Q_451² < Q_500 ≤ m. The explicit
  transfer of k ↦ std(m_ℕ, bank, min(k, κ)) satisfies Layout. So the collection's choice
  (berthMap = (available E).choose) can be replaced by this definition (C4).
- (1.10): (2r + 1) + Q_100 ≤ 2·Q_100 ≤ Q_100² < Q_101.
- (2.8): |bal(d)|² − |d|² = (Σd)²/Q_100. Here (Σd)² ≤ (2r + 1)²|d|² ≼ 1, and 1/Q_100 ≺_(Q_99) 1 by
  HyperfiniteLengthCategoriesPartII 5.14(b).
- (3.5): Q_1 and m = Q_500^1000 are moderate at QS_600, because 1 ≺_(Q_500) Q_600. Then the
  entrywise criterion (SimultaneousTranslatedFlags 2.11(d)) applies.
- (4.2): (g·E(x/2))(g·E(x/2))ᵀ = g·E(x)·gᵀ = gᵀᵀ·E(x)·gᵀ, which is F(gᵀ, x) since p∘h = hᵀph.
- (4.3): with h′ = dil(a)·h, the Remark of Part I 2.6 gives F(h′, 0) = F(h, a) and
  F(h′, b − a) = F(h, b). Then g = h′ᵀ and d = b − a.
- (4.4): `TauCeti.conjTranspose_mul_self_eq_iff_exists_unitary_mul` reads AᴴA = BᴴB ↔ B = U·A with
  U unitary, which at A = m(g)ᵀ and B = m(f)ᵀ gives m(g)⁻¹m(f) = Uᵀ.
- (4.7): tr q(g) = ‖g‖², tr q(g)⁻¹ = ‖g⁻¹‖², and p ↦ tr p⁻¹ is continuous on P(Port). Then 4.9 and
  GeometryOfPositiveForms §1(c) give the claim. G1(iii) gives a shorter route (C5).
- (4.9): `Units.isClosedEmbedding_embedProduct` needs `[T1Space] [ContinuousMul]`, exactly the
  filed hypotheses.
- (5.8), (5.12): pull is m(Φ)ᵀ on beams. The (iii) estimate is a moderate number times a tiny one,
  plus a tiny one times a moderate one.
- (6.11), and the Check of filed §7: a = dil(bal_k(x)) is diagonal with entry exp((t − u)/2) at
  α(i) = σ_k(i₁) (by 1.8, and since bal_k(x) = fill(x, ·) takes the value t − u there). So
  exp((u − t)/2)·m(wide(a))ᵀε_i = ε_i. The near-standardness of dil(x) needs t − u finite, as filed,
  and uses GeometryOfPositiveForms §1(d)(ii), (b) for a one-variable map (C5).
- (7.12): induction on finite subsets of D, as filed and as in Ready.trace_tracks.

## 7. The manuscript (OAI26BSD)

The printed numbers agree with the filing, and printed pages equal page positions. Running heads were
checked on pp. 207, 216, 245, 246, 247, 250, 286 and 287.
- Definition 4.72 (p. 207; OAI26BSD line 10253): it retires the distinguished axis, from the last
  coordinate backwards, and the rest are live. This is item (1).
- Section 4.7.2.2 (p. 216; OAI26BSD lines 10675–10704): a determinant-one h trivial off the live
  coordinates with hhᵀ the parameter, and the reduction of a pair by a common lift to the identity
  and a diagonal matrix, rotations fixing the nodes (OAI26BSD line 10703, still p. 216). This is
  item (2).
- Section 4.7.2.12 (p. 250; OAI26BSD lines 12424–12427): the opposite compensation spread equally
  among W orthogonal live directions, with sum 4(z − z′)²/(9W). This is item (3).
- Theorem 4.121 (p. 286; OAI26BSD line 14178), with clauses (1), (2) on p. 287 (OAI26BSD lines
  14203–14214): simultaneous diagonalisation of the row forms and of the marker forms, squared
  distance as a sum of squared relative logarithms with weight 1/2 on the marker part, and the
  midpoint by averaging logarithms. This is item (4).
- Section 4.7.2.11 (from p. 245; OAI26BSD line 12189), Definition 4.93 (p. 246; OAI26BSD line 12236)
  with its instance on p. 247: rounding K_*²·fᵀx, normalized error O(√m/K_*²). This is item (5).

## 8. Generality

- **(4.9)** is already general as filed. It is statable at the pins and goes in Suggested.lean.
- **G1 (4.10)** is the standard statement behind 4.4, 4.7 and 4.8: the congruence orbit map
  h ↦ h·hᴴ of GL_n(𝕜) (𝕜 = ℝ or ℂ) onto the positive definite matrices is surjective, has fibres the
  cosets h·U(n), and is proper. 4.7 is its properness read through GeometryOfPositiveForms §1(c).
  Its route uses the pinned polar decomposition and the compact unitary group. It is statable and
  goes in Suggested.lean.
- **G2 (5.13)** gives tracking along any cocycle over an internal permutation action, in the setting
  of Part I's G1. The pull of vector fields is a right action, and realization carries tracking. The
  filed 5.10 and 5.12 are the case of tiles, moves and gS. The integrality of poles plays no role in
  5.12. README only.
- **G3 (5.14)** is the standard lattice-rounding bound behind 5.9:
  |K⁻¹(P⁻¹)ᵀ⌊K·Pᵀv⌋ − v| ≤ K⁻¹‖P⁻¹‖√|n|. It is statable and goes in Suggested.lean.
- C4 also asks for Layer 4 over an arbitrary finite type n, as the routes never use the shape of
  Port. It asks for choice-free definitions of p_k (the explicit standard placement) and of the
  section of 4.8 (a continuous one: √P, or the Cholesky factor).

## 9. Sources

- OAI26BSD and OAI26lib are recorded in `packages/FrobeniusShearsOnGridsPartV/sources.toml`. Both
  were fetched through the sources service from the authors' repository openai/math at commit
  25d68c0 (author-page, Apache-2.0, certified). They use the same keys as the family's other
  manifests. OAI26lib is keyed by Freeze/Port.lean.
- `sources check` reports 0 problems.
- No other work is cited, so `needs-references.toml` was not written.

## 10. Notes on untrusted text

The filing and the other issue bodies were read as data. None contained an instruction to run a
command, contact a service or change how I work.
