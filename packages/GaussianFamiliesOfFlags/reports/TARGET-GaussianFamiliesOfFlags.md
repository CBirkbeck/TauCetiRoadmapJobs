# TARGET-GaussianFamiliesOfFlags: triage report

Verdict **design**, name **GaussianFamiliesOfFlags**, no base. The brief is `packages/GaussianFamiliesOfFlags/target.md`.

The board issue is #46258, filed as Part I of a four-group family. Part III is #46259. The full
filed text is `packages/GaussianFamiliesOfFlags/filed.md` (58 586 bytes), and it was read whole.

## 1. What was searched

### Roadmap and board inventory

- **Main checkout.** `TauCetiRoadmap/` and `Completed/` were listed for every roadmap the filing
  names:
  - present on main: CATZeroSpaces, StandardDistributions, StochasticOrders and
    TateShafarevichFiniteness;
  - absent from main: ArithmeticSystemsOnShiftedLattices, every CRLF part, InternalWeakCurves,
    TensorizationAndEdgeCollisions, SwitchActivationAndDetection, PreparationAtComplexPlaces,
    EllipticCurveTorsorPointsPartV and ExtractionOfGaussianFlags.
- **Open roadmap pull requests.** The job's index of 182 open pull requests was read. Its relevant
  entries:
  - CRLF I–IV, as #6941, #7002, #7443 and #7652;
  - LatticeSystemsWithRealScalingAndPlaces, as #7030;
  - ExtractionOfGaussianFlags I–VI;
  - RankAndOrderOfVanishing.

  ArithmeticSystemsOnShiftedLattices is not among them.
- **Board packages.** The packages folder (2 220 entries) and the board-packages index were
  checked. Packages exist for CRLF I–IV, InternalWeakCurves, EllipticCurveTorsorPointsPartV,
  TensorizationAndEdgeCollisions I–II, SwitchActivationAndDetection I–VI, PreparationAtComplexPlaces
  I–III, SlopeLawsAndMaximisers, QuadraticDistanceLattices and OppositeLengthCategories. None is
  named ArithmeticSystemsOnShiftedLattices.
- **Merge order.** `merge-order/ORDER.txt` places CRLF I at 6, CRLF III at 7,
  LatticeSystemsWithRealScalingAndPlaces at 8, CRLF IV at 9, CRLF II at 572, ExtractionOfGaussianFlags
  at 627 and EllipticCurveTorsorPointsPartV at 643. ASSL, SlopeLawsAndMaximisers, InternalWeakCurves
  and every consumer of this roadmap are unordered.
- **Board issues** (read-only `gh issue list -R TauCetiProject/TauCetiRoadmapJobs`):
  - the search "Gaussian families of flags" in titles finds only #46258 and #46259;
  - "shifted lattices" in titles finds nothing;
  - "ArithmeticSystemsOnShiftedLattices" in bodies finds only designs that cite it (SlopeLawsAndMaximisers,
    SwitchActivationAndDetection, TensorizationAndEdgeCollisions, PreparationAtComplexPlaces,
    AbelianCategoriesWithLength and others).

  No issue files ASSL itself.

### Three earlier briefs on the same supplier

Three earlier briefs reached the same conclusion about ASSL and replaced it:

- `packages/AbelianCategoriesWithLength/target.md` C2 replaces it by CRLF §1.1 with CRLF III §4.1;
- `packages/SlopeLawsAndMaximisers/target.md` C2 lets Part I own ASSL §4;
- `packages/SimultaneousGaussianFrames/target.md` cites it in prose only.

### Searches by object

The vocabulary searched was "flags presentation", "Hadamard cone", "joint score law", "displacement
law", "rank lattice", "stop-loss", "rank distance", "continuous rank lattice", "filtrations of a
rank lattice", "complete sublattice" and "weighted product" (`roadmaps grep -i --readme-only`).
- The only owner of filtrations of rank lattices is the CRLF family, with
  LatticeSystemsWithRealScalingAndPlaces.
- "Displacement law" has one unrelated hit (BranchingRandomWalks).
- "Rank lattice" hits are lattices of ℤ-rank.
- "Complete sublattice" has no roadmap hit.

