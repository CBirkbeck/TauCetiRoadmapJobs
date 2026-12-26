Verdict: part-ii
Name: TateShafarevichFinitenessPartII
Base: TateShafarevichFiniteness
Owner: none

# Tate–Shafarevich finiteness, Part II: the spectator, no prepared offsets at large parameters (elliptic and abelian forms), the junction, and the period bound for simple standard ambient abelian varieties

Filed as board issue #45545. The design reads the whole filed text in
`packages/TateShafarevichFinitenessPartII/filed.md`. This brief records the verdict and binds the
design to the conventions C1–C8, the general statements G1–G3 and the notes below. The report
(`reports/TARGET-TateShafarevichFinitenessPartII.md`) records the searches and the checks of every
filed statement against the collection's Lean at commit 25d68c0 and against the manuscript.

The most important items:
- **C2, the filed "Part I §…" ids do not exist.** TateShafarevichFiniteness on main has sections
  1.1–3.5. The filed §4(a)–(c), §5(b)–(d) and §6(i)–(v) are the numbers of Part I's *filing* (board
  issue #40250), not of its README. Each is re-cited at its owner (table in C2). The open revision
  #9248 of Part I adds an unnumbered Provenance section, cited in prose only.
- **C3, the term of the arena step keeps PrismAPI and WAPI as hypotheses.** Filed §4 states the arena
  step "with no hypothesis and no class argument". Its Lean term passes through the instance of
  InitialTheory, which takes the existence of plans from the collection's `produce`, and `produce`
  installs `prismAPI` and `Spectrum.wapi_of_prism`. The family's briefs (ExistenceOfInitialSquares
  C3, SimultaneousArithmeticRealization G8, PressureLawsAndTaggedPacketsPartXII G3 and R4,
  EllipticCurveTorsorPointsPartV C5) forbid any section to state that composition without
  hypotheses. So 1.4 is: *assume PrismAPI and WAPI; then the arena step holds.*
- **G1–G3, landing on the tree's predicates (new section 3.7).** The filed headline is the
  collection's class NoSimpleBad (AmbientAbelianVarietiesPartV 3.11(a)) on its own model of complex
  abelian varieties. G1 composes it with AmbientAbelianVarietiesPartV 3.11(f) and 4.14(d) to reach
  TateShafarevichFiniteness 2.1(i)–(v) for number fields in `Type`. G2 closes the five other class
  arguments by their owners' terms and keeps only PrismAPI and WAPI. G3 composes the elliptic 1.2
  with EllipticCurveTorsorPointsPartV 5.20(d) to reach Tau Ceti's `WeierstrassCurve.sha` over ℚ.
  These are what make this part the continuation of Part I. Every one stays an implication.
- **R1.** Almost every supplier is a board design or target with no content pull request. Three
  exist nowhere: the roadmap of board systems, ArithmeticSystemsOnShiftedLattices and the
  unfiled briefs of SwitchActivationAndDetection Parts V–VI. No headline is statable at the pins.

## Scope

**Why `part-ii`.**
- TateShafarevichFiniteness (main, merged as #7619; filed as board issue #40250 under the name
  TorsorPointsAndPairingIncrementsForTateShafarevichClasses) reduces the finiteness of every Ш to
  the period bound (its 2.1, 2.2). Its Downstream consumers paragraph says that a proof of the period
  bound "consumes 2.1 and 2.2" and that the manuscript's last step lies outside it. Its Scope and
  ownership lists, as not planned there, the collection's ambient formulation (`SAV.NoSimpleBad`,
  `SAV.NoBad`) and "the manuscript's objects and its last step". Its triage (Consumers) assigned
  that last step to "the later parts of this family".
- This part writes the collection's Lean form of that last step: the route to the instance of
  `SAV.NoSimpleBad`. Through G1 it then lands on Part I's 2.1 and 2.2. It continues Part I in the
  same direction and starts where Part I stops. Part I does not use it.
- The family already expects this roadmap under this name: TorsionGridTransferMatricesPartV
  (its N2 and Consumers), TensorizationAndEdgeCollisionsPartII (C6, Consumers),
  EllipticCurveTorsorPointsPartV (C5, Consumers), AbelianTorsorPointsPartV/PartVI and
  AmbientAbelianVarietiesPartV each leave to it the declaration they locate only.
- The name is free: no roadmap on main, no open pull request and no other board package carries it,
  and it is not in `merge-order/ORDER.txt`.

