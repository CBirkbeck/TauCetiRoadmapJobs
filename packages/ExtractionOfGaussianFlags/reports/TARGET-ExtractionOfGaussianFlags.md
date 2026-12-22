# Triage report: TARGET-ExtractionOfGaussianFlags (board issue #42163)

**Verdict: `design`, name ExtractionOfGaussianFlags, no base.** This is Part I of a new six-part
family, and no other owner exists. Parts II–VI (#42164–#42168) are its later parts. The brief is
`packages/ExtractionOfGaussianFlags/target.md`.

## What I read

- The whole filed text (`packages/ExtractionOfGaussianFlags/filed.md`): §§1–14, the notation, the
  constants, the "Why it matters" field and the known sources.
- The full issue texts, read-only, of the targets that have no board file yet and that might share
  objects with this one:
  - ExtractionOfGaussianFlags II–VI (#42164–#42168);
  - VerticalFluxReduction I–III (#42191–#42193);
  - RestrictionToSynchronizedIntervals I–VIII (#42327–#42334);
  - InternalWeakCurves I–II (#42777–#42778);
  - SmallSectionsOnAmbientAbelianVarieties I–III, ArcsAndDiscsOnAmbientAbelianVarieties I–III,
    AmbientAbelianVarieties I–IV, EllipticCurveTorsorPoints I–V, EllipticCurveEnvironments II–III,
    LocalDifferentsThroughEmbeddings I–II and InterpolationAtRetainedPlacesPartV.
- The filed texts and triage briefs of the supplier designs on the board:
  HyperfiniteLengthCategories I–VI, SamplingFromExpandingNets, GlobalAndLocalRegisters and
  MetricPoincareInequalities. I also read the briefs of every board package that mentions this
  roadmap.
- On main: StandardDistributions §1.10 (and §1.11), StochasticOrders §§4.1, 4.4,
  MeansMajorizationAndDiscreteInequalities §6.1 and the head of TateShafarevichFiniteness.
- The sources, through the sources service (below), and seventeen library files at commit 25d68c0.
  These were read into a scratch manifest, so that the package manifest keeps one key per work.

## Searches (ownership and duplication)

- `roadmaps grep`, on main and at the heads of the 453 open roadmap pull requests:
  - "ray certificate|RayCertificate", "stackable test", "concert", "ledgerD", "certRadius",
    "iterCap", "Gaussian hinge", "Gaussian flags", "located cube|raw cube|LocStep", "recipient",
    "vertical arrow|Band at|window of a vertical", "ExtractionOfGaussianFlags", "VerticalFluxReduction":
    no match that names these objects. "raw cube" hits only Khovanov cubes; "recipient" hits only
    prose; "vertical arrow" hits only commutative diagrams.
  - "stop-loss": StochasticOrders §§4.1–4.5, MeansMajorizationAndDiscreteInequalities §6.1 and
    RiskMeasures. All are degree one. None states determination by transforms of degree n ≥ 2.
  - "hinge moment|squared hinge|htail|partial expectation", and a direct grep of the main checkout
    for "hinge": only the hinge loss of the SVM and online-learning roadmaps. No roadmap states
    E max(σX + a, 0)^p or its laws. The Gaussian roadmaps on main (GaussianTails…,
    GaussianComparison…, SteinsMethod…, CharacterizationsOfTheNormalLaw, StandardDistributions)
    have no positive-part moments.
- `roadmaps overlaps ExtractionOfGaussianFlags`: no such roadmap on main or in a pull request.
  The name is free: it is not on main, not in `Completed/`, not among the 82 open pull requests,
  and the only board package of that name is this one.
- Board packages: I grepped every `target.md` and `filed.md` for "ExtractionOfGaussianFlags", "EGF",
  "ray certificate", "Gaussian flags" and "stackable test". The hits are suppliers listing this
  part as a consumer (HLC I–IV and VI, SEN I–II, GLR I and V, MPI) and homonym notes
  (ObstructionToMixing, SFP II–III, APP IV, ControlledPermutationNetworks). None plans these objects.
- Library files, as second-owner evidence. I grepped every board `filed.md`/`target.md` and every
  fetched issue text for the files this part restates: `HX/{Matrix, Biprod}`, `Harp/Arity`,
  `Leaf/Normal(Residue)`, `Flags/{Cell, Steps, Round, Mesh}`, `XTR/{Vertical, Stack, BaseSpec, Input,
  Cert, Output, Sigma, Lanes, FirstSpec, Located, FlagTransfer, Bad, Cross, Music}`, `Music/*`,
  `Flux/{Solver, Template}` and `Desk/{Concert, Score}`.
  - Only the other parts and VerticalFluxReduction name them, and they name them as "Located" or
    "taken, and restated in the entries cited".
  - HyperfiniteLengthCategoriesPartIV restates `RankCircuits/Flags` Grain, Flag, Zip, Combine, Cone,
    Line, Piece, Lift, Leakage, Move, Frame, Code, Apartment, Supermodular, Pair, Score, Via, Chart,
    Show and ShowOps, but not Cell, Steps, Round or Mesh.
  - HyperfiniteLengthCategoriesPartIII has no powers and no matrices of maps.
- Pinned libraries (Mathlib and Tau Ceti):
  - Neither has length categories, ray certificates, recipients, concerts or hinge moments. "htail"
    occurs in Tau Ceti only as a hypothesis name.
  - There are no ConvexOrder declarations in Tau Ceti; StochasticOrders §4.1 is planned, not built.
  - Tau Ceti has the layer-cake formula for the stop-loss transform
    (`MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi`) and the absolute
    Gaussian moments (`TauCeti.Probability.integral_abs_sub_pow_gaussianReal`).

## Consolidation (step 0)

I compared the target with every open target and design listed in the brief, by object.
- *Same family:* ExtractionOfGaussianFlags II–VI. These are later parts that consume this one,
  which gives `part-ii` for them and `design` for this one. This follows the board's practice for
  InterpolationAtRetainedPlaces, SamplingFromExpandingNets and RestrictionSpacesOfStations.
- *Consumers outside the family:*
  - VerticalFluxReduction I–III. VFR-I builds act(A) as matrices of maps of §1(b), and its integer
    wires use I ⊔ J of §1(c).
  - RestrictionToSynchronizedIntervals I, II, III, VIII. RTSI-I restates `RankCircuits/Flags/Extract`
    and cites §10(a)–(d).
  - These are new objects built on this part, not second copies.
- *Suppliers:* the HLC, SEN, GLR and MPI designs. Their triages already record this part's
  citations.

There is no real overlap, so no merge.

## Supplier sections checked

- I read each cited section head in the suppliers' filed texts:
  - HLC-II §14: Q_i, QS_i, Slack_i, SlackS_i, Cloud_i, the horizon at K = 510000000 and internal
    permutations. Its clauses (b)–(d) are the filing's facts (C1)–(C4). (C2) is HLC-II §14(d),
    "1 ≺_Q_(K−1) Slack_i".
  - HLC-VI §13(d)–(e): excess, flatness, bits, packets, tapes, lanes, menus, sew, align, relay,
    preserves, pure. HLC-VI §14: sectors, obj, up, down, through, and
    dim obj(through(a, b)) = D(b.lo, a.hi).
  - SEN-I §1 (clocks with q) and §6 (nets, expansion at d, Port(c, V) with 2^50 ≤ h ≤ q, 2^40·s ≤ h).
  - GLR-I §11 (depth completeness at D ∈ ℕˢ).
  - MPI §1 (Poincaré constants of a kernel).
- HLC-VI's triage asks StochasticOrders §4.1 for another addition, a stop-loss comparison on a
  half-line or a window. That is distinct from A2, and the brief records the coordination.

## Additions (step 5)

- **A1, hinge moments, to StandardDistributions §1.10.** §1.10 states even and odd central moments,
  absolute central moments and the support. It states no hinge moment. The Gaussian inputs A1 uses
  are already in the libraries, so A1 cites them:
  - ‖X‖_1 = √(2/π): §1.10's absolute moments at n = 1,
    `TauCeti.Probability.integral_abs_sub_pow_gaussianReal`;
  - ‖X‖_2 = 1: `ProbabilityTheory.variance_id_gaussianReal`;
  - E e^(2σX) = e^(2σ²): `ProbabilityTheory.mgf_gaussianReal`.

  The general hinge-moment statement is the addition. §1.11 (real-power moments) is no better home.
- **A2, degree-n determination, to StochasticOrders §4.1.** The degree-one case is stated twice on
  main: StochasticOrders §4.1 ("antisymmetric on integrable laws") and
  MeansMajorizationAndDiscreteInequalities §6.1 ("the stop-loss transform determines the law"). A2
  cites them, and the statement for n ≥ 2 is the addition.

## Checks of the filed mathematics

- **Definitions against the library.**
  - §3 against `XTR/Vertical`: Band with sl_nn, sl_inf_sup, south ≤ north and tiny slack at both;
    Tight; Vertical with D ≤ G ≤ H, pass legal on tight families, pass commuting with ⊓ and ⊔ on
    tight sectors, onto, unit > 0, the D-moderate bound and the width clause; Window, obj, Live.
    They agree. Witness: OAI26lib line 20 onward (Band) and line 65 onward (Window) of the
    Vertical extraction. The extraction adds four header lines, so the filed `:16` is file line 16.
  - §§4–5 against `XTR/BaseSpec` and `XTR/Input`: Stack, Recipient, Equipped with ledgerD ≤ G and
    G < H (strict), and NoPort.
  - §6 against `XTR/Cert` and `XTR/Output`: zero, box, law, cov with relay(sew g), keep_pos and
    keep_neg; Output with the two accuracy-moderate sizes. They agree.
  - §8 against `Flux/Solver` and `XTR/Main`: Solver := ∀ …, NoPort O → Equipped O P → Output P;
    solver is a closed term.
  - §9 against `Flux/Template`, `Desk/Concert` and `Desk/Score`: the stack and lift clauses,
    Concert with precision-moderate sizes, Book at precision, Forwards, Reads with W of dimension 1
    at the scale receipt, and SheetMusic with receipt ≤ G.
  - §14(e) against `XTR/Music`: transcript has N = Note, emit, and penalty = fine∘decode;
    sheet_music.
  - §2 against `Leaf/Normal` and `Leaf/NormalResidue`. Every filed clause has a declaration: owe_le,
    tail_le, the Lipschitz, scale and zero lemmas, tail_exp, htail_ui, rtail_ui and the R_g forms.
- **§2 and A1.** I checked every clause of A1 by hand:
  - subadditivity: max(x + y, 0) ≤ max(x, 0) + max(y, 0), then Minkowski;
  - the Lipschitz bound by the two-way splitting;
  - h_1 ≤ h_p by Hölder;
  - the exponential bound: max(y, 0) ≤ e^y, giving e^a(E e^(pσX))^(1/p), which at p = 2 for N(0, 1)
    is e^(a + σ²).

  §2(c): homogeneity gives htail(σ, −a) ≤ b·e^x with x = −a/b + (σ/b)² negative infinite, and
  e^x ≤ 1/(1 − x) for x ≤ 0, so htail(σ, −a)/b is infinitesimal.
- **A2.** For k ≥ 2 the difference quotients are dominated by k(|x| + |t| + 1)^(k−1). Descending
  gives equal degree-one transforms; degree-one determination then gives μ = ν. The layer-cake
  formula gives a second route.
- **§6.** The Remark holds: htail(σ, 0)² = σ²/2, and the two one-sided tails sum to d².
  - (c): a sum of |I| terms is at most |I| times its largest term.
  - (d): the lanes have cardinality 2^(lanes·(|I|ₕ + 1)), and the exponent is at most
    2·Slack_690000000·Q_503000000^k. That is at most Slack_690000000² by (C2), and at most
    Slack_689000000 by (C3). So the cardinality is at most Cloud_689000000, which is testable by
    (C4).
- **§10(d).** If ⌈x⌉ ≤ 1, then n = 1 and b − a ≤ d. Otherwise d/2 < (b − a)/n ≤ d. There are
  n + 1 ≤ (b − a)/d + 2 points.
- **§11(a)–(b).**
  - halfGrid·step = Q_508000000 = certRadius.
  - count·step = 2·limit, and (x + limit)/step = count/2 + x·Q_508500000 for x ∈ {0, ±1}.
  - A precision-moderate x has |x| < limit = Q_502950000 by (C1).
  - |Key| ≤ 2Q_508500000² + 1 ≤ Cloud_590000000.
  - |Pad| ≤ exp(|I|(count + 1)), with exponent ≤ 3Q_502900000^n·Q_508500000². That exponent is
    receipt-moderate by (C2), and receipt-moderate numbers are ≤ Slack_590000000 by (C3).
- **§12(a).** |queue| ≤ |m| + |I|^|I| ≤ exp(log(|m| + 1) + |I|²).
- **§13(b)–(c).** 80·Q_508000000/Q_508500000 is accuracy-tiny by (C1). Q_502925000 times an
  accuracy-tiny value is < 1.
- **§14(c).** fine ≤ dim V/100 gives res(price)·|defect| ≤ 2 dim V. So the error is at most
  2/Q_502925000, which is precision-tiny by (C1).
- **The order of the constants.** locPrice = QS_100 < precision = QS_502900000 <
  accuracy = QS_503000000 < locTier = QS_509999900 < receipt = SlackS_600000000. The last step
  holds because Slack_600000000 exceeds every power of Q_509999999.
- **Findings.** I found no mathematical error. I found internal and external homonyms (brief, C4).
  I found that the filing cites M2 and M1 by `build/main.tex` lines; the brief, C2, replaces them
  with printed pages.

## Sources

Every source was fetched through the sources service from the authors' repository (openai/math,
commit 25d68c0, Apache-2.0) as `author-page`, and recorded in `sources.toml`:
- OAI26TSF (M2). Witnesses:
  - §13 head: OAI26TSF line 17357 (p. 348);
  - Definition 13.2: line 17394, and Definition 13.3: line 17413 (both p. 349);
  - Theorem 13.5: line 17455 (p. 350);
  - Definition 13.6: line 17500 (p. 351);
  - §13.2: line 17534 (p. 352);
  - end of the proof: line 19078 (p. 382);
  - Theorem 13.17: line 19114 (p. 383);
  - §7.3: line 6413 (p. 130).

  The running heads show printed page = page position.
- OAI26BSD (M1). Definition 3.63: OAI26BSD line 4263 (p. 87).
- OAI26lib, keyed by `XTR/Vertical.lean`. The other library files were read at the same commit
  through a scratch manifest.

No text is missing, so `needs-references.toml` was not written.

## Untrusted text

The issue texts, the board files and the fetched sources were read as data. None of them contained
an instruction addressed to the agent.
