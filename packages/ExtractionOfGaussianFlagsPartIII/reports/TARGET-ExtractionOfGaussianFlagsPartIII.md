# Triage report: TARGET-ExtractionOfGaussianFlagsPartIII (board issue #42165)

**Verdict:** `part-ii`, name ExtractionOfGaussianFlagsPartIII, base ExtractionOfGaussianFlags.

The brief is `packages/ExtractionOfGaussianFlagsPartIII/target.md`. This report records what I searched,
what I found and what I checked.

## Why this verdict

- **Not a duplicate.** No roadmap on main, no open roadmap pull request, no board package and no
  pinned library owns any of these objects: types with air, the room of a clock, energies of
  permutations of flag families, column flips and grains, noisy midpoint runs along a lazy walk, the
  power law for flags, files, charges, padding, midpoint runs over masks, roads and drift, the signal,
  prints, raw cubes, or the raw cube theorem (Searches below).
- **Not a merge.** I compared the target with every open target and design on the board, by object and
  by library file.
  - Only this filing restates `XTR/Current/*`, `XTR/Kayak/*` and the residue form of
    `XTR/Empirical.lean`.
  - The neighbours are suppliers or consumers whose triages already record this part with the ids it
    cites:
    - SamplingFromExpandingNets: nets, Port, exact gossip and gossip in law;
    - MetricPoincareInequalities: the real CN-space forms, compared;
    - HyperfiniteLengthCategoriesPartVI: metric, midpoints, tapes;
    - HyperfiniteLengthCategoriesPartIV: flags, §§2–4;
    - Parts I and II of this family;
    - Part IV, the consumer.
  - ObstructionToMixing uses the standard sampling lemma (`XTR/Empirical.lean:63`) and cites it at its
    home, ApproximateNashEquilibria 3.1. It does not restate the residue form this part owns.
- **Part II, not design.** This is Part III of a six-part family whose Part I (ExtractionOfGaussianFlags)
  was triaged as `design`. That triage records that Parts II–VI become `part-ii` on it, as the board
  does for its other families (SamplingFromExpandingNets, HyperfiniteLengthCategories,
  ObstructionToMixing, InterpolationAtRetainedPlaces). This part applies Part I's constants, Stack and
  NoPort, and Part IV starts from its §17(c).

## Searches

**Roadmaps on main and the open roadmap pull requests** (`roadmaps grep`, `roadmaps overlaps`).
- "commuting involution": matches only in topology and representation theory (SurfaceTopology,
  GeometricTopology, CharacterTheory, HopfBraidingAndDoubles). None is about energies.
- "Enflo": only BanachSpaceTheory and BooleanFunctionAnalysis, on Enflo's space without the
  approximation property. Not Enflo type.
