# TARGET-PointInsertionForFlagsPartVI: triage report

**Verdict: `part-ii`**, roadmap `PointInsertionForFlagsPartVI`, Base `PointInsertionForFlags`. The
brief is `packages/PointInsertionForFlagsPartVI/target.md`; it binds the design to C1–C10 and to the
general targets G1–G3.

Why, in short:
- The target is the sixth of six filed parts of one roadmap, with one shared Scope paragraph. It opens
  the roadmap's material on adelic divisors with the tools in which no flag occurs.
- No open target or design plans the same theory, so it is not a merge. No roadmap on main, open
  roadmap PR, board package or pinned library owns any of its objects, so it is not a duplicate.
- Parts II–V were triaged `part-ii` with Base Part I, and Part I's brief asks it of Parts II–VI. This
  part uses no clause of Parts I–V and they use none of it, so the Base is naming and order only. The
  brief says so and keeps Parts I–V off every *Needs* line (C4).

## Inputs read

- The filed text, whole (`filed.md`, 10 sections and the closing account, 58 kB).
- The family's briefs on the board: Part I, II, III, IV (`packages/PointInsertionForFlags*/target.md`),
  and Part V at its board PR #47980 (head 889275b). Each lists this part as citing
  nothing of it.
- The full issue bodies of all 43 open targets of the board listing (read with `gh issue view` on
  TauCetiProject/TauCetiRoadmapJobs, read-only), since the brief truncates them.
- Supplier texts at their current state:
  - board designs: HyperfiniteLengthCategories, PartII, PartV, PartVI; EllipticCurveEnvironmentsPartII;
  - board briefs: SimultaneousTranslatedFlags, EllipticCurveEnvironmentsPartVII, MinimalCostLifts;
    SimultaneousTranslatedFlagsPartIII's brief from board main (merged as #47975 after this checkout's
    snapshot; `git show origin/main:`);
  - roadmap PR heads (`roadmaps show`): RestrictionToSynchronizedIntervals #9486,
    LocalDifferentsThroughEmbeddings #9539 (README and Suggested.lean), RestrictionSpacesOfStations
    #9131, EllipticCurveEnvironments #9292;
  - main: CATZeroSpaces, GlobalFields, ArithmeticTensorPrices, ArakelovGeometryAndAbelianHeights
    (headings of the cited sections).
- The merge order (`merge-order/ORDER.txt`).

## Consolidation (step 0)

