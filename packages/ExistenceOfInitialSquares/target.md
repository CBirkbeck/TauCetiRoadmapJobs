Verdict: design
Name: ExistenceOfInitialSquares
Base: none
Owner: none

# Existence of initial squares: operators and scripts; palettes, seats and the venue law; row prices of every length; plans

Filed as board issue #45308, in one part. The design reads the whole filed text in
`packages/ExistenceOfInitialSquares/filed.md`. This brief records the verdict and binds the design
to the conventions C1–C10, the general statements G1–G2, the addition A1 and the notes N1–N2
below. The report (`reports/TARGET-ExistenceOfInitialSquares.md`) records the searches and the
checks.

The most important items:
- **C3 (the closing statement keeps PrismAPI and WAPI as hypotheses).** The filed §23 asserts the
  effective prime count `P(1/2)` and Plans with no hypothesis. `P(1/2)` is equivalent to the Riemann
  hypothesis. Four briefs of this family already forbid any section to state it without hypotheses
  (SimultaneousArithmeticRealization G8, PressureLawsAndTaggedPacketsPartXII G3 and R4,
  InterpolationAtRetainedPlacesPartV G3, RestrictionToSynchronizedIntervalsPartVIII C3). §23 is
  therefore stated under PrismAPI and WAPI, exactly as RSI VIII's closing statement is.