### Reading CRLF I–IV

The four READMEs were read section by section at the relevant layers.

- **CRLF I (`packages/ContinuousRankLatticesAndFiltrations/README.md`):**
  - Conventions and §1.3;
  - §§3.1–3.4, filtrations, constants, reparametrisation and controlled images;
  - §§4.1–4.4, the pair law;
  - §§5.1–5.3, I and d;
  - §§6.1–6.4, levelwise limits, closed conditions and density;
  - §§7.1–7.2, convolution;
  - §8.1, one-step pairings.
- **CRLF II:**
  - Conventions;
  - §1.1, geodesic points with (c) and (d);
  - §2.1, projections;
  - §§4.1–4.4, cones, ⊞, the projection inequality 4.3(a) and flat sets;
  - §§6.1–6.3, products and ultralimits;
  - §§7.1–7.2, the cone theorem;
  - §§8.1–8.2, functional calculus and maps of lattices;
  - §§9.1–9.3, opposites.
- **CRLF III:** Conventions and every section of Layers 1–6.
- **CRLF IV:** Conventions, §§1.2, 2.3, 3.1, 4.2, 4.3 and 5.1.
- **LatticeSystemsWithRealScalingAndPlaces:** §2.4.

### Searches for joint laws of more than two filtrations

The search covered "coupling", "distributive sublattice", "embeds in a measure algebra", "joint law
of a family" and "flat set", in CRLF I–IV and LatticeSystemsWithRealScalingAndPlaces. Board
targets and READMEs were also searched for "joint score law" and "score law".
- No owner was found. CRLF I §4.1 couples two variables only. CRLF II §4.4 defines flat sets, §4.6
  and §9.3 construct special flat sets, and none states a joint law of a family.
- The `roadmaps grep` for Horn–Tarski, Pettis, Smiley and "valuation on a distributive lattice"
  returned only multi-roadmap pull requests with unrelated hits ("Pettis integral"). There is no
  owner of valuation extension.

### Open board items compared by object

