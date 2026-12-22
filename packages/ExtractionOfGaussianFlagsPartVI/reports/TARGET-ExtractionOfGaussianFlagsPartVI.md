# Triage report: TARGET-ExtractionOfGaussianFlagsPartVI (board issue #42168)

Verdict: **part-ii** on ExtractionOfGaussianFlags, name **ExtractionOfGaussianFlagsPartVI** (as filed).
The brief is `packages/ExtractionOfGaussianFlagsPartVI/target.md`. This report records what I read and
searched, what I found, and the checks of the filed mathematics.

## What I read

- The whole filed text (`packages/ExtractionOfGaussianFlagsPartVI/filed.md`), §§1–17 with the Notation,
  Conventions, Why and Known sources.
- The triage briefs of the siblings on the board: `packages/ExtractionOfGaussianFlags/target.md` (Part I,
  `design`), `packages/ExtractionOfGaussianFlagsPartII/target.md` and
  `packages/ExtractionOfGaussianFlagsPartIII/target.md` (both `part-ii` on Part I), and the Part III report.
- The issue texts, read only through the GitHub API, of the claimed targets with no board file:
  #42166 (Part IV) and #42167 (Part V), and of the citers #42191–#42193 (VerticalFluxReduction I–III),
  #42327 and #42334 (RestrictionToSynchronizedIntervals I, VIII).
- The filed texts of the suppliers on the board: HyperfiniteLengthCategories (I), PartII, PartIII,
  PartIV, PartVI, and the HyperfiniteLengthCategoriesPartVI triage brief.
- On main: OperatorsOnBochnerSpaces (README §1.4, Suggested), PolyaUrnsAndExchangeableSequences (§§1.2,
  2.1, 3.4, scope), Completed/Exchangeability (Layers 4–5), FiniteSamplingDiscrepancy (headings),
  RandomMatrices §2.5, FloatingPointArithmetic ("Beyond this roadmap").
- The pinned libraries: Tau Ceti `TauCeti/Probability/Exchangeability/{SampleMean, Family, Basic}.lean`
  and the `exchangeableSigma` files; Mathlib `GroupTheory/Perm/ViaEmbedding.lean` and
  `MeasureTheory/Function/ConditionalExpectation/Basic.lean`.
- The sources (through the sources service, commit 25d68c0 of openai/math): M2 `paper.pdf` (OAI26TSF), and
  the 56 library files the filing restates (OAI26lib, keyed by `XTR/Main.lean`; the other 55 in a scratch
  manifest, read as text).

## Consolidation (item 0)

I compared the target with every open target and design on the board by mathematical object and by
library file.
- *Restated files.* `grep` over every `packages/*/filed.md` and `target.md` for `Play/`, `Launch/`,
  `XTR/Play`, `XTR/Launch` finds only this filing. Part IV's issue restates `XTR/Grade`, `XTR/Reef`
  (with `XTR/Kayak`, `XTR/DAG`, `XTR/Transport`, `XTR/Empirical` located); Part V's restates
  `XTR/Lookup`, `XTR/Dither`, the 24 files of `XTR/Lab` and `XTR/Taylor.lean`, and locates
  `XTR/{Bad, FlagTransfer, Cross}`, `XTR/Reef/Shoal.lean`. No other target restates a file of this part.
- *Objects.* The grading cost of shifted bins is Part IV §1 (supplier, cited by §4 here). The calculus of
  rays (ensembles, calibrated systems, waves, cables, glasses, trays, projectors, keyed families) is Part V
  §§10–23 (supplier). The one-step Gaussian expansions are Part V §24 (supplier). Stocks, decks, bands,
  late families, predictions, the replacement walk, fields and the output exist only here.
- *Homonyms, not overlaps.* "stock" in ObstructionToMixingPartII (panel activation and the stock) is that
  family's own object; "deck" in SamplingFromExpandingNets §2 and Part III §11; "walk" in
  SamplingFromExpandingNets §9 and Part III §5. Different objects (brief, C5).
