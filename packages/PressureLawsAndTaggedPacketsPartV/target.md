Verdict: part-ii
Name: PressureLawsAndTaggedPacketsPartV
Base: PressureLawsAndTaggedPackets
Owner: none

# Pressure laws and tagged packets, Part V: decks of a flow, stages, watches and games with the germ stage, radios and consoles on desks, and the premises of the gate step

This target was filed as board issue #40909. The filed text is in packages/PressureLawsAndTaggedPacketsPartV/filed.md, and the design reads all of it. This brief records the verdict and binds the design to the corrections below. The sections that matter most are G1 (a supply cycle in the filed routes and how it is repaired) and G3–G4 (the ids that consumers cite).

## Scope

Part V belongs to the twelve-part roadmap whose Part I is PressureLawsAndTaggedPackets. Part I is roadmap pull request #7656 (head 4300cfd) and is at position 61 of the merge order. The other parts are:
- Part II: board design #42128 (claimed);
- Parts III and IV: claimed targets #40895 and #40900, with no file on the board yet;
- Parts VI–XII: filed targets #40971, #40973, #40984, #40990, #40992, #40995 and #40999.

The filing gives the subjects of all twelve parts. The README names the other parts by title.

Part V restates material from the formal library OAI26lib, at `lean/OAI/NumberTheory/RankCircuits` (folders `Flow` and `Sharp`). It has four layers. G13 gives their names.

1. **Decks of a flow** (Layer 1, filed §§1–2).
   - §1: decks as classes of variables (a context, starts and a signal), with push, retime, prod, point, support, and the independent sum on abelian groups.
   - §2: rank and entropy of a deck, FullAt, StartsGE and Full; their laws; the triangular law; data processing; the Ruzsa inequality (general form in G7); the defect δ and fusion.
   - §2 also carries the addition A1 to EntropyAndSourceCoding (G11).
   - Parts XI and XII of this family use the decks, and so do roadmaps of three other families (Consumers).
2. **Stages, watches and games** (Layer 2, filed §§3–5).
   - §3: definitions of normals, actions over a commutative ring, cuts, ceilings, lines, tilts, stages, ports, rates, points, markers, slopes and hues. The tripods datum is cited. §3 also proves the basic facts of half-spaces and tilts in G2.
   - §4: watches; games with Win and Get and their budget rules; live games.
   - §5: the germ stage of an action along an ultrafilter. Its main statement is that it is a stage.
3. **Radios, stations, steps, barriers and consoles on desks** (Layer 3, filed §§6–7).
   - Every definition of §§6–7.
   - The claims whose routes are complete from §§1–5 and Parts I–IV (G1, list R).
   - Console supply becomes a named statement (G1(c)).
4. **The premises of the gate step and the gate step** (Layer 4, filed §§8–9).
   - Layers and Local are cited from Part III §10.
   - Modes, Digits and DigitSupply; layouts and Layouts.
   - GateStep, and its general form (G8).
   - The gate step from its premises: two named statements and the one-step composition that proves it here (G1(c), T9).

**Imported by name and section, never restated.**
- *PressureLawsAndTaggedPackets* (Part I), at the README ids of G4:
  - 1.1, 1.3–1.10;
  - 2.1–2.5, 2.9, 2.10;
  - 2.11 and 5.8, named only in the paragraph on the analytic input.
- *PressureLawsAndTaggedPacketsPartIII*: §7 (W-prisms, called prisms there, and the prism statement) and §10 (layer structures and Local). §8 is named as the term of the prism statement.
- *PressureLawsAndTaggedPacketsPartIV*: its Notation (additive tests, tests bounded by d, shifted tests; G5) and §1(a)–(f), the consequences of the flow laws.
- *ArithmeticTensorProductFormulaPartX*: §12(b), the tripods datum (its triage F3 and G3).
- *EntropyAndSourceCoding*: 1.1, and the addition A1 (G11).
- *Mathlib*:
  - `Quot`, `Multiset`;
  - `Filter.Germ` with its `CommRing` and `Module` instances, and `Filter.Germ.LiftPred`;
  - `Ultrafilter.of`, `Ultrafilter.eventually_or`, `Filter.atTop`;
  - `ConvexOn`, `NumberField.RingOfIntegers`, `IsGalois`, `IsTotallyComplex`.

  I checked each at the pinned Mathlib.

**Boundaries.**
- *The calculus on one stage belongs to Part VI.* That is: the laws of ceilings and below, ports, rates, slabs, markers, boxes, slopes, matching, forms and doubles, hues and tracks. The basic facts of G2 are the exception.
- *The calculus at the prime 2 belongs to Parts VI–IX.* That is: fuel, the selector, ties and the power lemma at 2, prefixes and the seed transaction, triforms, tokens and vocabularies.
- *The tests at stations, and the terms of DigitSupply and Layouts, belong to Part X*, together with the proof of the gate step. G1 moves to Part X the claims of §§6–7 that need the stage calculus or the tests.
- *Part I's classes are cited, not restated.* The engines (Upgrade, Free, SeedGate, designs, Good, Works, Gates, Engines) are Part I 2.9–2.10. The pressure laws are Part I 2.2–2.5.
- *No zero of a zeta function and no prime count is used.* The statement P is RankAndOrderOfVanishing §4.1 (the filing's "§5" is stale). It is named only in the paragraph on the analytic input, together with Part I 2.11 (Destruction) and Part I 5.8.
- *Some words name other objects elsewhere.* The README says once which ones:
  - a *station* here is not a reel of Part IV §2;
  - a *step* of desks is not a step of a scene (Part II §1);
  - a *stage* is not a stage of HyperfiniteLengthCategories Part I;
  - a *deck* is not the deck of an environment of RestrictionToSynchronizedIntervals Part II;
  - ActivationOfProjectedProducts Part IV already notes that its cabins differ from those of §7.

**Why `part-ii`.** The target is one part of the family that Part I opened, and it continues Part I in the same direction. Part I states the class `Engines(P, C)` (2.10). This part states the premises from which the library derives engines, and the gate step itself. Part I is the Base, by the board's convention for the later parts of a family (Part II's triage uses it too).

