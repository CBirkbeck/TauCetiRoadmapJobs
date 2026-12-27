Verdict: design
Name: FrobeniusShearsOnGrids
Base: none
Owner: none

# Frobenius shears on grids, Part I: moves realizing moderate marker changes of determinant ±1 and moderate block shears on most tiles, the compensated extension over a reserve, and the internal transfers of positive forms and of the maps of torsion grids

Filed as board issue #46661. The filed text (`packages/FrobeniusShearsOnGrids/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design to
the corrections and conventions C1–C9 and to the general targets G1–G3 below. The report
(`reports/TARGET-FrobeniusShearsOnGrids.md`) records the searches, the locator checks and the
clause-by-clause checks of the filed routes. The filed routes check out: no filed statement is false
as written.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | this roadmap | target #46661 |
| II | FrobeniusShearsOnGridsPartII | target #46788, available; no triage file |
| III | FrobeniusShearsOnGridsPartIII | target #46995, available; no triage file |
| IV | FrobeniusShearsOnGridsPartIV | target #47125, available; no triage file |
| V | FrobeniusShearsOnGridsPartV | target #47241, available; no triage file |
| VI | FrobeniusShearsOnGridsPartVI | target #47367, available; no triage file |

**Why `design`.** This entry opens a new six-part roadmap and continues no existing one. Its objects
are new:
- the elements of an internal general linear group that are the identity off an internal predicate,
  internal orthogonal elements with their bounds, dilations E(x/2) and permutation elements with
  their exchange rule (§1);
- active and retired markers with exact counts (§2);
- the property of holding on most tiles, the matrix of a move in tile coordinates, and the relation
  "s realizes g", closed under products and inverses (§3);
- the move that follows a marker change through the frames, and the rounding move of a block shear,
  with their realization theorems (§4);
- the compensated extension of an invertible real matrix over a reserve, a homomorphism into the
  matrices of determinant ±1 (§5);
- the internal cone P(I)ˢ with its transferred geometry, and the internal endomorphisms and
  automorphisms of the torsion grids (§6).

It builds on HyperfiniteLengthCategories and its Part II, RestrictionToSynchronizedIntervalsPartII,
SimultaneousTranslatedFlags and its Part II, GeometryOfPositiveForms and EllipticCurveEnvironments,
and continues none of them in its own direction: SimultaneousTranslatedFlagsPartII's brief already
names this target as a consumer that restates other files. Parts II–VI are separate targets. Each
is later than this part and should be triaged `part-ii` with Base FrobeniusShearsOnGrids (Consumers).

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the 182 open roadmap pull requests and with the pinned Mathlib
and Tau Ceti. The report has the detail.
- *No other filing restates the eight files* (RankCircuits/Marker/{Linear, Dilation, Live, Realizes,
  Follow}, SPD/Berth, Grid/SPD, HGridMap). In the open board issues they occur only in the "cited as
  support, not restated" lists of consumers (PresentationsOfRampStates, SmoothedRampStatesPartIII,
  FrobeniusShearsOnGridsPartIII and FrobeniusShearsOnGridsPartV). No roadmap on main or at an open
  head names them, the name of this roadmap, "most tiles", "realizes wide" or "compensated extension".