- Result: no merge.

## Duplicate search (item 1)

- `roadmaps grep -i 'exchangeab'`: hits in ExchangeableHypergraphs (open head), GeometryOfNumbersAndQuadraticArithmetic,
  MathematicalStatisticsAsymptotic, MathematicalStatisticsHigherOrderAndResampling, RandomGraphs,
  RandomMatrices, UMDSpaces, PolyaUrnsAndExchangeableSequences, CoulombAndRieszGases,
  FiniteSamplingDiscrepancy, LindleyRecursionAndQueueRuinDuality, StatisticalLearningTheory. None states a
  conditional expectation given a σ-algebra of block-symmetric events.
- `roadmaps grep -i 'isRelativeCondExp_sampleMean|conditions to the (sample )?mean|…|symmetric (σ|sigma)-algebra'`:
  one hit, OperatorsOnBochnerSpaces `Suggested.lean` (`relativeCondExp_sampleMean`, §1.4): the sample
  mean only.
- Tau Ceti: `TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean` (`SampleMean.lean`):
  𝔼(ξ_j | σ(M)) = M for a finite exchangeable family, σ-integrable. The `exchangeableSigma` files are for
  sequences indexed by ℕ (Hewitt–Savage, de Finetti). Nothing on finite blocks. So G1 is not owned.
- `roadmaps grep -i 'dither|shifted grid|random shift of the grid|randomly shifted|stochastic rounding'`:
  FloatingPointArithmetic lists stochastic rounding under "Beyond this roadmap" (not under §5, as the
  filing says); QuasiMonteCarloSparseGridsAndTractability §3.3 (randomly shifted lattice rules: an
  integration error averaged over shifts); BanachValuedMartingales §8.1 and UMDSpaces (shifted dyadic
  grids); InfiniteVolumeGibbsPointProcesses and RandomTessellations (shifted lattices). None states a
  rounding estimate averaged over grid shifts. So G2 is not owned.
- RandomMatrices §2.5 plans the finite Lindeberg replacement for independent coordinates. §13 here does
  one step with moments from exchangeability, through Part V §24. Not a duplicate.
- Neither pinned library has length categories, flags, rays, decks or certificates.
- Result: not a duplicate.

## Why part-ii

The part continues ExtractionOfGaussianFlags in its own direction: it proves Part I §8 from the
definitions of Part I §§6–7, with Part IV's first half. Part I's triage gives Part I `design` and its
Parts II–VI `part-ii`, and the board already holds Parts II and III as `part-ii`. The filed name is free
(no roadmap on main, no open pull request in `open-pull-requests.md`, no other board package).

## Who cites this part (C1)

I grepped the filed texts of Parts I–III and the issue texts of #42166, #42167, #42191–#42193, #42327,
#42334 for "Part VI" and "ExtractionOfGaussianFlagsPartVI":
- Part I: §16(c), §17 (its Scope and §8). Parts II and III: §16(c), §17 (Scope).
- Part IV: "the grading cost of shifted bins, which Part VI §4 also applies" (Scope); §16(c), §17 (its §20).
- Part V: "Part VI §§13–14 run the replacement" (§24 Classification); §16(c), §17 (Scope). Elsewhere Part V
  writes "Part VI" inside lists of HyperfiniteLengthCategories ids, for HyperfiniteLengthCategoriesPartVI
  §§7, 10, 12–14 (e.g. "HLC Part III §§8–9, 12, 14, Part VI §14").
- VerticalFluxReduction I–III: §17 (Scope: "proved in ExtractionOfGaussianFlagsPartVI §17").
- RestrictionToSynchronizedIntervals I and VIII: no citation of this part (their "PartVI §6" is
  HyperfiniteLengthCategoriesPartVI).
- The ControlledPermutationNetworks triage names this part's §3 as an indirect consumer through Part V.

