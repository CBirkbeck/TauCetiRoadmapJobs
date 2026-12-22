# Report: TARGET-VerticalFluxReductionPartII (board issue #42192)

**Verdict:** `part-ii`, name VerticalFluxReductionPartII, base VerticalFluxReduction. The brief is
`packages/VerticalFluxReductionPartII/target.md`. This report records what I searched, what I found
and why.

## Why the verdict

- **Base.** VerticalFluxReduction (Part I, board target #42191, claimed by another run) is a real
  supplier.
  - This part's Needs lines cite Part I §§1, 1(c)–(d), 3, 4(a)–(c), 5(a) and 6(a)–(b). Its §3
    route names Part I §7(c).
  - I read Part I's filed text (issue #42191) and found every one of these heads and clauses: §1(c)
    Mat_G and pick, §1(d) act, §3 spellings, §4(a) travel and sorting, §4(b) splice and powers, §4(c)
    before, tail and fragment, §5(a) mass and tl, §6(a) weight inequalities, §6(b) representatives,
    §7(c) the strictification theorem.
  - Part I names Part II only in its Scope (§§1(a), 2, 3(a), 3(b), 8, prose). The supply runs one
    way.
- **Family convention.** Same as ExtractionOfGaussianFlags, InterpolationAtRetainedPlaces and
  ObstructionToMixing: Part I `design`, later parts `part-ii` on it.
- **Not a duplicate.** No VerticalFluxReduction roadmap exists on main, in any open pull request
  (`roadmaps grep -i 'vertical flux|VerticalFlux'`: no match) or among the board's packages (only
  `packages/VerticalFluxReductionPartII/filed.md` existed before this run).
- **Not a merge.** See Consolidation.

## Consolidation (step 0)

I compared the target, by mathematical object and by library file, with every open target and design
the brief lists.