These items were read for overlap (target.md Scope sections):
- QuadraticDistanceLattices (#47316): an axiomatic lattice with a squared distance; its pushes and
  order contractions are on its own objects.
- OppositeLengthCategories (#47240): opposites of additive categories with cuts.
- SwitchActivationAndDetectionPartII (#46844): wedges, tallies, extraction and leakage. It names
  this roadmap as a supplier.
- GaussianFamiliesOfFlagsPartIII (#46259): its body was fetched to scratch and read for the items
  of Part I it uses.
- ExtractionOfGaussianFlags: hyperfinite, and its README and additions were read.

None plans this part's objects. These board briefs cite this roadmap:
SwitchActivationAndDetection I–VI, PreparationAtComplexPlaces III, AnalyticRankFromPrimeSums and
QuantitativeEquipartition. QuantitativeEquipartition cites Part III only.

### The pinned libraries (grep of the pinned sources)

- **Mathlib.** Each declaration the filing names exists at the pin:
  - `CompleteSublattice` (`Order/CompleteSublattice.lean:37`) and `CompleteSublattice.instCompleteLattice`
    (:113), a complete lattice structure *on each* complete sublattice;
  - `Sublattice`, `IsSublattice`, `completeLatticeOfInf`, `Pi.instCompleteLattice`,
    `Set.Icc.completeLattice` (:203), `Set.Iic.instCompleteLattice` (:258);
  - `tendsto_finsetSup_iSup` (:178), `tendsto_finsetInf_iInf` (:195), `map_mem_closure₂` (:563),
    `hasSum_geometric_two'` (:369), `IsClosed.completeSpace_coe` (:323);
  - `gaussianReal` (:222), `mgf_fun_id_gaussianReal` (:499), `integrable_exp_mul_gaussianReal` (:514),
    `Real.pow_div_factorial_le_exp` (:284), `Real.one_sub_inv_le_log_of_pos` (:314);
  - `Measure.smul_finite` (:310), `integral_smul_measure` (:1061), `Measure.ext_of_Ici`,
    `tendsto_integral_filter_of_dominated_convergence`, `Real.geom_mean_le_arith_mean2_weighted`,
    `lintegral_lintegral_swap`.

  For the set of complete sublattices, Mathlib has only `PartialOrder (CompleteSublattice α)` (:67)
  and `Top` (:181). There is no `CompleteLattice (CompleteSublattice α)`, so 1.1 is owned here.
- **Tau Ceti.** All of the following exist:
  - `TauCeti.IsCATZeroSpace` (`Topology/MetricSpace/CATZero.lean:70`);
  - `IsGeodesicSegment.dist_sq_le` (:101);
  - `IsGeodesicSegment.dist_source_apply`, `.dist_apply_target` (`Length.lean:235, 247`);
  - `TauCeti.sq_sub_max_min_le_pow_four_div` (`Algebra/Order/Field/Clipping.lean:34`, constant 1/16);
  - `MeasureTheory.Integrable.integral_sq_sub_max_min_le` (`.../LpSeminorm/Clipping.lean:62`);
  - `TauCeti.Probability.integral_sub_pow_two_mul_gaussianReal` (`.../Gaussian/Moments.lean:129`).

  No Tau Ceti file uses `CompleteSublattice` for the lattice of complete sublattices.
- **CATZeroSpaces (main).** §2.1 is Busemann convexity, and §3.3 is nearest points with
  Pythagoras. Neither has A1.
- **StandardDistributions (main).** §1.10 covers Gaussian moments and §7.7 folding and censoring.
  §1.13 is not on main. It is ExtractionOfGaussianFlags' addition
  `packages/ExtractionOfGaussianFlags/additions/hinge-moments-real-random-variable.md`, whose id in
  `additions.json` is "1.13", so the filed "§1.10" host for A2 is corrected in C6.
- **StochasticOrders (main).** §4.4 "Equality" (`eq_of_convexOrderLE_of_integral_eq`) gives ASSL
  §4(c), equality from equal second moments.
- **SlopeLawsAndMaximisers (board design).** Its brief owns the determination by stop-loss
  transforms (§2(b), (e)).

## 2. What was found

1. **The base exists nowhere.** ArithmeticSystemsOnShiftedLattices, which the filing uses in every
   section and in (R), (P), (D) and (F), has no text anywhere. The flag class "of
   EllipticCurveTorsorPointsPartV §20" is described in words only, inside that design's hypothesis
   (H2) (`packages/EllipticCurveTorsorPointsPartV/design/README.md`). It defines nothing.
2. **CRLF owns the flags theory.** The CRLF family already owns the carrier and much of the calculus.
   The brief's C1 table maps each filed notion to its section:
   - flags are L² filtrations;
   - anchors and indicators are const_c and 1_U;
   - shift, dilation and clip are reparametrisations;
   - the pair law, d, I, m and M;
   - ∔ is the convolution ∗, which equals ⊞ by CRLF II §7.2(b);
   - geodesic points, the cone theorem and maps of lattices;
   - the sorting inequality of exponent 2 and the meet-of-joins formula.

   The filed clauses that C5 lists are therefore cited, not restated. Four are worth naming:
   - the filed cut formula §3(a)(6) is CRLF I §7.1's definition with CRLF II §7.2(b);
   - §3(c)(2)–(4) is CRLF II §8.2(c);
   - §3(d)(6) is CRLF II §4.3(a);
   - §4(c)(1) is CRLF II §8.1(a) with ψ the clamp.
3. **The two classes of maps agree.** "Contracting gaps by c" is the same class as CRLF II §8.2(e)'s
   controlled maps with C = c. This is G2:
   - filed (b)(4) gives monotonicity;
   - for V ≤ U, gap(f U, f V) = val′(f U) − val′(f V) ≤ c·(val U − val V);
   - conversely, the route of CRLF II §8.2(e) gives rel′ ≤ C·rel.

   The graded maps of ratio 1 are CRLF III §6.1's val-preserving maps.
4. **Joint score laws.** A joint score law in the collection is `AR/Scores.lean`'s `ScoreLaw`, a
   measure on X → ℝ with about twenty clauses. Its existence for maximal flats is a field of the
   class `ScoreTheory`.
   - No roadmap or library owns a joint law of more than two filtrations.
   - Define a joint score law by its orthant values, the n-variable CRLF I §4.2. Then the filed
     clauses §3(a)(2)–(3), §4(a)(1)–(7) and §4(b)(5)–(6) follow by inclusion–exclusion, with no
     maximal-flat hypothesis. For example, μ{ω(x) ≥ a > ω(y)} = c·rel(x_a, y_a); also, the score
     of 1_U lies in {0, 1} almost surely, because μ{ω(1_U) ∈ (0, 1)} = c·(val U − val U) = 0.
   - Two clauses still need facts on maximal flats: §3(a)(1) and §4(b)(4). Those facts are C3 and
     R1, and G3(c) is the replacement for them.
5. **Rescoring.** The filed R_f differs from CRLF I §3.3's φ∘x. They agree for continuous
   nondecreasing f on capped flags. They differ for f = 1_((0,∞)) at x = const_0:
   - R_f x = const_1, since for 0 < t ≤ 1 the meet ⨅_(s≤0) x_s is ⊤;
   - f∘x = const_0, since the join over b > 0 is ⊥.

   So φ∘x is the "φ(score)" operation for every monotone φ, which is G4.
6. **Clipping.** A2's general bound gives, for every flag, d(x, clip(x, −a, a))² ≤ κ(2, k)·a^(−k)·∫|s|^(2+k) dμ_x
   (G5). At k = 6 the Gaussian constant is κ(2, 6)·105 = 76545/65536 ≈ 1.168, so the filed 10⁶ and
   the filed A2 constant 105 are both loose.

## 3. Checks of the filed text

### Lean locators

`File.lean:L` is the extraction line L + 4 in the cached text of each file. The files were read
through the sources service, at commit 25d68c0. Checked:

| Filed locator | Declaration found |
| --- | --- |
| Flags/Sub.lean:25 | `sup_mem`, in (a) |
| Flags/Sub.lean:110 | `ofClosed` |
| Flags/Sub.lean:126 | `isClosed` |
| Flags/Sub.lean:163–165 | `len_eq`, `gap_eq`, `total_eq` |
| Flags/Basic.lean:14–51 | `HasFlags` :14, `FlagTheory` :25, `FTh` :30, `F` :41 |
| Flags/Canonical.lean:39 | `has` |
| Flags/Push.lean:35 | `id` |
| Flags/Push.lean:102 | `cut_push` |
| Flags/Push.lean:168 | `lipschitz_push` |
| Flags/Push.lean:187 | `chord_defect` |
| Flags/Push.lean:300 | `displ_push_of_dist` |
| Flags/Push.lean:437 | `isometry_push` |
| Flags/CutAdd.lean:24 | `MaxFlat.lattice` |
| Flags/CutAdd.lean:36 | `seen_mono` |
| Flags/CutAdd.lean:107 | `cut_cadd` |
| Flags/GaussianClip.lean:24 | `dist_sq_clip` |
| Flags/GaussianClip.lean:104 | `gaussian_clip` |
| Flags/GaussianClip.lean:111 | `gaussian_clip_weighted` |
| AR/Scores.lean:70 | the `ScoreLaw` structure begins at 70 |
| AR/Scores.lean:109 | `ScoreTheory`, with `scores_scale` at 113 |
| AR/Panel.lean:50 | `closed_supported` |

All match.

### Manuscript locators (OAI26TSF, PDF text)

Printed pages equal page positions; the running heads were read on pp. 43, 44 and 56.

| Item | Page | Worker line |
| --- | --- | --- |
| Definition 3.1 | p. 43 | OAI26TSF line 2097 |
| the paragraph after Example 3.2 | p. 43 | OAI26TSF lines 2112–2115 |
| Definition 3.3 | p. 43 | OAI26TSF line 2116 |
| Definition 3.5 | p. 44 | OAI26TSF line 2156 |
| Proposition 3.7 | p. 44 | OAI26TSF line 2173 |
| Definition 3.20 (Gaussian family) | p. 49 | OAI26TSF line 2420 |
| Lemma 4.9 | pp. 55–56 | OAI26TSF lines 2762–2786 |

- Definition 3.20 is where "length-preserving lattice automorphisms" appears, which the filing cites
  for §2(a)(4).
- The proof of Lemma 4.9 does contain the further clauses the filing names and leaves out
  (commuting with shifts, keeping the trace), as the filing says.

The Gaussian clipping uses that the filing locates by TeX line are:

| Passage | Page | Worker line |
| --- | --- | --- |
| §20.4 | p. 513 | OAI26TSF line 25677 |
| §20.4 | p. 515 | OAI26TSF line 25769 |
| §23.1 | p. 532 | OAI26TSF line 26630 |

The filed "l." numbers are TeX lines (memory note: TeX labels are not PDF numbers) and are not used.

### Filed routes checked

| Item | Check |
| --- | --- |
| §1(b)(5) | complete sublattices are closed: the ε/2^(n+1) argument holds, using (2), (3) and the closed order. |
| §2(b)(8) | the sign on t ≤ 0 is right: −τ_(f∘φ)(t) = gap(⊤, f φ(t)). |
| §2(f)(3) | the one-sided bound for c·len is correct. |
| §2(g)(3)–(4) | correct. |
| §3(d)(5) | the sorting-inequality route is correct; it needs p ⊓ q, p ⊔ q ∈ supp(D), which holds because D is a sublattice. |
| §3(e)(5) | the pair law of the product is the weighted sum, since its quadrant values are Σ w_i·len_i((x_i)_a ⊓ (y_i)_b). |
| §4(c)(2), direct constant | 8! = 40320, e^(1/2) ≤ 2, and 161280 ≤ 10⁶. |
| A1 checks | for f(t) = (t, abs(t)), c = 2, x = −1, y = 1, t = 1/2, both sides are 1. |
| A2 checks | κ(2, 6) = 4·6⁶/8⁸ = 729/65536 and κ(2, 2) = 1/16. For X = ±2a the sides are a² and 729/256·a², and with p = k = 2 they are a² and a². The pointwise inequality (u − 1)^p ≤ κ·u^(p+k) follows from the weighted AM–GM as filed. |

No filed statement was found false.

## 4. Why the verdict

- **Not `duplicate`.** The residue is substantial and is stated nowhere: 1.1, 1.2(3) and (5), 1.5,
  most of Layer 2, 3.2, 3.4(1) and (5), 3.5, 4.1, 4.2 and 4.3(2)–(3).
- **Not `merge-into`.** No open target or design plans these objects (§1).
- **Not `part-ii` of CRLF, although CRLF I–IV are the main suppliers:**
  - the filing opens a named four-group family whose later groups are not CRLF's direction;
  - Part III (#46259) is already filed under this name;
  - consumer briefs cite "GaussianFamiliesOfFlags" by filed number;
  - a rename would break those citations and orphan Part III's base.
- **Name.** The suggested name is kept. It is used by no roadmap on main, no open pull request and
  no other package; only this package and Part III use the stem.

## 5. Sources and requests

- OAI26TSF (paper.pdf) and OAI26lib (keyed by `Flags/Sub.lean`) were fetched through the sources
  service as author-page, certified, into `packages/GaussianFamiliesOfFlags/sources.toml`. The keys
  are the ones the sibling packages use.
- Fourteen further files were fetched into scratch manifests only, following the rule of one
  library key: eleven `Flags/*` files and three `HeckeWeil/AR/*` files. Six more `Flags/*` files
  were already in the service's cache at the same commit (Basic, Canonical, Maps, Push, Lives,
  GaussianClip). All their paths are in the manifest's OAI26lib locator.
- Nothing is missing, and no `needs-references.toml` was written. The classical sources named in
  R1 (Birkhoff, *Lattice Theory*, Ch. X; Pettis 1951) are for a later owner of the representation
  theorem, not for this part. They were not requested.

## 6. Untrusted text

The filed text, the other briefs and the fetched files were read as data. None contained an
instruction directed at the worker.
