Verdict: part-ii
Name: SwitchActivationAndDetectionPartIV
Base: SwitchActivationAndDetection
Owner: none

# Switch activation and detection, Part IV: scenes of a switch on one slot, the charge of the markers, still, uncolored and white cuts, the activation, primer and pulse classes, and the quiet pulse

Filed as board issue #45542. It is Part IV of a six-part roadmap:
- Parts I–III (#45539, #45540, #45541) are claimed targets with no brief on this board yet;
- Parts V and VI (#45543, #45544) are open targets.

The design reads the whole filed text in `packages/SwitchActivationAndDetectionPartIV/filed.md`. This brief records the
verdict and binds the design to the conventions C1–C12, the general statements G1–G3 and the notes N1–N3 below. The
report (`reports/TARGET-SwitchActivationAndDetectionPartIV.md`) records the searches and the checks.

The most important items:
- **Part IV of SwitchActivationAndDetection.** It continues Parts I–III in the one direction they point. It takes
  their routes and doses, their tools on flags and lattices, and their eye and slots. It states:
  - the scene of a switch on one slot with its charge, the still, uncolored and white cuts with the sign of their
    pairings, and the replica theorem behind it;
  - the three classes of the activation;
  - the quiet pulse.

  No roadmap on main, no open pull request and no board package restates any of the 52 library files it restates
  (report).
- **No merge.** Every open target or design that touches these objects is a supplier or a consumer:
  - Parts V, VI and TateShafarevichFinitenessPartII take this part's classes and scenes (Consumers);
  - Parts I–III, PreparationAtComplexPlaces I and III, TensorizationAndEdgeCollisions I,
    GaussianFamiliesOfFlags I and III, EllipticCurveTorsorPoints I and V and AbelianTorsorPoints V and VI are
    suppliers, and each names this part only among its consumers.
- **C11 (no second owner).** Seven filed facts are owned elsewhere, and the design cites them:
  - the clipped second moment: GaussianFamiliesOfFlags Part I §4(c)(3);
  - the law of a balanced reading: GaussianFamiliesOfFlags Part III §6(d)(3), not "the meter of the board systems";
  - the cone-sum size identity and superadditivity: ContinuousRankLatticesAndFiltrationsPartII 4.2(a)–(b);
  - the quadruple inequality: CATZeroSpaces 1.3;
  - the warp of an indicator: GaussianFamiliesOfFlags Part I §2(c)(6);
  - stillness of recipe cuts: PreparationAtComplexPlacesPartIII 1.2(b)(vi);
  - the racks and offset: the instance of PreparationAtComplexPlaces 2.2(a) and Part II §1(f).
- **C4 correction.** The freshness of slot cuts (§1(k)–(m), the primer's field fresh) is Part II §1(f)'s freshness
  of a branch action. It is not PreparationAtComplexPlacesPartIII 1.1(a), the tape's, as the filed Conventions say.
- **C6 (choice).** The library defines the grid of the charge by `.choose`. The design states §1(c)–(d) for every
  level system with the three filed properties (G2).
- **G1–G3 (principle 3).** Three filed statements are special cases of general ones:
  - the replica theorem is a case of an amplification principle for superadditive functionals in a cone (G1, the
    form of M2 Proposition 26.3(2));
  - the accuracy of the charge holds for every Gaussian flag, every rate and every grid (G2);
  - the sublattice of uncolored cuts comes from the zero set of a nonpositive supermodular function (G3).
- **R1–R3.** Two suppliers, ArithmeticSystemsOnShiftedLattices and the roadmap of board systems, still exist nowhere.
  Most other suppliers are board-only, so the section check will read them as UNRESOLVED until they are packaged.
  The headlines are not statable at the pins, so `Suggested.lean` states the elementary sections (C9).

## Scope

**Why `part-ii`.**
- The target restates one block of the collection's Lean development in its elliptic and abelian forms. All files were
  read at commit 25d68c0 (report). None contains `sorry`, `admit` or an axiom. The only choice definition is the grid
  (C6).
  - Elliptic: `ShaFiniteness/Activation/{Scene, SceneSite, Screen, Show, Replica, Uncolored, Canvas, Critical, Offset,
    Depth, Operator, Dawn, Day, Duty, Pulse, White, Interface, Primer, Bandwidth, Quiet}` and
    `ShaFiniteness/Chi/{Score, Dose, Pair, Walk, Rebate, Cover, Quiet}`.
  - Abelian twins under `ShaAV/SF/` with the same file names, except Replica and Duty (filed: §1(g) and §1(o) are
    elliptic only).
  - Located for the forms taken, not restated: `ShaFiniteness/Activation/Criterion` (Part II §1(d)),
    `ShaFiniteness/Gauge/Tilt` (C0, r0), `ShaFiniteness/Flags/GaussianClip` (GaussianFamiliesOfFlags Part I §4(c)),
    `ShaFiniteness/Flags/ScaledRead` (GaussianFamiliesOfFlags Part III §6(d)) and `ShaFiniteness/Slots` (Part III
    §2(a)).
- It builds on the base and its earlier parts and continues their line of supply I → II → III → IV:
  - Part I: routes along branches (§3(a)), doses with history, price, quote, canonical bundles, bars and costs
    (§3(b)), traces (§2);
  - Part II: wedges (§1(a)(ii)), tallies (§1(b)), the leakage criterion (§1(d)), fresh lattices and splitting
    (§1(f)), safe and valid operators (§1(g)), balance and Funded (§1(h)), tracks and weights (§1(i)), opposite
    Gaussian flags (§1(j));
  - Part III: the eye with traces, film and iris (§1(a), (e)–(g)), bursts (§1(l)), the activation slot and target menu
    (§2(a)), accounts (§2(b)) and thinner slots (§2(c)).
- Three of the roadmap's headlines are here: the activation class (§3(a)), the primer class (§3(b)) and the pulse class
  with its instance (§4(e)–(f)).
- The name is free:
  - `roadmaps grep` finds "SwitchActivationAndDetection" neither on main nor at any open head;
  - the name is absent from `merge-order/ORDER.txt`, from `scratch/open-pull-requests.md` and from
    `scratch/board-packages-index.txt` (empty today);
  - on the board only this package and the family's issues name it.

**No merge, not a duplicate.** I compared the target, object by object, with every open target and design on the
board, with main, with the open roadmap pull requests and with the pinned Mathlib and Tau Ceti (report, "Searches").
- *SwitchActivationAndDetection I–III* restate other files, and no file of this part is among them:
  - Part I: `Cross/*`, `Terminal/*` and `Activation/Route`;
  - Part II: `Activation/{Wedge, Tally, Extract, Criterion, Perturb, Fresh, Channels, Safe, BlockCRT, Balance, Receipt,
    Transfer}` and `Chi/{Update, Track, Shield, Opp}`;
  - Part III: `Activation/{Eye, EyeMore, Iris, Parallax, Night, Inertia, Negative, Account, Budget, Eligible, Voucher,
    Interest, Rental}`, `Chi/Burst` and `Slots`.
  - Part II writes the Gaussian estimate inside the route of its §1(j) tail clause. It does not own the clipped moment,
    which is GaussianFamiliesOfFlags Part I §4(c)(3).
  - Part II's text names this part only as a consumer of its §1(a).
- *SwitchActivationAndDetection V–VI* take this part's scenes and classes as "(T-c)–(T-e), taken" (Part V cites
  §§1(a), (b), (d)–(f), (h)–(n), 2(a)–(b), 3(a)–(c), 4(e)–(f); Part VI cites §§1, 1(d), 3(a)). They restate other
  files (`Activation/{FinishCost, Recenter, …}`, leaves, access). They are consumers.
- *PreparationAtComplexPlacesPartIII* (design #45451) owns recipes, tape freshness, the workshop label and offset, and
  the recipe laws. Its brief records "SAD IV states its own induction over recipes".
  - The induction of §1(i) is this part's: recipe cuts give uncolored slot cuts.
  - Its stillness step is PreparationAtComplexPlacesPartIII 1.2(b)(vi), transported to the slot (C11).
- *GaussianFamiliesOfFlags I and III* (#46258, #46259) plan flags, maps, scores, the clipped moment, registers,
  chambers, balanced readings and scaled readings.
  - Both name this part among their appliers: Part I "Its Part IV §1(c) uses §4(c)(3)"; Part III gives §§1(a), (c),
    (d), 4(a) here.
  - They plan none of this part's files. They are suppliers.
- *TensorizationAndEdgeCollisions I* (design #45786) owns block systems, the block law and tensor models. It names SAD
  as a consumer and is a supplier.
- *TateShafarevichFinitenessPartII* (#45545) takes `PulseTheoryV` (§4(f)) as a class argument. It is a consumer.
- *Near words, other objects* (C8):
  - the pulse of a biextension (CrystalsAndSyntomicWindowsPartII);
  - the charge of a descent step (PreparationAtComplexPlacesPartIII 2.3(g));
  - charges of a history (the roadmap of board systems);
  - prepared offsets (EllipticCurveTorsorPointsPartV 1.3(c));
  - "replicas" in ExtractionOfGaussianFlagsPartIII and ObstructionToMixingPartII, which are indices of copies, not an
    amplification lemma.
- *Libraries.* Neither Mathlib nor Tau Ceti has flags of a rank lattice, scenes, tapes, slots, doses or the classes.
  - They have what the routes apply: Tau Ceti `TauCeti.Probability.integral_sub_pow_two_mul_gaussianReal`,
    `centralMoment_id_two_mul_gaussianReal` and `gaussianPDFReal_le`, through GaussianFamiliesOfFlags and Part II.
  - The core of G1 and G3 is elementary (C9).

**What this roadmap owns.** The four filed layers in the filed order, which the dependencies force:
- §2 needs the scene, show, markers and uncolored cuts of §1;
- §3 needs the pulse of §2 and the critical bundle, offset, screens and uncolored cuts of §1;
- §4 needs the pulse and ripple of §2 and the dose, screens, dawn and day eyes and critical bundle of §1.

Each layer is named by its mathematics:
1. *Scenes, the charge, markers and cuts* (§1):
   - the scene and its site;
   - the charge with its accuracy (G2) and the dose;
   - screens; showing states on the slot;
   - markers and the replica theorem (G1);
   - still and uncolored cuts (G3), the canvas;
   - the critical bundle, the offset, suffix steps and the depth flag;
   - operators; dawn and day eyes; the duty of a mask.
2. *Pulses and white cuts* (§2): pulses and ripples; white cuts and the error of the charge on a white cut.
3. *The classes* (§3): the activation class; the primer class; bandwidth.
4. *The quiet pulse* (§4):
   - opposite pairs of a marker; walks and samplers; the rebate; the cover and its leakage;
   - quiet flags and the pulse class, with the theorem that pulses are quiet.

**Headlines** (final targets H1–H3 below).
- The class ActivationTheory and its abelian form (§3(a)), stated here and proved in Part V.
- The class PrimerTheory and its abelian form (§3(b)), stated here and proved in Part V.
- The class PulseTheory and its abelian form with their instances (§4(e)–(f)), proved here.
- Their manuscript counterpart is M2 Proposition 26.3 "Switches on one slot" (p. 564) with §26.8 (pp. 577–580), as a
  comparison only.

**Imported by name and section, never restated** (ids per C4).
- SwitchActivationAndDetection (Part I) §§2, 3(a), 3(b); Part II §1(a)(ii), (b), (d), (f), (g), (h), (i), (j); Part
  III §1(a), (e)–(g), (l), §2(a)–(c).
- PreparationAtComplexPlaces 1.1(b)–(h), 2.2(a), 2.2(c); PreparationAtComplexPlacesPartIII 1.1(a), (c), (e),
  1.2(b)(vi); the gauge of PreparationAtComplexPlacesPartII's Conventions (C12).
- TensorizationAndEdgeCollisions 1.1(a), (d), 1.2(a), (b)(i), (d).
- GaussianFamiliesOfFlags Part I §2(c), §4(c)(1), (3); Part III §2(c), §3(d)(2), (3), (11), §5(c)(5), §6(d)(3).
- EllipticCurveTorsorPoints 1.1(a); EllipticCurveTorsorPointsPartV 1.1(b), 1.2, 1.3(a)–(b);
  AbelianTorsorPointsPartV 1.1; AbelianTorsorPointsPartVI 1.2(b), 1.3(a)–(b).
- ContinuousRankLatticesAndFiltrationsPartII 4.2(a)–(b); CATZeroSpaces 1.3 (main); StandardDistributions 1.10 (main),
  as a Relation only.
- In words (C3): ArithmeticSystemsOnShiftedLattices (AS) §§3(a), 9(b), 11(a), 12(c)(iv), 13(c); the roadmap of board
  systems (T-b); the unfiled parts of GaussianFamiliesOfFlags (level systems, grids, rounding, Simple, InCap).

**Not in this roadmap.**
- The proofs of the activation and primer classes: Part V (filed: "Part V proves the primer class from the class of
  prepared flags, and the activation class from the primer and pulse classes").
- The leakage criterion and its transport: Part II §1(d). This part builds the leakage (§4(d)(vii)) and applies the
  transport.
- The clipped moment and its Gaussian eighth moment: GaussianFamiliesOfFlags Part I §4(c), with its addition A2 to
  StandardDistributions 1.10 (C11).
- The flag class's closed instance (`Flags/Canonical.lean`): GaussianFamiliesOfFlags Part I (F); a Classification line
  names it.
- The tape and price classes and their terms: the roadmap of board systems (T-b), as filed ("None is a deep term").

### Conventions (binding on the design)

- **C1. Section ids.**
  - Minor id = filed § number, as the family does: Layer 1 = 1.1 (§1), Layer 2 = 2.2 (§2), Layer 3 = 3.3 (§3),
    Layer 4 = 4.4 (§4). Clause letters (a)–(o) and roman items stay as filed. The Conventions say once that
    "§k(x)(y)" is clause (x), item (y) of the section whose minor id is k.
  - New clauses, each read immediately before the clause it serves, whose route then cites it:
    - G2 is 1.1(c′), before (c);
    - G1 is 1.1(g′), before (g);
    - G3 is 1.1(h′), before (h).
  - If a check refuses ids that are not contiguous, number 1.1, 2.1, 3.1, 4.1 and give a table. If 1.1 must be split,
    split it by clause into (a)–(f), (g)–(j) and (k)–(o). Each part keeps its letters, and the table maps every filed
    §k(x) to its place.
  - Consumers cite filed ids, and none may move:
    - SwitchActivationAndDetection V: §1(a), (b), (d)–(f), (h)–(n), §2(a), (b), §3(a), (b), (c), §4(e), (f);
    - SwitchActivationAndDetection VI: §§1, 1(d), 3(a);
    - TateShafarevichFinitenessPartII: §4(f);
    - GaussianFamiliesOfFlags I and III name §§1(a), (c), (d), 4(a) as their appliers here.
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page. Page positions equal printed pages: running heads read
    on pp. 563–567 and 577–580. The pages:
    - Assumption 26.1 "Slot and charge" (p. 563);
    - Definition 26.2 "Switch" and Proposition 26.3 "Switches on one slot" with (26.1)–(26.2) (pp. 563–564);
    - Lemma 26.5 "Specialization through the charge" (p. 566);
    - §26.8 "Accounting for the shift from the charged reading" (pp. 577–580), with (26.11)–(26.12) (p. 578).
  - The filed `l.` numbers are lines of the TeX source, never README locators.
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by line. Every filed
    `file:line` of the 57 files lands on the declaration named (report).
- **C3. Named inputs.**
  - *ArithmeticSystemsOnShiftedLattices (AS).* It is on neither main nor an open pull request, and it is neither a
    board package nor a board issue (searched, report). Write it as the filing writes it, in contract paragraphs headed
    "Taken, not restated", never on *Needs:* lines:
    - the law of an axial space ⟨y, 0 + 1⟩ = len y and the shift law (§3(a));
    - the cuts of a flag (§9(b));
    - the cut calculus with ⟨1_U, 1_V⟩ = len(U ⊓ V) and 1_(U⊓V) = 1_U ⊓ 1_V (§11(a));
    - the layer formula (§12(c)(iv));
    - supermodularity of the pairing (§13(c)), which is Part I's Conventions (M).

    Prose keeps AS's filed numbering, marked "(AS's filed numbering)".
  - *The roadmap of board systems (T-b).* It exists nowhere (searched). Write it in contract paragraphs:
    - models of a script, with menu, slots, states, the meter with its readings and read;
    - the realisation of a slot and masks;
    - doses, bars, bases, fees, gates and routes;
    - the tape and price classes TapeTheory and PriceTheory;
    - full stages; the rebate of sound weighted curves; the function lo of a slot; the gauge's buckets.
  - *GaussianFamiliesOfFlags, filed parts.* These are filed targets with no brief yet. Cite them by filed number in the
    bare form (C4), as PreparationAtComplexPlacesPartIII's brief does.
  - *GaussianFamiliesOfFlags, unfiled parts.* Level systems with their rounding and its distance bound, the existence
    of a fine level system, Simple and InCap are taken in words, with the library files as locators.
  - When AS, T-b or a part of GaussianFamiliesOfFlags is filed, a revision moves its citations to *Needs:* lines (N1).
- **C4. Citations.** Filed citations are rewritten as follows.

  | Filed (this part's text) | README citation |
  | --- | --- |
  | Part I, Conventions (S) (superadditivity under ∔) | ContinuousRankLatticesAndFiltrationsPartII 4.2(b), through the bridge of C11 |
  | Part I, Conventions (Q) (quadruple inequality) | CATZeroSpaces 1.3 (Reshetnyak) |
  | Part I, Conventions (M) (supermodularity) | AS §13(c), in words (C3); Part I's Conventions in prose |
  | "the size of a cone sum, Conventions there" (TensorizationAndEdgeCollisions) | ContinuousRankLatticesAndFiltrationsPartII 4.2(a) |
  | Part I §2, §3(a), §3(b) | SwitchActivationAndDetection §2, §3(a), §3(b), bare form (C4 below) |
  | Part II §1(a)–(j); Part III §1(a)–(l), §2(a)–(c) | SwitchActivationAndDetectionPartII §1(…), SwitchActivationAndDetectionPartIII §1(…), §2(…), bare form |
  | "Freshness … PreparationAtComplexPlaces Part III §1(a)" (for slot cuts) | SwitchActivationAndDetectionPartII §1(f) (BAction.Fresh, Fresh.split) |
  | PreparationAtComplexPlaces Part III §1(c), (e) | PreparationAtComplexPlacesPartIII 1.1(c), (e) |
  | PreparationAtComplexPlaces Part I §1(b)–(h), §2(c) | PreparationAtComplexPlaces 1.1(b)–(h), 2.2(c) |
  | TensorizationAndEdgeCollisions Part I §1(a), §1(d), §2(a), §2(b)(i), §2(d); its (T-b) | TensorizationAndEdgeCollisions 1.1(a), 1.1(d), 1.2(a), 1.2(b)(i), 1.2(d); T-b in words |
  | EllipticCurveTorsorPoints §1(a) | EllipticCurveTorsorPoints 1.1(a) |
  | EllipticCurveTorsorPoints Part V §1(b), §§2–3, §3(b) | EllipticCurveTorsorPointsPartV 1.1(b), 1.2–1.3, 1.3(b) |
  | AbelianTorsorPointsPartV §1; AbelianTorsorPointsPartVI §2(b), §3(a)–(b) | AbelianTorsorPointsPartV 1.1; AbelianTorsorPointsPartVI 1.2(b), 1.3(a)–(b) |
  | "the meter of the board systems" (law of a balanced reading); "the meter's rule" (gates on readings); "the meter's law" (size of a marker) | GaussianFamiliesOfFlagsPartIII §6(d)(3) |
  | "a chamber state has an opposite chamber state on the same bits" | GaussianFamiliesOfFlagsPartIII §2(c) (dial(a) ∔ dial(−a) = 0) with §3(d)(7) |
  | "two balanced readings … differ by a gate on that set" | GaussianFamiliesOfFlagsPartIII §5(c)(5) |
  | copies of markers along an injection; gates on disjoint sets fix chamber points | GaussianFamiliesOfFlagsPartIII §3(d)(2), (3), (11) |
  | Flags/GaussianClip.lean:104–116 and :24–25; StandardDistributions §1.10 | GaussianFamiliesOfFlags §4(c)(3) and §4(c)(1); StandardDistributions 1.10 as a Relation |
  | §1(h)(i), warp of an indicator | GaussianFamiliesOfFlags §2(c)(6) at the lattice map of the warp (PreparationAtComplexPlaces 2.2(c)(ii)) |

  - The board-only suppliers follow the board's bare form on *Needs:* lines and in Dependencies paragraphs, full name
    before each id, while they are not on main or in a content pull request. The design writes the ids those parts'
    briefs fix. If none is fixed yet, it writes the filed § as the minor id under the filed layer, as the family does:
    for example `SwitchActivationAndDetectionPartII 1.1; GaussianFamiliesOfFlags 4.4` for Part II §1(d) and
    GaussianFamiliesOfFlags Part I §4(c)(3).
  - Prose keeps "§". No Conventions bullet may carry the literal "*Needs:*" marker with signed examples of board-only
    names.
  - Sign a supplier's citations as soon as it has an open content pull request. Today only
    ContinuousRankLatticesAndFiltrationsPartII (#7002) has one; StandardDistributions and CATZeroSpaces are on main.
- **C5. Elliptic and abelian forms.**
  - One statement per twin, with the abelian differences named, as filed:
    - the abelian parameter, data, layout, workshop, kit, specs and switches;
    - P = X^(100(1+dim)) and Γ = (ℤ/D)^(2·dim);
    - readings, depth marking, band and leakage at u.base.
  - Per-section differences:
    - §1(h): uncolored takes J as a parameter (elliptic J = mark.bits);
    - §1(i): the bijectivity lemma is the elliptic file's;
    - §3(a): the abelian class has no filter, takes a matrix kit (PreparationAtComplexPlaces 1.1(h)) and has threshold
      s/Y³;
    - §3(b): EndMove with the dummy gate, correlation width/Y through permV, clean on (I, mark.bits), the abelian Close.
  - §1(g) and §1(o) have no twin.
  - A Relation line per record names the two Lean files. The design must not merge the two forms into one statement
    with a parameter the library does not have (filed: "The Lean derives neither form from the other").
- **C6. Choice.**
  - `Chi/Score.lean` defines the grid by `(has_grid u q).choose` (twin `gridV`). Nothing else in the 57 files is a
    choice definition. The two `obtain … := inferInstance` in `Chi/Pair.lean` and `Chi/Quiet.lean` are proof steps.
  - The design does not choose. A grid of c is any level system g with g.lo = −2κ, g.hi = 0 and mesh(g) ≤ s/P².
    - The charge, the dose, the screens and the walks take g as an argument.
    - Every statement of §§1(c)–(e), (n), 2(b), 4(b)–(d), (f) holds for every grid of c, and G2 states (c) so.
    - The existence of a grid is the fine-level-system lemma of GaussianFamiliesOfFlags' unfiled part (C3,
      `Levels.exists_fine`).
  - The classes need no chosen witness; the design says once that their statements do not depend on the grid.
- **C7. Consumers appear only under Downstream consumers.** The supplier reader takes a roadmap named in a Scope
  sentence as a supplier. So the following are named only there:
  - SwitchActivationAndDetection V and VI;
  - TateShafarevichFinitenessPartII;
  - TateShafarevichFiniteness, the end goal.

  The filed sentences "Part V proves …" go there.
- **C8. One name per object.** A Notation table fixes these names against their homonyms:
  - *scene*, new here.
  - *charge*: the charge map of §1(c), against the charges of a history (T-b; Part I §3(b)), PreparationAtComplexPlacesPartIII's
    charge of a descent step and SimultaneousGaussianFrames' charges.
  - *target*: τ_v (the marker's target), against targetFlag(sh, J₀) of §3(a) and the target menu of Part III §2(a).
    Use three distinct words.
  - *band*: three objects carry the name. Name each once and use distinct symbols:
    - the slot's band (s, s·e^0.1);
    - the bandwidth band(n, s) of PreparationAtComplexPlaces 1.1(g);
    - Part II's band [−L^0.1, L^0.1].

    Also *window* (−2·C0, 2·C0] of §3(a).
  - *pair*: the "pair for c" of §4(a) (the library's `Duo`), against the pairing pair(·, ·). Call §4(a)'s object an
    opposite marker pair.
  - *test*: §3(a)'s Test, against the coarse and formal tests of PreparationAtComplexPlacesPartII and the tests of
    TensorizationAndEdgeCollisions 2.4(a).
  - *offset*: the slot offset of §1(k), against PreparationAtComplexPlacesPartIII 1.1(e)'s workshop offset on the tape
    and the prepared offsets of EllipticCurveTorsorPointsPartV 1.3(c).
  - *marker*: §1(a)'s marker μ_v and §1(g)'s markers on A.
  - *pulse*: against the pulse of a biextension (CrystalsAndSyntomicWindowsPartII).
  - *rebate*: §4(c)'s, built on T-b's rebate of a sound weighted curve.
  - *eye*: the dawn and day eyes, against Part III's night eye.
  - Also *screen, show, white, still, uncolored, primer, quiet, ripple, key, wind, dive, cover, walk, sampler, cash,
    mult, pull, signal*, which are new here.

  `Suggested.lean` reuses no declaration name of the collection (`Scene`, `Marker`, `replica`, `Still`, `Uncolored`,
  `White`, `Pulse`, `Quiet`, `Primer`, `Test`, `Tracks`, `Active`, `ActivationTheory`, `PrimerTheory`, `PulseTheory`,
  `Duo`, `Sampler`, `charge`, `cash`, `mult`, `pull`, …) and no Mathlib name.
- **C9. The acceptance test.** The headlines H1–H3 are not statable at the pins. They need:
  - flags of a rank lattice (AS, GaussianFamiliesOfFlags);
  - tapes, models, slots and prices (T-b);
  - the nonstandard length d.n (HyperfiniteLengthCategories, through PreparationAtComplexPlaces);
  - action data, layouts, workshops and switches (PreparationAtComplexPlaces I, EllipticCurveTorsorPointsPartV).

  `Suggested.lean` states, over Mathlib and Tau Ceti only, with imports of the modules it uses, no `set_option` and no
  sorry'd data:
  - (1) G1's core. Let S be a type with a binary operation ⊞, nrm : S → ℝ with nrm ≥ 0, f : S → ℝ with
    f(a) + f(b) ≤ f(a ⊞ b), and C real with f ≤ C·nrm. Let x ∈ S. Suppose that for every m ≥ 1 there are
    z_1, …, z_m with f(z_i) ≥ f(x) whose left-associated ⊞-sum has nrm at most √m·nrm(x). Then f(x) ≤ 0. Lists with
    `List.foldl` serve.
  - (2) G3. In a lattice α, let S be closed under ⊓ and ⊔, and φ : α → ℝ with φ(a) + φ(b) ≤ φ(a ⊓ b) + φ(a ⊔ b)
    and φ ≤ 0 on S. Then {a ∈ S : φ(a) = 0} is closed under ⊓ and ⊔.
  - (3) §1(g), the fresh copy. Let I, J, A be finite sets of naturals with I ∩ A = ∅, let k be the largest element of
    I ∪ J (0 if empty), and e(i) = i + k + 1. Then e(A) ∩ J = ∅ and (A ∪ e(A)) ∩ I = ∅.
  - (4) §1(n), the last theorem in real form: for s > 0, P ≥ 0, ℓ ≤ 2·P and 8·s·P ≤ a, P ≤ a/(s·e^0.1) − ℓ.
  - (5) §3(c)(i) and (iii), the arithmetic:
    - ⌈20·y⌉ ≤ 21·y for real y ≥ 1;
    - with r0 = 64·10^20, 21·r0/L² ≤ 1/(2L) for L ≥ 42·r0, and r0/N ≤ 1/(2L) for N ≥ 2·r0·L.
  - (6) §4(c)(iv) and §4(f), the constants: 2·L^5.1 ≤ exp(L/10) for L ≥ 300, and 1 + L^0.001/10 ≤ L^0.02 for L ≥ 195
    (real powers).

  The headlines and the classes are stated in the README and in the module docstring of `Suggested.lean`, in prose
  only.
- **C10. Statuses as filed.**
  - Definitions and classes have no status.
  - §1(c), (d), (e), (f), (i), (j), (k), (l), (m), (o) are T2.
  - §1(g): the lemmas are T2 and the replica theorem T1.
  - §1(h): (ii)–(vii) are T1, (ii) given (i); (i) is T2 and becomes a citation (C11).
  - §1(n) is T2, the last theorem T1 given the formula for lo.
  - §2(b): the lemmas are T2, the error of the charge T1.
  - §3(c): (i) and (iii) are T1, (iii) given the gauge's bucket bounds; (ii) is T2.
  - §4(a): (i)–(iv) are T2, (v) T1 given (iv). §4(b) is T2. §4(c) is T2 with the last bound T1. §4(d) is T2 with the
    inequalities of (iv) and (vi) written out. §4(f) is T1 given (a)–(d).
  - G1–G3 are T1 by the routes in Final targets.
  - Triage recomputed the following and found no error (report):
    - §1(c): pull maps [−2κ, 0] onto [−P, P]; −2κ = mult·(−P) − κ and 0 = mult·P − κ; the pointwise bound
      (clip(t, −a, a) − t)² ≤ t⁸/a⁶; 7!! = 105 ≤ 10⁶;
    - §1(g): the replica arithmetic;
    - §1(n): (P + 2P)·2s = 6·s·P ≤ 8·s·P;
    - §2(b): √width·(s/P)·√width = width·s/P;
    - §3(c): 42·r0 = 2.688·10^23 and 21·r0/L² ≤ 1/(2L);
    - §4(b)(iv): 0 ≤ x ≤ 2κ + s/P² ≤ 3κ;
    - §4(c)(iv): X^10 = e^(L/10), and 2·300^5.1 ≈ 8.6·10^12 ≤ e^30 ≈ 1.07·10^13, increasing beyond;
    - §4(d)(iv): x − y ≥ 10·s·P − s ≥ 8·s·P for P ≥ 1/2;
    - §4(d)(vi): P·0.1·s·10/L = s·P/L;
    - §4(f): 1 + 0.1·195^0.001 ≈ 1.1005 ≤ 195^0.02 ≈ 1.1112, increasing beyond; s/L^0.2 ≤ s/L^0.15; L^0.14 ≥ L^0.1.
- **C11. No second owner.** Each of these is cited, with no clause of this part's own beyond what is stated:
  - (i) *The clipped second moment* (§1(c) route) is GaussianFamiliesOfFlags Part I §4(c)(3), with its identity
    §4(c)(1).
    - The eighth moment and the pointwise bound are that section's route and its addition A2 to
      StandardDistributions 1.10.
    - The design does not rederive them. StandardDistributions 1.10 may appear in a Relation line.
  - (ii) *The law, size, chamber support and gate rule of a balanced reading* (§1(c), (d), (f), §4(a)(ii), (iii)) are
    GaussianFamiliesOfFlags Part III §6(d)(3). The filed "meter of the board systems" names the model's meter (T-b),
    whose readings are those scaled readings.
  - (iii) *§1(h)(i)* is GaussianFamiliesOfFlags Part I §2(c)(6), f_*(1_U) = 1_(f U), at the lattice isomorphism of
    the warp (PreparationAtComplexPlaces 2.2(c)(ii)). Keep (i) as a one-line corollary with that citation; consumers
    use it.
  - (iv) *§1(i), stillness of recipe cuts*: the tape-level statement is PreparationAtComplexPlacesPartIII 1.2(b)(vi)
    (`Recipe.stable_gate`). This part states only its transport to the slot by T-b's stable-view criterion, and its own
    induction for uncolored cuts.
  - (v) *§1(k)*:
    - the racks are the blocks of PreparationAtComplexPlaces 2.2(a) for the plate's spectral action along the workshop
      label of PreparationAtComplexPlacesPartIII 1.1(e);
    - the cut formula and simplicity of the offset are that section's statement on flags with scores on blocks;
    - InCap(−r0, 0) is the tilt's range (C12);
    - fitting fresh flags is Part II §1(f) (`Fresh.split`).

    So 1.1(k) defines racks and offset and states the four filed theorems as corollaries with those citations, as
    PreparationAtComplexPlacesPartIII's C11 does for the tape.
  - (vi) *Cone facts.* The size of a cone sum and superadditivity are ContinuousRankLatticesAndFiltrationsPartII
    4.2(a), (b). The quadruple inequality is CATZeroSpaces 1.3. They apply through the bridge recorded in
    TensorizationAndEdgeCollisions' brief (C3 there): F(L) is a CAT(0) metric space with a cone structure in the sense
    of ContinuousRankLatticesAndFiltrationsPartII 4.1. State the bridge once, in a contract paragraph.
  - (vii) *The laws of show* (§1(f)) are the push laws of GaussianFamiliesOfFlags Part I §2(c) for the realisation of
    the slot, a graded embedding of ratio width (T-b). §1(f) states them as an instance; its own content is the route
    and the chamber statements.
- **C12. Scales and constants.**
  - Cite EllipticCurveTorsorPoints 1.1(a) for X, P, L, h, g = log #Γ, A and B, and AbelianTorsorPointsPartV 1.1 for
    the abelian parameter, dim, Y and u.base.
  - Cite PreparationAtComplexPlacesPartII's Conventions (the gauge, T-b) for C0, r0, tilt and the bucket bounds, as
    PreparationAtComplexPlacesPartIII's C12 does.
  - Cite PreparationAtComplexPlaces 1.1(g), (c) for band(n, s) and k(u, n, s); Part III §2(a) for actSlot and the
    target menu; T-b for lo.
  - Define here only mult, κ (cash), pull, the grid's conditions, μ_v, τ_v, the signal, key, ripple, wind, dive, col_r
    and cover.
  - Side conditions closed by the collection's arithmetic tactic are not written (T2, as filed). The Notation records
    once that L ≥ 69·exp(10^100) ≥ 10^90.

**Notes.**
- **N1.** Several suppliers are board-only or exist nowhere. When AS, T-b or an unfiled part of GaussianFamiliesOfFlags
  is filed, or a board supplier opens a content pull request, a revision signs its citations and moves prose to
  *Needs:* lines.
- **N2.** Part V cites the bandwidth by section only ("Part IV §3(c)"), for the rank 21/L² of the high rows (ii) and
  for the mesh against the band in its recentring (iii). Keep (i)–(iii) as separate items of 3.3(c), so that a
  revision of Part V can cite the item.
- **N3.** The filed "Check" paragraphs compare with M2 and are accurate (report). The design keeps them as comparison
  paragraphs in its own words. Among them: the clipping radius P and mesh P^(−4); the threshold 1/(2n_F); the exponent
  0.6 − 0.18/g with g = dim X; events of probability at least a multiple of f = P^(−0.4); H_p = ⌈4ns⌉ with depth
  (4e^(−0.1) − 1)·P; thresholds 5/L apart at costs 5·s·P.

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status (C10). The
exceptions are what C3 takes in words, what C11 cites and what G1–G3 generalise. The filed text states them; they are
not repeated here. Library locators are files and declarations under `lean/OAI/NumberTheory` at commit 25d68c0. E is
`ShaFiniteness/`, A is `ShaAV/SF/`.

**The headlines, precisely.**
- **H1 (§3(a), the activation class).** Under TapeTheory, FlagTheory at universe 1 and PriceTheory, ActivationTheory
  asserts the following. For every metrized model E, eventually in u (the filter large), for every action datum d over
  (E, u), there is an account ac of d (Part III §2(b)) such that every scene c over d satisfies:
  - if c has a tensor model and bill(ac, q, fee(S)) ≤ 21, then c is active;
  - active means: some J₀ with Test(J₀) and s/10^8 ≤ pair(J₀, show(signal)), and for every switch some J with Test(J)
    and Tracks(J₀, Sw, J).

  The abelian class ActivationTheoryV is the same for every abelian u (no filter), every abelian d and every matrix kit
  of d, with threshold s/Y³. Library: E `Activation/Interface.lean` (`Test`, `targetFlag`, `Tracks`, `Active`,
  `ActivationTheory`); A `Activation/Interface.lean` (`ActivationTheoryV`).
- **H2 (§3(b), the primer class).** Under the same classes, PrimerTheory asserts the following. For every scene c,
  workshop w at scale s, arch kit J, N ≥ 1 with P^(100A) ≤ N, tensor model of c and mass(critical bundle) ≤ s·L⁴,
  there are Y, Z with Primer(w, J, N, Y, Z), the eleven filed fields. Library: E `Activation/Primer.lean` (`AtEnds`,
  `AtPaths`, `Primer`, `PrimerTheory`); A `Activation/Primer.lean` (`EndMove`, `PrimerTheoryV`).
- **H3 (§4(e)–(f), the pulse class and the quiet pulse).** Under TapeTheory and FlagTheory at universe 1, without
  prices: if the critical bundle of a scene c has mass at most s·L⁴, every pulse Y of c is quiet. Quiet means: there
  is ε : FinEmb(K, p) → ℝ with ε ≥ 0 and mean ε ≤ s·X^10 such that, for every w and a,
  dist(screen_w(route(ripple(w, a))(Y)), screen_w(Y))² ≤ s·P/L^0.1 + ε(w). Hence PulseTheory and PulseTheoryV hold.
  Library: E `Activation/Quiet.lean` (`Quiet`, `PulseTheory`), `Chi/Quiet.lean` (`quiet` and the instance); A the
  same with V.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(o) | scene and site; charge (with G2) and dose; screens; show; markers and replica (with G1); still and uncolored cuts (with G3); canvas; critical bundle; offset (C11); suffix steps and depth flag; operators; dawn and day eyes; duty | per C10 | E `Activation/{Scene, SceneSite}.lean` (`Scene`, `site`, `Tensor`), `Chi/Score.lean` (`mult`, `cash`, `pull`, `charge`, `cut_charge`, `near`), `Chi/Dose.lean` (`cheap_marker`, `cut_dose`, `cash_eq`, `near`, `act_marker`, `fixed`), `Activation/Screen.lean`, `Show.lean` (`embed`, …), `Replica.lean` (`Marker`, `replica`), `Uncolored.lean` (`warp_indic`, `Still`, `Still.nonpos`, `Uncolored`, `inf_sup`, `factor`, `flag`), `Canvas.lean` (`still_recipe`, `uncolored_recipe`), `Critical.lean`, `Offset.lean` (`racks`, `offset`), `Depth.lean`, `Operator.lean` (`Operator`), `Dawn.lean`, `Day.lean` (`honors`, `lo_large`, `day`, `iris_day`), `Duty.lean` (`Valid.paid_mask_le`, `Dose.paid_bound`); A the same files without Replica and Duty |
| T2 | §2(a)–(b) | pulses and ripples; white cuts, the price of the targets, the error of the charge and of the quote on a white cut | lemmas T2, the error T1 | E `Activation/Pulse.lean` (`Pulse`, `ripple`), `Activation/White.lean` (`White`, `Uncolored.white`, `white_unwarp`, `White.error_charge`, `White.error_quote`); A the same |
| T3 | §3(a)–(c) | the activation class (H1); the primer class (H2); bandwidth (i)–(iii) | classes: none; (c) per C10 | E `Activation/{Interface, Primer, Bandwidth}.lean` (`band_le`, `highRows`, `high_low`, `Workshop.high_rank`, `Workshop.band_tilt`); A the same |
| T4 | §4(a)–(f) | opposite marker pairs (i)–(v); walks and samplers; the rebate; the cover and the leakage; quiet flags, the pulse class and the quiet pulse (H3) | per C10 | E `Chi/Pair.lean` (`Duo`, `opp`, `destination`, `conjugate`, `orthos`, `absorb`), `Chi/Walk.lean` (`branch_route`, `path`, `shrink`, `Sampler`), `Chi/Rebate.lean` (`rebate_patch`, `len_sum`, `gap_eq_overlap`, `solvent`, `col`, `leak_ave`), `Chi/Cover.lean` (`dive`, `cover_fixed`, `Sampler.gap_le`, `Sampler.miss`, `rate_flag`, `bar_rate_le`, `shield`, `leakage`), `Activation/Quiet.lean`, `Chi/Quiet.lean`; A the same |

### General statements beside the filed ones (principle 3)

- **G1. The replica principle in a cone** (1.1(g′)).
  - *Setting.* Let X be a CAT(0) metric space with a cone structure and box sum ⊞
    (ContinuousRankLatticesAndFiltrationsPartII 4.1–4.2), f : X → ℝ superadditive under ⊞, and C real with
    f(y) ≤ C·‖y‖ for all y.
  - *Statement.* If x ∈ X has, for every m ≥ 1, points z_1, …, z_m with f(z_i) ≥ f(x) whose left-associated box sum
    has norm at most √m·‖x‖, then f(x) ≤ 0.
  - *Route.* Superadditivity gives m·f(x) ≤ f(z_1 ⊞ ⋯ ⊞ z_m) ≤ C·√m·‖x‖. If C ≤ 0 then f(x) ≤ C·‖x‖ ≤ 0 at once.
    Otherwise, if f(x) > 0, take m > (C·‖x‖/f(x))².
  - *The filed theorem (§1(g)) is a case.* Under a tensor model, the filed induction produces fresh copies z_i =
    act(g_i, x) on blocks of pairwise disjoint sets. They satisfy f(z_i) = f(x) and have length 0, so by the block
    law (TensorizationAndEdgeCollisions 1.2(b)(i)) and ContinuousRankLatticesAndFiltrationsPartII 4.2(a) the norm of
    their sum is exactly √m·‖x‖. The route of (g) becomes: produce the copies, then apply G1.
  - *Source support.* This is the form of M2 Proposition 26.3(2) (p. 564): copies on disjoint marker words whose
    left-associated sum has norm √m·‖V‖ give ⟨V, 1_M⟩ ≤ 0.
  - Not in any roadmap or library (searched, report). Its elementary core is C9(1).
- **G2. The accuracy of the charge for every Gaussian flag and every grid** (1.1(c′)).
  - *Statement.* Let X be a space of flags of rate ρ ≥ 0 under the flag class at any universe. Let x ∈ X with
    displ(0, x) = ρ·N(0, v), v ≥ 0, and let a > 0, mult > 0 and κ = mult·a. Let g be a level system with g.lo = −2κ
    and g.hi = 0. Then
    dist(shift(round_g(shift(dil(mult)(x), −κ)), κ), dil(mult)(x)) ≤ √ρ·mesh(g) + mult·10³·√ρ·v²/a³.
  - *Route.* The filed one, with the parameters kept: the rounding bound of level systems (C3); the identity
    −2κ = mult·(−a) − κ and 0 = mult·a − κ; the clip laws; GaussianFamiliesOfFlags §4(c)(3).
  - *The filed theorem is a case:* ρ = 1, x = f(u, r) with v = log #α/h ≤ L^0.001 (GaussianFamiliesOfFlagsPartIII
    §6(d)(3)), a = P, mult = s·P·L, mesh ≤ s/P². Then s/P² + 10³·s·L^1.002/P² ≤ s/P, since P = X^100 = e^L.
  - It also gives C6: §1(c)–(d) hold for every grid of c.
- **G3. Zeros of a nonpositive supermodular function** (1.1(h′)).
  - *Statement.* In a lattice, let S be closed under ⊓ and ⊔, and let φ be supermodular on S
    (φ(a) + φ(b) ≤ φ(a ⊓ b) + φ(a ⊔ b)) with φ ≤ 0 on S. Then {a ∈ S : φ(a) = 0} is closed under ⊓ and ⊔.
  - *Route.* 0 = φ(a) + φ(b) ≤ φ(a ⊓ b) + φ(a ⊔ b) ≤ 0, and both terms are ≤ 0.
  - *The filed §1(h)(v) is a case:* S = the cuts still on I (by (ii)), φ(X) = pair(show x, 1_X) for each marker x on J.
    φ is supermodular by AS §13(c) and the cut calculus, and φ ≤ 0 by (iii). Intersect over x.
  - Its statement is C9(2).

No other filed statement is a special case of a more general one that the sources support:
- the constants 10^8, 21, 20, 0.1, 0.2, 0.01, s·X^51, s·X^10 and L⁴ are the route's parameters, fixed by the
  consumers;
- the class statements are interfaces whose quantifier order the filing records against M2 (N3), and Part V proves
  them as stated;
- the abelian forms are separate statements (C5).

## Suppliers

**On main.**
- CATZeroSpaces 1.3 (Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, Reshetnyak), the quadruple inequality
  (C4, C11(vi)).
- StandardDistributions 1.10, as a Relation for the eighth Gaussian moment (C11(i)).

**Open roadmap pull requests.**
- ContinuousRankLatticesAndFiltrationsPartII (#7002, merge order 570): 4.1–4.2, with (a) the size of a box sum and
  (b) superadditivity (C11(vi), G1).

**On the board** (bare form, C4), all earlier in the line of supply:
- SwitchActivationAndDetection (Part I, #45539), Part II (#45540) and Part III (#45541): claimed targets.
- PreparationAtComplexPlaces (design #45826): 1.1(b)–(h), 2.2(a), 2.2(c).
- PreparationAtComplexPlacesPartII (design #45823): the gauge in its Conventions.
- PreparationAtComplexPlacesPartIII (design #45451): 1.1(a), (c), (e), 1.2(b)(vi).
- TensorizationAndEdgeCollisions (design #45786): 1.1(a), (d), 1.2(a), (b)(i), (d).
- GaussianFamiliesOfFlags (#46258): §2(c), §4(c)(1), (3).
- GaussianFamiliesOfFlagsPartIII (#46259): §2(c), §3(d)(2), (3), (7), (11), §5(c)(5), §6(d)(3).
- EllipticCurveTorsorPoints (design #43338): 1.1(a).
- EllipticCurveTorsorPointsPartV (design #43348): 1.1(b), 1.2, 1.3(a)–(b).
- AbelianTorsorPointsPartV (design #45465): 1.1.
- AbelianTorsorPointsPartVI (design #45463): 1.2(b), 1.3(a)–(b).

None of them cites this part except under its consumers. Part II names this part as a user of its §1(a). There is no
cycle.

**Named inputs described in words** (C3, exist nowhere): ArithmeticSystemsOnShiftedLattices §§3(a), 9(b), 11(a),
12(c)(iv), 13(c); the roadmap of board systems (models, slots, meters, doses, the tape and price classes, full stages,
the rebate, lo, the gauge's buckets); the unfiled parts of GaussianFamiliesOfFlags (level systems, rounding, fine grids,
Simple, InCap).

**Libraries** (present at the pins, report). They are used through the suppliers above, not cited directly:
- Tau Ceti `TauCeti.Probability.integral_sub_pow_two_mul_gaussianReal`,
  `TauCeti.Probability.centralMoment_id_two_mul_gaussianReal`, `TauCeti.Probability.gaussianPDFReal_le`;
- Mathlib `ProbabilityTheory.gaussianReal`, `Real.exp`, `Real.rpow`, `Int.ceil`, `List.foldl` and `Finset.max'`, the
  last ones for C9.

**Additions.** None. The filing asks no supplier for an addition. Every fact it attributes to another roadmap is stated
there or is a named input (C3, C11).

## Consumers

- SwitchActivationAndDetection Part V (#45543): the scenes, sites, dose, screens, show, uncolored and white cuts,
  critical bundle, offset, depth, operators and eyes (§1(a), (b), (d)–(f), (h)–(n)); the pulse (§2(a)); white cuts
  (§2(b)); the classes (§3(a), (b)); bandwidth (§3(c)); the pulse class and its instance (§4(e), (f)). It proves H1 and
  H2.
- SwitchActivationAndDetection Part VI (#45544): scenes (§1), the nearness of the charge (§1(d)), the activation class
  (§3(a)).
- TateShafarevichFinitenessPartII (#45545): `PulseTheoryV` (§4(f)) as a class argument of its closed term.
- TateShafarevichFiniteness (main), the end goal, through the access classes of Part VI and the period bound of
  TateShafarevichFinitenessPartII.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math
  Release preprint, December 19, 2026 edition, openai/math at commit 25d68c0, `paper.pdf`.
  - Apache-2.0, read from the authors' repository; recorded `author-page`, certified.
  - Machine-written and not refereed, so it serves comparisons only.
  - Locators: Assumption 26.1 (p. 563), Definition 26.2 and Proposition 26.3 with (26.1)–(26.2) (pp. 563–564),
    Lemma 26.5 (p. 566), §26.8 with (26.11)–(26.12) (pp. 577–580).
- **OAI26lib.** The formal library in the same repository, folder `lean/OAI/NumberTheory`, at commit 25d68c0.
  - Apache-2.0; recorded `author-page`, certified, keyed by `ShaFiniteness/Activation/Interface.lean`.
  - The 57 files of Scope were read at the same commit.
  - Cited by file and declaration name.
- No book or paper is cited. No text is missing, and no `needs-references.toml` request was made.

## Risks

- **R1 (suppliers that exist nowhere or only on the board).**
  - AS and the roadmap of board systems are named inputs (C3). The routes of §1(h)(iv)–(vii), §2(b) and §1(c) rest on
    AS's axial law, cut calculus, layer formula and supermodularity, which have no owner yet.
  - The section check will read the board-only suppliers as UNRESOLVED until their designs reach a content pull
    request. That is sequencing: apply the bare form at once (C4).
  - The merge order must place this part after SAD I–III, PreparationAtComplexPlaces I–III,
    TensorizationAndEdgeCollisions I, GaussianFamiliesOfFlags I and III, EllipticCurveTorsorPoints I and V,
    AbelianTorsorPoints V–VI and ContinuousRankLatticesAndFiltrationsPartII (570). It must place it before SAD V, SAD
    VI and TateShafarevichFinitenessPartII.
- **R2 (supplier ids not yet fixed).** SAD I–III and GaussianFamiliesOfFlags I and III have no brief. The design cites
  their filed numbers with filed § as minor id, and follows their briefs' tables when they appear. PreparationAtComplexPlaces
  and TensorizationAndEdgeCollisions briefs fix their ids (minor id = filed §); C4 uses them.
- **R3 (acceptance test).** H1–H3 need flags, tapes, prices, the nonstandard length and switches, far above the pins.
  `Suggested.lean` states only the elementary statements of C9; the headlines stay in prose.
- **R4 (size).** About 26 sections of statements, each with a twin. One statement per twin, with the differences named
  (C5), and the citations of C11 keep the README within reach. Splitting 1.1 by clause is allowed (C1).
- **R5 (the manuscript).** M2 is machine-written and not refereed, so the design compares and does not certify. The
  restated statements rest on the library's closed terms, as filed.