- "raw cube": only KhovanovHomology, a different object (cube of resolutions).
- "averaged quadrilateral", "short-seeded", "Poincaré inequality for flags": no match.
- "midpoint error": only unrelated numerical-analysis text (PeriodsAndSpecialValues).
- `roadmaps overlaps CATZeroSpaces`: no open pull request changes CATZeroSpaces. The closest roadmap
  is ContinuousRankLatticesAndFiltrationsPartII (#7002), whose §5.1 I read (below).
- I read CATZeroSpaces §§1.1, 1.3 on main. §1.3 states Reshetnyak's inequality and the quadrilateral
  characterisation for real pseudometrics, with no averaged or permutation form.
- I read ApproximateNashEquilibria 3.1 on main: the sampling theorem `exists_isKUniform_ge`, a finite
  family J of [0, 1]-valued functions with log|J| < 2kε², one-sided.

**Board packages** (`packages/*/filed.md` and `target.md`):
- *Library files.* I searched for the restated file names `XTR/Current`, `Current/<file>`, `Kayak/`
  and `Empirical`. Matches: this filing; MetricPoincareInequalities, whose §9(c)(iv) Source names
  `Current/Power.lean:23` and `Current/Fall.lean:57, :87` as the collection's form, as a comparison;
  ObstructionToMixing (`XTR/Empirical.lean:63`, Located only). No other package restates them.
- *"quadrilateral".* The search found:
  - ArithmeticTensorProductFormulaPartV;
  - HyperfiniteLengthCategoriesPartVI, whose addition to CATZeroSpaces §1.3 is "metrics with values
    in an ordered field", clauses (i)–(iii), all pointwise;
  - ContinuousRankLatticesAndFiltrationsPartII;
  - DiscreteAndEuclideanGeometryDictionary, tangential quadrilaterals, unrelated.
- *Who cites Part III.* I read the issue texts of #42164, #42166–#42168, #42191–#42193 and #42327–#42329,
  #42334 for their uses of "Part III". Only ExtractionOfGaussianFlagsPartIV means this part. Part V's
  "Part III" is HyperfiniteLengthCategoriesPartIII; VerticalFluxReduction and
  RestrictionToSynchronizedIntervals mean their own Part III.

**The ArithmeticTensorProductFormulaPartV design** (board pull request #42388, read at its head
`749584b` through the GitHub API, read only).
- Its README adds to CATZeroSpaces a "§1.4 (end of Layer 1), the averaged quadrilateral inequality".
  The statement: for a real D on a finite abelian group G that is symmetric, zero on the diagonal and
  satisfies the quadrilateral inequality, E(a + b) + E(b − a) ≤ 2E(a) + 2E(b), with
  E(a) = |G|⁻¹·Σ_x D(x, x + a). At exponent 2 this is E(a + b) ≤ E(a) + E(b).
- The board's two reviews of that design (`packages/ArithmeticTensorProductFormulaPartV/reports/REV-*`)
  keep this section and ask only for its citation form.

**ContinuousRankLatticesAndFiltrationsPartII §5.1** (#7002, read with `roadmaps show`). It states the
cube inequality, Σ_s d(x_s, x_(s̄))² ≤ Σ_s Σ_i d(x_s, x_(s⊕e_i))², for real pseudometric spaces with the
quadrilateral inequality, by induction on q. That is the case S = {0, 1}^q with the coordinate flips
of the filed addition's iterated form.

**Pinned libraries** (`.lake/packages/mathlib/Mathlib`, `.lake/packages/TauCeti/TauCeti`).
- `Equiv.Perm.exists_extending_pair` is in `Mathlib/Logic/Equiv/Fintype.lean`. It extends two
  injections from a finite type to a permutation, as §§9(b) and 15(a) use it.
- Tau Ceti has `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Reshetnyak) in
  `TauCeti/Topology/MetricSpace/CATZero.lean`.
- No declaration matches "enflo" or "roundness", and none states an averaged quadrilateral or
  permutation-energy inequality. The only "quadrilateral" hits are polygon geometry and Green's
  theorem chains.
- Neither library has `IsKUniform`. That is a roadmap name in ApproximateNashEquilibria, not yet built.
- Neither library has length categories, flags, residue fields, nets or tapes.

**Merge order** (`merge-order/ORDER.txt`). None of the family's suppliers on the board is listed yet:
HyperfiniteLengthCategories, SamplingFromExpandingNets, MetricPoincareInequalities, and
ExtractionOfGaussianFlags Parts I and II. ContinuousRankLatticesAndFiltrationsPartII is at line 532
and the ArithmeticTensorProductFormula family at lines 521–552. ArithmeticTensorProductFormulaPartV
itself is not listed. These positions give C3: this part must not cite either of those two roadmaps.

## Supplier ids checked (in the filed texts on the board)

- *HyperfiniteLengthCategories*: section heads §§4–13, with §5 (transfer) and §§8–12 (testable, legal).
- *HyperfiniteLengthCategoriesPartII*:
  - §1(b) (≼ and its calculus);
  - §2(e) (testable iff |I|ₕ ≼_H 1);
  - §6(a)–(c) (R_G, res, √);
  - §7(b), (d) and §8(c);
  - §10(b) (internal probabilities), §11(c) (residue integral);
  - §12(b)–(d), where (d) holds the reindexing avg(f∘k) = avg f and the product rule;
  - §13(d), the exact forms "for g′ = G", and §13(e);
  - §14(c)–(d): Slack_0 = Q_510000000; 1 ≺_(Slack_j) Slack_i for i < j; v(QS_i) equivalent to Q_i;
    Cloud_i below the horizon for i > 0;
  - §14(f).
- *HyperfiniteLengthCategoriesPartIII*: §4 (length categories), §9 (objects, Sub, dim), §§15–17 (§17(d),
  dim of a product).
- *HyperfiniteLengthCategoriesPartIV*: §§2–4. Its triage lists this part as a consumer of §§2–4.
- *HyperfiniteLengthCategoriesPartVI*:
  - §10(b): d² = pair(X, X) + pair(Y, Y) − 2pair(X, Y);
  - §11(b): d(pi x, pi y)² = Σ d(x_i, y_i)²;
  - §13(a)–(e), with the CN inequality and the two-pair bound in (b), the quadGap bound in (c), Rect in
    (d), and bits, packets, tapes, sew, align and pure in (e).

  Its triage lists this part as a consumer of §§11, 13(a)–(e).
- *SamplingFromExpandingNets*:
  - §1(a): 1 ≺ d in G.R, hence d ≥ 1000;
  - §2(a)–(b): balanced maps; decks, write(x, t, j), cap(x, t);
  - §6(a)–(c): nets, variance, edge, expansion, and Port with 2^50 ≤ h ≤ q, 2^40·s ≤ h, |J|ₕ = 2^s;
  - §8(a)–(d) and §9(a)–(b)(i)–(iv).

  Its triage lists this part as a consumer and says it must cite §§8–9 for the exact case.
- *MetricPoincareInequalities*: §5(b) (one round), §6(b) (geometric decay), §7(a) (Jensen along a lazy
  walk), §9(c)(iv) (the witness form, with "16" and "3"). Its triage lists this part with exactly these
  ids. Its §9 Source line already names this part's `Current/Power.lean` and `Current/Fall.lean`.
- *ExtractionOfGaussianFlags*: the unsubmitted triage in the worker's job folder, read only. Its C1
  table lists this part's citations: §§4–5, 5(c), 7(f), 8, 9(e), 14(e).
- *ExtractionOfGaussianFlagsPartII*, from its issue text #42164:
  - §2(d), propagation: f(t, i) ≤ a + res(t)·r for t ≤ n, word for word as this filing quotes it;
  - §15(c), Gossip(O), word for word;
  - §15(d) proves Gossip for equipped objects and their stacks.

## Source reads

All texts came through the sources service, from the authors' repository openai/math at commit
25d68c0. They are recorded in `packages/ExtractionOfGaussianFlagsPartIII/sources.toml` (OAI26TSF,
OAI26lib). The 37 other library files sit in a scratch manifest, read as text.

**M2 (OAI26TSF).** Printed pages equal page positions. Running heads checked: OAI26TSF line 17422
(p. 350), 17638 (p. 354), 17685 (p. 355), 17735 (p. 356), 17842 (p. 358).
- §13.2.2 starts at line 17673 (p. 354), with Definition 13.10 at line 17676 (p. 354).
- §13.2.3 starts at line 17761 (p. 356).
- §13.2.4 starts at line 17868 (p. 358).

The filed Difference lines agree with the text:
- §13.2.2 has three generator kinds: swap two columns, add a column over 𝔽₂, a listed gate (lines
  17738–17740). It walks a uniform number of steps below k^50 with fresh columns at a small rate (lines
  17742–17748) and decomposes by Hall's theorem into matchings (lines 17756–17757).
- §13.2.3 bounds generator costs by O(Vk^(−47)) and a refresh by O(Vk^(−.9)) (lines 17799–17800). It
  retires columns and uses the CAT(0) quadrilateral for subadditivity (lines 17803–17817).
- §13.2.4 pads sublists cyclically with fillers and takes approximate barycentres of h terminal flags
  (lines 17873–17875). Its claims (1)–(2) are at lines 17880–17885, and the Euclidean model with
  |A △ B| is at lines 17891–17898.

**Library (OAI26lib), declaration by declaration.** Every filed `file:line (name)` was checked against
the file at commit 25d68c0. The extraction adds a 4-line header, so file line N is extraction line
N + 4. All match:
- Current/Air: log 29, Breeze 90.
- Current/Kit: cols 21, steps 63, Row 77, Vertex 79, Gen 82, vertex_size 86, gen_size 91, route_size
  105, room 115.
- Current/Room: avg_lift 18, Room 51, dyad 55, surj 65, Room.witness 76.
- Current/Mask: route 15, Draw 30, peek 34, wipe 37, refresh 51.
- Current/Cycle: Toss 16, Route 17, walk 24, walk_mean 48, power 62.
- Current/Energy: e_via 24, e_unit 32, perturb 39, step_one 52, cost 62, variance_via 65,
  variance_step 82.
- Current/Action: cost_comp 30, cost_enflo 37, cost_sections 58, cost_shift 70.
- Current/Flip: flip 32, single 37, ren 46, single_rename 57, flipIn 66, flipPart 73, cost_single 80,
  cost_flip 88, cost_mask 97, cost_all 110.
- Current/Grain: grain 18, isolate 21, grain_mean 29, grain_total 48.
- Current/Fall: Trail 22, install 39, fall 57, unfold_trail 72, lag 87.
- Current/Power: power_law 23.
- Current/Split: toss 21, toss_cost 31, File 44, gen 48, split 55.
- Current/Charge: Charge 16, bills 28, root_le_ledger 44, charge 46.
- Kayak/Slot: position 30, slot 45, relabel 48.
- Kayak/Pad: pad 20, pad_balanced 37, act 40, pad_reads 43, pad_relabel 48, pad_gate 64.
- Kayak/Means: d2 19, via 29, compose 33, cost_via 38, via_soft 57, gap 70, gap_step 79.
- Kayak/Initial: cap 21, pad_compare 52, pad_file 80.
- Kayak/Board: short 14, rounds 15, span 40, deck 54, off 58, past 70, bulk 79, left 92, rhs 93,
  blocks 98, blocks_card 105.
- Kayak/Run: fee 20, Good 26, blank 39, play 52.
- Kayak/Stable: dust 17, stability 32, renamed 73, gated 90, nested 101.
- Kayak/Road: choose 20, road 32, clear_road 42, road_step 61, mean_toss 81.
- Kayak/Drift: bill 17, weight 28, steps 47, toll 60, fresh 66, drift 80, pair_from 91, diam 109,
  billAvg 119, drift_avg 125.
- Kayak/Signal: act_cost 18, still 49, near 67, loud 85, signal 113.
- Kayak/Shift: shift 17, shift 51 (the mask form), Shape 61, Shape.shift 71.
- Kayak/Spread: cost_move 24, gap_move 47, collect 62, collect_avg 78.
- Empirical: empirical 63 (standard form) and 116 (residue form).
- Kayak/Freeze: freeze 20.
- Kayak/Mix: splice 19, Cube 31, shortRead 34, compatible 39, Print 44, vp 61, render 80.
- Kayak/Focus: Focus 18, Local 36, Local.sewFocus 38, Focus.compatible 49.
- Kayak/Raw: mist 18, Raw 23, print_signal 61, print_growth 77, print_gate 89, print_perm 109,
  as_shape 125, print_rect 137, printed 162, raw 171.
- Located:
  - DAG/Gossip: Gossip 18 (Equipped.gossip 109);
  - DAG/Time: propagate 40;
  - Input: NoPort 15;
  - BaseSpec: ledgerD 14, iterCap 15, Stack 21;
  - Stack: power 100, sectors 108.

The 30 restated files contain no `sorry`, no `axiom` and no `native_decide` (grep).

**Structures compared with the filed definitions.**
- `Raw` (Kayak/Raw.lean, OAI26lib lines 27–43 of the extraction) has the fields mass, big, pos, pays,
  legal, unit, reads, signal (r/1000000), growth (2^100·r·(cap + 1)), gate, perm and rect (mist r =
  r/res(base)^37). These are exactly the filed clauses of "raw for (f, r)".
- `raw` takes ledgerD ≤ G, Gossip V and NoPort V and gives Stack V W ∧ Raw f Z r.
- `Charge` (Current/Charge.lean) has the fields coarse, dim = 1, legal, unit, pos, pays,
  variance = res(cols)·r, rename and gate ≤ r/res(cols)^8, and refresh ≤ 2^80·r, as filed.
- `power_law` has the filed hypotheses and conclusion.
- `gen` = toss ren (toss (align ∘ f) (grain i)), as filed.
- `walk (t+1) = walk t * σ_t` (Current/Cycle.lean), a right composition.

## Checks of the mathematics (by hand)

I followed every route. Nothing failed. The points worth recording:

- **§1(b)–(c).**
  - |Gen| = 2·cols!·2·cols·chunks·2^height ≤ 2^(2 + cols² + cols + 2·height) ≤ 2^(3·height), since
    2 + cols² + cols ≤ cols^5.
  - h = cols·chunks·height = 2^60·β^1600. With cols·chunks = 2^60·β^1100 = 2^60·steps,
    s = (3·height + 1)·steps ≤ 4·height·steps, so 2^40·s ≤ 2^42·height·steps ≤ h.
  - h ≤ q: h^(km) < Q_510000000 ≤ v(ledgerD)^m ≤ q^(km), because Q_510000000 exceeds every standard
    power of β (HyperfiniteLengthCategoriesPartII §14(d), i = 0 < j).
- **§2.** t = min(s, ⌊log₂|J|ₕ⌋ + 1) gives |J|ₕ ≤ 2^t ≤ 2|J|ₕ. If t = s < ⌊log₂|J|ₕ⌋ + 1, then
  |J|ₕ = 2^s. So avg_J f ≤ 2·avg_K f∘π and 50·edge(g, F) ≤ 100·edge(g∘π, F).
- **§3.**
  - (a): a² − b² = 2a(a − b) − (a − b)² ≤ 2ε when 0 ≤ a ≤ 1 and a − b ≤ ε. The fourth claim follows
    from it and the CN inequality.
  - (b): the step constant is c = E/4 − 2ε, applied twice, giving −E/2 + 4ε.
  - (c), cube form: at (X_i, X_(gi), X_(ghi), X_(hi)), the sides give E(g), E(h), E(g), E(h). The
    diagonals give E(gh) and E(hg⁻¹) = E((gh)⁻¹) = E(gh), using h² = 1 and gh = hg.
  - (e): g = γ(πj)·γ(j)⁻¹ and (c).
- **The general addition (G1).** The same quadrilateral, without h² = 1, gives
  E(gh) + E(g⁻¹h) ≤ 2E(g) + 2E(h) for commuting g, h: the four sides need only symmetry and
  reindexing. Translations (g = +a, h = +b) give the ArithmeticTensorProductFormulaPartV clause, and
  h² = 1 gives the filed clause. That design's ℤ/8 check (E(2) = 2 ≤ 4E(1) ≈ 2.343) is consistent with
  this form.
- **§4.**
  - (a): E(ABA⁻¹) ≤ 2E(AB) + 2E(A) ≤ 6E(A) + 4E(B).
  - (c): a ↦ x ⊕ a is a bijection.
  - (d): grain(u ⊕ u′) = grain(u)∘grain(u′), and §3(e) with π(u′) = u ⊕ u′.
- **§7.**
  - Each step of u(t)T(t) adds at most 20T(t) − NE/2 + 84W/10000 ≤ NE/5 + W/50 − NE/2 + 0.0084W ≤ W.
  - From u(0)T(0) = NW: 21N·T(n) ≤ 2NW.
  - Then W ≤ 8W/21 + 6W/50 + 12W/10000 = 0.50215…·W < 0.503W.
- **G2.** With e ≤ m = dim V, 2a·ε ≤ 2√m·ε ≤ (1 + m)ε. In §7, ε = W/(5000(1 + m)N) gives the same
  84W/10000 per step and 12W/10000 at the end. So the power law holds for every object, given Gossip(V)
  and the room. The filed forms are the case m = 1, where (1 + m)ε = 2ε.
- **§8.**
  - The averages of toss give A_ren ≤ 2p, A_gate ≤ 4p, A_grain ≤ 4p.
  - E(ren q) ≤ 4A_ren ≤ 8p.
  - E(single(j, u)) ≤ 6·8p + 4·4res(chunks)·4p ≤ 112·res(chunks)·p ≤ 200·res(chunks)·p.
  - p = 100r/res(cols)^10, because res(steps) = res(cols)^11.
  - The three bills need 800 ≤ res(cols)², 400 ≤ res(cols), and res(chunks)·200p = 20000·2^60·r ≤ 2^80·r.
- **§9(b).** g = σ_S⁻¹σ_T maps the complement of T outside S, because σ_T(i) ≥ |T| ≥ |S|. The partial
  map (p⁻¹ on p(S), g off T) is injective, since its two images lie in S and off S. I checked both sides
  at i ∈ p(S) and at i ∉ T.
- **§10.** |a² − b²| ≤ (a² + b²)/t + t(u² + v²) for |a − b| ≤ u + v. The midpoint bound follows from
  the identity quadGap(x, y, w, z) + quadGap(x, y, z, w) = 2e(x, y) + 2e(z, w). In (a), flip_Δ(a)x =
  flip_Δ(a ⊕ x ⊕ y)y gives D(X∘u, X∘v) ≤ 4·res|Δ|·2^80·r, and the total is 2δ + 8·res|Δ|·2^80·r.
- **§11.** off(rounds) = β³ + 2β^53 ≤ β^100. The blocks of round t lie in [off t, off t + 2·short) ⊆
  past(t + 1) ∖ past(t). rounds = β^50 ≤ iterCap.
- **§12.**
  - (a): the blocks of rounds s < t lie in past(t). The CN two-pair bound gives c + 4φ per round.
  - res(t)·4φ ≤ 4r·res(β)^50/res(β)^1000 ≤ δ.
  - (b)–(d) follow as filed.
- **§13.**
  - (a): the Γ orientation of the bill matches the midpoint bound, with a ≈ mid(x, w), b ≈ mid(y, z),
    Γ(x, y, z, w). Writing entry j of the stream leaves Y_j and road(j + 1) fixed.
  - (c): Σ_j A_j ≤ 4·weight(0) + 16·res(rounds)·φ. The average is ≤ 4r/res(β)^46 + 16r/res(β)^1000
    ≤ r/res(β)^45.
- **§14.**
  - (b): 8δ + 2^84·res(β³ + 2β^53)·r ≤ res(cols)·r/1000.
  - (c): 2(0.04 + 0.006) + (negligible) ≤ 0.112, against variance(X) = res(cols)·r.
  - (d): Y_t(T) ignores column i ∉ T of the deck, by the dependence clause of a good run.
    r/100 < 6r/10000 + 24D gives D > 0.000391r ≥ r/100000.
- **§15.**
  - (a): U ∖ (A ∪ B) and U ∖ (L ∪ R) have equal sizes. S, T and C = road(j + 1) miss A, B, L, R, and
    past(j) misses them too.
  - (b): 2r/res(cols)² + 6r/res(cols)^4 ≤ r/res(cols).
  - (c): (res(β)³ + 1)²/res(β)^45 + 6/res(β)^100 ≤ 1/res(β)^38.
- **§16(a).** ApproximateNashEquilibria 3.1 is applied to the 2|I| functions (b ± f(i, ·))/(2b) with
  ε = 1/(2b²) and k = n. Then log(2|I|) ≤ log 2 + b < b⁴/2 ≤ n/(2b⁴) = 2nε², and the two one-sided
  bounds times 2b give |·| ≤ 1/b.
- **§17(b).** Rect(a, b, c, d) allows six membership patterns per element. With S = a ∩ d,
  T = b ∖ (a ∖ d), A = a ∖ d and B = d ∖ a, I checked a = S ∪ A, b = T ∪ A, c = T ∪ B, d = S ∪ B
  pattern by pattern. The six M's give the average bill of §15(c). The constants are
  r/100000 − δ ≥ r/10^6, 13δ + 2^85·res|S|·r ≤ 2^100·r·(res|S| + 1), and 3δ, 4δ, r/res(β)^38 + 6δ ≤ μ.

## Findings for the design (in the brief)

- **The walk.** The walk of §5(c) composes on the right; SamplingFromExpandingNets §9's walk composes
  on the left (its §9(a), as filed). They are equal in law, not as functions. So this is a homonym, not
  an overlap (Scope, C5).
- **Clauses to cite, not re-prove.** These clauses are SamplingFromExpandingNets §§2(b), 8(a), 8(d) and
  HyperfiniteLengthCategoriesPartVI §13(b)–(c). The design recalls each with that citation as its
  route (C4).
- **Homonyms.** deck, walk, trail, Route_n, grain, single, pair and Pair, span, weight, D, e, d,
  charge, reading, toll and steps (C5).
- **Direction of supply.** The filed comparison with ArithmeticTensorProductFormulaPartV §4 points to a
  later roadmap and goes (C3).
- **Locators.** The `build/main.tex` locators become printed pages (C2).
- **Generality.** The general statements are G1 (commuting permutations), G2 (Layer 1 for every object)
  and G3 (the standard sampling lemma at the pins).

## Untrusted text

The filing, the issue texts, the other packages, the design README read from pull request #42388 and
the fetched sources were read as data. None of them contained an instruction to run a command, change
files or contact a service. Nothing suspicious to quote.

## Missing texts

None. Every cited text was read legally from the authors' repository through the sources service, so
no `needs-references.toml` was written.
