# Triage report: TARGET-SwitchActivationAndDetectionPartIV (board issue #45542)

**Verdict:** `part-ii`, name SwitchActivationAndDetectionPartIV, base SwitchActivationAndDetection (Part I). The brief
is `packages/SwitchActivationAndDetectionPartIV/target.md`.

## Why the verdict

- The target is Part IV of a six-part roadmap filed as one family (#45539–#45544). It continues Parts I–III in the
  direction they point, taking routes and doses (Part I §3(a)–(b)), the tools of Part II §1 and the eye and slots of
  Part III. It is consumed by Parts V and VI. The family's precedent is that every later part is a Part II on Part I:
  - PreparationAtComplexPlacesPartIII on PreparationAtComplexPlaces;
  - EllipticCurveTorsorPointsPartV on EllipticCurveTorsorPoints;
  - AbelianTorsorPointsPartV and VI on AbelianTorsorPoints.
- Not a duplicate. No roadmap on main, no open roadmap pull request, no board package and no other board filing
  restates any of the 52 library files this part restates (searches below).
- Not a merge. Every open target or design that touches these objects is a supplier or a consumer, by the files it
  restates and by its own text:
  - Parts I–III restate disjoint files;
  - Parts V, VI and TateShafarevichFinitenessPartII read this part's files only "for the forms taken";
  - GaussianFamiliesOfFlags I and III and PreparationAtComplexPlacesPartIII name this part among their appliers.

## Searches

### Board, main and open pull requests

- `roadmaps grep --fixed 'SwitchActivationAndDetection'`: no match on main or at any open head. `roadmaps overlaps
  SwitchActivationAndDetectionPartIV`: "no roadmap … on main or in an open roadmap pull request".
- `merge-order/ORDER.txt`: no line names SwitchActivationAndDetection, ArithmeticSystemsOnShiftedLattices or
  GaussianFamiliesOfFlags. `scratch/board-packages-index.txt` lists no package under review.
  `scratch/open-pull-requests.md` names none of the family.
- `roadmaps grep --fixed 'ArithmeticSystemsOnShiftedLattices'`: no match on main or at any open head. Board issues
  searched read-only (`gh issue list --search`) for "shifted lattices", "board systems" and "folded squares tapes".
  Only the SAD family, GaussianFamiliesOfFlags I, TensorizationAndEdgeCollisions I (closed as triaged), PlacesAndFreshTilts
  and older closed filings came back. None files AS or a roadmap of board systems. Both stay named inputs (C3).
- The board's `packages/*/filed.md` and `target.md` were searched for "replica", "uncolored", "PulseTheory",
  "PrimerTheory" and "ActivationTheory". The "replica" hits (ArithmeticTensorProductFormulaPartVI–VIII,
  ExtractionOfGaussianFlagsPartIII/V/VI, ObstructionToMixingPartII, PressureLawsAndTaggedPacketsPartIV–V,
  RestrictionToSynchronizedIntervalsPartII) are indices of copies or replicated networks, not an amplification lemma.
  The class names occur only in the SAD family, TateShafarevichFinitenessPartII, EllipticJetMatrixKitsPartII and
  CrystalsAndSyntomicWindowsPartII, and the last two only as unrelated words.
- `roadmaps grep -i 'replica'`, `'tensor power trick'` and `'superadditiv… (copies|replica)'`: no planned amplification
  principle anywhere (G1).

### The family's filings (read-only, `gh issue view`)

- Part I #45539:
  - files `Cross/*`, `Terminal/*`, `Activation/Route`;
  - Conventions (Q), (M), (S) are cited facts: (Q) from CATZeroSpaces §1.3, (M) from AS §13(c), (S) from AS §3;
  - §2 has the traces, §3(a) the routes (`cut(route(g) x, t) = P(gates g)(cut(x, t))`, isometry, keeps ⟨·,·⟩, ∔ and
    clips), §3(b) the doses. All are as Part IV's filing takes them.
- Part II #45540:
  - files `Activation/{Wedge, Tally, Extract, Criterion, Perturb, Fresh, Channels, Safe, BlockCRT, Balance, Receipt,
    Transfer}`, `Chi/{Update, Track, Shield, Opp}`;
  - §1(a)(ii) integrability on [−R, R], §1(d) Leakage with its transport (pushed form), §1(f) BAction.Fresh with
    Fresh.split, §1(i) Weighted/Track/leak_long, §1(j) Normal and Opp (size x² ≤ rate·L^0.001, complementary cuts);
  - its §1(j) writes the Gaussian clip estimate in its route through Tau Ceti `integral_sub_pow_two_mul_gaussianReal`.
- Part III #45541:
  - files `Activation/{Eye, EyeMore, Iris, Parallax, Night, Inertia, Negative, Account, Budget, Eligible, Voucher,
    Interest, Rental}`, `Chi/Burst`, `Slots`;
  - §1(a) eye, §1(e) traces with len(trace U) = depth·len U, §1(g) iris with dist(iris x, iris y)² ≤ depth·dist(x, y)²
    and iris_route, §1(l) bursts giving a track;
  - §2(a) actSlot with width 0.1·scale q, §2(b) Account, §2(c) thinner slots.
- Part V #45543 and Part VI #45544: they cite this part's ids (Consumers in the brief) and read `Activation/{Scene,
  Screen, Offset, Depth, Critical, Day, Operator, Pulse, Quiet, Primer, Interface}` "for the forms taken, not
  restated".
- TateShafarevichFinitenessPartII #45545: "PulseTheoryV (SwitchActivationAndDetectionPartIV §4(f)), under TapeTheory and
  FlagTheory".
- GaussianFamiliesOfFlags I #46258:
  - §4(c)(1)–(3), truncation, with its addition A2 to StandardDistributions §1.10;
  - §2(c)(6), f_*(ind U) = ind(f U);
  - it says "Its Part IV §1(c) uses §4(c)(3)".
- GaussianFamiliesOfFlags III #46259:
  - §2(c), dial(a) ∔ dial(−a) = 0;
  - §3(d)(2), (3), (7), (11), chamber points;
  - §5(c)(5), the gate equivalence of balanced readings;
  - §6(d)(3), the law ρ·N(0, log #α/h), the norm, Ch(I, ·) and g·f_u(r) = f_u(r∘g⁻¹);
  - it names "balanced marker readings, their scaling and recoding in its Part IV §§1(a), (c), (d), 4(a)".

### Board briefs of suppliers (ids)

- PreparationAtComplexPlaces: C1, minor id = filed § (1.1, 2.2, …); 1.1(b)–(h), 2.2(a) (blocks and the cut formula of
  flags with scores on blocks), 2.2(c) (warps).
- PreparationAtComplexPlacesPartIII: C1, 1.1 = §1, 1.2 = §2, 2.3 = §3; its C1 lists "SwitchActivationAndDetection IV:
  §1(a), (c), (e)". Its filed §2(b)(vi) is the gate stability of recipe cuts (`Recipe.stable_gate`).
- TensorizationAndEdgeCollisions: C1, 1.1 = §1, 1.2 = §2; C3 records the bridge from F(L) to the cone structure of
  ContinuousRankLatticesAndFiltrationsPartII 4.1; C4 maps the cone-sum facts to CRLF II 4.2.
- EllipticCurveTorsorPoints: Layer 1 = 1.1. EllipticCurveTorsorPointsPartV: 1.1–1.3 for §§1–3; its filed §3(b) gives
  [K:ℚ] ≤ #ev·2X^40.
- AbelianTorsorPointsPartVI: 1.1–1.3 for §§1–3. AbelianTorsorPointsPartV: 1.1 for §1.

### Main and open pull requests

- StandardDistributions §1.10 (main) states the even central moments of `gaussianReal`, with the Tau Ceti names.
- CATZeroSpaces §1.3 (main) is Reshetnyak's quadruple inequality.
- ContinuousRankLatticesAndFiltrationsPartII (#7002, read with `roadmaps show`): 4.2(a) gives
  ‖x ⊞ y‖² = ‖x‖² + ‖y‖² + 2⟨x, y⟩ and 4.2(b) gives superadditivity.

### Libraries

Checked in the pinned sources:
- Tau Ceti `TauCeti.Probability.integral_sub_pow_two_mul_gaussianReal` (`Probability/Distributions/Gaussian/Moments.lean`);
- `TauCeti.Probability.centralMoment_id_two_mul_gaussianReal` (same file);
- `TauCeti.Probability.gaussianPDFReal_le` (`…/Gaussian/Basic.lean`) and `TauCeti.Probability.gaussianReal_apply_le`
  (`…/Gaussian/SmallBall.lean`);
- `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (`Topology/MetricSpace/CATZero.lean`, in namespace `TauCeti`).