**No merge, not a duplicate.** I compared the target by object with every open target and design on the board, with the roadmaps on main and at open heads, and with the libraries. The report gives the details. In short:
- *Parts VI and X split the gate calculus with this part.* Part VI cites §§3, 4 and 8(b) here for its definitions. Part X cites §§3–9 and proves the premises. Their filings own different statements. The one overlap is the basic facts that Part VI §1(a), (d) also state; G2 assigns them here.
- *Other ultrapowers are different objects.*
  - HyperfiniteLengthCategories Part I has stages and germs at bounded support, a different bounded ultrapower.
  - NonstandardExtensionsAndTransfer (#41519, a target) is the home of ultrapowers of many-sorted structures and Łoś's theorem. The germ stage uses only Mathlib's germs along one ultrafilter, with transfer for equations, one disjunction and one universal quantifier over internal families, and no saturation. Nothing is planned twice.
- *Other families cite the decks.* SimultaneousArithmeticRealization Part II states "budgets, products and copies of decks" and says that the decks are those of this part's §§1–2.
- *No other owner of an entropic Ruzsa inequality exists.*
  - Tau Ceti has none, and Mathlib has none.
  - AlmostPeriodicityAndBohrSets 3.1 has Ruzsa's triangle inequality for measures.
  - EntropyAndSourceCoding (main, and its open pull requests #6731 and #7099) has no statement on sums or products of labels in a group.

## Corrections and generality (binding on the design)

### G1. Single direction of supply: a cycle in the filed routes, and its repair

**The finding.** Several filed routes in §§5–7 use statements that Parts VI, X and XI own, while those parts cite §§3–8 of this part. The filing names three of these as "located and not stated". There are more:

- *§5, the germ stage (T1).* The route uses these facts:
  - equivalent normals have equal cuts at nonzero bounds;
  - cuts of compatible normals commute;
  - the split `cut_n(c) + cut_(−n)(−c) = id`;
  - horizontal cuts commute with every cell projection;
  - tilts of compatible lines are compatible normals, and `tilt_(−l)(t)` is equivalent to `−tilt_l(−t)`.

  Part VI §1(a) and §1(d) state these facts, and Part VI's filing notes that the route of §5 here uses them. In the library, `Sharp/Gate/Microscope.lean` imports `Sharp/Gate/Rates.lean`.
- *§6(a).* Three claims take later statements.
  - The still functions are closed under products by the product law on a hue, Part VI §5(e). Its route uses Part VI's forms and doubles. In the library: `Sharp/Test/Frozen.lean`, `Hue.closed`, through `Sharp/Gate/Form.lean`.
  - "Frozen iff still" rests on that closure.
  - For the trivial hue, "frozen iff w vanishes" rests on two lemmas: the cell-projection criterion for ports (Part X §1(c); `Sharp/Test/Slots.lean`) and the separation lemma for forward worlds (Part XI §2(d); `DeskTheory/Vanish.lean`).

  `Sharp/Test/Frozen.lean` imports `Sharp/Test/Decoder.lean`, a file of Part X.
- *§6(c).* "A step is an upgrade under Probing" rests on the trivial-hue criterion above.
- *§7(a), (b), (e).*
  - A barrier gives a slope at every station by the marker law (Part VI §3(e); `Sharp/Gate/Rates.lean`).
  - The split move keeps frozen maps frozen by the separation of slopes (Part VI §4(d); `Sharp/Gate/Boxes.lean`, through `frozen_split` in `Sharp/Test/Frozen.lean`).
  - The console supply rests on the moves.
- *§9(b).* The filing itself gives its route and status to Part X.

Naming these lemmas by library file, without citing the parts that own them, hides the cycle but does not remove it. The principles say that a cycle is broken by moving ownership. The design does the following.

**(a) The basic facts that §5 needs are stated here, in §3 (G2).** Their routes take only Part I 1.3 and the tripods datum. Part VI §1(a) and §1(d) then cite them; this is a note for Part VI's triage.

**(b) Every definition of §§6–7 stays at its filed id.** Every claim of §§6–7 whose route needs a statement of Parts VI–XI is left out of this part. Those claims belong to the first part that has all their inputs. That is Part X:
- Part X restates `Sharp/Test`, and `Frozen.lean` is a file of that folder;
- Part X owns the cell-projection criterion;
- Part X already uses every one of these claims (its §§4(d), 7, 8 and 11).

The claims that leave this part:

| Id | Filed clause | Claim | Needs |
| --- | --- | --- | --- |
| M1 | §6(a) | The still functions of a hue form a K-subalgebra of `α → K` | Part VI §5(e) |
| M2 | §6(a) | A K-valued map is frozen iff still; for `x : α → O_K`, frozen iff `tune(x)` lies on the hue | M1 |
| M3 | §6(a) | For the trivial hue, f is frozen iff w vanishes on f, with the coding of values in `O_K` | Part X §1(c); Part XI §2(d) |
| M4 | §6(c) | Under Probing a step is an upgrade | M3 |
| M5 | §7(a), second claim | A barrier gives `Slope(l, t, tune(g ∘ f ∘ sym))` at every station | Part VI §3(e) |
| M6 | §7(b) | The split move, and the ground move unless its route turns out to be internal (rule below) | Part VI §4(d); M5 |
| M7 | §7(e) | The proof of the console supply | M5, M6 |

M3's separation lemma is filed in Part XI §2(d), but its statement uses only Part I 1.4–1.5. Part X's triage decides where it lives; it must come before the part that states M3.

**(c) §7(e) and §9(b) become named statements.** Each is the definition of a proposition, as in the library:
- `ConsoleSupply` is a `def` in `Sharp/Test/Transmission.lean`;
- `transmission` takes it as a hypothesis;
- `gates` (`Sharp/Gates.lean`) composes `transmission` with `Console.supply`.

So this part states:
- **ConsoleSupply** (§7(e)): for every number field F, scene S, tripods T, setup P over (F, S) with Angular and Grading, and every number field K Galois over ℚ, `Games(K, T, P)`. This uses the filed hypotheses, which are weaker than the library's `[Laws P]`.
- **Transmission** (§9(b)): suppose the prism statement, Local, DigitSupply and Layouts hold, and `Games(K, T, P)` holds for every number field F, scene S, tripods datum T, setup P with Laws and number field K Galois over ℚ. Then there is `C ≥ 1` with `Engines(P, C)` for every number field F (Galois or not), every scene S, every tripods datum T on S and every setup P over (F, S) with Laws. This is the filing's "more precisely" clause. Its Games hypothesis is the library's `ConsoleSupply`, which takes `[Laws P]`. The ConsoleSupply above implies it, because Laws contains Angular and Grading (Part I 2.5).

The one theorem of §9(b) here is the composition (T9). Part X proves Transmission (its §11) and ConsoleSupply (with M5–M7). The citations "Part V §7(e)" and "Part V §9(b)" in Parts X and XII stay valid, because they name statements.

**(d) The outline of §9, steps (1)–(6), stays as prose.** It is an orientation paragraph that names the library's steps in order. It is not a target, and no Needs line points to Parts VI–X.

**(e) Rules for every Needs line.**
- No Needs or Dependencies line of this part names Parts VI–XII.
- Part III's filing names §9(b) only as a consumer of its prism statement and of Local. Part III must not cite this part as a supplier.

**The rule for borderline claims.** A claim stays here exactly when its route uses only:
- this part's earlier sections;
- Parts I–IV, ArithmeticTensorProductFormulaPartX, EntropyAndSourceCoding;
- Mathlib and Tau Ceti.

Otherwise it moves with M1–M7. The ground move of §7(b) is decided by this rule after reading `Sharp/Realize/Barrier.lean` and `Moves.lean`. At t = 0, the ceiling `(tilt_l(0), 0)` is `Mark(l, 0)` by definition, so rootedness may need no marker law.

**R: the claims of §§6–7 that stay here.**
- §6(a):
  - the map `W(A_w) ⊗_ℤ O_K → K ⊗_ℤ W(A_w)` is injective;
  - `e_(F,U) ∘ ε = ε ∘ (e^W_(F,U) ⊗ id)`;
  - a tuner exists with `tune(x) = ε(signal x)` for `O_K`-valued x, and every `tune(x)` is positive.
- §6(b):
  - a station of y transports along `Carries(x, id; y, prev)`;
  - every desk has its home station under Probing;
  - `watch(s, g)` is a watch when s is safe along g.
- §6(c): steps compose with costs added, `Step(x, x, id, 0)` holds, and the cost may be raised. In the frozen clause of a composite, transport the station along the second step and apply the first step's clause there.
- §7(a): under Angular, a debit of cost `fee(t)·log#β` with `Barrier(y, l, t, f)` exists. This is the first clause of Part I 2.4 with `n = (t, 1)` in the frame of `a_l`, where `flankFee((t, 1)) = fee(t)`.
- §7(b): the compact move. It is a debit at `t = −e^(32g)`, a step along the identity (whose frozen clause is trivial), and the fee bound `fee(−e^(32g))·log#Pad(e^g) ≤ e^(−g)`, with the arithmetic written out.
- §7(c): the machine game is a game.
- §7(d): one play gives a step at cost `#N·c` with every task.

### G2. Basic facts of §3, owned here

§3 keeps its clauses (a)–(e) as filed and gains a clause **(f) Basic facts**. It is T1 from the laws of Part I 1.3 (cut, intersection, tandem) and the two clauses of the tripods datum.
- (i) For `c ≠ 0`, `cut_n(c) + cut_(−n)(−c) = id`, and `cut_n(c)` is idempotent.
- (ii) Equivalent normals have equal cuts at every `c ≠ 0`. Route: apply the tandem law to the two half-spaces and to their complements, then the split and the intersection law.
- (iii) Cuts of compatible normals at nonzero bounds commute. For a normal of a frame G, `cut_n(c)` commutes with `e_(G,U)` for every cell U of `M_G`. Horizontal cuts at nonzero bounds commute with `e_(G,U)` for every frame G and every cell U.
- (iv) For compatible lines l and m, `tilt_l(t)` and `tilt_m(u)` are compatible. `tilt_(−l)(t)` is equivalent to `−tilt_l(−t)`. The sites of `tilt_l(t)` and `−tilt_l(t)` are `(t, ray(i, r))` and `(−t, ray(i, s))`.

These are the filed Part VI §1(a) and §1(d), and §5's route uses them. Part VI keeps §1(b), (c) and (e) and cites (f) here. The report records this note for Part VI's triage.

### G3. Section ids are the filed numbers

Parts VI–XII and five other families cite this part by its filed numbers and clause letters. The report lists every cited id. Recommended scheme: the minor id is the filed number.

| Layer | Filed §§ | README ids |
| --- | --- | --- |
| Layer 1 | §§1–2 | 1.1, 1.2 |
| Layer 2 | §§3–5 | 2.3–2.5 |
| Layer 3 | §§6–7 | 3.6, 3.7 |
| Layer 4 | §§8–9 | 4.8, 4.9 |

If a check refuses ids that are not contiguous, use 1.1–1.2, 2.1–2.3, 3.1–3.2 and 4.1–4.2 instead. Either way, the Conventions carry a table from every filed § to its README id. The design also keeps:
- the clause labels (a), (b), … of every section, with the new §3(f) appended last;
- the labels (i) and (ii) of the addition A1.

### G4. Citations of Part I by its README ids

The filing cites Part I by its filed numbers. Part I's README, at head 4300cfd of #7656, numbers them as follows.

| Filed citation | Part I README id |
| --- | --- |
| §1(a): scenes, frames, cells, `M_F`, sites, slabs | 1.1 |
| §1(b): the laws of a signal model | 1.3 |
| §1(c): two-sided ghost sequences `W(A)`, `A_inf`, `e^W`, ghost components, signal | 1.4 |
| §1(d): worlds, Hit, Tag, Quiet, Carries, forward | 1.5 |
| §2(a): reads, tests, `≤`, exact reads | 1.6 |
| §2(b): flows, contexts, Q, ent, reveals, Dom | 1.7 |
| §2(c): the flow laws | 1.8 |
| §3: setups, desks, tickets and liquid, PowerTag, Vanish | 1.9 |
| §3(b): batches, Tagged, Cube, excess | 1.10 |
| §4: the world rules, the tag rule, WAPI | 2.1 |
| §5: Probing, Grading, Angular (walls, flankFee), Sensors, Laws | 2.2, 2.3, 2.4, 2.5 |
| §8: Upgrade, Free, Scale, Fit, rate, Cube, SeedGate | 2.9 |
| §8(b), (c): designs, Good, Works, Gates, Engines | 2.10 |
| §9(d): Destruction | 2.11 |
| §16(d): Destruction from WAPI, Laws, Harvest and Rebates | 5.8 |
| Notation: n_K, Arch K, har_σ, bands, rangeLog | Conventions (har_σ also 1.10) |

### G5. Notions owned by suppliers

- Part IV's Notation defines additive tests, tests bounded by d and shifted tests, and Part IV §1(e) uses them. §2(a) here cites them and does not define them again. It defines rank, ent, FullAt, StartsGE and Full.
- Part I 1.6–1.7 owns exact reads, reveals and the order on tests.

### G6. Actions over a commutative ring are defined here

§3(b) defines an action of a scene on a commutative K-algebra over any commutative ring K: K-linear maps `e_(G,U)` with the algebraic laws of Part I 1.3, and no norm. Stages ask K to be a field.

The filing lists "actions with the laws of a signal model" as owned by Part I. That is a misattribution: Part I 1.3 defines only normed signal models over `ℂ_p`. The README says that §3(b) abstracts Part I 1.3's laws. Part I's signal models, and the `e^W` of Part I 1.4 on `W(A)`, are instances; §6(a) uses `id ⊗ e^W` on `K ⊗ W(A_w)`.

### G7. The Ruzsa inequality for a joint deck

**The general form, stated beside the filed one.** For decks x on A and p on A × B and a homomorphism `φ : A → B`:

`ent(x) + ent(map(p, (u, v) ↦ φ(u) + v)) ≤ ent(x + map(p, pr₁)) + ent(map(p, pr₂) + flip(map(x, φ)))`.

**Relation to the filed statement.** The filed §2(e) is the case `p = prod(z, b)`. The general form is the deck counterpart of two other statements:
- the manuscript's form, OAI26RHE 3.4.26.1, p. 216, where (A, B) is independent of C but A and B may depend on each other;
- statement (i) of A1, where X is independent of the pair (Z, W).

**Route (T1, the filed route).** The steps are:
1. Apply the triangular law (§2(d)) to x and `z′ = map(p, (u, v) ↦ (u, φ(u) + v))`.
2. Apply the bijective homomorphism `(s, t) ↦ (s, t − φ(s))`, which does not change ent (§2(b)).
3. Apply subadditivity for the two coordinates `(X + U, V − φ(X))`.

This is the library's private lemma `ent_shear` in `Flow/Rank.lean`. The filed (e) and its two corollaries stay as final targets as filed.

### G8. The gate step for every number field

GateStep (§9(a)) is the library's definition (`Sharp/Flowering.lean`, `GateStep`). Its fields F are Galois.

The design also defines **GateStepAll**: there is `C ≥ 1` with `Engines(P, C)` for every number field F, Galois or not, every scene S, every tripods datum T on S, and every setup P over (F, S) with Laws. Transmission concludes GateStepAll.

GateStepAll implies GateStep (T1, restriction to Galois F). Both are final targets.

### G9. Tripods on any set of axes

ArithmeticTensorProductFormulaPartX's triage (G3 there) defines the tripods datum on any set J of axes. §3 states normals, lines, tilts, stages and the germ stage for tripods on any J. Nothing in §§3–5 uses that there are seven axes.

Every statement from §6 on uses the filed seven axes `{0, …, 6}`, which is what the library and Parts VI–IX use. The spindle of Part VI is axis 6.

### G10. Definitions without choice

The design restates three choices of the library so that no definition makes one:
- *Partitions.* The library fixes one partition per finite set by `Nonempty.some` (`Sharp/Gate/Microscope.lean`, `row`). §5 instead defines the germ stage of `(p, T, row)` for every family `row` of partitions; its existence is a lemma, by the filed induction. It then proves that this is a stage for every such family. Alternatively, `row(t)` may be defined explicitly as the products of horizontal cuts indexed by sign patterns on t; these commute by G2(iii).
- *The tuner.* The tuner of §6(a) is part of the radio's data, or a predicate with an existence lemma. Still functions, frozen maps and watches are then defined from a given tuner.
- *The K-algebra structure.* Mathlib gives `Filter.Germ` a `CommRing` and a `Module` instance but no `Algebra` instance. The design builds the K-algebra structure from the constant germs.

### G11. The addition A1 to EntropyAndSourceCoding

The filing asks for an addition to EntropyAndSourceCoding Layer 1. A design may not withdraw a filed addition, and the tree has no other home for these statements.

**Placement.** A1 becomes a new section at the end of Layer 1:
- 1.5 if pull request #7099 has merged first (it adds 1.4, "The equality case of relabelling");
- 1.4 otherwise.

It is not inserted after 1.1, because other roadmaps cite 1.2 and 1.3 (EntropyCountingInGraphs cites 1.2).

**Statements.** The statements are those filed, with their labels:
- (i): for labels X, Z in G and W in G′, with X independent of (Z, W), `H(X) + H(W·φ(Z)) ≤ H(X·Z) + H(W·φ(X)⁻¹)`. Its two special cases are written out: the triangle form, and the additive form for abelian groups.
- (ii): for independent B in G′ and Y, X in G, `H(B·φ(Y)·φ(X)) + H(Y) ≤ H(B·φ(Y)) + H(Y·X)`.

Here G and G′ are groups, φ is a homomorphism, and the labels have finitely many values. The entropy of such a label is that of the same label into a finite set containing its values; by relabelling (1.1), it does not depend on the set.

**Citations.** SimultaneousFeasibilityOfPrices I, III and IV, SimultaneousArithmeticRealization IV and V, and GlobalAndLocalRegisters III cite "statement (i)" and "statement (ii)" for comparison.

**Routes.** I checked both filed routes step by step (the report has the details), together with the two Checks in ℤ/2.
- The routes use 1.1's relabelling, "conditioning on more reduces entropy" and "conditional entropy as an average".
- They also use ProbabilisticAndMetricNumberTheory §5.1a (the chain rule) and §5.2 (subadditivity), as 1.1 does.
- The independence step uses `ProbabilityTheory.cond` with independence: under `μ[· | P = b]`, a label independent of P keeps its law.
- Status: T1.

**Where it is cited.**
- On the Needs line of §2, in the layer form: "EntropyAndSourceCoding Layer 1 (entropy of products of independent labels in groups, the section this roadmap adds at the end of that layer)".
- No statement of §2 depends on it, as filed. §2's Classification compares (e), G7 and the entropy form of (c) with it.
- Elsewhere it is cited by its section id once that id is fixed.

A1's unit adds one sentence to EntropyAndSourceCoding's Scope: these are Shannon-type inequalities for labels in groups, inside "entropy of families of labels".

### G12. Locators

- *The manuscript.* OAI26RHE is cited by printed numbers only, never by lines of `build/main.tex` (the filing's Known sources uses such lines). The pages, under Sources, were checked in the PDF text. Printed pages equal page positions.
- *The library.* It is cited by path and declaration name, as the library writes them. Line numbers go in reports only.
- *Library names.* Library names are written in plain type. They become Lean names of this roadmap only where `Suggested.lean` defines them; this does not apply to the names the filing keeps for later parts to cite (Deck, Stage, Watch, Game, Win, Live, Radio, Station, Step, Console, Games, Digits, DigitSupply, Layout, Layouts, GateStep).

### G13. Layers named by their mathematics

- Layer 1: decks of a flow.
- Layer 2: stages, watches and games.
- Layer 3: radios, stations, steps, barriers and consoles on desks.
- Layer 4: the premises of the gate step and the gate step.

No layer is named after a chapter of a source.

## Final targets

**Notation and statuses.** Notation and status words are as filed:
- T1: the route is complete.
- T2: the statement is exact, and the route is an outline of the library's steps.
- Definitions.

Library paths are under `lean/OAI/NumberTheory/RankCircuits` of OAI26lib at commit 25d68c0. Each target restates every clause of its filed section in the design's own words. The summaries below fix the objects and the corrections; they do not list every clause.

### Layer 1: decks of a flow

- **T1 (§1) Decks.**
  - *Definitions.* A deck over A is a class of the equivalence relation generated by reindexing and by dropping a product factor. The operations mk, push, retime, prod, point and support, and, for abelian A: 0, +, map and flip.
  - *Laws.* (b) and (c) as filed.
  - Status: definitions and T1. Library: `Flow/Deck.lean`.
- **T2 (§2) Rank, entropy, data processing and the Ruzsa inequality.** Let F satisfy the flow laws (Part I 1.8).
  - (a) Definitions: rank, ent, FullAt, StartsGE, Full. Additivity and boundedness of tests are cited (G5).
  - (b)–(d) T2: the laws, the triangular law, and data processing in its two rank forms and its entropy form. The routes go through Part IV §1(a)–(f).
  - (e) The Ruzsa inequality with a homomorphism, as filed, with its two corollaries. T1 given (b) and (d).
  - (e′) The general form for a joint deck (G7). T1.
  - (f) T2: the defect δ with `0 ≤ δ ≤ ent`, `ent(x + flip x) ≤ ent(x) + 2δ(x)`, `δ(prod(x, y)) = δ(x) + δ(y)`, the excess bound 3δ, and fusion.
  - Library: `Flow/Rank.lean` (`rank`, `ent`, `FullAt`, `StartsGE`, `Full`, `rank_triangular`, `dpi`, `dpi'`, `Full.ent_dpi`, `ent_triangular`, `ruzsa_map`, `ruzsa`, `defect`, `ent_add_flip`, `defect_prod`) and `Flow/DPI.lean`.
  - *Addition A1* (G11): EntropyAndSourceCoding Layer 1, statements (i) and (ii), T1.

### Layer 2: stages, watches and games

- **T3 (§3) Tripods, normals, actions, lines and stages.**
  - (a) The tripods datum, cited from ArithmeticTensorProductFormulaPartX §12(b), on any set of axes (G9).
  - (b)–(e) Definitions as filed: actions over a commutative ring (G6), stages over a field, ports, `cap(n, c)`, Ge, Le, rates, points, "lies on", Mark, Slope, rooted, hues.
  - (f) The basic facts (G2), T1.
  - Library: `Sharp/Tripods.lean`; `Sharp/Gate/Planes.lean` (Below, Ceiling, the horizontal normal, lines, tilt); `Sharp/Gate/Stage.lean`; `Sharp/Gate/Rates.lean`, `Boxes.lean` and `Track.lean` for the definitions only; `Spectrum/Action.lean`.
- **T4 (§4) Watches and games.**
  - (a), (b) Definitions: watches, games, Win, Get, integer signals of size w, `Slope_e`, live games.
  - (c) T1: the budget rules, with every inequality written out (the report checks them).
  - Library: `Sharp/Gate/Game.lean`.
- **T5 (§5) The germ stage.**
  - (a) The index set J of pairs (t, ε) and the ultrafilter `U = Ultrafilter.of atTop`. The choice lemma, T1.
  - (b) Pieces and partitions; every finite t has a partition (T1).
  - (c) **Theorem (T1).** For every action p of a scene on a commutative K-algebra A (K a field), every tripods datum T and every family of partitions (G10), the germ stage is a stage over K. Moreover:
    - the constant germs `A → A*` are injective and commute with every `e_(G,U)`;
    - for every subgroup V preserved by the cell projections, the germs lying U-most in V form a port that is All, and an ideal if V is.
  - Route as filed, with G2 for the facts on cuts and tilts.
  - Library: `Sharp/Gate/Microscope.lean`.

### Layer 3: radios, stations, steps, barriers and consoles on desks

Fix a number field K Galois over ℚ, a number field F, a scene S with tripods T (seven axes), and a setup P over (F, S).

- **T6 (§6) Radios, stations and steps.**
  - *Definitions as filed:* radios at a prime, the ring `K ⊗ W(A_w)` with `id ⊗ e^W`, its germ stage, ε, tuners (G10), still functions, blind pairs, frozen maps, stations of a desk at a finite place, home stations, safe stations, watches of stations, and `Step(x, y, prev, c)`.
  - *Claims:* the list R of G1. Injectivity of ε and the tuner are T2, as filed. Stations and steps are T1.
  - M1–M4 are not stated here (G1(b)).
  - Library: `Sharp/Test/Radio.lean`, `Widen.lean`, `Tuner.lean` and `Station.lean`. `Sharp/Test/Frozen.lean` is used for the definitions only.
- **T7 (§7) Barriers, cabins and consoles.**
  - *Definitions:* Barrier, fee, Pad, debits, cabins and their restriction, the machine game, consoles, and `Games(K, T, P)`.
  - *Claims:* the list R of G1 (§7(a) first claim, the compact move, the machine game, one play). T1, or T2 where the filing has T2.
  - *Named statement ConsoleSupply* (G1(c)): a definition. Its proof is Part X's, with M5–M7.
  - Library: `Sharp/Realize/Fee.lean`, `Pad.lean`, `Debit.lean`, `Cabins.lean` and `Console.lean`; `Sharp/Test/Console.lean`.

### Layer 4: the premises of the gate step and the gate step

- **T8 (§8) The three premises.**
  - (a) Layers and Local are cited from Part III §10. They are not restated.
  - (b) Definitions: modes, admissible values, active embeddings, `Digits(mode, H, D, w, S)`, "digitizes", DigitSupply.
  - (c) Definitions: Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts, validity, Layouts.
  - Terms: Local is proved in Part III §10. DigitSupply and Layouts are proved in Part X.
  - Library: `Sharp/Zoom.lean` and `Sharp/Layout.lean`. `Sharp/Layers.lean` is located only.
- **T9 (§9) The gate step.**
  - (a) Definitions: GateStep, as filed and as the library has it, and GateStepAll (G8). Also the T1 lemma that GateStepAll implies GateStep.
  - (b) Named statements: Transmission and ConsoleSupply (G1(c)).
  - **Theorem (T1).** Transmission and ConsoleSupply together give the following: the prism statement (Part III §7), Local, DigitSupply and Layouts give GateStepAll, and hence GateStep. This is the library's `gates` (`Sharp/Gates.lean`), which composes `transmission` (`Sharp/Test/Transmission.lean`) with `Console.supply`. Part X proves the two named statements (its §11, with M5–M7).
  - The outline (1)–(6) and the paragraph "Manuscript and differences" stay as prose (G1(d)).
  - Library: `Sharp/Flowering.lean` (GateStep), `Sharp/Gates.lean`, `Sharp/Test/Transmission.lean` (ConsoleSupply, transmission).

## Suppliers

This part comes after all of these in the merge order.

- **PressureLawsAndTaggedPackets** (Part I; pull request #7656, head 4300cfd; merge order position 61). The ids of G4.
- **PressureLawsAndTaggedPacketsPartIII** (claimed target #40895; no design, not in the merge order). §7 (W-prisms, the prism statement) and §10 (layer structures, Local). §8 is named as the term.
- **PressureLawsAndTaggedPacketsPartIV** (claimed target #40900; no design, not in the merge order). Its Notation, and §1(a)–(f).
- **ArithmeticTensorProductFormulaPartX** (design #42130, available; not in the merge order; its triage recommends placing it after ArithmeticTensorProductFormulaPartIX). §12(b), the tripods datum.
- **EntropyAndSourceCoding** (main; open pull requests #6731 and #7099 edit it). 1.1, and the addition A1.
- **ProbabilisticAndMetricNumberTheory** (main). §5.1a and §5.2, inside the route of A1, as EntropyAndSourceCoding 1.1 uses them.
- **Mathlib**: the names listed under Scope.
- **Compared only, not suppliers:**
  - SaturationAndQuantifierElimination 0.4 (main; first-order ultraproducts), in §5's comparison;
  - AlmostPeriodicityAndBohrSets 3.1 (main; Ruzsa for measures), in A1;
  - MetricUltraproductsOfNormedRings (pull request #7675), in §5's comparison;
  - RankAndOrderOfVanishing 4.1 (pull request #7620), in the paragraph on the analytic input;
  - Part II §1 (design #42128), for the word "step".

## Consumers

**This family.**
- **PressureLawsAndTaggedPacketsPartVI** (#40971): §§3, 4 and 8(b). With G2 it also cites §3(f) in place of stating its §1(a) and §1(d).
- **PressureLawsAndTaggedPacketsPartVII** (#40973): §§3–5 and 8.
- **PressureLawsAndTaggedPacketsPartVIII** (#40984): §§3, 4 and 8(b).
- **PressureLawsAndTaggedPacketsPartIX** (#40990): §§3, 4, 8 and 9.
- **PressureLawsAndTaggedPacketsPartX** (#40992): §§3–9. It proves DigitSupply, Layouts, Transmission and ConsoleSupply, and with G1 it states M1–M7.
- **PressureLawsAndTaggedPacketsPartXI** (#40995): §§1 and 2, the decks and their Ruzsa inequality. Its remark that "the route of Part V §6(a) takes" its separation lemma will be stale under G1.
- **PressureLawsAndTaggedPacketsPartXII** (#40999): §9, GateStep.
- **PressureLawsAndTaggedPacketsPartIII** (#40895) names §9(b) as the consumer of its prism statement and of Local. That is a consumer remark, not a supply edge.

**Other families.**
- **SimultaneousArithmeticRealization** Part II (#41548) and Part IV (#41550): §§1–2.
- **RestrictionSpacesOfStations** Part I (#41560): §§1–2.
- **InterpolationAtRetainedPlaces** Part IV (#41811): §2(e).
- **For comparison, through A1 and §2:** SimultaneousFeasibilityOfPrices Parts I, III and IV (#41540, #41542, #41543), SimultaneousArithmeticRealization Part V (#41551), and GlobalAndLocalRegisters Part III (#41568).
- **ActivationOfProjectedProducts** Part IV (#41538) names §7's cabins only to say they are other objects.

**The library's own consumer.** `EllipticRank/Ambient/Fees.lean` applies `gates`.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, file `paper.pdf`.
  - Licence: Apache-2.0; licence class author-page; certified in `sources.toml`. The key is the same as in Parts I and II.
  - Machine-written and not refereed. Printed pages equal page positions.
  - Locators, checked in the PDF text:
    - 3.4.26.1, p. 214; Definition 3.92, p. 215; the inequality for aligned entropies after Example 3.93, p. 216;
    - Section 3.6, p. 242;
    - 3.6.3, p. 244, with Definitions 3.113–3.114 on p. 244 and 3.115 on p. 245;
    - 3.6.4 with Definition 3.117 and Lemma 3.118, p. 246;
    - 3.6.5 with Lemma 3.121 (p. 250), Lemma 3.122 (p. 251), Definition 3.123 (p. 252) and Definition 3.124 (p. 253);
    - 3.6.6 and 3.6.7, p. 255; 3.6.8, p. 257;
    - Lemma 3.130, p. 264;
    - 3.6.14, p. 278; 3.6.15, p. 280; 3.6.16, p. 282.
- **OAI26lib.** The formal library in the same repository at 25d68c0, `lean/OAI/NumberTheory/RankCircuits`.
  - Licence: Apache-2.0; author-page; certified, keyed by `Sharp/Gates.lean`.
  - Read through the sources service at the same commit: `Flow/Deck.lean`, `Flow/Rank.lean`, `Flow/DPI.lean`; `Sharp/Tripods.lean`; `Sharp/Gate/Planes.lean`, `Stage.lean`, `Game.lean`, `Microscope.lean`, `Form.lean`, `Boxes.lean`; `Sharp/Test/Frozen.lean`, `Slots.lean`, `Transmission.lean`; `Sharp/Realize/Barrier.lean`, `Console.lean`; `Sharp/Flowering.lean`, `Sharp/Gates.lean`.
  - The design reads the other files named in the filed Source lines in the same way.
- **Nothing else is needed.** No book or paper is cited. The general facts are the cited roadmaps' sections. No references request was filed.

## Risks

- **R1. Sequencing.** This part needs three suppliers that are neither on main nor in the merge order:
  - Part III (#40895) and Part IV (#40900), claimed targets without designs;
  - ArithmeticTensorProductFormulaPartX, whose design is available but whose triage places it after ArithmeticTensorProductFormulaPartIX. Part IX waits for Parts IV–VIII of that family.

  The section gate refuses citations of such roadmaps in any form, so the design waits until all three are designed and ordered. The tripods datum is a definition (T1 there by its §7(ii)) that does not use Part IX. A maintainer may still want ArithmeticTensorProductFormulaPartX's merge position reconsidered; that is outside this job. Restating the datum here would make a second owner, so it is not an option.
- **R2. Coordination with sibling filings (G1, G2).** G1 and G2 move statements between filed parts that are not yet triaged:
  - Part VI §1(a) and §1(d) become citations of §3(f) here;
  - M1–M7 go to Part X, whose §1(c) then cites §3(f) for equal cuts;
  - Part XI's remark goes stale.

  If those triages do not adopt the moves, M1–M7 have no owner. The worker or a maintainer passes this brief to the triages of Parts VI, X and XI. This brief records the decision but cannot edit those filings.
- **R3. Size of the acceptance test.** A roadmap file imports no other roadmap's file. So `Suggested.lean` must restate locally:
  - flows, contexts, Q and the flow laws (Part I 1.6–1.8) for §§1–2;
  - scenes, frames, cells and the signal-model laws (Part I 1.1, 1.3) and the tripods datum for §§3–5.

  §§6–9 would need worlds, `W(A)`, setups, Laws, Engines, prisms and layer structures; that is too large. Priority if not everything elaborates:
  1. §4(c), the budget rules, which are self-contained;
  2. §2(e) and (e′), data processing and the defect bounds;
  3. §5, the germ stage is a stage;
  4. §6(c) and §7(d);
  5. §9(b), the composition (README only, if its definitions cannot be restated in reasonable size).

  Further constraints: no `.choose` or `.some` in a definition (G10), no `set_option`, no sorry'd data.
- **R4. Unrefereed sources; T2 statuses.**
  - Everything rests on a machine-written, unrefereed manuscript and library. Nothing was built.
  - The T2 laws of §2 rest on Part IV §1, which is itself only a filing.
  - The manuscript states its Ruzsa form for aligned entropies with weaker independence than the library's three decks. G7 states the deck form at that generality.
- **R5. Staging of A1.** On Needs lines, cite A1 in the layer form (G11). The id is 1.4 or 1.5, depending on #7099. The section gate applies no additions at the package stage, so the exact id stays unresolved until the unit is on main. No statement here depends on A1.
- **R6. Part I's forward pointers are stale.** Part I's README (#7656) still describes a three-part plan, with engines in a "Part III". That is outside this job (Part II's triage, R2 there).
- **R7. Words with two meanings.** Station, step, stage, deck and cabin also name other objects in the tree (Scope, Boundaries). The README says so once, so that the section gate and reviewers do not confuse them.
