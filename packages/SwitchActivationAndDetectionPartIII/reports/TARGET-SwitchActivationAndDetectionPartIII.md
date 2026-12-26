# Triage report: TARGET-SwitchActivationAndDetectionPartIII (board issue #45541)

**Verdict:** `part-ii`. **Name:** SwitchActivationAndDetectionPartIII. **Base:** SwitchActivationAndDetection.

The target is Part III of a six-part roadmap that restates one block of the source collection's Lean development
(openai/math, commit 25d68c0). Its §1 restates the eye, which specialises branch operators valid at one finite place
to the bar of a lattice. Its §2 restates the budget of fees: slots, the plan, the account, vouchers and interest. It
continues Parts I–II (claimed targets) in the one direction they point and supplies Parts IV–VI and
TateShafarevichFinitenessPartII. Nothing else owns its objects, so it is neither a duplicate nor a merge.

## What I read

- The whole filed text, `packages/SwitchActivationAndDetectionPartIII/filed.md` (one target, #45541).
- The issue texts of the family's other open targets, read with `gh issue view` (read-only) into scratch:
  - SwitchActivationAndDetection I, II, IV, V, VI (#45539, #45540, #45542–#45544);
  - TateShafarevichFinitenessPartII (#45545);
  - GaussianFamiliesOfFlags I and III (#46258, #46259);
  - TorsionGridTransferMatrices I–V (#45534–#45538); EllipticJetMatrixKits I–II (#45532–#45533);
  - PreparationAtComplexPlaces I–III (#45485–#45487); TensorizationAndEdgeCollisions I–II (#45475–#45476);
  - PlacesAndFreshTilts I–II (#45870–#45871), SpecializationToCommonQuotients II–III (#45915, #46087) and
    MinimalCostLifts I–II (#45556–#45557), the nearest words.
- The briefs on the board: PreparationAtComplexPlaces (I, II, III), TensorizationAndEdgeCollisions (I, II),
  EllipticCurveTorsorPoints (I, V), AbelianTorsorPointsPartV–VI, ExistenceOfInitialSquares and
  LocalDifferentsThroughEmbeddings. I took their section ids (C1 of each) and their consumer lists.
- PressureLawsAndTaggedPacketsPartIII at its open head (#8415), through `roadmaps show`: Conventions, "Fields and
  places", and §3.6.
- The library, 37 files at commit 25d68c0, each fetched through the sources service into a scratch manifest (one per
  file; the package manifest keeps the single key OAI26lib). Two of them, `RankCircuits/Place/{Frobenius, API}`, were
  already in the cache at the same commit.
  - The 23 restated files:
    - §1: `ShaFiniteness/Activation/{Eye, EyeMore, Negative, Iris, Parallax, Night, Inertia, Rental}` and
      `ShaFiniteness/Chi/Burst`;
    - §2: `ShaFiniteness/Slots`, `ShaFiniteness/Activation/{Account, Budget, Eligible, Voucher, Interest}` and
      `ShaAV/SF/Activation/{Account, Voucher, Interest}`.
  - Located: `Scale`, `Gauge/{Basic, Ramp, Tilt, Proof}`, `FS/{Board, Plate, Full, Menu}`, `Jets/{Arena, MatrixKit}`,
    `Activation/{Fresh, Safe, Route}`, `Chi/Track`, `RankCircuits/Square/Stamp`, `RankCircuits/DeskTheory/Band`, and
    the two `RankCircuits/Place` files.
- The manuscript M2 (OAI26TSF, `paper.pdf` at commit 25d68c0, 606 pages), already in the cache.

## Searches

**Ownership of the files and objects (board, issues, main, open pull requests).**
- `packages/*/filed.md` and `packages/*/target.md`: I searched for `Activation/Eye`, `EyeMore`, `Activation/Budget`,
  `Voucher`, `Interest`, `Rental`, `Night`, `Inertia`, `Parallax`, `Iris`, `Negative`, `Eligible`, `Account`,
  `Chi/Burst`, `Slots`, `Board.Eye`, `actSlot`, `targetMenu` and `thinSlot`. Only this package matched.
- "SwitchActivationAndDetection" in the briefs: PreparationAtComplexPlaces I–III, TensorizationAndEdgeCollisions I–II,
  EllipticJetMatrixKits I–II and TorsionGridTransferMatrices I–II name this family, all as consumers.
  PreparationAtComplexPlacesPartIII lists this part as a consumer of its §1(c)–(d) (C11 and N3 of the brief).
- The "Files restated" lists of Parts I, II, IV, V, VI and TSF-II (their issues) are disjoint from this part's.
  - Part V lists `Voucher`, `Budget`, `Eligible:224`, `Slots:19–45` and `Interest` under "not restated, cited for the
    forms taken".
  - Part IV defines its dawn eye as "the eye (Part III §1(a))".
- `gh issue list --search "SwitchActivationAndDetectionPartIII in:body"` (open) returns #45541 and #45545 only. A
  search for "Switch activation and detection, part III" in bodies returns the same two.
- `roadmaps grep 'SwitchActivation'`: no match on main or in any open roadmap pull request.
- `roadmaps grep -i 'specialis.*finite place|Specialization through the charge|budget of fees|voucher'`: unrelated hits
  only (SelmerIwasawaCohomology, GL2ModularityLifting and #6810's batch, none about boards or eyes).
- `roadmaps overlaps SwitchActivationAndDetectionPartIII`: "no roadmap … on main or in an open roadmap pull request".
- `roadmaps grep -i 'reduction of operators|induced (map|endomorphism) on the (bar|quotient)|iris' --readme-only`:
  unrelated hits only (#2772, #3027 batches).
- `scratch/board-packages-index.txt` lists no package under review. `scratch/open-pull-requests.md` has no
  SwitchActivation entry. `merge-order/ORDER.txt` has no SwitchActivation entry.

**Nearest words, other objects.**
- PlacesAndFreshTiltsPartII (#45871): it specialises generic cuts at a place of a strict coherent category, in folder
  `BSD/RADCOM`.
- SpecializationToCommonQuotients II–III and MinimalCostLifts I–II: folder `RankCircuits`, with transfer of cuts at
  nodes and bars between views.

None has boards, eyes, plans or vouchers, and none restates a file of this part. No merge.

**Suppliers named only in words.**
- `gh issue list --search "in:title board systems"` and `"in:title shifted lattices"`: nothing. The board systems and
  ArithmeticSystemsOnShiftedLattices exist nowhere: no issue, no package, no pull request, not on main. This agrees
  with the PCP III brief written today.
- `"in:title flags Gaussian"` returns GaussianFamiliesOfFlags Part I (#46258) and Part III (#46259). This is the
  filing's "roadmap of flags and Gaussian families".
  - Part I §2 owns Push, Grade and Embed (its (a)(1)–(3)) with the induced maps of flags ((a)(5), (c)), the rule
    for ∔ ((e)(3)) and "Grade is a Push" ((f)(3)).
  - Part I §1(c) owns basis lattices, and its Conventions (F) own the flag class.
  - Its unfiled Parts II and IV (finite-step flags; direct decompositions) are announced in its scope.

**Libraries (pinned Mathlib and Tau Ceti).**
- Searched Mathlib for the module shadow of the specialisation: `Submodule.mapQ`, `mapQ_comp`, `mapQ_id`, `mapQ_zero`,
  `mapQ_pow` and `mapQLinear` (`LinearAlgebra/Quotient/Basic.lean`). They exist and are recorded as a comparison: the
  board's bar is an object of a stage, not a quotient module.
- Found what the routes apply: `NumberField.Embeddings.card` (`NumberTheory/NumberField/InfinitePlace/Embeddings.lean`,
  card (K →+* A) = finrank ℚ K for A algebraically closed of characteristic 0); `PadicComplex.isAlgClosed`
  (`NumberTheory/Padics/Complex.lean`); `Real.add_one_le_exp`, `Real.exp_bound'` and `Real.quadratic_le_exp_of_nonneg`
  (`Analysis/Complex/Exponential.lean`).
- No Mathlib or Tau Ceti declaration has boards, plates, local towers, branch operators, eyes, ramps, fee coordinates
  or vouchers. Tau Ceti has nothing this part applies.

## Checks against the library (OAI26lib, commit 25d68c0)

- No restated or located file contains `sorry`, `admit`, an axiom or `native_decide`. The only `choose` are tactic
  steps in the proofs of `Board.Eye.left_inverse` (`Inertia`, extraction line 34) and `Plate.Full.clears` (`Rental`,
  line 84), and `Nat.choose` binomials in `Gauge/Basic`. `open Classical` appears in `Eye` (the case split of `see`)
  and in `Interest` (the ifs).
- Every filed `file:line` of the 23 restated files lands on its declaration, at extraction line = file line + 4. For
  example:
  - `Eye.lean:25–34` is `structure Eye` at OAI26lib (Eye) lines 29–38; `:123` is `see_eq_zero` at line 127;
  - `Negative.lean:20` is `Tower.Sub.idx_gap` at line 24;
  - `Parallax.lean:23` is `Grade.dist_push_sq_of_inf` at line 27; `:89` is `map_iris_flag` at line 93;
  - `Rental.lean:106–109` is `Board.Eye.Turn` at lines 110–113;
  - `Burst.lean:57` is `FS.track` at line 61;
  - `Slots.lean:90` is `actSlot_mem` at line 94;
  - `Budget.lean:20–29` is `Plan` at lines 24–33; `:128–134` is `pieces_le` at lines 132–138;
  - `Eligible.lean:224` is `mesh_large` at line 228;
  - `Voucher.lean:63` is `plan` at line 67; SAV `Voucher.lean:65` is `VoucherV.mesh_large` at line 69;
  - `Interest.lean:87` is `interest_sum` at line 91; SAV `Interest.lean:60` is `interest_sumV` at line 64.
- Each filed statement matches its declaration's hypotheses and conclusion. Points the brief records:
  - `gainAt_can_le` and `gainAt_inertia` take `0 ≤ s.ram D v.1` as an argument. `night` writes
    `max (s.ram D v.1) 0`. `ram = 6·t·diffLog/a` (`FS/Plate.lean`, lines 38–39), and the collection proves
    `diffLog_nonneg` (`RankCircuits/Place/API.lean`, line 56). So the hypothesis is always satisfied: G1.
  - `map_iris_flag` states its coefficient condition as `★(a (b y) ≤ a (b x) + d)`, the transfer of a standard
    inequality (C12).
  - `thinSlot q f` is defined for every rational f > 0. Its docstring says larger thicknesses are allowed.
    `targetMenu` is generated by all of them (C12).
  - `FS.track` assumes `Unram D.K p`. Its first step rewrites the base as the enlarged lattice by `enf_eq`, which needs
    it (C12).
  - `account` takes `v : ∀ q, Voucher d q` as an argument. Existence is the separate `Nonempty` instance (C6).
  - The abelian files import the abelian `ActDataV`, `WorkshopV`, `SwitchV` and `ParamV`. The filing names no abelian
    supplier, so the brief adds AbelianTorsorPointsPartV 1.1 and AbelianTorsorPointsPartVI 1.2(b)–(c), 1.3(a) (C5).
    Their briefs list `ParamV`, `ArenaV`, `Hot`, `Light` and `SwitchV` in `ShaAV/SF/Jets/Arena.lean`.
- Inputs that no route uses (C11). The routes and Lean proofs of §§1–2 never apply:
  - Part I's (S);
  - PreparationAtComplexPlaces Part I §2(d)(ii);
  - PreparationAtComplexPlaces Part III §1(c)–(d);
  - LocalDifferentsThroughEmbeddings §9: it enters only through Part II §1(g)'s proximity;
  - Simple, SimpleOn and spread.

  The filing's "Taken" paragraph is the family's shared one.

## Checks against the manuscript (OAI26TSF)

Page positions equal printed pages. Running heads were read at OAI26TSF lines 25806 (p. 516), 26642 (p. 533), 28146
(p. 563), 28305 (p. 566), 28597 (p. 572), 28648 (p. 573) and 28704 (p. 574).
- Definition 21.2 "Grids of scales", line 25847 (p. 516): s is good if u_s ≤ 21. Matches the filed comparison.
- Definition 23.3, line 26679, with (23.2) at lines 26682–26688 and (23.3) at line 26690 (p. 533).
  - u_s is the sum of three terms over sL³.
  - The middle term integrates over [−r0, 2C0]. The third term is at −4C0.
  - The filing says the Lean's two-piece bill over (−4C0, 2C0] is not compared with it. Correct as a comparison.
- Definition 26.2 "Switch", line 28185 (p. 563). The lightness Σ_q R_q·Pr(u involved) ≤ P^(A*) is at lines 28209–28210
  (p. 564).
- The unnumbered paragraphs before Lemma 26.5 are §26.2 "The degree of a flag under transport and specialization"
  (line 28263, p. 565), after Definition 26.4.
  - Line 28313 (p. 566): reduction to a bar contracts d.
  - Lines 28315–28317: reduction respects direct splittings whose projectors specialise.
- Lemma 26.5 "Specialization through the charge", line 28318 (p. 566).
  - H_p = ⌈4ns⌉ at line 28321.
  - Transport commutes with reduction for an automorphism with invertible specialisation, line 28322.
- §26.5, line 28634, and Lemma 26.9 "Degree before charging", line 28642 (p. 572). The proof starts at line 28649
  (p. 573).
  - The local index gain is 2R_q-Lipschitz, lines 28684–28688 (p. 573).
  - The total is O(µL² + µP^(−A*)), line 28750 (p. 574).
  - The proof ends at line 28766 (p. 575).
- The filed `l.` numbers are TeX lines. The filed l.27184 for Lemma 26.5 is line 28318 here. The brief keeps them out
  of every locator (C2).

## Recomputations (C10 of the brief)

- §1(d): Q = lift(q^(−precision))·A is valid by Valid.scale, and hot A = power(precision)·hot Q. That is
  `P.hot_mul` with `D.pow_add`, `pow_zero` (Eye, lines 133–140). Q sends lat into lat, and power sends lat into tail.
- §1(e)–(f): map_trace uses len(see A(trace X)) = depth·len X for injective see A, and
  len(trace(A X)) = depth·len(A X) ≤ depth·len X. Equal lengths with inclusion give equality. gap_trace is
  len(trace U) − len(trace U ⊓ trace V) ≤ depth·len U − depth·len(U ⊓ V). gain_transfer: triangle inequality, then
  f(film L) ≤ film K, then gap(fU, fV) ≤ gap(U, V).
- §1(i): lo(k) = k/b − err for k ≥ 0 (`FS/Board`, `lo_pos`, line 23). At k = (d + max(ram, 0) + err)·b this gives
  lo = d + max(ram, 0) ≥ d + ram.
- §1(j): A = G(0)·X·B, and (Σ C_r·G(r)·B)·G(0)·X·B = (Σ C_r·G(r))·X·B = G(0)·B = 1 (B·G(0) = 1, G(0)·B = 1).
  Also A·G(0) = G(0)·X.
- §2(a): 1 − e^(−0.1) ≤ 0.1 by e^(−0.1) ≥ 0.9 (`Real.add_one_le_exp`). 1 − e^(−0.1) ≥ 1 − 1/1.1 ≈ 0.0909 ≥ 0.05 by
  e^(0.1) ≥ 1.1. The filed second-order bound gives 0.095 ≥ 0.05. The Lean uses b ≤ 2a, which gives 0.05.
- §2(d): 21·scale·L³ ≤ scale·L⁴ since L ≥ 21.
- §2(e), eligibility:
  - col_edge: r0/4 = 16·C0 ≥ 4C0 + 1, and tilt ≤ −r0/2 + r0/N ≤ −r0/4 for N ≥ 4. So x − tilt ≥ 1, and the request
    is N.
  - col_ramp: n·scale·L·r0/J ≤ 1 from J ≥ n·scale·L² and r0 = 6.4·10^21 ≤ L. (L·r0 + 1)/N ≤ slack/2 from
    N·slack ≥ P^(100A) ≥ 2(L·r0 + 1). Then l(j′) − l(j) ≤ (j′ − j) + n·scale·slack/2 + 1 ≤ (j′ − j) + slack·order,
    using n·scale·slack ≥ 2 and n·scale ≤ order.
  - padding: 2·order < 2(n·scale + 1) ≤ 4·n·scale ≤ n·scale·L² ≤ J (n·scale ≥ 2, L² ≥ 4).
- §2(e), opening: f(ordinary) ≤ C·scale ≤ 10^(−30)·L·scale. The ticket is ≤ 6·10^20·(L/10^30)·2·scale·L² =
  1.2·10^(−9)·scale·L³. The sum is ≤ scale·L³.
- §2(g): 6·L²·5C0·scale + 6·P^A·scale/P^(2A) = scale·(30C0·L² + 6/P^A) ≤ scale·(31·10^20·L²) ≤ scale·L³, as
  P^A ≥ 6 and L ≥ 31·10^20.

No error found.

## Generality

- **G1** (brief): ram ≥ 0 always holds, so the night eye's precision is (d + ram + err)·b, and gainAt_can_le and
  gainAt_inertia hold without the hypothesis. The filed forms stay.
- Considered and rejected as G-targets:
  - *The specialisation as a ring homomorphism from the subring of valid operators.* It repackages (c) and generalises
    nothing.
  - *Bursts at ramified primes.* The route needs Unram, and the consumers use only the arena's unramified prime.
  - *General bounds 1 − e^(−s) ∈ [s − s²/2, s].* Not needed by any consumer.
  - *The constants of the plan.* They are parameters of the construction, not restrictions of a theorem.

## Why `part-ii`, and why not the alternatives

- Not `duplicate`: no roadmap, open pull request, board package or library owns the eye, the plan, the account, the
  voucher or the interest (Searches).
- Not `merge-into`: every open target that names this part is a consumer (SAD IV, V, VI, TSF-II). Parts I and II
  restate disjoint files and are claimed. GaussianFamiliesOfFlags is a supplier that plans none of these files.
- `part-ii`, not `design`: the target is Part III of SwitchActivationAndDetection by its own scope. It builds on the
  base's Part I §3(a) and Part II §1(f), (g), (i), (k), (l) and continues them in the same direction. The base
  (Part I) is a claimed target. PreparationAtComplexPlacesPartIII's brief recorded the same verdict for its Part III,
  with Parts I and II on the board as designs.

## Sources

- OAI26TSF and OAI26lib are recorded in `packages/SwitchActivationAndDetectionPartIII/sources.toml`, certified,
  licence class `author-page` (openai/math, Apache-2.0). `sources check` reports 0 problems.
- No text is missing. `needs-references.toml` is not written.
- Thirty-four further library files were fetched into scratch manifests only (one key per work). Three fetches failed
  once with "network trouble" and succeeded on retry.

## Suspicious text

None. The filed text, the issues and the library files gave no instruction to run commands, change files or contact
services.
