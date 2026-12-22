Verdict: part-ii
Name: GlobalAndLocalRegistersPartIV
Base: GlobalAndLocalRegisters
Owner: none

# Global and local registers, Part IV: the forge (the charge of a guard, the market and the motor of a lab, plans, scenes and smelting)

Filed as board issue #41569. The filed text (`packages/GlobalAndLocalRegistersPartIV/filed.md`) is
the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the conventions C1–C8 and to the general statement G1 below. The report
(`reports/TARGET-GlobalAndLocalRegistersPartIV.md`) records the searches and the hand checks of the
filed mathematics.

## Scope

This is Part IV of a five-part family whose Part I is GlobalAndLocalRegisters. Part I's triage is
submitted (board pull request #42951, verdict `design`). Parts II–V are board targets, each becoming
a Part roadmap on the same base:

| Part | Roadmap | Board | Subject (filed) |
| --- | --- | --- | --- |
| I | GlobalAndLocalRegisters | #41566 (triage submitted, #42951) | frames, readers, registers, namings and commands, the delivery class (§15(d)) |
| II | GlobalAndLocalRegistersPartII | #41567 | the engine: markets, layouts and motors; the model M(H) of a motor and its rolls (§§14, 16) |
| III | GlobalAndLocalRegistersPartIII | #41568 | prices in the residue: reads, stages, beds, admissible links, prices, deleting an input and substitution |
| IV | this roadmap | #41569 | the forge: the market and the motor of a lab (§10(b)–(c)) |
| V | GlobalAndLocalRegistersPartV | #41571 | the kiln: the construction of a delivery (the family's headline, §16(d)) |

**What this part is.** Part II turns any motor into a length category at a scale, its model. Part
III prices good tests on beds and proves the inequalities for deleting an input and for
substituting admissible links. This part supplies the motor. For an input z, it reads Part II's
alphabet in z's frame and builds a budget (the stock) and a layout. It prices a guard by the
largest price, over admissible firings, of the test the guard puts on them. Any firing free on the
guard's roots attains it. This is the charge (§5). From Part III's inequalities it proves that the charge satisfies the ten market laws
and the wiring law at every mode. It integrates over the places with their weights and so
constructs, for every lab (an eye with one mode, or the master eye with all places), a market and
a motor (§10).

It then works in the model of a lab:
- plans (Part II's cards with this part's layout) and their zones (§§11–12);
- scenes, internal molds whose invoice reads the length of every plan they depict, so that a
  scene determines one zone (§§13–17);
- batches of the token catalogue, the cold depiction of every plan, and smelting, the zone a valid
  command cuts out of a batch's raw plan at a place (§§18–20).

Part V builds the delivery on these. Every statement holds for every input. Every section is T1
or a definition (or construction) whose fields are T1, as filed.

**Why `part-ii`.**

- **Not a duplicate.** Nothing states the stock or layout of an input, firings, racks, the charge
  of a guard, labs, plans, molds, scenes, batches or smelting: not main, not an open roadmap pull
  request, not a board package, and neither pinned library. The only hit is "smelted
  kimberlites" in DiamondsAndVStacksPartII, another object. The searches are in the report.
- **Not a merge.** No other open target or design restates any of the 24 library files this part
  restates (folder `EllipticRank/FQ/Forge`). Its closest neighbours share words or suppliers only:
  - Part II owns markets, layouts, motors, cards, the model and rolls. This part constructs an
    instance and uses the rest by name.
  - Part III owns beds, links, prices and the substitution inequalities. This part applies them.
  - Part V consumes this part (Consumers).
  - The "labs" and "hot lab of an arena" of PressureLawsAndTaggedPacketsPartIV §2, the "stock" of
    ObstructionToMixingPartII and the "racks" of HyperfiniteLengthCategoriesPartV §13 and
    InterpolationAtRetainedPlacesPartIII are other objects with the same words (C6).
- **A Part roadmap, not a new design.** It continues the family in its direction of supply
  (I → II → III → IV → V). It starts where Parts II–III stop: their abstract market and price
  calculus get a concrete instance. As for the family's other parts, its base is Part I's name.

**What this part owns.** The six filed layers, in the filed order, which the dependencies force:

- **Layer 1, the alphabet of a frame (filed §§1–2).**
  - Tags, targets, coefficient groups, sensors, the amplitude group, ports, the layout eye eye(a),
    amp and route.
  - The reading ping(s, d, v) of a sensor at a mode, with its shift and monotonicity laws and
    validity; seed(k, d) and temper(v, j) (§1).
  - Assignments with pre, cut, inner and outer; render and its identities; roots, probes, panels
    and their calculus up to ≈ (§2).
- **Layer 2, stock, firings, charge (filed §§3–5).**
  - The internal alphabet abc(z), the stock (a budget) and the layout of z (§3, constructions).
  - gap, bar, fuel, root; firings, send, panels on beds; admissible (Ok) and free firings (§4).
  - Rooms and racks, free on fitting sets; back(v, g); the charge and its invoice; the free maximum
    and the comparison of charges (§5).
- **Layer 3, the laws of the charge and the market of a lab (filed §§6–10).**
  - Moving sockets: stepIn, stepOut and the move law (§6).
  - Shears: p − q + r, cross, and the shear law for any two sockets (§7).
  - Joins: the triangle and separation laws (§8).
  - The cloud, methods (single(v), all) with apply and source, labs, cost and bill (§9).
  - The close law; the market and the motor of every lab (§10, constructions).
- **Layer 4, plans and their zones (filed §§11–12).**
  - Plans of a register and their operations nil, map, ker, pair, either, both, run, lost, pre and
    planPi, with their zones in the model of a lab (§11).
  - lockup, lengthRead and length; integration over the places; localAt and the ambient lab (§12).
- **Layer 5, scenes (filed §§13–17).**
  - Footprints, inside, outside and stitched firings (§13).
  - Molds with map, pair, stamp, ker, lock and ~; printOut; the mold of a guard under an
    assignment (§14).
  - Scenes, rawShoot, foot and depiction (§15).
  - A depicting scene reads the length; "shows"; a scene determines its zone (§16).
  - Sparks and coal; knowledge from a spark (§17).
- **Layer 6, batches (filed §§18–20).**
  - Glasses, slots, rods, cords, lines and hear; batches, scene(x, v), sings, rawPlan, glazed;
    depictions of raw, glazed and lost plans (§18).
  - Parcels: load, view, select, dataMap, testMap; the stage of a batch; input, query, load, probe
    and read of a plan; the cold depiction of every plan (§19).
  - Smelting: medium, heat, line, smelt, charm and the molten zone with its three rules (§20).
- **The manuscript (filed §21).** What M2 states and the six differences. This is not a target
  (C1).

**Boundaries.** Imported by name and section, never restated:

- Parts I–III of this family, at the filed ids of the filing's "Owned elsewhere" paragraph.
- HyperfiniteLengthCategories Parts I, II, III and V; SimultaneousFeasibilityOfPrices Part I;
  PressureLawsAndTaggedPackets (README 1.6) and PressureLawsAndTaggedPacketsPartIV (Notation and
  §1); RestrictionSpacesOfStations Part I §8(a).
- Mathlib (Suppliers).

Not in this part, as filed:

- **The delivery class and the delivery.** These are Part I §15(d) and Part V §16(d). This part
  proves no field of a delivery.
- **The model of a motor and its rolls** (Part II §§14–16). This part applies them to its motors.
- **The market laws as hypotheses** (Part II §4). This part proves them for its charge; it does not
  restate the definition of a market.
- **Probability.** The comparisons of §10 with entropy (EntropyAndSourceCoding, ProbabilisticAndMetricNumberTheory) are
  comparisons, not routes.

### Conventions (binding on the design)

- **C1, section ids.**
  - Part V cites this part by the filed numbers and clause letters: §§1(b), 3(b), 9(a), 9(c),
    10(b)–(c), 11(a)–(c), 12(d), 15, 16(b)–(c), 18(a)–(c), 19(b), 20(b)–(c). Part II (its §4
    Relation) cites §§6(c), 7(c), 8(b), 10(b)–(c). Parts I and III cite §10(b)–(c) in their
    Scopes. Every one of these ids exists in the filed text. The design keeps the numbers and
    letters.
  - Recommended scheme: the minor id is the filed number.
    - Layer 1 gives 1.1–1.2.
    - Layer 2 gives 2.3–2.5.
    - Layer 3 gives 3.6–3.10.
    - Layer 4 gives 4.11–4.12.
    - Layer 5 gives 5.13–5.17.
    - Layer 6 gives 6.18–6.20.
  - If a check refuses ids that are not contiguous, use 1.1–1.2, 2.1–2.3, 3.1–3.5, 4.1–4.2,
    5.1–5.5 and 6.1–6.3.
  - Either way, Conventions carries one table from every filed `§k(x)` to its place. This is the
    arrangement of Part I's triage (its C1) and of the suppliers' triages (HLC III C1, SFP G1, RSS
    C1).
  - Filed §21 states nothing. It becomes a closing subsection, "Relation to the manuscript", with
    its six numbered differences, and carries no target id.
  - New clauses take the next free letter of their section. G1 is §10(d).
- **C2, citations of the sources.**
  - The manuscript M2 (OAI26TSF) is cited by printed number and printed page, never by lines of
    `build/main.tex`, which the filing gives. Printed pages equal page positions in this PDF
    (checked against the running heads). The locators:
    - §10.2.1, p. 277, with the four laws of a test value on pp. 278–279;
    - §10.2.2, p. 279; Theorem 10.14, p. 280;
    - Definitions 10.18 and 10.19, p. 282;
    - §10.2.3, p. 283, with "The effect of deleting an input" and "Substitution into an additive
      test" on p. 283;
    - the identity arrow, the addition of arrows and "Realizing positive primitive formulas",
      p. 284;
    - Definition 10.21, p. 285; "Graphs and substitutions", p. 286.
  - The formal library (OAI26lib, commit 25d68c0) is cited by file path and declaration name,
    never by line numbers. Abbreviation: `FG` = `lean/OAI/NumberTheory/EllipticRank/FQ/Forge`.
    - The filed Source lines become declaration names. Every named locator of the filing was
      checked against the files (report).
    - The unnamed locator `FG/Method.lean:130` in §5 is `legal_charge`, the legality of v ↦ charge
      for a fixed admissible guard.
    - The files located for the end goal (`FQ/Kiln/Pane.lean`, `FQ/Finish.lean`,
      `Ambient/Perform.lean`, `Production.lean`, `Main.lean`) appear in prose only.
  - Both the manuscript and the library are machine-written and unrefereed. They are comparisons
    and locators, never route inputs.
- **C3, citations of the suppliers.** The filing cites its suppliers by the numbering of their
  filed issues. The design cites README ids, with this table in its Conventions, and rechecks every
  id at the supplier's README when it writes.

  | Filed citation here | Owner and README id |
  | --- | --- |
  | Part I §§2, 3, 5, 7, 8, 9, 10 (with letters); Part I, Notation (eyes) | 1.2, 1.3, 2.5, 3.7, 3.8, 3.9, 3.10 (with letters); Conventions (Part I triage C1, recommended scheme) |
  | Parts II and III (every filed id) | no triage file yet: the filed ids, mapped when their READMEs exist |
  | Part III, Notation (the two derived rules of the calculus of tests) | Part III's Conventions |
  | PL §2(a): tests, ≤, T ≤ T shifted by e ≥ 0 (from the definition of ≤) | PressureLawsAndTaggedPackets 1.6 (head of #7656) |
  | PL-IV, Notation: bounded, shifted, additive tests | PressureLawsAndTaggedPacketsPartIV, the definitions its triage (G9) puts in its Conventions |
  | PL-IV §1: transitivity, sums, shifts, constant pull-backs, ex(d, f) | PressureLawsAndTaggedPacketsPartIV §1(o) (README id 1.1(o) under its recommended scheme) |
  | SFP §1, §3(a), §4(a)–(b), §6(c), §7 (Blanket), §9(a)–(b) | SimultaneousFeasibilityOfPrices 1.1, 1.3(a), 1.4(a)–(b), 1.6(c), 1.7(b), 2.9(a)–(b) (SFP triage G1) |
  | HLC I §§4–12, 13(b); HLC II §§1–2, 6, 7, 10–12; HLC III §§4–8, 15; HLC V §§1–4 | the filed ids (their triages' C1 and G1; HLC II and V number `### k.n` with k the filed number) |
  | RSS I §8(a) (rolling actions; push and pull of zones) | the filed id (RSS triage C1; 2.8(a) under its recommended scheme) |
  | EntropyAndSourceCoding, Conventions and §1.1; ProbabilisticAndMetricNumberTheory §5.1a | on main; comparison in §10 only |

  - Part I's README is not written. Its ids above are those its triage recommends. If the design
    of Part I numbers otherwise, the table follows Part I's README.
  - The calculus of tests is split between owners, as Part I's triage C3 records:
    - `T ≤ T`, `S ≤ S + T` and preservation of `≤` by pull-backs are PL 1.6. The rule
      "T ≤ T shifted by e ≥ 0" follows from PL 1.6's definition of `≤`: an exact read determines
      its map at every lower depth.
    - Transitivity, `0 ≤ T`, "a sum is ≤ S iff each term is", preservation by shifts, and "a
      pull-back along a constant map is ≤ every test" are PL-IV §1(o).
    - "t∘φ ≤ S and t∘ψ ≤ S give t∘(φ ± ψ) ≤ S for additive t" and "a test bounded by B, pulled
      back along a map S determines at depth B, is ≤ S" are derived in Part III's Notation and
      conventions.
- **C4, direction of supply.**
  - *Needs:* lines cite only Parts I–III, HLC I–III and V, SFP I, PL, PL-IV, RSS I, earlier
    sections and Mathlib.
  - These stay prose pointers: Part I §15(d) and Part V §16(d) in the Scope; the comparisons of
    §10; the end goals of the filing's "Why".
  - No section cites Part V, InterpolationAtRetainedPlaces or any other consumer.
  - The merge order lists none of the family's parts yet. This part goes after Parts I–III and
    all their suppliers, and before Part V.
- **C5, cite, never restate.**
  - *§11(a).* map, ker, pair, planPi, run and lost are Part II's image, cut, product, stack, move
    and kernel of cards (Part II §§13, 15(b)), with this part's layout. They are written as
    abbreviations. In §11(c), the zone clauses of map, ker, pair and planPi cite Part II §14
    (Rules), and those of run and lost cite Part II §§15(c), 16. The new clauses (nil, either,
    both, pre) keep their filed routes.
  - *§12(a).* lockup(E) is Part II §10(b)'s full(E, seeAll a). It is an abbreviation.
  - *§3(c).* The layout's fields are Part II §4(b)'s. §3(c) constructs an instance and proves the
    fields; it does not restate the definition of a layout. Likewise §10(b) does not restate the
    market laws (1)–(10) (Part II §4(a)), and §10(c) does not restate law (11) (Part II §4(c)).
  - *§9(b).* The laws of apply for the method all are HLC II §11(c), (e) (residue integrals) and
    Part III §1(d) (blends). They are cited.
  - *Statements of Parts II–III* that the routes use (Part II §2(b) for plug, §3 Route for
    renamed keys, §12(d) for locked tests; Part III §§12–16) are cited by README id and never
    re-proved.
- **C6, names.** The Conventions record each homonym once and give the README a distinct word or
  symbol where the filed text reuses one. Lean identifiers stay on Source lines, as filed.
  - *Inside the family* (these need distinct prose names or symbols):
    - **D.** The frame's depth D (Part I §5; §§1(b), 4(a), 18, 20) and the leakage D(U, V)
      (HLC III §8; §12(c)) meet in this part. Give the leakage another symbol (for example
      Leak(U, V)).
    - **probe.** probe(p, v, c), the test of a claim (§2(c)); probe(E) ∈ Map(input E, query E)
      (§19(b)); PL 1.6's probe reads; HLC I §8(b)'s probes (testable types). Suggested: "the claim
      test" for the first and "the query map" for the second.
    - **seed.** §1(d)'s seed(k, d), a variable, against Part II §9(d)'s seed(g), a message.
    - **send.** §4(b)'s send(p, v, j), a link, against Part II §10(a)'s send(f) of signals.
    - **cross.** §7(b)'s cross(p, f, i, d), a firing, against Part II §10(c)'s cross(r, E, F), a
      price.
    - **lock.** §14(a)'s lock(m), a block, against Part II §10(b)'s lock(E, r, y), a guard.
    - **line.** §§18(a), 20(b)'s line(…), a guard, against Part I §2(b)'s lines of a spine.
    - **slot.** §18(a)'s slot(x, r), a key of the alphabet, against Part III §2(a)'s slots of the
      token catalogue and SFP's slots of a context.
    - **source.** A source tag of the stock (§3(b), Part II §3(a)) against source(τ), a map of
      readers (§9(b)).
    - **input, read, query.** The input z (Part I §5) against input(E) (§19(b)); read(E) and
      query(E) against PL 1.6's reads and the queries of SFP and Part I §2(d).
    - **pre.** pre(p, f) of assignments (§2(a)) against pre(E, d, F) of plans (§11(a)).
    - **δ.** δ_v (§1(b)) against Part II §5(c)'s δ(g, h).
    - **invoice.** The invoice of a guard at a mode (§5(b)) and the invoice of a mold (§15(a))
      are different readers. Name both and say how they meet (§16(a)).
    - **eye.** An eye (an observer with fullness ready) against eye(a) of a layout, as filed.
    - **scene.** §15(a)'s scene (an internal mold) against the scene of a tape (SFP §10; Part III
      §§9, 14) and PL 1.1's scenes.
    - **bar.** bar(v) = ★hurdle(v), a number (§4(a)), against the bars (intervals) of the
      manuscript and of RestrictionSpacesOfStations.
  - *Outside the family*, said once:
    - **charge**: not PL 3.2's charge (a measure) nor RSS I §14's charges;
    - **lab, hot lab**: not PL-IV §2's labs and hot lab of an arena;
    - **stock**: not ObstructionToMixingPartII's, SimultaneousArithmeticRealizationPartIII's nor
      HLC V §14's;
    - **rack, room**: not HLC V §13's token racks, InterpolationAtRetainedPlacesPartIII's racks
      nor RestrictionSpacesOfStationsPartV's rooms;
    - **cloud**: not RestrictionSpacesOfStationsPartV §4's cloud (another library declaration of
      the same name);
    - **batch**: not PL 1.10's batches;
    - **glass**: not PL 4.1's glass functions;
    - **rod**: not RestrictionSpacesOfStationsPartV §7's rods;
    - **smelt**: not DiamondsAndVStacksPartII's smelted kimberlites;
    - **single, nil**: the method single(v) and the plan nil, not Part III §2(c)'s stage single(s)
      nor SFP's single(k) and nil block.
- **C7, statuses, as filed.**
  - T1: §§6, 7, 8 (each statement).
  - Definitions whose clauses are T1: §§1, 2, 4, 5, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20.
  - Constructions whose fields are T1: §3 (the stock and the layout of z) and §10(b)–(c) (the
    market and the motor of a lab); §10(a) is T1.
  - T1 means the route is complete from Mathlib, the cited sections and earlier sections, with
    every inequality written out. The design keeps the filed inequalities written out, for
    example:
    - §4(a): |gap(v, d)| ≤ |d|;
    - §9(a): |places| + 1 ≤ horizonN^n + 1 ≤ horizonN^(n+1), from horizonN ≥ 2;
    - §10(a): 0 ≤ d + |d|, and gap(v, |d|) tiny and ≥ 0;
    - §20(c): t(i) shifted by D is bounded by D.
  - Triage checked by hand the clauses listed in the report. The design checks the rest.
- **C8, the acceptance test.**
  - Constructions are stated as theorems, never as a `def` with sorried fields. Examples:
    - for §10(b), "there is a market on the stock of z whose price is cost_L", or one theorem per
      law for cost_L;
    - for §3, the same for the stock and the layout.
    The data (cost_L, the stock's predicates) are simple definitions with no sorry.
  - The filed choices are parameters, never `.choose`. One example: §19(a)'s enumeration of a
    finite set of keys.
  - Statable at the pins from Mathlib alone: the standard rendering calculus of §2(a)–(b), with
    simple definitions:
    - keys of a type with a tag map; expressions finitely supported (Mathlib `DFinsupp`);
      assignments families of `AddMonoidHom`; amp abstract;
    - render additive in x and in p;
    - render(pre(p, f))(x) = render(p)(x)∘f;
    - render(p)(post(i, d)x) = render(inner(p, i, d))(x) for a tag-preserving injective renaming;
    - render(p)(peek(i)x) = render(outer(p, i, 0))(x);
    - inner(outer(p, i, d), i, d) = p.
    These test that the definitions are the intended ones.
  - Everything else needs:
    - internal types, scales, length categories and observers (HLC I–III, V);
    - shapes, tables and blocks (SFP);
    - tests (PL, PL-IV);
    - rolling actions (RSS I);
    - Parts I–III.
    `Suggested.lean` imports those roadmaps' `Suggested` modules if they are on main when the
    design writes. Otherwise these sections are recorded as not statable, as Part I's triage
    (C8) and RSS C9 do.
  - When statable, the headline statements are:
    - §5(c) (free maximum);
    - §§6(c), 7(c), 8(b)–(c) (the laws of the charge);
    - §10(b)–(c) and G1 (markets and motors);
    - §11(b)–(c) and §12(c)–(d) (zones and integration);
    - §16(c) (a scene determines its zone);
    - §19(b) (the cold depiction of every plan);
    - §20(c) (the three rules of the molten zone).
  - No sorried data and no `set_option`.

## Final targets

Each filed section is a final target at the filed generality, with its filed status. The locator
`filed §k(x)` is the section and clause of the filed text. The library locators are files of
OAI26lib at commit 25d68c0 (abbreviation of C2). The statements are the filed ones and are not
repeated here.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(d) | tags, targets, C(k, t), sensors, Amp(t), port, eye(a), amp, route, wire; δ_v, hurdle, ping with its shift and monotonicity laws; validity, additivity, qualification and bound of ping, ping of the eye, the wire inequality; seed and temper | definitions; T1 | FG/Letters |
| T2 | §2(a)–(c) | assignments with pre, cut, inner, outer and inner∘outer = id; render and its five identities; roots, probe, panel and its calculus up to ≈ (union, monotonicity, pre-composition, agreement, ▷, cut, post, shift, move) | definitions; T1 | FG/Render, FG/Panel |
| T3 | §3(a)–(c) | abc(z), rawShape, raw, safe sensors; the stock of z (sources, sensed sensors, full pools); socket, seeAll, patch and the layout of z with its fields, faithfulness included | constructions; fields T1 | FG/Stock |
| T4 | §4(a)–(c) | gap, bar, fuel (flat for open keys), root (fits for admissible guards); firings, send, panels on beds (good for ready beds and admissible guards), Agree; admissible and free firings | definitions; T1 | FG/Firing |
| T5 | §5(a)–(d) | rooms and racks, free on fitting sets; back(v, g); the charge and its invoice, legality; the free maximum; comparison, charge(⊥) = 0, monotonicity in the guard, equal prices of ≈ tests | definitions; T1 | FG/Rack, FG/Charge, FG/Method (legal_charge) |
| T6 | §6(a)–(c) | admissibility along marginal mixes; stepIn and stepOut; charge(move(g, i, d)) = charge(g) | T1 | FG/Slide |
| T7 | §7(a)–(c) | p − q + r under the charge; cross; the shear law for any two sockets | T1 | FG/Exchange |
| T8 | §8(a)–(c) | joins of firings, admissible and free; the triangle law; the separation law | T1 | FG/Join |
| T9 | §9(a)–(c) | cloud(z), moderate and slim, and the testable type of modes; methods, apply and source; labs, cost_L and bill, legality and comparison | definitions; T1 | FG/Method |
| T10 | §10(a)–(c) | the close law; the market of every lab with laws (1)–(10), the shear law without apartness; the motor of every lab with the wiring law (11) (headline construction of this part) | (a) T1; (b)–(c) constructions, fields T1 | FG/Motor |
| T11 | §11(a)–(c) | the model of a lab; plans and their ten operations; zones, every zone and every legal family of zones over a testable index is that of plans, dim as a cost difference; the ten zone rules | definitions; T1 | FG/Plan |
| T12 | §12(a)–(d) | lockup, lengthRead, length; dim and leakage as apply over the modes; localAt and the ambient lab: dim as the integral over the cloud, comparison and equality from every place | definitions; T1 | FG/Collect |
| T13 | §13(a)–(c) | print and roots of unions, singletons and plugs; restriction of freeness, inside and outside, freeness of outside; the stitch, free on the union of prints for apart sockets | definitions; T1 | FG/Roots |
| T14 | §14(a)–(d) | molds with map, pair, stamp, ker, lock and ~ (with Same blocks); printOut; the mold of a guard under an assignment, with its map, ker and lock identities; the mold of a stitched pair | definitions; T1 | FG/Mold, FG/MoldPair |
| T15 | §15(a)–(c) | the invoice of a mold; scenes, rawShoot, foot (fits), shoot; depiction, kept by ~, map, ker and pair | definitions; T1 | FG/Picture |
| T16 | §16(a)–(c) | a depicting scene's invoice reads the length; shows, with dims and the operations; a scene determines its zone | definitions; T1 | FG/Unique |
| T17 | §17(a)–(b) | spark and coal, free on {j} for open j; knowledge K_o(g, k) from a comparison of spark panels | definitions; T1 | FG/Spark |
| T18 | §18(a)–(c) | glass, slot, rod, cord, line, hear and melted with their identities; batches, scene(x, v), sings, rawPlan, glazed; depiction of glazed plans, of the raw plan by scene(x, v) and of the lost plan by after(x, v, d) | definitions; T1 | FG/Batch |
| T19 | §19(a)–(b) | src, load, view, select, dataMap, testMap and the racked identities; the stage and readiness of a batch; input, query, load, probe, read of a plan; load(E) ready and the cold depiction of every plan | definitions; T1 | FG/Parcel, FG/Split |
| T20 | §20(a)–(c) | zones of plus(E, g ⊔ k) and of plus(E, shift(g, −d)) under knowledge of the lockup; medium, heat, line, smelt, charm and its depiction; the molten zone: below the raw zone, meet for sums, pull for waits | definitions; T1 | FG/Smelt |

The design keeps the comparisons of filed §21 with M2, one line per difference, at the locators of
C2. Triage checked each of the six against the text (report).

### General statement beside the filed one (principle 3)

- **G1, markets and motors are closed under methods (§10(d)).**
  - *The filed case.* §10(b)–(c) build the market of a lab from the charge at each mode. The
    filed route proves every law at each mode (§§5(d), 6(c), 7(c), 8(b)–(c), 10(a), and the panel
    comparisons for (3)–(5), (11)). It then passes the laws through apply, which is monotone and
    linear on legal families (§9(b)).
  - *The general statement.* Fix an input z, and let (M_v) be a family of markets on the stock of
    z indexed by the modes, legal jointly in the mode, the guard and its admissibility. Then, for
    every method τ, g ↦ apply(τ, v ↦ M_v(g)) is a market on the stock of z. If each M_v with the
    layout of z is a motor, the averaged market with the layout of z is a motor.
  - *Why it holds.* Laws (1)–(11) are linear equalities and inequalities in the price, so they
    pass through a monotone linear apply.
  - *The filed market as an instance.* For each mode v, charge_ω(v, ·) is a market (it is the
    market of single(ω, v)). §10(b)–(c) are G1 applied to these.
  - *The general form.* Let τ be any internal finite-support measure of moderate mass on the
    modes, with apply the residue integral. Such a measure is slim, because the modes form a
    testable type (§9(a); HLC II §10(c)). single(v) is the point mass at v. all is the image of
    cloud(z) under i ↦ hot i, of moderate mass by HLC II §11(a). On a point mass the residue
    integral is evaluation at v: it depends only on the values on the support, and ∫ c = res(mass)·c
    (HLC II §11(e)).
  - §12(c) holds for every such τ by the same linearity.
  - Status: T1, from §9(b) and HLC II §§10(c), 11(a), 11(c), 11(e).
  - The filed §10(b)–(c) stay final targets as filed.

## Suppliers

None is on main. Each is cited by README id (C3).

- **GlobalAndLocalRegisters** (Part I; board #41566, triage submitted in #42951):
  - §2 (qualified tests, admits);
  - §3 (frames: tables with Blanket at every world, depth D, weighted places);
  - §5 (inputs; 0 ≤ D ≤ B ≤ l ≤ L, L moderate);
  - §7 (registers, Map(a, b), products over G-small index types);
  - §8 (sig(z)); §9 with §9(c) (bundles, Ore(a));
  - §10 with §10(b) (namings, commands, valid commands, wait);
  - Notation and conventions (eyes).
- **GlobalAndLocalRegistersPartII** (#41567, no triage file yet):
  - §§1–3, among them 2(b)–(c), 2(e), 3(a)–(c) (alphabets, syntax, budgets);
  - §4(a)–(c) (markets, layouts, motors);
  - §5(b)–(c) (channels L, R; plug);
  - §6(a) (knowledge);
  - §9(b)–(c) (playing, silence);
  - §§10–16, among them 10(b), 12(b), 12(d), 13(c), 14 (Rules), 15(b)–(c), 16 (cards, zones, the
    model, rolls).
- **GlobalAndLocalRegistersPartIII** (#41568, no triage file yet):
  - Notation and conventions (the two derived rules of C3);
  - §1(c)–(d) (reads, blends); §2(a) (modes); §6(c) (records);
  - §8(a)–(c) (projections, marginals);
  - §9(a)–(b) (variables, plays);
  - §§11–16, among them 12(c), 13, 14(a)–(c), 15(b)–(c), 16(a), 16(d), 16(e) (beds, links, flat
    beds, prices, shifts, deleting an input, substitution, three-input substitution).
- **HyperfiniteLengthCategories** (design #42849): §§4–12 (internal types, transfer, hyperfinite
  sets, testable types §8(b), legality §§9–12) and §13(b) (std(n) < horizonN).
- **HyperfiniteLengthCategoriesPartII** (design #42868): §§1–2 (moderate, tiny), 6 (res), 7 (small
  types), 10 (slim measures, §10(c)), 11 (residue integrals, §11(c), (e)) and 12 (light sets).
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §§4–8 (length categories, zones, ⊓ and ⊔
  §6(b), detection and modularity §7, leakage §8) and §15 (Π).
- **HyperfiniteLengthCategoriesPartV** (design #42890): §§1–4 (readers, observers, the master,
  blends), with §2(d) (ready).
- **SimultaneousFeasibilityOfPrices** (design #42751): §1 (shapes, Label, Hom, contexts, ports,
  tables), §3(a) (reindexings), §4(a)–(b) (blocks, bundles), §6(c) (weights), §7(b) (Blanket),
  §9(a)–(b) (reindexings of products, Same blocks).
- **PressureLawsAndTaggedPackets** (open roadmap pull request #7656): 1.6 (reads, tests, ≤).
- **PressureLawsAndTaggedPacketsPartIV** (design #42520): Notation (bounded, shifted, additive
  tests) and §1(o) (its triage G9).
- **RestrictionSpacesOfStations** (design #42910): §8(a) (rolling actions; push and pull of
  zones).
- **Mathlib** (checked at the pin): `DFinsupp` (Data/DFinsupp/Defs.lean), `Finset`,
  `AddMonoidHom` (Algebra/Group/Hom/Defs.lean), `LinearMap.proj` and `LinearMap.pi`
  (Algebra/Module/Pi.lean), `Pi.single` (the additive form of `Pi.mulSingle`,
  Algebra/Notation/Pi/Basic.lean).
- **Compared, not applied** (main): EntropyAndSourceCoding, Conventions (the empty family has
  entropy 0) and 1.1 (monotonicity); ProbabilisticAndMetricNumberTheory 5.1a (additivity for
  independent labels).

The filing asks no addition of any roadmap, and none is needed. Every supplier clause the routes
use is stated where the filing cites it (report, "Supplier clauses checked").

## Consumers

- **GlobalAndLocalRegistersPartV** (#41571), the direct consumer:
  - §1(b) (the hurdle, its span);
  - §3(b) (the stock; open slots);
  - §9(a), (c) (the cloud, labs);
  - §10(b)–(c) (the market and the motor of the cold and the hot lab, whose models are C(z) and
    H(z));
  - §11(a)–(c) (plans, every zone a plan's, the zone rules);
  - §12(d) (local-to-ambient comparison and the integral of local lengths);
  - §§15–16 (16(b)–(c): showing, a scene determines its zone);
  - §18(a)–(c) (glasses, sings, the depictions of raw and lost plans);
  - §19(b) (load, probe, read, readiness, the cold depiction);
  - §20(b)–(c) (smelt, molten and its rules).
- **GlobalAndLocalRegistersPartII** (#41567): its §4 Relation names §§6(c), 7(c), 8(b) and
  §10(b) as the instance of its market laws (prose).
- **GlobalAndLocalRegisters** and **GlobalAndLocalRegistersPartIII**: Scope pointers to §10(b)–(c).
- **Through Part V's delivery** (Part I §15(d), Part V §16(d)):
  - InterpolationAtRetainedPlaces I–V (#41808–#41812) cite the delivery;
  - the end goals the filing names: RankAndOrderOfVanishing (#7620, §5.3 the arithmetic joint
    statement), ZerosOfEllipticLFunctions (#7622) and TateShafarevichFiniteness (main), in prose
    only.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, `openai/math` at commit 25d68c0,
  `paper.pdf`. Apache-2.0, the authors' repository (`author-page`, certified). Machine-written, not
  refereed. Locators in C2. Used for the Scope, §16 (Definition 10.18) and §21 only.
- **OAI26lib.** The formal library in the same repository, folder
  `lean/OAI/NumberTheory/EllipticRank/FQ/Forge` (24 files), commit 25d68c0. Apache-2.0
  (`author-page`, certified). Consulted as text; nothing built. Every named declaration locator of
  the filing was checked (164 of 164). None of the 24 files contains `sorry`, `axiom` or
  `native_decide`.
- No book or paper is cited. The routes of §§1–20 and the comparisons of §§10 and 21 are the
  filing's own words. No text is missing, so there is no `needs-references.toml`.

## Risks

- **A deep stack of unwritten suppliers.** None of the suppliers is on main:
  - Parts I–III are targets (Part I's triage is submitted);
  - HLC I–III, V, SFP I, PL-IV and RSS I are open designs;
  - PL is an open roadmap pull request (#7656).
  The design cites them by their triages' recommended README ids. Every id must be rechecked when
  it writes, and `Suggested.lean` can state little beyond §2 until those `Suggested` modules are on
  main (C8).
- **Parts II and III have no triage yet.** This part cites them more than any other supplier
  (§§1–3, 4, 9–16 of Part II; §§1–16 of Part III). Their README ids are unknown. The Conventions
  table must be filled when their READMEs exist.
- **Homonyms.** The family reuses many words: probe has four meanings, the depth D and the leakage
  D meet in one part, and seed, send, cross, lock, line, slot, source, input and pre each have two.
  A README that keeps the filed words without C6 will be ambiguous.
- **Size.** Twenty sections restate 24 library files. The README is long. The layer boundaries
  are the filed ones, and no layer should be split across files of another layer's subject.
- **Machine-written sources.** The library and the manuscript are unrefereed. The routes are the
  filing's restatements. Triage checked the locators and a sample of routes. The design checks
  every route against the cited sections, not against the library's tactics.
- **G1 rests on HLC II's filed clauses** §§10(c), 11(a), 11(e). If HLC II's README states them
  otherwise, the design rechecks the point-mass case before it states the general form.
- **End-goal names.** The filing names RankAndOrderOfVanishing, ZerosOfEllipticLFunctions and
  TateShafarevichFiniteness. The merge order lists RankAndOrderOfVanishingForRationalEllipticCurves,
  TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions and
  TorsorPointsAndPairingIncrementsForTateShafarevichClasses, which are on neither main nor an
  open pull request. The end goals are prose only (C4). The design names whichever exist when it
  writes.