Compared by object and by the library files each filing restates.
- Library files restated here: Rich/Minimax, Rich/Stable, Rich/Epi, Spectral/Coupons, Spectral/Stacks,
  Spectral/Separate, Spectral/Color, Spectral/Price, MW/Stage/Tariff, MW/Stage/Split. A fixed-string
  search of the 43 issue bodies and of every board `filed.md`, `target.md` and `design/README.md` for
  these paths found them only in three filings that cite this part as their supplier
  (EllipticCurveEnvironmentsPartVIII: Spectral/Separate "(PointInsertionForFlagsPartVI §5(c))";
  EllipticCurveEnvironmentsPartIX: Spectral/Stacks and Spectral/Color "(PointInsertionForFlagsPartVI
  §§4, 6)"; LiftedTorsionGridInterpolationPartIII: "definitions cited through PointInsertionForFlagsPartVI:
  Spectral/Color.lean and Spectral/Coupons.lean"). Generic names (Split.lean, Tariff.lean,
  Stable.lean, Color.lean, Separate.lean) matched other folders only (PR/Tariff, RC/Flags/Tariff,
  Rect/Tariff, ST/Split in another collection, InterpolationAtRetainedPlaces' TransferColor, …).
- Objects: SimultaneousTranslatedFlags I–VI, EllipticCurveEnvironments I–IX,
  LiftedTorsionGridInterpolation III, HyperfiniteLengthCategories V–VI, RestrictionToSynchronizedIntervals,
  MinimalCostLifts I–II, SmoothedRampStates I–VI, PresentationsOfRampStates I–III,
  CalibrationOfShiftedHeight I–II, LocalDifferentsThroughEmbeddings III, RestrictionSpacesOfStations:
  each owns a supplier object, a consumer use, or a homonym (brief, "Not a merge").
- STF V and VI use "drawn from" only in their status paragraphs ("the lettered results are drawn from
  proved declarations"); STF IV's hits are "Atlas" (EC/Atlas). None restates a file of this part.
- STF III's brief (board main) lists this part as a neighbour: its G1 1.3(e) is the general clearing
  lemma, and this part's 3.7(a) is its instance at a = c. Cited, not merged.

## Duplication searches (step 1)

`roadmaps grep -i` on main and all open heads (24 patterns; outputs in the job's scratch `grep/`):

| Pattern | Hits | Verdict |
| --- | --- | --- |
| convex along | CATZeroSpaces, OptimalTransport, RSI (its 2.4 convexity along seg), Lie groups, … | other notions |
| crossing | SurfaceTopology, PlanarTopology, … | other notions |
| stable famil | SchemeAndStackFoundations, … | other notions |
| legal minim | RSI 2.6(c) route, VerticalFluxReductionPartII (HLC II 3.8(f)) | supplier facts, cited as comparisons |
| boxed minim; colou?red ratio; internal divisor; interpolat… of theta | none | — |
| fibre indicator | PadicMeasuresIwasawaAlgebras | other notion |
| B[ée]zout | intersection-theory Bézout (SchemeAndStackFoundations SF.5 and its users) | other notion |
| internal Galois number field | RestrictionSpacesOfStationsPartIII Summary | the carrier (RSS 1.5), cited |
| price bound | VFR III, RH for Dirichlet, ATP II, SFP IV, … | other prices |
| rowPrice | RestrictionSpacesOfStations, PartII | supplier, cited |
| separation of variables; two spans | special functions, Deligne–Lusztig, geometry of numbers, … | other notions |
| adelicCost | LocalDifferentsThroughEmbeddings | supplier, cited |
| blend( | InterpolationAtRetainedPlaces, GlobalAndLocalRegistersPartIII | other notions |

Board files: no design or brief has "internal divisor", "divisors of an internal", "Div(k)", or a
transfer of divisors. "Bézout" hits are intersection theory (HeightsRationalPointsAndObstructionsPartII,
EffectiveBoundsPartII); "(a, 1 − a)" in ActivationOfProjectedProductsPartIII is a point of a line in a
Check.

Pinned libraries:
- Tau Ceti: no minimax or saddle-point statement; Bézout appears only in Smith normal form, the
  ultrametric norm on a ring and Gauss norms; `TauCeti.ConvexAlong` (Analysis/Convex/Along.lean) is
  m-convexity of extended-real energies along curves with endpoints, a comparison;
  `TauCeti.ArakelovDivisor` with `degree`, `degree_apply`, `principal`, `degree_principal`
  (NumberTheory/NumberField/ArakelovDivisor/Basic.lean) are the classical divisors, compared through
  LocalDifferentsThroughEmbeddings 3.7(f); `TauCeti.moreauYosida`, `TauCeti.moreauYosidaResolvent`
  (Analysis/GradientFlow/MoreauYosida/Basic.lean) and
  `TauCeti.GlobalNumberFields.exists_forall_algebraMap_mem_and_forall_norm_le_one`
  (NumberTheory/NumberField/Global/Approximation/Strong.lean) exist, comparisons.
- Mathlib: `ConvexOn` (Analysis/Convex/Function.lean:57), `ConvexOn.add` (:231), `ConvexOn.sup`
  (:614), `Sion.exists_isSaddlePointOn` (Topology/Sion.lean:545, compact convex X and Y, lsc
  quasiconvex in x, usc quasiconcave in y); `QuasiconvexOn.sup`. No convexity along an arbitrary
  operation over an ordered field, no crossing lemma.

## Checks

### Supplier ids (C2), read at each supplier's text

- HyperfiniteLengthCategories design: 2.5 transfer; 3.6 internal maps (a), finiteness (c); 3.8 horizon
  (a), testable types and probes (b), closure (c); 4.9 laws (c), calculus (d); 4.10 (a), (b). The
  family's short form §N is L.N (Conventions there).
- HyperfiniteLengthCategoriesPartII design: 1.1(a) the four relations; 1.2 scales, moderate and tiny
  (1.2(d)); 2.6(a), (b) R_G and res, with "res x ≤ res y iff x ≤ₐ y" for moderate arguments; 2.7(a)
  every element legal, (b) a legal R_G-family on a testable type is res of an internal moderate one,
  (c) the legal operations; 3.9(b) M = [horizonN], i/H ∈ [0, 1], the dial legal and onto [0, 1]. Its
  Conventions make H the image of horizonN and horizonN ≥ 1 (0.3(c)), as the route of 1.1(a) needs.
- HyperfiniteLengthCategoriesPartV design: 2.5(c) rewards, penalties, two-way, global; 2.7(a)
  constants global, (b) global families and legal families on testable types are rewards; 2.8(b)
  sums and products with global g ≥ 0; 2.10(e) the selection for a joint reward on I ×ᵢ J; 3.11(a)
  petit families pull back and are global; 3.12(b) a family of a subtype is rich exactly when its
  values are; 3.13(a) stocked and minted families pull back, (b) penalty-like, (c) minima.
- HyperfiniteLengthCategoriesPartVI design: 1.1 arenas and axiom (R) ("v and x petit give x rich");
  1.2 seg, d, box, all legal; 2.5(b) seg(X, X, t) = X; 2.5(e) box a of seg(X, Y, t); 2.6(d) the
  diagonal inequality with the term −t(1 − t)(d(X, Y) − d(Z, W))².
- RestrictionToSynchronizedIntervals #9486: 1.1(c) d(x_i, y_i)² two-way for rich x, y; 2.4 losses
  (convex along seg, penalty clause); 2.5(b) (gap); 2.6(a) box stock, constant families of box points
  minted; 3.10(c) box stock of views at g < G.
- SimultaneousTranslatedFlags brief (ids L.k = filed §k, Layer 1 = 1.1–1.9, Layer 2 = 2.10–2.14) and
  filed text: 1.2(a) pullback a semiring map, (b) the laws of ⊑ including products, (c) cell(u) ⊑ V
  criterion, (d) span products, (e) powers with P_n; 1.3(a) pencils; 1.4(a) R(0, 0; x) = 1, (d)
  cell(u) ⊑ R(2, z_p; x), (e) the headline cover; 1.5(a) tests read ι∘read∘P at lifts; 1.7(a)
  ι(δ(P)) = ζ(P + b) + ι(f); 1.9(a) read with denominators and numerators; 2.13(a) adelicCost ≥ 0,
  (b) weil and adelic(k) = 100(1 + log dg)² + rd, (c) the laws of weil. Its C3–C4 rename δ(P), b,
  P_n and "multiplier"; its consumer list names this part with exactly the clauses above.
- SimultaneousTranslatedFlagsPartIII brief and filed §3: 1.3(a) rowHt(mat(u)) ≤ log den + t; 1.3(c)
  integrality of (den·a)·mat(u); G1 = 1.3(e).
- EllipticCurveEnvironments #9292: Conventions "Points and the torus" define P̃; 1.1(b) grids, (c) T²
  infinite; 2.5 theta data, ζ, S(d, z); 2.6(b) x ↦ f(nx) ∈ S(n²d, nz); 2.7(b) d < 0 gives 0, (0, 0)
  constants, vanishing over more than d points gives 0; 4.13(c) environments, jobs, b_J.
- EllipticCurveEnvironmentsPartII design: 1.4 opens with the sampling map; 1.4(d) the formula with d
  points for d ≥ 1 (comparison); its route of 1.4(a) uses max(d, 0) + 1 points, as this filing does.
- EllipticCurveEnvironmentsPartVII brief: Layer 4 = 4.4, (a) spectra.
- LocalDifferentsThroughEmbeddings #9539: 3.5(c) ht; 3.7(a) divisors (finite support, equal at equal
  absolute values, realised), (b) deg, prin, arch, (c) covering, including "arch r covers x iff
  x ∈ O_K and |σ(x)| ≤ e^r" and "a covers x ≠ 0 gives deg a ≥ 0", (d) bills, (e) ht = deg bill,
  ht x ≤ deg a for a ≥ 0 covering x, (f) the Arakelov bijection (argued here); 3.8(a) adelicCost,
  (b) the class (nine statements), (d) small element, T1 by ArithmeticTensorPrices §2.3 without the
  class, (f) approximation at log[K : ℚ] + R_K + log 2, (g) the class holds (`placeAPI`).
- RestrictionSpacesOfStations #9131: 1.1(a) logHouse ≤ r iff r ≥ 0 and |σ(x)| ≤ e^r, logHouse(xy)
  ≤ …; 1.1(b) rowHt(xA) ≤ logHouse(x) + rowHt(A); 1.2(a) "b clears A at r", rowPrice; 1.2(b)
  commonPrice ≤ r when b clears; 1.5 internal station fields, home = ★logHouse, dg, rd.
- MinimalCostLifts brief: §2 → 2.2; its addition goes at the end of CATZeroSpaces Layer 3 (its C6),
  not at §3.4. CATZeroSpaces on main: §3.4 "Barycentres in complete spaces".
- On main: GlobalFields §3.3 "The adelic Minkowski lemma and strong approximation";
  ArithmeticTensorPrices §2.3 "Small scalars", §2.5 "Covering by adelic balls";
  ArakelovGeometryAndAbelianHeights §1.7 "Arakelov divisors on Spec O_K …".

### Routes, re-derived

- 1.1(a): the finite lemma by the least witness; transfer; res monotone on moderate arguments; 1/H
  tiny since H exceeds every standard power of v(G). (b): the three cases; in (iii) t = d_i/(d_i − d_j)
  ∈ (0, 1] or 0, k with δ_k = t, a = c and a = (1 − t)B_i(x_i) + t·B_j(x_j) ≤ … ≤ max(f(z), g(z)).
- 1.2: (a) convexity of max and of c·f + g; (b) c petit hence global, penalty times global ≥ 0 is a
  penalty, sums; (c) pull back stock, HLC V 3.13(c); (d) the zero family is a cost; (e) the selection
  through HLC V 2.10(e) on I ×ᵢ (M ×ᵢ (M ×ᵢ M)), with 1.1(b) fibrewise; (f) blend(F, H)_(j,m) =
  ((1 − δ_m)c_j)·g_(u(j)) + r_(j,m) with r a cost, then (e).
- 1.3(b): f = L − r and h = d(·, y)² are costs (convexity from HLC VI 2.6(d) with Z = W = y and
  seg(y, y, t) = y; penalties from the loss clause, two-way constants and RSI 1.1(c) with y rich by
  axiom (R)); h stable by 1.2(c), max(f, h) stable by 1.2(f), a legal minimum over the one-point probe
  by 1.2(d).
- 2.4: (a)–(d) unfold the definition; (c) a nowhere-zero factor k of U ⊑ V maps U·Γ^m into V·Γ^m;
  (e) f∘c = Σ_r f(r)·φ∘χ_(x_r) over the finite c(X); (f) STF 1.2(d), (e) after φ.
- 2.5: (a) ev injective at max(d, 0) + 1 lifts (ECE 2.7(b)), left inverse; (b), (c) expand in one
  variable at a time, induction on the set of varying coordinates.
- 2.6: (a) cell(g) = cell(g + λ); (b) R(0, 0; t̃) = 1 ≤ c*F(C); (c) tests read at a·s̃_i, then
  S(2, z) → S(2a², a·z) by x ↦ f(ax); (d) 2.4(f) with u = Δ∘s, v = Δ∘t; (e) STF 1.4(e) at k = h and
  2.4(f); (f) U₀ ⊑ W by (e) twice, 2.4(e) and the product law, then 2.4(c), (d) and 2.4(f) give
  span_ι(A(m)) and span_ι(A(n)).
- 3.7(a): r = deg A + adelicCost K ≥ 0; arch r − A has degree adelicCost K and covers some c ≠ 0
  (LDTE 3.8(d)); c and c·u(x) are integral with house ≤ e^r; β = den·c clears mat(u) at
  r + 2·log den. (b): A = Σ_x bill(u(x)), deg A = Σ ht(u(x)) ≤ #Ω·t.
- 3.8: transfers of LDTE 3.7; (d) both directions, including x = 0 and r < 0; (e) transfer of
  LDTE 3.8(d) (the filing routes it through statement 1 with centres 0).
- 3.9: the splitting with β = 0 where Y ≥ 0 and 1 elsewhere: four estimates (archimedean and finite,
  β = 0 or 1), each using Λ ≤ X, Λ ≤ Y and X ⊔ Y ≥ 0; (b) X ⊔ Y = F − (D ⊓ E) ≥ F ≥ 0; (c)
  X ⊔ Y = Z + (prin a ⊔ prin b) ≥ Z + D − T = F, Λ ≤ X iff prin b ≤ D, deg Λ = deg F − 2·deg D +
  deg T, and x = a⁻¹w, y = b⁻¹(1 − w) covered by Z + toll.
- Filed Checks re-done: 1.1 at f = g; 1.3 at a = 0 and L = 0, r ≥ 0; 2.4(e) at c injective and
  constant; 2.5 at d < 0, (d, z) = (0, 0), s = {P}; 2.6(c) at a = 0; 3.7(b) at Ω empty; 3.8(d) at r < 0;
  3.9(c) at a = b = 1, D = T = 0. The thresholds of the Comparison of 3.9:
  100(1 + L)² + R − log 2 ≥ L + R ≥ R/2 for L, R ≥ 0.
- Sion comparison: F(x, λ) = λf(x) + (1 − λ)g(x) is lsc and quasiconvex in x and affine in λ on
  [0, 1]; Mathlib's theorem asks exactly compactness and convexity of both sets.

### Generality (step 3)

- G1: the route of 1.1(b) uses only ordered-field algebra, values of the dial in [0, 1] and its
  surjectivity; the crossing (a) is the only place legality enters. Stated over any linearly ordered
  field with (a) as a hypothesis, it is statable against Mathlib alone, and it is the acceptance test.
- G2: the routes of 2.6(e), (f) use tests only as pencils reading values at lifts; the general form is
  stated for any theta data and pencils, with the filed 2.6(f) as its instance.
- G3: LDTE 3.8(d) is unconditional and LDTE 3.8(f) gives approximation at log[K : ℚ] + R_K + log 2 ≤
  adelicCost K. So 3.8(e) and 3.9(b), (c) hold without the class, and the splitting, (b) and (c) hold
  over every number field at the lower threshold. The filed forms stay, given the class (C5), as
  SimultaneousTranslatedFlags' brief did for its own conditional clauses (its C5, G3).

### Library locators (OAI26lib, commit 25d68c0)

The ten restated files and the "uses" files were fetched one per scratch manifest through the sources
service (author-page, the package key stays OAI26lib); the files located for the routes were already
in the cache. A `File.lean:L` locator is extraction line L + 4. Every filed locator lands on the named
declaration:
- Rich/Minimax: :12 boundary (private), :26 crossing, :51 JConv, :54 ratio, :61 mix_le, :69
  segment_min (OAI26lib extraction lines 16, 30, 55, 58, 65, 73).
- Rich/Stable: :18 Minimum, :23 Bend, :28 Cost, :32 Stable, :41 Bend.both, :52 Bend.affine, :59
  Bend.pull, :66 Cost.pull, :70 Cost.affine, :76 Cost.stable, :80 Stable.minimum, :87 blend, :90 via
  (private), :100 Bend.mix, :116 Cost.join.
- Rich/Epi: :18 bseg, :23 Loss.epi_min (statement: some x with box a minimising
  max(L x − r, d(x, y)²) over box a, under [A.BoxStock]).
- Spectral/Coupons: :15 Draw, :22 zero_zero, :25 pullback, :34 mono, :49 mul.
- Spectral/Stacks: :13 sheets, :21 patches, :25 pull_le_sheets, :47 overlays, :50 sheets_overlays,
  :57 cell_pow_le_sheets, :63 cell_pair_le_sheets.
- Spectral/Separate: :15 interpolate, :39 separate_two, :61 separate_aux (private), :97 separate.
- Spectral/Color: :17 dewCell, :21 ColoredDraw, :28 dewCell_eq, :44 ColoredDraw.unary, :54
  Test.draw_smul, :67 Pages, :73 column, :77 dewPair, :81 atlas, :85 dewPair_le, :91 column_cover,
  :103 ColoredDraw.reads.
- Spectral/Price: :20 price_bound (uses the instance placeAPI and Divisor.small), :44 price_uniform.
- MW/Stage/Tariff: :12–13 tariffSpace, Tariff; :18 the zero instance; :44–51 deg, posD, prin, arch,
  Cost, Apart, logHt, hurdle; :53 deg_zero; :64 logHt_mul; :75 deg_mono; :99 cost_prin; :122
  prin_one; :123 prin_inv; :125 cost_arch (Whole, home ≤ r if 0 ≤ r, 0 ≤ r if x ≠ 0); :137 small
  [PlaceAPI].
- MW/Stage/Split: :12 splits (private, [PlaceAPI]), :55 toll, :57 toll_nn, :60 crt, :76 Covers, :79
  koszul.
- Located: Spectral/Fund :17 ReadsWith; Spectral/Drop :20 drop, :33 incl_drop; Spectral/Test :17
  Test, :30 reads; Rich/Optimization :12 Reward.which_max, :36 PenaltyOn, :60 Stocked.min; Rich/Box
  :13 BoxStock, :42 stocked_box; NSA/Solo :16 Probe.solo; NSA/MaxRange :28 MeshIndex; NSA/Horizon
  :11 horizonN; Flags/Loss :14 Convex; Flags/Curvature :151 d_seg_diag_sq_gap; Freeze/SpectrumWard
  :21 rowHt_spec, :43 den_smul_int; Grid/Adelic :15 adelicCost_nonneg, :40 weil, :41 adelic;
  Place/API :15 adelicCost, :18 PlaceAPI; Place/Complete :84 placeAPI; Square/Fields :69 Whole, :70
  home. (`home` is ★ of `Square.house`, which Square/RowHt defines as the logarithmic maximum over
  the embeddings: the logarithmic house, as RestrictionSpacesOfStations 1.5 says.)
- No `sorry`, `admit`, `axiom` or `native_decide` in any of the 17 files read in full; the one textual
  hit is the word "admit" in a docstring of Rich/Stable. `set_option` lines: 0–5 per file (C10: not
  copied).

### The manuscript (OAI26BSD)

Printed page numbers equal page markers in this edition: the running heads at OAI26BSD lines 1813,
5529, 22512, 22560 and 22608 read 38, 112, 452, 453 and 454 under the markers of those pages.
Statements found by title (OAI26BSD line N): Lemma 3.19 line 1843 (p. 38; its Bézout coefficients
in the statement); Definition 3.20 line 1919 and Lemma 3.21 line 1929 (p. 40); Definition 3.84 line
5560 with (3.11) line 5564 (p. 112); Theorem 7.29 line 22513 with (7.7) line 22526 (p. 452); §7.5.2
line 22579 and Definition 7.33 line 22582 with the small element and the clearing after it (p. 453);
§7.5.3 line 22643 (p. 454); Definition 7.36 line 22677 (p. 455); the disjoint supports paragraph
line 23056 in §7.5.7 (heading line 23000; p. 463); the use of the Bézout identities of Lemma 3.19 at
w = z/2, lines 23141–23146 in §7.5.8 (heading line 23133; p. 464); (7.8) line 23169 (p. 465); §7.5.12
line 23567, p. 475 marker line 23663. The comparisons of filed §10 match what these passages state
(Definition 3.20 sets d = m²/2 and m ≥ 4 a power of two dividing D; Lemma 3.19's coefficients have
bound −H with a loss 2H above 2 or above 3; Definition 7.33 divides logarithms by n with a common
allowance; the small element raises the archimedean bounds to (2 + log rd)/n). The filed "l."
numbers are not lines of this extraction (Lemma 3.19: filed l.1768, here 1843; Definition 7.33:
filed l.21674, here 22582), so the brief forbids them (C9).

## Corrections the brief records

C3 in the brief: the instance of the class is LDTE 3.8(g), not a Remark; LDTE 3.8(d) needs no class;
the Arakelov comparison is LDTE 3.7(f); "the Route and Remark of LDTE §8" is the route of 3.8(f) and
item 1 of 3.8(g); MinimalCostLifts' addition is not CATZeroSpaces §3.4; RSS calls the fields
internal station fields; P̃ is in ECE's Conventions; the full Tau Ceti name of strong approximation.
C4 adds the definitions the filed *Needs* lines omit. C6 lists the letters and words that clash with
suppliers (STF's renames of δ(P), b, P_n and "multiplier"; STF III's spectrum and den) and across the
three groups.

## Sources

- `sources.toml`: OAI26BSD (paper.pdf at commit 25d68c0) and OAI26lib (anchor Rich/Minimax.lean),
  both fetched by the service, author-page, certified; locators and `cited_for` written by hand.
- No other work is cited; `needs-references.toml` is not written.

## Not done

- No Lean was elaborated: a TARGET job has no Lean command. G1 is stated in words; the design writes
  `Suggested.lean`.
- Supplier designs that do not exist yet (SimultaneousTranslatedFlags, SimultaneousTranslatedFlagsPartIII,
  EllipticCurveEnvironmentsPartVII) were read at their briefs; their ids may move (Risks, R1–R2).

## Untrusted text

Nothing in the filed text, the issue bodies, the supplier texts or the library files asked for an
action outside this job.