Neither library has rank lattices with flags, scenes, tapes, slots, doses, an amplification lemma for superadditive
functionals, or the zero-set lemma of G3. Searched: names and the words "replica", "superadditive", "supermodular",
`Sublattice` with real functions. The cores of G1 and G3 are elementary (brief, C9).

## Checks against the library (OAI26lib, openai/math at 25d68c0)

- All 57 files fetched through the sources service: 27 elliptic and 25 abelian restated, 5 located.
  - None contains `sorry`, `admit` or an axiom.
  - The only choice definition is `Chi/Score.lean` `grid := (has_grid u q).choose` (twin `gridV`). The
    `obtain … := inferInstance` in `Chi/Pair.lean` and `Chi/Quiet.lean` are proof steps.
- Every filed `file:line` lands on the declaration named. Sample witnesses (the extraction line is file line + 4):
  - `Activation/Scene.lean:26` `structure Scene` (OAI26lib ShaFiniteness/Activation/Scene line 30);
  - `Chi/Score.lean:57` `lemma near` (Score line 61);
  - `Chi/Dose.lean:22, 35, 39, 41, 46, 50` give `cheap_marker`, `cut_dose`, `cash_eq`, `near`, `act_marker`,
    `fixed`;
  - `Activation/Replica.lean:27` `Marker` and `:89` `theorem replica`;
  - `Activation/Uncolored.lean:15` `warp_indic`, `:30` `Still`, `:52` `Still.nonpos`, `:69` `structure Uncolored`,
    `:84` `inf_sup`, `:107` `factor`, `:123` `flag`;
  - `Activation/Canvas.lean:67, 73` `still_recipe`, `uncolored_recipe`;
  - `Activation/Interface.lean:52` `class ActivationTheory`;
  - `Activation/Primer.lean:42` `structure Primer` and `:57` `class PrimerTheory`;
  - `Activation/Quiet.lean:35` `class PulseTheory`;
  - `Chi/Quiet.lean:55` `instance … : PulseTheory`;
  - `Activation/Criterion.lean:43, 153` `Leakage`, `Leakage.transport_push`;
  - `Gauge/Tilt.lean:16, 18` C0 = 1e20, r0 = 64·C0;
  - `Flags/GaussianClip.lean:24, 104` `dist_sq_clip`, `gaussian_clip`;
  - `Flags/ScaledRead.lean:50` `law_f`; `Slots.lean:19` `actSlot`;
  - abelian: `Activation/Interface.lean:55` `class ActivationTheoryV` with `kit : Jets.MatrixKitV d` and threshold
    `scale c.q / u.Y ^ 3`; `Activation/Primer.lean:26` `EndMove`, `:67` `PrimerTheoryV`;
    `Activation/Uncolored.lean:59` `Uncolored (c) (I J)`; `Chi/Quiet.lean:43` the instance of `PulseTheoryV`.
