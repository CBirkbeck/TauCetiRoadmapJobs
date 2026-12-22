Verdict: part-ii
Name: VerticalFluxReductionPartIII
Base: VerticalFluxReduction
Owner: none

# Vertical flux reduction, Part III: tight strata of a band, the compiled action on the one-cell object, deliveries and mixing, and the vertical flux reduction

This target was filed as board issue #42193. The filed text (`packages/VerticalFluxReductionPartIII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C11 and the general statements G1–G2 below. The report
(`reports/TARGET-VerticalFluxReductionPartIII.md`) records the searches and the checks.

The most important items:
- **Verdict.** This is Part III of the three-part family whose Part I is VerticalFluxReduction
  (design #43217). Part I's brief makes Parts II and III `part-ii` on it, as the board does for its
  other families. No roadmap on main, in an open pull request, on the board or in the pinned
  libraries owns tight strata of a band, the plate of a band, the compiled action, deliveries or the
  reduction.
- **The headline is §18, an implication.** From the strictification theorem (Part I §7(c)) and the
  extraction theorem (ExtractionOfGaussianFlags §8) it derives the flux theorem (Part II §3(b)).
  RestrictionToSynchronizedIntervals Parts II and VIII cite it by this number.
- **C1.** Parts I and II and RestrictionToSynchronizedIntervals II and VIII cite §§6, 13, 14–17 and
  18 by their filed numbers. Keep every section number and clause letter.
- **C7.** Several words and letters name two or three objects inside this part's own statements:
  *port* (§7 against the Port of §12(c)), *deck* (§16 against deck_I), *valid* (cuts, §4, against
  requests, §18), *slot*, *cell*, *post*, *read*, *graph*, *plot*, *left/right*, *band*, *D*, and
  the letters t, r, u, w, n, K. The design gives each object one name.
- **G2, the supplier addition.** The filed addition "approaching the nonpositive orthant with pure
  responses" goes to RegretMinimizationAndEquilibria §1.5 (on main). No roadmap and neither pinned
  library states it. I checked its route; its scalar step is Tau Ceti `TauCeti.max_add_sq_sub_bounds`.
- **R1.** Every supplier except RegretMinimizationAndEquilibria is a board design or target that is
  not yet written (Parts I–II, HyperfiniteLengthCategories I–III and VI, ExtractionOfGaussianFlags,
  RestrictionSpacesOfStations, InterpolationAtRetainedPlaces, ObstructionToMixing II–III,
  GlobalAndLocalRegisters, SimultaneousArithmeticRealization). At the pins, `Suggested.lean` can
  state G1 and standard forms only. The headline becomes statable when those parts exist.

## Scope

**The family.** VerticalFluxReduction is a family of three parts. This target is Part III.

| Part | Roadmap | Target | Subject |
| --- | --- | --- | --- |
| I | VerticalFluxReduction | #42191, design #43217 | integer matrices acting on powers; tools for cuts and sectors; plates, strictifications and the strictification theorem (stated in its §7(c), proved in its §13) |
| II | VerticalFluxReductionPartII | #42192 (claimed, no brief yet) | requests and the flux theorem (its §3(b)); the prediction of heights (its §8); scores along moves; peaks; bands and the band theorem (its §19(e)) |
| III | VerticalFluxReductionPartIII | #42193 (this) | tight strata of a band; the plate of a band and its strictification; the compiled action; deliveries; mixing; the vertical flux reduction (§18) |

The family restates the collection's Lean form of M2 Theorem 12.3 "Vertical flux" (p. 329) together
with the passages of M2 §18 and M1 §3.7 that choose one interval for all menus. Its headline is the
reduction proved here:
- **The vertical flux reduction** (§18). If every plate has a strictification (Part I §7(c)) and
  the extraction theorem for Gaussian flags holds (ExtractionOfGaussianFlags §8), then the flux
  theorem holds (Part II §3(b)). The flux theorem is (P) ∧ (A): (P) the prediction of heights,
  which uses neither hypothesis (Part II §8); (A) under the regime (Part II §1(a)), every request
  that is valid and has a setup has an answer for every template (Part II §§2, 3(a)).

Library: the theorem reduction in `EllipticRank/Flux/Main.lean`, whose two hypotheses are Part I's
Plate.Theorem and ExtractionOfGaussianFlags' Solver. Part I §13 proves the first by a closed term,
and ExtractionOfGaussianFlagsPartVI §17 the second. The filing leaves their composition with §18 to
its consumers. The design may record it in one sentence of prose, with no Needs edge to
ExtractionOfGaussianFlagsPartVI (C3).

**Why `part-ii`.** The family is Part I's. Part I's brief (`packages/VerticalFluxReduction/target.md`
on the board's main) says "Parts II and III (#42192, #42193) are later parts, by the board's
convention `part-ii` on this one". The same holds in the other families on the board
(ExtractionOfGaussianFlags, RestrictionSpacesOfStations, InterpolationAtRetainedPlaces). This part
starts where Parts I and II stop:
- it builds a plate (Part I §7(a)) from a band (Part II §18(a));
- it applies Part I's strictification theorem to that plate (§13(b));
- it proves the flux theorem that Part II states (§18).

**No merge, not a duplicate.** I compared the target by mathematical object and by library file
with every open target and design on the board (report, "Consolidation").
- *Parts I and II* (#42191, design #43217; #42192) restate other files: Part I `EllipticRank/HX`
  and `PlateBuild`; Part II `Flux/{Request, Target, Predict, Seat, Moves, Score, Packing, Slots,
  Price, Security, Menu, Rated, Potential, Peak, Tiny, Atlas, Band, Mesh, …}`. This part restates
  the 26 files of `EllipticRank/Flux` listed under OAI26lib (Sources). No other target lists
  them.
- *ExtractionOfGaussianFlags* (design #43145) defines its own submodular bands, vertical arrows,
  windows, recipients, equipment and no-port (its §§3, 5). §9 here builds one vertical arrow and
  proves one object equipped; it does not restate the definitions.
  ExtractionOfGaussianFlagsPartII §3(a) proves that meets and joins of tight sectors of such a band
  are tight. §2(c) here proves a more general exchange statement for this part's own slack before
  any band in that sense exists (§9(b)). The design names the relation in a Classification line
  (C4).
- *ObstructionToMixingPartIII* (design #43029) owns Active and the veto (its §21) and the clock
  (its §20). §12 here applies them. Its brief lists this part as a consumer of §§20, 20(a), 21(a),
  21(b). It records that M2's approximate form of Theorem 12.9 is not adopted, and that the
  vertical realisation is this family's.
- *ObstructionToMixingPartII*, *SimultaneousArithmeticRealization* (designs #43028, #42823) own
  actions of a stock, signed cell tables, scalars and readiness. §12 applies them.
- *InterpolationAtRetainedPlacesPartIII* (design #43091) has a different action on a housing
  (`Gate/Unwrap.lean`). Its brief says that `Flux/Action.lean` and `Flux/Unwrap.lean` are this
  part's.
- *GlobalAndLocalRegisters* I and V (designs #42955, #43014) own mills and the delivery class. Their
  briefs say that the "delivery of d for t" here (§13) is another object.
- *ObstructionToMixing* (design #43013) names this part's mixing as a different object from its
  own packing by leakage.
- *Libraries and roadmaps.* No roadmap states a vertical flux, a flux theorem in this sense, tight
  strata, an interval category, or a compiled action. The flux theorem of SymplecticGeometry (the
  flux of symplectic isotopies) is unrelated. Mathlib and Tau Ceti have no length categories. Approachability
  appears only as RegretMinimizationAndEquilibria §1.5, whose mixed form is not the pure-response form
  this part needs (G2).

**What this part owns.** The eighteen filed sections in four layers, with their filed numbers (C1).
Recommended titles, by the mathematics (C8):

| Layer | § | Recommended title | Status |
| --- | --- | --- | --- |
| 1. Near-maximal sectors of a band and their length | 1 | Slack, level and rival of sectors of powers, normalised by the throughput of the band; tight sectors | T1 |
| | 2 | Exchanges of sectors; the length of tight sectors is monotone and modular | T1 |
| | 3 | Leakage of tight sectors: the width, cash and absorption inequalities | T1 |
| 2. The plate of a band and its strictification | 4 | A subquotient of V × V whose cuts code the tight sectors | T1 |
| | 5 | Integer matrices on coded cuts; meets of legal families of coded tight cuts | T1 |
| | 6 | The plate of a band | T1 |
| | 7 | Strictifications of the plate: zones and subobjects of tight sectors | T1 |
| | 8 | The induced action of integer matrices on the subobjects | T1 |
| | 9 | The one-cell object: dimension one, vertical arrows onto every power, equipment | T1 |
| 3. Compiling endomorphisms of the stock | 10 | Pointers, their tracks and traces | T1 |
| | 11 | Graphs of endomorphisms; the compiled operator is a ring homomorphism | T1 |
| | 12 | The compiled action of a stock; the veto excludes a port | T1 |
| 4. Deliveries, mixing over menus and the reduction | 13 | Deliveries for every menu, from the extraction theorem | T1 |
| | 14 | Maxima with a floor; slips and their packing | definitions; T1 |
| | 15 | The loss of a slip; fair slips; a delivery gives a slip of loss at most 0 | definitions; T1 |
| | 16 | Approachability over histograms of tests | definitions; T1 |
| | 17 | Mixing fair slips into an answer | T1 |
| | 18 | The vertical flux reduction | T1 (headline) |

**Boundaries.**
- *Not here:*
  - the strictification theorem (Part I §§7(c), 13) and the extraction theorem
    (ExtractionOfGaussianFlags §8, ExtractionOfGaussianFlagsPartVI §17). They are the two hypotheses
    of §18 and are never proved here;
  - the flux theorem's statement, the prediction of heights and the band theorem (Part II §§3(b), 8,
    19(e)). §18 cites (P) from Part II §8, and §13(b) takes a band from Part II §19(e);
  - Active, the veto and the clock (ObstructionToMixingPartIII §§20–21); readiness
    (SimultaneousArithmeticRealization §2(e)).
- *Imported by name and section (Suppliers):*
  - every object of HyperfiniteLengthCategories I–III and VI;
  - powers, bands, vertical arrows, windows, recipients, equipment, no-port, Output and templates
    (ExtractionOfGaussianFlags §§1(d), 3, 5, 6(b), 9(a));
  - whole objects and byMap (RestrictionSpacesOfStations §13);
  - inputs, depth completeness and mills (GlobalAndLocalRegisters §§5, 11, 13);
  - pools, paints and Prediction (InterpolationAtRetainedPlaces §21);
  - actions of a stock and the closure of scalars and signed cell tables (ObstructionToMixingPartII
    §§1–2);
  - environments, stocks and signed cell tables (SimultaneousArithmeticRealization §§1–2).
- *Owned by a supplier through an addition:* G2 (RegretMinimizationAndEquilibria §1.5). §16(a), (c)
  apply its transfer.
- *Compared only, never on a Needs line:*
  - DimensionModulesAndDefinableSubspacesPartII §12.1 (the Classification of §4);
  - ExtractionOfGaussianFlagsPartII §3(a) (the abstract meet/join closure, C4);
  - ActivationOfProjectedProductsPartII §14(a), (c) (inside readiness, Scope only);
  - the manuscripts (C9).

### Conventions binding on the design

**C1. Section ids.** Keep §§1–18 and every clause letter. New clauses take the next free letter or a
prime. As in Part I's brief, each section may be `### k.n` with n the filed number (Layer 1 = 1.1–1.3,
Layer 2 = 2.4–2.9, Layer 3 = 3.10–3.12, Layer 4 = 4.13–4.18), and the Conventions say once that
`§n(x)` is clause (x) of section k.n. Filed targets that cite this part (read in their issue texts):

| Citer | Ids cited |
| --- | --- |
| VerticalFluxReduction (#42191) | §18 (Scope) |
| VerticalFluxReductionPartII (#42192) | §6, §13, §§14–17, §18 (Scope; the route and status of its §3(b)) |
| RestrictionToSynchronizedIntervalsPartII (#42328) | §18 (the flux theorem, "proved in VerticalFluxReductionPartIII §18") |
| RestrictionToSynchronizedIntervalsPartVIII (#42334) | §18 (hypothesis (i) of its arrangement) |

**C2. Citations of the sources.**
- M2 (OAI26TSF) and M1 (OAI26BSD) are cited by printed number, paragraph title and printed page,
  never by the lines of `build/main.tex` that the filing gives. Printed pages equal page positions
  in both PDFs (running heads checked, report). The filed locators map as follows:

  | Filed | Printed locator |
  | --- | --- |
  | M2 l.23168 | Theorem 10.7 "Simultaneous optimization on diagrams", p. 274 |
  | M2 l.27765 | Theorem 12.3 "Vertical flux", p. 329; its paragraphs "Lifting cuts to the original category" and "Computing with cuts and adding flags", p. 330 |
  | M2 l.27909 | Definition 12.4 "Slack at a parameter", p. 331 |
  | M2 l.28039 | inequality (12.1), p. 332 |
  | M2 l.28053, l.28077 | Definitions 12.5 and 12.6 "Tight cuts and flux", p. 333 |
  | M2 l.28107 | the paragraph "Additivity of flux on intervals" (§12.2), p. 333 |
  | M2 l.28142 | Definition 12.7 "The interval category", p. 334 |
  | M2 l.28239 | the paragraph "The quotient by objects of flux zero", p. 335 |
  | M2 l.28512 | Theorem 12.9 "Obstruction to mixing", p. 338 |
  | M2 l.40232 | Proposition 18.3 "Choice of the intervals", p. 477 |
  | M2 l.40817, l.40842 | Theorem 18.5 "Simultaneous intervals" and §18.4, p. 484 |
  | M1 l.7837, l.7877 | Theorem 3.65 "A common interval with matching" and §3.7.2, p. 88 |
  | M1 l.8088 | Definition 3.66 "Coarsening and strictification", p. 91 |

- The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by
  line. I checked 82 filed declaration locators in eleven files at the commit (report, "Library checks"):
  each line names the declaration the filing says, and none of the eleven files contains `sorry`.
  Examples: Flux/Stratum (step, step_size, slack, level, rival, Crisp, Tight, conservation, submod,
  nn, tight_s, Crisp.compete, Crisp.holds); Flux/Action (Motion, scalar, gate, action, active,
  noPort); Flux/Main (reduction).
- Library names are written in plain type, as Part I's brief does, so that the gate does not read
  them as pinned-library names. ER = `lean/OAI/NumberTheory/EllipticRank`, as filed.

**C3. Direction of supply.**
- Needs lines cite only:
  - earlier sections of this part; Parts I and II;
  - HyperfiniteLengthCategories I–III and VI;
  - ExtractionOfGaussianFlags §§1(d), 3(a)–(c), 5(a)–(c), 6(b), 8, 9(a);
  - RestrictionSpacesOfStations §13; InterpolationAtRetainedPlaces §21;
  - ObstructionToMixingPartII §§1–2; ObstructionToMixingPartIII §§20–21;
  - GlobalAndLocalRegisters §§5, 11, 13; SimultaneousArithmeticRealization §§1–2;
  - RegretMinimizationAndEquilibria §1.5 with G2;
  - Mathlib and Tau Ceti.
- Scope or prose only, never a Needs line:
  - ExtractionOfGaussianFlagsPartVI §17 (the proof of the extraction theorem);
  - ActivationOfProjectedProductsPartII §14 (inside readiness);
  - SamplingFromExpandingNets §6 (ports, inside the veto and no-port);
  - the consumers (RestrictionToSynchronizedIntervals II and VIII and the end goals).
- Classification only: DimensionModulesAndDefinableSubspacesPartII §12.1 (§4);
  ExtractionOfGaussianFlagsPartII §3(a) (§2(c), C4).
- *Merge order.* This part comes after every supplier above, among them Parts I and II, and before
  RestrictionToSynchronizedIntervals II and VIII. None of the suppliers cites this family: their
  briefs and filings list it as a consumer only. Parts I and II cite no RestrictionToSynchronizedIntervals
  part, so there is no cycle.

**C4. Cite what the suppliers state; do not derive it again.**
- *Part I §7(d) and its lattice form (Part I's G2).* In every strictification, pass is monotone on
  tight cuts, keeps joins, and pass(U) ≤ pass(V) iff ℓ(U ⊓ V) = ℓ(U). The valid cuts are the tight
  cuts of the band's plate (§6(b)), and wrap carries ⊓, ⊔ and ≤ of tight sectors to those of codes
  (§4(b)). So the join clause and the monotone clause of §7(a), and the criterion behind §7(c), are
  Part I §7(d) composed with §4(b). The filed two-line dimension routes are correct. The design
  cites Part I §7(d) and gives the composition.
- *HyperfiniteLengthCategoriesPartVI §14(a)* for through(a, b) and dim obj(through(a, b)) =
  D(b.lo, a.hi) (§§3, 13), as filed.
- *ExtractionOfGaussianFlagsPartII §3(a)* proves meets and joins of tight sectors tight for every
  band in the sense of ExtractionOfGaussianFlags §3(a). §2(c) is needed before §9(b) builds such a
  band, and it is more general: it covers exchanges along moves between different powers. Keep §2(c)
  as filed, and add a Classification line: on the band of vertical(A) (§9(b)), its meet/join clause
  is that section's.
- *Part II's peaks and scores.* §1(b) is the band's gain (Part II §18(a)), and §1(c) uses that scores
  of powers scale by res|I|ₕ (Part II §10(d)). Cite them; do not reprove them.

**C5. Statuses.**
- As filed, every section is T1: each route is complete from Mathlib, the cited sections and
  earlier sections. §14(b), §15's definitions and §16's definitions of histograms, listings and the
  approachability property are definitions.
- §18 is an implication, proved here; its two hypotheses are the strictification theorem and the
  extraction theorem. The README never calls the flux theorem proved here without those
  hypotheses.
- No deep term occurs. Readiness (SimultaneousArithmeticRealization §2(e), with
  ActivationOfProjectedProductsPartII §14(a), (c)) enters only through "a ready table is a signed
  cell table" (§12(b)).
- *Not adopted: M2 Theorem 12.3 as a functor.* M2 states a functor F with a vertical realisation;
  the collection's Lean proves the reduction without F, with one band per menu, no Serre quotient
  and no minimax (filed differences of §§1, 6, 11, 17, 18). No source route proves the functor
  form, so it is not a target. §18's comparison paragraph says so.

**C6. Scales and constants.** The Lean closes its size conditions by growth tactics and transfer.
The design writes each inequality out with its constants and names the clause of
HyperfiniteLengthCategoriesPartII §14 behind it, as the filing does. One table in the README's
conventions states each scale once:
- ledgerD = QS_510000000 ≤ EjS_5 (compile) < EjS_6 < EjS_8 (activation; the precision "scope" of
  §10) < EjS_10 (fee) < EjS_14 (pay) < EjS_17 (synchronisation) < EjS_50 ≤ z.G;
- tier_n = res(Ej_n); Pad = [EjN_6], Round = [EjN_10], Big = [EjN_12], Page = [EjN_19];
- iterCap = Slack_680000000 ≼ z.A (the regime);
- (Z1)–(Z4) of the filing.

I checked (report):
- §1(b)–(c) (the gain, the identity of slack, level and rival, and level(n^I) = res|I|ₕ);
- §3(a) (D(n^I.lo, s^I.hi)/unit ≤ 16·res|I|ₕ from the gain);
- the clock arithmetic of §12(c) (q = n and Ej_0 = Q_510000000 = n^(2^20));
- all five comparisons of §15(a) and the bound of §15(c);
- the three comparisons of §16(c);
- §17(a) and the final comparison of §17(c).

**C7. One word, one object.** The design gives each object below its own name in prose. The library
name stays as the declaration name, and each supplier homonym is named once.
- *Clashes inside this part's statements* (must be resolved):
  - *port*: a port w of b (§7, a strictification of the band's plate) against Port(clock(h), O)
    and "no port" (ExtractionOfGaussianFlags §5(c), ObstructionToMixingPartIII §21(b)), which §12(c)
    uses about the same object. The port(A) of a layout (GlobalAndLocalRegistersPartII §4(b), used
    in Part I) is a third meaning. Name §7's object by what it is, for example "a strictification of
    the band's plate".
  - *deck*: deck_I, the seat on V^I (Part II §9(b), used in §§1–17), against §16's deck, a map
    from files to words. Rename §16's, for example "a listing".
  - *file*: §16's file is a histogram of tests (G2 calls it h). Call it a histogram.
  - *valid*: valid cuts (§4) against requests valid for a pool (Part II §2(a); §18).
  - *tight*: tight sectors (§1) against the tight cuts of a plate (Part I §7(a); here the valid
    cuts, §6(b)) and the tight sectors of ExtractionOfGaussianFlags §3(a) (the same sectors for the
    band of §9(b)). Part I's brief asks for "tight for p" for the plate.
  - *band*: the band b of a menu (Part II §18(a)) against the bands of ExtractionOfGaussianFlags
    §3(a), both in §9(b).
  - *slot*: slot(A) = tray^A (§6) against slot of Part I §2(a), the slots of packings (Part II
    §10), and the slots of a stock's tables (SimultaneousArithmeticRealization §2(a), in §12).
  - *cell*: the wire ★Unit (§9) against the cells and signed cell tables of
    SimultaneousArithmeticRealization (§12).
  - *post*: post(x) ⊆ room(A) (§7(c)) against post(u, a) and pre(a, u) of ObstructionToMixingPartII
    §2(c)–(d), cited in §12's route.
  - *read*: read(x) = pass(wrap x) (§7) against read(d) of a paint (Part II §1(b),
    InterpolationAtRetainedPlaces §21), in §18's statement (P).
  - *graph*: graph(f) = trace(plot f) (§11(b)) against the graph of a map (Part II §§1(b), 2(a)).
  - *plot*: plot(f) (§11(b)) against the plots of the legality calculus (HyperfiniteLengthCategories
    §11).
  - *fork, left, right*: fork(F, H) and the arrows left = fst, right = snd (§11) against the fork,
    left and right of ExtractionOfGaussianFlags §1(c) and the scores left_t, right_t of §1.
  - *D*: the menu's score D(·) and the leakage D(·, ·), both in §3's excess, against the scale D of
    Part I and the control scale of ExtractionOfGaussianFlags §3. Part I's brief and
    ExtractionOfGaussianFlags' brief ask the same.
  - *scope*: the precision at EjS_8 (§10) against scope(E.g, E.x) and scopes of Part I §§10, 13.
  - *slack*: slack(x) against the constants Slack_i, SlackS_i (HyperfiniteLengthCategoriesPartII
    §14(d)), both in §§1, 9 and 16.
- *Letters.* Each section keeps one object per letter:
  - t is the tilt and the template (§§13–18);
  - r is the pool, a window (§13's route) and a motion (§12(b));
  - u is a guarded sector (§10(a)), a table (§§13–14) and a payoff (§16 and G2);
  - w is the port, a sector (§§2(a), 3(a)) and a weight (G2);
  - n is the north, ObstructionToMixingPartIII's n = 2^bit (§12(c)) and the number of tests (G2);
  - K is the category of the port, Part II's index type K, §14(c)'s K, the number of rounds (G2)
    and HyperfiniteLengthCategoriesPartII's K = 510000000;
  - e, q, h, a, c, f, b, L, H, N, S each name two or three objects, as listed in the report.
  The design fixes a notation table, coordinated with Part II's design, which uses t for tilts
  (its §12) and templates (its §3).
- *Other homonyms, named once:* delivery (§13) against the delivery class of GlobalAndLocalRegisters;
  width (§14) against §3's width inequality; fair (§15) against Fair of RestrictionSpacesOfStationsPartVI;
  loss (§15) against Part II §16(d)'s generic loss, of which it is an instance; unit (step/2) is the
  unit of the vertical arrow of §9(b), not the unit of a precision (HyperfiniteLengthCategoriesPartIII
  §1).

**C8. Titles by mathematics.** Layers and sections take the recommended titles above, or others
named by their mathematics. Library words may stay as names of the objects they denote, never as
titles: tray, roof, sill, box, reveal, close, release, wrap, port, room, post, stone, coil, pointer,
eye, back, track, trace, fork, plot, chart, compile, motion, slip, alarm, reel, pad, trial, yield,
file, deck, sessions, mix, clear, crisp, rival.

**C9. The manuscripts are comparisons.** The filed "Manuscript … Differences" paragraphs compare with
M2 and M1 at the printed locators of C2. They are not statements of this roadmap and stand on no
route.

**C10. The acceptance test.** See R1–R2.
- At the pins, `Suggested.lean` states G1, the exact exchange principle, over Mathlib and Tau Ceti
  (`TauCeti.IsSubmodular`), with no sorry'd data and no `set_option`. The design may add standard
  forms of §14(a) (the maximum with a floor over a finite type) as checks.
- It records the headline §18 as not statable until its suppliers exist. Once they exist, §18 is an
  implication between two propositions: Part I's "every plate has a strictification" and
  ExtractionOfGaussianFlags' extraction theorem imply Part II's flux theorem.
- G2 is RegretMinimizationAndEquilibria's statement and goes into that roadmap's `Suggested.lean`,
  not this one's.
- *Choices are data.* §§7–12 take the strictification w as a parameter, and §13(b) obtains one from
  the existence statement of Part I §7(c). §§13, 16 and 17 are existence statements. No definition
  of the README or of `Suggested.lean` uses `.choose`. compile(f) (§11(b)) is the inverse of a
  bijection, and the design states it by its graph.

**C11. The addition (G2).**
- *Where.* RegretMinimizationAndEquilibria §1.5 (on main), a new bullet after the converse, as
  filed. A new §1.6 is also acceptable if that roadmap's maintainers prefer; consumers then cite
  §1.6.
- *Lean signature.* That roadmap's `Suggested.lean` signs §1.5 (`blackwell_approachability`,
  `blackwell_converse`), so G2 comes with two signatures. For example: (i) for
  `u : C → X → ℝ` with `[Fintype X]`, `|u c x| ≤ R`, and a response with `∑ x, w x * u c x ≤ 0`
  for every `w ≥ 0`, there is `c : Fin K → C` with
  `∑ x, (max (∑ k, u (c k) x) 0) ^ 2 ≤ K * (Fintype.card X * R ^ 2)`; (ii) the histogram condition
  implies the hypothesis of (i).
- *Needs.* RegretMinimizationAndEquilibria §§1.3, 1.5 (the comparison); Tau Ceti
  `TauCeti.max_add_sq_sub_bounds` (the scalar step of (i)); Mathlib `Nat.floor` (the rounding of
  (ii)).
- *No citation cycle.* G2 cites nothing of this family or of the hyperfinite framework. Its Checks
  use standard finite instances (G2, below).
- *Fallback.* If RegretMinimizationAndEquilibria does not take G2, this part states it as its own
  section before §16, with the filed route, and §16 cites it there.

## Final targets

Notation, scales and the suppliers' objects are as filed. **(H)** marks the headline. Library
locators are files under `lean/OAI/NumberTheory/EllipticRank/Flux` at commit 25d68c0 (C2).

1. **(H) §18, the vertical flux reduction.** Assume every plate has a strictification (Part I §7(c))
   and the extraction theorem for Gaussian flags holds (ExtractionOfGaussianFlags §8). Then the flux
   theorem (Part II §3(b)) holds:
   - (P) for every input z, mill m of z and pool r, Prediction(m, r) (InterpolationAtRetainedPlaces
     §21);
   - (A) for every input z with the regime, mill m, pool r and request a on m, if a is valid for r
     and has a setup, then for every template t of m.C there are a sector σ of V^Big (V the stock of
     a) and a legal table u : N → Sub obj(σ) such that:
     - σ.lo, σ.hi and every up(emit(u)(i)) are synchronised;
     - price_j(σ.hi) − price_j(σ.lo) ≤ 10·target_j·dim obj(σ) for every test j;
     - 1 ≤ dim obj(σ) and penalty(u) ≤ dim obj(σ)/100.

   (P) uses neither hypothesis (Part II §8). Route of (A): the job p = (a, r, validity, the doubling
   clause of the setup) (Part II §9(a)), §13(b), §17(c). Status T1. Library: Main (reduction).
   Comparison: M2 Theorem 12.3 (p. 329), Theorem 10.7 (p. 274), Theorem 12.9 (p. 338) and
   Theorem 18.5 (p. 484); M1 Theorem 3.65 (p. 88).
2. **§17(a)–(c), mixing into an answer.** If every menu of the job p has a delivery for the template
   t, the request of p has an answer for t (Part II §3(a)). Its parts:
   - (a) a slip at Big with the four bounds;
   - (b) security(U) ≤ tier_16 implies that U is synchronised.

   T1. Library: Answer (mix, clear, answer).
3. **§13(a)–(b), deliveries.**
   - (a) For a strictification w of the band's plate, Output(Deliver_w) (ExtractionOfGaussianFlags
     §6(b)) gives the menu a delivery for every template.
   - (b) Under the two hypotheses of §18 and a setup, every menu of p has a delivery for every
     template.

   T1. Library: Delivery (Delivery, delivery), Delivers (delivers).
4. **§12(b)–(c), the compiled action and the veto.**
   - (b) For a motion, the compiled action is an action of the stock on the one-cell object
     (ObstructionToMixingPartII §1), active at L′ (ObstructionToMixingPartIII §21(a)).
   - (c) For every setup, the one-cell object has no port (ExtractionOfGaussianFlags §5(c)).

   T1. Library: Action (Motion, action, active, noPort).
5. **§11(b)–(d), the compiled operator.** compile is defined on mobile endomorphisms of V. It is
   injective when the kernel is EjS_8-tiny, depends only on f, and is additive and multiplicative
   with compile(id) = id. id + id is injective on the one-cell object. T1. Library: Compile, Law.
6. **§9(a)–(d), the one-cell object.**
   - (a) It has dimension 1, and its I-th power is room(coil I).
   - (b) vertical(A) is a vertical arrow (ExtractionOfGaussianFlags §3(b)) at control scale ledgerD.
   - (c) Deliver_w is a recipient.
   - (d) The one-cell object is equipped for Deliver_w (ExtractionOfGaussianFlags §5(b)).

   T1. Library: Vertical.
7. **§§1–8, 10, 14–16, as filed** (T1, with the definitions of §§14–16):
   - §1(a)–(d): slack, level, rival; the gain; conservation and submodularity; tightness of n^I
     and s^I;
   - §2(a)–(d): exchanges; length, monotone and modular on tight sectors;
   - §3(a)–(b): width, cash and absorption;
   - §4(a)–(c): the tray and its codes;
   - §5(a)–(d): integer matrices on codes; meets of legal families;
   - §6(a)–(b): products of valid cuts; the plate of a band;
   - §7(a)–(c): read, rooms and posts;
   - §8(a)–(b): run_p and act;
   - §10(a)–(c): pointers, tracks and traces;
   - §14(a)–(c): maxima with a floor, slips and packing;
   - §15(a)–(c): loss, fair slips, and the slip of a delivery;
   - §16(a)–(c): approachability over histograms, fair families, and the bound after Round rounds.

**General statements (item 3 of the brief).** The filed statements are at the generality of their
sources, for every input, mill, pool, request, job, menu and band, and they stay final targets as
filed.
- **G1, the exact exchange principle** (final target here, statable at the pins; a clause of §2
  placed before (c), at the design's choice of letter or prime). It is the exact skeleton of
  §§1(c)–(d), 2(b)–(d), where the filing works with errors tiny at EjS_5 and removes them by taking
  residues.
  - *(a) Two sets.* Let α, β be types with functions g_α, h_α : α → ℝ and g_β, h_β : β → ℝ, and put
    p = g + h on each. Let x maximise p_α and y maximise p_β. Assume
    g_α(x) + g_β(y) ≤ g_α(x′) + g_β(y′) and h_α(x) + h_β(y) ≤ h_α(x′) + h_β(y′). Then x′ and y′ are
    maximisers, and both inequalities are equalities.
  - *(b) A lattice.* Let L be a lattice, S ⊆ L a sublattice, and g, h : L → ℝ supermodular (−g and
    −h are `TauCeti.IsSubmodular`). The maximisers of g + h on S form a sublattice (Tau Ceti
    `TauCeti.IsSubmodular.isSublattice_minimizers`, applied to −(g + h)). On it, g and h are modular:
    g(x ⊓ w) + g(x ⊔ w) = g(x) + g(w).
  - *(c) Along a Galois connection.* For lattices L, M and monotone maps f : L → M,
    f⁻¹ : M → L with f(x) ≤ y iff x ≤ f⁻¹(y), assume g and h satisfy the splice inequality
    g_L(x) + g_M(y) ≤ g_L(x ⊓ f⁻¹y) + g_M(f(x) ⊔ y). Then for maximisers x, y, the elements
    x ⊓ f⁻¹y and f(x) ⊔ y are maximisers, and g is additive across.
  - *Route.* Add the two inequalities; each value is at most its maximum, so every inequality is
    an equality. (b) and (c) are (a) for the exchanges of §2(a).
  - *Checks.*
    - In the subsets of {1, 2}, g = the indicator of {1, 2} is supermodular and not modular. With
      h(S) = −2·|S ∩ {2}|, the maximisers of g + h are ∅ and {1}, a chain on which g is modular.
    - Without supermodularity of h, (b) fails: the maximisers of g = 0, h = −|S| + 2·[|S| = 1] on
      the subsets of {1, 2} are {1} and {2}, whose join and meet are not maximisers.
  - *Search.* Tau Ceti has the sublattice half (`TauCeti.IsSubmodular.isSublattice_minimizers`,
    used by GraphConnectivityAndFlows and MatroidOptimization). ContinuousRankLatticesAndFiltrationsPartII
    §10.2(b) states it for its F_a. No library or roadmap states the modularity of the summands
    (report).
- **G2 = the addition to RegretMinimizationAndEquilibria §1.5, "Approaching the nonpositive orthant
  with pure responses"** (final target of that roadmap; §16 applies its transfer).
  - *Setting.* X is a finite nonempty set with n elements, C a set, R ≥ 0, and u : C × X → ℝ with
    |u(c, x)| ≤ R.
  - *(i)* Suppose that for every w : X → [0, ∞) some c ∈ C has Σ_x w(x)·u(c, x) ≤ 0. Then for every
    K ∈ ℕ there are c_1, …, c_K ∈ C with Σ_x max(Σ_(k≤K) u(c_k, x), 0)² ≤ K·n·R².
  - *(ii)* Let M ∈ ℕ. Suppose that for every h : X → ℕ with Σ_x h(x) = M some c ∈ C has
    Σ_x h(x)·u(c, x) ≤ −n·R. Then the hypothesis of (i) holds. The filing assumes M ≥ 1; for M = 0
    the hypothesis forces R = 0 or fails, so (ii) holds for every M. The design states the general
    form after checking it.
  - *Route (checked).*
    - (i) By induction on K. Choose c_(K+1) for w = max(S_K, 0), where S_K = Σ_(k≤K) u(c_k, ·).
      Coordinatewise, max(a + y, 0)² ≤ max(a, 0)² + 2·max(a, 0)·y + y² (Tau Ceti
      `TauCeti.max_add_sq_sub_bounds`) and y² ≤ R². The cross terms sum to at most 0.
    - (ii) For w = 0, any response to some histogram serves. For w ≠ 0, put μ = M/Σ_x w(x). Round
      μ·w down, and add 1 at M − Σ_x ⌊μ·w(x)⌋ < n points; this gives h with Σh = M and
      |h − μ·w| ≤ 1. Then μ·Σ_x w(x)·u(c, x) ≤ Σ_x h(x)·u(c, x) + n·R ≤ 0.
  - *Comparison.* RegretMinimizationAndEquilibria §1.5 proves approachability with mixed strategies
    against an adversary, in expected payoff, for finitely many actions. G2 has pure responses from
    any set C and a halfspace hypothesis for every nonnegative weight. It is the halfspace strategy
    of §1.5 for the nonpositive orthant with pure responses (§1.5's Check on regret matching).
    Neither form is a special case of the other.
  - *Checks.*
    - For K = 0 both sides of (i) vanish.
    - For n = 1, u(c, x) ∈ {−1, 1} and R = 1, the hypothesis asks for a response with u = −1, and
      the bound is K.
    - With C = {c} and u(c, ·) = 1, the hypotheses of (i) and (ii) fail, and so does the conclusion
      of (i) for K ≥ 2.
  - *Library.* Flux/Game (pick, play, strategy) proves the case C = histograms of total M,
    listed by a fixed map, with Mathlib only; §16(a) transfers it.

## Suppliers

**On the board (designs and targets; none in the merge order yet; this part follows all of them).**
I checked every cited section and clause against the supplier's filed text (report, "Supplier ids").
- **VerticalFluxReduction** (Part I; design #43217): §§1(c)–(d) (integer matrices and act); §2(a),
  (c) (integer wires, arrows, run, ψ_W); §5(a)–(d) (sector operations, envelopes, up and down of a
  presentation, the pavilion); §7(a)–(c) (plates, strictifications, the strictification theorem);
  §7(d) (C4). Its brief lists these ids for this part, except §7(d), which C4 adds. §13 is cited
  in the Scope only.
- **VerticalFluxReductionPartII** (target #42192, claimed, no brief yet): Constants (E2);
  §1(a) (the regime), §1(d) (synchronised, good, total = V^Big); §2(a)–(b) (validity,
  setups); §3(a)–(b) (answers, the flux theorem); §8 (the prediction of heights); §9(a)–(c) (jobs,
  seats, moves); §10(d), (f) (packings); §11(a)–(d) (prices, security, menus, B, D, denom, rated
  seats); §12(a), (b), (e) (potentials, peaks, the potential criterion); §16(a), (c), (d) (tinyHorizon,
  browsable types, choice); §18(a) (guarded sectors, bands); §19(e) (the band theorem). I read
  every one of these in its issue text.
- **HyperfiniteLengthCategories** (#42849): §5 (transfer), §8(d) (retracts onto probes), §§9–12
  (laws, legality, plots).
- **HyperfiniteLengthCategoriesPartII** (#42868): §§1, 2(d), 6, 7(b), 8(e)–(f), 12, 13(c),
  14(b)–(e). Its report lists this part with these ids except §8(f), which §14's route uses for
  legal maximising selections (the clause exists).
- **HyperfiniteLengthCategoriesPartIII** (#42875): §§1, 6, 7(a)–(b), 7(d), 9(d), 12(c)–(d), 14, 15,
  17.
- **HyperfiniteLengthCategoriesPartVI** (#42895): §14, §14(a) (sectors, obj, up, through).
- **ExtractionOfGaussianFlags** (#43145): §1(d) (isomorphisms of powers); §3(a)–(c) (bands,
  vertical arrows, windows, live subobjects); §5(a)–(c) (recipients, equipment, no port; ledgerD,
  iterCap); §6(b) (Output); §8 (the extraction theorem, the hypothesis of §18); §9(a) (templates:
  N, emit, penalty, stack, lift). Its brief lists these ids for this part.
- **RestrictionSpacesOfStations** (#42910): §13, §13(b) (whole objects, byMap, subzones).
- **InterpolationAtRetainedPlaces** (#43077): §21 (pools, paints, Prediction).
- **ObstructionToMixingPartII** (#43028): §1 (actions of a stock), §2(c)–(d) (post(u, a), pre(a, u)
  are signed cell tables). Its brief lists §§1–2, 2(c); §2(d) is cited too.
- **ObstructionToMixingPartIII** (#43029): §20, §20(a) (the clock), §21(a) (Active), §21(b) (the
  veto).
- **GlobalAndLocalRegisters** (#42955): §5 (inputs), §11 (depth completeness), §13(ii)–(iii)
  (mills: depth completeness at N ≼ A, browse).
- **SimultaneousArithmeticRealization** (#42823): §1 (environments, stocks), §2(a) (signed cell
  tables, scalars), §2(e) (readiness).

**In the merge order.**
- **DimensionModulesAndDefinableSubspacesPartII** (open pull request #7646; `merge-order/ORDER.txt`
  line 13): §12.1 (subquotients, their length and annihilator), the Classification of §4 only.

**On main.**
- **RegretMinimizationAndEquilibria**: §1.5 (Blackwell approachability), with §1.3 (regret matching)
  for the comparison. **Addition G2** (C11). The overlap tool reports no open pull request that
  changes that roadmap.

**Additions** (searches in the report).
- **G2. To RegretMinimizationAndEquilibria §1.5, "Approaching the nonpositive orthant with pure
  responses."** The whole statement is the addition. I searched:
  - every roadmap README and `Suggested.lean` on main and at the heads of the open pull requests,
    for approachability, Blackwell, halfspace, nonpositive orthant, pure responses, largest remainder
    and apportionment;
  - Mathlib and Tau Ceti, for Blackwell, approachability and regret.

  RegretMinimizationAndEquilibria §1.5 has only the mixed form. OnlineConvexOptimization cites it and
  states no other form. ZeroSumStochasticGames (open pull request #3424) has the Big Match, a
  different statement. Tau Ceti has regret matching (`TauCeti/GameTheory/Regret/Matching.lean`,
  whose one-round inequality `TauCeti.sum_max_add_sub_regretMatchingStrategy_sq_le` is the
  mixed-strategy step) and the scalar inequality `TauCeti.max_add_sq_sub_bounds`, but neither the
  pure-response statement nor the histogram rounding.

**Mathlib and Tau Ceti names** (each checked at the pin):
- `TauCeti.IsSubmodular` and `TauCeti.IsSubmodular.isSublattice_minimizers` (G1(b));
- `TauCeti.max_add_sq_sub_bounds` (G2(i));
- `Nat.floor` and `Finset.sum` (G2(ii)).

## Consumers

- **RestrictionToSynchronizedIntervalsPartVIII** (#42334): §18. Hypothesis (i) of its arrangement
  is the flux theorem, "from the strictification theorem and the extraction theorem" by this part's
  §18.
- **RestrictionToSynchronizedIntervalsPartII** (#42328): §18, for the flux theorem it names.
- **VerticalFluxReduction I and II** (#42191, #42192): §§6, 13, 14–17, 18 in their Scope paragraphs
  (C1); neither has a Needs edge to this part.
- **The end goals the filing names:** ZerosOfEllipticLFunctions (open pull request #7622),
  RankAndOrderOfVanishing (open pull request #7620) and TateShafarevichFiniteness (main). The
  filing says their formal proofs apply the reduction. None of the three READMEs cites this family
  today. A later revision that cites §18 places that roadmap after this part.
- **Through G2**, any later user of pure-response approachability.

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition (M2) | as in C2: Theorems 10.7 (p. 274), 12.3 (pp. 329–330), 12.9 (p. 338), 18.5 (p. 484); Definitions 12.4–12.7 (pp. 331–334); (12.1) (p. 332); the paragraphs of pp. 330, 333, 335; Proposition 18.3 (p. 477); §18.4 (p. 484) | openai/math at commit 25d68c0, `paper.pdf`; the authors' repository, Apache-2.0; `author-page`, certified |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, preprint, December 19, 2026 edition (M1) | Theorem 3.65 and §3.7.2 (p. 88); Definition 3.66 (p. 91) | same repository and commit; `author-page`, certified |
| OAI26lib | OpenAI, formal library accompanying the preprints, `lean/OAI` | the 26 files of `EllipticRank/Flux` of the filed Source lines, by declaration (C2) | same repository and commit; `author-page`, certified |

These keys are the ones that Part I's and ExtractionOfGaussianFlags' manifests use. They are
recorded in `packages/VerticalFluxReductionPartIII/sources.toml`, and the manifest check reports no
problem. The manuscripts and the library are machine-written and not refereed; the library is read
as text and nothing was built. No book or paper is cited, as filed. G1 and G2 are standard and need
no further source. No text is missing, so `needs-references.toml` is not written.

## Risks

- **R1. Foundations far above the library.** Every object rests on designs and targets not yet
  written:
  - Parts I and II (Part I a design; Part II a claimed target with no brief);
  - HyperfiniteLengthCategories I–III and VI;
  - ExtractionOfGaussianFlags, RestrictionSpacesOfStations, InterpolationAtRetainedPlaces,
    ObstructionToMixing II–III, GlobalAndLocalRegisters, SimultaneousArithmeticRealization.

  None is in the merge order. The design can be written now against their filed numbers, which I
  checked, but this part merges only after them. If a supplier renumbers, the design follows that
  supplier's table from filed ids to its sections. Part II's brief is the most important pending
  one: this part cites twenty-five of its ids.
- **R2. The acceptance test.** Length categories, legality, R_G, sectors, powers, mills, stocks and
  templates are in neither pinned library. At the pins, `Suggested.lean` can state G1 and standard
  forms only (C10). The headline is recorded as not statable until its suppliers exist, as Part I's
  brief records its own.
- **R3. The addition.**
  - G2 goes to a roadmap on main by another author. If it is refused, C11's fallback applies and
    §16 cites this part's own section.
  - Neither outcome blocks the design.
- **R4. Unrefereed source.** Everything rests on a machine-written manuscript and library. I checked
  by hand:
  - the routes of G1 and G2 and the comparisons of C6;
  - 82 declaration locators in eleven files, which contain no `sorry`.

  I found no mathematical error. The other routes are long, and the design rechecks them as it
  writes each inequality out.
- **R5. Notation load.** Eighteen sections and some sixty named objects, with the clashes of C7 inside
  single statements (port and no port in §12(c); deck and deck_I in §16; t as tilt and template in
  §§13–18). A README that keeps the filed words and letters unchanged will be ambiguous. The notation
  table of C7 is part of the design and must agree with Part II's.
- **R6. Size.** Layer 4 is a long chain of size comparisons that the Lean hides. Writing them out
  (C6) makes the README long. Splitting into further parts is not needed: the filed section ids are
  fixed by four citers (C1).