- *Seven open targets cite this part by filed id* (Consumers). None restates a clause of it.
- *Neighbours, not overlaps.*
  - SimultaneousTranslatedFlagsPartII 1.2 and 1.4 (brief on board main; DESIGN #47953) own the
    frames of the rack with π_a, good_a, u_a and their estimates, and the block triangular matrices
    on the columns with wide, bitPlumb and plumb. §§3–4 here turn these into the realization
    relation and into moves.
  - RestrictionToSynchronizedIntervalsPartII 2.6 and 2.7(c) (board package) own payloads, paints,
    moves and the laws of moveMat. §3(b) here reads a move in tile coordinates.
  - GeometryOfPositiveForms (brief on board main; DESIGN #47315) owns P(n), E(a), F(g, a), d, c_t,
    (N1), (K1)–(K3) in its Conventions. §6 here transfers them to internal index types. Its §6(g)
    treats near-standard points of the hyper-extension of a cone of standard size, not internal index
    types.
  - PresentationsOfRampStates (#47431) states plane rotations, transvections and a move realizing a
    small transvection. It applies §§1–4 here and restates other files.
- *Libraries.*
  - Mathlib has the orthogonal group (`Matrix.orthogonalGroup`, `Matrix.mem_orthogonalGroup_iff'`),
    the entry bound for unitary matrices (`entry_norm_bound_of_unitary`), permutation matrices
    (`Matrix.permMatrixHom`, `Matrix.transpose_permMatrix`, `Matrix.permMatrix_mulVec`), block
    matrices with products and determinants, the reindexing of general linear groups
    (`Matrix.GeneralLinearGroup.reindex`), floors, and additive automorphisms (`AddAut`, written
    additively at the pin: `AddAut.add_apply` is composition).
  - Tau Ceti has `TauCeti.diagGL`, `TauCeti.permutationGL`, `Matrix.permMatrixHom_mul_apply`,
    extension by the identity along an embedding (`Function.Embedding.extendGL` with
    `Function.Embedding.extendGL_apply_eq_iff` and `Function.Embedding.det_extendGL`), the block
    embeddings (`TauCeti.fromBlocksGL`, `Matrix.upperBlockGL`, `Matrix.upperBlockGL_inv`), the
    matrix exponential on Hermitian matrices (`Matrix.hermitianExpDiffeomorph`, `Matrix.posDefOpens`),
    the affine-invariant distance (`Matrix.riemDist` and its laws) and `TauCeti.wgm`.
  - `TauCeti.detOneRescale` multiplies one column of g by (det g)⁻¹. That gives determinant one in the
    same index set but is not a homomorphism; §5's lift is a homomorphism into a larger index set.
    Comparison only.
  - Neither library has anything internal, the realization relation, or the compensated extension.

## Corrections and conventions (binding)

- **C1 — ids.** Seven consumers cite this part by filed §k(x) (Consumers). Number the sections `L.k`
  with the filed number k as minor id, and keep every clause and sub-clause label ((a1)–(a6),
  (b1)–(b6), (c1)–(c4)) and both Remarks.
  - Layer 1 = 1.1–1.4 (filed §§1–4).
  - Layer 2 = 2.5–2.6 (filed §§5–6). The Remark of filed §5(b) stays a labelled Remark in 2.5(b), and
    the Remark of filed §6 a labelled Remark in 2.6: FrobeniusShearsOnGridsPartIII and Part V cite
    "§6, Remark".
  - Filed §7 becomes the section "Relation to the manuscript" after Layer 2, with its items (1)–(5)
    kept: FrobeniusShearsOnGridsPartV cites "§7(3)" and PresentationsOfRampStates "§7(1)–(3)". Say
    there that it is filed §7.
  - The Conventions carry the table "filed §k(x) ↦ L.k(x)" once, and say that "§n(x)" in the family's
    numbering is clause (x) of the section with minor id n.
  - New clauses take the next free letter of their section and are never inserted between filed
    clauses: G3 is 1.2(c), G1 is 1.3(d), G2 is 2.5(d).
  - Name the layers by their mathematics, for example Layer 1 "Changes of marker coordinates
    realized by moves" and Layer 2 "Extension over a reserve; internal positive forms and internal
    maps of torsion grids".
  - Dependencies inside the part: 1.4 needs 1.3; the Remark of 2.6 needs 1.1(c); 1.1, 1.2, 1.3, 2.5
    and the rest of 2.6 need only suppliers. The filed order respects this; keep it.
- **C2 — supplier ids.** The filed text cites its suppliers in the family's §k numbering. Translate
  each citation once, to the ids of the Suppliers table. Every cited id exists there with the content
  the filed routes use (report). Two completions:
  - The filed Notation takes ℝˢ, ℤˢ, ℕˢ and [n] from HyperfiniteLengthCategories §§5–7, but the
    standard internal type αˢ is that roadmap's 2.4 (its §4). Add HyperfiniteLengthCategories 2.4 to
    the needs of 1.1, as SimultaneousTranslatedFlagsPartII's brief does (its C2).
  - "GeometryOfPositiveForms (E(a))", "(Blocks)", "(N1)", "(K1)", "(K3)" and "Distance and geodesics"
    are labelled items of that roadmap's Conventions, frozen by its brief (C1). Cite them by those
    labels, never as numbered sections.
- **C3 — one symbol, one meaning.** The filing reuses letters inside this part and against its
  suppliers. The Conventions rename each clash once, mention the filed letter, and keep the letters
  that consumers cite in the sense used here.
  - *m*: the size m = Q_500^1000 and the homomorphism m : HGL(I, R) → HMatrix(I, I, R) (the same clash
    as SimultaneousTranslatedFlagsPartII's C3). Keep m for the size and write the homomorphism with
    the symbol SimultaneousTranslatedFlags' design uses.
  - *P, p*: a property of tiles and an internal predicate (1.1, 1.3(a)), P = exp(m)
    (SimultaneousTranslatedFlagsPartII 1.2), the cone P(n) and P(I)ˢ with forms p, q (2.6). Rename the
    tile properties and predicates of Layer 1.
  - *k*: an element of HGL(I, ℝ) (1.1), an element of ℕˢ (1.2), an internal integer in zscale(k) (2.6(c)).
  - *s, t*: moves (1.3–1.4), reals (2.5) and elements of ℝˢ (2.6(b)).
  - *b, B*: a tile (1.3–1.4) and a vector of logarithms (2.6(b5)); the reserve B (2.5) and the bend
    block B in the route of 1.3(b5).
  - *R*: the retired markers R(k) (1.2), the entry bound R (2.5(c)) and the ring of G2.
  - *d, D, G, c*: the distance d and the denominator d of G(d) (2.6); D ∈ HMatrix(Marker, Bit, ℝ)
    (1.4(b)); a scale G and the grids G_n, G(d); the casts c and the geodesic c_t.

  Words that clash with suppliers. Keep the filed words, which consumers cite, with one Conventions
  sentence each:
  - *reserve*, the nonempty finite set B of 2.5, is neither the Gram factor reserve(b) of
    SimultaneousTranslatedFlagsPartII 1.5(c) nor the reserve divisor of EllipticCurveEnvironmentsPartVI
    1.1(b). FrobeniusShearsOnGridsPartV uses it in this part's sense.
  - *lift*, the compensated extension of 2.5(c), is not the lift of M1 Theorem 4.63(2) (a permutation
    of frames with integral changes), which item (1) of the Relation to the manuscript discusses.
  - *shear*: the block shear sh(D) = [1, D; 0, 1] of 1.4(b) is neither shear(p, f), Mathlib's
    `Equiv.prodShear` in RestrictionToSynchronizedIntervalsPartII 2.7(d), nor the Frobenius shear of
    M1 Theorem 4.121 in the roadmap's title, which a later part treats.
  - Φ(s, b), the matrix of a move in tile coordinates, is the Lean's `physical`.
    SimultaneousTranslatedFlagsPartII 1.6 has an unrelated physical(x), a weighted integer vector.
    Write Φ, never "physical", outside locators.
  - *close* is closeness at a scale (SimultaneousTranslatedFlags 2.11(c)). The route of 1.4(a4) also
    uses Close(a, k, k′, u) of SimultaneousTranslatedFlagsPartII 1.2; say once which is which.
  - *most tiles* compares the fraction of exceptional tiles with 1 by the relation ≺ relative to the
    element expJ(10000) (HyperfiniteLengthCategoriesPartII 1.1(a)), not at a scale.
- **C4 — the form of the definitions.** The filed Notation says that the collection's definitions
  differ from their owners in form only. The design uses the owners' definitions: E(a) and F(g, a)
  of GeometryOfPositiveForms, the block upper triangular matrices of
  RestrictionToSynchronizedIntervalsPartII 2.6(a) as transferred in SimultaneousTranslatedFlagsPartII
  1.4(b). It then states once, as filed, that dil(x) has the matrix of `TauCeti.diagGL` at the units
  exp(x_i/2), that ext has the matrix of `TauCeti.fromBlocksGL` reindexed by
  `Matrix.GeneralLinearGroup.reindex`, and that sh(D) has the matrix of `Matrix.upperBlockGL`.
- **C5 — the geometry of 2.6.** Use GeometryOfPositiveForms' identifications of its brief (C2):
  c_t(p, q) is `TauCeti.wgm t p q` and d is `Matrix.riemDist`, for real matrices directly. The
  symmetric matrix logarithm of 2.6(a) is the inverse of `Matrix.hermitianExpDiffeomorph` (Tau Ceti)
  on positive definite matrices, read for real matrices as GeometryOfPositiveForms reads `riemDist`.
  It agrees with kᵀ·diag(a)·k at F(k, a) for orthogonal k, as filed. Follow GeometryOfPositiveForms'
  choice of carrier for P(n) (its C9). For finite n, filed 2.6(a)'s "positive definite on finitely
  supported vectors" is Mathlib's `Matrix.PosDef`. Say so once.
- **C6 — locators.**
  - The manuscript (key OAI26BSD) is cited by printed number and page: Theorem 4.63 (p. 198),
    Section 4.7.2.2 (p. 216), Section 4.7.2.11 (from p. 245), Section 4.7.2.12 (p. 250),
    Definition 4.120 and Theorem 4.121 (p. 286), clause (1) of Theorem 4.121 (p. 287). Printed pages
    equal page positions in this file.
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap.
    Cite OAI26lib by folder, file and declaration name in plain type: FixedOff, Turn, turn_iff, dil,
    htotal, reorder, reorder_dil, pool, retired, wick, RetireOK, badRatio, MostTiles, physical,
    Realizes, Realizes.mul, bent, bleed, physical_blocks, follow, realizes_follow, bitShear, paintWish,
    splash, realizes_splash, Berth, fund, fill, balance, glFill, fee, lift, abs_det_lift, HSPD, stdSPD,
    pdist, pchord, pflat, plogm, HGridEnd, HGridAut, gridComp, gridEnd, zscale, and so on.
  - Three cited declarations are `private`: badRatio_pull and badRatio_and (Marker/Realizes, behind
    (a5), (a6)) and unpaint (Marker/Follow). Say so where they are cited.
- **C7 — the comparison with the manuscript.** Filed §7 checks out against M1 (report). Item (1) reads
  Theorem 4.63(2) with its standing choice of m, r and H, and the use of Markov's inequality in
  Section 4.7.2.2. Item (2) reads Section 4.7.2.2. Item (3) reads Sections 4.7.2.11 and 4.7.2.12.
  Item (4) reads Theorem 4.121(1). Item (5) reads Definition 4.120. It stays a comparison in the
  author's words, with the locators of C6 and no status.
- **C8 — status words and Suggested.lean.**
  - Every filed section is "definitions; T1", as filed; the four headlines are T1; the Remarks are
    consequences with their filed routes. G1–G3 are argued here, T1.
  - `Suggested.lean` states 2.5(c), a headline, and G2 (2.5(d)). Both are statable at the pins with
    Mathlib, Tau Ceti and simple definitions:
    - an embedding with a reserve (a structure: an embedding n ↪ N, a Finset of N, its nonemptiness and
      its disjointness from the image);
    - ext, through `Function.Embedding.extendGL` and `TauCeti.diagGL`, or through `TauCeti.fromBlocksGL`
      and `Matrix.GeneralLinearGroup.reindex`;
    - fee and lift.

    Neither needs sorry'd data.
  - The other headlines (1.3(c2), 1.4(a4), 1.4(b6)) and G1, G3 need the internal universe, the rack and
    the frames, which are roadmap definitions far from simple, so they stay in the README. Say so in
    "How to read the build".
- **C9 — boundaries in the Summary.** Say what this part does not state:
  - the internal universe, transfer, index data, scales, Q_i and internal permutations
    (HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII);
  - internal matrices, the named sizes, the rack, payloads and moves (RestrictionToSynchronizedIntervalsPartII);
  - internal norms, moderate elements and closeness (SimultaneousTranslatedFlags);
  - the frames with π_a, good_a, u_a, the block matrices on Col, wide, bitPlumb and plumb
    (SimultaneousTranslatedFlagsPartII);
  - the cone P(n) with its distance, flats and geodesics (GeometryOfPositiveForms;
    OperatorMonotoneFunctionsAndMatrixMeans §§6.1–6.2, 7.1–7.2);
  - the ordinary grids (EllipticCurveEnvironments);
  - the cells, rounding in four factors, binary forms, rounded slants, the shear identity and the pole
    bounds of the later parts.

## Scope

**What this part owns.** Two layers, in the filed order (C1).
1. *Layer 1, changes of marker coordinates realized by moves* (1.1–1.4).
   - 1.1: in HGL(I, ℝ) for an internal type I with index data:
     - the elements that are the identity off an internal predicate, with their closure laws;
     - orthogonal elements (b1)–(b4);
     - dilations dil(x) = E(x/2) with the coordinate sum Σ;
     - permutation elements pm_ℝ(r), with the exchange rule pm_ℝ(r)·dil(x) = dil(m(pm_ℝ(r))x)·pm_ℝ(r).
   - 1.2: active and retired markers A(k), R(k), the last active marker λ(k), the budget k ≤ Q_451,
     (a) and (b); G3 as (c).
   - 1.3: the fraction of exceptional tiles and "most tiles" (a1)–(a6); the matrix Φ(s, b) of a move in
     tile coordinates with its blocks β, μ, (b1)–(b5); the relation "s realizes g", (c1)–(c4) with the
     headline (c2); G1 as (d).
   - 1.4: the move F_a following a marker change, (a1)–(a4) with the headline (a4); the block shear
     sh(D), wish_D(b) and the rounding move rnd(D), (b1)–(b6) with the headline (b6).
2. *Layer 2, extension over a reserve; internal positive forms and internal maps of torsion grids*
   (2.5–2.6).
   - 2.5: an embedding with a reserve, u(t), fill and comp with their sum identities (a); ext(g, t) and
     its laws, with the Remark relating ext(g, 0) to `Function.Embedding.extendGL` (b); fee and lift,
     with the headline (c); G2 as (d).
   - 2.6: P(I)ˢ and the transferred operations of GeometryOfPositiveForms (a); the metric, congruence,
     geodesic and flat laws (b1)–(b8); the Remark F(dil(x)·g, y) = F(g, x + y); End(G_n)ˢ, Aut(G_n)ˢ,
     their evaluations, operations and zscale (c).

**What it does not own** (C9). Everything that the filed "Owned elsewhere" paragraph lists, at the
ids of the Suppliers table.

**Additions to suppliers.** None. The filing asks none, and I checked every object that the routes
take from a supplier: each is stated where the filed text cites it, with the clause letters used
(report: SimultaneousTranslatedFlagsPartII 1.2(a), (d)–(f), 1.4(a)–(e) with (c)(i)–(iv);
SimultaneousTranslatedFlags 2.10(b), (c), 2.11(a)–(d); RestrictionToSynchronizedIntervalsPartII
1.2(b), (d), 1.3(b), (e), 2.6(a), (b), 2.7(c); GeometryOfPositiveForms' "Distance and geodesics" with
congruence invariance, the distance between geodesic points and c_t on a common flat).

## Final targets

Notation is the filed text's after C3. I is an internal type with index data, the rack, the sizes and
the internal types are those of RestrictionToSynchronizedIntervalsPartII 1.2–1.3, ‖·‖ₕ and "moderate",
"close" at a scale are those of SimultaneousTranslatedFlags 2.10(c), 2.11(b), (c), and "moderate" and
"tiny" for elements are HyperfiniteLengthCategoriesPartII 1.2(d). Every other numbered statement of
filed §§1–6 is a target of its section as filed.

1. **Products of realizations** (filed §3(c2), item 1.3(c2); headline). For moves s, t and g, k ∈
   HGL(Col, ℝ): if s realizes g and t realizes k, then st realizes gk. Here s realizes g when g is
   moderate at gS, Φ(s, b) is moderate at gS for every tile b, and on most tiles b, Φ(s, b) and g are
   close at gS. Φ(s, b) = plumb(moveTile(s)b)·c(moveMat(s, b))·plumb(b)⁻¹, and "on most tiles" means
   on an internal predicate whose fraction of exceptional tiles is ≺ 1 relative to expJ(10000).
   Status: T1. Locator: OAI26lib Marker/Realizes (Realizes, Realizes.mul).
2. **Realization of marker changes** (filed §4(a4), item 1.4(a4); headline). Let a ∈ HGL(Marker, ℝ) with
   |det m(a)| = 1, and let a be moderate at gS. Then the move F_a = move(π_a, u_a, 0) realizes
   wide(a) = [a, 0; 0, 1]. Here π_a and u_a are those of SimultaneousTranslatedFlagsPartII 1.2,
   Definitions (1)–(3). Status: T1. Locator: Marker/Follow (follow, realizes_follow).
3. **Realization of block shears** (filed §4(b6), item 1.4(b6); headline). Let D ∈ HMatrix(Marker, Bit, ℝ)
   with ‖D‖ₕ moderate at gS. Then the rounding move rnd(D) = move(1, 1, b ↦ ⌊m(frame(b)⁻¹)·D·m(bitPlumb)⌋)
   realizes sh(D) = [1, D; 0, 1]. Status: T1. Locator: Marker/Follow (splash, realizes_splash).
4. **The compensated extension** (filed §5(c), item 2.5(c); headline).
   - Data: finite types n and N with decidable equality, an injection ι : n → N, and a nonempty finite
     B ⊆ N disjoint from ι(n). ext(g, t) ∈ GL_N(ℝ) has g_ij at (ι(i), ι(j)), e^t on the diagonal of B,
     1 on the other diagonal entries off ι(n), and 0 elsewhere. fee(g) = −log|det g|/|B| and
     lift(g) = ext(g, fee(g)).
   - Conclusion: lift : GL_n(ℝ) → GL_N(ℝ) is a group homomorphism with |det lift(g)| = 1 for every g.
     Also lift(g)ᵀ = lift(gᵀ), lift(E(x)) = E(comp(x)) and lift(g)·fill(x, 0) = fill(gx, 0). If R ≥ 1,
     every |g_ij| ≤ R and e^(fee(g)) ≤ R, then every |lift(g)_ij| ≤ R.
   Status: T1. Locator: SPD/Berth (lift, abs_det_lift, star_lift, lift_diagE, lift_mulVec,
   lift_entries). Statable at the pins; a Suggested.lean headline.
5. **G1 — realization for any cocycle over a permutation action** (new clause 1.3(d); general form of
   1, 1.3(a), (b3) and (c1)–(c3)).
   - Setting: I an internal type with index data; G a scale; h ∈ ℝˢ; T an internally finite internal
     type with |T|ₕ > 0; a group M with a homomorphism τ from M to the internal permutations of T
     (HyperfiniteLengthCategoriesPartII 5.14(f)); and Φ : M → (T →ᵢ HGL(I, ℝ)) with Φ(1, b) = 1 and
     Φ(st, b) = Φ(s, τ(t)b)·Φ(t, b) for all s, t, b.
   - Definitions: for an internal predicate p on T, exc_T(p) = |{b ∈ T : b ∉ p}|ₕ/|T|ₕ. P holds h-mostly
     if P holds on some internal p with exc_T(p) ≺_h 1. s realizes g at (G, h) if g and every Φ(s, b)
     are moderate at G and, h-mostly in b, Φ(s, b) and g are close at G.
   - Conclusions:
     - (i) the laws (a1)–(a6) of 1.3(a) hold for T and h;
     - (ii) Φ(s⁻¹, b) = Φ(s, τ(s)⁻¹b)⁻¹;
     - (iii) if |I|ₕ is moderate at G, then 1 realizes 1;
     - (iv) if s realizes g and t realizes k, then st realizes gk;
     - (v) if s realizes g, then s⁻¹ realizes g⁻¹.
   - Relation to the filed clauses: filed 1.3 is the case T = Tile, h = expJ(10000), G = gS, I = Col,
     τ = moveTile and Φ the matrix in tile coordinates, a cocycle by 1.3(b1)–(b2).
   Route: the filed routes with these replacements. (a6) uses only s_h = max(2, |h|) ≥ 2:
   |x + y| < 2·s_h^(−n−1) ≤ s_h^(−n). (iv) applies the product rule of SimultaneousTranslatedFlags
   2.11(c) to Φ(s, τ(t)b) close to g and Φ(t, b) close to k, with Φ(t, b) and g moderate. Status: T1.
   README only (C8).
6. **G2 — extension over a reserve over any commutative ring** (new clause 2.5(d); general form of
   2.5(b)–(c)).
   - Data: a commutative ring R, finite types n and N with decidable equality, an embedding
     ι : n ↪ N and a finite B ⊆ N disjoint from ι(n). For g ∈ GL_n(R) and c ∈ Rˣ, ext_R(g, c) ∈ GL_N(R)
     has g_ij at (ι(i), ι(j)), c on the diagonal of B, 1 on the other diagonal entries off ι(n), and 0
     elsewhere. Equivalently, ext_R(g, c) = extendGL_ι(g)·diag(c on B, 1 off B).
   - Conclusions:
     - (i) ext_R : GL_n(R) × Rˣ → GL_N(R) is a group homomorphism, injective when B is nonempty;
     - (ii) det ext_R(g, c) = det g·c^|B|;
     - (iii) ext_R(g, c)ᵀ = ext_R(gᵀ, c);
     - (iv) for every group homomorphism χ : GL_n(R) → Rˣ, g ↦ ext_R(g, χ(g)) is a group homomorphism
       with determinant det g·χ(g)^|B|;
     - (v) for R = ℝ or ℂ (Mathlib `RCLike`) and B nonempty, χ(g) = |det g|^(−1/|B|) gives a
       homomorphism with |det| = 1.
   - Relation to the filed clauses: filed ext(g, t) is ext_ℝ(g, e^t), and filed lift is (v) over ℝ.
   Routes.
   - (i): `Function.Embedding.extendGL` and `TauCeti.diagGL` are homomorphisms. Their values commute
     because extendGL_ι(g′) is the identity on the rows and columns off ι(n)
     (`Function.Embedding.extendGL_apply_eq_iff`), while the diagonal factor is the identity on ι(n).
     Injectivity: the entries at ι(n) × ι(n) recover g, and a diagonal entry at a point of B recovers c.
   - (ii): `Function.Embedding.det_extendGL` and `TauCeti.det_diagGL`.
   - (iii): entrywise.
   - (iv): (i) composed with g ↦ (g, χ(g)).
   - (v): |det(gh)| = |det g|·|det h|, and positive real powers are multiplicative.
   - Check: n = Fin 1, N = Fin 2, ι(0) = 0, B = {1} gives ext_R(g, c) = diag(g, c). With χ(g) = g⁻¹,
     (iv) is the embedding of Rˣ into SL₂(R) by g ↦ diag(g, g⁻¹).
   Status: T1. Statable at the pins; a Suggested.lean statement.
7. **G3 — active markers without the budget** (new clause 1.2(c); general form of 1.2(b)). For every
   k ∈ ℕˢ:
   - λ(k) ∈ A(k) if and only if k < m_ℕ;
   - |R(k)|ₕ = min(k, m_ℕ);
   - if 2k ≤ m_ℕ, then k < m_ℕ, |A(k)|ₕ = m − k in ℝˢ and m/2 ≤ |A(k)|ₕ;
   - every k within the budget has 2k ≤ m_ℕ, so 1.2(b) is the case k ≤ Q_451.
   Route: the formulas of 1.2(a), with truncated subtraction; and 2·Q_451 ≤ Q_451² < Q_500 ≤ m, as in
   the filed route of 1.2(b). The hypothesis 2k ≤ m_ℕ is needed for the last bound: in the standard
   model with 3 markers and k = 2, |A(2)| = 1 < 3/2. Status: T1. README only.

## Suppliers

**Merge order.** The suppliers that ORDER.txt places are EllipticCurveEnvironments (93),
HyperfiniteLengthCategoriesPartII (528), HyperfiniteLengthCategories (530) and
RestrictionToSynchronizedIntervalsPartII (656). OperatorMonotoneFunctionsAndMatrixMeans is on main.
SimultaneousTranslatedFlags, SimultaneousTranslatedFlagsPartII and GeometryOfPositiveForms have
triage briefs on board main and blocked designs (#47923, #47953, #47315), but no ORDER line yet.
Place this roadmap after all of them and before every consumer below. No supplier cites this part
except as a consumer (their briefs list it so; their filed texts do not cite it), so there is no
cycle.

| Supplier | Where it is | Filed citation → id at the supplier |
| --- | --- | --- |
| HyperfiniteLengthCategories | accepted board design, no PR | §5 → 2.5; §6 → 3.6; §7(c), (d) → 3.7(c), (d) (√, log, index data, internal vectors); add 2.4 (C2) |
| HyperfiniteLengthCategoriesPartII | accepted board design, no PR | §1(a) → 1.1(a); §2(b)–(d) → 1.2(b)–(d); §14(b), (c), (f) → 5.14(b), (c), (f) |
| RestrictionToSynchronizedIntervalsPartII | board package, no PR | §1(a), (b) → 1.1(a), (b); §2(b), (d) → 1.2(b), (d); §3(a), (b), (e) → 1.3(a), (b), (e); §6(a), (b) → 2.6(a), (b); §7(c) → 2.7(c) |
| SimultaneousTranslatedFlags | triage brief; DESIGN #47923 blocked | §10(b), (c) → 2.10(b), (c); §11(a)–(d) → 2.11(a)–(d) |
| SimultaneousTranslatedFlagsPartII | triage brief; DESIGN #47953 blocked | §2 → 1.2 (Definitions (1)–(5), (a), (d)–(f)); §4(a)–(e) → 1.4(a)–(e), with (c)(i)–(iv) |
| GeometryOfPositiveForms | triage brief; DESIGN #47315 blocked | the Conventions items E(a), F(g, a), p∘g, (N1), "Distance and geodesics", "Blocks" (U_D), (K1), (K3) (C2) |
| EllipticCurveEnvironments | open PR #9292 | §1(b) → §1.1(b) (the grids G_d) |
| OperatorMonotoneFunctionsAndMatrixMeans | main | §§6.1–6.2, 7.1–7.2 (as filed, behind (K1)) |

**Citation form.**
- Sign the names that have an open PR or are on main (`EllipticCurveEnvironments §1.1(b)`,
  `OperatorMonotoneFunctionsAndMatrixMeans §7.2`).
- Board-only suppliers take the board's bare form (`SimultaneousTranslatedFlagsPartII 1.4(c)`) on the
  Needs lines and in the Dependencies together, while they have no PR. These are HLC I and II, RTSI II,
  STF I and II, and GPF I.
- Re-check `open-pull-requests.md` each round and sign a name once its PR opens.

**Additions to suppliers.** None (Scope).

**Library, cited and not restated** (each name found in the pinned sources).
- Mathlib:
  - matrices and determinants: `Matrix.transpose_transpose`, `Matrix.transpose_mul`, `Matrix.det_mul`,
    `Matrix.det_transpose`, `Matrix.det_diagonal`;
  - orthogonal and permutation matrices: `Matrix.orthogonalGroup`, `Matrix.mem_orthogonalGroup_iff'`,
    `entry_norm_bound_of_unitary` (comparison for 1.1(b3)), `Equiv.Perm.permMatrix`,
    `Matrix.permMatrixHom`, `Matrix.transpose_permMatrix`, `Matrix.permMatrix_mulVec`;
  - real analysis and floors: `Real.exp_sum`, `Real.log_mul`, `Real.exp_log_eq_abs`, `Nat.card_Iio`,
    `Int.floor_le`, `Int.fract_lt_one`;
  - block matrices and reindexing: `Matrix.GeneralLinearGroup.reindex`, `Matrix.reindexRingEquiv`,
    `Matrix.GeneralLinearGroup.map`, `Matrix.fromBlocks_multiply`, `Matrix.fromBlocks_transpose`,
    `Matrix.det_fromBlocks_zero₂₁`, `Matrix.det_submatrix_equiv_self`;
  - positive forms and additive maps: `Matrix.PosDef`, `Matrix.exp_diagonal`, `AddMonoidHom`,
    `AddMonoidHom.comp`, `AddMonoidHom.add_apply`, `AddAut`, `AddAut.coe_add`.
- Tau Ceti:
  - diagonal and permutation elements: `TauCeti.diagGL`, `TauCeti.det_diagGL`, `TauCeti.permutationGL`,
    `Matrix.permMatrixHom_mul_apply`;
  - extension and blocks: `Function.Embedding.extendGL`, `Function.Embedding.extendGL_apply_eq_iff`,
    `Function.Embedding.det_extendGL`, `TauCeti.fromBlocksGL`, `Matrix.upperBlockGL`,
    `Matrix.upperBlockGL_inv`;
  - positive definite matrices: `Matrix.posDefOpens`, `Matrix.hermitianExpDiffeomorph`,
    `Matrix.riemDist`, `Matrix.riemDist_sq_eq_sum_roots`, `Matrix.riemDist_conjTranspose_mul_mul`,
    `TauCeti.wgm`;
  - for comparison only: `TauCeti.detOneRescale`.

## Consumers

These board targets cite this part by filed id. All are open and come later than this roadmap; their
designs should translate the ids by C1.
- **FrobeniusShearsOnGridsPartIII** (#46995): §§1(b), (b1), (c), 6(a), (c), the Remark of §6.
- **FrobeniusShearsOnGridsPartIV** (#47125): §6(c).
- **FrobeniusShearsOnGridsPartV** (#47241): §§1(a)–(c), (b1), 2, 3(a), (a5), (b), (c),
  4(a), (a1), (a2), (a4), 5, 5(a)–(c), 6(a), (b), (b4)–(b6), the Remark of §6, 7(3).
- **FrobeniusShearsOnGridsPartVI** (#47367): §5.
- **FrobeniusShearsOnGridsPartII** (#46788): names the family; cites no clause of this part.
- **PresentationsOfRampStates** (#47431): §§1(a), (b), (b1)–(b4), (c), (d), 2(a), (b), 3(c),
  (c1)–(c3), 4(a), (a4), (b), (b6), 7(1)–(3). Its phrase "FSG I §1(d) and §3(d)" pairs this part's
  §1(d) with its own §3(d); this part has no §3(d), and its design should write the owner explicitly.
- **PresentationsOfRampStatesPartIII** (#47658): §§1–4, 2(a), (b), the block shear of §4(b).
- **SmoothedRampStatesPartIII** (#47025): §§1(b), (c), 3(b), (c).

Further up, the programme ends in ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, which are
named only.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*,
  OpenAI Math Release preprint, December 19, 2026 edition. It comes from the authors' repository
  openai/math at commit 25d68c0 (Apache-2.0; licence class author-page, certified; recorded in
  `sources.toml`). Cited for the Relation to the manuscript only (C6, C7).
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits, at the
  same commit (author-page, certified). The eight restated files are Marker/{Linear, Dilation, Live,
  Realizes, Follow}, SPD/Berth, Grid/SPD and HGridMap; their direct imports were read as support.
  None contains sorry or an axiom; the filed line locators point at the named declarations (report).
  Cited by path and declaration name.
- No other book or paper is cited, and no text is missing: no `needs-references.toml` request.

## Risks

- *Sequencing.* Six suppliers are board-only, and three of them (SimultaneousTranslatedFlags, its
  Part II and GeometryOfPositiveForms) are blocked designs without an ORDER line. The design's Needs
  lines take the bare form (Suppliers) and stay unresolved for the section check until those reach
  pull requests. If one of those designs renumbers 1.2, 1.4, 2.10, 2.11 or renames a Conventions
  label, translate again. This is a matter of scheduling, not of mathematics.
- *Distance from the pinned library.* The internal universe (HyperfiniteLengthCategories) is far above
  the pins, so only 2.5 and G2 can be stated in `Suggested.lean` (C8). The other headlines stay in the
  README.
- *Notation.* The filing's letters collide often (C3). A design that keeps them unrenamed will be
  ambiguous; keeping the words consumers cite while renaming letters needs one careful pass.
- *The matrix logarithm of 2.6(a).* GeometryOfPositiveForms' Conventions name log det but not the
  symmetric matrix logarithm. C5 fixes it as the inverse of `Matrix.hermitianExpDiffeomorph`. If
  GeometryOfPositiveForms' design defines it differently, cite that and keep the identification on
  flats.
- *Sources.* None: both works are read legally and recorded.
