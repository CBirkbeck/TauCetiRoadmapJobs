Verdict: design
Name: ExtractionOfGaussianFlags
Base: none
Owner: none

# Extraction of Gaussian flags, Part I: powers and matrices over hyperfinite index types, Gaussian hinge moments, vertical arrows, stacks, recipients and ray certificates; the extraction theorem stated; the stackable test stated and proved

This target was filed as board issue #42163. The filed text (`packages/ExtractionOfGaussianFlags/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C9 and the general statements G1–G3 below. The report
(`reports/TARGET-ExtractionOfGaussianFlags.md`) records the searches and the checks.

The most important items:
- **C1.** Twelve other filed targets cite this part by its filed numbers: Parts II–VI of the family,
  VerticalFluxReduction I–III and RestrictionToSynchronizedIntervals I, II, III and VIII. The
  numbers and clause letters stay readable.
- **C4.** The filing uses one word for two objects in several places, inside this part (precision,
  round, lanes, fine, steps, tail, D) and against its suppliers (line and mesh against
  HyperfiniteLengthCategoriesPartIV, receipt against HyperfiniteLengthCategoriesPartVI §8). The
  design gives each object its own name in prose.
- **G1, G2.** The two supplier additions the filing writes (hinge moments of a real random variable;
  determination of a law by its stop-loss transforms of one degree) are general statements and are
  final targets of the supplier roadmaps. The degree-one case of G2 is already stated on main.
- **R1.** Every object of Layers 2–3 rests on board designs not yet written (HyperfiniteLengthCategories
  I–VI, SamplingFromExpandingNets, GlobalAndLocalRegisters). At the pins, `Suggested.lean` can state
  only the standard-level facts (G3); the two headlines become statable when those parts exist.

## Scope

**The family.** ExtractionOfGaussianFlags is a new family of six parts. This target is Part I.

| Part | Roadmap | Target | Subject |
| --- | --- | --- | --- |
| I | ExtractionOfGaussianFlags | #42163 (this) | tools; vertical arrows, stacks, recipients, ray certificates and the statements of the two halves; the extraction theorem stated (§8); the stackable test stated (§9(e)) and proved (§14(e)) |
| II | ExtractionOfGaussianFlagsPartII | #42164 | lists of tight sectors and flag addition, lattice iteration, the vertical channel; proves Writes (its §11) and Carries (its §26(c)) |
| III | ExtractionOfGaussianFlagsPartIII | #42165 | from a failed Poincaré inequality for flags to a raw cube (its §17(c)) |
| IV | ExtractionOfGaussianFlagsPartIV | #42166 | from a raw cube to a located cube; Produces (its §19(b)); the first half, Fields(O, P) (its §20) |
| V | ExtractionOfGaussianFlagsPartV | #42167 | permutation menus, ranks of random 0/1 maps, the calculus of rays |
| VI | ExtractionOfGaussianFlagsPartVI | #42168 | from a located cube to the ray certificate; the second half (its §16(c)); the extraction theorem (its §17) |

The family restates the collection's Lean form of M2 Theorem 13.5 "Extraction of Gaussian flags"
(p. 350), together with a stackable test that M2 does not state. Its two headlines:
- the extraction theorem for Gaussian flags (the solver's statement), stated in §8 here and proved in
  Part VI §17 as the composition of the first half (Part IV §20) with the second half (Part VI §16(c));
  library: proposition Solver in `EllipticRank/Flux/Solver.lean`, closed term solver in
  `EllipticRank/XTR/Main.lean`;
- the stackable test, stated in §9(e) and proved in §14(e) here; library: proposition SheetMusic in
  `EllipticRank/Desk/Score.lean`, template transcript and theorem sheet_music in
  `EllipticRank/XTR/Music.lean`, a closed term with no deep term.

Other roadmaps apply the two headlines only through this part's statements (§§3–9).

**Why `design`.** No roadmap on main, in an open pull request, on the board or in the pinned
libraries owns these objects (report, "Searches"). This is Part I of a new family, so it has no
base. Parts II–VI keep their own targets and, by the board's convention (InterpolationAtRetainedPlaces,
RestrictionSpacesOfStations, SamplingFromExpandingNets), receive the verdict `part-ii` on this part.