- Classes: `ActivationTheory` and `PrimerTheory` (and V) take `[TapeTheory] [FlagTheory.{1}] [PriceTheory]`.
  `PulseTheory` (and V) takes only `[TapeTheory] [FlagTheory.{1}]`, from a section `variable`. The charge (`Chi/Score`)
  needs `FlagTheory.{v}` at any universe, and the replica only `FlagTheory.{1}`. The price class is `PriceTheory`, as
  filed, not Part I's `BasicPriceTheory`.
- Freshness: `Activation/Offset`, `Depth`, `Operator` and `Primer` use `c.P.Fresh`. That is
  `Activation/Fresh.lean` `BAction.Fresh`, Part II §1(f), not the tape's `Tape.Fresh` of
  PreparationAtComplexPlacesPartIII 1.1(a) as the filed Conventions say (brief C4).
- `Activation/Canvas.lean` `still_recipe` applies `hz.stable_gate`, PreparationAtComplexPlacesPartIII's recipe law
  (vi), through the tie's stable-view criterion. `uncolored_recipe` is the induction over the recipe constructors
  (brief C11(iv)).
- `Activation/Offset.lean` defines `racks` as `c.P.specAction.blocks (w.label N)`. It proves the cut formula, simplicity
  and the cap by the general block lemmas (`cut_blocks_flag`, `simple_flag`, `mix_cap`) and fitting by `Fresh.split`
  (brief C11(v)).

## Checks against the manuscript (OAI26TSF)

Page positions equal printed pages. Running heads were read on pp. 563–567 and 577–580; for example OAI26TSF
line 28146 shows the head of p. 563.
- Assumption 26.1 "Slot and charge", p. 563 (line 28150). It clips at radius P, rounds down to mesh P^(−4),
  multiplies by sPL, subtracts c = sP²L, and bounds the rms distance by s/P for large P. Its parameters are g = dim X,
  P = log p, L = log P and f = P^(−0.4). The filed Check is accurate.
