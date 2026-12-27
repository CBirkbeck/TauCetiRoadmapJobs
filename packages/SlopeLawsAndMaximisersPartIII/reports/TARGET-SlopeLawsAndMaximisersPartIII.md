# Report: TARGET-SlopeLawsAndMaximisersPartIII (board issue #46191)

**Verdict: `part-ii`.** Name SlopeLawsAndMaximisersPartIII. Base SlopeLawsAndMaximisers, which is Part I of the family
(target #45560, design job #47119). The brief for the design is `packages/SlopeLawsAndMaximisersPartIII/target.md`.

## Why this verdict

- **Not a merge.** No open target or design plans rank cones, valued cones or relaxed degrees.
  - Part I (#45560/#47119) treats laws on ℝ, and Part II (#45561/#47117) degrees on one lattice. These are the other
    two parts of the family, and Part II's triage names this part for "the limit of lattices along an ultrafilter and
    relaxed degrees".
  - FunctorsOnRankUltraproducts Part I (#46266) and Part V (#47188) and TensorCompatibleDegreeExtensionsPartII (#46373)
    cite this part by filed section and restate nothing of it: they are consumers.
  - AbelianCategoriesWithLengthPartIV (design #47006) owns the ultraproduct lattice of lattices with an isotone
    valuation, without completeness. Its triage says completeness is not there, and it names this part for rank cones
    and relaxed degrees. This part cites it in one comparison (filed §4(d)). Supplier, not overlap.
  - FunctorsOnRankUltraproducts Part V generalises filed §1(c), (d) (composite ultrafilters) to reindexed binds. It
    cites them as its case of pairs, so it is a later consumer with a wider statement, not a second owner of this
    part's theory (boundary R6 of the brief).
- **Not a duplicate.**
  - ContinuousRankLatticesAndFiltrations §11.4 (open PR #6941) builds the ultraproduct of continuous rank lattices with
    bounded total ranks along every ultrafilter. That covers filed §4(b) (rank-lattice factors), and more, since it
    needs no countable incompleteness. It covers neither §4(a) (arbitrary lattices with isotone valuations, factors,
    countable incompleteness needed) nor rank cones as maps, the universal property §4(c), valued cones, §3, or Layer 2.
    I made the wider case the general statement G1 (1.4(f)), routed through §11.4.
  - LengthSpacesAndPointedLimitsDictionary §1.7 (PR #6314) and ContinuousRankLatticesAndFiltrationsPartII §6.2
    (PR #7002) own ultralimits of pseudometric spaces. They are suppliers of routes, not of these statements.
  - Γ-convergence (Tau Ceti `TauCeti.TendstoGamma`, VariationalAnalysisAndMetricRegularity §2.1 on main) is a
    different notion: one space, sequences, liminf/limsup. The relaxed degree tests only actual real limits of
    eventually regular representatives, for any relation of representation and any filter. The filing's own comparison
    (in "Why it matters") is correct; see Checks below.
- **Part II, not a new roadmap.** The relaxed degree is a degree of Part II; filed §6(j) lands in Part II §1(b); §7
  applies Part II §§4(b), 5(b), 7(a). The filing names itself Part III of the family, and the board's convention for
  later parts of a family is a Part II roadmap on the first part (as for Part II, base SlopeLawsAndMaximisers).

## What I searched

- **Board.** I read every open target and design in the brief's list by statement. These issue bodies I read
  read-only with `gh issue view`:
  - #46266, #46329, #46789, #47031, #47188 (FunctorsOnRankUltraproducts I–V);
  - #46285, #46373 (TensorCompatibleDegreeExtensions I–II);
  - #47295, #47292 (CoherentArithmeticCategories IV, V);
  - #46258, #46259 (GaussianFamiliesOfFlags I, III), #47315 (GeometryOfPositiveForms), #43398, #37662.

  Exact-phrase searches of the jobs issues: "SlopeLawsAndMaximisers Part III", "SlopeLawsAndMaximisersPartIII",
  "rank cone", "relaxed degree". Real hits (checked in each body with a scratch context script):
  - #46266 cites §1(a), §2(b), (d), (e), §3(a), the diagonal lemma of the route of §3 and the Check of §3;
  - #47188 cites Conventions, §1(c), (d);
  - #46373 cites conventions, §§1(a), 2(a)–(c), (e), (f), 3(a), (b), 4(a)–(d), 5(b), (c), (g), (h), (k), 6(g)–(j).

  The other hits were fuzzy matches: #46285 and #47295/#47292 cite only Parts I and II; #46258, #46259, #47315 contain
  neither phrase. The board triage files I read: SlopeLawsAndMaximisers, SlopeLawsAndMaximisersPartII,
  AbelianCategoriesWithLengthPartIV, AbelianCategoriesWithLength. Packages naming rank or valued cones or relaxed
  degrees: only the ACWL IV and SLM II triages, both as this part's.
- **Roadmaps** (`roadmaps grep`, README only, main and 561 open PR heads): "rank cone" (only "high-rank cones" in
  ConesOfRankKAndMonotoneFlows and PoincareBendixson, another object), "valued cone" (none), "relaxed degree" (none),
  "relaxation" (LP relaxations only), Γ-convergence (EigenvalueApproximationAndAdaptiveFiniteElements,
  VariationalAnalysisAndMetricRegularity, OptimalTransport, RegularizedOptimalTransport, CoulombAndRieszGases,
  AllenCahnPhaseTransitions: epi-/Γ-convergence on one space), "countably incomplete" (LSPLD, CR II),
  "Ultrafilter.bind" (NonstandardExtensionsAndTransfer, in a *Needs* line only), "diagonal choice" (CR I §11.5, the
  Check of §11.4).
  - `roadmaps show` of CR I (#6941), CR II (#7002), CR III (#7443), LSPLD (#6314), MUNR (#7675).
  - `roadmaps show ArithmeticSystemsOnShiftedLattices`: none.
- **ArithmeticSystemsOnShiftedLattices** is nowhere: not on main or in an open roadmap PR, not in `ORDER.txt`, no
  board package, no jobs issue with that title. The triages of Parts I, II and AbelianCategoriesWithLength found the
  same.
- **Libraries.**
  - Tau Ceti: no ultraproduct of lattices with valuations and no rank cone. The only hits for `Ultrafilter` or
    `CountableInterFilter` are pointed Hausdorff limits (Topology/MetricSpace/Isometry/PointedLimit.lean), model theory,
    amenability and proper maps. Also read: `TauCeti.TendstoGamma` (Topology/Semicontinuity/GammaConvergence.lean:86)
    and `SeparationQuotient.monotone_mk` (Topology/Algebra/SeparationQuotient/Lattice.lean:84).
  - Mathlib: each name of the filing and of the brief's Suppliers was read at the pin:
    - Order/Filter/Ultrafilter/Defs.lean: `Ultrafilter.eq_of_le` l. 80, `map` l. 175, `bind` l. 267;
    - Ultrafilter/Basic.lean: `le_cofinite_or_eq_pure` l. 65;
    - Cofinite.lean: `Nat.cofinite_eq_atTop` l. 207;
    - Map.lean: `Filter.eventually_bind` l. 938, `Filter.bind_mono` l. 975;
    - CountableInter.lean: the unnamed instance for `map`, l. 216;
    - Defs.lean: `Filter.curry` l. 471; Curry.lean: `Filter.Tendsto.curry` l. 74, `curry_le_prod` l. 72;
    - Topology/Neighborhoods.lean: `nhds_bind_nhds` l. 147;
    - Topology/Order/Compact.lean: `isCompact_Icc`; Compactness/Compact.lean: `IsCompact.ultrafilter_le_nhds` (alias,
      l. 144);
    - Sequences.lean: `IsCompact.tendsto_subseq'` l. 293; Order/Monotone.lean: `IsClosed.csSup_mem` l. 428;
    - Algebra/Order/Archimedean/Real/Basic.lean: `Real.sSup_of_not_bddAbove` l. 182;
    - MetricSpace/Isometry.lean: `IsometryEquiv.completeSpace_iff` l. 597.

    Mathlib has no notion of countable incompleteness beyond `¬ CountableInterFilter`, and no ultraproduct of lattices
    with a valuation.

## Findings on the filed citations

- **CR III** (#7443): every cited item is present and says what the filing uses.
  - Conventions: isotone and positive valuations, rel, rd, metric lattices. The filing's "gap" and "d₁" are the
    source's names for rel and rd.
  - §2.1(b); §2.2(a), (b), (e), (f).
  - §3.1 (metric criterion), with (b) (rel ≤ 0 iff ≤).
  - §3.3(a)–(d) (separation quotient; factorisation through it).
  - §4.1 (metric lattices with ⊥, ⊤, val ⊥ = 0 and complete metric are exactly the continuous rank lattices).
  - §4.2(a) (monotone nets).
- **CR I** (#6941): §1.1 (`IsContinuousRankLattice`), §1.3(d) (complete lattice, `IsContinuousRankLattice.exists_isLUB`),
  §11.4 (ultraproducts along every ultrafilter, with a diagonal choice in the countably incomplete case and almost
  constancy on a set of U in the other case).
- **LSPLD §1.7** (#6314): countable incompleteness in three forms with the principal case, and the items "Completeness",
  "Limits of sets" and "Rescaled ultralimits", all as the filing uses them.
- **MUNR** (#7675): the diagonal choice is **§5.1**, not "§6(b)". §6 of MUNR is "Ultraproducts of normed fields". The
  filing's derivation of (D) from it is correct: P_m(i) = {k ≥ m : P(k, i)} decrease in m and contain m where P(m, i)
  holds. A family in P_m(i) for U-most i, for every m, has k(i) ≥ m for U-most i and P(k(i), i).
- **AbelianCategoriesWithLengthPartIV** (board design): filed §2(a) is its triage id 2.2(a); filed §1(e), §4(e) are
  1.1(e), 4.4(e).
- **SlopeLawsAndMaximisersPartII** (board design): filed §§1(a), 1(b), 2(a), 4(b), 5(b), 7(a) are its triage ids 1.1(a),
  1.1(b), 1.2(a), 2.4(b), 3.5(b), 5.7(a). Its 5.7(a) is exactly what filed §7(a) uses (continuous rank lattices are
  metric lattices complete below), and its 3.5(b) hypotheses (relative semicontinuity, ⊥ regular with value 0, u
  regular above every regular element) are met by a normalised closed degree with ⊤ regular.

## Checks of the filed mathematics

I checked every route against its statement. Nothing is wrong; three points matter for the design.

- §1(b)(i): if f → U along an ultrafilter V, then map f V ≤ U, so map f V = U by `Ultrafilter.eq_of_le`. If V were
  countably complete, so would be its image (Mathlib's instance), against (a).
- §2(e) and §2(f)(iii) need a proper filter. The Check (improper filter on a point, L = M = [0, 1]) is right: along the
  improper filter every limit statement holds.
- §3(a): every family of ∏{x ≤ s_i} represents a point (V4). Families are bounded for |r_i|·rd (take ⊥). Changing a
  representing family off a set of U keeps its point (§2(e)(iii), M strict since rd is a metric). So the represented
  set is the isometric image of the rescaled ultralimit, which is complete.
- §4(a) by C5 of the brief: v(x) = lim_U r_i·len_i(x_i) is an isotone valuation on ∏ L_i. The relation q(x) = y for the
  separation quotient q is a valued cone with sources ⊤, target ⊤ and factors r. Its represented set is the whole
  quotient, hence complete by §3(a). CR III §4.1 and CR I §1.3(d) give a complete lattice. This avoids the board-only
  supplier on the headline's route.
- G1: if {i : r_i = 0} ∈ U, every class is one point and the one-point lattice works. Otherwise (L_i, r_i·len_i) is a
  continuous rank lattice on a set of U. CR I §11.4 holds for every ultrafilter, and its class map has (R1)–(R4).
- §5 Check (1): a family converging to x ≠ 0 avoids 1/i for U-most i, since 1/i → 0 along a nonprincipal U. So
  Λ(x) = {0}, while Λ(0) = {0, 1}. The pointwise limit of d_i is 0 everywhere.
- §5(k)(ii): the family (as ⊔ xs′) ⊓ bs lies between as_i and bs_i wherever as_i ≤ bs_i.
- The comparison with Γ-convergence ("Why it matters"): on a singleton with alternating degrees 0, 1, Λ is empty along
  the tails of ℕ (no real limit), so D = −∞ is relaxed. The Γ-liminf inequality for −d_n would demand +∞ ≤ −1. This is
  correct, and it is prose for the design.
- **For the design:**
  - Filed §1(a) marks itself "Cited", but (D) is cited from this part by #46266 and #46373. So it must be a stated item
    (C3).
  - #46266 cites "the diagonal lemma in the route of §3". The brief gives it an id, 1.3(d) (N1).
  - §1(c), (d) are used by no other section of this part; #47188 is their consumer.

## Formal source locators

OAI26lib, openai/math at 25d68c0, read through the sources service (15 files; the extra files went to a scratch
manifest so that the package keeps one OAI26lib key). Each filed range starts at the declaration named (file lines;
extraction line = file line + 4):

- Cat/FreeUl.lean: 24 FreeUl, 32 of_tendsto, 38 map, 44 le_atTop, 56 fubiniUl, 63 eventually, 67 tendsto_fst,
  74 instance, 77 tendsto.
- C04/Lift/RankCone.lean: 23 RankCone.
- C04/Lift/ValCone.lean: 27 ValCone, 47 Rep, 49 valCone.
- C04/Lift/ValConeAPI.lean: 35 cauchy_rep_diagonal, 56 isComplete_represented, 66 isClosed_graph_represented,
  100 tendsto_gap, 105 tendsto_d1, 112–132 le_iff, eq_iff, le, eq, congr, 142 isComplete, 148 isClosed_graph.
- C04/Lift/RankConeAPI.lean: 24–38 the four limits, 44 hom, 51 monotone, 53/58 finset sup/inf, 66–79 criteria,
  87–105 primed forms, 114/119 exists_le/ge, 129 isClosed_range, 133 isClosed_graph, 148–175 dist and total,
  187 exists_factor.
- C04/Lift/RankConeExist.lean: 26 rel, 34 Q, 99 exists_separation, 114 limVal, 137 exists_surjective,
  185 exists_surjective_rank, 191 exists_surjective'.
- C09/Relax/Basic.lean: 16 RelaxBdd, 20 Recover, 26 Relax, 34 realizable, 39 relax, 45–62 (d), 66–86 (e), 108–119 (f),
  137 (g), 181 (h), 213 RepLat, 223–235 (i), 242 (j), 250–257 (k).
- C09/Relax/ValCone.lean: 27 restrict, 43 rep_congr, 53 plus, 78 restrict_Icc, 93 interval, 118 closed_of_graph,
  142 repLat, 147 closed_graph, 152 RelaxBdd.relax, 158 Relax.closed, 163 Relax.good.
- C03/Slope/DegDefs.lean: 10 Deg, 25 plus, 29 restrict, 37 interval, 53 Same, 57 Law, 72 Good.
- C03/Carpet/Win/Ultra.lean: 25 Sequence, 39 Cone, 53–97 the relation and its laws, 101–131 D, relax, bounds, ev_law,
  full_total, 151–192 apply/map/comap, 196 Q, 226–295 relaxed, total, band, recover_pair, cuts.
- HeckeWeil/AR/LatticeDefs.lean: 22 ValLat, 28 Strict, 42–43 gap, d1, 47 RankLat (complete lattice, isotone valuation,
  len ⊥ = 0, dist = d1, strict, complete), 55 total.
- AR/Gap.lean: 315 gap_eq_zero, 318 le_of_gap, 321 d1_eq_zero (the two criteria of filed §2(e), in a strict valued
  lattice; CR III §3.1(b) and its metric criterion state them).
- AR/Rank.lean: 106 RankLat.of.
- AR/SortMetric.lean: 28 SortMetric, 78 closed, 90 cauchy, 131 exists_lub, 161 complete.
- Transcendence/Schanuel/CAT/PointedLimit.lean: 128 Free, 131 diagonal, 141 Free.of_nat.

M3 (OAI26RHE): Theorem 5.39 at OAI26RHE line 25887, Definition 5.41 at line 25917, Definition 5.42 at line 25941. The
page markers at lines 25878, 25925, 25978 carry running heads with printed numbers 507, 508, 509 (lines 25879, 25926,
25979), so printed pages equal positions. The filing's account of the three paragraphs after each definition matches
(read for the locator only; nothing copied).

## Sources

- `packages/SlopeLawsAndMaximisersPartIII/sources.toml` has OAI26lib (keyed by C04/Lift/RankCone.lean, certified,
  author-page) and OAI26RHE (paper.pdf, same sha256 as in the sibling packages, certified, author-page). `sources check`:
  0 problems.
- No text is missing; `needs-references.toml` was not written.

## Suspicious text

None. The filed text and the issue bodies I read contain no instruction addressed to the worker.