**No merge, not a duplicate.** I compared the target by mathematical object and by library file
with every open target and design on the board.
- *ExtractionOfGaussianFlags II–VI* (#42164–#42168) are the later parts. Each cites this part
  (C1) and lists this part's library files under "Located", as Part I's: `XTR/{Vertical, BaseSpec,
  Stack, FirstSpec, Located, Input, Bad, FlagTransfer, Cross}` and `RankCircuits/Leaf/Normal`. They
  restate other files (`XTR/DAG`, `XTR/Transport`, `XTR/Kayak`, `XTR/Reef`, `XTR/Lab`, …).
  Consumers, not second owners.
- *VerticalFluxReduction I–III* (#42191–#42193) apply §8 as a hypothesis of the flux theorem and
  build on §§1, 3–6, 9(a). VerticalFluxReduction I defines integer matrices acting on powers,
  act(A), as matrices of maps of §1(b). It lists `XTR/{Sector, Stack}` and `HX/{Biprod, Matrix}` as
  "taken, and restated in the entries cited", that is here (§§1, 4) and in
  HyperfiniteLengthCategoriesPartVI §14. Consumers.
- *RestrictionToSynchronizedIntervals I, II, III, VIII* (#42327–#42329, #42334) cite §§1, 6, 8, 9,
  10 and 14(e). Part I there restates `RankCircuits/Flags/Extract.lean` (mass floors of a grain),
  a neighbour of §10's files, and cites §10 for cells, rounding and meshes. Consumers.
- *HyperfiniteLengthCategories I–VI, SamplingFromExpandingNets, GlobalAndLocalRegisters,
  MetricPoincareInequalities* (designs) are suppliers. Their triages list this part as a consumer,
  with the numbers it cites. None of them restates a file of this part:
  - HyperfiniteLengthCategoriesPartIII has hyperfinite products with eval, single, block, copi, Σ
    and ⋁, but no powers X^I and no matrices of maps (§1 here).
  - HyperfiniteLengthCategoriesPartIV restates many files of `RankCircuits/Flags` (Grain, Flag,
    Zip, Combine, Line, Lift, Leakage, Frame, Score, Chart, Show, …) but not Cell, Steps, Round or
    Mesh (§10 here).
  - HyperfiniteLengthCategoriesPartVI §7 has the hinge functionals owe and tail of two flags in an
    arena. §2 here has the real Gaussian functions owe(σ, a) and tail(σ, a). These are different
    objects; the (law) clause of §6(a) and the Remark of §6 compare them.
- *ControlledPermutationNetworks* (#42691) owns general gate theory. ExtractionOfGaussianFlagsPartV
  cites it; this part does not.
- *Homonyms* (C4): the "ray of a window" of SimultaneousFeasibilityOfPricesPartII §§9–10; the cubes
  and lanes of ObstructionToMixing; the receipts of SimultaneousArithmeticRealizationPartIV and of
  HyperfiniteLengthCategoriesPartVI §8; the cells of SimultaneousArithmeticRealization and
  RestrictionToSynchronizedIntervalsPartII; the many "prices" of the collection.
- *Libraries.* Neither pinned library has length categories, flags, sectors, ray certificates,
  recipients or templates. Mathlib has `ProbabilityTheory.gaussianReal` with
  `ProbabilityTheory.mgf_gaussianReal`. Tau Ceti has the absolute Gaussian moments
  (`TauCeti.Probability.integral_abs_sub_pow_gaussianReal`) and the layer-cake formula for the
  stop-loss transform (`MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi`).
  Neither has hinge moments, a convex order, or the determination of a law by stop-loss transforms.

**What this part owns.** The fourteen filed sections in three layers, with the filed numbers (C1).
The filed titles use the library's file names (Music, Audition, Tune, Echo). The design names
layers and sections by their mathematics (C7). Recommended titles:

| Layer | § | Recommended title | Status |
| --- | --- | --- | --- |
| 1. Powers and matrices over hyperfinite index types; Gaussian hinge moments | 1 | Powers, disjoint unions and repetitions of index types; matrices of maps between hyperfinite products | T1 |
| | 2 | Gaussian hinge moments and their residues at a scale | T1 |
| 2. Vertical arrows and certificates: the statements of the two headlines | 3 | Submodular bands, vertical arrows and their windows | definitions |
| | 4 | Stacks: objects of subquotients of hyperfinite powers | T1 |
| | 5 | Recipients, equipment, and objects with no expanding net (no port) | definitions |
| | 6 | Ray certificates: lane families of flags with Gaussian squared-hinge statistics; outputs | definitions; (c), (d) T1 |
| | 7 | Located cubes, the three properties of the first half, flag transfer; residue integrals at two scales | definitions; (g) T1 |
| | 8 | The extraction theorem for Gaussian flags (statement) | stated; route Part VI §17 |
| | 9 | Templates, certificate requests, forwarding of cut tables, reading; the statement of the stackable test | definitions |
| 3. Tables of cuts on a fixed grid; the proof of the stackable test | 10 | Flags on a grain: cells, step flags, rounding by picks, uniform meshes | T1 |
| | 11 | A fixed grid; rounding temperatures to a finite key set; encoding a lane family of flags as a table of cuts | T1 |
| | 12 | The penalty of a table: tests of the certificate clauses, their maximum, subadditivity over products | T1 |
| | 13 | Stability of squared hinges under small shifts; a certificate gives a table of nonpositive penalty | T1 |
| | 14 | Hinge statistics from intersection lengths; small penalty gives a certificate; the stackable test | T1 |

**Boundaries.**
- *Not here:* the proof of the extraction theorem. This part states §8 and the statements of the two
  halves (§7(b), (c), (e), (f)); their proofs are Part II §§11, 26(c), Part III §17(c), Part IV
  §§19(b), 20, and Part VI §§16(c), 17.
- *Compared only, not stated:* joint selection of interval witnesses (M2 Theorem 13.17, p. 383;
  filed difference (10)); every manuscript difference (1)–(10).
- *Imported by name and section (Suppliers):* every object of HyperfiniteLengthCategories I–VI;
  clocks, nets, expansion and ports (SamplingFromExpandingNets §§1, 6); depth completeness
  (GlobalAndLocalRegisters §11); Poincaré inequalities (MetricPoincareInequalities §1(a), compared).
- *Owned by suppliers on main, through additions:* A1 (StandardDistributions §1.10) and A2
  (StochasticOrders §4.1).
- *General tools placed here as filed.* §1, §2, §7(g), §10 and §13(a) are general tools of the
  hyperfinite framework, not special to Gaussian extraction. They stay here, as filed: consumers
  outside the family cite them here (C1), and no supplier design restates their files.

### Conventions binding on the design

**C1. Section ids.** Keep §§1–14 and every clause letter, including §7(g)(i)–(ii). New clauses take
the next free letter or a prime. Filed targets that cite this part:

| Target | Ids cited |
| --- | --- |
| ExtractionOfGaussianFlagsPartII (#42164) | §§3–5, 3(a), 3(c), 5(a), 5(b), 7(c), 7(d), 7(e), 8, 9(e), 14(e) |
| ExtractionOfGaussianFlagsPartIII (#42165) | §§4–5, 5(c), 7(f), 8, 9(e), 14(e) |
| ExtractionOfGaussianFlagsPartIV (#42166) | §§4, 4(b), 5(b), 5(c), 7(a), 7(b), 7(f), 8, 9(e), 14(e) |
| ExtractionOfGaussianFlagsPartV (#42167) | §§2, 7(d), 7(g), 7(g)(i), 8, 9(e), 14(e) |
| ExtractionOfGaussianFlagsPartVI (#42168) | §§2, 4–7, 4(b), 5(a), 6, 6(b), 6(c), 6(d), 7(a), 7(c), 7(f), 8, 9(e), 14(e) |
| VerticalFluxReduction (#42191) | §§1, 1(b), 1(c), 1(d), 4(a), 8 |
| VerticalFluxReductionPartII (#42192) | §§1, 1(a), 1(c), 1(d), 8, 9(a) |
| VerticalFluxReductionPartIII (#42193) | §§1, 1(d), 3, 3(a)–(c), 5, 5(a)–(c), 6, 6(b), 8, 9, 9(a) |
| RestrictionToSynchronizedIntervals (#42327) | §§6, 9(b), 10, 10(a)–(d) |
| RestrictionToSynchronizedIntervalsPartII (#42328) | §§9(b), 9(e), 14(e) |
| RestrictionToSynchronizedIntervalsPartIII (#42329) | §§1, 1(a), 1(b) |
| RestrictionToSynchronizedIntervalsPartVIII (#42334) | §§8, 9, 9(c), 9(e), 14(e) |

**C2. Citations of the sources.**
- The manuscripts are cited by printed number and printed page, never by the lines of
  `build/main.tex` that the filing gives. Printed pages equal page positions in both PDFs (I checked
  the running heads):
  - OAI26TSF (M2): §13, p. 348; Definition 13.2 and Definition 13.3, p. 349; Theorem 13.5, p. 350;
    Definition 13.6, p. 351; §13.2, p. 352, with §§13.2.1–13.2.9 on pp. 352–382 (the proof of
    Theorem 13.5 ends on p. 382); Theorem 13.17, p. 383; §7.3 (strict categories, difference (3)),
    p. 130.
  - OAI26BSD (M1): Definition 3.63, p. 87.
- The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by
  line. The filed "Source" ranges are line ranges; the design turns each into its declarations. I
  checked these against the files at the commit (report): `XTR/Vertical` (Band, Tight, Vertical,
  Window, obj, Live), `XTR/BaseSpec` (ledgerD, iterCap, Stack, Recipient, Equipped), `XTR/Input`
  (NoPort), `XTR/Output` (accuracy, certRadius, lanes, Output), `XTR/Cert` (Temp, tempZero,
  indicator, spin, sigma, Cert), `Flux/Solver` (Solver), `XTR/Main` (solver), `Flux/Template`
  (Template), `Desk/Concert` (precision, Concert, Book), `Desk/Score` (receipt, Forwards, Reads,
  SheetMusic), `XTR/Music` (transcript, reads, sheet_music), `RankCircuits/Leaf/Normal` (owe, tail
  and their bounds), `RankCircuits/Leaf/NormalResidue` (howe, htail, rowe, rtail, htail_exp,
  htail_ui, rtail_ui).
- Abbreviations as filed: ER = `lean/OAI/NumberTheory/EllipticRank`, RC =
  `lean/OAI/NumberTheory/RankCircuits`, X = ER/XTR, M = X/Music. Library names are written in plain
  type, so that the gate does not read them as pinned-library names.

**C3. Names that consumers use stay as names.** Recipient, Equipped, NoPort, Stack, Band, Tight,
Vertical, Window, Live, Cert (ray certificate), Output, LocStep, located cube, Produces, Writes,
Carries, Fields, flag transfer, Template, Concert, Book, Forwards, Reads, emit, the solver's
statement, the stackable test, transcript, and the constants ledgerD, iterCap, accuracy,
certRadius, lanes, locPrice, locTier, rowCap, precision, receipt.

**C4. One word, one object.** The design names each object below differently in prose (the library
name stays as the declaration name), and names each supplier homonym once.
- Inside this part:
  - *precision*: an element "at a precision s" (§1(b), HyperfiniteLengthCategoriesPartIII) against
    the constant precision = QS_502900000 (§9(b));
  - *round*: round(X, p) of a flag by a pick (§10(c)) against round(v) of a temperature (§11(b));
  - *lanes*: the constant Slack_690000000 against the lanes of n slots
    (HyperfiniteLengthCategoriesPartVI §13(e)), so that "lanes slots" reads well;
  - *fine*: the penalty maximum fine(X) (§12(a)) against "s fine at d" (§10(c)) and fine points
    (HyperfiniteLengthCategoriesPartVI §10);
  - *steps*: the relation steps of §7(a) against the step flag steps(s, v) of §10(b);
  - *tail*: the real function tail(σ, a) of §2 against tail(X, Y, a) of two flags
    (HyperfiniteLengthCategoriesPartVI §§7, 9);
  - *D*: the leakage D(U, V) (HyperfiniteLengthCategoriesPartIII §7) against the control scale D
    (§3(b)).
- Against suppliers: line(a, r, n) and mesh(a, b, d) of §10(d) against line(a, b) and the mesh
  measure of HyperfiniteLengthCategoriesPartIV §5 and its testable mesh (§9 there); receipt (§9(c))
  against HyperfiniteLengthCategoriesPartVI §8's receipts.

**C5. Statuses.**
- §8 is "stated here; proved in Part VI §17". The README never calls it proved in this part.
- The statements of the halves (§7(b), (c), (e), (f)) are definitions. Their proofs are named with
  their parts (Boundaries).
- §14(e) is T1. No deep term occurs. Its only class argument is receipt ≤ G, stated as a hypothesis.

**C6. The constants.** The Lean closes every comparison of constants by one tactic. The design
writes out each inequality on a route, naming which of the facts (C1)–(C4) of
HyperfiniteLengthCategoriesPartII §14 it uses. I checked all of these (report): the chain
locPrice < precision < accuracy < locTier < receipt; §6(d); §11(a)–(b); §12(a); §13(b)–(c);
§14(c). Each constant is stated once, with its index, in a table in the README's conventions.

**C7. Titles by mathematics.** Layers and sections take the recommended titles above, or others
named by their mathematics. Library words (Music, audition, tune, echo, sheet, pitch, note, key, pad,
trial, queue, hear, report, charge, printed, plays) may stay as the names of the objects they
denote, but never as titles.

**C8. The manuscripts are comparisons.** The filed differences (1)–(10) stay as comparisons with
printed numbers (C2). They are not statements of this roadmap. M2 Theorem 13.17 is not stated.

**C9. The acceptance test.** See R1–R2: `Suggested.lean` states G3 and the other standard-level
forms at the pins, and records the two headlines as not statable until their suppliers exist.

## Final targets

Notation, constants and suppliers' objects as filed. **(H)** marks a headline. Library locators are
files under `lean/OAI/NumberTheory` at commit 25d68c0 (C2).

1. **(H) §8, the extraction theorem for Gaussian flags (statement).** For all scales G, H, length
   categories C at G and E at H with any signatures, objects O of C and recipients P on E: if O has
   no port (§5(c)) and O is equipped for P (§5(b)), then Output(P) (§6(b)). Status: stated here;
   proved in Part VI §17 by a closed term, from Part IV §20 (Fields(O, P) from equipment and no
   port) and Part VI §16(c) (Output(P) from Fields(O, P)). Library: ER/Flux/Solver (Solver),
   ER/XTR/Main (solver). Comparison: M2 Theorem 13.5 (p. 350), Definition 13.6 (p. 351), proof
   §13.2 (pp. 352–382).
2. **(H) §9(e), proved in §14(e), the stackable test.** For every scale G with receipt ≤ G, every
   length category C at G (any signature) and every concert p (§9(b)), some template for C (§9(a))
   reads p (§9(d)). The witness is the template transcript(C, p) of §14(e): tables indexed by Note,
   emit = encode∘decode (§11(c)), penalty(u) = fine(decode u) (§12(a)). Status T1. Library:
   ER/Desk/Score (SheetMusic), X/Music (transcript, reads, sheet_music).
3. **§1(a)–(d)** (T1): for a length category at G and internal types small at G, the power calculus
   of f^I, the matrix calculus (entry(matrix m) = m, matrix(entry f) = f, composition by sums of
   composites), I ⊔ J and Reps(k) with their cardinalities and sums, and the seven isomorphisms of
   powers of (d), each legal with its evaluation formulas.
4. **§2(a)–(c)** (T1): the bounds, 1-Lipschitz property, homogeneity, value at σ = 0 and exponential
   bound of howe, htail on ℝˢ; their residues rowe, rtail at a scale g, legal, with the g-tiny
   comparison; the smallness statement htail(σ, −a) ≺ b for b > 0, σ ≼ b, a ≥ 0, b ≺ a, and its
   residue form.
5. **§3(a)–(c), §5(a)–(c)** (definitions): bands, tight sectors, vertical arrows at a control
   scale, windows, live subobjects; recipients, equipment, no port.
6. **§4(a)–(b)** (T1): sectors realising injections and surjections; the class of stacks of O is
   closed under subobjects, quotients, isomorphisms, sector objects, powers W^J and products of
   sector objects over J small at ledgerD and at G.
7. **§6(a)–(b)** (definitions), **§6(c)–(d)** (T1): ray certificates and Output(P); the bounds on
   σ(v, w), its moderateness and its stability under =ₐ_v(A) changes; testability of the type of
   lanes when |I|ₕ is accuracy-moderate.
8. **§7(a)–(f)** (definitions), **§7(g)(i)–(ii)** (T1): LocStep, located cubes, Produces, Writes,
   flag transfer with apart and bad, Carries, Fields; the two comparisons of residue integrals at
   two scales.
9. **§9(a)–(d)** (definitions): templates, concerts and books, forwarding, reading.
10. **§10(a)–(d)** (T1): cells of a grain with their masses; integrals and cross over cells; step
    flags; picks, snapping and rounding with the minimising pick; meshes, lines and uniform grains.
11. **§11(a)–(c)** (T1): the grid and its mesh; Key, note, find with the rounding bounds; testability
    of Key, Pad and of types of cardinality exp(x) for receipt-moderate x; decode and encode with
    decode(encode X) = X.
12. **§12(a)–(b)** (T1): permitted trials, ideal, hear, report, defect, charge and fine, all legal,
    with the maximum property; put and its additivity, fine(decode put(e, u)) ≤ Σ_i fine(decode u_i).
13. **§13(a)–(d)** (T1): the perturbation bound |tail(X, Y, a)² − tail(X′, Y′, b)²| ≤ 40·S·Δ·μ in
    an arena; closeness and its effect on hear; printed certificates have nonpositive charges; the
    lift.
14. **§14(a)–(d)** (T1): hear as a sum of price tags times portions; agreement of report through
    receipt for sheets with agreeing intersection statistics; plays ⇒ book; reading.

**General statements (item 3 of the brief).**
- **G1 = addition A1** (final target of StandardDistributions §1.10): hinge moments
  h_p(σ, a) = (E max(σX + a, 0)^p)^(1/p) of a real random variable X with E|X|^p < ∞, 1 ≤ p < ∞:
  nonnegativity, positive homogeneity, subadditivity, monotonicity in a, the value at σ = 0, the
  bounds |σ|·‖X‖_p + |a| and the Lipschitz bound, h_1 ≤ h_p, the exponential bound, and the
  Gaussian values (p = 1, 2) that §2(a) transfers. §2(a) is its case X ~ gaussianReal 0 1,
  p ∈ {1, 2}, read in ℝˢ.
- **G2 = addition A2** (final target of StochasticOrders §4.1): for n ≥ 1 and laws μ, ν on ℝ with
  finite n-th moments, equal stop-loss transforms of degree n, ∫max(x − t, 0)^n dμ = ∫max(x − t, 0)^n dν
  for every t, imply μ = ν. The case n = 1 is already stated (Suppliers). Used only by the Remark of
  §6, on no route.
- **G3** (final targets of this part, statable at the pins): the standard forms behind §2, the real
  functions owe(σ, a) = ∫max(σx + a, 0)dγ and tail(σ, a) = (∫max(σx + a, 0)²dγ)^(1/2), γ = gaussianReal 0 1,
  with 0 ≤ owe ≤ tail ≤ |σ| + |a|, 1-Lipschitz in (σ, a) for |σ − τ| + |a − b|, positively homogeneous,
  owe(0, a) = tail(0, a) = max(a, 0), tail(σ, a) ≤ exp(a + σ²), and for b > 0 the bound
  tail(σ, −a) ≤ b·exp(−a/b + (σ/b)²), from which §2(c) follows by transfer. If A1 is taken, G3 is
  its Gaussian case, cited from there and not restated.

## Suppliers

**On the board (designs; not yet in the merge order; this part follows all of them).** I checked
every cited section head in each filed text.
- HyperfiniteLengthCategories (#42849): §§4–12 (internal types and maps, ★ and transfer, ℕˢ, ℤˢ, ℝˢ,
  |A|ₕ, [n], testable types, legal families and legal selection).
- HyperfiniteLengthCategoriesPartII (#42868): §§1–2, 6–8, 10–12, 14. §14 holds Q_i, QS_i, Slack_i,
  SlackS_i, Cloud_i with the facts (C1)–(C4), the horizon at K = 510000000, and internal permutations.
- HyperfiniteLengthCategoriesPartIII (#42875): §§4, 7, 9, 12–17.
- HyperfiniteLengthCategoriesPartIV (#42876): §§1–9 (grains, flags, cut maps, shift and moves,
  integrals, cross and lift, frames and the joint frame).
- HyperfiniteLengthCategoriesPartVI (#42895): §§1–2, 5, 7, 9–14. §13(d)–(e) holds excess, flatness,
  bits, packets, tapes, lanes, menus, sew, align, relay, preserves and pure; §14 holds sectors with
  obj, up, through.
- SamplingFromExpandingNets (#42916): §1 (clocks), §6 (nets, expansion, Port(c, V)).
- GlobalAndLocalRegisters (#42955): §11 (depth completeness at D).
- MetricPoincareInequalities (#42700): §1(a), a comparison for §5(c) only.

**On main.**
- StandardDistributions §1.10, with addition A1.
- StochasticOrders §4.1, with addition A2.
- MeansMajorizationAndDiscreteInequalities §6.1: the degree-one case of A2 (Order properties:
  antisymmetry, "the stop-loss transform determines the law").

**Additions** (searched as the report records; each states what is new).
- **A1. To StandardDistributions §1.10, "Hinge moments of a real random variable".** The whole
  general statement is the addition (G1). §1.10 states the absolute Gaussian moments, which give
  ‖X‖_1 = √(2/π) (`TauCeti.Probability.integral_abs_sub_pow_gaussianReal`); Mathlib gives ‖X‖_2 = 1
  (`ProbabilityTheory.variance_id_gaussianReal`) and E e^(2σX) = e^(2σ²)
  (`ProbabilityTheory.mgf_gaussianReal`). These are cited in A1, not restated. No roadmap on main,
  in an open pull request or on the board states hinge moments, and neither library has them. The
  filed route is checked: Minkowski for subadditivity, `MeasureTheory.eLpNorm_add_le`; Hölder for
  h_1 ≤ h_p, `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le`; max(y, 0) ≤ e^y for the exponential
  bound. *Placement:* the general clauses concern every real random variable, and at σ = 1,
  a = −t, h_p^p is the degree-p stop-loss transform of A2. The two additions cross-reference each
  other.
- **A2. To StochasticOrders §4.1, "Determination by stop-loss transforms of a higher degree".** The
  statement for n ≥ 2 is the addition (G2). The degree-one case is stated, as a prose target, in
  StochasticOrders §4.1 (antisymmetry on integrable laws, with the stop-loss form
  `increasingConvexOrderLE_iff_stopLoss`) and in MeansMajorizationAndDiscreteInequalities §6.1;
  A2 cites it. The filed route is checked: Φ_k′ = −k·Φ_(k−1) by dominated convergence, descending
  to degree one. A second route avoids the order: Tau Ceti's layer-cake formula for the stop-loss
  transform gives equal tail functions a.e., hence equal laws. *Coordination:*
  HyperfiniteLengthCategoriesPartVI asks StochasticOrders §4.1 for a different addition (stop-loss
  comparison on a half-line or a window). The two are separate clauses of one section. Neither
  blocks this part: A2 is on no route.

**Mathlib names the routes cite** (each checked at the pin): `CategoryTheory.Limits.biproduct.matrix`,
`biproduct.components`, `biproduct.matrix_components`, `biproduct.components_matrix` (comparison
for §1); `Fintype.sum_sum_type` and `Finset.sum_sigma` (the additive forms of `Fintype.prod_sum_type`
and `Finset.prod_sigma`; §1(c)); `Finite.exists_max` (§6(c)); `ProbabilityTheory.gaussianReal`,
`ProbabilityTheory.mgf_gaussianReal`, `ProbabilityTheory.variance_id_gaussianReal` (§2, A1).

## Consumers

- **ExtractionOfGaussianFlags II–VI** (#42164–#42168): the later parts (C1).
- **VerticalFluxReduction I–III** (#42191–#42193): the vertical flux reduction takes §8 as one of
  its two inputs; it also uses §§1, 3–6, 9(a).
- **RestrictionToSynchronizedIntervals I, II, III, VIII** (#42327–#42329, #42334): the arrangement
  takes the stackable test (§§9(e), 14(e)) as a hypothesis; Part I there uses §§6, 9(b), 10, and
  Part III there uses §1.
- **Through them, the end goals the filing names:** TateShafarevichFiniteness (main),
  RankAndOrderOfVanishing (#7620) and ZerosOfEllipticLFunctions (#7622). The filing says their
  formal proofs feed this roadmap's two results into one refinement step.
- **Through A1 and A2:** any later user of hinge moments or stop-loss transforms.

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition (M2) | §13 (p. 348); Definitions 13.2, 13.3 (p. 349); Theorem 13.5 (p. 350); Definition 13.6 (p. 351); §13.2 (pp. 352–382); Theorem 13.17 (p. 383); §7.3 (p. 130) | openai/math at commit 25d68c0, `paper.pdf`; the authors' repository, Apache-2.0; `author-page`, certified |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, preprint, December 19, 2026 edition (M1) | Definition 3.63 (p. 87) | same repository and commit; `author-page`, certified |
| OAI26lib | OpenAI, formal library accompanying the preprints, `lean/OAI` | files of C2, by declaration | same repository and commit; `author-page`, certified |

Both manuscripts are machine-written and not refereed. The library is consulted as text; nothing
was built. No text is missing: `needs-references.toml` is not written. The standard facts of A1 and
A2 (Minkowski, Hölder, dominated convergence) need no further source.

## Risks

- **R1. Foundations far above the library.** Every object of Layers 2–3 is defined in
  HyperfiniteLengthCategories I–VI, SamplingFromExpandingNets and GlobalAndLocalRegisters. These are
  open board designs, none written and none in the merge order. This part can be designed now
  against their filed numbers, but it merges only after them. If one of them renumbers, the design
  follows the supplier's table from filed ids to its sections.
- **R2. The acceptance test.** Length categories, flags, R_g, legality and sectors are in neither
  pinned library. At the pins, `Suggested.lean` can state G3, together with the standard forms of
  §6(c), the mesh arithmetic of §10(d) and the rounding arithmetic of §11(b), over ℝ and finite
  types. It uses no sorry'd data and no `set_option`. The two headlines (§8, §14(e)) are recorded
  as not statable until their suppliers exist, as the supplier parts record theirs.
- **R3. Additions.** A1 and A2 go to roadmaps on main through the board's additions mechanism. A2
  blocks nothing. If A1 is not taken, §2's real facts are proved in this part, as the library's
  `RankCircuits/Leaf/Normal` proves them, and G3 stays a final target here.
- **R4. Unrefereed source.** Everything rests on a machine-written manuscript and library. Triage
  checked by hand the definitions of §§3, 5, 6, 9 against the library files, the statements of
  §§2, 6(c)–(d), 10(d), 11(a)–(b), the route of A1 and A2, and every constant comparison of C6
  (report, "Checks"). It found no mathematical error. It found the homonyms of C4 and the
  build/main.tex locators replaced in C2.
- **R5. Size and hidden arithmetic.** Fourteen sections. Layer 3 is a complete proof whose
  comparisons of constants the Lean hides in one tactic. The design writes each out (C6).
