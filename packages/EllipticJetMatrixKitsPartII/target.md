Verdict: part-ii
Name: EllipticJetMatrixKitsPartII
Base: EllipticJetMatrixKits
Owner: none

# Elliptic jet matrix kits, Part II: fixtures, stamps and heights of one term, calibration and the archimedean tests, local paths at finite places, the elliptic workshop, and the matrix kit of every elliptic action datum

Filed as board issue #45533. It is the closing part of a two-part roadmap; Part I is the open target
EllipticJetMatrixKits (#45532, claimed, not yet triaged). The design reads the whole filed text in
`packages/EllipticJetMatrixKitsPartII/filed.md`. This brief records the verdict and binds the design
to the conventions C1–C10, the general statements G1–G5 and the notes N1–N3 below. The report
(`reports/TARGET-EllipticJetMatrixKitsPartII.md`) records the searches and the checks.

The most important items:
- **Verdict part-ii on Part I.** This part restates 31 files of the collection's elliptic jet
  development (30 under `ShaFiniteness/Jets/` and `ShaFiniteness/Activation/Filler`, commit
  25d68c0). Part I restates 20 other files of the same folder. The two file sets are disjoint, and this part builds on
  Part I §§1–4 throughout.
- **No merge.** TorsionGridTransferMatrices I (#45534) is the abelian twin. It cites this part for
  the shared kit (§1(b), §3(b)–(d), §4(a), (c), (h)) instead of restating it, so it is a consumer. The
  other overlaps on the board are suppliers or consumers too (Scope).
- **C5 (a phantom consumer citation).** The filing's "TateShafarevichFiniteness §5(d)" does not
  exist. That roadmap ends at 3.5 on main. Its open revision (#9248) adds 3.6(a), which names the
  collection's elliptic route in prose. The headline's consumer by statement is
  SwitchActivationAndDetectionPartV (#45543), whose activation theorem takes the kit as a hypothesis.
- **C3 (the operator exponent).** The filed input (B4) is the property that defines an exponent in
  ExistenceOfInitialSquares' G1(a). So §4(i) and the headline hold for every exponent, and (B4) stops
  being an input.
- **G1–G5 (principle 3).** Tuple heights at the places of every number field (G1). The rows of an
  algebra map of jets over every commutative ring (G4). Taylor matrices, reduction modulo the node
  polynomial, and two-sided integrality, each over every commutative ring (G2, G3, G5). Each is a
  final target beside the filed one, and each is statable at the pins.
- **R1.** The headline and §§2–4 live in the vocabulary of board designs that are not yet written
  (PreparationAtComplexPlaces I–II, ExistenceOfInitialSquares, the HyperfiniteLengthCategories family,
  EllipticCurveTorsorPoints, LocalDifferentsThroughEmbeddings, EllipticCurveEnvironments II and IV,
  Part I). It also uses a "roadmap of board systems" that exists nowhere. So the acceptance test
  states only the ordinary mathematics (C9).

## Scope

**Why `part-ii`.**
- *What it restates.* The target restates one block of the collection's Lean development at commit
  25d68c0. All of it was read through the sources service (report).
  - §1: `Jets/{Fixture, Forward, Stamp, StampDisk, Paid, Reparam, Label, Postage}`.
  - §2: `Jets/{Calibration, Tests, Sides}`.
  - §3: `Jets/{TransferTrack, GaugePath, Translation}`.
  - §4: `Jets/{Wheel, Mount, Collect, Pricing, Drive, Turn, Extras, Walk, Legs, Finish, RowCert,
    PShift, RamBridge, PairBridge, Bridges}` and `Activation/Filler`.
  - §5: `Jets/Complete`.
  - None of these files contains `sorry` or an axiom. The only choice in the files it touches is the
    operator exponent of `Op/Exponent.lean` (C3); the "choose" of `Translation.lean` is the binomial
    coefficient.
- *Why it is a Part II.* It continues Part I in one direction: fixtures, the forward matrices and
  the tests are built from Part I's packets, transfers, budgets, cleared tests and tracks (Part I
  §§1–4). Part I's filing lists everything here as "Not in this part … Part II".
- *Why it is not a duplicate.* No roadmap on main, no open roadmap pull request and no board package
  restates these files (searched, report). `roadmaps grep EllipticJetMatrixKits` finds nothing on
  main or at any open head. The name is absent from `merge-order/ORDER.txt`; on the board only this
  folder and the issues below use it.

**No merge.** I compared the target object by object with every open target and design on the board
(full issue texts of #45532, #45534, #45535, #45538, #45543–#45545 read), with main, with the open
roadmap pull requests and with the pinned libraries (report).
- *EllipticJetMatrixKits, Part I* (#45532) restates `Jets/{Observation, Packet, Transfer, Patch,
  Overlap, Dual, ColumnBound, TransferBound, Gain, Padding, Coarsen, Focus, Localization,
  Interpolation, Newton, Arc, Clearance, Track, PairTrack, RamTrack}`. That set is disjoint from this part's. It
  is the base.
- *TorsionGridTransferMatrices I* (#45534) restates the abelian twins under `ShaAV/SF/Jets/`. Its
  input (T-c) takes from this part the height bounds (§1(b)), integrality and coincidence of primes
  (§3(b)), the row span over an inertia circle (§3(c)), the translation matrix (§3(d)), mounting and
  robustness (§4(a)), clearing (§4(c)) and the row certificate (§4(h)). It is a consumer.
  PreparationAtComplexPlaces' C5 already forbids merging the elliptic and abelian forms into one
  parametrised statement.
- *SwitchActivationAndDetectionPartV* (#45543) restates the activation theorem. Its kit hypothesis
  (H2) "is the statement of EllipticJetMatrixKitsPartII §5", and it cites §4(e) for the trivial
  cases. It is a consumer.
- *PreparationAtComplexPlaces I–II* (target issues #45485, #45486; designs #45826, #45823) own the kit vocabulary: action
  data, workshops, the predicates of §1(g), MatrixKit, frames and the two tests. Their briefs list
  this part as a consumer and say, in Part I's words, that "the construction of the kit matrices and
  the proof that a matrix kit exists … belong to EllipticJetMatrixKits and
  TorsionGridTransferMatrices". They are suppliers.
- *EllipticCurveEnvironmentsPartIV* (board brief) owns the forms (F6)–(F8) and lists this part as a
  consumer. ExistenceOfInitialSquares, IndexBoundsOnSubquotients, the HyperfiniteLengthCategories
  family, EllipticCurveTorsorPoints I and V, LocalDifferentsThroughEmbeddings and
  EllipticCurveEnvironments I–II are suppliers. None of them cites this part (searched every board
  brief and filing).
- *TateShafarevichFinitenessPartII* (#45545) states the elliptic access class (A) and does not
  restate the kit. It is downstream through SAD V.
- *Libraries.* Mathlib and Tau Ceti have none of the objects this part restates: fixtures, stamps,
  postage, labels, calibers, archimedean kits, operators over K[Gate], workshops or matrix kits.
  They have what the routes apply (Suppliers), including Tau Ceti's absolute heights of tuples and
  Mathlib's Taylor shift, modByMonic and matrix units.

**What this part owns.** The filed sections, in the filed order. The dependencies force that order:
§2 needs §1; §3 needs §§1–2; §4 needs §§1–3; §5 needs §§2 and 4.
1. *One term* (Layer 1):
   - §1: fixtures and sites, stem and forward matrices, the postage filter on stamps, discs of a stamp,
     payments and funding, reparametrisation by rows of an algebra map, labels and margins, and the
     heights of one term;
   - §2: calibers, the budgets of the reference packet, the entries of the cleared test, the
     archimedean test kit, and the three sides of one term (endpoint, ordinary, substitution).
2. *Local paths at finite places* (Layer 2, §3): integral transfers along a track, local paths,
   gauge rows over a right coset of inertia, and the translation by p.
3. *The workshop and the kit* (Layer 3):
   - §4: mounting, terms and rides, clearing, eligibility, turning, paths, the endpoint, the gauge
     bridge, the p-adic bridge, and the specification;
   - §5: the headline.

**Headline** (§5, the roadmap's only headline). For every metrized theta model E, for all large
parameters u, every action datum D over E and u (PreparationAtComplexPlaces 1.1(c)) has a matrix kit
(PreparationAtComplexPlaces 1.1(h)), for every exponent (C3). It has no other hypothesis.

**Imported by name and section, never restated** (C4 gives the table): Part I §§1–4;
PreparationAtComplexPlaces 1.1, 4.4(a), (c); PreparationAtComplexPlacesPartII 1.1(c), 1.2(b)–(c);
ExistenceOfInitialSquares 1.1–1.3; IndexBoundsOnSubquotients 3.14(a); HyperfiniteLengthCategories
2.5; HyperfiniteLengthCategoriesPartII 1.1; EllipticCurveTorsorPoints 1.1, 2.2–2.5;
EllipticCurveTorsorPointsPartV 1.1–1.2; LocalDifferentsThroughEmbeddings 1.2, 3.5–3.8, 4.10–4.12;
EllipticCurveEnvironments 1.1; EllipticCurveEnvironmentsPartII 2.7, 4.14;
EllipticCurveEnvironmentsPartIV 1.1, 2.2, 2.3, 3.4, 4.5. Described in words, as filed: the inputs
(B1)–(B3) from the collection's board systems (C3).

**Not in this part.**
- Part I's packets, transfers, budgets, cleared tests, localisation and tracks.
- The kit vocabulary (PreparationAtComplexPlaces I–II).
- The abelian kit and its eighth field of the specification (TorsionGridTransferMatrices I, a
  consumer; compared under Downstream consumers only, C7).
- The activation theorem (SAD V) and the collection's top theorem (TSF 3.6(a) at #9248, in prose).

### Conventions (binding on the design)

- **C1. Section ids.**
  - Minor id = filed § number, as the family does:
    - Layer 1 is 1.1 (§1) and 1.2 (§2);
    - Layer 2 is 2.3 (§3);
    - Layer 3 is 3.4 (§4) and 3.5 (§5).
  - Clause letters and roman items stay as filed. The Conventions say once that "§k(x)(y)" is clause
    (x), item (y) of the section whose minor id is k.
  - New clauses take the next free letter: G1 is 1.1(h), G4 is 1.1(i), G2 is 2.3(e), G3 is 2.3(f) and
    G5 is 2.3(g).
  - The "Abelian twins" paragraph and the M2 lines are closing remarks, not `### k.n` targets (C7).
  - If a check refuses ids that are not contiguous, number 1.1, 1.2, 2.1, 3.1, 3.2 and give a table.
  - If 3.4 must be split, split it by clause, into (a)–(e) and (f)–(j). Each part keeps its letters,
    and the table maps every filed §4(x) to its place.
  - Consumers cite filed ids, so none may move:
    - TorsionGridTransferMatrices I cites §1(b), §3(b), (c), (d), §4(a), (c), (h) and "§§2–4";
    - SAD V cites §4(e) and §5.
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page, never by a line. Page positions equal
    printed pages; running heads were read on pp. 539, 569, 570 and 571.
    - Lemma 24.5 "Clearing denominators in the evaluation matrices" (p. 539).
    - Lemma 24.11 "An integral inverse on a common germ" (p. 542).
    - Lemma 24.13 "One polynomial for all parameter substitutions" (p. 544).
    - Lemma 24.14 "The loss of rows at an unramified place" (p. 545).
    - Definition 25.3 "Coarse and formal tests" (p. 546).
    - §26.4, Definition 26.7 "Floor on the coarse packet" and Lemma 26.8 "Varying the centers"
      (p. 569; proof pp. 570–572).
  - The filed "l.N" numbers are lines of the service's text of the PDF. They are never README
    locators.
  - The library (OAI26lib, commit 25d68c0) is cited by file and declaration name. Every filed
    `file:line` range and every declaration named beside it was found in its file (report). The line
    numbers are not README locators.
  - The filed comparisons with M2 were checked against the PDF (report): one integer clears both
    evaluation matrices with a bound linear in d²ĥ + log 2d (24.5); one polynomial of degree < k|C| at
    W_σ = v·h_σ(1 + X), with Pascal row blocks 0, …, [K:ℚ] (24.13); the substitutions T = X, X + p with
    a loss of H_p rows modulo p^(H_p) (24.14).
- **C3. Named inputs and the exponent.**
  - The "roadmap of board systems" (PreparationAtComplexPlaces' T-b) exists nowhere: not on main, not
    at an open head, not on the board (that brief's C3). (B1) inflation, (B2) families over the
    branches and (B3) the gauge are therefore stated in words, as filed. They go in a contract
    paragraph headed "Taken, not restated", with the library files as locators, and never on
    *Needs:* lines.
  - **(B4) is not an input.**
    - The library's `qExponent` is chosen by `Classical.epsilon`. `qExponent_hasSt`
      (`Op/Exponent.lean`) proves that the chosen map is an exponent when 1 ≺ n.
    - ExistenceOfInitialSquares' G1(a) (its brief, C6) defines qpow and DivAt for every exponent f.
      An exponent f for (n, p) is an additive map ℝ → ℤˢ with st(f(d)/n) = d/log p for every d. It
      claims no existence.
    - PreparationAtComplexPlaces' C6 takes D.pow, and hence PBridge and MatrixKit, in that form.
    - So 3.4(i) is stated for every exponent f for (D.n, p). Its "input" is the definition of f, and
      the route's decay step (κ·log p/D.n has standard part 10·s·P) reads it off.
    - The headline 3.5 holds for every exponent. A Classification line says that the library's kit
      is the instance at `qExponent`, and that `qExponent_hasSt` is what makes that instance one.
  - The design adds no existence statement for exponents. Neither this part nor its suppliers need
    one (N2).
- **C4. Owners of what the filing takes, cited and not restated.**

  | Filed | README citation |
  | --- | --- |
  | Part I's packets, budgets, Leaf, cleared tests, sharp, mMax, R[X], O_e, O_(K,e), O_v, clean functions, dials, arcs, records, tracks, pairNode, the coset I_v·τ, rowVar, node, stillness | EllipticJetMatrixKits, by filed number (§1–§4); follow its design if it renumbers |
  | (F1)–(F5), and (F6) change of parameter, (F7) shift and order 0 / shift of discs, (F8) divisor formula | EllipticCurveEnvironmentsPartIV 1.1, 2.2, 2.3, 3.4, 4.5; (F6) = 3.4(b), (F7) = 2.2(b) and 4.5(d), (F8) = 2.2(f) with 2.3(c) |
  | worlds, \|·\|_w, field-finite functions, asum; loss_w | LocalDifferentsThroughEmbeddings 4.10–4.12 |
  | places, psum, integrality 5(d), product formulas, divisors and covering, adelicCost, the small element | LocalDifferentsThroughEmbeddings 3.5, 3.6, 3.7(b)–(c), 3.8(a); the small element is 3.8(d′), the class-free form of that brief's G1 (the filed "instance at RC/Place/Complete.lean:84" becomes a Classification line) |
  | extension of embeddings K → ℂ, K → ℂ_p (filed "§2(b) there") | LocalDifferentsThroughEmbeddings 1.2(b) |
  | parameters, scales, large u | EllipticCurveTorsorPoints 1.1 |
  | points over subfields, green_w, height, the slack a | EllipticCurveTorsorPoints 2.2(b), 2.3, 2.4(a)–(b), 2.5(a) |
  | cap, levels, allowances, arenas, hot primes, follows, switches, lightness, hits | EllipticCurveTorsorPointsPartV 1.1, 1.2 |
  | G_d, the torus | EllipticCurveEnvironments 1.1(b) |
  | disc function, good primes; s_w at good primes, green against δ, ρ | EllipticCurveEnvironmentsPartII 2.7(a); 4.14(b)–(c) |
  | gates, operators, Pure, Rat, Good, cost, Local, rank, DivAt, scripts, Fits, the exponent | ExistenceOfInitialSquares 1.1, 1.2(a)–(c), 1.3(a)–(c) with its G1(a) (C3) |
  | ports, subports, orthogonality | IndexBoundsOnSubquotients 3.14(a) |
  | transfer (filed "HyperfiniteLengthCategories §5") | HyperfiniteLengthCategories 2.5 |
  | ≼ (filed "HyperfiniteLengthCategoriesPartII §1(a)") | HyperfiniteLengthCategoriesPartII 1.1 (ValuationsOfOrderedFields 2.3(d) at g = 2) |
  | ArchKit, action data, sizes, layouts, gates(β), workshops, ports, the predicates of §1(g), Specs, MatrixKit; coefficients of inflations, controls | PreparationAtComplexPlaces 1.1(a)–(h); 4.4(a), (c) |
  | frames, raw part, validity, bends; frameF, frameO; testF, testO | PreparationAtComplexPlacesPartII 1.1(c); 1.2(b); 1.2(c) |
  | the "Known" small scalars | ArithmeticTensorPrices 2.3; GlobalFields 3.3 (main; comparisons, no edge) |
  | Hasse derivatives of power series | RestrictedPowerSeries 2.3 (main; comparison, no edge) |

  - Suppliers that are only board designs follow the board's bare form on *Needs:* lines while their
    designs are not on main or in a content pull request: `Name 1.2; Name 1.3`, with the full name
    before each id. Prose keeps "§".
- **C5. The consumer citation "TateShafarevichFiniteness §5(d)".**
  - It does not exist: TateShafarevichFiniteness on main ends at 3.5.
  - Its open revision (#9248) adds 3.6, whose (a) states the collection's elliptic statement (LE) and
    names its two joints in prose. It does not mention the kit.
  - The kit enters the collection's top theorem (`ShaFiniteness.lean`, `main`) as the explicit
    argument of `activationTheory`. SAD V restates that theorem as its (H2).
  - So the README's *Used by* line names SAD V §4 (H2) and, in prose, TateShafarevichFiniteness 3.6(a)
    (#9248), and nothing else. Both go under Downstream consumers only (C7).
- **C6. One name per object.** One Notation table fixes each of the following.
  - *rows*: rows(S) of an algebra map (§1(e)) against the gauge rows rows_K(x, k, r) (§3(c)). Rename
    one, for example "the jet matrix of S" for §1(e).
  - *shift*: shift_Q f (F7), the p-adic operator shift of §4(i), and the layout gate l.shift(f)
    (PreparationAtComplexPlaces 1.1(d)). Keep the last; rename §4(i)'s, for example "the p-translate".
  - *translate*: the Taylor matrix translate(x, k) (§3(d)) against the predicate Translate(v, X)
    (PreparationAtComplexPlaces 1.1(g)). Rename the matrix, for example "the Taylor matrix T(x, k)".
  - *edge*: edge(x, y) on Leaf (Conventions) against the edges of EllipticCurveTorsorPoints 1.1(c)
    and of SAD and TSF (vectors in {−1, 0, 1}^d). Rename this part's relation.
  - *raw*: raw(i, P, a) (§4(b)) against the raw part of a frame (PreparationAtComplexPlacesPartII
    1.1(c)), which §4(b) also uses. Rename this part's operator.
  - *Ready, paid, budget*: "x is ready for a chart" (§1(d)) against SAD's and TSF II's Ready; "pays"
    (§1(d)) against ExistenceOfInitialSquares' "a play is paid"; Part I's budgets against the
    bill and budget of SAD and TSF II.
  - *stamp, postage*: also PressureLawsAndTaggedPacketsPartXI's postage and stamp (#8338), another
    object.
  - *Normal(u)*: against Mathlib's `Subgroup.Normal`. Rename, for example "u is tame".
  - *height bound b* (the filing's "tag b"): one name only.
- **C7. Consumers and comparisons only under Downstream consumers.**
  - The supplier reader takes a roadmap named in a Scope sentence as a supplier.
  - So TorsionGridTransferMatrices (the filed "Abelian twins" paragraph and §5's "not a case of the
    abelian kit"), SAD V, TSF II and TateShafarevichFiniteness are named only there.
  - A citation of TorsionGridTransferMatrices §4 in the body would make a false cycle, since that
    roadmap cites this one.
- **C8. Statuses as filed.**
  - Definitions have no status.
  - 1.1: (a) T1; (b) T1 given the cited sections; (c), (d), (f), (g) T2; (e) T1 given Part I.
  - 1.2: (a), (b), (c) T1; (d) T1 given Part I; (e) T2.
  - 2.3: (a), (c) T1 given Part I; (b), (d) T1.
  - 3.4: (a)–(i) T2; (j) T1 given (b), (h), (i). 3.5: T1 given 1.2 and 3.4.
  - G1–G5 are T1, by the routes under Final targets.
  - Triage re-derived the arithmetic of 1.2(a)–(c) and the allowance inequality of 3.4(c) from the
    scales of EllipticCurveTorsorPoints 1.1 and EllipticCurveTorsorPointsPartV 1.1(a) (report). It
    found no error.
- **C9. The acceptance test.**
  - No headline is statable at the pins (R1).
  - `Suggested.lean` states, over Mathlib and Tau Ceti only, with no `set_option` and no sorry'd data:
    - (1) G1, the tuple height through majorants at the places of a number field;
    - (2) G2, the Taylor matrix: its entry formula, T(x, k)·T(−x, k) = 1, and the tail ideal
      membership;
    - (3) G3, reduction modulo the node polynomial;
    - (4) G5, two-sided integrality over a subring;
    - (5) the real inequalities behind 1.2(a)–(c): for 10²¹ ≤ L and 1 ≤ a ≤ L,
      650·(log a + 2·10⁸·L) ≤ 10¹⁸·L, 650·(log 15 + 2·10⁸·L) + 10¹⁸·L ≤ 10²¹·L, and
      10²¹·x·L ≤ x·L² for x ≥ 0;
    - (6) G4 if the design finds a light carrier for Jet_k(R). Otherwise it is stated in the README
      only.
  - It reuses no declaration name of the collection (`Fixture`, `Stamp`, `Caliber`, `forward`,
    `translate`, `mount`, `MatrixKit`, …). The height of a matrix is Tau Ceti's
    `TauCeti.absoluteProjectiveTupleHeight` of its entries with 1 adjoined, or
    `TauCeti.absoluteLogHeightAff` after an enumeration. Reindexing is
    `absoluteProjectiveTupleHeight_comp_equiv`.
- **C10. The K-copy is defined here.**
  - copy_K(B) has entry B(x, y) when B(x, y) lies in K, and 0 otherwise (`Jets/Copy.lean`).
  - Every filing cites that file and none restates it. TorsionGridTransferMatrices I uses copy_K, and
    this part's 1.1(a) and 1.2(d) do too.
  - So the Conventions define it once, with the two facts the routes take: every ring map K → ℂ or
    K → ℂ_p extends (LocalDifferentsThroughEmbeddings 1.2(b)), and the integrality criterion
    (LocalDifferentsThroughEmbeddings 3.5(d)).

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status
(C8), except where C3 settles the exponent and C4 cites. The filed text states them; they are not
repeated here. Library locators are files and declarations under
`lean/OAI/NumberTheory/ShaFiniteness` at commit 25d68c0.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a) | fixtures, sites, the fixture's packet, reference fixture; stem, spray, forward; invertibility, forward(P, none), stem(0, j) = 1 | T1 | `Jets/Fixture.lean`, `Jets/Forward.lean` (`forward_inv`, `forward_none`, `stem_unit`) |
| T2 | §1(b)–(d) | heights of matrices; stamps, the postage filter, (i)–(iv); discs of a stamp; payments, readiness, funding | as C8 | `Jets/Stamp.lean`, `Jets/StampDisk.lean` (`Postage.unit`, `Postage.chart`), `Jets/Paid.lean` (`Postage.ready`, `Postage.funded`) |
| T3 | §1(e) | rows of a linear map of jets; the reparametrisation identity; the rank bound of one ordinary term | T1 given Part I | `Jets/Reparam.lean` (`Packet.reparam`, `ordinary`) |
| T4 | §1(f)–(g) | labels and margins; grid funds; allowanceBase; budgets; h_aff(stem) ≤ j·650·allowanceBase; h_aff(forward) ≤ (j + k)·c | T2 | `Jets/Label.lean` (`Postage.margin`, `here`, `path`), `Jets/Postage.lean` (`fees`, `stem_tag`, `forward_tag`) |
| T5 | §2(a)–(c) | calibers and their existence; budgets 15D and M at the reference packet; entries of the cleared test | T1 | `Jets/Calibration.lean` (`Caliber`, `available`, `arch_budget`, `finite_budget`, `arch_bound`, `fin_bound`) |
| T6 | §2(d) | the archimedean test kit arch(c) | T1 given Part I | `Jets/Tests.lean` (`arch`, `formal`, `tor`) |
| T7 | §2(e) | endpoint, ordinary and substitution sides | T2 | `Jets/Sides.lean` (`Fixture.endpoint`, `ordinary`, `substitution`) |
| T8 | §3(a)–(b) | integral transfers along a track; the reservoir; local paths; none is local | as C8 | `Jets/TransferTrack.lean` (`reservoir`, `unimodular`, `record`, `localPath`, `local_none`) |
| T9 | §3(c) | records shifted and shortened; gauge rows; the ram path | T1 given Part I | `Jets/GaugePath.lean` (`Fixture.ram_path`) |
| T10 | §3(d) | the Taylor matrix, its inverse and bounds; the tail bound; the p path | T1 | `Jets/Translation.lean` (`translate_inverse`, `norm_tail`, `Fixture.p_path`) |
| T11 | §4(a)–(e) | mounting and robustness; terms, rides, hub, Routes; clearing and shares; eligibility; turning, patchLength, trivial cases | T2 | `Jets/{Mount, Wheel, Collect, Pricing, Drive, Turn, Extras}.lean`, `Activation/Filler.lean` |
| T12 | §4(f)–(j) | paths and close; the endpoint; the gauge bridge; the p-adic bridge (C3); Specs | as C8 | `Jets/{Walk, Legs, Finish, RowCert, RamBridge, PShift, PairBridge, Bridges}.lean` |
| T13 | §5 | headline: for every metrized theta model E, eventually in u, every action datum has a matrix kit (for every exponent, C3) | T1 given 1.2, 3.4 | `Jets/Complete.lean` (`nonempty_matrixKit`) |

### General statements beside the filed ones (principle 3)

- **G1. Tuple heights at the places of every number field** (1.1(h)).
  - Statement. Let K be a number field, ι a finite type and x : ι → K. Write
    h_aff(x) = log H(1, x), where H is Tau Ceti's `absoluteProjectiveTupleHeight`.
    - For c ≥ 0 a function on the places of K, zero at all but finitely many finite places, with
      |x_i|_v ≤ e^(c(v)) for every i and v: h_aff(x) ≤ (Σ_(v | ∞) n_v·c(v) + Σ_(v ∤ ∞) c(v))/[K : ℚ].
      Here n_v is `InfinitePlace.mult`, and the finite places carry Mathlib's normalised absolute
      values.
    - Equality holds for c(v) = log⁺ max_i |x_i|_v.
    - So h_aff(x) ≤ b iff some such c has weighted sum ≤ b·[K : ℚ].
  - Route: `TauCeti.absoluteLogHeightAff_eq` (or `absoluteProjectiveTupleHeight_eq`, for any finite
    ι), Mathlib `NumberField.mulHeight_eq` and monotonicity of log.
  - The filed 1.1(b) is the transport of G1 to worlds and asum, for subfields of ℂ:
    - LocalDifferentsThroughEmbeddings 4.11–4.12: asum of a function over K is psum over its places;
    - the weights at finite places by Tau Ceti `RingHom.norm_pow_localDegree`.
    The filed form stays as filed.
  - LocalDifferentsThroughEmbeddings 3.7(d)–(e) has the one-element case (ht x = deg(bill x); a
    covering divisor bounds ht x). G1 is the tuple case. Nothing on main or at an open head states it
    (searched, report).
- **G2. Taylor matrices over every commutative ring** (2.3(e)).
  - Setting: R a commutative ring, x ∈ R, k ∈ ℕ. T(x, k) is the matrix of f ↦ `Polynomial.taylor x f`
    on polynomials of degree < k, in the basis X^(k−1), …, 1. With i* = k − 1 − i, its (i, l) entry is
    C(l*, i*)·x^(l* − i*), and 0 when i* > l*.
  - Statement:
    - (i) T(x, k)·T(−x, k) = 1.
    - (ii) If x lies in a subring O, so do all entries.
    - (iii) Every entry has absolute value ≤ (2·max(1, |x|))^(k−1) for every absolute value on R.
    - (iv) For g ∈ R[X] and m < k, the coefficient of X^m in taylor x (X^k·g) lies in the ideal
      generated by x^(k−m).
  - Route: `Polynomial.taylor_taylor`, `taylor_zero`, `natDegree_taylor`, `coeff_X_add_C_pow`; for
    (iv), `taylor_mul`, `taylor_X_pow` and `coeff_mul`. Each term of the coefficient of X^m carries
    x^(k−j) with j ≤ m.
  - The filed 2.3(d) is x = p over O_e. Its bounds p^(−max(i − l, 0)) and p^(−i) are (ii) and (iv)
    with |p|_e = 1/p, and its archimedean bound (2p)^k is (iii).
  - Mathlib has the Taylor shift and Hasse derivatives, but neither the matrix nor (iv) (searched).
- **G3. Reduction modulo the node polynomial over every commutative ring** (2.3(f)).
  - Setting: R a commutative ring, I a finite set with k·#I ≥ 1, Y : I → R[X] and
    Q = ∏_i (X − C(Y_i(0)))^k, a monic polynomial of degree k·#I.
  - Statement: for every g ∈ R[X] and every i, X^k divides (g mod Q)∘Y_i − g∘Y_i, and
    deg(g mod Q) < k·#I. If g, Y and the Y_i(0) lie over a subring O, so does g mod Q.
  - Route: `Polynomial.modByMonic_add_div`, composition being additive and multiplicative in its
    first argument, Q∘Y_i containing the factor (Y_i − C(Y_i(0)))^k, `Polynomial.X_dvd_sub_C`, and
    `natDegree_modByMonic_lt`.
  - The filed "record polynomial of degree < #I·k" (2.3(c), first sentence) is R = O_(K,e).
- **G4. Rows of an algebra map of jets over every commutative ring** (1.1(i)).
  - Setting: R a commutative ring and S an R-algebra endomorphism of Jet_k(R)
    (EllipticCurveEnvironmentsPartIV 1.1(a)–(b), which states jets and flat over any R).
  - Statement:
    - rows(S)·flat(M) = flat(S(M))·rows(S) for every square matrix M over Jet_k(R);
    - rows(S) is upper triangular in the probe index when S(X) has constant coefficient 0, which
      holds whenever R is reduced (S(X)^k = 0);
    - rows(S)·rows(S⁻¹) = 1 for an automorphism.
  - Route: the filed one (multiplicativity of S, and S(X)^j ∈ (X^j)).
  - The filed 1.1(e) identities are R = ℂ.
- **G5. Two-sided integrality over any subring** (2.3(g)).
  - Statement: let O be a subring of a commutative ring K and B a finite square matrix over K. Then B
    and `Ring.inverse B` both have entries in O iff B is the image of a unit of the matrix ring over O
    or B is not invertible with all entries in O. For invertible B this is: entries in O and det B a
    unit of O.
  - Route: `Matrix.isUnit_iff_isUnit_det`, `Ring.inverse_non_unit`, `Matrix.GeneralLinearGroup`, and
    the map of matrix rings along O → K.
  - The filed 2.3(b) is O = O_v, a valuation ring, where "unit" reads |v(det B)| = 1.

No other filed statement is a special case of a more general one that the sources support:
- The constants 650, 15D, 10¹⁸, 10²¹, M^(−32), 47, 96 and patchLength are the route's parameters, not
  restrictions of a theorem.
- The dyadic levels come from the ports of a room (PreparationAtComplexPlaces' C5).
- The headline already has no hypothesis, and C3 removes the exponent's choice.

## Suppliers

**On main** (comparisons only, no *Needs* edge, as filed "Known"):
- ArithmeticTensorPrices 2.3 (small scalars with the threshold log((2/π)^(r₂)·|d_K|^(1/2))/[K:ℚ]).
- GlobalFields 3.3 (the adelic Minkowski lemma, unspecified constant).
- RestrictedPowerSeries 2.3 (Hasse derivatives of power series).

**On the board, in the merge order:**
- EllipticCurveEnvironments (93): 1.1(b).
- HyperfiniteLengthCategoriesPartII (527): 1.1.
- HyperfiniteLengthCategories (529): 2.5.

**On the board, designs not yet written** (bare form on *Needs:* lines, C4):
- EllipticJetMatrixKits (Part I, #45532, claimed, untriaged): §§1–4 by filed number. It is the base.
- PreparationAtComplexPlaces (#45826): 1.1(a)–(h), 4.4(a), (c).
- PreparationAtComplexPlacesPartII (#45823): 1.1(c), 1.2(b)–(c).
- ExistenceOfInitialSquares (#45324): 1.1, 1.2(a)–(c), 1.3(a)–(c) with G1(a).
- IndexBoundsOnSubquotients (#45379): 3.14(a).
- EllipticCurveTorsorPoints (#43338): 1.1, 2.2(b), 2.3, 2.4(a)–(b), 2.5(a).
- EllipticCurveTorsorPointsPartV (#43348): 1.1(a)–(b), 1.2.
- LocalDifferentsThroughEmbeddings (#43302): 1.2(b), 3.5(d), 3.6, 3.7(b)–(c), 3.8(a), (d′),
  4.10–4.12.
- EllipticCurveEnvironmentsPartII (#43332): 2.7(a), 4.14(b)–(c).
- EllipticCurveEnvironmentsPartIV (#46453): 1.1, 2.2(b), (f), 2.3(c), 3.4(b), 4.5(d).

None of these cites this part except as a consumer (searched every brief and filing), so there is no
cycle.

**Named inputs described in words** (C3; they exist nowhere): (B1)–(B3) from the collection's board
systems.

**Libraries** (all present at the pins, report).
- Tau Ceti:
  - `TauCeti.absoluteProjectiveTupleHeight`, `absoluteProjectiveTupleHeight_eq`,
    `absoluteProjectiveTupleHeight_comp_equiv`, `TauCeti.absoluteLogHeightAff`,
    `absoluteLogHeightAff_eq`, `absoluteLogHeightAff_comp` (`NumberTheory/Height/ProjectiveTuple.lean`);
  - `RingHom.norm_pow_localDegree` (`NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean`).
- Mathlib:
  - `NumberField.mulHeight_eq` (`NumberTheory/Height/NumberField.lean`);
  - `Ring.inverse_non_unit` (`Algebra/GroupWithZero/Units/Basic.lean`);
  - `Matrix.GeneralLinearGroup` (`LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean`);
  - `Matrix.isUnit_iff_isUnit_det` (`LinearAlgebra/Matrix/NonsingularInverse.lean`);
  - `Polynomial.taylor`, `taylor_coeff`, `taylor_taylor`, `taylor_mul`, `taylor_X_pow`,
    `natDegree_taylor`, `taylorEquiv` (`Algebra/Polynomial/Taylor.lean`);
  - `Polynomial.coeff_X_add_C_pow` (`Algebra/Polynomial/Coeff.lean`);
  - `Polynomial.modByMonic_add_div`, `natDegree_modByMonic_lt`, `X_dvd_sub_C`
    (`Algebra/Polynomial/Div.lean`).

**Additions requested of other roadmaps:** none. The filing asks for none, and G1–G5 are stated here.

## Consumers

Downstream consumers (C7):
- **TorsionGridTransferMatrices** Part I (#45534), (T-c): §1(b), §3(b), (c), (d), §4(a), (c), (h).
  Its §4 states the abelian twins of §§2–4 and its §4(h) compares them. The filed "Abelian twins"
  paragraph of §4 goes here.
- **SwitchActivationAndDetectionPartV** (#45543): §5 is the kit hypothesis of its activation theorem
  (H2); §4(e) gives the trivial cases.
- Through SAD V: TateShafarevichFinitenessPartII (#45545) and the collection's elliptic route, which
  TateShafarevichFiniteness 3.6(a) describes in prose at its open revision #9248 (C5).

## Sources

- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition. In the authors' repository
  openai/math at commit 25d68c0, Apache-2.0, recorded as `author-page`, certified. Locators as in C2.
  Machine-written and not refereed; used for comparisons only.
- **OAI26lib.** The formal library in the same repository, folder `lean/OAI/NumberTheory`, commit
  25d68c0, Apache-2.0, recorded as `author-page`, certified.
  - The key is `ShaFiniteness/Jets/Complete.lean`. The other 30 restated files and the 11 located
    files (`Jets/{ArchKit, MatrixKit, Pool, Copy}`, `ActData`, `Op/{Port, Exponent}`, `FS/Branch`,
    `Gauge/Basic`, `ShaFiniteness.lean`, `RankCircuits/Place/Complete`) were read at the same
    commit, each through the sources service.
  - It is read as text and cited by file and declaration name; nothing was built.
- Both are in `packages/EllipticJetMatrixKitsPartII/sources.toml`, with the keys the family's
  manifests use.
- No book or paper is needed. The facts the routes apply are Mathlib's, Tau Ceti's and the cited
  roadmaps'. Nothing is in `needs-references.toml`.
- Licence: the repository's LICENSE is Apache-2.0. The filing quotes nothing and the design must
  quote nothing.

## Risks

- **R1. Unwritten suppliers.**
  - Every section except the G's rests on board designs that are not yet written:
    - Part I and PreparationAtComplexPlaces I–II, for everything from §1(a) on;
    - EllipticCurveTorsorPoints I and V, LocalDifferentsThroughEmbeddings, EllipticCurveEnvironments
      II and IV, ExistenceOfInitialSquares and IndexBoundsOnSubquotients.
  - The section check will read them as UNRESOLVED until they are on main or in content pull
    requests. Use the bare form (C4); placement in the merge order is the intake's work.
  - The roadmap goes after all of them, and after HyperfiniteLengthCategories (merge order 529).
- **R2. Part I is untriaged.**
  - This part cites Part I by filed number. If Part I's design renumbers, follow its table.
  - Part I's filing names "Part II §3(d)" in an M2 comparison and lists "Not in this part … Part II".
    Its triage must keep those mentions out of its Scope sentences, or depcheck sees a forward edge.
- **R3. Thin acceptance test.** Internal types, operators over K[Gate], workshops and matrix kits are
  in neither library. Only C9's ordinary mathematics is statable.
- **R4. Size.** §4 has ten clauses, each a restatement of a Lean file with many fields. C1 allows a
  split by clause.
- **R5. Named inputs.** (B1)–(B3) come from a roadmap that exists nowhere (C3). If that roadmap is
  ever filed, a revision moves them to *Needs:* lines.
- **R6. Unrefereed sources.** M2 and the library are machine-written. Triage checked the restated
  statements against the Lean and recomputed the T1 arithmetic. It did not check the Lean against the
  mathematics.

## Notes

- **N1.** The family's other parts cite this part's filed ids (C1). A design that renames a clause
  must keep its letter.
- **N2.** Existence of an exponent for infinite n is the library's `qExponent_hasSt`. If a later
  roadmap needs it as a statement, it belongs with ExistenceOfInitialSquares 1.3(b), not here.
- **N3.** The filing's "Used by: … TateShafarevichFiniteness §5(d)" and its "M2" lines are replaced
  as C2 and C5 say. Every other filed citation was found where it points (report).
