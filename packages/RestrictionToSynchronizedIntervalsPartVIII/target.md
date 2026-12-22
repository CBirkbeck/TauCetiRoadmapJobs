Verdict: part-ii
Name: RestrictionToSynchronizedIntervalsPartVIII
Base: RestrictionToSynchronizedIntervals
Owner: none

# Restriction to synchronized intervals, Part VIII: transport of subobjects and maps along a chute; the request to the flux theorem built from a premiered showpiece, with its validity and setup; the station built from an answer; the three headlines

Filed as board issue #42334. The filed text (`packages/RestrictionToSynchronizedIntervalsPartVIII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the conventions C1–C10, the general statement G1 and the addition A1 below. The report
(`reports/TARGET-RestrictionToSynchronizedIntervalsPartVIII.md`) records the searches, the checks of
the filed mathematics against the formal library and the manuscripts, and the citation census.

## Scope

The family has eight parts. Part I is this roadmap's Base, with a triage file (verdict `design`).
Parts II–VII have triage files with verdict `part-ii` on Part I. None has a README yet.

| Part | Roadmap | Board issue | Subject (filed) | Relation to this part |
| --- | --- | --- | --- | --- |
| I | RestrictionToSynchronizedIntervals | #42327 | stations, portals, renders, asks and outcomes, the rendering contract (§17), albums | supplier (§§12, 13(c)–(d), 15, 16, 17, 18) |
| II | RestrictionToSynchronizedIntervalsPartII | #42328 | filings, docks, the sound scan (§12(b)), the stage (§13), Arranges stated (§14(b)) | supplier (§§8, 10–15) |
| III | RestrictionToSynchronizedIntervalsPartIII | #42329 | marquees (§16), cursors (§17), ports, paddles, the dial (§18) | supplier (§§16–18) |
| IV | RestrictionToSynchronizedIntervalsPartIV | #42330 | the guard theorem (§§11–12), radix synchronization (§13), the probe law (§14), budgets (§§15–16) | supplier (§§11–16) |
| V, VI | …PartV, …PartVI | #42331, #42332 | traces, frames, bindings; slot bindings, spreads | not cited (consumed through Part VII) |
| VII | RestrictionToSynchronizedIntervalsPartVII | #42333 | the rebased trial, the mesh law (§21(e)), the gain law (§22(b)), the upgrade (§24(d)), the rolling family (§25) | supplier |
| VIII | this roadmap | #42334 | chutes, the request, the station from an answer, the headlines (§§19–21) | — |

**Why `part-ii`.** The target continues the family in its own direction. Parts I–VII build the
vocabulary of stations and the theory of synchronized cuts and their rebasing; this part applies
them, with the flux theorem, to the plates of a premiered showpiece and assembles the family's three
headlines. It cites Parts I–IV and VII on its routes and is cited by none of them except in prose. By
the family's convention (as for the other parts, and for RestrictionSpacesOfStationsPartIII and
VerticalFluxReductionPartIII), Part I is the Base. Here Part I is also a mathematical supplier.

**Not a duplicate, no merge.** I compared the target, object by object and library file by library
file, with every open target and design on the board, with main and the open roadmap pull requests,
and with the pinned Mathlib and Tau Ceti (report, "Searches").
- No other filing restates any of the 33 library files of this part (`EllipticRank/Shuttle/*`, the
  `Desk` files listed in the Source lines, `Ambient/Pool`, `Arrow/{Jam, AtHome, Little, Keeps,
  Session, SetList, Activate}`, `Production`). InterpolationAtRetainedPlacesPartIII's brief says
  the `Arrow` and `Desk` files listed are this part's; InterpolationAtRetainedPlacesPartV's brief
  (its G3) says the production theorem (§21) is this part's.
