# TARGET-SwitchActivationAndDetection: triage report

Verdict: **design**. Name: SwitchActivationAndDetection (as filed). Base: none. Owner: none.
The brief is `packages/SwitchActivationAndDetection/target.md`.

## Why the verdict

- **Part I of a new roadmap.** The target restates 35 files of the collection's Lean:
  - 24 files of `ShaFiniteness/Cross` and `ShaFiniteness/Activation/Route`, for meshes, scans, sweeps,
    doses, runs, the report and the class CrossTheory with its proof;
  - 9 files of `ShaFiniteness/Terminal` and `ShaAV/SF/Terminal/Tail`, for links, the sorting loss,
    probes, schedules, projections, families and the switching inequality.

  No roadmap on main, no open roadmap pull request and no board package restates any of them. It
  continues no existing roadmap in one direction, so it is not a Part II. Its Parts II–VI are filed
  targets (#45540–#45544) that cite it.
- **No merge.** Every open target and design that touches these objects is a supplier or a consumer
  (below). None plans the same theory.
- **Not a duplicate.** Main, the open roadmap pull requests, the board packages and the pinned libraries
  have none of the following: rank-lattice flags with meshes and data; scans and sweeps; doses, runs and
  reports; links on a sublattice with matched flags; probes; schedules of flags with projections and
  families; the switching inequality.
- **What changed against the filing.**
  - G1: the switching inequality at every cutoff c ≥ 0, every radius ρ and every weight of good leaves,
    with conditions only at bad leaves and no tail field. The filed H2 is a case (derivation below).
  - G2: the fallback for v < n·⟨H, S⟩. The filed (g)(iii) is ⟨H, S⟩ = 0, v < 0.
  - G3: §4(b) and §4(c)(i)–(ii) over lattices with an isotone valuation.
  - G4: the report at every depth P ≥ 0.
  - C3, C4: the owners of the filing's suppliers, where they exist. Notes N1–N7.

## Searches

### Consolidation (board)

- Read the bodies of #45540–#45545, #45804, #46258 and #46259, as saved by the
  PreparationAtComplexPlacesPartIII triage. I copied them to scratch read-only; I fetched no issue.
- Searched each body for this part's objects and files ("Cross/", "Terminal/", mesh, scan, sweep, link,
  sorting, probe, schedule, trim, Carries, Winnable, CrossTheory, dose, report, rebate). Results:
  - **SAD II (#45540)**: "Part I of this roadmap (its Conventions)". Its "sorting inequality of
    exponent 2" is for flags with dist (an addition to ASL §3(a)), and its "trimming maps of windows"
    are maps of leaks. Both are other objects.
  - **SAD III (#45541)**: Conventions and §3(a).
  - **SAD IV (#45542)**:
    - (M), (Q), (S) of the Conventions ("Part I, Conventions (M)" and so on);
    - traces (§2), routes (§3(a)) and doses (§3(b));
    - its probes (18 mentions) apply §4(c) to its own data.
  - **SAD V (#45543)**: §3(a).
  - **SAD VI (#45544)**:
    - §3(e), with the readout as a projection;
    - §3(g), with CrossTheory as an argument and clause (3) of a report;
    - §4(c), with the free criterion and the cost formula;
    - §4(h), with both forms quoted, `Terminal/Switch.lean:55–61` and the tail form.

    It lists `Terminal/{Stage, Winnable, Switch, Probe, Link}` and `Cross/{Theory, Readout}` as "read
    for the form of taken objects, not restated".
  - **TSF II (#45545)**: "that of CrossTheory, under TapeTheory, FlagTheory and the basic price class
    … (SwitchActivationAndDetection §3(h))". Its other "Part I §n" citations are of
    TateShafarevichFiniteness.
  - **GFF Part I (#46258)**: "SwitchActivationAndDetection, Part I, (T-a): §2(a)–(c), (f)(3), §3(b),
    §1(e) and §3(e)", in its list of roadmaps that apply it.
  - **GFF Part III (#46259)** §7: "SwitchActivationAndDetection uses the action and chambers in its
    Part I (T-a) (here §§2, 3)".
- Board briefs read:
  - `packages/TensorizationAndEdgeCollisions/target.md`: it owns blends (1.1(c)) and lists "Part I
    (#45539): blends, §1(c)" under Consumers. Its merge order puts it before SAD I.
  - `packages/PreparationAtComplexPlaces/target.md`: it owns the warp 2.2(c). Its C1 lists SAD II, III,
    V as citing §2(c), but not SAD I (N1).
  - `packages/PreparationAtComplexPlacesPartIII/target.md` and its report: the same treatment of ASL,
    T-a and T-b as here. It names this roadmap as the consumer of its class.
  - `packages/ExistenceOfInitialSquares/target.md`: it owns gates (cited from
    ControlledPermutationNetworks 1.1–1.2), operators over K[G] and scripts (1.1–3.3) (N5).
  - `packages/HyperfiniteLengthCategoriesPartIV/design/README.md`: 3.10 and the addition
    MatroidOptimization §4.7 (N2).
  - `packages/ContinuousRankLatticesAndFiltrationsPartIII/target.md`: filed as
    MetricLatticesAndFiltrationsWithFiniteSecondMoment and merged into the CRLF family. CRLF owns
    continuous rank lattices and L² filtrations (N6, C3).
- Searched `packages/*/filed.md` and `packages/*/target.md` for "Cross/Mesh", "Cross/Scan",
  "Terminal/Switch", "Terminal/Link", "Terminal/Probe", "switching inequality", "sliding mask",
  "sorting loss" and "CrossTheory". Outside this package: no match.
- "board systems" appears only in filings of this family, always as a roadmap described in words.
  "ArithmeticSystemsOnShiftedLattices" appears only in filings and briefs of this family. No package,
  main folder or pull request carries either.

### Is it planned already (main, open pull requests, merge order)

- `roadmaps grep -i --fixed` on main and every open head. No match for "SwitchActivationAndDetection",
  "switching inequality", "CrossTheory", "Terminal/Switch", "ShaFiniteness/Cross",
  "ShaFiniteness/Terminal", "folded square", "sliding mask" or "sorting loss". "probe" matches only
  unrelated prose (design probes, acceptance probes).
- `roadmaps list`: no open pull request carries ArithmeticSystemsOnShiftedLattices,
  HyperfiniteLengthCategories*, GaussianFamiliesOfFlags*, PreparationAtComplexPlaces*,
  TensorizationAndEdgeCollisions* or SwitchActivationAndDetection*. TateShafarevichFiniteness is on
  main.
- `scratch/board-packages-index.txt` lists no package under review. `merge-order/ORDER.txt` has no
  SwitchActivationAndDetection line. HyperfiniteLengthCategories I–VI are at 527–533,
  ContinuousRankLatticesAndFiltrations at 6, its Part III at 7, and ControlledPermutationNetworks at
  590.
- Main: `TauCetiRoadmap/TateShafarevichFiniteness/README.md` has no switch, activation or detection
  statement. Its 2.1–2.2 reduce finiteness to the period bound and leave the manuscript's last step
  outside. `TorsorPointsAndPairingIncrementsForTateShafarevichClasses` (board design, merge order 174)
  owns the reduction and the period-bound predicate, and nothing of this part.

### Suppliers, section by section

- **CATZeroSpaces** (main, `TauCetiRoadmap/CATZeroSpaces/README.md`):
  - 1.3 is Reshetnyak's inequality d(x₁, x₃)² + d(x₂, x₄)² ≤ d(x₂, x₃)² + d(x₄, x₁)² + 2d(x₁, x₂)d(x₃, x₄);
  - 2.1 is Busemann convexity d(γt, σt) ≤ (1 − t)d(x, x′) + t·d(y, y′).
  - Both are in pinned Tau Ceti: `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`
    (`Topology/MetricSpace/CATZero.lean:134`) and `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`
    (`Topology/MetricSpace/CATZero/Geodesic.lean:62`).
  - Check of (Q). With ⟨a, b⟩ = (‖a‖² + ‖b‖² − d(a, b)²)/2, the left side of (Q) is
    (d(y, z)² + d(x, w)² − d(x, z)² − d(y, w)²)/2. Reshetnyak at (x₁, x₂, x₃, x₄) = (y, x, z, w) bounds it
    by d(x, y)·d(z, w). So the filed (Q) is 1.3, exactly.
- **MatroidOptimization** (main): 4.4 is `convexOn_lovaszExtension_iff`, on functions on a finite type.
  The lattice form for step maps is §4.7, which HyperfiniteLengthCategoriesPartIV adds in its Exact
  supplier contracts. It holds for any lattice with ⊥, ⊤ and values in a linearly ordered field; for
  submodular h the inequalities reverse to convexity. The filing's "HyperfiniteLengthCategories Part IV
  §10" is that design's 3.10, whose Comparison names §4.7 (N2). `Flags/Convex.lean`
  (`SimpleOn.spread_run`, `spread_cadd_le`) asks f ⊥ = 0 and submodularity on D only. That is §4.7 on
  the sublattice D.
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request, `roadmaps show`):
  - 2.1(h) is the relative-rank sorting inequality;
  - 2.2(a) gives rd(a, b) = 2val(a ⊔ b) − val a − val b and, for a ≤ b, rd = val b − val a;
  - 2.2(e) is the sorting inequality of exponent 1 for isotone valuations;
  - 2.2(f) gives |val a − val b| ≤ rd(a, b).

  These are exactly what §4(b), (c)(i) use (G3, N3).
- **GaussianFamiliesOfFlags (#46258)**: what this part takes is there.
  - §1(e): weighted products.
  - §2(a)(1)–(3): Push, Grade, Embed, with locator `Fl/Maps.lean:20–35`, as filed.
  - §2(c): the induced map, with (1) cuts, (3) f_* 0 = 0 and (14) √c-Lipschitz.
  - §2(d): limits along a countably generated filter.
  - §2(e)(1): the chord defect (1 − t)t(c·d(x, y)² − d(fx, fy)²).
  - §2(f)(3), (9): a graded map is a Push, and c⟨x, y⟩ ≤ ⟨f_* x, f_* y⟩.
  - §2(g): graded embeddings.
  - §3(b): flags supported on a complete sublattice (Lives).
  - §3(e): flags on a weighted product.
- **GaussianFamiliesOfFlagsPartIII (#46259)**:
  - §2(a)(3): a Gaussian family "also called a meter", with a gate action into length-preserving
    isomorphisms and a dial with five laws;
  - §2(b): the action;
  - §3(c)–(d): chambers and chamber points Ch(I, x).

  `Flags/Meter.lean` (`Meter`, `GateAction := Gate →* RIso L L`) and `Flags/Ch.lean` (`Meter.Ch`)
  match.
- **Not filed anywhere**: GFF's second group (finite-step flags, the layer extension, grids, rounding
  and density). GFF Part I's scope announces it; no issue carries it. So simple flags, SimpleOn,
  spread, the convexity, the comparison principle, grids, step flags, rounding and refinement stay
  named inputs.
- **TensorizationAndEdgeCollisions 1.1(c)**: `Tensor/Tree.lean:18–34` (`Blend`, eval, avg), as filed.
- **PreparationAtComplexPlaces 2.2(c)**: `Activation/Route.lean` imports `Direct/Warp` and defines
  `route g` as the warp of the bijective `P.act (D.gates g)`. The brief of that design restates
  `Direct/Warp`.
- **ExistenceOfInitialSquares 1.1–3.3**: `Op/Script.lean` defines `Script` as a Galois number field K
  with an internal type and a hypernatural, together with `qExponent`, `qScalar` and
  `qpow` (the filing's pow(q, e)). Branches (`FS/Branch`, `FS/BranchAPI`) and branch actions
  (`FS/BAction`) are board-system files (N5).
- **Cycle check.** No supplier brief or filing names this part as a supplier. TEC I and GFF I/III name
  it as a consumer; PACP I/III name the roadmap as a consumer.

### Libraries (pins of `lake-manifest.json`)

- Tau Ceti:
  - `TauCeti.IsCATZeroSpace` (`Topology/MetricSpace/CATZero.lean:70`);
  - `IsCATZeroSpace.dist_sq_add_dist_sq_le` (:134);
  - `IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`CATZero/Geodesic.lean:62`);
  - `TauCeti.IsSubmodular` (`Order/Lattice/Submodular.lean:56`).

  No `lovaszExtension` in Tau Ceti (grep): MatroidOptimization 4.4 is planned, not formalised.
- Mathlib:
  - `IsSublattice` (`Order/SupClosed.lean:150`);
  - `MeasureTheory.tendsto_setIntegral_of_monotone` (`MeasureTheory/Integral/Bochner/Set.lean:287`),
    the step of §4(e)(i) in `Terminal/Short.lean`.
- Searched both trees (grep, case-insensitive) for rank lattices, isotone valuations, sorting
  inequalities, metric lattices, Reshetnyak, Busemann, Hadamard cones and Lovász extensions:
  - "RankLat", "IsIsotoneValuation", "SortingInequality", "MetricLattice": no hit in either;
  - "Hadamard": Hadamard's inequality and lemma, and "a complete CAT(0) space is a Hadamard space"
    in `Topology/MetricSpace/CATZero.lean`; no cones;
  - "shifted cone", "rank lattice": only homological mapping cones and integral lattices of positive
    rank, other objects;
  - "lovasz" in Tau Ceti: only the Lovász local lemma and theta function.

  Neither library has flags of a rank lattice, stages, weighted curves or folded squares.

## Checks of the filed text

### The library (OAI26lib, commit 25d68c0)

- 48 files were fetched through the sources service, one scratch manifest each: the 35 restated, the 11
  the filing consults, and `Op/Script`, `FS/BAction`. The package manifest keeps one key, keyed by
  `ShaFiniteness/Cross/Theory.lean`.
- **No `sorry`, `admit` or `axiom`** in any of the 48. **No choice definition** in the 35 restated
  files: grep for `.choose`, `Classical.choice`, `Classical.epsilon` and `opaque` finds nothing. The
  only hits are in consulted files that belong to suppliers: `reading` in `Flags/Meter.lean`, and
  `qExponent` (`Classical.epsilon`) in `Op/Script.lean` (C10).
- **Every filed `file:line` lands on its declaration or inside it.** Extraction line = file line + 4.
  - Cross:
    - Mesh: `Mesh.Data.dist_le` :91, `mask` :141, `mask_moment` :159.
    - Scan: `out` :45, `Stable` :54, `len_digit` :72, `test` :77–83, `sum_output` :124, `compare`
      :169–173.
    - Theory: `Report` :21–41, `CrossTheory` :45–48 (OAI26lib line 49), `cost_nonneg` :53–65.
    - Proof: `facts` :17–25, `crossTheory` :38–53.
    - Run: `Facts` :28, `Run` :45. Path: `path` :50. Section: `piece` :19.
    - Flag: `slide` :23, `flag` :30, `mean` :79. Reference: caps :39–46, `slide_eq` :60, `hit` :75.
    - Readout: :60, :81. Estimates: `near` :23, `signal` :38.
    - Accounting: `balance_le` :46, `budget` :69. Gate: `symmetry` :36. Transport: `comparison` :35.
    - Cost: `cost` :25. Budget: `budget` :99. Comparison: `comparison` :55.
    - Route: `route` :53.
  - Terminal:
    - Link: `Link` :28–37, `cost_chord` :131. Loss: `loss` :20, `sort_le` to :49.
    - Probe: `Probe` :23–44 (twenty fields), `link` :63, `free` :90, `cost_eq` :98.
    - Stage: `cutoff` :21, `width` :23, `tail` :25, `trim` :32, `Schedule` :55–68 (twelve fields),
      `Projection` :71–87, `merit` :97, `Carries` :103.
    - Short: `area` :20, `Short.bound` :131. Renew: `act_trim` :22, `step_bound` :68,
      `carries_bound` :105.
    - Winnable: `Family` :32–40, `Won` :47, `Winnable` :54–57.
    - Interpolate: `fallback` :39, `Carries.interpolate` :81, `pair_limit` :110, `chord_limit` :119,
      `Family.Won` :130, `Won.interpolate` :143.
    - Switch: `gain` :31, `won_bound` :34, `switching` :55–88.
    - Tail: `ht` :33, `step_bound_of_tail` :37, `carries_bound_of_tail` :74, `won_bound_of_tail` :118,
      `switching_of_tail` :140–173.
  - Flags/Maps: `Push` :20, `Embed` to :35. Tensor/Tree: `Blend` :18–34.
- **Statements match the filing**, read where it matters:
  - `Report` has the ten clauses (3)–(10) with the filed forms. Clause (9) divides by `2 * D.g`, and
    clause (10) has `S.sendMotion d k` and `R.bar s u P`.
  - `CrossTheory.report` asks `q ≠ p`, `0 < d` and `0 < P`.
  - `crossTheory` is a `public theorem` under `[TapeTheory] [FlagTheory.{1}] [BasicPriceTheory]`. Its
    fields use only `hP.le` (G4).
  - `Schedule`'s fields are T, D, A, `ch_S`, `ch_D`, `start`, `renew`, `span`, `tail_le`,
    `exists_move`, `step_D` and `step_A`, the filed (1)–(12).
  - `Projection`'s `gate` field holds for all flags, not only chamber points, as filed.
  - The Stage file comments that the three constants "needn't vary, since we're targeting a
    contradiction" (OAI26lib line 23 of `Terminal/Stage.lean`'s extraction).
  - `switching_of_tail` repeats `switching` with τ for `tail`. Its route (`step_bound_of_tail`,
    `carries_bound_of_tail`) never uses the field `tail_le`; grep finds `tail_le` only in `Renew.lean`.
    So field (9) is idle in the τ-form (G1).
  - `fallback` proves `v * d < n * pair (showFlag H) (showFlag S)` from `pair H S = 0` through the
    graded-push inequality. ⟨H, S⟩ ≥ 0, or v < n·⟨H, S⟩, suffices (G2).
  - `Probe` has the twenty fields of §4(c), with `inv` for x, y ∈ D and `rebate` as filed.
  - `Short.area` is §4(e)(i): R ≥ 0, w monotone with 0 ≤ w ≤ M, f integrable,
    |f t| ≤ w t − w(t − R) ⇒ |∫f| ≤ R·M.

### The manuscript (OAI26TSF)

- Printed pages equal page positions. Running heads were read on pp. 580–596, among them
  "580 Finiteness of Tate–Shafarevich groups" (OAI26TSF line 29013), "… 589" (line 29452) and "… 595"
  (line 29741). §27 begins on p. 580 and §28 on p. 589, as the table of contents says (lines 733–734).
- Statements found by title:
  - Lemma 27.2 (line 29055, p. 580); Definition 27.3 (29086), Lemma 27.4 (29089), Definition 27.5 (29105)
    and (27.2) (29108), all p. 581;
  - Theorem 27.6 (29121) with (27.3)–(27.5) (29127–29135), p. 582;
  - Lemma 27.8 (29160) with (27.6)–(27.7), p. 583; Definition 27.10 (29208) and §27.4 (29239), p. 584;
    Lemma 27.11 (29281), p. 585;
  - (27.10)–(27.11) (29327, 29334), p. 586; (27.12) (29424), p. 588;
  - Definition 28.1 (29484) and (28.1) (29488), p. 589; Definition 28.3 (29518), p. 590;
  - (28.5) (29547) and Theorem 28.4 (29571), p. 591;
  - Lemma 28.5 (29602) with (28.6)–(28.8) (29597–29606), p. 592;
  - the joint convexity (29668), p. 593; superadditivity and the four-point bound (29702–29737), p. 594.
- The filed comparisons match the text:
  - Theorem 27.6 is "for each mask M and each sufficiently large T" (29121);
  - (27.4) is h_T(F_M) + ½·E_u p_M(u) ≤ C(M) + o_T(1) (29133);
  - the coefficient 2 of (27.12) explains the ½ (29426–29427);
  - Theorem 28.4 has every real R ≥ 0, the error k*(Rε + 2τ₂(R)) and the loss (1 + δ)/√N
    (29584–29587);
  - (28.5) has 4ht(X) + 4ht(Y) (29547); (28.7) is |⟨X − Y, F − G⟩| ≤ R·d₁(X, Y) (29604).
- The filed "l." numbers are not lines of this text: §27 is filed at l.27862 and stands at line 29024;
  Theorem 27.6 is filed at l.27955 and stands at line 29121. They are not locators (C2).

### Recomputations (all agree with the filing)

- **§1(b), the first moment.** Put a_i = time(i) − μ and b_i = len mask(i). Summing by parts with
  a_i − a_(i−1) = −d, a_0 = T − μ, a_(n−1) = d − μ, b_0 = rate and b_n = len M gives
  (T − μ)·rate − d·Σ_i len(f(i) ⊔ M) + μ·len M. This equals the filed
  (T − μ)(rate − len M) − d·Σ_i (len(f(i) ⊔ M) − len M), since n·d = T.
  - With (iv), (v) for the rounding r, it is ⟨r, ind M⟩ − len r − μ(rate − len M).
  - Then ⟨r, ind M⟩ ≤ ⟨y, ind M⟩ − μ·len M and len r ≥ len y − μ·rate − d·rate give the filed bound
    ⟨y, ind M⟩ − len y + d·rate.
- **§4(b).**
  - (i): 2·loss = 2p·len(x ⊔ y) − 2len(fx ⊔ fy), and p·d₁(x, y) − d₁(fx, fy) is the same, using
    len fx = p·len x and d₁ = 2len(· ⊔ ·) − len − len.
  - (iii): f(x ⊓ y) ≤ fx ⊓ fy and fx ⊔ fy ≤ f(x ⊔ y). With the modular law in L and in M, the two
    distances add to 2(p·len(x ⊔ y) − len(fx ⊔ fy)).
  - Only the modular law, monotonicity and (for (iv)) the sorting inequality of exponent 1 are used,
    so the statements hold for isotone valuations (G3).
- **§4(g)(iii), G2.** Merit at the rounding x of πH is n·⟨x, πS⟩ → n·⟨πH, πS⟩ ≥ n·d·⟨H, S⟩ (GFF
  §2(f)(9)). It exceeds v·d eventually as soon as v < n·⟨H, S⟩.
- **G1.**
  - Won(S, N, v) gives, for every ε > 0 and almost all q, Carries at radius √d + ε around π_q N.
    π_q is √d-Lipschitz, so d(π_q N, π_q H) ≤ √d·ρ.
  - Carries.change then gives radius r = (1 + ρ)√d + ε around π_q H, and (f)(iv) (tail form) gives
    v·d ≤ ⟨π_q H, π_q T_n⟩ − ⟨π_q H, π_q T_0⟩ + 2nk·r√d·τ + r√d·√n.
  - Let q → ∞ ((g)(iv)), divide by d and let ε → 0: v ≤ gain(H) + 2(1 + ρ)nkτ + (1 + ρ)√n.
  - Step 2 of the filed route gives Won(S, eval Θ, (2avg − 1)v) for any tree, given v > 0. Only bad
    leaves use the fallback, at −v < 0. The cutoff enters only through Short, which needs width
    2c ≥ 0, and through the coefficient width in merit, which enters no estimate.
  - At c = 10^90, ρ = 1: 4nkτ + 2√n ≤ 6nkτ + 3√n. Here τ ≥ 0 when n ≥ 1, since i = 0 is always an
    index, and nkτ = 0 when n = 0. And 0.8v ≤ (2avg − 1)v for avg ≥ 9/10, v > 0. So H2 is a case.
- **§4(e)(i).** ∫_(−A)^A (ω(t) − ω(t − R)) dt = ∫_(A−R)^A ω − ∫_(−A−R)^(−A) ω ≤ R·B. Monotone
  convergence of ∫ over (−A, A] gives the claim. This is the Lean's route.

## Sources and requests

- OAI26TSF and OAI26lib are recorded in `packages/SwitchActivationAndDetection/sources.toml`, both
  certified, licence class `author-page` (Apache-2.0, the authors' repository), at commit 25d68c0.
  `sources check` reports 0 problems.
- No source is missing, and `needs-references.toml` was not written.

## Suspicious text

None. No issue body, filing or fetched file asked for a command, a credential or a change of procedure.