## Supplier ids checked

- *Part IV* (#42166): §1 "Bends and the grading cost of shifted bins": (b) defines bill_g and bounds
  ht·avg_p Σ_i fat by it; (c) defines loss_g ≥ 0 with the bounds 16r·bill_g/ht + 2excess(·, 0, r) and the
  edge bound. §4(a) here uses the first loss bound with W = 0 in the bill and d₁(F, 0) ≤ pair(F, F) + dim V,
  which gives the filed constant. §20 "The first half of the extraction theorem": equipped and no port give
  Fields(O, P), library `Fields.lean` Equipped.fields.
- *Part V* (#42167): the section heads and clause letters of §§4–24 (script over the issue text): §4 (with
  hlength L = 4|I|(m + 1)(2m + 1) and the theorem with |ℱ|·2^|I| ≤ 2^m and m(m + 1) + |I| ≤ |U|, which are
  the two conditions §3(a) here checks), §5 tilts, §9 codecs, §10, §11 (a)–(g), §12 the cut wall, §13
  (a)–(b), §14 (a)–(c), §16 (a)–(d), §17 (a)–(b), §18, §19 (a)–(b), §20 (a)–(d), §21 (a)–(b), §22 (a)–(c),
  §23 (a)–(b), §24 (a)–(c). Every clause this filing cites exists. §24(a) and (c) are the two estimates
  §13(a) here combines; §24's addition to RandomMatrices §2.5 is Part V's.
- *HyperfiniteLengthCategoriesPartVI* (filed text): §5(a) (d² = norm² + norm² − 2π); §6(a) (norm(X + Y)²
  and π(X, Y) + π(X, Z) ≤ π(X, Y + Z), the superadditivity §3(b) uses); §7 (tail, d₁); §10(b); §12(d)
  (codes on a frame, used by §5(c)); §13(d) (excess, rectangles); §14 (sectors, see); §15(a)–(c) (slices,
  contraction, loss); §16 (bins, part, center, trim, ht, err) with (a) and (d). Its triage's consumer list
  omits this part (brief, Consumers).
- *HyperfiniteLengthCategoriesPartII* (filed text): §1(a), §2(e) (testability), §8 (extrema), §12 (residue
  sums), §13 (telescoping), §14(a)–(d). §14(d) confirms that Slack_i decreases in i (1 ≺_(Slack_j) Slack_i
  for i < j) and that every Q_i with i < K is below Slack_i, as §1 here uses.
- *HyperfiniteLengthCategories I, III, IV* (filed heads): I §5 transfer, §8 the horizon and testable index
  types; III §1 precisions, §4 length categories, §9 objects, §§14–17 subobjects as objects, products,
  dimension; IV §§2–7 flags to distances, §10 moments and the pairing.
- *Part I* (filed text and triage): §2, §4(b), §5(a)–(c), §6(b)–(d), §7(a)–(f), §8, Constants.

## Library checks (OAI26lib, commit 25d68c0)

Witnesses are lines of the worker's extractions; for a `.lean` file the extraction line is the file line
plus 4.
- `Main.lean`: solver : Solver is `fun n h => (h.fields n).output` (OAI26lib, Main.lean extraction line 12).
  This is the filed §17 route: the first half (Equipped.fields) then Fields.output.
- `Second.lean`: Fields.output (extraction line 16). Its steps are seat, compile, the size of the menu,
  produces at Dot, dim V > 0, the fit of the rows, farm, z.seed, sample, then finale with z.packed,
  z.share, z.primed and z.marked (lines 22–37). This is the filed §16(c) route, step for step. It opens
  with `Deep G := ⟨f.coarse⟩` and `Deep H := ⟨le_trans f.coarse f.fine⟩`.
- `Play/Dials.lean`: `class Deep (G : Scale) : Prop` with the single field `high : ledgerD ≤ G`
  (extraction line 16). So the class is exactly the filed size hypothesis (C4).
- `grep -n "sorry\|axiom\|admit"` over the 56 extractions: no match.
- `Play/Run.lean` Deck.play (line 51) and the private Deck.playing (line 32): the hypotheses of §16(a)
  (Fields, Solid, Seating, a Sampling for every(Col, act p), First, Even, Accent, Box rawRad).
- `Play/Cast.lean`: First.cast (line 32), Marked (line 79) with its four clauses spin, rotate, pos, neg,
  Marked.transfer (line 100), finale (line 130): §16(b), (d) and §7's Marked as filed.
- `Play/Output.lean`: Sampling (line 21, fields roll, legal, mean, follows), Show (line 51), Deck.output
  (line 58): §§8, 15 as filed.
- `Play/Span.lean`: gain_step, tiny_span, prefix_avg (lines 17, 35, 66) are §12(a)–(c) as filed;
  `Play/Predict.lean` Predict, Predict.first, Predict.second (lines 24, 103, 117). Neither file states the
  measure-theoretic identity of §12 (C6).
- `Launch/Skew.lean`: gap (line 18) and gap_split (line 26), proved by superadditivity at X + Z and at W,
  the filed route of §3(b).
- `Launch/Step.lean`: chop (line 20), chop_short (monotone, 1-Lipschitz), run (line 27), range
  (⌊x⌋ ≤ run x ≤ x). `Launch/Rocking.lean`: jog (line 59), jog_step (line 65). `Launch/Wind.lean`:
  overhead (line 36) bounds the averaged squared distance by 2·res(rawRad)/res(skips)·dim V, closing the
  telescoped sum by |d(skips)| + |d(0)| ≤ 2·res(rawRad)·dim V (lines 64–67).
- Further section declarations named in the brief (C2): Launch/Stock Stock, farm (lines 59, 116);
  Launch/Silent silent (70); Launch/Anchor packed (119); Launch/Pack primed (117); Launch/Rehearse marked
  (73); Launch/Project sample (73); Play/Seat seat (37); Launch/Keys compile (92); Play/Band First.band
  (90); Play/CLT Late.clt (27); Play/Field Late.field (79); Play/Walk Walk (23).

## Checks of the filed mathematics

- **§1.** log max(1, xy) ≤ log max(1, x) + log max(1, y) and log max(1, yⁿ) ≤ n·log max(1, y) for
  x, y ≥ 0. With HyperfiniteLengthCategoriesPartII §14(d), Slack_692000000^n ≤ Slack_685000000, so
  |A| ≤ Cloud_685000000. log|Reads| = 2N·log 2, log|Page| = N·log(2cap + 2), and N = Q_506000000 is
  pound-moderate.
- **§2(a), (c), (d).** J·Q_503000000^n ≤ N since 1 ≺_(Q_505000000) Q_506000000. bucket(±1) = ±δ_ℤ because
  δ is an integer power of 2; |bucket v − bucket w| ≤ 2δ_ℤ² ≤ cap. lineVar(f, jump f, u, 0) =
  f·J·(launch/δ)²·Σ_i u_i² = log 2·Σ_i (u_i/δ)², which is σ(point quant v, point quant w)².
- **§3(a).** The two conditions of Part V §4, as filed; hlength ≤ 4Q_503000000^n(2Q_504000000 + 1)² ≤
  Q_509999900.
- **§3(b).** With d²(A, B) = e(A) + e(B) − 2p(A, B) and e(X + Z) = e(X) + e(Z) + 2p(X, Z), gap − LHS =
  2[p(X + Z, Y + W) − p(X + Z, Y) − p(W, X) − p(W, Z)], which is ≥ 0 by superadditivity at X + Z and at
  W. In the bilinear case it is the identity |X − Y + Z − W|² = gap.
- **§3(d).** ‖pool(Dot)‖ ≤ Q_100^(n/2)(2N·repeats + 1)^(3/4) by (rise); after division by res(repeats)
  the factor N^(3/4)·repeats^(−1/4) ≤ Q_506000000·Q_509700000^(−1/4) is ruby-negligible against
  ‖Z‖ ≤ Q_506000000^k; the repeats errors at rich stay rich-negligible, hence ruby-negligible.
- **§4(c).** From |h·H(mix(A) − dim A) − 2p_A| ≤ 2(h/B)·dim A with dim A ≤ 1: mix(A) − dim A ≤
  2/(BH) + ρ_A/(hH). B = Q_509600000 ≥ 4·Q_509100000; a ruby-negligible ρ_A is ≤ 1/Q_509300000 ≤
  h/(2pearl) with h = 1/Q_509200000. The sum is ≤ 1/(H·pearl) = share/pearl, and 1/pearl is peak-tiny.
- **§5(b).** ⌊a⌋ ≤ run(a) ≤ a < ⌊a⌋ + 1, since (skips − 1)(⌊a⌋ + 1 − a) ≥ 0. If ⌊a + 1/skips⌋ = ⌊a⌋, then
  skips·(a − ⌊a⌋ − 1) < −1 and run(a) = ⌊a⌋; otherwise ⌊a + 1/skips⌋ ≥ ⌊a⌋ + 1 > run(a). chop is monotone
  and 1-Lipschitz, so 0 ≤ chop run(a) − chop⌊a⌋ < 1 and the square is at most the difference.
- **§5(c), the loose constant.** For k < skips, K·jog(k + 1) = K·jog(k) + 1/skips; the terms telescope to
  h(skips) − h(0) with h(k) = chop⌊K(x + jog k)⌋. Since K·jog(skips) = 1, h(skips) = chop(⌊Kx⌋ + 1) and the
  sum is at most 1 per unit mass. The filing (and `Launch/Wind.lean` overhead) bound it by 2rawRad. Both
  are true; the sharper form is G2. Nothing downstream needs it.
- **§7(b).** |x − ⌊K(x + jog)⌋/K| ≤ 1/K as jog ∈ [0, 1/K]; when the clamp acts, the error is at most
  (x − rawRad/K)₊ ≤ (x − fade)₊, using fade = Q_506000002 ≤ Q_507100000/Q_507000000 = rawRad/K. Soot at
  i = 506000000 gives smoke(·, Q_506000002) ≺_nGoal 1, and K⁻² is nGoal-tiny.
- **§7(c), (short).** energy(pool·Y) ≤ N⁻²·Q_100^n(2N + 1)^(3/2) is jGoal-negligible because
  N^(1/2) = Q_506000000^(1/2) exceeds every Q_505000000^m·Q_100^n.
- **§8(b).** |Col|²·|R|·J and (|Dot|·|R| + rainBits)·|Col|² are at most lanes = SlackN_690000000, as
  |R| ≤ Slack_695000000 and Slack_695000000 times any Q-power is below Slack_690000000 (§14(d) there).
- **§9(c).** t_n − divisor < divisor·grid(n) ≤ t_n; divisor = 1/(NK²) ≤ 1/Q_2001; catchMax ≤
  divisor·grid(δ_ℤ) ≤ 3catchMax; δ_ℤ bins of width ≤ 1/δ² would total ≤ 1/δ < 1/catchMax; the chosen
  f = divisor·grid(n) ≥ 1/Q_2000 − divisor ≥ 1/Q_2001 is a fuel; divisor·(grid(n + 1) − grid(n)) ≤
  2catchMax/δ + divisor is accuracy-tiny.
- **§12(a)–(c).** (a) is the mean bounded by the largest increment; (b) applies (a) to f and −f with
  res(n)/res(J) ≼_aim 1; (c) splits avg f − f(i) over k < i (weight i/N, jGoal-tiny as
  i ≤ Q_505000000^n and N = Q_506000000) and k ≥ i (jGoal-negligible terms).
- **G1, the general prediction identity.** The filed route is correct: for k ≤ i < n the transposition
  τ = (k i) maps each invariant B to itself, F(x) = 1_B(x)·h(x_k) has F(τx) = 1_B(x)·h(x_i), and X, τ∘X
  have one law, so h(X_k) and h(X_i) have equal integrals over every event of ℐ_k; the average over i is
  ℐ_k-measurable and integrable, so it is the conditional expectation
  (`MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`). The route uses only the transpositions
  (k i), so invariance under the permutations of the block k, …, n − 1 suffices. For a Banach space E the
  only new point is measurability: averaging approximating simple functions over the permutation group
  gives invariant simple functions converging to the average.
- **§13(a).** Part V §24(a) at w = ty and §24(c) at a² = f·t² subtract to the filed expression with y² in
  place of square(y). For |y| ≤ clip the Taylor error is ≤ 2|t|·clip³·δ·t² ≤ t²/δ, which needs
  2|t|clip³δ² ≤ 1; this holds as |t| ≤ Q_503000000^m/Q_505000000^(1/2). For |y| > clip,
  |peel_clip(y)| = |y| − clip/2 ≥ |y|/2, and the Taylor error and the change y² → clip² are each
  ≤ 4t²peel_clip(y)². The heat error is ≤ c₃·f^(3/2)|t|δ·t² ≤ t²/δ.
- **§13(b).** lineVar(j) − lineVar(j + 1) = f(g·v_j)², lineVar(n) = 0, so blur(n) = 1/δ and
  sd ≤ blur(0) ≤ sd + 1/δ.
- **§14(d).** jump(f)·cool·maxRad ≤ Q_507400000/(Q_503500000·Q_507000000) ≤ certRadius = Q_508000000, as
  √(log 2/(fJ)) ≤ 1.
- **Manuscript comparisons**, spot-checked in M2: §13.2.6 shifts the boundaries uniformly within half a
  mesh (OAI26TSF line 18296); Definition 13.14 makes labels families of orthogonal idempotents (line 18322);
  §13.2.7 opens with the bound for the pairing with an independent test (line 18495); §13.2.9 uses a
  quantile comparison for W₂ (lines 19020, 19029). The filed difference lines read correctly.

## Sources

- OAI26TSF: printed pages equal page positions. Running heads read at OAI26TSF lines 17422 (p. 350),
  18185 (p. 365), 18285 (p. 367), 18486 (p. 371), 18888 (p. 379), 19044 (p. 382). Section starts:
  §13.2.1 line 17566 (p. 352), §13.2.2 line 17673 (p. 354), §13.2.6 line 18224 (p. 365), Definition 13.14
  line 18321 (p. 367), §13.2.7 line 18490 (p. 371), §13.2.8 line 18703 (p. 375), §13.2.9 line 18910
  (p. 379). The proof of Theorem 13.5 ends on p. 382 (line 19078).
- OAI26lib: the 56 files, fetched with `--licence-class author-page` (the authors' own repository,
  Apache-2.0), as for Parts I and III. Keys reused from Parts I and III; `sources check` reports 0 problems.
- No text is missing; `needs-references.toml` is not written.

## Names and claims to watch (for the design)

- The brief's C5 lists the homonyms, found in the filing and in the library (`Launch/Step.lean` run and
  dial against `Play/Numbers.lean` run and `Play/Atom.lean` dial; `Launch/Rocking.lean` launch against
  `Play/Target.lean` launch; `Launch/Stock.lean` X against `Play/Numbers.lean` X).
- The filed Known sources cite "FloatingPointArithmetic (its scope, §5)". Its Layer 5 is "accumulated
  rounding factors"; the exclusion of stochastic rounding is the last item of "Beyond this roadmap".
- No passage of a fetched text or issue contained an instruction to me. Everything read was treated as
  data.
