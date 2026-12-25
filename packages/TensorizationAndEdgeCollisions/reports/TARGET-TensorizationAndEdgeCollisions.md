# TARGET-TensorizationAndEdgeCollisions: triage report

Verdict: **design**. Name: TensorizationAndEdgeCollisions (as filed). Base: none. The brief is
`packages/TensorizationAndEdgeCollisions/target.md`.

## Why the verdict

- **New roadmap.** No roadmap on main, no open roadmap pull request and no board package restates
  `ShaFiniteness/Scale.lean`, `Ops/Term.lean` or the folder `ShaFiniteness/Tensor`.
- **Not a Part II.** It continues no existing roadmap. It is Part I of a two-part roadmap whose Part
  II is the open target #45476.
- **No merge.** No open target or design plans the same objects. Part II, SwitchActivationAndDetection
  I and III–VI, and TateShafarevichFinitenessPartII cite this target as an input, so they are
  consumers.
- **Not a duplicate.** The libraries have none of fees, blends, block systems, sites, tensor models,
  the exposure or the lexicographic extremum on compact subsets of a product.
- **What changed against the filing.**
  - The metric cone facts are cited from ContinuousRankLatticesAndFiltrationsPartII. The filing
    attributes them to ArithmeticSystemsOnShiftedLattices (AS), which exists nowhere.
  - Two missing cone facts are recorded as additions A1–A2.
  - Gates are cited from ControlledPermutationNetworks.
  - Seven general statements (G1–G7) stand beside the filed ones.
  - Three stale citations are noted (C11).

## Searches

### Consolidation (board)

- I fetched, read-only, the bodies of 26 board issues into scratch and searched them for
  "TensorizationAndEdgeCollisions", fee, blend, block system, lexicographic and
  ArithmeticSystemsOnShiftedLattices. The issues were #45476, #45485, #45532, #45534, #45538,
  #45539–#45546, #45556–#45561, #45601, #45683, #45712, #45719, #45720, #45757 and #45758.
- `gh issue list --search TensorizationAndEdgeCollisions` returns only #45475 (this target), #45476,
  #45539, #45541–#45545.
- Citations of this roadmap's filed ids:
  - #45476 (Part II): §2(a) ×8, §2(b)(iii), §2(c)(iii), §2(d), §2(e), §5;
  - #45539: §1(c);
  - #45541: §1(a), §1;
  - #45542: §1(a), §1(d), §2(a);
  - #45543: Part I's tensor models;
  - #45544: §2(a), (b), (d) and `TensorModel.Approx`;
  - #45545: §1(b), §2(d)–(e), §5, and the class Tensorization with no class argument.
  All are consumers.
