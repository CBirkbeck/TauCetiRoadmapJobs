Verdict: part-ii
Name: SwitchActivationAndDetectionPartVI
Base: SwitchActivationAndDetection
Owner: none

# Switch activation and detection, Part VI: place-value codes, rounds, batches and the switching schedule, the identity for the pairing increment, readiness and the lower bound for signed digits, experiments, and the instances of the access classes

Filed as board issue #45544. It is Part VI, the closing part, of a six-part roadmap:
- Parts I, III and IV (#45539, #45541, #45542) are submitted targets; Part IV has a triage brief, on the board
  branch of its job;
- Parts II and V (#45540, #45543) are claimed targets with no brief yet.

The design reads the whole filed text in `packages/SwitchActivationAndDetectionPartVI/filed.md`. This brief records the
verdict and binds the design to the conventions C1–C12, the general statements G1–G4 and the notes N1–N5 below. The
report (`reports/TARGET-SwitchActivationAndDetectionPartVI.md`) records the searches and the checks.

The most important items:
- **Part VI of SwitchActivationAndDetection.** It continues Parts I–IV in the one direction they point:
  - it builds an instance of Part I's switching schedule from place-value codes, and applies Part I's switching
    inequality to it;
  - it uses Part IV's scenes and activation class to prove the access classes.

  No roadmap on main, no open pull request and no board package restates any of the 42 library files it restates
  (report).
- **No merge.** Every open target or design that touches these objects is a supplier or a consumer:
  - TateShafarevichFinitenessPartII (#45545) takes readiness, the access classes, the lower bound and the
    contradiction (Consumers);
  - Parts I–IV, TensorizationAndEdgeCollisions I–II, PreparationAtComplexPlaces I, EllipticCurveTorsorPoints I and V,
    AbelianTorsorPoints V–VI and GaussianFamiliesOfFlags I and III are suppliers. Each names this part only among
    its consumers, or not at all.
- **Two headlines.**
  - H1: the lower bound for the signed digit (§3(c)) and its contradiction with the edge collision (§3(d)).
  - H2: the access classes (§3(a)) and their instances (§4(k)).
- **C4 corrections.** Several filed citations are rewritten:
  - "TateShafarevichFiniteness §4(b)" (the arena step) is stale. TateShafarevichFiniteness on main has sections
    1.1–3.5 and no §4(b). The arena step is TorsionGridTransferMatricesPartV §4(c) (#45538), proved in
    TateShafarevichFinitenessPartII §§2–3 (#45545).
  - The Gaussian clip bound of (T-g) is GaussianFamiliesOfFlags §4(c)(2). It is not "Part II §1(j)", whose route
    only applies it.
  - The cone facts the filing attributes to ArithmeticSystemsOnShiftedLattices §§1(c), 3(b), 3(c) are stated in
    ContinuousRankLatticesAndFiltrationsPartII 4.1(b), 4.1(d) and 4.2(e) (open pull request #7002).
- **G1–G4 (principle 3).** Four filed statements are special cases of general ones:
  - G1: place-value codes on every product of cyclic groups of order a power of r;
  - G2: the trim bound at every mass, variance and cutoff;
  - G3: the identity as a sum over the packets of a batch, without the edge-collision class;
  - G4: the lower bound for the mean digit of a batch, without the edge-collision class.
- **R1–R3.**
  - ArithmeticSystemsOnShiftedLattices and the roadmap of board systems still exist nowhere.
  - Most other suppliers are board-only, so the section check will read them as UNRESOLVED until they are packaged.
  - The headlines are not statable at the pins. `Suggested.lean` states the elementary sections (C9).

## Scope

**Why `part-ii`.**
- The target restates one block of the collection's Lean development, the folder `Assembly`, in its elliptic and abelian
  forms. All files were read at commit 25d68c0 (report). None contains `sorry`, `admit` or an axiom, and none
  defines data by choice (C6).
  - Elliptic: `ShaFiniteness/Assembly/{Trial, Code, Rounds, Batch, MeterAux, Schedule, Geometry, Joint, Identity,
    Access, Detection, Event, Experiment, Project, Near, Leaf, Threshold, Discrepancy, Harvest, Transform, CashOut,
    Win}` (22 files).
  - Abelian twins under `ShaAV/SF/Assembly/` with the same file names, except Joint and Near (20 files). The filing
    says so: §2(b) and §4(d) are elliptic only and are used by both forms.
  - Located for the forms taken, not restated: `ShaFiniteness/{Base, Layout}`, `Terminal/{Stage, Winnable, Switch,
    Probe}`, `Tensor/Interface`, `Edge/{Interface, Packet}`, `Activation/Interface`, `Flags/GaussianClip`;
    `ShaAV/SF/{Base, Edge/Interface, Activation/Interface, Terminal/Tail}`; `HeckeWeil/AR/ClipMetric`.
- It builds on the base and its earlier parts and continues their line of supply I → II → III → IV → VI:
  - Part I: the readout (§3(e)), the reports and CrossTheory (§3(g)), links and costs (§4(a)), probes (§4(c)),
    schedules, projections and Winnable (§4(d), (g)), and the switching inequality with its tail form (§4(h));
  - Part II: the order-interval projection, the addition in its §1(d);
  - Part III: the activation slot, the target menu and accounts (§2(a)–(b));
  - Part IV: scenes with their charge and nearness (§1, §1(d)), and the activation class (§3(a)).
  - Part V has no edge to this part. This part takes ActivationTheory as a class argument (§4(k)) and never uses
    Part V's instance. The family order may still place Part V first.
- Two of the roadmap's headlines are here: the lower bound for signed digits (§3(c)–(d)), and readiness through the
  access classes with their instances (§3(a), §4(k)).
- The name is free:
  - `roadmaps grep` finds "SwitchActivationAndDetection" neither on main nor at any open head;
  - the name is absent from `merge-order/ORDER.txt`, from `scratch/open-pull-requests.md` and from
    `scratch/board-packages-index.txt` (empty today);
  - on the board only this package, Part IV's triage branch and the family's issues name it.

**No merge, not a duplicate.** I compared the target, object by object, with every open target and design on the
board, with main, with the open roadmap pull requests and with the pinned Mathlib and Tau Ceti (report, "Searches").
- *SwitchActivationAndDetection I–V* restate other files, and none of this part's files is among them:
  - Part I: `Cross/*`, `Terminal/*`, `Activation/Route`;
  - Part II: `Activation/{Wedge, …, Transfer}`, `Chi/{Update, Track, Shield, Opp}`;
  - Part III: `Activation/{Eye, …, Rental}`, `Chi/Burst`, `Slots`;
  - Part IV: `Activation/{Scene, …, Quiet}`, `Chi/{Score, …, Quiet}`;
  - Part V: `Activation/{Ledge, LedgeSize, Pad, …, FinishCost, Recenter, …, Proof}`.

  Part V names this part only as the user of the activation class.
- *TateShafarevichFinitenessPartII* (#45545) takes Ready (§1(b)), here(S) and the access classes (§3(a)), the lower
  bounds (§3(c)), the contradiction (§3(d)) and the instance AccessV (§4(k)) "as taken". It restates
  `Assembly/Top.lean`, not these files. It is a consumer.
- *TateShafarevichFiniteness* (main; open revision #9248) is the family's end goal.
  - Its "Downstream consumers" paragraph describes the manuscript's last step in prose.
  - #9248 adds a section "Provenance", whose subsection "The collection's elliptic route and the two bounds on a digit"
    records the digit, EdgeCollision, `Assembly.detection` and `Assembly.contradiction` in words.
  - That section says it "plans nothing" and that the statements "are not planned here". It is not an owner (N5).
- *TensorizationAndEdgeCollisionsPartII* (design #45804) owns packets, the digit and EdgeCollision (2.3(a)–(b)). Its
  Consumers section names this part for exactly those. It is a supplier.
- *EllipticCurveTorsorPointsPartV* (design #43348) names the instance at `SF/Assembly/Win.lean` in prose only, as one
  of the classes of `Assembly.impossible`. It has no Needs edge here.
- *Near words, other objects* (C8):
  - the codes of TensorizationAndEdgeCollisions 2.4(a), an injection of tests into ℕ;
  - the signed-digit expansions of BooleanCircuitsAndBitArithmetic §4.4 (#7729) and of
    ArithmeticTensorProductFormulaPartVII Layer 5 (#8104), digits of integers;
  - the leaves of a blend; "event" in the probabilistic sense.
- *Libraries.* Neither Mathlib nor Tau Ceti has flags of a rank lattice, sites, tensor models, tapes, layouts,
  schedules or the classes. They have what the routes apply:
  - Mathlib `finFunctionFinEquiv`, `finFunctionFinEquiv_apply` and `finPiFinEquiv` (`Algebra/BigOperators/Fin.lean`),
    the base-r digits of §1(c) and G1;
  - Mathlib `MeasureTheory.exists_setAverage_le` (`MeasureTheory/Integral/Average.lean`), the first moment method,
    for §4(f)(2) (N2).

**What this roadmap owns.** The four filed layers in the filed order, which the dependencies force:
- §2 needs the code, schedule, batch and test tuple of §1;
- §3(b)–(d) need §1 and §2;
- §4 needs the moves, test tuple and readiness of §1, the geometry of §2(a) and the class of §3(a), whose instance
  §4(k) is.

Each layer is named by its mathematics:
1. *Place-value codes, rounds, batches and the switching schedule* (§1): trial data and readiness; place-value
   codes (G1); the readings of rounds and their renewal; batches of packets on disjoint bits; the meter at signal scale
   (G2); the schedule of a code.
2. *Orthogonality and the identity for the pairing increment* (§2): invariance and orthogonality of the test tuple and
   its leaves; the joint pairing over disjoint blocks; the identity (G3).
3. *Readiness, access and the lower bound for signed digits* (§3): the access classes; the gain bound; the lower
   bound (G4); the contradiction.
4. *Events, experiments and the instances of the access classes* (§4): events and their probes; experiments and
   readiness from experiments; projections of an experiment; nearness; timed experiments and their scenes; threshold
   selection; discrepancy; harvest; from Ahead to a win; cash-out; the instances.

**Headlines** (final targets below):
- H1: the lower bound and the contradiction (§3(c)–(d)), with G4 as its general form.
- H2: the access class and its abelian form (§3(a)) with their instances (§4(k)).
- Their manuscript counterparts, as comparisons only:
  - M2 Theorem 29.1 "Detection of a signed difference" (p. 595), with (29.1)–(29.2) (pp. 595–596);
  - §§29.2–29.3 (pp. 596–599);
  - §30, the proof of Theorem 1.1 (pp. 599–600).

**Imported by name and section, never restated** (ids per C1 and C4):
- SwitchActivationAndDetection (Part I) 3.3(e), 3.3(g), 4.4(a), (c), (d), (g), (h).
- SwitchActivationAndDetectionPartII 1.1(d) (its addition: the order-interval projection).
- SwitchActivationAndDetectionPartIII §2(a)–(b).
- SwitchActivationAndDetectionPartIV 1.1, 1.1(d), 3.3(a).
- TensorizationAndEdgeCollisions 1.2(a), (b), (d); TensorizationAndEdgeCollisionsPartII 2.3(a), (b).
- PreparationAtComplexPlaces 1.1(c), (d), (h).
- EllipticCurveTorsorPoints 1.1; EllipticCurveTorsorPointsPartV 1.1, 1.2, 1.3(a)–(c).
- AbelianTorsorPointsPartV 1.1(a)–(c); AbelianTorsorPointsPartVI 1.2(b), 1.3(a)–(c).
- GaussianFamiliesOfFlags §4(c)(2), (3).
- GaussianFamiliesOfFlagsPartIII §1(b)(10), (11), (14), §2(c)(8), §5(c)(2), (8), (9), §6(b)(1), §6(c), §6(d)(1).
- ContinuousRankLatticesAndFiltrationsPartII 4.1(b), 4.1(d), 4.2(e).
- In words (C3): ArithmeticSystemsOnShiftedLattices §§3(a)–(b), 5(a)–(c), 9(b), 9(d), 11(a), 12(c)(iv); the roadmap of
  board systems.

**Not in this roadmap.**
- The classes TapeTheory, PriceTheory, CrossTheory, ActivationTheory and EdgeCollision and their instances, as filed:
  - TapeTheory and PriceTheory belong to the roadmap of board systems (C3);
  - CrossTheory is Part I 3.3(g);
  - ActivationTheory is Part IV 3.3(a), with its instance in Part V;
  - EdgeCollision is TensorizationAndEdgeCollisionsPartII 2.3(b), with its instance at 3.5 there.
- The switching inequality, schedules, projections and Winnable: Part I 4.4(d), (g), (h). This part builds one
  schedule (§1(g)) and one family of projections (§4(c)) and applies the inequality (§3(b)).
- The tensorization (the choice of a site with an approximated tensor model) and the arena step: TensorizationAndEdgeCollisions
  1.2(e) and 3.5, and TateShafarevichFinitenessPartII §§2–3. They apply §3(a), (c)–(d) and §4(k).

### Conventions (binding on the design)

- **C1. Section ids.**
  - Minor id = filed § number, as the family does: Layer 1 = 1.1 (§1), Layer 2 = 2.2 (§2), Layer 3 = 3.3 (§3),
    Layer 4 = 4.4 (§4). Clause letters (a)–(k) and numbered items stay as filed. The Conventions say once that
    "§k(x)(y)" is clause (x), item (y) of the section whose minor id is k.
  - New clauses, each read immediately before the clause it serves, whose route then cites it:
    - G1 is 1.1(c′), before (c);
    - G2 is 1.1(f′), before (f);
    - G3 is 2.2(c′), before (c);
    - G4 is 3.3(c′), before (c).
  - If a check refuses ids that are not contiguous, number 1.1, 2.1, 3.1, 4.1 and give a table. If 4.4 must be split,
    split it by clause into (a)–(d), (e)–(i) and (j)–(k). Each part keeps its letters, and the table maps every filed
    §k(x) to its place.
  - Consumers cite filed ids, and none may move. TateShafarevichFinitenessPartII cites §1(b), §3(a), §3(c), §3(d) and
    §4(k). Parts I–V name §3(a), §3(c) and §4(k) in their family paragraphs.
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page. Page positions equal printed pages: running heads were
    read on pp. 589–591 and 595–600. The pages:
    - §28 "The gain in the pairing from repeated translations" begins on p. 589;
    - Definition 28.2 "Reduction on a horizontal event", and Definition 28.3 "Reading schedule" with (28.3) and
      (28.4) (p. 590);
    - Theorem 28.4 "Lower bound from repeated readings" (p. 591), as Part I's comparison;
    - (29.1) and Theorem 29.1 "Detection of a signed difference" (p. 595); §29.1 (p. 595) with (29.2) (p. 596);
    - §29.2 "Testing both reductions at the same threshold" (pp. 596–598);
    - §29.3 "Realizing both tests on the same space of sections" (pp. 598–599);
    - §30, the proof of Theorem 1.1 (pp. 599–600).
  - The filed `l.` numbers are lines of the TeX source, never README locators.
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by line. Every filed
    `file:line` of the 42 files lands on the declaration named (report).
- **C3. Named inputs.**
  - *ArithmeticSystemsOnShiftedLattices (AS).* It is on neither main nor an open pull request, and it is neither a
    board package nor a board issue (searched, report). Write it as the filing writes it, in contract paragraphs headed
    "Taken, not restated", never on *Needs:* lines:
    - the shift law pair(shift(X, b), A) = pair(X, A) + b·len A, and anchors with cadd(a, anchor(t)) = shift(a, t)
      (§3(a));
    - the shifted Hadamard lattice of the flags (§3(a)–(b));
    - d1 and its bounds (§5(a)–(c), §11(a));
    - flags presentations and the tight shifted Hadamard cone of FlagTheory (§9(b), (d));
    - the layer formula (§12(c)(iv)).

    Prose keeps AS's filed numbering, marked "(AS's filed numbering)".
  - *The roadmap of board systems.* It exists nowhere (searched). Write it in contract paragraphs:
    - sites, models with their cheap lattice and here(S) (`Ops/Theory`);
    - weighted curves with the soundness rebate, bundles with good and neutral elements, price, trace, bar and loss
      (`Bundle`, `WC`, `Action`);
    - cabinets and the motions of gates (`FS/{BranchAPI, SendMotion}`);
    - scripts with their field, degree and weights (`Op/Script`, `FS/Branch`);
    - FinEmb and FinPlace;
    - the classes TapeTheory and PriceTheory.
  - When AS or the roadmap of board systems is filed, a revision moves its citations to *Needs:* lines (N1).
- **C4. Citations.** Filed citations are rewritten as follows.

  | Filed (this part's text) | README citation |
  | --- | --- |
  | Part I §3(e), §3(g), §4(a), (c), (d), (g), (h) | SwitchActivationAndDetection 3.3(e), 3.3(g), 4.4(a), (c), (d), (g), (h), bare form (Part I's layers are its §§1–4) |
  | Part II §1(d) ("the addition to that §3(a)") | SwitchActivationAndDetectionPartII 1.1(d), its addition to AS §3(a): the projection Q(w) = (w ⊓ h) ⊔ l onto [l, h] with d(w, Qw)² + d(Qw, z)² ≤ d(w, z)² for z in [l, h] |
  | CATZeroSpaces §3.3 (Pythagoras) in §1(f) | Not needed: the addition above states the inequality. CATZeroSpaces 3.3 (main) may be named in a Relation line |
  | "the Gaussian estimate in the route of Part II §1(j), at mass 1" | GaussianFamiliesOfFlags §4(c)(2); §4(c)(3) for G2 at mass c |
  | Part III §2(a)–(b) | SwitchActivationAndDetectionPartIII §2(a)–(b), at the ids its brief fixes (bare form) |
  | Part IV §§1, 1(d), 3(a) | SwitchActivationAndDetectionPartIV 1.1, 1.1(d), 3.3(a) (its brief's C1) |
  | TensorizationAndEdgeCollisions Part I §2(a), (b), (d) | TensorizationAndEdgeCollisions 1.2(a), (b), (d) |
  | TensorizationAndEdgeCollisions Part II §3(a)–(b) | TensorizationAndEdgeCollisionsPartII 2.3(a), (b) |
  | PreparationAtComplexPlaces Part I §1(c), (d), (h) | PreparationAtComplexPlaces 1.1(c), (d), (h) |
  | EllipticCurveTorsorPoints §1 | EllipticCurveTorsorPoints 1.1 |
  | EllipticCurveTorsorPointsPartV §§1–3, §3(b), (c) | EllipticCurveTorsorPointsPartV 1.1, 1.2, 1.3(a)–(c) |
  | AbelianTorsorPointsPartV §1(a)–(c) | AbelianTorsorPointsPartV 1.1(a)–(c) |
  | AbelianTorsorPointsPartVI §§2(b), 3(a)–(c) | AbelianTorsorPointsPartVI 1.2(b), 1.3(a)–(c) |
  | "the roadmap of flags and Gaussian families": balanced readings, registers, reading flags (Conventions, (T-g)) | GaussianFamiliesOfFlagsPartIII, by item (C11(ii)) |
  | AS §1(c) with §3(b) (dist of cone sums) | ContinuousRankLatticesAndFiltrationsPartII §4.2(e) |
  | AS §1(c), "the quadruple inequality with fourth point 0" | ContinuousRankLatticesAndFiltrationsPartII §4.1(d) (from CATZeroSpaces 1.3) |
  | AS §3(c) (pairing of a dilation) | ContinuousRankLatticesAndFiltrationsPartII §4.1(b) |
  | AS §§3(a), 5(a)–(c), 9(b), 9(d), 11(a), 12(c)(iv) | AS in words (C3) |
  | "TateShafarevichFiniteness §4(b)" (the arena step) | TorsionGridTransferMatricesPartV §4(c) and TateShafarevichFinitenessPartII §§2–3, under Downstream consumers only (C7). TateShafarevichFiniteness on main has no §4(b); the period bound it serves is its 2.1(iii)–(v) |
  | M2 `l.` lines | printed numbers and pages (C2) |
  | `file:line` locators | file and declaration name (C2) |

  - The board-only suppliers follow the board's bare form on *Needs:* lines and in Dependencies paragraphs, full name
    before each id, while they are not on main or in a content pull request. Examples:
    `SwitchActivationAndDetection 4.4; SwitchActivationAndDetectionPartIV 3.3; TensorizationAndEdgeCollisionsPartII 2.3`.
  - The design writes the ids those parts' briefs fix. If none is fixed yet, it writes the filed § as the minor id
    under the filed layer, as the family does. Parts II and III, GaussianFamiliesOfFlags and its Part III have no
    brief yet.
  - Prose keeps "§". No Conventions bullet may carry the literal "*Needs:*" marker with signed examples of board-only
    names.
  - Sign a supplier's citations as soon as it has an open content pull request. Today ContinuousRankLatticesAndFiltrationsPartII
    (#7002) has one, and CATZeroSpaces is on main.
- **C5. Elliptic and abelian forms.**
  - One statement per twin, with the abelian differences named, as filed: the abelian parameter (AbelianTorsorPointsPartV
    1.1(a)–(c)), Dimensions (n = Y^40, k = steps), target Y^31, shrink 1/Y^4, normer = shrink·(√g)⁻¹, tail_V = 1/Y^15,
    abelian packets, digit, EdgeCollisionV, ReadyV, AccessV, ActivationTheoryV.
  - Per-section differences:
    - §1(d)(1): the identity σ_j(pref_(j+1)) = (pref_j, encode) is in the elliptic file only;
    - §1(g): the span is shrink·√n ≤ √n, and the tail field goes through tail_V ≤ tail (Part I 4.4(h), tail form);
    - §2(a): the abelian file has no orthogonality statement for the test tuple alone;
    - §2(b) and §4(d) are elliptic only and used by both forms;
    - §3(a): the abelian class has no eventual clause and takes a matrix kit (PreparationAtComplexPlaces 1.1(h));
    - §4(e): the abelian signal bound is an equality;
    - §4(f): AheadV has the threshold v as a parameter and no slack s/10^50.
  - A Relation line per record names the two Lean files. The design must not merge the two forms into one statement
    with a parameter the library does not have (filed: "the Lean derives neither from the other"). G1, G2 and G4 are
    stated once for both forms because they are general statements of which each form is a case.
- **C6. Choice.** None of the 42 files defines data by choice.
  - `choose` occurs only inside proofs: `Experiment.ready`, `Harvest.harvest`, `Batch.exists_batch`.
  - `Classical.ofNonempty` occurs only inside the proof of `contradiction`.
  - The classes need no chosen witness. Codes and batches are taken as arguments, and their existence is §1(c) and
    §1(e).
- **C7. Consumers appear only under Downstream consumers.** The supplier reader takes a roadmap named in a Scope
  sentence as a supplier. So the following are named only there:
  - TateShafarevichFinitenessPartII;
  - TorsionGridTransferMatricesPartV (its §4(c));
  - TateShafarevichFiniteness, the end goal.

  The filed "Not in this part" sentence on the arena step goes there.
- **C8. One name per object.** A Notation table fixes these names against their homonyms:
  - *place-value code*, never bare "code", against the codes of TensorizationAndEdgeCollisions 2.4(a).
  - *digit*: the signed digit T.digit of TensorizationAndEdgeCollisionsPartII 2.3(b), against the base-r digits
    digits(m)(j)(i) of a marker word. Write "base-r digit" for the second.
  - *leaf*: three objects carry the name. Name each once:
    - the leaf flag s.leaf(x, q) of TensorizationAndEdgeCollisions 1.2(d);
    - the leaf of a blend;
    - §4(e)'s Leaf, an experiment with a model, a tensor model and a time. Call it a *timed experiment*.
  - *test tuple* testR, against Part IV's Test and the tests of TensorizationAndEdgeCollisions 2.4(a).
  - *signal*: the layout signal signal(s, l) of §1(a), against the scene's signal of Part IV. They differ in the
    abelian form, where the layout signal is dilated by normer.
  - *target*: the constant target = 10^65 (abelian Y^31), against the targets of switches (EllipticCurveTorsorPointsPartV
    1.3(b)) and the target menu (Part III §2(a)).
  - *gap*: §4(h)'s event gap, against Part II's gap of cuts.
  - *projection*: Part I's Projection (§4(c) here), against the order-interval projection of Part II 1.1(d) and the
    nearest-point projections of CATZeroSpaces 3.3.
  - *event*: §4(a)'s event (embeddings, gates, mass bound), against realised events of Part IV and probabilistic events.
  - *tag*: the tag reading of a packet (TensorizationAndEdgeCollisionsPartII 2.3(a)), against tags(q, e, w) of §1(a).
  - *shift*: the layout gate shift(f), against the flag shift(x, b).
  - Also new here: *trial data, readiness, round, prefix, renewal, batch, experiment, access, nearness, Ahead, proxy,
    toll, credit, harvest, cash-out*.

  `Suggested.lean` reuses no declaration name of the collection (`Dimensions`, `target`, `multiplier`, `Word`, `Tags`,
  `tags`, `offset`, `moves`, `testR`, `signal`, `Ready`, `Code`, `partialSum`, `Batch`, `Access`, `here`, `Event`,
  `Experiment`, `Leaf`, `Near`, `proxy`, `Ahead`, `gap`, `toll`, `credit`, …) and no Mathlib name.
- **C9. The acceptance test.** The headlines H1–H2 are not statable at the pins. They need:
  - flags of a rank lattice (AS, GaussianFamiliesOfFlags);
  - sites, tensor models and the digit (TensorizationAndEdgeCollisions I–II);
  - tapes, models and prices (the roadmap of board systems);
  - action data, layouts, arenas and switches (PreparationAtComplexPlaces, EllipticCurveTorsorPointsPartV).

  `Suggested.lean` states, over Mathlib only, with imports of the modules it uses, no `set_option` and no sorry'd
  data:
  - (1) G1. For r ≥ 1, a finite index type A and m : A → ℕ, the map b ↦ Σ_(a, i) b(a, i)·r^i·e_a, from the maps
    Σ_a Fin(m_a) → Fin r to ∏_a ZMod(r^(m_a)), is bijective.
  - (2) The partial sums of §1(c), for any additive commutative monoid G, τ : Fin k → G and b : Fin k → ℕ:
    - the sum of the first 0 terms is 0;
    - the sum of the first k terms is the whole sum;
    - adding the term j moves from j to j + 1.
  - (3) The renewal bijection of §1(d)(3). For an additive group G and a type P, the map ((p, b), y) ↦ ((p, y − b), y)
    on (P × G) × G is a bijection, with inverse ((p, z), y) ↦ ((p, y − z), y).
  - (4) The arithmetic of §3(b)–(d):
    - 8·10^64 − 2.4·10^31 − 3·10^50 ≥ 10^64;
    - for P > 0, 10^64·(10^50·P) ≥ 2·10^107·P;
    - for real Y ≥ 2, Y^30 + 6·Y^26 + 3·Y^20 ≤ 0.8·Y^31;
    - for P ≥ 10^17, 1/P⁴ < 1/(10^50·P).
  - (5) The core of §4(f)(2). For a measure μ on ℝ, a set I with μ I ≠ ∞ and an f integrable on I with
    0 < ∫_I f dμ, some t ∈ I has 0 < f t (from Mathlib's first moment method).
  - (6) The elementary bound of §4(j), as a statement on finite sums of reals.

  The headlines and the classes are stated in the README and in the module docstring of `Suggested.lean`, in prose
  only.
- **C10. Statuses as filed.**
  - Definitions and classes have no status. The remaining statuses:
    - T1: §1(c), §4(f), and normer > 0 in §1(a);
    - T1 given the cited facts: §1(d), (e), (f), (g), §2(a)–(c), §3(a) (the bill identity), §3(b)–(d), §4(b), (d),
      (e), (g), (h), (i), (j), (k);
    - T2: §4(a) and §4(c).
  - G1–G4 are T1 by the routes in Final targets.
  - Triage recomputed the inequalities of §§1(f), 3(b)–(d), 4(b), (f), (g), (h), (j) and found no error (report).
- **C11. No second owner.** Each of these is cited, with no clause of this part's own beyond what is stated:
  - (i) *The Gaussian clip bound* of (T-g) is GaussianFamiliesOfFlags §4(c)(2). GaussianFamiliesOfFlags' own filing
    says "its Part VI (T-g) uses §4(c)(2)". The weighted form §4(c)(3) serves G2.
  - (ii) *Balanced readings, registers and reading flags* (Conventions and (T-g)) are the items GaussianFamiliesOfFlagsPartIII
    lists for this part:
    - reading flags have length 0: §6(b)(1);
    - chambers on I: §6(c)(1);
    - the gate rule: §6(c)(3);
    - fibres and bijections: §6(c)(4);
    - the rest of the reading calculus: §6(c);
    - the size and the law: §6(d)(1);
    - chambers z: ‖eval z‖² = ρ·Q(a) and displ = ρ·N(0, Q(a)): §2(c)(8);
    - products of registers and registers off a finite set: §1(b)(10), (11), (14);
    - balanced registers, coordinates and products on disjoint bits: §5(c)(2), (8), (9).

    The design cites them item by item and restates none.
  - (iii) *Cone facts.*
    - The distance of cone sums is ContinuousRankLatticesAndFiltrationsPartII 4.2(e).
    - The pairing bound |⟨X, A⟩ − ⟨Y, A⟩| ≤ d(X, Y)·‖A‖ is its 4.1(d).
    - The pairing of a dilation is its 4.1(b).
    - They apply through the bridge recorded in TensorizationAndEdgeCollisions' brief (its C3): the flags form a CAT(0)
      metric space with a cone structure in the sense of 4.1 there, and cadd is the box sum ⊞ of 4.2. State the
      bridge once, in a contract paragraph, as Part IV's brief does.
  - (iv) *The order-interval projection* of §1(f)(ii) is Part II 1.1(d)'s addition. It gives the Pythagoras inequality
    at once, so §1(f) needs no geodesic convexity and no CATZeroSpaces 3.3.
  - (v) *Packets, the digit and EdgeCollision* are TensorizationAndEdgeCollisionsPartII 2.3(a)–(b).
  - (vi) *Tensor models, the leaf flag, Approx and the block law* are TensorizationAndEdgeCollisions 1.2(a), (b), (d).
  - (vii) *Schedules, projections, Winnable, the switching inequality and its tail form* are Part I 4.4(d), (g), (h).
  - (viii) *Scenes, their charge and nearness, and ActivationTheory* are Part IV 1.1, 1.1(d), 3.3(a).
  - (ix) *Base-r digits*: Mathlib `finFunctionFinEquiv` with `finFunctionFinEquiv_apply` (G1, and the filed route of
    §1(c)).
- **C12. Scales and constants.**
  - Cite EllipticCurveTorsorPoints 1.1 for t, r, X, P, h, L, B, D, Γ, d, W, Box and g = log #Γ, and AbelianTorsorPointsPartV
    1.1(a)–(c) for the abelian parameter, dim, Y, steps, stride and their bounds.
  - Cite Part I 4.4(d) for cutoff = 10^90, width = 2·cutoff, tail = 10^(−80) and trim, and Part III §2(a) for the
    slot and ν. Part III's conventions give C₀ = 10^20.
  - IsEdge, tag and horiz are EllipticCurveTorsorPoints 1.1 (`SF/Base.lean`); the abelian forms are
    AbelianTorsorPointsPartV 1.1.
  - Define here only Dimensions, target, multiplier, shrink, normer, tail_V, proxy, Ahead and AheadV, and the data of
    §§1, 4.
  - Side conditions closed by the collection's arithmetic tactic are not written (T2, as filed).

**Notes.**
- **N1.** Several suppliers are board-only or exist nowhere. When AS or the roadmap of board systems is filed, or a board
  supplier opens a content pull request, a revision signs its citations and moves prose to *Needs:* lines.
- **N2.** §4(f)(2) needs no measurability of I. Mathlib's `MeasureTheory.exists_setAverage_le` gives a point of I
  where an integrable function is at least its mean, given 0 < μ(I) < ∞. Here μ(I) > 0 follows from ∫_I z ≥ s/10^10 > 0.
  The design keeps the filed hypothesis in the statement, may route through the first moment method, and says in a
  remark that measurability is not used.
- **N3.** The universes:
  - §4(i) holds under the flag class at every universe (the Lean's `FlagTheory.{u}` in both Transform files);
  - §4(g) needs no flag class, only flags presentations with the cut calculus;
  - G2 holds at every universe (`gaussian_clip` is universe-polymorphic).

  State them at that generality, and the rest under FlagTheory.{1} as filed.
- **N4.** The filed "Against M2" paragraphs (§1(d), §3(c)) are accurate (report).
  - M2 Theorem 29.1 takes the model of its Proposition 23.4, all large P and a constant c_(X,F).
  - M2's (29.2) is divided by N.
  - M2 has k* = 200Bg².

  The design keeps these as comparison paragraphs in its own words.
- **N5.** TateShafarevichFiniteness's open revision (#9248) records §3(c)–(d) in its section "Provenance", which plans
  nothing. When #9248 merges, the design may name that subsection in a Relation line under Downstream consumers. No
  edge and no ownership moves.

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status (C10). The
exceptions are what C3 takes in words and what C11 cites; G1–G4 are added beside the filed statements. The filed text
states the targets; they are not repeated here. Library locators are files and declarations under
`lean/OAI/NumberTheory` at commit 25d68c0. E is `ShaFiniteness/Assembly/`, A is `ShaAV/SF/Assembly/`.

**The headlines, precisely.**
- **H1 (§3(c)–(d), the lower bound and the contradiction).** Let u be an elliptic parameter.
  - *Hypotheses.* FlagTheory.{1} and EdgeCollision. A site s over a finite set V with weights w and fee type B, a
    tensor model T of s, a bill : ℚ → (B → ℝ) → ℝ and q : V → ({0, …, d − 1} → Γ), with T.Approx(bill) and
    Ready(s, q, bill).
  - *Conclusion.* For every packet p and every e with IsEdge e, T.digit(q, p, e) ≥ 1/(10^50·P).
  - *Abelian.* Under EdgeCollisionV and with ReadyV, the abelian digit is ≥ 1/(Y^20·P).
  - *§3(d).* Under the same classes, T.Approx(bill) and Ready(s, q, bill) are incompatible (1/P⁴ < 1/(10^50·P),
    resp. 1/P⁴ < 1/(Y^20·P)).
  - Library: E `Detection.lean` (`Code.gain_bound`, `detection`, `contradiction`); A `Detection.lean`
    (`detectionV`, `contradictionV`).
- **H2 (§3(a) and §4(k), the access classes and their instances).**
  - *The class Access*, under TapeTheory, FlagTheory.{1} and PriceTheory. For every E, for all large u, every action
    datum a of (E, u) has an account ac such that, for every model S of a's script with targetMenu ≤ S.menu, if
    here(S) carries a tensor model, then Ready(here(S), q, ac.bill) for every prepared system of offsets q of a's
    arena.
  - *AccessV*: the same for every abelian u, every abelian action datum and every matrix kit of it, with ReadyV.
  - *The instances*: under TapeTheory, FlagTheory.{1}, PriceTheory, CrossTheory and ActivationTheory (resp.
    ActivationTheoryV), Access (resp. AccessV) holds.
  - Library: E `Access.lean` (`here`, `bill_here`, `Access`), `Win.lean` (the instance); A `Access.lean` (`hereV`,
    `AccessV`), `Win.lean`.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(g) | trial data, readiness; place-value codes (with G1); rounds and renewal; batches; the meter at signal scale (with G2); the schedule of a code | per C10 | E `Trial` (`Dimensions`, `target`, `multiplier`, `tags`, `offset`, `moves`, `testR`, `signal`, `Ready`), `Code` (`Code`, `exists_dimensions_code`, `partialSum`, `partialSum_succ`), `Rounds` (`pref`, `split_pref`, `pref_zero_iff`, `balanced_r`, `balanced_t`, `mid_zero`, `balanced_mid`, `renewal`, `fixed_r`, `step_mid`), `Batch` (`Batch`, `Batch.exists_batch`, `balanced`, `locs_eq`, `m_bal`, `full_bal`), `MeterAux` (`ch_signal`, `len_signal`, `unit_read`, `size_signal`, `law_unit_chamber`, `dist_trim_le`), `Schedule` (`endpoint_add`, `moving_tail`, `span`, `reset`, `schedule`); A the same with V (`normer_posV`, `tail_boundV`, `dist_trim_leV`) |
| T2 | §2(a)–(c) | invariance and orthogonality; the joint pairing; the identity (with G3) | T1 given cited facts | E `Geometry` (`ch_testR`, `shift_testR`, `invariant_leaf`, `orthogonal_testR`, `orthogonal_leaf`, `invariant_phi`), `Joint` (`pair_phi_joint`), `Identity` (`endpoint_pair`, `start_read`, `stop_read`, `identity`); A `Geometry`, `Identity` |
| T3 | §3(a)–(d) | the access classes (H2); the gain bound; the lower bound (H1, with G4); the contradiction | classes: none; the rest per C10 | E `Access`, `Detection`; A the same |
| T4 | §4(a)–(k) | events and their probes; experiments and readiness from experiments; projections of an experiment; nearness; timed experiments; threshold; discrepancy; harvest; Ahead to a win; cash-out; the instances (H2) | per C10 | E `Event` (`loss_rebate`, `lattice_good`, `Event`, `rebate`, `probe`, `free`), `Experiment` (`Experiment`, `event`, `entropy`, `ready`), `Project` (`projection`, `family`), `Near` (`Near`, `of_forall`, `signal`, `price`, `close`), `Leaf` (`Leaf`, `scene`, `near`, `signal_fee`, `event_fixed`), `Threshold` (`proxy`, `proxy_small`, `Ahead`, `ahead`), `Discrepancy` (`discrepancy`), `Harvest` (`gap`, `toll`, `credit`, `harvest`), `Transform` (`Ahead.won`), `CashOut` (`cost_le`, `won`), `Win`; A the same except Near |

### General statements beside the filed ones (principle 3)

- **G1. Place-value codes on products of cyclic groups of r-power order** (1.1(c′)).
  - *Statement.* Let r ≥ 1 and let A be a finite set with exponents m : A → ℕ; put Γ = ∏_(a∈A) ℤ/r^(m_a) and
    K = {(a, i) : a ∈ A, i < m_a}. With τ_(a,i) = r^i in coordinate a and 0 elsewhere, the map
    b ↦ Σ_((a,i)∈K) b_(a,i)·τ_(a,i) from the maps K → {0, …, r − 1} to Γ is a bijection. So Γ has a place-value code
    with #K = Σ_a m_a digits.
  - *Route.* In each coordinate, Mathlib `finFunctionFinEquiv` with `finFunctionFinEquiv_apply` (base-r digits onto
    {0, …, r^m − 1}), composed with ℤ/r^m ≅ {0, …, r^m − 1}. The product of these bijections is the map, because the sum
    splits by coordinate.
  - *The filed §1(c) is a case:* elliptic A = {0, 1}, m_a = 100B, so k = 200B = 4·10^10; abelian A = {0, …, 2dim − 1},
    m_a = stride, so k = 2dim·stride = steps. The partial-sum identities of §1(c) hold for every code.
  - *Source support.* M2 Definition 28.3 (p. 590) takes any nontrivial finite abelian group Γ with a bijective last
    partial sum; M2 §29.1 (p. 595) takes the place values in a basis.
  - Its statement is C9(1).
- **G2. The trim bound at every mass, variance and cutoff** (1.1(f′)).
  - *Statement.* Under the flag class (any universe), let a and x be flags with displ(0, x) = c·N(0, v), for c, v ≥ 0,
    and let κ > 0. Put trim_κ(a, w) = (w ⊓ shift(a, κ)) ⊔ shift(a, −κ). Then
    dist(cadd(a, x), trim_κ(a, cadd(a, x)))² ≤ c·10^6·v⁴/κ⁶.
  - *Route.* The filed (i)–(iii) with κ in place of cutoff: the clip y = clip(x, −κ, κ) lies between the anchors; the
    projection of Part II 1.1(d); ContinuousRankLatticesAndFiltrationsPartII 4.2(e). Then GaussianFamiliesOfFlags
    §4(c)(3).
  - *The filed §1(f) is a case:* elliptic c = v = 1 and κ = 10^90, giving 10^(−534) ≤ tail²; abelian c = 1,
    v = normer²·g = Y^(−8), giving 10^6·Y^(−32)/10^540 ≤ tail_V². The two Lean proofs (`dist_trim_le`,
    `dist_trim_leV`) run the same steps.
- **G3. The identity over a batch, without the edge-collision class** (2.2(c′)).
  - *Statement.* Under FlagTheory.{1} only, for a place-value code c, a tensor model T of s, q, any e and a batch b for
    (n, k):
    pair(Φ(testR), endpoint_n) − pair(Φ(testR), endpoint_0) = multiplier(u)·(√g)⁻¹·Σ_step T.digit(q, b.p_step, e).
    Abelian: coefficient multiplier(u)·normer(u).
  - *Route.* The filed one, stopping before the class. The Lean's `identity` reaches this sum before it applies the
    first field of EdgeCollision.
  - *The filed §2(c) is a case:* under that field every term equals T.digit(q, p, e).
- **G4. The lower bound for the mean digit of a batch** (3.3(c′)).
  - *Statement.* Under FlagTheory.{1} only, let s, T, bill and q satisfy T.Approx(bill) and Ready(s, q, bill). Then,
    for every n, k with Dimensions(n, k), every batch b for (n, k) and every e with IsEdge e,
    (1/(n·k))·Σ_step T.digit(q, b.p_step, e) ≥ 1/(10^50·P). Abelian: ≥ 1/(Y^20·P), with ReadyV.
  - *Route.*
    - Dimensions fixes n and k, so §1(c) gives a code with k digits.
    - §3(b) gives gain ≥ 10^64 (abelian Y^30).
    - G3 writes the gain as (C/(n·k))·Σ_step digit, with C = 2·10^107·P (abelian 100·P·Y^36·√steps), as in the filed
      route.
  - *H1 is a case:* under EdgeCollision's first field all n·k terms are equal, and a batch exists (§1(e)).
  - *Source support.* The route uses packet-independence only at its last line. M2's increment δ_e (29.1) is defined
    in law, for independent uniform variables, so it is the same for every packet.

No other filed statement is a special case of a more general one that the sources support:
- the constants 10^65, 10^64, 10^50, 10^90, 10^(−80), 10^21, 10^200, 10^300, 21 and 9/10 are the route's parameters,
  fixed by the consumers and by Part I;
- the class statements are interfaces whose quantifier order the consumers fix (TateShafarevichFinitenessPartII
  §§2–3);
- the abelian forms are separate statements (C5).

## Suppliers

**On main.**
- CATZeroSpaces 3.3 (nearest-point projections, Pythagoras), as a Relation only (C4, C11(iv)); CATZeroSpaces 1.3 through
  ContinuousRankLatticesAndFiltrationsPartII 4.1(d).
- Mathlib `finFunctionFinEquiv`, `finFunctionFinEquiv_apply` and `finPiFinEquiv` (G1, §1(c)); `MeasureTheory.exists_setAverage_le`
  (N2).

**Open roadmap pull requests.**
- ContinuousRankLatticesAndFiltrationsPartII (#7002, merge order 571): 4.1(b), 4.1(d), 4.2(e), signed (C11(iii)).

**On the board** (bare form, C4), all earlier in the line of supply:
- SwitchActivationAndDetection (Part I, #45539): 3.3(e), 3.3(g), 4.4(a), (c), (d), (g), (h).
- SwitchActivationAndDetectionPartII (#45540): 1.1(d), its addition (the order-interval projection). Its filing says
  "Part VI uses the projection onto an order interval (the addition in §1(d))".
- SwitchActivationAndDetectionPartIII (#45541): §2(a)–(b).
- SwitchActivationAndDetectionPartIV (#45542, triaged): 1.1, 1.1(d), 3.3(a). Its brief lists this part's ids (its C1).
- TensorizationAndEdgeCollisions (design #45786): 1.2(a), (b), (d). Its brief names this part for §2(a), (b), (d) and
  Approx.
- TensorizationAndEdgeCollisionsPartII (design #45804): 2.3(a), (b). Its brief names this part for exactly these.
- PreparationAtComplexPlaces (design #45826): 1.1(c), (d), (h).
- EllipticCurveTorsorPoints (design #43338): 1.1. EllipticCurveTorsorPointsPartV (design #43348): 1.1, 1.2,
  1.3(a)–(c).
- AbelianTorsorPointsPartV (design #45465): 1.1(a)–(c). AbelianTorsorPointsPartVI (design #45463): 1.2(b), 1.3(a)–(c).
- GaussianFamiliesOfFlags (#46258, filed target): §4(c)(2), (3). GaussianFamiliesOfFlagsPartIII (#46259, filed
  target): the items of C11(ii). Both filings name this part among their users.

None of them cites this part except under its consumers. There is no cycle.

**Named inputs described in words** (C3; they exist nowhere):
- ArithmeticSystemsOnShiftedLattices §§3(a)–(b), 5(a)–(c), 9(b), 9(d), 11(a), 12(c)(iv);
- the roadmap of board systems: sites, models, the cheap lattice, here(S), weighted curves, bundles, cabinets, motions,
  scripts, FinEmb and FinPlace, TapeTheory and PriceTheory.

**Additions.** None.
- The filing asks no supplier for an addition ("This part makes no addition").
- Every fact it attributes to another roadmap is stated there or is a named input (C3, C11).
- The order-interval projection is Part II's own addition to AS. This part cites it and does not restate it.

## Consumers

- TateShafarevichFinitenessPartII (#45545):
  - Ready and ReadyV (§1(b));
  - here(S) and the classes Access and AccessV (§3(a));
  - the lower bounds (§3(c)) and the contradiction (§3(d)), as its (K) and (KV);
  - the instance AccessV (§4(k)) in its list of instances (its §4).

  Its §§2–3 prove the second joint of the elliptic route and the arena step of TorsionGridTransferMatricesPartV §4(c).
- TorsionGridTransferMatricesPartV (#45538), through TateShafarevichFinitenessPartII: its §4(c), the arena step.
- TateShafarevichFiniteness (main), the end goal, through TateShafarevichFinitenessPartII and the period bound 2.1(iii)–(v).
  The section "Provenance" of its revision #9248 records §3(c)–(d) in words (N5).
- SwitchActivationAndDetection Parts I–V name this part in their family paragraphs only. Part V notes that this part
  takes the activation class.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math
  Release preprint, December 19, 2026 edition, openai/math at commit 25d68c0, `paper.pdf`.
  - Apache-2.0, read from the authors' repository; recorded `author-page`, certified.
  - Machine-written and not refereed, so it serves comparisons only.
  - Locators: §28 (from p. 589); Definitions 28.2 and 28.3 with (28.3)–(28.4) (p. 590); Theorem 28.4 (p. 591);
    (29.1) and Theorem 29.1 (p. 595); §29.1 with (29.2) (pp. 595–596); §29.2 (pp. 596–598); §29.3 (pp. 598–599); §30,
    the proof of Theorem 1.1 (pp. 599–600).
- **OAI26lib.** The formal library in the same repository, folder `lean/OAI/NumberTheory`, at commit 25d68c0.
  - Apache-2.0; recorded `author-page`, certified, keyed by `ShaFiniteness/Assembly/Detection.lean`.
  - The 42 files of Scope and the 16 located files were read at the same commit.
  - Cited by file and declaration name.
- Both are recorded in `packages/SwitchActivationAndDetectionPartVI/sources.toml`, with the keys of the family's
  other parts.
- No book or paper is cited. No text is missing, and no `needs-references.toml` request was made.

## Risks

- **R1 (suppliers that exist nowhere or only on the board).**
  - AS and the roadmap of board systems are named inputs (C3). These routes rest on AS's shift law, layer formula,
    d1 bounds and flags presentations, which have no owner yet:
    - §1(f)(i);
    - §1(g);
    - §4(d);
    - §4(g)–(h);
    - §4(i).
  - The section check will read the board-only suppliers as UNRESOLVED until their designs reach a content pull
    request. That is sequencing: apply the bare form at once (C4).
  - The merge order must place this part after:
    - SAD I–IV;
    - TensorizationAndEdgeCollisions I–II and PreparationAtComplexPlaces I;
    - EllipticCurveTorsorPoints I and V, and AbelianTorsorPoints V–VI;
    - GaussianFamiliesOfFlags I and III, and ContinuousRankLatticesAndFiltrationsPartII (571).

    It must place it before TateShafarevichFinitenessPartII.
- **R2 (supplier ids not yet fixed).**
  - SAD I–III and GaussianFamiliesOfFlags I and III have no brief. The design cites their filed numbers with filed §
    as minor id, and follows their briefs' tables when they appear.
  - SAD IV, TensorizationAndEdgeCollisions I–II, PreparationAtComplexPlaces, EllipticCurveTorsorPoints I/V and
    AbelianTorsorPoints V/VI briefs fix their ids (minor id = filed §); C4 uses them.
- **R3 (acceptance test).** H1–H2 need flags, sites, tensor models, tapes and arenas, far above the pins.
  `Suggested.lean` states only the elementary statements of C9; the headlines stay in prose.
- **R4 (size).**
  - There are 25 filed clauses, 23 of them with a twin.
  - One statement per twin with the differences named (C5), and the citations of C11, keep the README within reach.
  - Splitting 4.4 by clause is allowed (C1).
- **R5 (the manuscript).** M2 is machine-written and not refereed, so the design compares and does not certify. The
  restated statements rest on the library's closed terms, as filed.
- **R6 (stale family citation).** The Part V and TateShafarevichFinitenessPartII filings repeat "TateShafarevichFiniteness
  §4(b)". The design of this part writes the corrected form of C4. It does not depend on those filings' wording.