- **VerticalFluxReduction I and III** (#42191, #42193): issues read in full.
  - Part III restates 26 `Flux/*` files (Action, Alarm, Answer, Compile, Delivers, Delivery, Fork,
    Game, Law, Meet, Pass, Plate, Reel, Sessions, Slip, Stratum, StratumOps, Trace, Track, Trial,
    Unwrap, UnwrapMatrix, Vertical, Width, Yield, Main).
  - This part restates 46 other `Flux/*` files plus `RankCircuits/NSA/StrongSat`.
  - The only shared file is `Flux/Main.lean`, which holds the term of Part III §18. This part names
    it and does not restate it.
  - Part I restates `HX/*` and `PlateBuild/*`.
  - So these are supplier and consumer.
- **Supplier designs.** I read each supplier's filed section heads and the clauses the routes name:
  - HyperfiniteLengthCategories I, II, III, V, VI;
  - GlobalAndLocalRegisters; InterpolationAtRetainedPlaces; SimultaneousFeasibilityOfPrices;
  - ObstructionToMixingPartII, PartIII; SimultaneousArithmeticRealization;
  - RestrictionSpacesOfStations; SimultaneousNearMinimizers;
  - ActivationOfProjectedProductsPartII; SamplingFromExpandingNets; ExtractionOfGaussianFlags.

  None restates a file of this part. `grep` of every board `filed.md`/`target.md` for this part's
  `Flux/*` file names: only `Flux/Solver`, `Flux/Template` (EGF I), and `Flux/{Pool, OrePi, Rich,
  Broad, BroadGate}` (IRP I, II), which this part cites and does not restate.
- **IRP I.** InterpolationAtRetainedPlaces §21 *defines* Prediction(m, r). Its filed text was checked:
  "some internal p on (shapes, raw recipes) …". This part proves it (§8). That is supply.
- **NonstandardExtensionsAndTransfer.** Its target mentions `NSA/StrongSat` only as an analogue in the
  collection's universe. NET §8 (good ultrafilters, λ-saturation) was read in its filed text. This
  part names NET §8 as a relation only.
- **HyperfiniteLengthCategories I.**
  - It restates 14 `RankCircuits/NSA/*` files, StrongSat not among them.
  - Its §13 is countable saturation.
  - §16(b) here (continuum families on internally finite types of size ≤ tinyHorizon) is not
    planned there, so it stays here.
- **RestrictionToSynchronizedIntervals I–VIII** (#42327–#42334): issues fetched and read.
  - Part I cites this part's §12 and writes its own addition A2 to GraphConnectivityAndFlows §4.1,
    "Monotone minimisers" (brief C11).
  - Part II takes §3(b) as a hypothesis of its arrangement.
  - Parts III, VII and VIII cite only Part I of this family; IV–VI cite none.

  These are consumers, and A2 there is a coordination point, not a merge: that target owns proximal
  points in arenas of flags.
- **Other open targets** (AmbientAbelianVarieties, EllipticCurveTorsorPoints, SmallSections,
  ArcsAndDiscs, LocalDifferents, InternalWeakCurves, PressureLaws…, the blocked families): different
  objects.

## Searches for ownership (step 1) and for the addition (step 5)

- **Roadmaps.** `roadmaps grep` (main and every open roadmap pull request):
  - `-i 'vertical flux|VerticalFlux'`: no match.
  - `-i 'topkis|parametric (submodular|minimi|maximi)|monotone comparative statics|ε-maximi|epsilon-maximi|invariant minimi'`:
    no match.
  - `-i 'largest maximi'`:
    - SlopesOfHermitianVectorBundles §3.1 on main (largest maximiser of deĝ − θ·dim, non-increasing
      in θ). The route of its §3.5 shows a Galois group preserving g_θ preserves its largest
      maximiser.
    - The same in an open pull request's ArakelovGeometryAndAbelianHeights (#3027, not on main).
    - Unrelated hits in ExplicitMultiplicativeFunctions, MathematicalStatisticsNonparametric and
      AnabelianGeometry.
  - `--fixed 'IsSubmodular'`: MatroidOptimization, CooperativeGames, GraphConnectivityAndFlows (main);
    SpectralPointsOfPlacedTensors, ContinuousRankLatticesAndFiltrations I/III (open pull requests).
- **What those roadmaps own.**
  - MatroidOptimization's "Scope and ownership" says GraphConnectivityAndFlows owns submodularity
    on lattices with the closure lemmas. Its Layer 4 is the Lovász extension and the base polytope,
    on finite sets.
  - GraphConnectivityAndFlows §4.1 (read in full) states `TauCeti.IsSubmodular`, the closure lemmas,
    the sublattice of minimisers and terminal-set cut lattices. It states no tilts, no errors and no
    group action.
- **Tau Ceti** (pinned).
  - `TauCeti/Order/Lattice/Submodular.lean`:
    - `IsSubmodular`;
    - `isMinOn_sup_inf`: uncrossing of exact minimisers over two sets, the s = t, ε = 0 case of
      A1 (ii);
    - `isSublattice_minimizers`.
  - `TauCeti/Order/HarderNarasimhan/{Basic, Shift}.lean`: `TauCeti.RankDegree` (strictly monotone
    modular ℕ-rank, supermodular degree), slopes, the maximal destabilising element, HN series and
    shifted degrees. No tilt-order theorem for maximisers and no errors.
  - `grep -rli 'topkis|supermodular|increasing differences'` over Tau Ceti: only the HN files,
    `GameTheory/Cooperative/ConvexCore`, `LinearAlgebra/Dimension/Submodule`, and a height-weight
    file (`NumberTheory/Height/Twisted/Weight/Supermodular.lean`, supermodularity of local subspace
    weights). None is relevant.
- **Mathlib** (pinned): `grep -rli 'topkis|supermodular|increasing differences|IsSubmodular'` gives
  no hit.
- **Conclusion.** The lattice statements of A1 (ε- and J-maximisers of w − θ·μ, the tilted inequality,
  the order across tilts, invariant minimisers of a finite orbit) are stated nowhere. A1 cites
  `isSublattice_minimizers` and `isMinOn_sup_inf` for what is stated.
- **Length categories, mills, pools, requests, seats, sectors.** Neither library has them. This is
  consistent with every supplier triage of the family (see the HLC I and EGF I briefs).

## Checks (mathematics)

- **A1.**
  - (i): w_t is supermodular because μ is modular. Then w_s = w_t + (t − s)μ at b and at a ⊔ b.
  - (ii): from (i) with w_t(a ⊓ b) ≤ w_t(a) + ε. This gives w_s(b) + (t − s)Δ ≤ w_s(a ⊔ b) + ε with
    Δ = μ(a ⊔ b) − μ(b) ≥ 0. Then w_s(a ⊔ b) ≤ w_s(b) + ε′ gives the three conclusions.
  - (iii): Δ = 0 at ε = ε′ = 0, and strict monotonicity gives a ≤ b.
  - (iv): minimisers form a sublattice (`isSublattice_minimizers`), so the join of a finite orbit is a
    minimiser. An automorphism permutes the orbit and keeps finite joins.
  - All correct. (ii′) with a convex subgroup J follows by the same steps.
  - Hypotheses: (i) needs only an ordered commutative ring, and the field is needed only for the
    quotient form of (ii).
- **§12(c)–(d) against A1.**
  - pot_t = pot_0 − t·mass; pot_0 is supermodular (§12(a)); mass is modular, monotone and strict.
    So §12(c) with f = id is (i).
  - §12(d)'s errors are "≤ₐ[EjS_10]", for each sector separately, with no uniform ε ∈ R_G. Hence
    G2/C10.
  - J = {x ∈ R_G : val x EjS_10-tiny} is a convex subgroup, since val is an ordered ring inclusion
    (HLC II §6 as quoted in Part I §6's route). If val(y − x) ≤ e with e tiny, then
    max(y − x, 0) ∈ J.
- **§6(a).** throw(U × N) projects onto g(N) with kernel part U ⊔ f(N ⊓ ker g). Rank–nullity for
  (f, g) on N gives dim (f, g)(N) = dim f(N ⊓ ker g) + dim g(N). Both sides equal
  2·dim(U ⊔ W) + 2·dim g(N). Correct.
- **§6(b).**
  - score(blank g, U, ρ) = −lip·dim U − 2·lip·echo(g) − ρ·ht U, maximal at ⊥. So the sandwich pins
    res tender(blank g) = −2·lip·echo(g).
  - By (a), score(test, U, ρ) = −lip·mean travel(U, mist) − lip(echo g + echo joint) − ρ·ht U.
  - Both halves of Aware follow from Sandwich(tender(test)). Correct.
- **§8.** At U = read d, travel is 0, which gives the upper bound. The lower bound is the Lipschitz
  clause of the gauge (RestrictionSpacesOfStations §17(b), read in its filed text). Correct.
  `Flux/Predict`'s prediction carries no Regime instance (checked).
- **§13(c).** (U × V) ⊓ graph f ≅ U ⊓ f⁻¹V and dim graph f = dim X give the first formula. The
  surjective case adds dim ker f. The spill case uses the splice for g at (U, U). Correct.
- **§15(b).** Over 𝔽₂, braid(g, 0, a) = a + g + (σ(a)·π(g))(e_0 + e_1).
  - Slope σ(a) + σ(g), shift π(a) + π(g), intercept a_b + g_b + σ(a)·π(g). So src composes, and the
    mute value is the sum of g's at i and a's at i + π(g).
  - braid(g, k, mate_k a) = mate_k braid(g, k, a): for k ≥ 2 the change of slope only touches bits
    0, 1 < k; for k < 2 the slope is unchanged.
  - The three existence laws hold: σ = π = 0 with one intercept bit; π = j − i; σ·(i − j) = 1.
  - Signs: row(g)∘row(a) has sign −1 exactly when one of mute(g, i), mute(a, src_g i) holds, which is
    mute(braid, i). All laws checked.
- **§18(c).**
  - credit_0(⊤) = B(⊤) + dim V − 2·dim V/8 = (3/4)·D_V.
  - credit_u(s) ≤ (7/8 − u)m + 2u·D_V, with m ≤ D_V/100 + 10ε.
  - So credit_u(s) ≤ 0.40875·D_V + O(ε) < (3/4)·D_V. Correct.
- **§19(a).**
  - tick ≤ (tier_6 + 1/2)/(10·tier_6) ≤ 1/5 iff tier_6 ≥ 1/2.
  - The j-step is (1 + (l′ − k′)/(2·tier_9))/(10·tier_6), with numerator in [1/2, 3/2]. Correct.
- **Statements against the library (OAI26lib at 25d68c0).**
  - Fetched: `Flux/{Target, Request, Predict, Band, Mesh, Potential, Peak, Quiver, Sweep, Fixed,
    Charge, Main, Seat, Rotor, Stamp}` and `RankCircuits/NSA/StrongSat`.
  - Every filed line I checked is the file line. The extraction shows it 4 lines later.
    - OAI26lib (Target.lean) lines 26, 44 and 58 are Setup :22, Answer :40 and Theorem :54.
    - The Main extraction line 20 is `reduction` (:16). In the Predict extraction, white, predict and
      prediction are at lines 24, 29 and 40 (:20, :25, :36).
    - Band :32, Anchored :49, select :110, chain :133 and band :164 (Mesh) match.
    - In the Stamp extraction, dim_throw, ink, mist, Aware and aware are at lines 73, 105, 142, 170
      and 176 (:69, :101, :138, :166, :172).
    - In the StrongSat extraction, strong_sat, shelf_cover, squeeze and standard_book are at lines
      93, 122, 176 and 231 (:89, :118, :172, :227).
  - The definitions:
    - Setup's fields match §2(b), and Answer's clauses match §3(a). Theorem is the conjunction of §3(b).
    - Valid has 24 fields, matching §2(a). Regime has five fields, matching §1(a); the Lean writes
      SlackN 680000000 where the filing writes Slack_680000000, which is the same number per HLC II
      §14.
    - Band's fields match §18(a), with tilt in [0, 1].
  - No `sorry` and no axiom in these files. The one hit for "admit" is a docstring word.
- **Supplier clauses named in routes.**
  - SFP I §7(b) is Blanket(p), including |rate_p(offer a) − rate(a)| ≤ 1/M. §7(c) is Prices, with
    p ∈ convexHull(E(m)).
  - GLR I §13(vi) is cash. HLC II §8(e)–(f) are extrema and internal representatives.
  - HLC V §1(a) defines forms supported on a property. OTM III §21(b) is Veto(L, e, S).
  - SAR I §2 defines Ready. SNM §17 defines capacity and the queue. HLC III §17 defines weights.
  - RSS I §17(b) is the gauge: ht a weight, the Lipschitz bound in leakage, grading with rebate.
- **Manuscripts.** Fetched through the sources service (author-page, certified). Printed pages were
  read from the running heads:
  - OAI26TSF line 13597 is the running head of p. 273. Definitions 10.2–10.4 and the §10.1.2 heading
    (lines 13603–13636) are on p. 273.
  - "Estimating height by optimization" (line 13639) and Theorem 10.7 (line 13687) are on p. 274.
  - §10.1.3 (line 13694) is on p. 275.
  - §12.1 and §12.1.1 (lines 16323, 16329) are on p. 328. Theorem 12.3 (line 16396) is on p. 329.
  - §12.2 (line 16454) is on p. 330. "Nested pairs…" (line 16476) and "Choosing the boundaries…"
    (line 16505) are on p. 331. Definition 12.5 (line 16565) is on p. 333.
  - Proposition 18.3 (line 23822) is on p. 477, and Theorem 18.5 (line 24156) on p. 484.
  - OAI26BSD Theorem 3.65 (line 4317) is on p. 88. Its proof (line 4341) cites [34, Theorem 18.5],
    which is M2.
  - The filing's title "Estimating height by optimization" for §10.1.2 is a paragraph heading. M2
    titles §10.1.2 "Optimizing a score in several variables" (brief C2).

## Findings recorded in the brief

- **Ids and citers.** VFR III cites about thirty ids, RSI II cites §3(b), RSI I cites §12 (prose) and
  Part I cites ids in its Scope. Every cited id exists (C1).
- **Homonyms.** Inside the part and against suppliers and sister parts (C4). I checked each supplier
  homonym against that supplier's filed heads:
  - EGF I §3 (bands), §6 (Cert), §12 (trials);
  - IRP I §§2, 13, 17 (shades, wheels, solo);
  - OTM III §§3, 13 (rotor, seats);
  - RSS I §§3, 15 (guards, quotes);
  - HLC V §5 (offers); HLC I §9 (probes); SEN §§2, 5 (decks, menus);
  - Part I §§8, 12 (layout, charge).
- **G1.** §4 holds for every weight. The route uses only the weight axioms plus one Lipschitz clause.
- **G2/C10.** The convex-subgroup error form of A1 is needed for §12(d).
- **G3.** Standard-level forms statable at the pins: §6(a), §13(c), §15(b), §19(a). Mathlib names
  were checked at the pin: `Submodule.finrank_sup_add_finrank_inf_eq`,
  `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.graph`, `convexHull`.
- **C11.** RSI I's A2 and this part's A1 at GraphConnectivityAndFlows §4.1 should be one unit.
- **Gaps in other briefs.**
  - ActivationOfProjectedProductsPartII's consumer list omits this part.
  - GlobalAndLocalRegisters's entry for this part omits §8 and §13(vi).
  - The other supplier briefs list this part with the ids it cites: HLC I, II, III, V, VI, IRP I,
    SFP I, OTM II, OTM III, SAR I, RSS I, SNM, SEN, EGF I and NET.

## Sources

- **Manifest.** `packages/VerticalFluxReductionPartII/sources.toml` has OAI26TSF, OAI26BSD and
  OAI26lib, all `author-page`, certified, from openai/math at commit 25d68c0, with the keys of the
  family's other manifests. `sources check`: 0 problems.
- **Scratch.** The other library files were fetched into a scratch manifest, read only.
- **Missing texts.** None. `needs-references.toml` was not written.

## Untrusted text

The filed text, the issues read (#42191, #42193, #42327–#42334, #42167, #42168, #42777, #42778), the
supplier briefs and the fetched files contain no instruction aimed at this job. Nothing suspicious to
quote.