- "Fee" elsewhere:
  - SAD III's "fee functional (isFee)" is this §1(b).
  - MinimalCostLifts (#45556) has "a cut map with a fee", another object.
  - GeometryOfPositiveFormsPartII (#45758) has a function fee(u), another object.
- QuadraticDistanceLattices (#45720) restates `RankCircuits/{Por, Torque}` files: lattices with a
  squared distance and shifts. It is another block of the library and does not overlap.
- No board filing restates `Flags/Basic.lean`, `Flags/Meter.lean` or `Ops/Site.lean`. Only #45476
  and #45539 mention them, as this filing does, as named inputs. The filings of SAD II (#45540)
  and SAD VI (#45544) also describe "the roadmap of flags and Gaussian families" and "the roadmap of
  board systems" only in words.

### Is it planned already (main, open pull requests, board packages)

- `roadmaps grep` (main and every open head), README only:
  - "ArithmeticSystemsOnShiftedLattices": no match.
  - "shifted Hadamard", "Hadamard cone", "flag theory", "board system": no match.
  - "Gaussian family": only statistics uses (MathematicalStatisticsFoundations, StochasticCalculus).
  - "rank lattice", "cone sum": unrelated uses.
  - "lexicographic(ally)? (greatest|maxim|least)": only the following, none on compact subsets of
    a product:
    - HellyTypeTheoremsAndPiercing (#3400), a lexicographically least point of a compact K ⊆ ℝⁿ
      inside a route;
    - DelaunayTriangulations (#4857), maximisers over finite sets;
    - NilpotentLieHeightsAndFiltrations and Completed/RealAlgebraicGeometry, finite sets of
      exponents.
  - "tensor model": K-flat tensor models (EnhancedDerivedSheaves), the hyperfinite tensor model
    (VonNeumannAlgebras), SchemeKTheoryOperations. None is this object.
  - "block system": blocks of permutation groups (BelyiMaps, AdelicImagesAndModularCurves,
    PolynomialGaloisGroupsPartIII, Completed/PolynomialGaloisGroups) and a linear system in
    SpatialLinearPredictionAndLikelihood. None is this object.
  - "exposed face": convex geometry only. "geodesic interpolation": RiemannianGeometry only.
- `gh issue list` for "shifted lattices", "board systems" and "Gaussian families" in titles: only
  ExtractionOfGaussianFlags V (closed). **AS, the flags roadmap and the board-systems roadmap are
  filed nowhere.** They are also absent from `merge-order/ORDER.txt`, from
  `scratch/open-pull-requests.md`, from `scratch/board-packages-index.txt` and from every
  `packages/*/{target,filed,README}.md` except this filing.
- `packages/*` searched for "shifted Hadamard", "flag theory", "board system" and "HeckeWeil/AR":
  only this filing and EllipticCurveTorsorPointsPartV's filing, which names AR files in prose.
- **ContinuousRankLatticesAndFiltrations I–IV** (#6941, #7002, Parts III–IV; merge order 6, 570, 7
  and 9) were read with `roadmaps show`.
  - Part II owns, on every CAT(0) metric space:
    - geodesic points p_t(x, y) (1.1: unique point with the chord inequality, equal to the time-t
      point of every geodesic segment);
    - cone structures with norm and pairing (4.1(b) homogeneity, 4.1(c) abs(⟨x, y⟩) ≤ ‖x‖‖y‖);
    - the box sum x ⊞ y = 2·p_(1/2)(x, y) (4.2): (a) ‖x ⊞ y‖², (b) superadditivity, (c)
      p_t = ((1 − t)·x) ⊞ (t·y), (d) scaling, (e) Lipschitz, (f) the criterion under
      ‖w‖ ≤ ‖x ⊞ y‖ and ‖x ⊞ y‖² ≤ ⟨w, x⟩ + ⟨w, y⟩;
    - flat sets (4.4: 0 ∈ K, closed under scaling and ⊞, additive pairing; associativity on K).
  - These are the filing's Hadamard-cone Conventions (`AR/Cone.lean`) and cone-flats.
  - Not stated anywhere in CRLF I–IV: the general criterion (filed form) and the calculus of a
    single additive triple. I grepped for "associativ", "triple" and "additive triple": Part II
    4.4(a) has associativity on a whole flat set, and Part IV mentions `tripleGap`, another object.
    Hence A1–A2.
  - CRLF I 13.3 (independent families in a finite-mass system) and CRLF II 5.2 (inductive means)
    are comparisons, recorded in the brief.
  - CRLF II 7.2 (the cone of L² filtrations) likely models the collection's canonical F(L). That is
    note N1 for AS's future triage.
- **ControlledPermutationNetworks** (#8661, merge order 589), read with `roadmaps show`: 1.1 (maps
  acting within I, (B1)–(B2)), 1.2 (permutations of finite width), 1.3 (copies along injections).
  The ExistenceOfInitialSquares brief (its C4) already routes "gates" there.
- **CATZeroSpaces** (main) 3.2: `IsMinOn.add_mul_dist_sq_le` and `exists_isMinOn_of_midpoint`, for
  midpoint c-strongly convex G on a complete convex F. With F = X, G = en_u and c = 1 this is the
  filed §4(g). The CN inequality at t = 1/2 is midpoint 1-strong convexity, and metric midpoints
  are geodesic midpoints in a CAT(0) metric space (CRLF II 1.1(b)).
- **TateShafarevichFiniteness** (main): sections 1.1–3.5, no §4(b). Its Downstream consumers prose
  names "the tensor models of its Theorem 21.3 and Definition 21.4 (p. 517)". The filed "§4(b)" is
  a number of TSF's own filing (#40250), per the TorsorPoints brief. The arena step with seven
  classes is TorsionGridTransferMatricesPartV §4(c) (#45538). TSF-II §§3–4 (#45545) has its term
  without class arguments, which lists "Tensorization, with no class argument (§5; the class is its
  §2(e))".

### Libraries (pins of `lake-manifest.json`)

- Mathlib, all present:
  - `ProbabilityTheory.IndepSets.indep'` (`Probability/Independence/Basic.lean`, needs
    `IsZeroOrProbabilityMeasure`);
  - `IndepFun.map_mul_eq_map_mconv_map` with `@[to_additive]`, giving
    `IndepFun.map_add_eq_map_conv_map` (`[IsFiniteMeasure μ]`, measurable maps);
  - `IsCompact.exists_isMaxOn` (`[ClosedIciTopology α]`);
  - `IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed`;
  - `IsSeqCompact.isCompact`;
  - `ConcaveOn.le_map_sum`;
  - `Nat.hyperfilter_le_atTop`;
  - `Ultrafilter.of`, `Ultrafilter.of_le` (`Order/Filter/Ultrafilter/Defs.lean`).
- Mathlib has no lexicographic extremum on compact sets: `toLex` appears in `Topology` only in
  `Topology/Order/Completion.lean`. For the naming convention: `MulAction.IsBlock`
  (`GroupTheory/GroupAction/Blocks.lean`) and Grothendieck topologies (`CategoryTheory/Sites`).
- Tau Ceti:
  - `TauCeti.isLeast_image_toLex_iff` and `IsClosed.exists_isLeast_image_toLex`
    (`Topology/MetricSpace/PiNat.lean`; the second asks `WellFoundedLT` coordinates and a closed
    set);
  - `TauCeti.IsCATZeroSpace`, `IsGeodesicSegment.dist_sq_le`,
    `IsGeodesicSegment.eqOn_of_isCATZeroSpace`, `IsCATZeroSpace.dist_sq_add_dist_sq_le`.
  - There is no geodesic-point function, so the brief uses CRLF II 1.1's predicate. There are no
    fees, blends, rank lattices or flags.

## Checks against the sources

- **Manuscript** (OAI26TSF, fetched by the sources service from openai/math at commit 25d68c0,
  certified). Page markers equal printed pages: "516 Finiteness…" at OAI26TSF line 25806.
  - §21 starts p. 516 (line 25827).
  - Definitions 21.1–21.2 are on p. 516 (lines 25844–25850): grids exp(−m − j/m), 0 ≤ j < m²; good
    when u_s ≤ 21.
  - Theorem 21.3 is on p. 517 (lines 25853–25893): (i) a single tree, weight ≥ 9/10 on good
    leaves, arbitrarily small grid positions; (ii) cones J_A, H_A and an isometric embedding;
    (iii) centring and independence; (iv) the entropy bound (21.4).
  - Definition 21.4 is on p. 517 (line 25894).
  - Lemma 21.5 is on p. 518 (line 25926): extremal budget, integral of Σ_j 2^(−j)·e^(−b_j).
  - Definition 21.6 is on p. 519 (line 25971): terms by nonnegative dilations and cone additions.
  - Lemma 21.7 p. 520 (26037); Definition 21.8 p. 521 (26058); Lemma 21.9 p. 522 (26140); Lemma
    21.10 p. 523 (26181).
  - Definition 21.11 is on p. 524 (lines 26207–26238): a free ultrafilter, the minimiser, the
    product of copies with one real factor, 2/21 < 1/10.
  - Lemma 21.12 is on p. 525 (line 26286). Theorem 22.2 is on p. 528.
  - Every filed "Against M2" comparison agrees with the text.
- **Library** (OAI26lib, commit 25d68c0). The sources service fetched every file: the key file into
  the package manifest, the rest into a scratch manifest for reading only.
  - Restated files (26): `Scale.lean`, `Ops/Term.lean`, and `Tensor/{Fee, Tree, Block, BlockAlgebra,
    BlockIndep, Interface, Selection, Exposure, Lex, Optimal, Test, Center, ApproxTest, Compare,
    Match, Atom, Compatible, Grids, GridCenter, GridBlend, Slice, Select, Homogenize, Theorem}.lean`.
  - Located files read (6): `Ops/{Site, Space}.lean`, `Flags/{Basic, Canonical, LayeredEq,
    Lives}.lean`.
  - No `sorry`, `admit` or `axiom` in any of the 32 files.
  - File lengths contain every filed range: Exposure 239 ≥ 237; Optimal 124 ≥ 122; Test 162 ≥ 159;
    GridBlend 154 ≥ 151; Homogenize 125 ≥ 122; Theorem 15 ≥ 13; Interface 69 ≥ 67; and so on for
    all.
  - Declarations compared with the filed statements:
    - `IsFee` and its lemmas (§1(b)); `Blend.eval`, `Blend.avg` (§1(c), `[Cat X]`);
    - `PriceLaw`, `Site`, `Site.Term` (T-b); `Transfer`, `Comparison`, `Main`, `Auxiliary`, `Space`
      (T-b);
    - `BlockSystem` with `total_eq`, `lattice`, `mono`, `indep` (§2(a));
    - `TensorModel` with nine fields plus `tensor`, `Ops.Site.leaf`, `TensorModel.Approx` (9/10 and
      21), and `class Tensorization` with the flag theory inside the field (§2(d)–(e));
    - `Pre`, `Selection` (§3(a)); `Exposure` with nine fields and `exists_exposure` (§3(b));
    - `exists_lex_max`, `optimize` (§3(c)); `Before`, `Optimal`, `exists_optimal` (§3(d));
    - `Grids.count`, `point`, `avg`, `fee`, `tendsto_translate` (§4(f));
    - `Family`, `energy`, `center` (by `.choose`), `unique`, `reindex` (§4(g));
    - `blend_filter` with 19/21 and 9/10 (§4(h)); `Compatible` and `compatible_blend` (§4(i));
    - `select` (§4(e)); `Selection.tensorize` (§5); `instance tensorization` (§5).
    All agree.
  - `Exposure.lean` proves the exposure first for an arbitrary sequence of fee tests p_n (the
    structure `Problem`, field `test`). The coordinate form is the corollary `exists_exposure`.
    That is G2.
  - `Flags/Canonical.lean` gives the closed instance of `FlagTheory`, with F(L) built from
    filtrations ("Space L"). `Flags/Basic.lean` defines F(L) by `.some`.
- **Routes re-derived by hand** (no error found):
  - §2(b)(iv): the identity d² = d(x, x′)² + d(y, y′)² + 2(len x − len x′)(len y − len y′).
  - §3(b): Cand(n) contains g_n + c·p_n and is closed under (8/9, 1/9) mixing. The identity
    (8/9)K_(n+2) + (1/9)K_n = K_n + w_n·mix holds. The induction F_(n+1) − F_n ≤
    w_n(3/2 − 2^(−n)/4), with step (1/8)·w_n(3/2 − 2^(−n)/4) + (9/8)err_n = w_(n+1)(3/2 −
    2^(−n)/8), holds. F_n + (7/4)w_n is nonincreasing (55/32 ≤ 56/32). goal ≤ 7/4. The last clause
    holds.
  - §3(d): the face is closed under comparisons, via monotonicity in n and Jensen.
  - §4(b): Cauchy–Schwarz for the pairing, abs(⟨a, b⟩) ≤ ‖a‖‖b‖ (CRLF II 4.1(c)).
  - §4(f)(ii): the shift by k = p·n! and the bound 2pC/(n + 1).
  - §4(h): the one-step inequality, the averaged loss, and 2/21 < 1/10. The general form G5 has
    k(1 − a).
  - §4(i)(3): C ≤ C·g(q) + bill_q(budget) gives avg_n(g) ≥ 1 − 2/C; at C = 21 this is 19/21.
  - A1: one line from CRLF II 4.2(b). A2: the filed Conventions' route, using A1.

## Sources

- `packages/TensorizationAndEdgeCollisions/sources.toml`: OAI26TSF and OAI26lib, the family's keys
  (as in ExistenceOfInitialSquares). Both were fetched by the service at commit 25d68c0, with
  licence class author-page, status certified. Authors, title, year and venue were added by hand,
  since the fetch records none.
- Nothing is missing, so `needs-references.toml` was not written.

## Suspicious text

None. The filed text and the fetched files contain no instruction to the worker.

## What the design must not miss

- C3: AS, T-a and T-b stay in words, never on *Needs:* lines.
- C4: cite CRLF II 1.1, 4.1, 4.2, 4.4. A1–A2 go to CRLF II, with the fallback.
- C6: the centre is defined by its characterising property, not by choice.
- C7: consumers appear only under Downstream consumers.
- C9: `Suggested.lean` holds only the ordinary-mathematics forms. The headline is not statable.
- C11: three stale citations, and the C1 table of filed ids for the consumers.