- *VerticalFluxReductionPartII* (#43228) defines requests, validity, setups, Answer and the flux
  theorem and proves none of them for a particular plate system. This part builds one request and
  proves its validity and setup. That makes this part a consumer and VFR II a supplier, not a
  second owner.
- *InterpolationAtRetainedPlacesPartIII* (#43091) has "cables" (its §21: paths, sockets, spools of a
  run), and ObstructionToMixingPartII has another kind. Both differ from the cables of §1 here,
  which are pairs of arrows along a chute; the word is a homonym (C7). *RestrictionToSynchronizedIntervalsPartV*
  owns Sends (descent along a trace) and slot bindings knot, knot₂. Its brief records as homonyms the
  shuttle send of §2 and the knots (f, g) of §2(b).
- *RestrictionToSynchronizedIntervals* §§13–14 (portals between length categories at two scales)
  and §§1–3 here (shuttles and relays along a chute) are other objects. The portals of the
  rendering contract are used in §18; the chute transport is used in §§5–8 and 12.
- *GlobalAndLocalRegisters* I §15 owns zooms, chutes and drop. It states nothing about arrows
  carried along a chute. §§1–3 here build that transport on §15(c).
- *RestrictionSpacesOfStationsPartIII* §13 defines rolling families and soundness. Part VII §25
  proves them for roll(z), and §19 here packages that as RebaseDone, as RSS III's brief says.
- *RestrictionToSynchronizedIntervalsPartII* §14(b) states Arranges. §20 here proves it.
- *RankAndOrderOfVanishing* (open pull request #7620) and ZerosOfEllipticLFunctions (#7622) take the
  collection's joint statements as hypotheses. Neither restates Arranges or the production theorem
  (`roadmaps grep` finds no Arranges, RebaseDone, `Desk/` or `Production.lean` anywhere).
- *Libraries.* Neither pinned library has length categories, chutes, plates or requests. For A1:
  Mathlib has no potential games. Tau Ceti has `IsPureNashEquilibrium` (`TauCeti/GameTheory/PureNash.lean`)
  and nothing approximate. PotentialGamesAndPriceOfAnarchy (main) states only exact improvement
  paths for finite strategy sets.

**What this part owns.** Five layers and a comparison section, in the filed order, which the
dependencies force. In detail:
- §2 needs §1, and §3 needs §2. §5 needs §§2–3, §6 needs §5, and §8 needs §§3, 6.
- §10 needs §8, §11 needs §§4, 8 and 10, §12 needs §§3–4, 6–8 and 10–11, §13 needs §§6, 9 and 12,
  and §15 needs §§6 and 14.
- §16 needs §12, §17 needs §§4, 12 and 16, and §18 needs §§7 and 16–17.
- §20 needs §§4, 9, 13, 15, 16, 18 and 19, and §21 needs §§19–20.

No section needs a later one. The filed layer titles use the library's words. The design names each
layer by its mathematics. Recommended:

| Layer | Filed § | Recommended title |
| --- | --- | --- |
| 1 | 1–3 | Transport of subobjects and maps along a chute: cables, shuttles, relays |
| 2 | 4–8 | The plates of a premiered showpiece at two scales: guard menus, intertwined maps, carried residues and the transfer of charges |
| 3 | 9–15 | A request to the flux theorem: prices from saturated carts, synchronized cuts, validity and setup |
| 4 | 16–18 | From an answer of the flux theorem to a station with an album and a history |
| 5 | 19–21 | The headlines: soundness of the rolling, the arrangement, the closing statement |
| — | 22 | Comparison with the manuscripts (states nothing) |

**Headlines of this part:**
- §19: RebaseDone, every rooted plain plate system has a sound rolling family with SoundScan;
- §20: Arranges from five hypotheses;
- §21: the closing statement, in the form of C3.

**Imported by name and section, never restated** (filed ids until each supplier's design maps them,
C1): see Suppliers.

**Not in this part** (as filed):
- the proofs of the five hypotheses of §20, and the rendering contract and its proof (Part I §17,
  and Part I's R1);
- the definitions of requests, validity, setups, Answer and the flux theorem (VFR II §§1–3);
- of Arranges (Part II §14(b)); of Delivered, Premiere, Signed and souvenirs (IRP III §11); of the
  rendering vocabulary (Part I §§13–18);
- the effective prime count P(1/2) as a statement without hypotheses (C3);
- the manuscripts' constructions (M2 §§17–18, M1 Theorems 3.65, 3.75, 3.80, 3.82), which are
  comparisons only.

### Conventions (binding on the design)

- **C1. Section ids.** Keep §§1–22 and every clause letter. The minor id is the filed number:
  Layer 1 gives 1.1–1.3, Layer 2 gives 2.4–2.8, Layer 3 gives 3.9–3.15, Layer 4 gives 4.16–4.18 and
  Layer 5 gives 5.19–5.21. §22 is a closing comparison subsection, not a `### k.n` target.
  - If a check refuses ids that are not contiguous, use 1.1–1.3, 2.1–2.5, 3.1–3.7, 4.1–4.3 and 5.1–5.3.
    Either way, Conventions carries one table from every filed `§k(x)` to its place, as in the
    family's other briefs.
  - Who cites this part: every target that names it does so in prose. Parts I–VII cite §§19, 20 and
    21 (the family's Scope paragraph), and Part IV §17(1) cites §12(b). Part V's and Part VI's
    homonym notes name §§1–3, 2(b) and shadow(a). RSS III's brief (its G6) names §19, IRP V's brief
    (its G3) names §21, and RSS VI's brief names the stencil (§10(b)). None of these may become a
    Needs edge, since all those roadmaps come earlier. The ids stay readable.
  - Cite suppliers by the ids their designs adopt, through their Conventions tables. Recheck them
    when a supplier design renumbers.
- **C2. Locators.**
  - M2 (`OAI26TSF`) and M1 (`OAI26BSD`) are cited by printed number, printed title and printed page
    (Sources). The filed `build/main.tex` lines never appear in the README.
  - The formal library (`OAI26lib`, commit 25d68c0) is cited by file path and declaration name. The
    filed `file:line` ranges are all correct (report) but are not README locators.
  - The library's names differ from the filing's in places. The spelled isomorphism of §3(a) is
    `Fold`, the dresses of §13 are `velvet*` and `robe`, and the closing statement is `production`.
    Name each once, in its Source line.
- **C3. The closing statement (§21) keeps PrismAPI and WAPI as hypotheses.** The filed §21 asserts
  P(1/2) and Arranges with the rendering contract as its only hypothesis. The library's `production`
  gets P(1/2) by composing PrismAPI and WAPI, which PressureLawsAndTaggedPacketsPartIII §§8 and
  9(c)–(d) prove (`prismAPI`, `wapi_of_prism`), with Hospitality and SAR I §17(c).
  - P(1/2) (RankAndOrderOfVanishing 4.1 at σ = 1/2) is equivalent to the Riemann hypothesis.
  - Three briefs already forbid any section to state that composition or P(1/2) without hypotheses:
    SimultaneousArithmeticRealization's G8, PressureLawsAndTaggedPacketsPartXII's G3 and R4, and
    InterpolationAtRetainedPlacesPartV's G3. The last of these names this §21 as the place of the
    composition and keeps Delivered under its hypotheses for the same reason.
  - So §21 is stated as follows. *Assume the rendering contract (Part I §17), PrismAPI
    (PressureLawsAndTaggedPacketsPartIII §7) and WAPI (PressureLawsAndTaggedPackets 2.1). Then
    P(1/2) and Arranges hold.* The route is the filed one, with the two instances taken from the
    hypotheses: Audience (SAR V §24(c)), SAR I §17(c) and Delivered (IRP V §27(c)) each use them.
    Status: T1 given cited.
  - The README names PL III §§8, 9(c)–(d) in prose only (Classification). It says that the
    library's term takes only the rendering contract, that this roadmap does not state that
    composition, and that no section asserts a Riemann hypothesis.
  - The README cites RankAndOrderOfVanishing 4.1 for the statement P(σ) and names 4.1(b) in prose
    (the filing's field). It does not cite 4.1(c), as SAR's G8 decides.
  - If the board later accepts the unconditional composition, the filed form is §21 combined with
    PL III §§8, 9(d). This triage does not add it.
- **C4. Corollaries of supplier clauses.** Several filed clauses are short consequences of a stated
  supplier clause. Keep each under its id, as a corollary that cites the supplier, not as new
  theory:
  - §1(b) (w(out U) = w(U)): RestrictionSpacesOfStations §13(c) (w(f(U)) = w(U) when an arrow g has
    g∘f = id), with back∘out = id on pins.
  - §3(a)'s list of spelled isomorphisms: the isomorphisms (X × Y)^I ≅ X^I × Y^I and
    (X^I)^J ≅ (X^J)^I are ExtractionOfGaussianFlags §1(d). Their maps are built from eval, single
    and Π, which VerticalFluxReduction §3 spells. The weight clause is RSS §13(c) for f and f⁻¹.
  - §7 (carried residues): Carry is the graph of a residue map. For scales G ≤ H, the G-moderate
    hyperreals form a convex ring inside the H-moderate ones. Its image in R_H is a convex ring
    with residue field R_G (ValuationsOfOrderedFields §4(d), last sentence, with the residue order of
    its §3(d)). Carry(x, a) holds exactly when x lies in that ring and has residue a. The filed laws
    are that the residue map is an order-preserving ring homomorphism, and transitivity is
    composition of these maps. HyperfiniteLengthCategoriesPartII's brief (its G2–G4) identifies
    HLC II's scales with ValuationsOfOrderedFields' convex rings. §7 stays a final target as filed
    (T1). The route may cite VOF §§3(d), 4(d) through that identification, or keep the filed
    ideal-arithmetic route. Either way, the Classification line names the place.
  - §14(c): the clause dim ker sub(α, U)(k) ≤ dim ker α(k) and the link along the inclusion are
    InterpolationAtRetainedPlacesPartIII §4(c) (pullback along an injection) at the inclusion.
- **C5. The link calculus of §15(d) is stated as a clause.** The route of §15(d) uses six rules for
  "f links a to b" (IRP III §4(a)): composition; copairs; negatives; legal copowers; eval_i from
  a^I to a; inverses of bijections. IRP III §4(a)–(b) states composition, products and pairings into
  a power, not the other four.
  - The design states the four missing rules for endomorphisms of objects of any length category at
    a scale (an element chase each), as a clause of §15 named by its mathematics, and cites IRP III
    §4(a)–(b) for the rest.
  - If IRP III's design adds them to its §4, cite them there instead. IRP III precedes this part, so
    no Needs line of IRP III may point here.
  - §3(5) (Runs is closed under the same operations) is the relay counterpart and stays in §3.
- **C6. Notation and the vocabulary used without restatement.** The filed Conventions paragraph
  lists the imported vocabulary with its owners. The design keeps it as a Notation table with the
  owners' ids (C1), and restates none of it.
- **C7. Homonyms and renamings.** The filing reuses words that its own suppliers use for other
  objects in this same part. Fix one meaning each in Notation. Those marked *rename* collide inside
  the part's own statements.
  - *rename* **link**: link(x), line and box (§5(b), relays) collide with "f links a to b"
    (IRP III §4(a), used in §§14–15), with Part III §17's link and with IRP III's box(v) (§§14(b),
    (d), 15(b)). Give the relays other names, for example lane relays λ(x), λ₁ and λ_ports.
  - *rename* **enter**(Y) = line.send(Y) (§8) collides with the marquee's enter (Part III §§16–17),
    which §12(c) uses in the same line.
  - *rename* **ask**: the request of §11 collides with Part I §16(a)'s asks, which §17(c) calls
    "file", and with RSS III §9(d)'s ask(j) of a quote sheet. Name the request (for example
    req(z)), keep "ask" for Part I's, and write the quote sheet's map as filed. Do not call Part I's
    ask "file".
  - *rename* **menu**(i) (§16(d)) collides with the menu of showing(v) (§§5(a), 9(c), 10(b)).
    **pass**(T) (§16(d)) collides with Pass(x, y, A) (RSS II §2(c), used in §5(e)). **Best**
    (§10(d)) collides with Part I §5's best points. **sheet** (§10(e), a net of quotes) collides
    with the sheets of RSS II §4(b) and b(d).sheets (§17(b)). **band** (§14(b)) collides with VFR
    II's bands (§18). **total** (§8) collides with VFR II's total = V^Big and with Total(z)
    (RSS III §11).
  - *rename* **letters**:
    - M is a mill in §1 and the middle plates from §4 on; c is a chute in §1 and a quote from §6 on.
    - r is a zoom (§1), a rack (§14) and a rolling family (§17); t is the souvenirs (§4) and a
      template (§§16, 20).
    - p is a relay (§3), a predictor (§10(c)) and a concert (§§16–21); b is a showpiece (§4), a
      spelling (§2(b)) and a span b(d) (§16).
    - a is a guard (§4(c)), a mask (§5(a)), a spelling (§2(b)) and a signed cell table (§§14–15).
    - k is notches (§4), a menu element (§9), a key (§14) and the real k of Arranges (§20). n is
      rowCount (§4), the station's n (§15(a)) and the player count of A1.
    - K is 510000000 (Conventions), Ports of M (§§6, 11) and VFR II's index type. H is the high
      plates and a generic scale (§7).
  - *Words used elsewhere for other objects* (record once, no rename needed):
    - cable: IRP III §21, ObstructionToMixingPartII.
    - send and knot: Part V's Sends, knot and knot₂. run: IRP III's runs of a playhouse. relay:
      ArithmeticTensorPricesPartII (open pull request), NetworkCodingAndMulticast.
    - fold: GLR I §15(b)'s fold, used in §1(d), against the library's `Fold` of §3(a).
    - toll: a third toll, beside Part VI's and RSS III §6(d)'s. shadow: Part VI's shadows. seat:
      RSS II §12's Seat, Part VII's seatOf, VFR II §9's seats.
    - stencil: IRP II §7's stencil, and RSS VI's brief. sockets: IRP III's Sock. guard: Part I §1,
      Part V §6(d), RSS §3.
    - good: a good cut (RSS III §11) against a good endomorphism (VFR II §1(d)). Ready(b) against
      Ready(tol, a). base(c) (§15(d)) against IRP II §9's base(n).
- **C8. Statuses as filed.**
  - Final targets lists the statuses. Every theorem has a closed term at its Source line: no
    `sorry`, `axiom` or `native_decide` in the 33 files (report).
  - "Proved in the collection's Lean development" stays only where the filing says it: §19, §20
    (under (i)–(v)) and §21 (under the rendering contract, in the library's form; C3).
  - The design keeps the filed §22 comparisons with printed numbers and pages (C2), and the filed
    sentence of §20 that no step reads the filing's prime-count field.
- **C9. Hypotheses where they are used.** §§4–8 and 10–18 hold "for a roost". A roost is a
  playhouse with a showpiece b, Ready(b), souvenirs t and Signed(b, t). §§9 and 14 hold for any
  playhouse, and §§1–3 for any input, zoom, mills and chute. Every statement in the README names
  its standing hypotheses in its own clause, not at the head of a layer. Roost is a definition with
  four fields, not a class assumed throughout.
- **C10. The acceptance test** (Risks R2). `Suggested.lean` states the elementary cores listed in
  R2. Nothing else is statable at the pins.

## Final targets

Each filed section is a final target at the filed generality, with its filed status, except §21,
which takes the form of C3. The locator `filed §k(x)` is the section and clause of the filed text.
Library locators are files and declarations of OAI26lib at commit 25d68c0, under
`lean/OAI/NumberTheory/EllipticRank` (ER). Every filed Source line was matched to its declarations
(report). The statements are the filed ones and are not repeated here.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(d) | cables along a chute; zip and its lattice laws; weights (C4) and dims carried; product, plain and power cables | T1 | `Shuttle/Cable.lean` (`Cable`, `zip`, `equal_weight`, `dim_zip`, `ht_zip`, `pow`) |
| T2 | §2(a)–(c) | shuttles and send; knots and their closure; run(f) through graphs, its functoriality | T1 | `Shuttle/Send.lean` (`Shuttle`, `send`, `Knot`, `Knot.image`), `Shuttle/Run.lean` (`run`, `Knot.run`, `send_after`, `run_comp`) |
| T3 | §3(a)–(b)(1)–(5) | spelled isomorphisms (C4); relays with amplification N, send, run, lift, products, powers, the probe identity, Runs and its closure | T1 | `Shuttle/Fold.lean` (`Fold`, `weight`), `Shuttle/Relay.lean` (`Relay`, `send`, `run`, `lift`, `prod`, `pow`, `send_probe`, `Runs`) |
| T4 | §4(a)–(d) | the roost; numerics of M; the ribbon and the rig; the guard index, guard and shadow; attunement from invariance | definitions; T1 given cited | `Desk/Roost.lean` (`Roost`, `marquee`, `ribbon`, `rig`, `guards_small`, `guard`, `shadow`, `play`) |
| T5 | §5(a)–(e) | drop of masks and pins; solo, choir, the lane relays (C7); listening; the Runs criterion; Runs for ev, br, struts, vx, paddles | T1 given cited | `Desk/Connection.lean` (`solo`, `choir`, `link`, `heard`, `link_pin`, `link_ev`, `link_strut`, `link_vx`, `link_ad`) |
| T6 | §6(a)–(b) | guards, jingles, parcel, unsay, branch choice, pick and select run; the load relays; closeUp, issueCols and tubes run | T1 given cited | `Desk/Pair.lean` (`runs_guard`, `loadRel`, `runs_tube`) |
| T7 | §7 | carried residues and their laws (C4) | T1 | `Desk/Carry.lean` (`Carry` and its lemmas) |
| T8 | §8(a)–(c) | duct and toll; the toll at ⊥; the toll carried to the middle; the cash transfer Ej_12·costCart_H ≈ costCart_M | T1 given cited | `Desk/Charge.lean` (`toll`, `toll_floor`, `toll_corr`, `transfer_cash`) |
| T9 | §9(a)–(c) | the regime of input(high); the pool; paints of the menu and their reads | definitions; (a), (c) T1 | `Ambient/Pool.lean` (`regime`, `pool`, `paint`, `read_paint`) |
| T10 | §10(a)–(e) | the mesh law for M and the cash bound; stencils and the mask cost; guess and bid; Best and saturation (through A1); the net of quotes and the order | (a)–(e) T1 given cited; A1 T1 | `Desk/Order.lean` (`mesh`, `stencil`, `mask_cost`, `guess_quality`, `bid_close`, `market`, `Best`, `exists_best`, `best_sat`, `sheet`, `order`) |
| T11 | §11(a)–(d) | the request (C7); bare sections and dims; the price formula; target and rate bounds; price at ⊤ | (a), (b), (d) T1; (c) T1 given cited | `Desk/Request.lean` (`ask`, `numerics`, `target_ok`, `top_bound`) |
| T12 | §12(a)–(f) | dims and leaks carried; synchronized cuts are attuned; extend, radix synchronization, toll and target carried; spans, amount, gain and price monotonicity; minting; Dressed gives validity | T1 given cited | `Desk/Threshold.lean` (`enter_attuned`, `extend`, `toll_carry`, `span`, `gain_carry`, `price_mono`, `mint`, `Dressed`, `valid`) |
| T13 | §13 | dresses of maps and their closure; Dressed holds; the request is valid | T1 given cited | `Desk/Dress.lean`, `Desk/Curtain.lean` (`velvet`, `velvetAlarm`), `Desk/Box.lean` (`velvetTube`, `robe`, `dressed`, `valid_ask`) |
| T14 | §14(a)–(e) | jams; band and beat with the kernel bound; restricted actions (C4); sharp pins kept; sessions and jam(v, k) | T1 given cited | `Arrow/Jam.lean`, `Arrow/AtHome.lean` (`band`, `beat_active`), `Arrow/Little.lean` (`sub`, `links_of_map`), `Arrow/Keeps.lean`, `Arrow/Session.lean` (`session`, `spark`, `jam`) |
| T15 | §15(a)–(d) | id + id injective; the opener's activation; a setup from Premiere and good jams; the link calculus (C5) and goodness of first(j) | (a), (b), (d) T1 given cited; (c) T1 | `Arrow/Activate.lean` (`double`, `opener`, `start`), `Arrow/SetList.lean` (`Premiere.setup`), `Desk/Style.lean` (`link_alarm`, `baseLine`, `link_tube`, `base_clean`, `good`, `setup`) |
| T16 | §16(a)–(d) | meets under extend and rebased restriction; hits; a hit for every concert; the span of a hit mints, pass (C7), menus, seats | T1 given cited | `Desk/Hit.lean` (`reb_restrict_dim`, `Hit`, `hit`, `b`, `pass`, `seat`, `seat_dim`) |
| T17 | §17(a)–(c) | numerics of the receipt scale; the scope, cuts and axis; Part I's ask of the trial (C7), good menu cuts and the mesh sale | T1 given cited | `Desk/Ask.lean` (`scope`, `file`, `good_menu`, `meshSale`) |
| T18 | §18(a)–(f) | the rendered section and its cuts; dimension ratios carried; emit forwards; the price page; the dock, album and history; the station from an outcome | T1 given cited | `Desk/Redeem.lean` (`ratio`, `forwards`, `price`, `dock`, `album`, `history`, `redeemed`) |
| T19 (H) | §19 | RebaseDone | T1 given Part VII §25; closed term | `Desk/Finale.lean` (`RebaseDone`), `Desk/Exit.lean` (`rebase_done`) |
| T20 (H) | §20 | Arranges from (i) the flux theorem, (ii) the stackable test, (iii) the rendering contract, (iv) RebaseDone, (v) Delivered | T1 given (i)–(v) and cited; closed term under (i)–(v) | `Desk/Finale.lean` (`at_roost`, `at_playhouse`, `arranges`); located: `Desk/Result.lean` (`Arranges`) |
| T21 (H) | §21 | P(1/2) and Arranges, given the rendering contract, PrismAPI and WAPI (C3) | T1 given cited | `Production.lean` (`production`, which takes only the rendering contract; C3); located: `Desk/Premium.lean` (`luxury`), `Main.lean` (`arithmetic`) |

§22 states nothing (C1). It compares the part with M2 Definition 17.16, Theorem 17.17(ii),
Definitions 18.1–18.2, Proposition 18.3 and Theorem 18.5, and with M1 Theorems 3.65, 3.75, 3.80 and
3.82. It gives the scales used: EjS_50, EjS_17, EjS_54 and receipt = SlackS_600000000.

### General statement beside the filed ones (principle 3)

- **G1. Approximate improvement paths in every game with a bounded exact potential.** The filed
  addition (A1 below) is stated for one function Φ on profiles. That is the identical-interest game
  C_i = Φ for every player i, of which Φ is an exact potential (PotentialGamesAndPriceOfAnarchy
  1.1). Its route uses only that a deviation lowering the deviator's cost by more than δ lowers Φ
  by more than δ, which every exact potential gives. A1 is therefore written for cost games with a
  bounded exact potential. The filed form is a named special case and stays a final target as
  filed. Both live in PotentialGamesAndPriceOfAnarchy (Suppliers). This part cites the filed form
  in §10(d), transferred to the internal set of branch families bought at a client (HLC I §5), with
  Φ = −bid, players Quota and base points 0.

No other filed statement is a special case of a more general one that the sources support:
- §§1–3, 7, 14(a)–(c), 15(a) and the link calculus (C5) are already stated for every input, chute,
  length category, plate system or action. Where a supplier states the general form, C4 cites it.
- §§4–6, 8, 10–13 and 16–18 concern the plate systems of one premiered showpiece. They are the
  route to the headlines, and their constants (Ej_12, Ej_13, Ej_15, Ej_20, EjS_5, EjS_10, EjS_14,
  EjS_17, EjS_18, EjS_50, SlackS_550000000–SlackS_640000000, receipt) are the interfaces of
  VFR II §2(a), RSS III's mesh law and IRP II §1. No parametric form is a target, as Part VII's
  brief (its C8) decides for the same constants.

## Suppliers

All are on the board, on main or in open pull requests, and must precede this roadmap in the merge
order. RankAndOrderOfVanishing and PressureLawsAndTaggedPackets are in `merge-order/ORDER.txt`; the
others are not yet. This part is the end of the family's chain: it comes after every roadmap below.

*The family* (Needs edges):
- **RestrictionToSynchronizedIntervals** (Part I, the Base; #42327): §12(a) (pockets), §12(c)
  (anchorages, stations), §13(c)–(d) (portal matching), §15(a), (c) (scopes, renders), §16(a), (b),
  (d) (asks, outcomes, the mesh sale), §17 (the rendering contract, a hypothesis of §§18(f), 20–21),
  §18 (albums).
- **RestrictionToSynchronizedIntervalsPartII** (#42328): §8(a) (the square root of −1), §§10–11,
  11(a), 11(c) (filings, docks, the camp's pocket), §12(b) (SoundScan), §13 (the stage), §14(b)
  (Arranges), §15 items 3–8 (comparison, prose).
- **RestrictionToSynchronizedIntervalsPartIII** (#42329): §16 (marquees, spread, enter), §§16–18,
  §18(c) (ports, paddles, ad).
- **RestrictionToSynchronizedIntervalsPartIV** (#42330): §11(a)–(d) (guard index, rig, guard maps,
  attuned), §12 (the guard theorem), §13 (radix theorem, spread mass), §14(a), (d) (tubes onto, the
  probe law), §15(a)–(c) (budgets), §16(b) (the receipt scale is low), and §§11–14 for the maps
  (jingles, parcel, unsay, pick, the guard map, tube).
- **RestrictionToSynchronizedIntervalsPartVII** (#42333): §21(e) (the mesh law), §22(b) (the gain
  law), §24(d) (the upgrade), §25 (roll(z), sound, SoundScan).

*Outside the family* (Needs edges unless marked prose):
- **HyperfiniteLengthCategories** I (#42849): §5 (transfer), §12 (choice), legality.
  **HyperfiniteLengthCategoriesPartII** (#42868): §§1(b), 2(b), 6(a)–(b), 14(b)–(e).
  **HyperfiniteLengthCategoriesPartIII** (#42875): §§4–17 (maps, graphs, images, products, weights
  §17, modularity §7). **HyperfiniteLengthCategoriesPartV** (#42890): §1(c) (low, thin), §2(d)
  (readiness of the oracle). **HyperfiniteLengthCategoriesPartVI** (#42895): §14, §14(a) (sectors).
- **ValuationsOfOrderedFields** (#42657): §§3(d), 4(d), for §7's route or Classification (C4).
- **GlobalAndLocalRegisters** (#42955): §15(b)–(c) (zooms, fold, chutes, drop).
  **GlobalAndLocalRegistersPartV** (#43014): §16(d) (a delivery; §21).
- **RestrictionSpacesOfStations** (#42910): §§6–7, 7(c), 13 (lucid and whole objects; C4).
  **RestrictionSpacesOfStationsPartII** (#42933): §§1, 2(c) (Pass), 8, 13.
  **RestrictionSpacesOfStationsPartIII** (#42932): §3(a)–(b), (e), §7, §9(a)–(d), §10,
  §12(c)–(e), §13(a)–(d).
- **InterpolationAtRetainedPlaces** (#43077): §21 (pools, paints, read, Prediction).
  **InterpolationAtRetainedPlacesPartII** (#43079): §§1(a)–(c), 3(c), 8.
  **InterpolationAtRetainedPlacesPartIII** (#43091): §§2(b)–(c), 4(a)–(c), 6, 6(d), 10(a)–(c),
  11(b)–(f), 12. **InterpolationAtRetainedPlacesPartV** (#43137): §27(c) (Delivered, in §21).
- **VerticalFluxReduction** (#43217): §3 (spellings), §13 (prose: where strictification is
  proved). **VerticalFluxReductionPartII** (#43228): §1(a)–(d), §2(a)–(b), §3(a)–(b), §4(a), (c),
  §7(a)–(b), §8. **VerticalFluxReductionPartIII** (#43246): §18 (the flux theorem, in §21; prose
  in §20).
- **ExtractionOfGaussianFlags** (#43145): §1(d) (C4), §8 (prose), §9, 9(c), 9(e) (templates,
  concerts, Forwards, Reads, the stackable test), §14(e) (the stackable test holds, in §21).
  **ExtractionOfGaussianFlagsPartVI** (#43215): §17 (prose: where the extraction theorem is proved).
- **SimultaneousArithmeticRealization** (#42823): §15(e) (Audience), §16(b) (Hospitality), §17(c)
  (Uniform(K0) and P(1/2) under PrismAPI and WAPI). **SimultaneousArithmeticRealizationPartV**
  (#42867): §24(c).
- **ObstructionToMixingPartII** (#43028): §1 (stock actions). **ObstructionToMixingPartIII**
  (#43029): §21 (the goal). **SamplingFromExpandingNetsPartII** (#42911): §19(b).
  **SimultaneousNearMinimizers** (#43012): §21. **ArithmeticTensorProductFormulaPartX** (#42130):
  §12(a) (the star scene has modular prices).
- **PressureLawsAndTaggedPackets** (open pull request): 2.1 (WAPI, a hypothesis of §21; C3).
  **PressureLawsAndTaggedPacketsPartIII** (#42514): §7 (PrismAPI, a hypothesis of §21); §§8,
  9(c)–(d) in prose only (C3).
- **RankAndOrderOfVanishing** (open pull request #7620): 4.1, the statement P(σ) at σ = 1/2; 4.1(b)
  in prose; never 4.1(c) (C3).
- **PotentialGamesAndPriceOfAnarchy** (main): 1.1 (exact potentials), and the addition A1.

*Libraries:* none on a Needs line beyond what the suppliers carry. R2 lists the Mathlib names for
the acceptance test's cores (`sup_inf_assoc_of_le` in a modular lattice; `pow_lt_pow_right₀`).

**Addition A1, to PotentialGamesAndPriceOfAnarchy (main), as the filing asks.** I searched for the
statement in PotentialGamesAndPriceOfAnarchy's README and `Suggested.lean`, in Mathlib, in Tau Ceti
(`TauCeti/GameTheory`), and in every roadmap on main and in the open pull requests: its §1.2 states
the exact finite improvement property for finite strategy sets only; Tau Ceti has exact pure
equilibria only; ApproximateNashEquilibria (#7627) is about mixed equilibria of bimatrix games. No
approximate improvement-path statement exists, so the whole statement is the addition.
- *Statement (G1 generality).* Let N be a finite set of players with arbitrary strategy sets A_i, and
  C a cost game with an exact potential Φ (1.1) and |Φ(a)| ≤ L for every profile a.
  - (i) If a^0, …, a^k (k ≥ 1) are profiles, each a^(m+1) a unilateral deviation from a^m that
    lowers the deviator's cost by more than δ, then kδ < 2L.
  - (ii) If o is a profile and 2L < |N|·δ, there are a profile a and a player i with a_i = o_i
    and C_i(a with a_i replaced by b) ≥ C_i(a) − δ for every b ∈ A_i.
  - The filed form is the case C_i = Φ for every i. It stays a stated special case, with the filed
    remark on the library's form: one set B, a subset containing a point 0, and the potential
    raised.
- *Route (T1).* (i) Exactness turns each cost drop into a drop of Φ by more than δ, and
  Φ(a^0) − Φ(a^k) ≤ 2L. (ii) As filed, with Φ in place of the deviator's cost. 2L < |N|·δ and L ≥ 0
  force |N| ≥ 1 and δ > 0. Visit the players in a fixed order from o; player m + 1 is still at
  o_(m+1); if the construction never stops, (i) at k = |N| gives |N|·δ < 2L.
- *Optional, same section.* The classical consequence that a game with a bounded exact potential has
  a δ-equilibrium for every δ > 0 (nonempty strategy sets): by (i), improvement paths of more than
  2L/δ steps do not exist, and the end of a longest one is a δ-equilibrium.
- *Placement.* §1.2's statements assume finite strategy sets, and A1 does not. So A1 is a new
  section 1.4 "Approximate improvement paths" (Needs: 1.1), which renumbers nothing. Until it lands,
  this part cites it by title, "PotentialGamesAndPriceOfAnarchy Layer 1 (its section on approximate
  improvement paths)", not by id.
- *Fallback.* If the addition is not accepted, §10(d) keeps the filed route with the lemma stated
  in its Route paragraph, and the Classification line names PGPoA 1.1–1.2.

No other addition is needed. C4's citations and C5's clause were checked against the suppliers'
filed texts (report).

## Consumers

No roadmap cites this part by a Needs edge. Each of the following names it in prose only (C1):
- Parts I–VII of the family: §§19–21 (Scope paragraph); Part IV §17(1): §12(b).
- RestrictionSpacesOfStationsPartIII's brief: §19. InterpolationAtRetainedPlacesPartV's brief: §21
  (the production theorem).
- Briefs that list this part as a consumer: GlobalAndLocalRegisters I and V,
  HyperfiniteLengthCategories I–III, V, VI, RestrictionSpacesOfStations I–III,
  InterpolationAtRetainedPlaces I–III and V, VerticalFluxReduction I and III,
  ExtractionOfGaussianFlags I, SimultaneousArithmeticRealization I and V, ObstructionToMixing I and
  III, SamplingFromExpandingNetsPartII and SimultaneousNearMinimizers.
- *Gaps in other briefs* (this part cites them; their consumer lists omit it): VerticalFluxReductionPartII
  (§§1–4, 7, 8), ObstructionToMixingPartII (§1), PressureLawsAndTaggedPackets (2.1),
  PressureLawsAndTaggedPacketsPartIII (§7; §§8–9 in prose), ArithmeticTensorProductFormulaPartX
  (§12(a)), ExtractionOfGaussianFlagsPartVI (§17, prose), ValuationsOfOrderedFields (§§3(d), 4(d))
  and PotentialGamesAndPriceOfAnarchy (1.1 and A1).
- *Through the headlines*, the end goals named in the filed "why": ZerosOfEllipticLFunctions (#7622)
  and RankAndOrderOfVanishing (#7620), whose arithmetic joint statement the library assembles in
  `EllipticRank/Main.lean` from `production`, and TateShafarevichFiniteness (main). Each takes the
  collection's statements as hypotheses and cites no section here.

## Sources

All three are in `packages/RestrictionToSynchronizedIntervalsPartVIII/sources.toml`. Each was
fetched through the sources service from the authors' repository (licence class author-page,
Apache-2.0) and certified, under the keys the family's other manifests use. No text is missing, and
`needs-references.toml` is not needed.

- **OAI26TSF = M2.** OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields", OpenAI Math Release preprint, December 19, 2026 edition, `paper.pdf` at commit 25d68c0.
  Machine-written and not refereed; used for comparisons only. Printed pages equal page positions (I
  read the running heads). Locators:
  - Definition 17.16 "Passing the tests on the tape" and Theorem 17.17 "Synchronization", whose
    clause (ii) is "Repetition and change of lane index", p. 472;
  - Definition 18.1 "Mesh slots and their probability menu", p. 476;
  - Definition 18.2 "Normalized degree increment" and Proposition 18.3 "Choice of the intervals",
    p. 477;
  - Theorem 18.5 "Simultaneous intervals", p. 484.

  The filing describes Definition 17.16 as "negligible height and leakage at G". That is its
  content; the printed title is the one above.
- **OAI26BSD = M1.** OpenAI, "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  Q", same edition, repository and licence. Locators:
  - Theorem 3.65 "A common interval with matching", p. 88;
  - Theorem 3.75 "Optimization along increasing paths", p. 96;
  - Theorem 3.80 "Final restriction theorem", p. 102;
  - Theorem 3.82 "Restrictions and optimization in one system", p. 107.
- **OAI26lib**, the formal library in the same repository (`lean/OAI/NumberTheory`, commit
  25d68c0). Keyed by `EllipticRank/Desk/Finale.lean`. The other 32 restated or located files were
  read at the same commit through the same service. Consulted as text; nothing was built.
- The addition A1 needs no source: its route is complete. PotentialGamesAndPriceOfAnarchy attributes
  its Layer 1 to Monderer and Shapley (1996) without consulting the paper or giving a locator. If
  the addition names that attribution, it does the same. A citation with a locator would need the
  paper (Games and Economic Behavior 14, 1996); no statement here depends on it, so it is not
  requested.

## Risks

- **R1. Sequencing.** This part is the last link of the collection's chain. It needs about thirty
  supplier roadmaps, almost all of them designs or targets with no README yet. The only exceptions
  are PotentialGamesAndPriceOfAnarchy (main) and RankAndOrderOfVanishing and
  PressureLawsAndTaggedPackets (open pull requests). Parts II–IV and VII are triaged and
  unwritten. The Conventions table (C1) absorbs renumbering. The design waits for at least Parts
  III, IV and VII and for VerticalFluxReductionPartII: nearly every route of §§4–18 cites them.
- **R2. The acceptance test.** Plates, chutes, length categories, R_G, requests and stations are
  definitions of the suppliers and are in neither pinned library. At the pins `Suggested.lean` can
  state:
  - the core of §12(d)'s monotonicity: for reals x, y, g, max(x − y, 0) ≤ |(y − x) − g| + max(−g, 0);
  - the core of §16(a): in a modular lattice, for L ≤ U′ ≤ U and any v,
    U′ ⊓ ((U ⊓ v) ⊔ L) = (U′ ⊓ v) ⊔ L (Mathlib `sup_inf_assoc_of_le`);
  - the core of §10(d)'s gap: for natural e ≥ 3, 2·(2^(e^14))² < 2^(e^15) (Mathlib
    `pow_lt_pow_right₀`, as 1 + 2e^14 < e^15);
  - the core of §11(d): for reals R ≥ 0, s ≥ 0 and c, r, t with c ≤ r + t/1000,
    R·c − s − r·R ≤ (t/1000)·R.

  A1 is stated in PotentialGamesAndPriceOfAnarchy's `Suggested.lean`, not here. Everything else is
  recorded as not statable until the suppliers exist, as the sibling parts record theirs. No
  `set_option`, no sorry'd data.
- **R3. The composite claim** (C3). Composed with PL III §§8–9, the library's production theorem
  yields P(1/2), equivalent to the Riemann hypothesis, from a machine-written, unrefereed library
  that claims no build verification. This roadmap does not state that composition. A README that
  restored the filed §21 would assert it and would contradict three briefs of the collection.
- **R4. Unrefereed sources.** Everything rests on a machine-written, unrefereed manuscript and
  library, consulted as text. Triage did three checks by hand (report, "Checks"):
  - the routes of §§4(a), 4(c), 7, 8(c), 10(c)–(d) (with the saturation step against RSS III §9(c)'s
    ≤ₐ at Ej_12), 11(c)–(d), 12(d), 15(b), 16(a) and of A1;
  - every Source locator against its declaration, and §§19–21 against `Finale`, `Exit`, `Result` and
    `Production`;
  - every manuscript locator.

  It found no error. The design rechecks what it rewrites.
- **R5. Homonyms** (C7). Many words of this part (link, enter, ask, menu, pass, box, band, total,
  Best, sheet) name other objects of its own suppliers, and in places both meanings occur in one
  clause. Examples: §12(c) uses the marquee's spread with this part's enter; §17(c) uses Part I's
  ask beside the request. A README that kept them would state ambiguous or false formulas.
- **R6. The family's headlines stay conditional on Part I §17.** Part I's R1: the rendering
  contract's proof is owned by no target. §§18(f), 20 and 21 take it as a hypothesis, as filed.
- **R7. The addition.** A1 goes to a roadmap on main through the board's additions mechanism. If it
  stalls, the fallback of A1 applies and nothing here changes.
- **R8. Size.** There are twenty-two sections and 33 library files, and §§5–6, 10, 12 and 14–15 have
  many clauses. The design may split a section into several `k.n` inside its layer, keeping the
  filed number findable (C1). It may also give the Runs facts of §§5(e) and 6 as a table.
- No foundation far above the library is needed. Every route uses the named supplier sections,
  lattice identities, the arithmetic of tiny and moderate elements and elementary inequalities.
