# Triage report: TARGET-SimultaneousNearMinimizers (board issue #41572)

**Verdict: `design`, name SimultaneousNearMinimizers, no base, no owner.** The brief is
`packages/SimultaneousNearMinimizers/target.md`. Its manifest is `packages/SimultaneousNearMinimizers/sources.toml`
(3 sources, all certified, `sources check`: 0 problems). There is no `needs-references.toml`.

## Why this verdict

- **No merge.** I compared the target with every open target and design that shares an object or a
  supplier with it.
  - HyperfiniteLengthCategoriesPartV (design #42890) states the class: observers, nearness, the
    specification and ready (its filed §§1–2). Its brief (G3, and its Scope "Not in this part")
    names this target as the consumer that owns the proof of ready. The two plan different theory:
    the class and the proof of one proposition about it.
  - GlobalAndLocalRegisters Part I (triage at board PR #42951, head 7c888db) carries ready as a
    field. It says the proof is owned here, and lists this target as a consumer of its §§1, 1(a)–(b).
  - SimultaneousFeasibilityOfPrices (design #42751) plans the separation lemma as an addition to
    ConvexAnalysisAndDuality. Its brief (G4) records that this target's §11 uses statement (2).
  - NonstandardExtensionsAndTransfer (design #42755) lists this target as a comparison consumer of
    its §7(a).

  None of them restates a file restated here, and none plans a game, a docket, a selection lemma,
  responses, a schedule, the shelf queue, trails or the proof of ready.
- **Not a duplicate.** Nothing on main, in the open roadmap pull requests, on the board or in the
  pinned libraries states the selection lemma, feasibility through n, the challenge game or the
  readiness of the oracle (searches below).
- **Not a Part II.** The filing has one part and continues no roadmap. The HLC family defines the
  class; this target proves a theorem about it with finite convex geometry. It is a consumer of
  HLC I, II and V, and that family's briefs treat it as a separate roadmap.

## What I searched

**Roadmap repository** (`roadmaps grep -i --readme-only`, main and the open heads, with the
mega-PRs #4629, #7284, #3027, #5447 and #2772 filtered out):

| Pattern | Hits |
| --- | --- |
| `near[- ]minimi[sz]` | Variational near-minimizers (VariationalMethods, Poincare3D, StatisticalLearningTheory on main; GeometricCurrents #7207). Other objects. |
| `simultaneous selection` | ArithmeticTensorProductFormulaPartIII (#7833, a manuscript paragraph name), DGFloer. Other objects. |
| `selection lemma` | HellyTypeTheoremsAndPiercing 3.1 (#3400), Bárány's first selection lemma (read: a point in a positive fraction of the simplices); curve selection, measurable selection, the Rado selection lemma. Homonyms. |
| `feasible through`, `local answers`, `selection oracle`, `challenge game`, `docket`, `shelf queue` | no match |
| `Helly` | IlluminationAndCoveringByHomothets (#3190) applies Mathlib's Helly; HellyTypeTheoremsAndPiercing (#3400), Helly variants. No feasibility system. |
| `Gordan` | Clebsch–Gordan and Gordan's lemma (homonyms); IntegerHullsAndChvatalGomoryCuts uses Tau Ceti's Gordan theorem over ℚ. |
| `Carath[ée]odory` | conformal Carathéodory (PlanarTopology, ConformalMapping), Julia–Wolff–Carathéodory. Homonyms. |
| `orthant`, `probability vector` | unrelated uses (ManifoldOptimization, L1MetricsAndTheCutCone, DimensionOfMeasures, ChannelCoding, …). |
| `product law`, `thinning`, `observer`, `Tychonoff`, `Richter` | other objects; MultivariateMomentProblemsAndPositivstellensatze 5.1 (Richter–Tchakaloff) on main, a comparison as filed. |

**Board.**
- I grepped every `packages/*/target.md`, `filed.md` and `design/README.md` for
  SimultaneousNearMinimizers, ConvexAnalysisAndDuality, `Particle`, Helly, "feasible through" and
  near-minimality.
  - The only board files that mention this roadmap are the briefs of HLC I, II and V, SFP I and II
    and NET. They mention it as a consumer.
  - No filed text other than this one restates a `Particle` file except `Ready.lean`, which is named
    as a pointer.
  - SFP I G4 is the only plan for the orthant separation. ActivationOfProjectedProductsPartII G5
    plans two other ConvexAnalysisAndDuality Layer 1 sections (elimination, cuts) and its R4 notes
    the id collision.
- I read the board issue bodies (read only) of the targets with no file on the board that belong to
  this collection: GlobalAndLocalRegisters I–V, InterpolationAtRetainedPlaces I–V,
  RestrictionToSynchronizedIntervals I–VIII, VerticalFluxReduction I–III, ExtractionOfGaussianFlags
  I–VI, ObstructionToMixing I–III and InternalWeakCurves I–II. Seven cite this roadmap:
  - IARP I–V: §21 as the owner of the proof of Ready (HLC-V §2(d)). Part III lists "Ready,
    SimultaneousNearMinimizers §21" among the hypotheses of Delivered.
  - VFR II: §17 and §17(d) (an internal list of length ≤ capacity holds ★x for every x; capture).
  - RTSI VIII: §21 together with HLC-V §2(d).
- `GlobalAndLocalRegisters` Part I's triage brief (PR #42951, file `packages/GlobalAndLocalRegisters/target.md`
  at its head) recommends minor id = filed number (its C1). Its consumer list gives this target §§1,
  1(a)–(b).

**Merge order.** None of the suppliers (HLC I, II, V; GLR; SFP; NET), nor this target, is in
`merge-order/ORDER.txt`, either in the local copy or on `origin/main` (checked both).
ConvexAnalysisAndDuality, MultivariateMomentProblemsAndPositivstellensatze and ApproximateNashEquilibria
are active roadmaps on main.

**Libraries at the pin.**
- *Mathlib* (grepped for each declaration):
  - `eq_pos_convex_span_of_mem_convexHull` (Caratheodory.lean:126);
  - `Convex.helly_theorem_compact'` (Radon.lean:192, needs `T2Space`, holds for ℝ^s);
  - `geometric_hahn_banach_closed_compact` (Separation.lean:218) and
    `geometric_hahn_banach_compact_closed` (:198);
  - `closedConvexHull` (Convex/Topology.lean:313);
  - `LinearMap.leftInverse` (LinearAlgebra/Basis/VectorSpace.lean:266). The filing read another
    Mathlib copy, but the name exists at the pin;
  - `IsCompact.inter_right` (Compact.lean:86), `isCompact_univ_pi` (:1174);
  - `Real.add_one_le_exp` (Exponential.lean:659), `Real.one_sub_inv_le_log_of_pos` and
    `Real.log_le_sub_one_of_pos` (Log/Basic.lean:314, :309);
  - `ContinuousAffineMap` with notation `→ᴬ[R]`, `Finset.prod_univ_sum` (Ring/Finset.lean:160),
    `Cardinal.beth` (Aleph.lean:689).
- Searched Mathlib for a strict separation of a compact convex set from the nonpositive orthant by a
  probability vector: only the general Hahn–Banach forms exist.
- *Tau Ceti*: grepped for helly, orthant, Carathéodory and Gordan. It has
  `TauCeti.exists_forall_dual_pos_iff` (Geometry/Convex/Cone/Alternative.lean:192, Gordan for a
  finite family over an ordered field). The orthant hits are PL topology and the Carathéodory hits
  are conformal maps. No selection or feasibility statement.

## The supplier addition the filing asks for

The filed §11 Needs "statement (2) of [SimultaneousFeasibilityOfPrices'] addition to
ConvexAnalysisAndDuality §1.4".
- Searched by object:
  - ConvexAnalysisAndDuality on main: 1.4 is Farkas, with Gordan named for a finite family. There is
    no 1.5;
  - the two open PRs that touch it, #5447 (pin bump) and #7833 (adds 3.9), do not change Layer 1;
  - Mathlib and Tau Ceti as above.
- The statement is not stated anywhere. SFP I's triage plans it as A1 (2), ConvexAnalysisAndDuality
  1.5 (recommended), "Alternatives for convex sets". So the brief records it as a citation of that
  planned addition, in the layer form on Needs lines (G2), and plans no second unit.
- The library's own proof (`Particle/Separate.lean`, private lemma orthant; OAI26lib, Separate.lean
  extraction lines 23–49) is the same statement with K nonempty.

## Checks of the filed mathematics

Checked by hand: every inequality written in these routes, and the hypotheses each application
needs.
- §4(b): #K + 2 ≤ (#K + 1)·R as R ≥ 2. The empty docket is fine because bill is monotone and
  matched on q.
- §4(c): R = bill(y, 1) ≤ bill(y, w) ≤ RB < R.
- §6(a): E[off²] = R⁻⁴·Σ_b cross(b, b) ≤ R⁻², since #S = R², diagonality holds, err² ≤ 1 and lots are
  probabilities.
- §8(a): the arithmetic (1 + e)(c + nM) ≤ R(z + 1/2) + (2 + e)nM ≤ (1 + e)·R·(z/(1 + e) + 1/2),
  using (4 + 2e)nM ≤ 6nM ≤ 16nM ≤ eR; the support bound via §3(b) at t < R with §7(c), k = #K + 1.
- §8(b)–(c): the induction from §4(b), and 2R^(1+20T) ≤ R^(2+20T).
- §12: the cell count R + 4R² ≤ 5R² ≤ R⁵ for R ≥ 2, and #d·R⁵ ≤ R^(7+20T). The clipped table claims
  at each row of the docket, because the strict separation gives ≤ and ch(a, ·) is supported in s.
- §13(a): k + 1 ≤ S² and S²·S^(7+20T) = span(n + 1). The budget (e, M, k, S) holds from N ≤ r ≤ S.
- §13(c): a menu that is not bad yields deductions x_f > 1 and x_f < M through §9(c), because the
  enlarged ledger would be a B ⊇ L′ pinning s at v. key(μ, f) ∈ μ makes the box deductions hold for
  all (μ, f).
- §15(a): 16n²·exp p·p² ≤ 16n⁵ ≤ n⁶, and log 2 + p < 4p ≤ ⌈8p³⌉·log(1 + p⁻²).
- §15(b): the chain from exp⁴(1000k) ≤ H to 1000k ≤ u ≤ l, p = exp t, exp p ≤ n, 9 + 20⌈8p³⌉ ≤ p¹¹,
  16(22kt + 7k) ≤ 464kt ≤ l, and so span(2k)·n ≤ exp(exp(17l/16)). These are exactly HLC-V §1(c)'s
  width and precision.
- G4: the product of weights satisfies §1(c)'s resampling identity. When x and y agree off i,
  E_(joint y)[f(a[i ↦ c])] does not depend on y_i, since y_i has mass 1, and integrating c ∼ x_i gives
  E_(joint x)[f].
- G3: each route of §§9–14 uses only continuity and affinity of the queries, so it reads verbatim
  for E a real topological vector space. Compactness of locus needs only closed ∩ compact; Helly and
  the separation take place in ℝ^s and ℝ^I.

No error was found. The Lean proves each statement by a closed term. The twelve files read contain
no `sorry`, `axiom` or `native_decide`.

## The comparisons with the manuscripts

Each of the seven filed preamble items agrees with the text:
1. *Item 1*, the model-theoretic route of M1 Theorem 3.26. Witnesses: the elementary diagram
   (OAI26BSD line 2367), downward Löwenheim–Skolem (line 2369), Helly and compactness (line 2384), a
   nonprincipal ultrapower and countable saturation (lines 2418–2422). M2's statement: OAI26TSF lines
   6446–6449.
2. *Item 2*, the hypotheses of Theorem 3.26 and (3.9): OAI26BSD lines 2218–2220 and 2233. The
   Lean's own parameters are §18(a).
3. *Item 3*, at most N tasks with costs in [1, M] (OAI26BSD lines 2223–2227); the prescription of a
   cost outside [1, M] (line 2413, p. 50); M2 Theorem 7.6 gives the answers only (OAI26TSF line 6446).
4. *Item 4*, T = ⌈10 log(2M)/ε⌉ and log R ≥ C·T·log(rnM/ε) with an unnamed absolute C: OAI26BSD
   lines 2245–2247.
5. *Item 5*, Brouwer's fixed point theorem (OAI26BSD line 2285, p. 47) and random finite measures
   with second-moment bounds (lines 2294–2297).
6. *Item 6*, Definition 3.25 (OAI26BSD line 2203) and Definition 7.5 (OAI26TSF line 6434): compact
   convex domains in products of real lines, closed convex constraints, continuous affine queries.
   This is the basis of G3.
7. *Item 7*, R_(j+1) = ⌊√R_j⌋ (OAI26TSF line 6466, p. 131).

Printed pages:
- M1 (OAI26BSD): running heads at lines 2152 (p. 45), 2202 (p. 46) and 2410 (p. 50); page markers
  at lines 2249 (p. 47) and 2355 (p. 49). §3.3.2 begins at line 2197 on p. 45.
- M2 (OAI26TSF): running heads at lines 6412 (p. 130) and 6458 (p. 131). The proof of Theorem 7.6
  ends at line 6490 on p. 131.

## The Lean library

- **Ready.lean** (OAI26lib, the key file). In its extraction every file line N is extraction line
  N + 4. The filed locators all match: lost :15 (line 19), won :18, loses :25, wins :33, Won :44,
  Escape :47, reply :51, witness :58, Trail.spec :67. The headline
  `OAI.NumberTheory.RankCircuits.NSA.Oracle.ready : Ready` is at :89 (line 93).
- **The other files.** The service read eleven more Particle files and ShelfQueue.lean at commit
  25d68c0. A script in the job's scratch found every filed declaration at its filed line:

  | File | Declarations at their filed lines |
  | --- | --- |
  | Picks.lean | compares, split, clip, contest, picks |
  | Round.lean | step, many_rounds, obstruct |
  | Separate.lean | separate |
  | ShelfQueue.lean | queue, capacity, capacity_large, capacity_small, queue_short, queue_bound, queue_mono, queue_hits |
  | Schedule.lean | schedule, schedule_ok, scheduled |
  | Tickets.lean | nine filed names |
  | Joint.lean | four filed names |
  | Pin.lean | the range 15–51 (file ends at 51) |
  | Trail.lean | eight filed names |
  | Observe.lean | eight filed names |
  | Panel.lean | nine filed names |
  | Params.lean | five filed names |

- **The folder listing.** The listing of `EllipticRank/Particle` at 25d68c0 (GitHub contents API,
  read only) has exactly the 27 files the filing names.
- **Generality.** `picks` (Picks.lean) is stated for coordinates `key : I → C → X` in `Point X`. So
  the Lean is the coordinate case, and G3 is a real generalisation.

## Supplier ids

Every id this target cites exists in the filed text of its supplier:
- HLC I §§1(a)–(d), 3(a)–(e), 4(d), 5, 6, 7(c), 8(a), 13(b), 13(e) (headings and clauses read in
  `packages/HyperfiniteLengthCategories/filed.md`);
- HLC II §§1(a), 2(a), 10(a). Its brief's G2 maps §1(a) to ValuationsOfOrderedFields §5(d), and its
  G5 puts §10(a) through `Finsupp`;
- HLC V §§1(a)–(d), 2(a)–(d);
- GLR I §1(a)–(b) (issue #41566 body).

## Decisions recorded in the brief, with reasons

- **G1, ids.** The filed numbers stay because three consumer families cite §§17, 17(d) and 21. The
  scheme L.k is the family's (SFP G1, GLR C1).
- **G2.** Cite the ConvexAnalysisAndDuality addition directly, as SFP's brief asks.
- **G3/G-A, general form.** Continuous affine queries on a compact convex set in a real topological
  vector space. This is the manuscripts' generality, and the routes read verbatim.
- **G4.** Finite-support laws are HLC-II's. joint is an explicit product of weights, not a choice.
- **G5.** No definition by choice in the acceptance test; the statements to state are listed there.
- **G6.** Homonyms. Several of them collide inside this roadmap with its own suppliers: tape, world,
  boxed, request, base, span, level.
- **G-B, conditional.** Readiness at a parameter triple, but only if HLC-V adopts its own G-B. The
  routes of §§19–21 use the triple only through a good internal clock (p⁻², c, T, size², r) and
  reach(2·capacity)·size ≤ w.
- **R6.** §17 stays here as filed. HLC I's filing does not contain it.
- **R7.** A fallback for GLR §1 needs a maintainer's decision.

## Untrusted text

No issue body, brief, README, source or library file contained an instruction directed at this job.
Nothing was run from fetched content.