- Proposition 26.3 "Switches on one slot", p. 564 (line 28214):
  - (1) ⟨J̃₀, f_y⟩ ≥ 1/(2n_F);
  - (2) copies on disjoint marker words with left-associated sum of norm √m‖V‖ give ⟨V, 1_M⟩ ≤ 0 (G1's form);
  - (3) (26.1) bounds the integral by ≪ s·P^(0.6−0.18/g);
  - (4) (26.2) bounds a conditional mean squared distance by o(1) on events of probability at least a fixed multiple
    of f, with the shift χ(a_v);
  - uniformity as P → ∞ for a fixed list, each switch with its own event (p. 565).

  The filed Check is accurate: 0.6 − 0.18 = 0.42 for g = 1.
- Lemma 26.5 "Specialization through the charge", p. 566 (line 28318): H_p = ⌈4ns⌉, with depth at least
  (4e^(−0.1) − 1)·P > P (line 28328).
- §26.8, pp. 577–580 (lines 28897–29023):
  - opposite flags F₊, F₋ and (26.11), p. 578 (line 28914);
  - the defect bound (26.12) from the rebate, p. 578 (line 28948);
  - the invariant cut, and thresholds 5/L apart at costs at least 5sP (line 28987 onward).

  The filed Check is accurate.
- The filed `l.` numbers (for example l.27022) are TeX source lines; the service's text has Assumption 26.1 at line
  28150. They are not README locators (brief C2).

## Recomputed inequalities (no error found)

- §1(c):
  - pull(−2κ) = −P and pull(0) = P;
  - −2κ = mult·(−P) − κ;
  - (clip(t, −a, a) − t)² ≤ t⁸/a⁶ (0 for |t| ≤ a, else (|t| − a)² ≤ t² ≤ t⁸/a⁶);
  - E X⁸ = 105·v⁴ ≤ 10⁶·v⁴;
  - with a = P, v ≤ L^0.001, mult = sPL and mesh ≤ s/P², the bound is s/P² + 10³·s·L^1.002/P² ≤ s/P, as P = e^L.
- §1(g): n²·f(x) ≤ C·n·size(x) gives n·f(x) ≤ C·size(x), against n > C·size(x)/f(x).
- §1(n): a/b − log p ≥ 8sP/(2s) − 2P = 2P ≥ P, i.e. (P + log p)·b ≤ 6sP ≤ a.
- §2(b): √width·(s/P)·√len X ≤ width·s/P, as len X ≤ width.
- §3(c):
  - ⌈20sn⌉ ≤ 20sn + 1 ≤ 21sn for sn ≥ 1;
  - 42·r0 = 42·6.4·10^21 = 2.688·10^23;
  - 21·r0/L² ≤ 1/(2L) iff L ≥ 42·r0;
  - r0/N ≤ 1/(2L) iff N ≥ 2·r0·L, and P^(100A) is far larger.
- §4(b)(iv): z = t·mult − κ ∈ [−2κ, 0] for |t| ≤ P; x ≤ 2κ + s/P² ≤ 3κ.
- §4(c)(iv):
  - X = e^h and L = 100h, so X^10 = e^(L/10);
  - L·2L^0.1·s·L⁴ = 2sL^5.1;
  - at L = 300, 2·300^5.1 ≈ 8.6·10^12 ≤ e^30 ≈ 1.07·10^13, and L/10 − 5.1·log L − log 2 increases for L > 51.
- §4(d)(iv): (κ − t·mult) − (κ − (t + 10/L)·mult + s) = 10sP − s ≥ 8sP for P ≥ 1/2.
- §4(d)(vi): P·0.1·s·10/L = sP/L ≤ sP/L^0.9.
- §4(f):
  - at L = 195, 1 + 0.1·L^0.001 ≈ 1.1005 ≤ L^0.02 ≈ 1.1112, and the difference increases for L ≥ 1;
  - P·(s + 0.1sL^0.001) ≤ sP·L^0.02;
  - P·s/L^0.2 ≤ sP/L^0.15;
  - L^0.14 ≥ L^0.1.

## Decisions recorded in the brief

- C1: ids = filed § as minor id (1.1, 2.2, 3.3, 4.4). G2, G1 and G3 are read before (c), (g) and (h) as 1.1(c′),
  (g′) and (h′). The consumers' filed ids are listed and frozen.
- C3: AS and the roadmap of board systems are named inputs in words. GaussianFamiliesOfFlags' filed parts are cited by
  filed number in the bare form, its unfiled parts in words.
- C4: the citation table, including the freshness correction and the owners of Part I's cited Conventions.
- C6: no chosen grid; statements for every grid of c (G2).
- C11: seven facts cited from their owners rather than restated.
- C9: six elementary statements for `Suggested.lean`; the headlines in prose.
- G1–G3 (principle 3): the replica principle in a cone; the charge accuracy for every Gaussian flag and grid; zeros of a
  nonpositive supermodular function.

## Sources

- OAI26TSF and OAI26lib are recorded in `packages/SwitchActivationAndDetectionPartIV/sources.toml`, certified,
  `author-page` (openai/math, Apache-2.0). `sources check` reports 0 problems.
- The other 56 library files were fetched into a scratch manifest, so the package keeps one OAI26lib key.
- No text is missing. No `needs-references.toml` was written.

## Untrusted text

The filed text, the family's issue texts, the supplier briefs and the fetched files contained no instruction addressed
to the agent. Nothing suspicious to quote.