- **C4 (gates are owned elsewhere).** The gates of §1 are the permutations of finite width of
  ControlledPermutationNetworks 1.1–1.2 (open roadmap pull request #8661) at W = ℕ. §1 cites them
  and restates nothing.
- **C6 and G1 (three choices).** The library defines three data by choice: `qExponent` (§3(b),
  `Classical.epsilon`), `pickMask` (§8(b), `.choose`) and the panels of the house (§14(d),
  `.choose`). The gate refuses such definitions. The design states each for every admissible datum
  (G1); the library's choice is one instance.
- **A1 (an addition to main).** The increment inequalities (i)–(ii) for submodular functions on a
  lattice, asked of GraphConnectivityAndFlows 4.1 in the filed §15, are stated nowhere (searched in
  both libraries and every roadmap). They go to GraphConnectivityAndFlows 4.1 as an addition. No
  route of this roadmap uses them.
- **C9 (strengthened routes of suppliers).** §12 is the seated form of InterpolationAtRetainedPlaces
  Part III §12(c) and Part V §§24(b), 27(a); §§15–21 are the forms with n + 1 columns of
  RestrictionToSynchronizedIntervalsPartVII §§20–24; §22 follows
  RestrictionToSynchronizedIntervalsPartVIII §§18–20. Each such section cites the supplier's
  statements and writes out only what differs.
- **R1.** About thirty-five suppliers are board designs or targets not yet written (OptimizationAlongIncreasingPaths
  I–III are claimed targets with no brief). No headline is statable at the pins (C10).

## Scope

**Why `design`.**
- The target restates one block of the collection's Lean development: the folder
  `ShaFiniteness/Initial` with `Op/{Basic, Script}` and `Flags/Gate` (40 files read, report). No
  roadmap on main, no open roadmap pull request and no board filing restates these files. Only
  ControlledPermutationNetworks names `Flags/Gate.lean` (C4). Three filings locate files of
  `Initial` in prose only: InterpolationAtRetainedPlacesPartV (`Produce`, `Seating/Raw`) and
  ObstructionToMixingPartIII (`Produce`) as users of their headlines, and
  EllipticCurveTorsorPointsPartV (`Theory`, `Launch`) for its hypothesis (H2).
- It is not a Part II. It continues no single roadmap in one direction. It takes the statements of
  about fifteen families (stations, weak curves, registers, interpolation, realization, the
  arrangement, increasing paths, flags, flux, mixing) and assembles them into a new theorem, Plans.
  The filer asks for one part.
- The filed name is used nowhere: `roadmaps grep` finds neither "ExistenceOfInitialSquares" nor
  "existence of plans" on main or at any open head. It is absent from `merge-order/ORDER.txt`. On
  the board only EllipticCurveTorsorPointsPartV's filing names it, in prose (N2).

**No merge, not a duplicate.** I compared the target object by object, and file by file in the
library, with every open target and design on the board, with main, with the open roadmap pull
requests and with the pinned Mathlib and Tau Ceti (report, "Searches").
- *ControlledPermutationNetworks* 1.1–1.2 (pull request #8661, merge order 577) owns permutations of
  Bits(W) acting within a set I. Its (B1)–(B2) are the filed clauses (out) and (agree). It also owns
  the subgroup FW(W) of permutations of finite width, and it cites `ShaFiniteness/Flags/Gate.lean`
  for W = ℕ. So §1 is owned there (C4). This is one section of a roadmap with another subject
  (controlled toggles, rearrangeable networks), so there is no merge.
- *InterpolationAtRetainedPlacesPartIII* §12(c) and *Part V* §§24(b), 27 own the premiere and
  Delivered. §12 here proves a stronger statement, Roster: the same conclusion plus seated plates,
  with the delivery fixed to GlobalAndLocalRegistersPartV §16(d). The Lean files differ
  (`Seating/{Raw, Roster}`), and IRP V's filing locates `Seating/Raw.lean` as a user. This is a
  consumer that strengthens a route (C9), not a second owner.
- *RestrictionToSynchronizedIntervalsPartVIII* §§16–21 own the arrangement (Arranges) and the
  production of the EllipticRank folder. §§22–23 here are the production of the ShaFiniteness folder
  (`Initial/{Thread, Produce}`). Plans carries seats, a venue and rows of every length, and it takes
  no rendering contract: OptimizationAlongIncreasingPathsPartIII §§20–22 construct the outcome. RSI
  VIII's `seat(U)` (its §16(d)) is another object (C7).
- *RestrictionToSynchronizedIntervalsPartVII* §§20–24 treat one column. §§15–21 here treat n + 1
  columns, in other files (`Initial/Cart/*`), and their case n = 0 differs from RSI VII's statements
  by extra hypotheses (C9).
- *OptimizationAlongIncreasingPaths I–III* (claimed targets #45305–#45307) own halls, films, the
  booth, lags, facets and the constructed outcome. §§13(b)–(e), 19 and 20 build on them in
  `Seating/{Film, Cool}` and `Cart/{Lag, Cool}`. None of the three filings mentions palettes,
  painted films, `behind`, `soon`, banks of portals or shining portals (searched).
- *SlotBundlesOfStations* (#45309) restates `RankCircuits/Square/STA`. Its seat of a ticket is
  another object (C7). There is no overlap.
- *GlobalAndLocalRegisters I, IV, V* own plants, labs, plans, firings and the delivery. Colored
  plants (§8) are new: no GLR filing has a filter by a sensor that vanishes on a set of places, or a
  splitting of zones by places. The palettes of GLR, SimultaneousFeasibilityOfPrices,
  SimultaneousArithmeticRealization and InterpolationAtRetainedPlaces are other objects (C7).
- *Libraries.* Neither Mathlib nor Tau Ceti has length categories, internal types, stations or
  weak curves. Mathlib has the module counterpart of §6(d) (`Submodule.projection`), the count of
  §9(a) (`NumberField.Embeddings.card`) and the house of an algebraic number
  (`NumberField.house`). Tau Ceti has submodular functions on lattices (`TauCeti.IsSubmodular`)
  and, for finite sets, the marginal inequality (`TauCeti.IsSubmodular.sub_le_sum_insert_sub`).
  None of these owns a statement of this roadmap.

**What this roadmap owns.** The six filed layers, in the filed order, which the dependencies force:
§23 composes §§12(d) and 22(e), §22 needs §§13–21, Layer 5 needs §7, and Layer 4 needs §§6, 10.
Each layer is named by its mathematics.
1. *Gates, operators, scripts* (§§1–3): gates as cited permutations of finite width (C4); operators
   (matrices over the group algebra K[G] of internal type S) with integrality, local integrality,
   house and cost, support, rank and the diagonal operators; scripts and the exponent of the
   operators (G1(a)).
2. *Setups, venues, palettes, plays, row prices and plans* (§§4–7): invitations, halls, setups and
   their soundstages; panels and venues, with the venue law; palettes, their parts and projectors;
   rows of n + 1 branch columns, their kernels MM_n, the mesh sale and the row price; plays and the
   statement Plans.
3. *Colored plants, seats, the seated assembly* (§§8–12): filters and the palette of a colouring of
   places; equal weights above a prime; seats; the seat signal, painting and the seated boat; the
   seated engagement and showpiece; Roster.
4. *Seats through the rebase and the render; the venue law* (§§13–14): seats along spans and through
   the render, painted films; the venue law of a seated station; the house and the book.
5. *Rows of n + 1 columns* (§§15–21): charges and increments, the helm, rows after the rebase,
   merging kernels, paying with delay, rows after the render, the upgrade.
6. *The thread and the headline* (§§22–23): Sent, solvency of the constructed outcome, Plans from
   the flux theorem, sheet music and Roster; the closing statement in the form of C3.

The filed §24 compares with the manuscript. It is a closing section, not a target.

**Headlines of this roadmap:**
- Roster (§12(d)): under PrismAPI and WAPI, from the goal of the mixing obstruction, Audience,
  Hospitality, the fees and Ready;
- Plans (§22(e)): from the flux theorem, sheet music and Roster;
- the venue law with weight 1/[K : ℚ] for every seated station (§14(c)–(d)), the clause of M2
  Theorem 7.2;
- the closing statement (§23, C3): under PrismAPI and WAPI, `P(1/2)` and Plans.

**Imported by name and section, never restated** (filed ids; see C5 for README ids).
- HyperfiniteLengthCategories §§4–7; Part II §§1–2, 6, 14 with (f); Part III §§2–17 (§7 the
  modular law of zones); Part V §2(d).
- NonstandardExtensionsAndTransfer 5.10 (standard part; st = 0 off the finite elements, 5.10(a));
  ValuationsOfOrderedFields 1.2.
- PressureLawsAndTaggedPackets Conventions (finite places as ring maps K → ℂ_p, wt_K = 1/n_K) and
  2.1 (WAPI); PressureLawsAndTaggedPacketsPartIII 3.7 (PrismAPI).
- RestrictionSpacesOfStations §§1 (house, C7), 4–7, 19 with (b); Part II §§1, 2, 4, 6, 7, 13, 16;
  Part III §§9 with (c)–(d), 10, 11(d), 12 with (d); Part VI §§3, 23, 31.
- RestrictionToSynchronizedIntervals §§12 with (b), 13–18; Part II §§11, 14; Part IV §§7–8;
  Part VII §5 with (b), §§20 with (a), (b), (d), 21–23, 24 with (a); Part VIII §§4, 16–20.
- InternalWeakCurves §§3, 4 with clause (6), 5; InternalWeakCurvesPartII §§1–4, 7, 9, 12.
- OptimizationAlongIncreasingPaths §§5–6, 11–12, 16–18, 24; Part II §§4, 6–7, 12–13, 15–18;
  Part III §§2, 20–22.
- GlobalAndLocalRegisters §14; Part IV §§4, 9, 11; Part V §§10, 16(d).
- InterpolationAtRetainedPlacesPartII §§1(a)–(c), 13–15, 19(c), 28; Part III §§11, 12(c), 21,
  24–25; Part V §§15, 19–24, 27(a).
- SimultaneousArithmeticRealization §§15(e), 16(a)–(b), 17(a), 17(c); Part V §24(c).
- ExtractionOfGaussianFlags §§9, 14(e); Part VI §17. VerticalFluxReduction §13; Part II §3(b);
  Part III §18. ObstructionToMixingPartIII §21(d). SamplingFromExpandingNetsPartII §19(b).
  SimultaneousNearMinimizers §21. ArithmeticTensorProductFormulaPartX 4.2 (filed §12(a)).
- RankAndOrderOfVanishing 4.1 (the statement P(σ), at σ = 1/2).
- ControlledPermutationNetworks 1.1–1.2 (C4).

**Not in this roadmap** (as filed, and by C3):
- the degree bounds, probe deficits and flag distance of M2 Theorem 7.2, and the step that builds
  the initial model from Plans and six further classes (`Initial/{Launch, Premiere}.lean`,
  `Initial/Theory.lean`): no filing restates them (Consumers);
- the composition of §23 with the instances PrismAPI (PL III 3.8) and WAPI (PL III 4.9(c)–(d)),
  and every statement of `P(1/2)` without hypotheses (C3);
- RankAndOrderOfVanishing 4.1(c), which this roadmap does not cite (C3);
- the general facts on permutations of finite width (C4);
- the manuscript's padding of rectangular blocks with zeros (M2 Lemma 20.2, p. 501). The rows here
  price kernels of n + 1 columns directly, and §24 compares the two without identifying them.

### Conventions (binding on the design)

- **C1. Section ids.**
  - The design numbers sections `### L.k`, with the filed number k as the minor id: Layer 1 =
    1.1–1.3, Layer 2 = 2.4–2.7, Layer 3 = 3.8–3.12, Layer 4 = 4.13–4.14, Layer 5 = 5.15–5.21,
    Layer 6 = 6.22–6.23. If a check refuses ids that are not contiguous, number contiguously.
  - Either way the Conventions table maps every filed `§k(x)` to its README id, with G1–G2 (new
    clauses, the design's next free letter) and the clauses C4 cites (marked "cited from …").
  - The filed §24 becomes a closing comparison with no `###` id.
  - Clause letters stay. Only EllipticCurveTorsorPointsPartV names a section of this roadmap
    (§23, in prose, N2).
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page, never by `build/main.tex` line:
    - Definition 5.28 "Operators and their costs" (p. 84);
    - Theorem 7.2 "Initial square" (p. 128), with its sentence on the weight 1/n_K of each
      horizontal embedding;
    - §20.1 "The arithmetic square over a fixed number field" (from p. 500), Construction 20.1
      "The simultaneous realization" (p. 500);
    - Lemma 20.2 "The real basic square" (p. 501), whose proof has the paragraphs "Equal weights
      for the embeddings above a prime" and "Rectangular matrices by padding with zeros" (p. 501).
  - The filed numbers agree with the printed ones in these four cases. Each filed comparison was
    checked against the text (report).
  - The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name. The filed
    `file:line` ranges lie within their files (report), but they are not README locators.
- **C3. The closing statement keeps PrismAPI and WAPI as hypotheses.**
  - The library's `produce` gets `P(1/2)` and Plans by installing `prismAPI` and `wapi_of_prism`
    and then composing the closed terms listed in the filed §23.
  - `P(1/2)` (RankAndOrderOfVanishing 4.1 at σ = 1/2) is equivalent to the Riemann hypothesis. The
    briefs of SAR (G8), PL XII (G3, R4), IRP V (G3) and RSI VIII (C3) forbid any section of the
    family to state it, or that composition, without hypotheses.
  - So 6.23 is stated as follows. *Assume PrismAPI (PressureLawsAndTaggedPacketsPartIII 3.7) and
    WAPI (PressureLawsAndTaggedPackets 2.1). Then `P(1/2)` and Plans hold.* Its route is the filed
    nine steps, with steps (1)–(2) taken from the hypotheses. Status: T1 given cited.
  - Roster (§12(d)) keeps PrismAPI and WAPI as its library declaration does (`Seating/Raw.lean`).
    Plans (§22(e)) takes the flux theorem, sheet music and Roster, as `Thread.lean` does. Neither is
    composed further.
  - The README names PL III 3.8 and 4.9(c)–(d) in prose only (a Classification line). It says that
    the library's term takes no hypothesis, that this roadmap does not state that composition, and
    that no section asserts a Riemann hypothesis.
  - The README cites RankAndOrderOfVanishing 4.1 for the statement P(σ) and names 4.1(b) in prose,
    as filed. It does not cite 4.1(c).
  - If the board later accepts the unconditional composition, the filed form of §23 is 6.23
    combined with PL III 3.8 and 4.9(d). This triage does not add it.
- **C4. Gates are ControlledPermutationNetworks'.**
  - A gate is a permutation of finite width of Bits(ℕ) (ControlledPermutationNetworks 1.2, with
    W = ℕ). Based on I is "acts within I" (its 1.1: (out) is (B1), (agree) is (B2)). The filed
    §1(a) is the first bullet of its 1.1, and the filed §1(b) is its 1.2.
  - Bits there are `ZMod 2`; the library's bits are `Bool`. The two are identified by the
    evident equivalence, which the design writes in Conventions.
  - 1.1 here defines the group of gates as that subgroup, by notation only, and restates no route.
  - CPN's own word "gate" means its NOT, CNOT and Toffoli toggles (its 2.2). Say once, at 1.1,
    that a gate here is M2's (Definition 5.28) and is CPN's permutation of finite width.
- **C5. Supplier ids.**
  - Board suppliers keep their filed numbers as minor ids, as their briefs fix (filed number = minor
    id in HLC, RSS, RSI, IWC, IRP, GLR, SAR, EGF, VFR, OTM, SEN, SNM). Write `Supplier L.k(x)` once
    the supplier's README exists. Until then, cite in the form the section check accepts: the layer
    form "Supplier Layer n (its section on …)" on *Needs:* lines, and the filed § in prose.
  - Suppliers that are roadmap pull requests are cited by README id:

    | Filed citation | README id |
    | --- | --- |
    | PL, Notation and conventions (places, wt_K) | PressureLawsAndTaggedPackets Conventions |
    | PL §4 (WAPI) | PressureLawsAndTaggedPackets 2.1 |
    | PL-III §7 (PrismAPI); §8; §9(c)–(d) | PressureLawsAndTaggedPacketsPartIII 3.7; 3.8; 4.9(c)–(d) (the last two in prose, C3) |
    | RAOV §4.1, §4.1(b) | RankAndOrderOfVanishing 4.1 (statement), 4.1(b) in prose |
    | NonstandardExtensionsAndTransfer §10 | NonstandardExtensionsAndTransfer 5.10 |
    | ValuationsOfOrderedFields §2 | ValuationsOfOrderedFields 1.2 |
    | ATPF-X §12(a) | ArithmeticTensorProductFormulaPartX 4.2 (its own map) |
    | SAR §15(e), §16(a)–(b), §17(a), (c) | SAR 3.15(e), 4.16(a)–(b), 4.17(a), (c) once its README exists (its G1) |
    | (gates, new) | ControlledPermutationNetworks 1.1–1.2 |

  - OptimizationAlongIncreasingPaths I–III have no brief yet. Use their filed ids and recheck them
    when their briefs land (R2).
- **C6. Choices (the gate refuses a definition that picks its datum by choice).**
  - `qExponent` (§3(b), `Classical.epsilon`): G1(a).
  - `pickMask` (§8(b), `.choose` of a plan with a given zone): G1(b), a definition by descent.
  - The panels of the house (§14(d), `.choose` of a seating palette at each prime): G1(c).
  - The definitions of §§3, 8 and 14 then take their datum as an argument, or are defined by descent.
    The library's choice is recorded in a Classification line.
- **C7. One name per object.** One Notation table fixes each of the following.
  - *Inside this roadmap.*
    - mask: §2(c)'s diagonal operator mask(f) against RestrictionSpacesOfStationsPartII §7's local
      family mask(f), which §§7(e), 10 and 11 use. Rename the operator.
    - plan: GLR IV §11's plans of a lab (used in §8) against the statement Plans (§7(e)). Keep
      GLR's word for its object and give the statement a name that is not a noun for an object.
    - paid: a play is paid (§7(e)) against a client c paid (RSI VII, used in §16(e)). Rename one.
    - fit: S and n fit (§2(a)), a palette fits (p, τ) (§8(d)), X fits two soils (§11(b)), and
      SAR's Fits(e, S). Use a different word for each.
    - house: the venue built from seats (§14(d)) against SAR §15(d)'s house of a theater, which
      Audience reads. Rename §14(d)'s.
    - book: the play of §14(e) against the book of a concert (EGF §9(b)), which every album holds.
      Rename §14(e)'s.
    - colored: colored plants (§8(d)) against Colored(t) for printings (IRP III §25(b)), both used in
      §12. Rename one.
    - Local(v, A) (§2(b)) against PL III's Local (its 4.10).
    - Letters: K is the number field, K0 the station constant and K a soil (§11(b)); n is the
      precision n ∈ ℕˢ (§§2–4), the row length n + 1 (Layer 5) and the integer of §8(c); p is a
      prime, a mark of a plant (§8) and a concert (§22). Give each its own letter.
  - *Against other roadmaps.*
    - gate: CPN's toggles (C4); a gate of a portal (OptimizationAlongIncreasingPathsPartII §7);
      gates of InternalWeakCurvesPartII §7, PressureLawsAndTaggedPacketsPartV and
      ObstructionToMixingPartII.
    - script: SAR §12(d)'s script (a theater with items and demands).
    - setup: PL 1.9's setups of desks (SAR §17), and the setups of RSI VIII §15(d) and of
      VerticalFluxReductionPartII.
    - hall: §4(b)'s hall (an action of the gates on an internal type) against OIP §5's hall and the
      hall of IRP V §27(a) (the contracts of a run).
    - palette: SimultaneousFeasibilityOfPrices §6, SimultaneousArithmeticRealization §13(d),
      InterpolationAtRetainedPlaces §4 and GlobalAndLocalRegisters (through SFP) each have
      palettes, all other objects. Name §6's object so that it cannot be read as theirs.
    - panels: GlobalAndLocalRegistersPartIV's panel(p, v, g) and IRP III §21's panel of a run.
    - seat: RSI VIII §16(d)'s seat(U); the seats of a playbill (OptimizationAlongIncreasingPaths §20);
      SlotBundlesOfStations' seat of a ticket; the Seat of RSI VII §14 (a hypernatural).
    - play: SAR Part V's plays and casts (§§13–16 there).
    - charge: the charge of PressureLawsAndTaggedPackets 3.2.
    - helm: §16's helm_n generalises RSI VII §23's helm (the same object at one column, C9).
    - row: row_0 is RSI VI's toll row(s, x, y, A) = copair(−br∘ev(s, x), ev(s, y)), whose kernel
      zone is MM. Say so at §7(b).
    - house of a number: the filed logHouse(A) is the least c ≥ 0 bounding RestrictionSpacesOfStations
      §1's house (log⁺ max_σ abs(σx)) at every coefficient. Write it through RSS §1(a), and call
      Mathlib's `NumberField.house` H(x), as RSS's brief (its C6) does.
- **C8. Statuses as filed.**
  - §§1–5: definitions; §1 and §2's ring T1 (cited, C4, for §1). §6: T1. §7: definitions, (a) T1.
  - §8: (a), (c) T2; (b), (d), (e) T1 given (a), (c). §9: T1. §10: definitions. §11: T2.
  - §12: T1 given cited. §13: (a), (b), (d), (e) T1 given cited; (c) T2.
  - §14: (a)–(c) T2; (d), (e) T1 given (c). §15: T1 given cited. §16: (a) T1; (b)–(e) T1 given
    cited. §17: T1 given cited. §18: T1. §19: T2. §20: T2. §21: T1 given cited. §22: T1 given cited.
  - §23: T1 given cited, in the form of C3. The first conjunct has no status here.
  - The routes write out every inequality the Lean's tactics close, as filed. Triage checked by
    hand the routes of §§6(b)–(d), 9(a), 15(c)–(d), 18(a) and A1, and compared §§1, 3, 4(a), 5, 7(e),
    12(c)–(d), 14(d), 22(e) and 23 with their declarations (report). It found no error.
- **C9. Strengthened routes of suppliers: cite, write only the difference.**
  - §12(a) is IRP V §24(b) with the engagement's components named and one conjunct added. §12(b) is
    IRP V §27(a) with the curtain call chosen from §12(a). §12(d) follows IRP III §12(c) step by step,
    with the seated conjunct and the delivery fixed to GLR V §16(d), the only delivery known to be
    colored (§8(e)).
  - §§22(c)–(e) follow RSI VIII §§18–20 step by step, with seats (§13), rows of every length (§§17,
    20, 21) and the venue (§14).
  - §§15–21 are the forms with n + 1 columns of RSI VII §§20–24.
  - In each, the README states the strengthened statement and, in its route, cites the supplier's
    statement for each step it shares. It writes out only the steps that differ, as the filing does
    ("Differences from …"). No statement of IRP, RSI VII or RSI VIII is restated.
  - Where a supplier statement is the case n = 0 or one column, a Classification line says so with
    the difference: MM_0 = MM (RSS II §13); row_0 = RSI VI's toll row; Price_0 is RSS II §13's
    clause (2) under the extra hypotheses 1 ≼_G μ_s and htB A ≤ 0; helm_0 and RSI VII §23's helm
    are compared there (the design checks whether they agree).
  - N1 is a note for IRP V's design that would shorten §12(a).
- **C10. The acceptance test.**
  - No headline is statable at the pins: hyperreals, internal types, length categories, stations,
    weak curves and plants are board definitions.
  - `Suggested.lean` states standard forms only, each a check of a filed statement over Mathlib
    alone, none a separate target, with no `set_option` and no sorry'd data. It reuses no
    declaration name of the library (Gate, Op, Script, Setup, Hall, Venue, Panels, Play, Plans,
    Roster, …).
  - The forms:
    1. G2 (§9(a)): K a number field, Ω an algebraically closed field of characteristic 0
       (`PadicComplex` with `PadicComplex.isAlgClosed` as the instance), I a finite type and
       e : I ≃ (K →+* Ω). Then (card I : ℚ) · (1 / finrank ℚ K) = 1.
    2. §18(a) for modules: over a ring R, with f : X →ₗ Z, g : Y →ₗ Z and a surjective
       k : W →ₗ Z, the kernel of the copair of [f, g] and k is the image of ker[f, k] × ker[g, k]
       under glue((a, c), (b, d)) = ((a, b), c + d).

## Final targets

Each filed section is a final target at the filed generality, with the filed hypotheses and status
(C8), minus what C4 cites and with §23 in the form of C3. The filed text states them; they are not
repeated here. The locator `filed §k(x)` is the section and clause of the filed text. Library
locators are files and declarations of OAI26lib at commit 25d68c0 under
`lean/OAI/NumberTheory/ShaFiniteness`. Every filed Source range lies within its file, and none of the
40 files read contains `sorry` or an axiom (report).

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(b) | gates = permutations of finite width of Bits(ℕ), cited (C4) | cited | `Flags/Gate.lean` (`Based`, `Gate`, its group) |
| T2 | §2(a)–(c) | fit; operators over K[G] on an internal type; integral, integral at v, Bdd, logHouse, cost, support, Good, Local; rename, pure, ofMatrix, matrix, rawRank, rank, scalar, gate, the diagonal indicator operator, Rat | definitions; ring T1 | `Op/Basic.lean` |
| T3 | §3(a)–(c) | scripts; the exponent of the operators for every admissible f (G1(a)); qScalar, qpow, DivAt | definitions | `Op/Script.lean` (`Script`, `qExponent`, `qScalar`, `qpow`, `DivAt`) |
| T4 | §4(a)–(c) | invited scripts; halls; stage data, setups, soundstages, params(u); fin_d(p, v) | definitions | `Initial/{Invite, Hall, Setup}.lean` |
| T5 | §5(a)–(b) | panels; venues of K on a weak curve with the venue law | definitions | `Initial/Venue.lean` (`Panels`, `Venue`) |
| T6 | §6(a)–(e) | palettes; their parts; the projector proj_s and its laws; panels from a palette | T1 | `Initial/Seating/Palette.lean` (`proj`, `natural_apply`, `proj_fin`, `panels`) |
| T7 | §7(a)–(e) | the (n+1)-fold tuple, stripes and blocks; columns, row_n, MM_n; MeshSale_n; Price_n; plays, paid plays, Plans | definitions; (a) T1 | `Initial/Cart/{Tuple, Price}.lean`, `Initial/{Play, Plans}.lean` (`Play`, `Play.Paid`, `Plans`) |
| T8 | §8(a)–(e) | filters by a sensor vanishing on a set of places; pickMask by descent (G1(b)); the palette of a colouring; weights and the veil; colored plants; the delivery's plant is colored | (a), (c) T2; rest T1 given (a), (c) | `Initial/Seating/{Filter, Forge, Plant, Delivery}.lean` |
| T9 | §9(a)–(b) | equal weights above a prime (and G2); seatTag admits p | T1 | `Initial/Seating/Tags.lean` (`Scenery.mass_tag`, `seatTag`, `seatTag_admit`) |
| T10 | §10 | a palette seats (p, I, e); seated plates | definitions | `Initial/Seating/Seated.lean` |
| T11 | §11(a)–(c) | the seat signal; painting gives the projector; the seated boat | T2 | `Initial/Seating/{Signal, Paint, Boat}.lean` |
| T12 | §12(a)–(d) | the seated engagement; the seated showpiece; Roster; Roster from five inputs under PrismAPI and WAPI | T1 given cited | `Initial/Seating/{Raw, Roster}.lean` (`Run.funded`, `Playhouse.funded`, `Roster`, `roster`) |
| T13 | §13(a)–(e) | seats along a span; painted films and cool(P); reductions of cool(P); facets; seats through the render | (c) T2; rest T1 given cited | `Initial/Seating/{Roll, Film, Cool}.lean` |
| T14 | §14(a)–(e) | parts and rolls; the yard's reductions; the venue law (weight 1/#I); the house for every family of seats (G1(c)); the book | (a)–(c) T2; (d)–(e) T1 given (c) | `Initial/Seating/{Room, Schedule}.lean` (`room`, `order`, `allocation`) |
| T15 | §15(a)–(d) | charge; the comparison along a spelled map; increments; the copair and stripe inequalities | T1 given cited | `Initial/Cart/Charge.lean` (`charge`, `increment_copair`) |
| T16 | §16(a)–(e) | images of stripes and cuts; the column increment; incrementN; helm_n and its height; the sale at a paid client | (a) T1; rest T1 given cited | `Initial/Cart/Helm.lean` |
| T17 | §17 | rows after the rebase: the paper's MM_n is bounded by helm_n; MeshSale_n of the paper | T1 given cited | `Initial/Cart/Value.lean` (the join rule `ht_whereIn_plain`) |
| T18 | §18(a)–(b) | glue and kernels of copairs; MM_(n+1) from MM and MM_n | T1 | `Initial/Cart/Merge.lean` |
| T19 | §19(a)–(c) | behind, soon, and their height bounds | T2 | `Initial/Cart/Lag.lean` |
| T20 | §20(a)–(c) | banks of portals; shining portals; soon for MM_n; MeshSale_n after the render | T2 | `Initial/Cart/Cool.lean` (`bank`, `bank_stripe`, `Shines.prod`, `Shines.bank`, `mmn_soon`, `ht_MMN`, `meshSaleN`) |
| T21 | §21 | the upgrade: MeshSale_n on a net gives Price_n | T1 given cited | `Initial/Cart/Upgrade.lean` |
| T22 | §22(a)–(e) | Sent; the output of the constructed outcome is solvent; Sent at a roost; Plans from the flux theorem, sheet music and Roster | T1 given cited | `Initial/Thread.lean` (`Sent`, `solvent`, `Roost.Hit.sent`, `Roost.sent`, `planned`) |
| T23 | §23 | under PrismAPI and WAPI: `P(1/2)` and Plans (C3) | T1 given cited | `Initial/Produce.lean` (`produce`) |

### General statements beside the filed ones (principle 3)

- **G1. The three choices, for every admissible datum** (new clauses of §§3, 8 and 14; C6).
  - (a) *The exponent.* For n ∈ ℕˢ and a prime p, call an additive map f : ℝ → ℤˢ an exponent for
    (n, p) if, for every real d, f(d)/n has standard part d/log p (NonstandardExtensionsAndTransfer
    5.10). qScalar, qpow and DivAt are defined for every exponent f, and every statement that uses
    them holds for every f. The library's `qExponent` is one map, chosen by `Classical.epsilon`. It is
    an exponent when some exponent exists, and nothing is asserted about it otherwise. No existence
    is claimed (as filed). No file among the 40 read uses `qExponent`, `qScalar`, `qpow` or `DivAt`
    outside `Op/Script.lean`, so no route changes.
  - (b) *pickMask by descent.* Every zone is the zone of a plan (the lab's representation, GLR IV
    §11). By §8(a), plans with one zone have filters with one zone (two uses of monotonicity, the
    filed (b)). So E ↦ zone(E.filter s) descends to a map on zones. pickMask(s, ·) is that map. The
    library's `pickMask` (`Seating/Forge.lean`) picks a plan with `.choose` and is equal to it
    (`pick_eq`).
  - (c) *The house of every family of seats.* Let u be a setup and g a dock on params(u) whose station
    is seated. For every family (P_p) over the standard primes p of palettes seating
    (★p, the embeddings K → ℂ_p, order(p)), the projectors proj_{v} of P_p form a venue of K on the
    station's curve. The venue law is §14(c) with #(K → ℂ_p) = [K : ℚ]. With a history, every such
    family gives a play (§14(e)). The library takes one family, chosen by `.choose` from `allocation`
    (`Seating/Schedule.lean`). Status as §14(d)–(e).
- **G2. Equal weights over every algebraically closed field of characteristic 0** (a new clause of
  §9). Let K be a number field, Ω an algebraically closed field of characteristic 0, I a finite
  nonempty type and e : I → (K →+* Ω) a bijection. Then for every i, the sum of wt_K over the
  embeddings v with e⁻¹(v) = i, multiplied by #I, is 1. Route: that set is {e(i)}; #I = [K : ℚ]
  (Mathlib `NumberField.Embeddings.card`); wt_K·[K : ℚ] = 1. The filed §9(a) is the case Ω = ℂ_p
  (`PadicComplex.isAlgClosed`), and the prime of the scenery plays no role. Status T1. C10 states it.

No other filed statement is a special case of a more general one that the sources support:
- *The square root of −1* (§4(a), Roster §12(c)): Uniform(K0) and Hospitality (SAR §§16(a), 17(a))
  and Delivered (IRP V §27) ask for it. SAR's brief (its G4) records that the packet estimate of
  PL XII 4.15(b) gives one constant only over fields with a map from ℚ(i). So no general form is
  available; §24 records the difference from M2 Theorem 7.2.
- *The integral basis and the unramified prime* fixed by M2 Theorem 7.2: the Lean takes neither, so
  the filed statement is already the more general one.
- *The constants* (10^12 ≤ κ, n = QN_(10^9), the bounds Cloud_(6.5·10^8) and Q_(10^8)) are
  parameters of the construction, fixed by the suppliers' stage limits (IRP II §1(b)). They are not
  restrictions of a theorem.
- §§6, 13(b) and 14(a) hold for every length category at a scale and every index type. §§15–21
  hold for every n ∈ ℕ. §18(a) holds in every length category, and C10 states its module form.

## Suppliers

**On the board** (designs or targets, none yet in `merge-order/ORDER.txt`; this roadmap follows all
of them). I read each cited section in its filed text, or in the target issue for
OptimizationAlongIncreasingPaths I–III (report).
- HyperfiniteLengthCategories (design #42849), Part II (#42868), Part III (#42875), Part V (#42890).
- RestrictionSpacesOfStations (#42910), Part II (#42933), Part III (#42932), Part VI (#42956).
- RestrictionToSynchronizedIntervals (#43245), Part II (#43244), Part IV (#43263), Part VII
  (#43277), Part VIII (#43305).
- InternalWeakCurves (#43396), InternalWeakCurvesPartII (#43399).
- OptimizationAlongIncreasingPaths (#45305), Part II (#45306), Part III (#45307): claimed targets,
  no brief.
- GlobalAndLocalRegisters (#42955), Part IV (#43015), Part V (#43014).
- InterpolationAtRetainedPlacesPartII (#43079), Part III (#43091), Part V (#43137).
- SimultaneousArithmeticRealization (#42823), Part V (#42867).
- ExtractionOfGaussianFlags (#43145), Part VI (#43215); VerticalFluxReduction (#43217), Part II
  (#43228), Part III (#43246); ObstructionToMixingPartIII (#43029); SamplingFromExpandingNetsPartII
  (#42911); SimultaneousNearMinimizers (#43012).
- The sections used are listed under Scope. Every cited section exists in its filing, with the
  content used (report). No filed text of a supplier cites this roadmap. IRP V and OTM III locate
  `Initial/{Produce, Seating/Raw}.lean` in prose only, as users of their headlines. So there is no
  cycle.

**Open roadmap pull requests** (in the merge order, before this roadmap):
- ControlledPermutationNetworks (#8661): 1.1–1.2 (C4).
- PressureLawsAndTaggedPackets (#7656): Conventions, 2.1. PressureLawsAndTaggedPacketsPartIII (#8415):
  3.7; 3.8 and 4.9(c)–(d) in prose (C3).
- RankAndOrderOfVanishing (#7620): 4.1.
- NonstandardExtensionsAndTransfer (#8484): 5.10. ValuationsOfOrderedFields (#8690): 1.2.
- ArithmeticTensorProductFormulaPartX (#8408): 4.2, the filed §12(a), reached through SAR §16(b) in
  the route of 6.23.

**On main.**
- GraphConnectivityAndFlows 4.1 (submodularity on a lattice; `TauCeti.IsSubmodular`), with the
  addition A1.
- Comparisons named by the filing, not inputs: MatroidOptimization 5.1 (marginal values; the set
  form of A1(ii)) and RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles 2.6
  (orthogonal idempotents on a Hermitian bundle; the bundle counterpart of §6(d)).

**Libraries.**
- Mathlib: `Equiv.Perm`, `MonoidAlgebra`, `Matrix.rank`, `NumberField.Embeddings.card`,
  `PadicComplex.isAlgClosed`, `NumberField.house`, `Submodule.projection` (the comparison of
  §6(d)), `LinearMap.coprod` (C10).
- Tau Ceti: `TauCeti.IsSubmodular` with `IsSubmodular.apply` (A1) and
  `IsSubmodular.sub_le_sum_insert_sub` (comparison).
- All are present at the pins (report).

**Additions.**
- **A1 (to GraphConnectivityAndFlows 4.1, asked by the filed §15).** Let L be a lattice and K an
  additive commutative group with a preorder whose addition is monotone (the hypotheses of
  `TauCeti.IsSubmodular.sub_le_sum_insert_sub`). Let f : L → K satisfy `TauCeti.IsSubmodular`.
  - (i) If b ≤ c and (a ⊔ b) ⊓ c = b, then f(a ⊔ c) − f(c) ≤ f(a ⊔ b) − f(b).
  - (ii) If (a ⊔ b) ⊓ (a′ ⊔ b) = b, then
    f(a ⊔ a′ ⊔ b) − f(b) ≤ (f(a ⊔ b) − f(b)) + (f(a′ ⊔ b) − f(b)).
  - (iii) In a modular lattice, for b ≤ c, the condition (a ⊔ b) ⊓ c = b of (i) holds exactly when
    a ⊓ c ≤ b.
  - *Routes.* (i) Submodularity at a ⊔ b and c: their join is a ⊔ c because b ≤ c, and their meet
    is b. Subtract f(c) + f(b). (ii) Apply (i) with c = a′ ⊔ b, then add f(a′ ⊔ b) − f(b) to both
    sides. (iii) The modular law gives (a ⊔ b) ⊓ c = b ⊔ (a ⊓ c).
  - *Checks.* (ii) at a = {x}, a′ = T, b = S, with x ∉ S ∪ T and T ∩ S = ∅, followed by induction on
    T, gives MatroidOptimization 5.1. On the four-element lattice {∅, {x}, {y}, {x, y}}, the
    function f = 0, 1, 1, 1 is submodular, and (i) at a = {x}, b = ∅, c = {y} reads 0 ≤ 1.
  - *Searched.* Tau Ceti `Order/Lattice/Submodular.lean`, all fifteen declarations: none states (i)
    or (ii) on a general lattice; `sub_le_sum_insert_sub` is the finite-set iteration of (ii).
    Mathlib has submodularity only for matroid ranks (`Matroid.eRk_inter_add_eRk_union_le`).
    Roadmaps (`roadmaps grep` on main and every open head): GraphConnectivityAndFlows 4.1,
    MatroidOptimization 5.1, CooperativeGames (which leaves lattices to GraphConnectivityAndFlows
    4.1), SpectralPointsOfPlacedTensors and ContinuousRankLatticesAndFiltrationsPartIII mention
    submodularity, and none states (i) or (ii).
  - *Use.* The filed text says so: the Lean's route for §15(c)–(d) is the spell rule of RSI VII
    §20(a), not A1. So A1 is a comparison here, on no route, and its absence blocks nothing. If
    GraphConnectivityAndFlows' package does not take it, §15 names it in a Classification line as
    the lattice form of (c) and (d).

**Notes for other designs.**
- **N1 (for InterpolationAtRetainedPlacesPartV's design, optional).** If IRP V states §24(b) with
  the engagement's components named, namely the launch k with Fair(boat(t, k)) (its §23) and the
  regatta of RestrictionSpacesOfStationsPartVI §31 with the stitched plates, then §12(a) here cites
  it and adds only the seated conjunct, by §11(c). Otherwise §12(a) inlines the components, as
  filed.
- **N2 (for EllipticCurveTorsorPointsPartV's design).** That brief's C3 says ExistenceOfInitialSquares
  exists nowhere, which was true when it was written. It is now board target #45308 with this
  brief. Its design may name 6.23 (Plans and `P(1/2)` under PrismAPI and WAPI, C3) in prose, for
  the status of its (H2). This is not a *Needs:* edge: the instance of the initial-model class that
  (H2) needs (`Initial/Launch.lean`) is restated by no roadmap, and this roadmap does not state it.

## Consumers

- **No filing on the board takes a statement of this roadmap as an input.** EllipticCurveTorsorPointsPartV
  (design #43348) names §23 in prose, for the status of its hypothesis (H2) (N2).
- **The step that builds the initial model** (`Initial/{Launch, Premiere}.lean`, the class of
  `Initial/Theory.lean`) takes Plans and six further classes (tapes, flags, portals of rank circuits,
  wear, shows, pods). No board target restates it. A future target that does is this roadmap's
  consumer: of Plans (2.7) and of the gates, operators, scripts and venue (1.1–2.5), which the
  filing calls the contract for such roadmaps.
- Through it, the family's end goal named by the filing: TateShafarevichFiniteness (main). It is
  not a direct consumer, and its README does not name this roadmap.

Merge order: after every supplier above, the board designs among them included.

## Sources

Both are in `packages/ExistenceOfInitialSquares/sources.toml`. The service fetched each from the
authors' repository at commit 25d68c0 (licence class author-page, Apache-2.0; machine-written, not
refereed) and certified it. The keys are those of the family's other briefs. No text is missing,
and `needs-references.toml` is not written.

| Key | Work | Locators (printed pages; page positions equal printed numbers) | Used for |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | Definition 5.28, p. 84; Theorem 7.2, p. 128; §20.1 and Construction 20.1, p. 500; Lemma 20.2 with the paragraphs "Equal weights for the embeddings above a prime" and "Rectangular matrices by padding with zeros", p. 501 | the comparisons of §§1–2, 5, 7, 9, 11, 14, 18, 24 |
| OAI26lib | OpenAI, formal library, openai/math `lean/OAI/NumberTheory` at commit 25d68c0 | the files and declarations of the Final targets; located: `Initial/{Launch, Premiere}.lean`, `RankCircuits/NSA/StdPart.lean` | the routes, read as text |

- Every filed manuscript comparison matches the PDF. Definition 5.28 defines gates on finitely many
  addresses, a cost by the normalised log⁺ of the house, and the group algebra of the gates over the
  spectator ring. Theorem 7.2 ends with the weight 1/n_K of each horizontal embedding. The
  equal-weights paragraph divides the weight of each place above q equally among the
  [K_v : ℚ_q] embeddings that induce it. The padding paragraph pads rectangular blocks to square
  arrays of a standard power-of-two size (report).
- No book or paper is cited, and none is needed. A1, G1 and G2 are written in full from the cited
  sections and Mathlib.

## Risks

- **R1. Foundations on the board.**
  - Every object above the libraries rests on board designs or targets not yet written. About
    thirty-five parts of fifteen families are involved, and OptimizationAlongIncreasingPaths I–III
    are claimed with no brief.
  - The design can be written now against the filed numbers (C5). It merges after all of them.
  - At the pins, `Suggested.lean` holds only the standard forms of C10.
- **R2. Supplier ids will move.** OIP I–III, RSI VII and VIII, IRP II, III and V, and SAR (whose
  ids become 3.15, 4.16, 4.17) may renumber when their briefs and READMEs land. The Conventions
  table follows them.
- **R3. The headline is conditional (C3).** The filer asks for a closed statement with no
  hypothesis. Its first conjunct is equivalent to the Riemann hypothesis, and the family's rule
  keeps PrismAPI and WAPI as hypotheses. A reviewer reading only the filed text may ask for the
  unconditional form. The README must say why it is not stated, citing the four briefs of C3.
- **R4. Choices and the gate (C6, G1).** Each of the three choice definitions has a route-preserving
  general form (G1), but the design must write it before the gate runs. G1(a) asserts no existence
  of an exponent. If a reviewer asks for one, it is a question about additive maps ℝ → ℤˢ that the
  filing leaves open.
- **R5. Words and letters (C7).** The filing reuses mask, plan, paid, fit, house, book and colored
  inside the roadmap, and palette, seat, gate, script, setup, hall and play against suppliers. The
  design fixes each in one Notation table.
- **R6. Unrefereed sources and the family's composite claim.**
  - Everything rests on a machine-written, unrefereed library and manuscript. The manuscript is a
    comparison only.
  - The 40 files read contain no `sorry` and no axiom. Their terms install PrismAPI and WAPI, and
    through SAR §17(c) the fees rest on the library's own statements on zeros of zeta functions
    (PL 5.8 and PL XII 4.15(b), as SAR's filing records).
  - So Plans, as the library produces it, passes through statements of Riemann-hypothesis strength.
    C3 keeps that composition out of this roadmap.
- **R7. Two files read through blob pages.** `Initial/Cart/Cool.lean` and
  `Initial/Seating/Roll.lean` were refused as raw files and read through their GitHub blob pages,
  whose extraction does not keep line numbers. Their filed ranges (28–117, 17–38) are checked by
  declaration names only (report).