**Consolidation: no merge.** Compared by object with every open target and design (report):
- *TorsionGridTransferMatricesPartV* (#45538) states the arena step as a class (2.4(c)), the matrix
  theory (2.4(b)) and the matrix theory's instance (2.5(e)(iii), 2.5(f)). It proves no arena step;
  its brief leaves the term to this part.
- *EllipticCurveTorsorPointsPartV* (#43348) takes (H2) as a hypothesis of 5.20(b)–(d) and never
  discharges it (its C5). This part's 1.2 is (H2) given seven classes.
- *AmbientAbelianVarietiesPartV* (#45417) defines NoSimpleBad, NoBad and ShaFinite and the passages
  between them (3.11, 4.14). It locates the instance of NoSimpleBad only. This part's 2.6 is that
  instance.
- *AbelianTorsorPointsPartVI* (#45463) states the timing, catalogs, Facts and the stage (3.6–3.10,
  4.11, 6.19). It locates the junction `bounded` only. This part's 2.5 is that junction.
- *TensorizationAndEdgeCollisions* I–II (#45786, #45804), *PreparationAtComplexPlaces* I–III,
  *SwitchActivationAndDetection* I–VI (I–IV triaged; V and VI claimed targets #45543, #45544) state
  the classes Tensorization, EdgeCollision(V), Access(V), the readiness and detection bounds and
  the contradiction (K)/(KV). Their filings and briefs name this part as the consumer that applies
  them. None states the spectator, the two impossibility theorems, the junction or the instance.
- *ExistenceOfInitialSquares* (#45324) states the existence of plans under PrismAPI and WAPI (6.23,
  its C3). Its N2 records that no roadmap restates the instance of the initial-model class.
- *EllipticCurveEnvironmentsPartVIII* (#46817) concerns the proofs on zeros and rank. It is unrelated.
- On main and at every open head, "arena step", `ArenaTheory`, `NoSimpleBad` and the edge-collision
  classes occur only in the Provenance section of #9248 (Part I's revision), which says "No route is
  given here". "Spectator" occurs only as a homonym (PressureLawsAndTaggedPackets: the unit object as
  spectator). `SeedOutput`, `HardScaled`, `impossibleV`, "hard on multiples" and "prepared system of
  offsets" occur nowhere.

**What it owns.**
1. *Layer 1, the arena step* (filed §§1–4):
   - 1.1 the spectator of prescribed sizes (`Assembly.spectator`);
   - 1.2 for every metrized theta model E over ℚ, no seed output at all large elliptic parameters,
     given seven classes (`Assembly.impossible`): (H2) of EllipticCurveTorsorPointsPartV 5.20(b);
   - 1.3 the arena step (TorsionGridTransferMatricesPartV 2.4(c)) given seven classes
     (`Assembly.impossibleV`), with the comparison of 1.2 and 1.3;
   - 1.4 the arena step under PrismAPI and WAPI (C3), with the list of the nineteen suppliers of the
     collection's term `arenaTheory`.
2. *Layer 2, the period bound* (filed §§5–6):
   - 2.5 "hard on multiples" (`HardScaled`) and the junction (`SAV.Bridge.bounded`);
   - 2.6 the instance of NoSimpleBad given six classes (`SAV.Bridge.noSimpleBad`): the headline.
3. *Layer 3, the finiteness statements of Part I* (new, G1–G3): 3.7(a)–(c).
4. A closing subsection, as filed: which steps of the manuscript's last argument 1.2, 1.3, 2.5 and 2.6
   do, with the seven differences. Status: the manuscript states.

**Boundaries. Owned elsewhere and cited, never restated** (ids by C1):
- Part I: the predicates 2.1(i)–(v) and their equivalence 2.2; Ш, simplicity and the native period
  bound. TateShafarevichFiniteness on main.
- The ambient model: ambient abelian varieties, "defined over", algebraic (AmbientAbelianVarieties
  I–IV); standard (AmbientAbelianVarietiesPartII 5.4(b)); twists, killed, periods, r-hard, multiples,
  unbounded, regular, normalised representatives (AmbientAbelianVarietiesPartV 1.2(a), (c), (d),
  1.3(c), 1.4(d), 2.5(c)); simple (3.10(e)); NoSimpleBad, NoBad, ShaFinite and the passages
  between them (3.11, 4.14).
- The six classes of (J) and their terms: MetricKit (AmbientAbelianVarietiesPartIII 2.6(c), term
  2.6(e)); TorusKit and ArchTorusKit (AmbientAbelianVarietiesPartIV 2.6(a), (c); instances 2.7(b)–(c)
  under DiscKit); the class of approximation (AbelianTorsorPointsPartV 2.3(e); closed by 6.15(c));
  the matrix theory and the arena step (TorsionGridTransferMatricesPartV 2.4(b)–(c); the matrix
  theory with no class argument by 2.5(f)).
- Parameters, arenas, systems of offsets, prepared, SeedOutput: EllipticCurveTorsorPoints 1.1,
  EllipticCurveTorsorPointsPartV 1.1(b), 1.3(a), 1.3(c)–(d); AbelianTorsorPointsPartV 1.1(a)–(b),
  (d); AbelianTorsorPointsPartVI 1.2(b), 1.3(c).
- Input, Output, Requests, timing, requests and scales, Facts, marks, Good, catalogs, Room(S, u),
  dynamical data, the stage: AbelianTorsorPointsPartV 2.3; AbelianTorsorPointsPartVI 2.4–2.5,
  3.6–3.10, 4.11(a), 6.19(b).
- Fees, tensor models, approximated, Tensorization: TensorizationAndEdgeCollisions 1.1(b), 1.2(d)–(e),
  3.5. The digit, EdgeCollision, EdgeCollisionV and the latter's term:
  TensorizationAndEdgeCollisionsPartII 2.3(b), 3.5.
- Action data and matrix kits: PreparationAtComplexPlaces 1.1(c), (h); ArchTheoryV:
  PreparationAtComplexPlacesPartIII 4.6(c). Target menu and accounts:
  SwitchActivationAndDetectionPartIII 1.2(a)–(b). Ready, here(M), Access, AccessV, the detection
  bounds and (K)/(KV): SwitchActivationAndDetectionPartVI (filed §§1(b), 3(a), 3(c)–(d), 4(k)).
  CrossTheory: SwitchActivationAndDetection 3.3(h); PulseTheoryV: SwitchActivationAndDetectionPartIV
  4.4(f); PrimerTheoryV and ActivationTheoryV: SwitchActivationAndDetectionPartV (filed §§1(i), 4).
- Scripts, "fit", invited, plans: ExistenceOfInitialSquares 1.2(a), 1.3(a), 2.4(a), 6.23.
- ℕˢ, ℝˢ, internal types, [m], index data, transfer: HyperfiniteLengthCategories 2.4, 2.5, 3.6(c),
  3.7(d). ≺_g and the sequences Q_i, Qbits_i, Slack_i, Cloud_i: HyperfiniteLengthCategoriesPartII
  1.1(a), 5.14(b), (d).
- Composita of number fields in ℂ: LocalDifferentsThroughEmbeddings 1.2(a).
- PrismAPI and WAPI: PressureLawsAndTaggedPacketsPartIII 3.7 and PressureLawsAndTaggedPackets 2.1.
- Named inputs in words (C4): the roadmap of board systems (tapes, flags, prices, operations,
  stages, portals, the initial square and its classes); ArithmeticSystemsOnShiftedLattices §9(d)
  (the field of FlagTheory, used in 1.4 only).

### Conventions (binding on the design)

- **C1, section ids.** Minor id = filed § number, as the whole family does: Layer 1 is 1.1–1.4,
  Layer 2 is 2.5–2.6, the new Layer 3 is 3.7. TorsionGridTransferMatricesPartV and
  TensorizationAndEdgeCollisionsPartII already cite this part at its filed §§2–4, so keep them. The
  Conventions say once that "Name §k(x)" of a family roadmap is clause (x) of the section whose minor
  id is k, as every sibling brief fixes. The supplier ids in Boundaries follow those briefs. Where a
  supplier has no brief yet (SwitchActivationAndDetection Parts V and VI), cite it by its filed
  number under the same rule, and follow its brief once it lands. If a check refuses ids that are not
  contiguous, number 1.1–1.4, 2.1–2.2, 3.1 and give a table.
- **C2, the filed Part I citations.** Never cite TateShafarevichFiniteness by §4, §5 or §6. Re-cite:

  | Filed | Object | Cite |
  | --- | --- | --- |
  | Part I §4(a) | simple, standard, twists, periods, unbounded | AmbientAbelianVarietiesPartV 3.10(e), 1.2(a); AmbientAbelianVarietiesPartII 5.4(b) |
  | Part I §4(b) | (J), with the class list of its instance | AmbientAbelianVarietiesPartV 3.11(a), (e); Compare TateShafarevichFiniteness 2.1(iii) |
  | Part I §4(c) | zeros of zeta functions on the route | TateShafarevichFiniteness, Scope and ownership (prose); PressureLawsAndTaggedPackets 5.4, 5.8 in prose, as EllipticCurveTorsorPointsPartV C5 does |
  | Part I §5(c) | (B) from (J) | AmbientAbelianVarietiesPartV 3.11(d), (f) |
  | Part I §5(b) | (LF+) from (B) | AmbientAbelianVarietiesPartV 4.14(c)–(d) |
  | Part I §5(d) | the second joint of the elliptic route | EllipticCurveTorsorPointsPartV 5.20(b)–(c) |
  | Part I §6(i)–(v) | the manuscript's last argument | TateShafarevichFiniteness, Downstream consumers (prose); OAI26TSF Section 30 |
  | TateShafarevichFiniteness §6(iv) | the digit (pairing increment) | TensorizationAndEdgeCollisionsPartII 2.3(b) |
  | TateShafarevichFiniteness §6(iv)–(v) | the bounds 1/(10^50·P), 1/(Y^20·P) and (K)/(KV) | SwitchActivationAndDetectionPartVI (filed §3(c)–(d)) |

  The Provenance section of Part I's open revision #9248 records (J), (B), (LF+), the two joints and
  the digit with no route. Cite it in prose only, and only once #9248 has merged; nothing here
  depends on it.
- **C3, PrismAPI and WAPI stay hypotheses.**
  - 1.4 reads: *Assume PrismAPI (PressureLawsAndTaggedPacketsPartIII 3.7) and WAPI
    (PressureLawsAndTaggedPackets 2.1). Then the arena step (TorsionGridTransferMatricesPartV
    2.4(c)) holds.* Route: 1.3 with its seven classes supplied as filed. InitialTheory is supplied by
    the board systems' instance (OAI26lib Initial/Launch.lean), which takes the second conjunct of
    ExistenceOfInitialSquares 6.23 (Plans), stated there under PrismAPI and WAPI. Status: T2 given
    the named inputs of C4, the listed terms and the two hypotheses.
  - The README says in prose that the collection's `arenaTheory` takes no hypothesis because
    `produce` (Initial/Produce.lean) installs `prismAPI` and `Spectrum.wapi_of_prism`. It also says
    that no section here states that composition, and that no section asserts a Riemann hypothesis.
    PressureLawsAndTaggedPacketsPartIII 3.8 and 4.9(c)–(d) are named in prose only, never on a
    *Needs:* line.
  - Everything composed from 1.4 (G2) keeps PrismAPI and WAPI. 1.2, 1.3, 2.5, 2.6, G1 and G3 take
    their classes as hypotheses and are unaffected.
  - Keep the filed "Deep term" paragraph. Its prime number theorem is Mathlib's
    `Chebyshev.isEquivalent_theta_id` read at y = eˣ (checked: OAI26lib RankCircuits/Analytic/PNT.lean
    `PNT.Basic` is that form, and the instance of ShowTheory takes `basic`, which has no
    hypothesis). The square-root count `PNT.Effective` is the first conjunct of `produce` and is
    not taken.
- **C4, named inputs.** The roadmap of board systems and ArithmeticSystemsOnShiftedLattices exist
  nowhere: not on main, not at an open head, not on the board, not in the merge order. Write their
  objects as contract paragraphs ("Taken", as filed (T-a)–(T-c)), never on a *Needs:* line, and
  never as sorry'd Lean data. The definitions §1 states (PowTwo, Room(S, n), Spectator) are given in
  the filed (T-a) form, so 1.1 is self-contained. Say that they belong to the board systems' part on
  the initial square, and cite that roadmap instead if it reaches the merge order first.
- **C5, supply and citation form.** TateShafarevichFiniteness is on main; cite it signed. The other
  suppliers are board designs or targets with no content pull request. Cite them in the form the
  section check accepts when the design runs: every one of them is in prose and in the
  `### Dependencies` paragraphs, and on *Needs:* lines where the check allows. No supplier cites this
  part on a *Needs:* line, and none may: TorsionGridTransferMatricesPartV's N2 says "Never put
  Part V on the far side of a *Needs:* edge from a section of yours".
- **C6, homonyms and letters.** The filing reuses letters across sections; give a rename table:
  - S is the spectator's internal type (1.1–1.4) and a finite set of primes (2.5), with Room(S, n)
    (board systems) and Room(S, u) (AbelianTorsorPointsPartVI 4.11(a)): two different predicates.
    Use, for example, (Σ, n) for the spectator and write the two Rooms apart.
  - d is the datum "X defined over F" and also d = P^100 in 2.5 step 7. q is a system of offsets, a
    prime in Good(X, F′, q) and an index in ℚ of a bill. M is a model (1.2–1.4) and a natural number
    (2.5–2.6). K is a number field and the index 510000000 in 1.1. C is the constant of (I).
  - "Spectator" is also PressureLawsAndTaggedPackets' unit object; "arena" also names the arenas of
    ActivationOfProjectedProductsPartIV; "stage" also names HyperfiniteLengthCategories' stage
    systems; "catalog" is a homonym in SimultaneousFeasibilityOfPrices.
- **C7, locators and statuses.** Keep the filed status words (T1 given X; T2) and the filed Checks.
  Cite OAI26lib by file and declaration name, never by line (the filed lines were checked and are
  file lines at commit 25d68c0; report). Cite OAI26TSF by statement number and printed page. The
  filed "l." numbers are lines of some text extraction, not of the cached one; never cite them. Every
  statement here is in universe 0 where the collection's is (number fields in `Type`, FlagTheory at
  universe level 1 and Tensorization at level 3, as filed). G1 says that its conclusion is for
  number fields in `Type`.
- **C8, the acceptance test.** No headline is statable at the pins: ambient varieties, parameters,
  arenas, sites and every class here belong to board designs. `Suggested.lean` states, over Mathlib
  only, importing only the modules it uses, with no `set_option` and no sorry'd data:
  - the dyadic rounding of 1.1 step 1, in its standard form: for real x ≥ 1 there is k ∈ ℕ with
    x ≤ 2^k ≤ 2x;
  - the inequality of 2.5 step 7: for real P ≥ 1 and M > 0 with 2·P^101 ≤ log M,
    exp(P^101)·2^(P^100) ≤ M;
  - the form of the prime number theorem that 1.4's deep term takes: θ(eˣ) − eˣ = o(eˣ) as
    x → +∞, with `Chebyshev.theta`.

  The README says which headlines are not in `Suggested.lean` and why.

### General statements (new targets beside the filed ones)

- **G1. The finiteness statements of Part I for number fields in `Type`** (new 3.7(a)).
  - Statement. Assume the six classes of 2.6. Then for every number field k in `Type` and every
    abelian variety A over k, Ш(A/k) is finite (TateShafarevichFiniteness 2.1(i) for the universe of
    `Type`). Hence, in that universe, 2.1(ii)–(v) hold as well, among them the period bound 2.1(iii).
  - Route. 2.6 gives NoSimpleBad. AmbientAbelianVarietiesPartV 3.11(f) (its G3) gives NoBad with no
    other class argument. 4.14(d) there (its G1) gives TateShafarevichFiniteness 2.1(i) for number
    fields in `Type`. TateShafarevichFiniteness 2.2 gives the other four. T1 given the six classes
    and the cited statements.
  - Why it is the general form. The filed (J) lives on the collection's model. The library's
    predicates are Part I's, on Tau Ceti's abelian varieties. The model is reached only through
    AmbientAbelianVarietiesPartV's bridge, whose projective-model class is stated for fields in
    `Type`. Every universe would need a universe transport that no supplier states (Risks, R6).
- **G2. The closed form** (new 3.7(b)).
  - Statement. Assume PrismAPI and WAPI. Then NoSimpleBad holds, and so does the conclusion of
    3.7(a).
  - Route. 2.6 with 1.4 for the arena step, and with the five other classes closed by their owners:
    MetricKit by AmbientAbelianVarietiesPartIII 2.6(e); TorusKit and ArchTorusKit by
    AmbientAbelianVarietiesPartIV 2.7(b)–(c), with DiscKit from
    ArcsAndDiscsOnAmbientAbelianVarietiesPartIII 2.14; the class of approximation by
    AbelianTorsorPointsPartV 6.15(c); the matrix theory by TorsionGridTransferMatricesPartV 2.5(f).
    Then 3.7(a).
  - This is the filed "Use" of §6 ("with §4, the arena step leaves the list of class arguments of
    (J)") carried one step further, in the form of C3. Status: the weakest of its inputs, namely T2,
    from 1.4 and AmbientAbelianVarietiesPartIII 2.6(e).
- **G3. The elliptic landing** (new 3.7(c)).
  - Statement. Assume the seven classes of 1.2. Then (LE) holds, and for every elliptic Weierstrass
    curve W over ℚ, Tau Ceti's `WeierstrassCurve.sha` of W over ℚ is finite.
  - Route. 1.2 is (H2). EllipticCurveTorsorPointsPartV 5.20(d) (its G5) gives both conclusions from
    (H2). T1 given the seven classes.
  - No closed elliptic form is planned. The filed text lists no supplier of Access or of the elliptic
    EdgeCollision theorem. The design may add one if the briefs of TensorizationAndEdgeCollisionsPartII
    and SwitchActivationAndDetectionPartVI then state both, again under PrismAPI and WAPI (C3).

No other filed statement is a special case of a more general one that the sources support:
- the constants of 1.1 (n = QN_(10^9), the bound Cloud_(6.5·10^8), the rounding at the index
  650000001) are parameters fixed by the suppliers' stage limits, as ExistenceOfInitialSquares'
  brief records;
- 1.2 and 1.3 are stated at every parameter (1.3 uniformly in u, K and B);
- 2.5 holds for every number field F and every d. With AbelianTorsorPointsPartV 6.15(d) (its G1)
  the field F₀ of the requests can be ℚ, so F′ = F(i) suffices. The design may record this as a
  Remark; the filed statement stays as filed.

## Final targets

All as filed (whole statements in `filed.md`), at the OAI26lib declarations below, with the ids of
C1, the citations of C2 and the form of C3. Statuses as filed except 1.4.

**Layer 1, the arena step.**
- **1.1** The spectator. There is a spectator (Σ, n) with n = QN_(10^9) and |Σ|ₕ ≤ Cloud_(6.5·10^8)
  in ℝˢ; hence for every number field K ∈ Amb Galois over ℚ in which −1 is a square, the script
  (K, Σ, n) is invited and has Room. T1 given the cited statements. (ShaFiniteness/Assembly/Guests.lean
  `Assembly.spectator`; the rounding: ShaFiniteness/ActData.lean `upDySpec`.)
- **1.2** No seed output at large elliptic parameters. Under TapeTheory, FlagTheory, InitialTheory,
  OpsTheory, Tensorization, EdgeCollision and Access: for every metrized theta model E of an elliptic
  curve over ℚ, for all large u, SeedOutput(E, u) fails. Keep the filed order of quantifiers. T1
  given the seven classes. (ShaFiniteness/Assembly/Top.lean `Assembly.impossible`.)
- **1.3** The arena step from seven classes. Under the same classes with EdgeCollisionV and AccessV:
  the arena step holds with the constant 10^30·C, C the constant of (I). Keep the filed comparison
  (a)–(d) of 1.2 and 1.3. T1 given the seven classes. (ShaAV/SF/Assembly/Top.lean
  `Assembly.impossibleV`; the class: ShaAV/SF/ArenaImpossible.lean `ArenaTheory`.)
- **1.4** The term of the arena step, in the form of C3: under PrismAPI and WAPI, the arena step
  holds. The list of the nineteen suppliers, their order and the filed Check are kept, each at its
  owner (Boundaries, C4). T2 given the named inputs, the listed terms and the two hypotheses.
  (ShaAV/SF.lean `arenaTheory`; Initial/Launch.lean, the instance of InitialTheory; Initial/Produce.lean
  `produce`; RankCircuits/Analytic/Zeta/PNT.lean `basic`.)

**Layer 2, the period bound.**
- **2.5** (a) Hard on multiples at M: definition. (b) The junction: under TorusKit, ArchTorusKit,
  MetricKit, the class of approximation, the matrix theory and the arena step, for X standard and
  simple, F ∈ Amb a number field, d : X defined over F and Facts(X), there are a number field
  F′ ⊇ F and M₀ such that for every M ≥ M₀ no twist of X_F′ killed by M is hard on multiples at M.
  T1 given the six classes. (ShaAV/Bridge/Contradiction.lean `HardScaled`, `bounded`.)
- **2.6** The period bound (J), the headline. Under the six classes, for every simple standard
  ambient abelian variety X and every number field F ∈ Amb with d : X defined over F, X_F is not
  unbounded: the instance of NoSimpleBad (AmbientAbelianVarietiesPartV 3.11(a)). T1 given the six
  classes and 2.5. (ShaAV/Bridge.lean `noSimpleBad`; ShaAV/NoSimpleBad.lean `NoSimpleBad`.)

**Layer 3, the finiteness statements of Part I** (new).
- **3.7** (a) G1. (b) G2. (c) G3.

**Closing subsection, as filed.** The manuscript's last argument (OAI26TSF, proof of Theorem 1.1
in Section 30, pp. 599–600) against 1.2, 1.3, 2.5 and 2.6, with differences (1)–(7). Cite the
manuscript by statement and printed page: Theorem 1.1 (p. 1), (1.1) (p. 2), Lemma 1.3 (p. 3),
Proposition 2.24 (p. 40), Theorem 7.2 (p. 128), Theorem 21.3 (p. 517), Theorem 22.2 (p. 528),
Proposition 23.4 with its proof (pp. 534–535), Theorem 29.1 (p. 595). Status: the manuscript
states.

## Suppliers

| Supplier | State | Ids used | For |
| --- | --- | --- | --- |
| TateShafarevichFiniteness | main | 2.1, 2.2; Scope and ownership, Downstream consumers (prose) | G1 (the base) |
| AmbientAbelianVarietiesPartV | board design #45417 | 1.2(a), (c), (d), 1.3(c), 1.4(d), 2.5(c), 3.10(e), 3.11(a), (d)–(f), 4.14(c)–(d) | 2.5, 2.6, G1 |
| AmbientAbelianVarietiesPartII, PartIII, PartIV | board designs | II 5.4(b); III 2.6(c), (e); IV 2.6(a)–(c), 2.7(b)–(c) | 2.5, 2.6, G2 |
| ArcsAndDiscsOnAmbientAbelianVarietiesPartIII | board design #43382 | 2.14 | G2 |
| AbelianTorsorPointsPartV | board design #45465 | 1.1(a)–(b), (d), 2.3(a), (c)–(e), 6.15(c) | 1.3, 2.5, G2 |
| AbelianTorsorPointsPartVI | board design #45463 | 1.2(b), 1.3(c), 2.4–2.5, 3.6, 3.7, 3.9(b), 3.10(b)–(c), 4.11(a), 6.19(b) | 1.3, 2.5, 2.6 |
| TorsionGridTransferMatricesPartV | target #45538 (submitted) | 2.4(a)–(c), 2.5(e)(iii), 2.5(f) | 1.3, 1.4, 2.5, G2 |
| EllipticCurveTorsorPoints, PartV | board designs #43338, #43348 | I 1.1; V 1.1(b), 1.3(a), 1.3(c)–(d), 5.20(b)–(d) | 1.2, G3 |
| TensorizationAndEdgeCollisions, PartII | board designs #45786, #45804 | I 1.1(b), 1.2(d)–(e), 3.5; II 2.3(b), 3.5 | 1.2–1.4 |
| PreparationAtComplexPlaces, PartIII | board designs #45826, #46451 | I 1.1(c), (h); III 4.6(c) | 1.2–1.4 |
| SwitchActivationAndDetection, PartIII, PartIV | targets #45539, #45541, #45542 (submitted) | I 3.3(h); III 1.2(a)–(b); IV 4.4(f) | 1.2–1.4 |
| SwitchActivationAndDetectionPartV, PartVI | targets #45543, #45544 (claimed, no brief) | V filed §§1(i), 4; VI filed §§1(b), 3(a), 3(c)–(d), 4(k) | 1.2–1.4 |
| ExistenceOfInitialSquares | board design #45324 | 1.2(a), 1.3(a), 2.4(a), 6.23 | 1.1, 1.4 |
| HyperfiniteLengthCategories, PartII | board designs (ORDER 529, 527) | I 2.4, 2.5, 3.6(c), 3.7(d); II 1.1(a), 5.14(b), (d) | 1.1 |
| LocalDifferentsThroughEmbeddings | board design #43302 | 1.2(a) | 2.5 |
| PressureLawsAndTaggedPackets, PartIII | open PRs #7656, #8415 (ORDER 62, 559) | 2.1 (WAPI); III 3.7 (PrismAPI); 5.4, 5.8, III 3.8, 4.9(c)–(d) in prose only | 1.4, G2 (C3) |
| Roadmap of board systems; ArithmeticSystemsOnShiftedLattices | nowhere | named inputs in words (C4) | 1.1–1.4 |

Library suppliers, all checked at the pins:
- Mathlib: `exists_nat_pow_near` (1.1); `IntermediateField.finiteDimensional_sup` and
  `Complex.isIntegral_I` (2.5 step 3; the collection's Lean uses the deprecated alias
  `Complex.isIntegral_rat_I`, so cite the current name); `Chebyshev.theta` and
  `Chebyshev.isEquivalent_theta_id` (1.4, deep term; C8).
- Tau Ceti: `WeierstrassCurve.sha` (G3, through EllipticCurveTorsorPointsPartV 5.20(d)).

No addition is requested: the filing writes none. Every cited statement was found where it is cited,
under the family's id rule (report). The only exceptions are the Part I ids (C2) and the three
suppliers that exist nowhere (C4).

## Consumers

- No roadmap is a consumer on a *Needs:* line. This part is the last of its family: every other part
  is its supplier.
- TorsionGridTransferMatricesPartV's filing says "its term is TateShafarevichFinitenessPartII §4". Its
  brief turns that into prose ("plans"). TensorizationAndEdgeCollisionsPartII,
  EllipticCurveTorsorPointsPartV, AbelianTorsorPointsPartV/PartVI, AmbientAbelianVarietiesPartV and
  the PreparationAtComplexPlaces and SwitchActivationAndDetection parts name this part in prose as
  the place where their located declarations are applied. Those mentions point forward and are not
  edges.
- TateShafarevichFiniteness (main) is earlier and keeps its predicates. G1 lands on them. A later
  revision of its Provenance may point here in prose.
- Roadmaps stated "given finite Ш" (EllipticCurves Layer 7, HeightsRationalPointsAndObstructions
  §3.17b and others) keep their hypotheses. G1–G3 are implications from classes or from PrismAPI and
  WAPI, and discharge nothing.

## Sources

Both texts were fetched through the sources service from the authors' own repository `openai/math`
at commit 25d68c0 (Apache-2.0, licence class author-page, certified) and recorded in
`packages/TateShafarevichFinitenessPartII/sources.toml` under the family's keys. Nothing is missing,
so no `needs-references.toml` was written.

| Key | Work | Locators |
| --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint of December 19, 2026 (machine-written, not refereed) | Theorem 1.1 (p. 1); (1.1) (p. 2); Lemma 1.3 (p. 3); Proposition 2.24 (p. 40); Theorem 7.2 (p. 128); Theorem 21.3 (p. 517); Theorem 22.2 (p. 528); Proposition 23.4 and its proof (pp. 534–535); Theorem 29.1 (p. 595); Section 30, proof of Theorem 1.1 (pp. 599–600). Printed pages equal page positions. A comparison only, never a route input. |
| OAI26lib | OpenAI, formal library in `openai/math`, folder `lean/OAI/NumberTheory` | ShaFiniteness/Assembly/{Guests, Top}.lean; ShaAV/SF/Assembly/Top.lean; ShaAV/SF.lean; ShaAV/SF/ArenaImpossible.lean; ShaAV/Bridge/Contradiction.lean; ShaAV/Bridge.lean; ShaAV/NoSimpleBad.lean; ShaFiniteness/ActData.lean; ShaFiniteness/Initial/{Launch, Produce}.lean; RankCircuits/Analytic/{PNT, Zeta/PNT}.lean |

No book or paper is cited. The standard facts used (powers of 2 between x and 2x, composita of number
fields, θ(y) ∼ y) are Mathlib's.

## Risks

- **R1. Suppliers not yet written.** Every supplier but Part I and two Mathlib facts is a board
  design, a target or a pull request. SwitchActivationAndDetection Parts V and VI have no brief, and
  the roadmap of board systems and ArithmeticSystemsOnShiftedLattices exist nowhere (C4). Their ids
  may move when their briefs or READMEs land; the Conventions table then follows them. The routes of
  1.2–1.4 rest on four classes from a roadmap that does not exist (TapeTheory, FlagTheory, OpsTheory,
  InitialTheory) and on nineteen terms, fourteen of them instances, most from that roadmap.
- **R2. The filed §4 asks for no hypothesis (C3).** A reviewer reading only the filed text may ask for
  the unconditional term. The README must say why it is not stated, citing the briefs of C3.
- **R3. The filed Part I ids (C2).** Each filed "Part I §…" names a section that does not exist on
  main. A design that keeps them leaves (J), (B), (LF+) and the second joint without a resolvable
  citation. Use the table.
- **R4. The headline is conditional for good.** NoSimpleBad's only known proof is the collection's,
  machine-written and unrefereed. 2.6 takes six classes, and G2 replaces them by PrismAPI and WAPI,
  whose route in the collection passes through its claimed Riemann hypothesis (Part I, Scope and
  ownership; PressureLawsAndTaggedPackets 5.4). The README must not present finiteness of Ш as
  proved here. The family delivers implications only.
- **R5. Acceptance test (C8).** Only the three Mathlib-level statements are statable. If a reviewer
  asks for the headlines in Lean, they need the ambient model, the parameters and the classes, which
  are in no pinned library.
- **R6. Universe.** G1 holds for number fields in `Type` only. TateShafarevichFiniteness 2.1 is
  quantified per universe. Every number field is isomorphic to one in `Type`, but carrying Ш along a
  change of universe needs transport lemmas for abelian varieties and Galois cohomology that no
  supplier states. The design states universe 0 and says so. It may add the transport only as a
  separately routed target.
- **R7. Source edition.** All locators are for commit 25d68c0. The collection has replaced earlier
  editions of its manuscripts. If the folder is replaced, re-read the statement numbers and file
  paths.
