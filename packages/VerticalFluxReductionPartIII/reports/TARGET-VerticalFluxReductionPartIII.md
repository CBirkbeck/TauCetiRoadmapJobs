# Report: TARGET-VerticalFluxReductionPartIII

**Verdict:** `part-ii`, name VerticalFluxReductionPartIII, base VerticalFluxReduction. The brief is
`packages/VerticalFluxReductionPartIII/target.md`, and the manifest is
`packages/VerticalFluxReductionPartIII/sources.toml` (three keys; `sources check` reports 0 problems).
`needs-references.toml` is not written, because every source was read.

## Why this verdict

- The filing is Part III of a three-part family (VerticalFluxReduction I–III, board issues
  #42191–#42193). Part I's triage, merged on the board's main as
  `packages/VerticalFluxReduction/target.md` (verdict `design`, design issue #43217), says: "Parts II
  and III (#42192, #42193) are later parts, by the board's convention `part-ii` on this one".
  ExtractionOfGaussianFlags, RestrictionSpacesOfStations and InterpolationAtRetainedPlaces follow
  the same convention on the board.
- The part continues Part I in the same direction:
  - it builds a plate (Part I §7(a)) from a band (Part II §18(a));
  - it applies Part I's strictification theorem (Part I §7(c));
  - it proves the reduction that Parts I and II name as the family's headline.
- No roadmap, pull request, board package or pinned library owns its objects ("Duplicate search"
  below). It is not a merge, because no open target or design plans the same theory
  ("Consolidation").

## Inputs read

- The filed text, whole (`packages/VerticalFluxReductionPartIII/filed.md`, 18 sections, the
  addition, the sources).
- The board issue texts of Part I (#42191) and Part II (#42192), read with `gh issue view` (read
  only). Part I's triage brief (on the board's main, through `gh api`) and its design issue #43217.
- The triage briefs on the board of every supplier the filing names (HyperfiniteLengthCategories
  I, II, III, VI; ExtractionOfGaussianFlags I, II, III, IV; RestrictionSpacesOfStations;
  InterpolationAtRetainedPlaces I, III; ObstructionToMixing I, II, III; GlobalAndLocalRegisters I,
  II, V; SimultaneousArithmeticRealization), and their filed texts for the cited ids.
- RegretMinimizationAndEquilibria (main): README §§1.3, 1.5, and `Suggested.lean`.
- The merge order, the open-pull-request list, the board package index (empty: no package is under
  review), and the pinned Mathlib and Tau Ceti.

## Consolidation

I compared the target, by object and by library file, with every open target and design listed in
the brief.
- *VerticalFluxReduction I, II* (#42191 design #43217; #42192 claimed). They are other parts of the
  family. Part I restates `ER/HX` and `ER/PlateBuild`. Part II restates `ER/Flux/{Request, Target,
  Predict, Seat, Moves, Score, Packing, Slots, Price, Security, Menu, Rated, Potential, Peak, Tiny,
  Atlas, Band, Mesh}` (its Sources line). This part restates the other 26 files (Stratum,
  StratumOps, Width, Unwrap, Meet, UnwrapMatrix, Plate, Pass, Vertical, Track, Trace, Fork, Compile,
  Law, Action, Delivery, Delivers, Alarm, Slip, Reel, Trial, Yield, Sessions, Game, Answer, Main).
  None is in another filing.
- *ExtractionOfGaussianFlags I* (design #43145) defines bands, vertical arrows, windows, recipients,
  equipment and no-port (its §§3, 5) as definitions only. §9 here builds one instance. Its brief's
  C1 lists this part with §§1, 1(d), 3, 3(a)–(c), 5, 5(a)–(c), 6, 6(b), 8, 9, 9(a). Supplier.
- *ExtractionOfGaussianFlagsPartII* (target #42164). Its §3(a) proves meets and joins of tight
  sectors tight for every band in the sense of ExtractionOfGaussianFlags §3(a). §2(c) here is more
  general (exchanges along moves between powers) and is needed before §9(b) builds such a band.
  It is a comparison, recorded as C4, and not an overlap.
- *ObstructionToMixing II, III* (designs #43028, #43029) own actions of a stock, Active, the clock
  and the veto. Their briefs list this part as a consumer (OTM-III: §20, §20(a), §21(a), (b); OTM-II:
  §§1–2, 2(c)). OTM-III's brief adds that the vertical realisation is this family's.
- *SimultaneousArithmeticRealization* (design #42823) owns stocks, signed cell tables and Ready. Its
  brief lists this part with §§1, 2(a), (e). Supplier.
- *InterpolationAtRetainedPlacesPartIII* (design #43091). Its brief says that `Flux/Action.lean` and
  `Flux/Unwrap.lean` are this part's, and that they differ from its own `Gate/Unwrap.lean`. No
  overlap.
- *GlobalAndLocalRegisters I, V* (designs #42955, #43014). Their briefs list this part as a consumer
  of mills (§§5, 11, 13, 13(ii), 13(iii)), and say that the "delivery of d for t" here is another
  object than their delivery class.
- *ObstructionToMixing I* (design #43013). Its brief says that this part's mixing (approachability
  over slips) is not its packing by leakage.
- *RestrictionToSynchronizedIntervals I–VIII* (#42327–#42334). They are consumers: Parts II and VIII
  cite §18 here.
- The other open targets and designs (dictionaries, the arithmetic and geometry families, …) share no
  object with this part.

## Duplicate search

`roadmaps grep` over main and the 452 open pull-request heads:
- `vertical flux`: no match.
- `flux theorem`: only SymplecticGeometry/HamiltonianReduction (the Calabi flux of symplectic
  isotopies). Unrelated.
- `tight (cut|sector|strat)`: only MatchingTheory (tight cuts of matching-covered graphs).
  Unrelated.
- `Serre quotient.*flux|flux zero`, `interval category`: no match.
- `compiled action|compile\(`: only Foams (compilation of foam words). Unrelated.
- `Theorem 12\.3|Theorem 12\.9|obstruction to mixing|flux` within ZerosOfEllipticLFunctions,
  RankAndOrderOfVanishing and TateShafarevichFiniteness: no match. The end goals do not yet cite this
  family.

Pinned libraries: neither Mathlib nor Tau Ceti has length categories, sectors, plates, mills,
stocks or templates. I searched for `Blackwell`, `approachab`, `regret`, `supermodular` and
`IsSubmodular`; the results are recorded under G1 and G2.

## Supplier ids

Every id the filing cites outside the family exists in the supplier's filed text with the content
used. I located sections with a small script over the quoted `> §n.` headings and read each cited
clause:
- HyperfiniteLengthCategories: §5 (a–e), §8(d) (retracts of testable types onto probes), §11.
- HyperfiniteLengthCategoriesPartII: §1, §2(d), §6, §7(b), §8(e) (maxima on testable types), §8(f)
  (legal maximising selections), §12, §13(c), §14(b)–(e). I read the text of §14(b)–(e): Slack_0 =
  Q_K (d) and Ej_0 = Q_K (e), with K = 510000000, as (Z2) of the filing uses.
- HyperfiniteLengthCategoriesPartIII: §1, §6, §7 (a–e), §9(d), §12(c)–(d), §14 (a–b), §15, §17.
- HyperfiniteLengthCategoriesPartVI: §14(a).
- RestrictionSpacesOfStations: §13 (a–c).
- ExtractionOfGaussianFlags: §1(d); §3(a)–(c) (I read all three); §5(a)–(c) (equipment needs
  ledgerD ≤ G < H, depth completeness at iterCap; no port needs dim 1, id + id injective and a clock
  with q moderate at ledgerD); §6(b) (Output); §8; §9(a).
- ObstructionToMixingPartII: §1; §2(c)–(d).
- ObstructionToMixingPartIII: §20 with (a); §21(a) (Active), §21(b) (Veto). I checked that the
  veto's hypotheses (a scale G with EjS_2 ≤ G, dim V = 1, id + id injective, an active action) are
  what §12(c) supplies at G = EjS_5.
- GlobalAndLocalRegisters: §5; §11; §13(ii) (depth completeness at every N ≼ A), §13(iii) (browse).
- SimultaneousArithmeticRealization: §1; §2(a), (e).
- ActivationOfProjectedProductsPartII: §14(a)–(e) exist; cited in the Scope only.
- InterpolationAtRetainedPlaces: §21 (Prediction(m, r), the statement (P) of §18).

Two small gaps in supplier briefs, for their designs (no action here):
- HyperfiniteLengthCategoriesPartII's report lists this part's ids without §8(f), which §14's route
  uses.
- ObstructionToMixingPartII's brief lists §§1–2, 2(c), and the filing also cites §2(d).

Family ids:
- Part I (#42191 issue text): §1(c), (d); §2(a)–(c); §5(a)–(d); §7(a)–(d); §13. All present, with
  the content used. Part I's brief lists the same ids for this part. Its §7(d) (and its G2, the
  lattice form) is what C4 asks the design to cite for read and post.
- Part II (#42192 issue text): Constants (E2); §1(a) (regime), §1(d) (synchronised, good, total =
  V^Big); §2(a), (b); §3(a), (b); §8; §9(a)–(c); §10(d), (f); §11(a)–(d); §12(a), (b), (e);
  §16(a), (c), (d); §18(a); §19(e). All present. Part II's (A) is stated for "a sector of total",
  and total = V^Big (its §1(d)), as §18 here restates.

## Consumers found

`gh search issues "VerticalFluxReductionPartIII"` in the board repository (read only) returned
#42193 (this), #42192 and #43217 (Part I's design), and #42328 (RestrictionToSynchronizedIntervalsPartII,
which writes "the flux theorem (VerticalFluxReductionPartII §3(b), proved in VerticalFluxReductionPartIII
§18 …)"). #42334 (RestrictionToSynchronizedIntervalsPartVIII) cites "VFR-III §18" twice, for
hypothesis (i) of its arrangement. The other parts of that family cite Parts I and II only (#42327:
Part II §12; #42329, #42333: Part I, among them its §3). Parts I and II cite no part of that family, so there is no
cycle.

## The addition (G2)

- *Searches.*
  - `roadmaps grep`: `approachab` finds only RegretMinimizationAndEquilibria (§1.5 and its
    `Suggested.lean`) and OnlineConvexOptimization (a citation of it).
  - `nonpositive orthant` finds no approachability statement (ParetoEfficiencyAndScalarization,
    #4756, uses the orthant for Pareto cones).
  - `largest remainder|apportionment|pure response`: no match.
  - `blackwell` finds, besides §1.5, ZeroSumStochasticGames #3424 (the Big Match) and renewal
    theory. Unrelated.
  - Mathlib: no Blackwell, approachability or regret.
  - Tau Ceti: `TauCeti/GameTheory/Regret/Matching.lean` (regret matching, mixed strategies) and
    `TauCeti/Algebra/Order/Ring/PosPart/Sq.lean` (`TauCeti.max_add_sq_sub_bounds`:
    0 ≤ max(x + y, 0)² − max(x, 0)² − 2·max(x, 0)·y ≤ y²).
  - `roadmaps overlaps RegretMinimizationAndEquilibria`: no open pull request changes it.
- *What §1.5 states.* Approachability of a closed convex S for mixed strategies p in the simplex
  of a finite ι against adversarial q, in expected payoff, with rate D/√T. Its Check identifies
  regret matching with the halfspace strategy for the nonpositive orthant. It has no pure-response
  form for an arbitrary set C, and no histogram rounding.
- *Route checked.*
  - (i): Φ_K = Σ_x max(S_K(x), 0)². Choose c_(K+1) for w = max(S_K, 0). Coordinatewise, for a ≤ 0,
    max(a + y, 0)² ≤ y² ≤ R²; for a > 0, max(a + y, 0)² ≤ a² + 2ay + y². So
    Φ_(K+1) ≤ Φ_K + 2·Σ_x w(x)·u(c_(K+1), x) + n·R² ≤ Φ_K + n·R², and Φ_0 = 0.
  - (ii): the case w = 0 uses any response to any histogram (X is nonempty). For w ≠ 0, round μ·w
    with Σ frac < n, so at most n − 1 increments are needed; then |h − μ·w| ≤ 1, and the slack
    −n·R absorbs the error.
  - The filing's M ≥ 1 can be dropped: for M = 0 the hypothesis says some c has 0 ≤ −n·R. That
    forces R = 0, where u = 0 and any c serves, or the hypothesis fails. The brief asks the design
    to check this and state the general form.
- *Library.* `Flux/Game.lean` (pick, play, strategy; Mathlib imports only) proves the case
  C = histograms of total M, listed by a fixed map. Its round_counts is the rounding of (ii). It
  contains no `sorry`.

## G1 (the exact exchange principle)

- Tau Ceti `TauCeti.IsSubmodular.isSublattice_minimizers` (`TauCeti/Order/Lattice/Submodular.lean`,
  namespace TauCeti.IsSubmodular) states that the minimisers of a submodular function over a
  sublattice form a sublattice. GraphConnectivityAndFlows and MatroidOptimization (main) cite it.
- ContinuousRankLatticesAndFiltrationsPartII (#7002) §10.2(b) states the sublattice of maximisers
  for its F_a = deg − a·val.
- `roadmaps grep 'modular on the (set of )?(maximi|minimi)'`: no match. No library or roadmap
  states that each supermodular summand is modular on the maximisers.
- The two Checks of G1 were verified by hand (the brief gives the values).

## Library checks (OAI26lib, commit 25d68c0)

Read through the sources service. Main.lean is under the manifest key; the other ten files went to
a scratch manifest, so that the roadmap keeps one key. Each filed "Source" line number was compared
with the file (extraction line = file line + 4):
- Main: reduction :16 (OAI26lib line 20).
- Stratum: step :27, step_size :37, slack :55, level :59, rival :63, Crisp :74, Tight :77,
  conservation :80, submod :93, nn :111, tight_s :121, Crisp.compete :130, Crisp.holds :137.
- Width: unit :29, bound :36, excess :52, compete_left :55, rated :67, Crisp.safe :72,
  Tight.bank :81, Tight.width :94, Tight.cash :103, Tight.absorb :110.
- Pass: Port :29, read :36, dim_read :47, read_inf :52, read_sup :60, read_onto :72, room :82,
  whole :84, room_dim :92, post :96, dim_post :108, receive :112, run :126, act :130,
  moves_run :132, post_image :137, io :149, dim_kernel :157, act_comp :167, act_add :175.
- Vertical: cell :31, stone :33, dim_stone :35, coil :40, room_coil :67, coarse :73, vertical :78,
  Deliver :112, equipped :117.
- Compile: plot :37, graph :45, chart :63, compile :79, compile_inj :85, at_graph :89, compute :98.
- Action: Motion :37, scalar :53, gate :56, action :66, active :103, noPort :111.
- Delivery: Delivery :26, delivery :44.
- Sessions: File :24, Deck :26, Strategy :29, strategy :36, few :55, sessions :78, rounds :87.
- Answer: mix :25, clear :47, answer :60.
- Game: round_counts :19, pick :77, play :118, strategy :136.

All 82 match. No file contains `sorry`, `admit` or `axiom`. The other 15 files (StratumOps, Unwrap,
Meet, UnwrapMatrix, Plate, Track, Trace, Fork, Law, Delivers, Alarm, Slip, Reel, Trial, Yield) were
not read. The design reads them when it writes their sections.

## Manuscript locators

Positions in the worker's extraction, with the printed page read from the running head:
- OAI26TSF:
  - Theorem 10.7, line 13687, p. 274;
  - Theorem 12.3, line 16396, p. 329;
  - "Lifting cuts to the original category" (line 16417) and "Computing with cuts and adding flags"
    (line 16436), p. 330;
  - §12.2, line 16454, p. 330;
  - Definition 12.4, line 16480, p. 331;
  - (12.1), line 16556, p. 332;
  - Definitions 12.5 (line 16565) and 12.6 (line 16577), and "Additivity of flux on intervals"
    (line 16593), p. 333;
  - Definition 12.7, line 16615, p. 334;
  - "The quotient by objects of flux zero", line 16675, p. 335;
  - Theorem 12.9, line 16847, p. 338;
  - Proposition 18.3, line 23822, p. 477;
  - Theorem 18.5 (line 24156) and §18.4 (line 24169), p. 484.
- OAI26BSD: Theorem 3.65 (line 4317) and §3.7.2 (line 4338), p. 88; Definition 3.66, line 4475,
  p. 91.

The running heads carry the page position as the printed number. The paragraph titles and numbers
agree with the filed ones. I read Theorem 12.3 (OAI26TSF lines 16396–16453). It states a functor F
with three bullets and a vertical realisation, as the filed differences say. The brief records that
the functor form is not adopted (C5).

## Numerical checks (C6)

- §1(b): the inequality is exactly the gain clause of Part II §18(a).
- §1(c): slack(s^I) − (level(x) + rival(x)) = (pot(n^I) − pot(x))/step = slack(x), since
  level + rival = (pot(x) − pot(s^I))/step; and level(n^I) = res|I|ₕ·step/step.
- §3(a): D(n.lo, s.hi) = dim obj(through(s, n)) ≤ tl(n, s) = mass n − mass s (s ≤ n) ≤ 8·step.
- §12(c): bit = Qbits_K/2^20 and n = 2^bit give n^(2^20) = 2^(Qbits_K) = Q_K = Ej_0. So q = n is
  moderate at ledgerD and v(ledgerD) ≼_q 1.
- §15(a):
  - width ≥ 1/tier_7 − 1/tier_9 ≥ 1/tier_8;
  - pen ≤ 1/tier_9 ≤ width/100 iff tier_9 ≥ 101·tier_7;
  - warn ≤ 2·tier_15, sales ≤ −tier_11/2 and |pay_j| ≤ 2·tier_7.
- §15(c): sales = denom·(D(σ.hi) − D(σ.lo)) − 6·denom·width ≤ −4·denom·width ≤ −4·denom/tier_7,
  and denom ≥ tier_19·Ej_5^(−k).
- §16(c):
  - R = Ej_8 ≥ 2·Ej_7 + 1;
  - Ej_11/2 − 1 ≥ |tests|ₕ·R;
  - (Ej_10·|tests|ₕ)^(1/2)·Ej_8 ≤ Ej_10/Ej_9 − 1, because |tests|ₕ·Ej_8²·Ej_9² + 2·Ej_9 ≤ Ej_10.
- §17(a): warn ≤ 2·tier_10·tier_15 ≤ tier_16. §17(c): tier_10/tier_9 ≤ 4·target_j·width, since
  target_j ≥ Ej_5^(−k) and width ≥ Ej_10/Ej_8.

## Letter clashes (for C7 of the brief)

Besides the words and the letters t, r, u, w, n, K that the brief lists, these letters name two or
three objects in the filed statements and routes:
- e: the isomorphism of powers of ExtractionOfGaussianFlags §1(d) (§4) and the environment (§12).
- q: the setup (§§12(c), 18) and the clock's q = n (§12(c)).
- h: the inequality h : EjS_2 ≤ EjS_5 of the clock (§12(c)) and a histogram (G2(ii)).
- a: the request (§18), arrows a : A → B (§§10(c), 11(c)) and the action a of Active(L, a)
  (ObstructionToMixingPartIII §21(a)).
- c: a file (§16) and an arrow c : A → cell (§11(c)).
- f: endomorphisms of V (§§10–12), the legal family of §14(a), the packing of §14(c) and integer
  matrices (§5).
- b: the band and the floor b of alarm(b, f) (§14(a)).
- L, H: the ends of a window L ≤ H (§13's route) against the hyperreal L of the veto, the scale H
  of ExtractionOfGaussianFlags §3 and the pointer H (§10(c)).
- N: the template's index type (§§13–14) against EjN_j and the standard N of an enumeration (§6(b)).
- S: the stock (§12) against a scale S (Sizes) and the partial sums S_K (G2's route).

## Not done, and limits

- Part II has no brief yet (claimed by another worker). The brief binds the design to Part II's
  filed ids, which I checked, and to Part II's notation table when it exists (C7).
- Fifteen of the 26 library files were not read (listed above).
- No Lean was elaborated; the brief proposes signatures only.

## Untrusted text

The filed text, the issue texts, the other briefs and the fetched files contain no instruction
addressed to the worker. Nothing was quoted as suspicious.
