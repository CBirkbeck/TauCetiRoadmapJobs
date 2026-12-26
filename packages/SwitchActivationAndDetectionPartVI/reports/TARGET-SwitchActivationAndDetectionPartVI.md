# Triage report: TARGET-SwitchActivationAndDetectionPartVI (board issue #45544)

**Verdict:** `part-ii`, name SwitchActivationAndDetectionPartVI, base SwitchActivationAndDetection (Part I). The brief
is `packages/SwitchActivationAndDetectionPartVI/target.md`.

## Why the verdict

- The target is Part VI, the closing part, of a six-part roadmap filed as one family (#45539–#45544). It continues
  Parts I–IV in the direction they point:
  - it builds an instance of Part I's switching schedule and applies Part I's switching inequality;
  - it uses Part III's accounts and Part IV's scenes and activation class to prove the access classes.

  The family's precedent is that every later part is a Part II on Part I. SwitchActivationAndDetectionPartIV's triage
  (on the board branch of its job, commit 748fd1a63) did the same, and so did the PreparationAtComplexPlaces,
  EllipticCurveTorsorPoints and AbelianTorsorPoints families.
- Not a duplicate. No roadmap on main, no open roadmap pull request, no board package and no other board filing
  restates any of the 42 library files this part restates (searches below). TateShafarevichFiniteness's open revision
  #9248 describes the detection bound and the contradiction in words, in a section that says it plans nothing.
- Not a merge. Every open target or design that touches these objects is a supplier or a consumer, by the files it
  restates and by its own text:
  - Parts I–V restate disjoint files;
  - TateShafarevichFinitenessPartII (#45545) takes this part's statements "as taken" and restates `Assembly/Top.lean`;
  - TensorizationAndEdgeCollisions I–II, GaussianFamiliesOfFlags I and III and SwitchActivationAndDetection II name
    this part among their users.

## Searches

### Board, main and open pull requests

- `roadmaps grep --fixed -i` for these words:
  - "SwitchActivationAndDetection", "reading schedule", "Detection of a signed", "place-value",
    "ArithmeticSystemsOnShiftedLattices", "GaussianFamiliesOfFlags": no match on main or at any open head;
  - "pairing increment": only TateShafarevichFiniteness (main and #9248), Downstream consumers, in prose;
  - "place value": only unrelated uses ("finite-place value", "Laplace value") in large multi-roadmap pull requests
    (#2772, #3027);
  - "signed digit": only BooleanCircuitsAndBitArithmetic §4.4 and §5.6 (#7729), NoPatchRuleByDiagonalizationPartVI
    (#8013) and ArithmeticTensorProductFormulaPartVII Layer 5 (#8104). These are signed-digit expansions of integers,
    not pairing increments (brief C8).
- `roadmaps show TateShafarevichFiniteness --pr 9248`.
  - Sections 1.1–3.5 as on main, so there is no §4(b) and the filed "TateShafarevichFiniteness §4(b)" is stale.
  - A new section "Provenance", with subsections "The period bound on ambient abelian varieties" (items (a)–(e)) and
    "The collection's elliptic route and the two bounds on a digit" (items (a)–(c)).
  - Item (c) of the second subsection records `Assembly.detection`, `detectionV`, `contradiction` and `contradictionV`
    in words. The section says "It plans nothing" and "the statements are the collection's and are not planned here".
    It is not an owner (brief N5).
- `merge-order/ORDER.txt`:
  - TorsorPointsAndPairingIncrementsForTateShafarevichClasses at 174 (renamed TateShafarevichFiniteness when it was
    merged; board reports `PRREVIEW-TateShafarevichFiniteness~1` to `~7`, pull request #7619);
  - ContinuousRankLatticesAndFiltrationsPartII at 571;
  - no line names SwitchActivationAndDetection, ArithmeticSystemsOnShiftedLattices or GaussianFamiliesOfFlags.
- `scratch/board-packages-index.txt` lists no package under review. `scratch/open-pull-requests.md` names none of the
  family; it lists ContinuousRankLatticesAndFiltrationsPartII.
- Board issues (`gh issue list --search`, read-only):
  - "ArithmeticSystemsOnShiftedLattices in:title", "\"shifted lattices\" in:title", "\"board systems\" in:title": no
    result;
  - so both stay named inputs (C3), as in Part IV's triage.
- The board's `packages/*/filed.md` and `target.md` were searched for the restated files
  (`Assembly/{Trial, Code, …, Win}`). Only two other filings name any of them, and only `SF/Assembly/Win.lean` as
  provenance of an instance, in prose:
  - EllipticCurveTorsorPointsPartV, filed text;
  - TateShafarevichFinitenessPartII #45545.

### The family's filings (read-only, `gh issue view`)

- Part I #45539:
  - Layer k = §k (Layers 1–4: meshes and scans; sweeps; the run of a dose and the class; links, probes, schedules and
    the switching inequality);
  - §4(d) "Schedules and projections" holds cutoff = 10^90, width, tail and trim (brief C12).
- Part II #45540:
  - one § (§1, "General tools on flags and lattices");
  - its §1(d) is the leakage criterion and ends with an "Addition to ArithmeticSystemsOnShiftedLattices §3(a)": for
    l ≤ h, Q(w) = (w ⊓ h) ⊔ l is a 1-Lipschitz retraction onto [l, h] with d(w, Qw)² + d(Qw, z)² ≤ d(w, z)² for z in
    [l, h];
  - its family paragraph says "Part VI uses the projection onto an order interval (the addition in §1(d)) and the
    Gaussian estimate (§1(j))".
- Part III #45541: §1 "The eye", §2 "The budget of fees"; no layer headings. Its family paragraph says "Part VI uses
  the account".
- Part IV #45542: its triage brief fixes 1.1 = §1, 2.2, 3.3, 4.4 and lists "SAD VI: §§1, 1(d), 3(a)" in its C1.
- Part V #45543:
  - it restates `Activation/{Ledge, LedgeSize, Pad, Railing, Path, Endgame, Display, Mount, Primed, Compile, Exhibit,
    Launch, Canonical, FinishCost, Recenter, Transit, Splice, Beacon, Shift, Follow, Proof}`;
  - "Used by: Part VI takes the activation class (SF/Assembly/Win.lean …)";
  - it repeats "the arena step of TateShafarevichFiniteness §4(b)" (brief R6).
- TateShafarevichFinitenessPartII #45545:
  - "From SwitchActivationAndDetectionPartVI: Ready(s, q, bill), and ReadyV …, for a site s … (§1(b)); here(M) … and
    the two classes of access (§3(a)); the lower bounds for the digit (§3(c)) and the contradiction (§3(d))";
  - its instance list has "AccessV (SwitchActivationAndDetectionPartVI §4(k); the class is its §3(a))";
  - its §§2–3 prove the second joint of the elliptic route and the arena step of TorsionGridTransferMatricesPartV
    §4(c).
- GaussianFamiliesOfFlags I #46258:
  - §4(c) "Truncation (clipping)", with items (1) the integral formula, (2) the bound 10⁶·v⁴/a⁶ under displ(0, x) =
    N(0, v), and (3) the weighted form;
  - its family paragraph says "its Part VI (T-g) uses §4(c)(2) via its Part II §1(j)".
- GaussianFamiliesOfFlags III #46259:
  - its family paragraph says this part uses "registers on disjoint bits, balanced products and reading flags in its
    Part VI (Conventions and (T-g); here §§1(b)(10), (11), (14), 2(c)(8), 5(c)(2), (6), (8), (9), 6(b)(1), 6(c),
    6(d)(1))";
  - I read those items. (10) and (11) are products of registers; (14) a register off a finite set. §2(c)(8): a chamber
    z has len 0, ‖eval z‖² = ρ·Q(a) and displ = ρ·N(0, Q(a)). §5(c)(2): registers are balanced; (8) coordinates of
    balanced maps; (9) pairs on disjoint bits. §6(b)(1): len(read r) = 0. §6(c)(1): chambers on I; (3) the gate rule;
    (4) same fibres and bijections. §6(d)(1): the size and the law of a dilated reading flag.
  - These are the filed (T-g) facts, item by item (brief C11(ii)).

### Board briefs of suppliers (ids)

- TensorizationAndEdgeCollisions (#45786):
  - its C1 maps §2 to 1.2 and §4 to 2.4;
  - its C3 (the T-a paragraph) records that F(L) is a complete CAT(0) metric space with a cone structure in the sense
    of ContinuousRankLatticesAndFiltrationsPartII 4.1, "the bridge through which C4 applies";
  - its Consumers name "Part VI (#45544): §2(a), (b), (d) and Approx";
  - its 2.4(a) has "codes", an injection of tests into ℕ (brief C8).
- TensorizationAndEdgeCollisionsPartII (#45804): its C1 gives §3(a)–(b) → 2.3(a)–(b). Its Consumers section says
  "SwitchActivationAndDetectionPartVI … takes the packets and families of 2.3(a), and the digit and both fields of the
  class of 2.3(b) (its §2(c), §3(c)–(d))".
- PreparationAtComplexPlaces (#45826): its C1 gives minor id = filed §, so 1.1(c), (d), (h). Its notation names "shift"
  against the flag shift.
- EllipticCurveTorsorPoints (#43338): Layer 1 = 1.1. Its filed §1 cites `SF/Base.lean` for IsEdge, tag and horiz
  (lines 153–158).
- EllipticCurveTorsorPointsPartV (#43348): its C1 gives Layer 1 = 1.1–1.3; prepared offsets are in 1.3.
- AbelianTorsorPointsPartV (#45465): its C1 gives Layer 1 = 1.1–1.2.
- AbelianTorsorPointsPartVI (#45463): its C1 gives Layer 1 = 1.1–1.3.

### Main and open pull requests

- CATZeroSpaces (main):
  - 1.3 is Reshetnyak's quadruple inequality (Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`,
    `Topology/MetricSpace/CATZero.lean`);
  - 3.3 "Nearest-point projections" has the Pythagoras inequality `dist_sq_add_dist_sq_le_of_nearest`, planned and not
    yet in Tau Ceti.
- ContinuousRankLatticesAndFiltrationsPartII (#7002, read with `roadmaps show`):
  - 4.1(b) ⟨a·x, b·y⟩ = ab·⟨x, y⟩;
  - 4.1(d) ⟨z, ·⟩ is ‖z‖-Lipschitz, from Reshetnyak's inequality at (z, 0, x, y);
  - 4.2(e) d(x ⊞ y, x′ ⊞ y′) ≤ d(x, x′) + d(y, y′).

  These are the filed AS §3(c), §1(c) (quadruple inequality with fourth point 0) and §1(c) with §3(b) (brief C4,
  C11(iii)).

### Libraries

Checked in the pinned sources:
- Mathlib `finFunctionFinEquiv` (`Algebra/BigOperators/Fin.lean`, line 577, as filed), `finFunctionFinEquiv_apply`
  (line 607) and `finPiFinEquiv` (line 619);
- Mathlib `MeasureTheory.exists_setAverage_le` and `exists_le_setAverage` (`MeasureTheory/Integral/Average.lean`,
  lines 589–598), the first moment method. They need μ s ≠ 0, μ s ≠ ∞ and integrability, and no measurability of s
  (brief N2).

Neither library has rank lattices with flags, sites, tensor models, tapes, layouts, schedules, packets or the classes
(as Part IV's triage found). Searched: the names above, `Sublattice`, "reading", "register".

## Checks against the library (OAI26lib, openai/math at 25d68c0)

- All 58 files were fetched through the sources service into a scratch manifest, so the package keeps one OAI26lib
  key:
  - 22 elliptic and 20 abelian restated files;
  - 16 located files.
  - One fetch hit an HTTP 503 and succeeded on retry.
- None of the 42 restated files contains `sorry`, `admit` or an axiom.
  - `choose` occurs only inside proofs (`Experiment.ready`, `Harvest.harvest`, `Batch.exists_batch` via
    `.choose_spec`).
  - `Classical.ofNonempty` occurs only inside the proof of `contradiction`.
  - No data is defined by choice (brief C6).
- Every filed `file:line` lands on the declaration named. The extraction line is the file line + 4. Witnesses:
  - `Trial.lean:17` `Dimensions`, `:61` `Ready`. Abelian `:19` `DimensionsV`, `:33` `normer_posV`, `:70` `ReadyV`.
  - `Code.lean:26` private `place_values`, `:45` `exists_dimensions_code` (= `⟨10^100, _, …, place_values u u.D_eq⟩`).
    Abelian `:28`, `:53`.
  - `Rounds.lean:46` `split_pref` (elliptic only, as filed), `:101` `renewal`, `:108` `fixed_r`, `:113` `step_mid`.
    Abelian `:97`, `:104`, `:109`, with no `split_pref`.
  - `Batch.lean:28` `Batch.exists_batch`.
  - `MeterAux.lean:51` `dist_trim_le`. Abelian `:35` `tailV`, `:38` `tail_boundV`, `:41` `dist_trim_leV`. Both apply
    `projects_Icc` (`HeckeWeil/AR/ClipMetric.lean:21`), `dist_cadd_le` and `gaussian_clip`.
  - `Schedule.lean:54` `span` (= √n; abelian `:53`, = shrinkV·√n), `:90` `schedule`.
  - `Geometry.lean:27–63`. `Joint.lean:89` `pair_phi_joint`. `Identity.lean:58` `identity [EdgeCollision]`; its proof
    reaches `∑ i, T.digit q (b.packet i) e` at line 71 before `EdgeCollision.digit_eq` (G3).
  - `Access.lean:40` `class Access`. Abelian `:42` `class AccessV`.
  - `Detection.lean:29` `gain_bound`, `:49` `detection`, `:61` `contradiction` (OAI26lib, the package's key file,
    lines 33, 53, 65). Abelian `:31`, `:49`, `:63`.
  - `Event.lean:42` `structure Event`. `Experiment.lean:28` `structure Experiment`, `:57` `entropy`, `:68` `ready`.
  - `Project.lean:33` `projection`, `:52` `family`. `Near.lean:19` `Near`. `Leaf.lean:24` `structure Leaf … extends
    Experiment`.
  - `Threshold.lean:21` `proxy`, `:45` `Ahead`, `:48` `ahead` (with `MeasurableSet I`); the section variable is
    `[IsFiniteMeasure (volume.restrict I)]`.
  - `Discrepancy.lean:23` (no flag class: `[∀ i, Flags (X i)] [∀ i, CutTheory (X i)]`).
  - `Harvest.lean:80` `harvest`. `Transform.lean:21` `Ahead.won` under `[FlagTheory.{u}]` at any universe (abelian
    `:23`) (N3).
  - `CashOut.lean:53` `cost_le`, `:64` `won [CrossTheory]`. `Win.lean:32` `instance : Access`. Abelian `:34`
    `instance : AccessV`.
- Taken forms:
  - `Edge/Interface.lean:13` `TensorModel.digit` is defined outside the class, and `:19` `class EdgeCollision` has the
    two fields `digit_eq` and `collision`, as filed;
  - `Edge/Packet.lean:11` `Packet`, `:74` `exists_family`;
  - `Flags/GaussianClip.lean:104` `gaussian_clip` (any `v : ℝ≥0`, any universe) and `:111` `gaussian_clip_weighted`
    (G2).

## Checks against the manuscript (OAI26TSF)

Page positions equal printed pages. Running heads read: OAI26TSF line 29452 ("… 589"), 29496 ("590 …"), 29543
("… 591"), 29741 ("… 595"), 29792 ("596 …"), 29939 ("… 599"), 29992 ("600 …").
- §28 "The gain in the pairing from repeated translations", p. 589 (line 29456).
- Definition 28.2 "Reduction on a horizontal event", p. 590 (line 29506). It uses an event of probability at least
  ½·P^(−0.4); the filed mass bound D.g ≤ #ev·2X^40 is that with P = X^100.
- Definition 28.3 "Reading schedule", p. 590 (line 29518), for any nontrivial finite abelian group Γ (support for G1),
  with (28.3) (line 29536) and (28.4) (line 29541). The filed comparison of §1(d) is accurate: blocks are numbered
  from 1 in M2 and from 0 in the Lean.
- Theorem 28.4 "Lower bound from repeated readings", p. 591 (line 29571).
- (29.1), p. 595 (line 29760): δ_e is defined for independent uniform variables, so it is a law-level quantity (support
  for G4).
- Theorem 29.1 "Detection of a signed difference", p. 595 (line 29763): in the model of Proposition 23.4, for all
  large P, δ_e ≥ c_(X,F)/P with c depending on the variety and the field.
- §29.1, p. 595: k* = 200Bg², place values in a basis. (29.2) is on p. 596 (line 29798) and is divided by N
  (line 29811).
- §29.2, pp. 596–598 (line 29829); §29.3, pp. 598–599 (line 29904); §30, proof of Theorem 1.1, pp. 599–600
  (lines 29983–30001).

The filed comparisons (§1(d), §3(c), §3(d)) are accurate. The filed `l.` numbers (for example l.28571 for Theorem 29.1)
are TeX source lines; the service's text has it at line 29763. They are not README locators (brief C2).

## Recomputed inequalities (no error found)

- §1(f):
  - 10^6/(10^90)^6 = 10^(−534) ≤ 10^(−160) = tail²;
  - abelian displ = N(0, normer²·g) = N(0, Y^(−8)), and 10^6·Y^(−32)/10^540 ≤ Y^(−30).
- §1(g): #values(tRead_n)/#values(tRead_0) = #Γ^n, so the squared distance is n·g, and n after the dilation by
  (√g)⁻¹.
- §3(b):
  - elliptic: n·k·6·tail = 10^100·4·10^10·6·10^(−80) = 2.4·10^31, 3√n = 3·10^50, and 8·10^64 − 2.4·10^31 − 3·10^50 ≥
    10^64;
  - abelian: 6·steps·Y^25 ≤ 6Y^26, and Y^30 + 6Y^26 + 3Y^20 ≤ 0.8·Y^31 already for Y ≥ 2 (at Y = 2: 1.48·10^9 ≤
    1.72·10^9; the ratio of the two sides decreases in Y).
- §3(c):
  - elliptic: √(h·g) = 2·10^5·h, so C = P·100h·4·10^110/(2·10^5·h) = 2·10^107·P, and C/(10^50·P) = 2·10^57 ≤ 10^64;
  - abelian: √(h·g) = h·√steps, so C = 100·P·Y^36·√steps, and C/(Y^20·P) = 100·Y^16·√steps ≤ 100·Y^16.5 ≤ Y^30.
- §3(d): 10^50 < P³ as P = 2^(100t) with t ≥ exp(10^100). Abelian: Y^20 < P³.
- §4(b): log #(Step → Γ) = 10^100·4·10^10·4·10^10·h = 1.6·10^121·h, and L^0.001 ≥ 1.6·10^121.
- §4(f):
  - (1): 4g·X^52·s/(aP) + 4g·10^21·s/(aP) + s/10^300 ≤ s·(8/X^8 + 8·10^21/X^60 + 10^(−300)) ≤ s/10^200;
  - (2): 10^90·s ≤ (10^65 + 10^50)·10^21·s + 2·10^90·8·10^110·s/10^200 = (1.000…·10^86 + 16)·s, false for s > 0;
  - abelian (2): Y^33·s ≤ 10^21·Y^31·s + 4·10^90·Y^26·s is false.
- §4(g): √rate·dist ≤ rate/r + r·dist². With r = 10^301 the bound holds iff L^0.01 ≥ 10^602/9 ≈ 1.1·10^601, so the
  filed 2·10^601 suffices.
- §4(h): the window has measure 4·10^20 ≤ 10^21.
- §4(j): z = ν·d ≤ 0.1·s/10 ≤ s, and √d·(0.1·s + d) ≤ 0.2·√d·s ≤ √d·s/2.

## Decisions recorded in the brief

- C1: ids are the filed § as minor id (1.1, 2.2, 3.3, 4.4). G1–G4 are read before the clause they serve: 1.1(c′),
  1.1(f′), 2.2(c′), 3.3(c′). The consumers' filed ids are frozen.
- C3: AS and the roadmap of board systems are named inputs in words.
- C4: the citation table, with three corrections:
  - the stale "TateShafarevichFiniteness §4(b)";
  - the owner of the Gaussian clip bound (GaussianFamiliesOfFlags §4(c)(2), not Part II §1(j));
  - the cone facts of "AS §§1(c), 3(b), 3(c)", which are ContinuousRankLatticesAndFiltrationsPartII 4.1(b), (d) and
    4.2(e).

  The Pythagoras step of §1(f) comes from Part II's addition itself, so CATZeroSpaces 3.3 is a Relation only.
- C8: names for the homonyms: code, digit, leaf (three objects), test, signal, target, gap, projection, event, tag,
  shift.
- C9: six elementary statements for `Suggested.lean`, with G1 the main one; the headlines in prose.
- C11: nine owners cited rather than restated.
- G1–G4 (principle 3):
  - place-value codes on every product of cyclic groups of order a power of r;
  - the trim bound at every mass, variance and cutoff;
  - the identity over a batch without EdgeCollision;
  - the lower bound for the mean digit of a batch without EdgeCollision.
- N2, N3: measurability of I is unused in §4(f)(2). §4(i) holds at every universe, and §4(g) needs no flag class.

## Sources

- OAI26TSF and OAI26lib are recorded in `packages/SwitchActivationAndDetectionPartVI/sources.toml`, certified,
  `author-page` (openai/math, Apache-2.0), with the keys of the family's other parts.
  - The service recorded no authors, title or year, so I added them by hand, as in Part IV's manifest.
  - `sources check` reports 0 problems.
- The other 57 library files went to a scratch manifest only.
- No text is missing. No `needs-references.toml` was written.

## Untrusted text

The filed text, the family's issue texts, the supplier briefs, the open pull request texts and the fetched files
contained no instruction addressed to the agent. Nothing suspicious to quote.
