# TARGET-PressureLawsAndTaggedPacketsPartV: triage report

**Verdict:** `part-ii`. **Name:** PressureLawsAndTaggedPacketsPartV. **Base:** PressureLawsAndTaggedPackets. **Owner:** none.

The brief is `packages/PressureLawsAndTaggedPacketsPartV/target.md`. The manifest is `packages/PressureLawsAndTaggedPacketsPartV/sources.toml`, with two entries, both certified. No references request was filed.

## What I read

- **The filed text, whole.** It is `packages/PressureLawsAndTaggedPacketsPartV/filed.md` (board issue #40909): §§1–9 with routes, the paragraph on the analytic input, Owned elsewhere, Known sources and the licence note.
- **The sibling filings, whole, from the board repository's issues.**
  - Parts III (#40895), IV (#40900), VI (#40971), VII (#40973), VIII (#40984), IX (#40990), X (#40992), XI (#40995) and XII (#40999).
  - ArithmeticTensorProductFormulaPartX (#40876; its triage file is `packages/ArithmeticTensorProductFormulaPartX/target.md`).
  - Every other open target that names this part (search below).
- **Part I's README at #7656, head 4300cfd** (`roadmaps show PressureLawsAndTaggedPackets`): Conventions, Layer 1 (1.1–1.11), Layer 2 (2.1–2.13), 5.7–5.8, Downstream consumers, Scope and ownership.
- **Part II's triage file.** It is `packages/PressureLawsAndTaggedPacketsPartII/target.md`, the model for the id tables.
- **EntropyAndSourceCoding.**
  - On main: Conventions, 1.1, Dependencies of Layer 1, Scope and ownership.
  - Headings at #7099 and #6731.
- **The merge order**, `ORDER.txt` (549 lines).
- **The pinned Mathlib and Tau Ceti**, for the names listed below.

## Searches

**Entropic Ruzsa inequalities.**
- `roadmaps grep -i 'ruzsa'` finds Ruzsa only for sets and measures:
  - AlmostPeriodicityAndBohrSets 3.1, "Ruzsa calculus for measures" (main);
  - Plünnecke–Ruzsa and Ruzsa covering in NilsequenceEquidistribution, GowersInverseTheorem, FourierAnalyticAdditiveCombinatorics, PolynomialMethodInCombinatorics and SidonSetsAndLinearEquations.

  No roadmap, on main or at an open head, has an entropy form.
- Tau Ceti: a case-insensitive grep for `ruzsa` in the pinned source finds four files on sum-free sets, relations, Vandermonde and thick sets. None of them concerns entropy.
- Mathlib has no entropy of random variables with a Ruzsa inequality.

**Entropy of sums and submodularity.** `roadmaps grep -i 'entropic|entropy of (a )?sum|doubling.*entropy|submodular'` finds:
- EntropyAndSourceCoding 1.1 (submodularity of subfamilies), on main and at #6731 and #7099;
- EntropyCountingInGraphs and FractionalCoversAndJoinSizeBounds (consumers of 1.1);
- DifferentialEntropyAndEntropyPower (differential entropy of sums of uniform vectors, a different object);
- set-function submodularity elsewhere.

None has the entropy of products of labels in a group. #7099 adds EntropyAndSourceCoding 1.4, "The equality case of relabelling", so the addition A1 must be appended at the end of Layer 1 (G11).

**Ultrapowers and germs.** `roadmaps grep -i 'Filter\.Germ|ultrapower|germs along'` finds:
- MeasurableCardinalsAndUltrapowers (set theory);
- MetricUltraproductsOfNormedRings (#7675, metric);
- ConstructibleUniverse, FineStructureOfL and ZeroSharpAndTheCoveringLemma (#7262);
- LengthSpacesAndPointedLimitsDictionary;
- others in the same vein.

None owns the algebraic ultrapower of an algebra with an action, or stages. SaturationAndQuantifierElimination 0.4, "Ultraproducts", is on main and is compared only.

**Open board targets.** `gh issue list -R TauCetiProject/TauCetiRoadmapJobs` with the searches below (body search, open issues):
- `"Part V" PressureLawsAndTaggedPackets`
- `PressureLawsAndTaggedPacketsPartV`
- `"germ stage"`
- `GateStep`
- `DigitSupply`
- `Ruzsa entropy`

The hits were read in context:
- Parts III, VI–XII of this family;
- SimultaneousArithmeticRealization I, II, IV, V (#41546, #41548, #41550, #41551);
- SimultaneousFeasibilityOfPrices I, III, IV (#41540, #41542, #41543);
- GlobalAndLocalRegisters III (#41568);
- RestrictionSpacesOfStations I (#41560);
- InterpolationAtRetainedPlaces III, IV (#41810, #41811);
- ActivationOfProjectedProducts IV (#41538);
- HyperfiniteLengthCategories I (#41552);
- VerticalFluxReduction II (#42192).

Each either cites this part or uses the same word for another object (below).

**The libraries.** Mathlib at the pin:
- `Filter.Germ` (`Order/Filter/Germ/Basic.lean`), with `instCommRing` and `instModule` instances but no `Algebra` instance (G10);
- `Filter.Germ.LiftPred`;
- `Ultrafilter.of` (`Order/Filter/Ultrafilter/Defs.lean`);
- `Ultrafilter.eventually_or`;
- `IsTotallyComplex` (`NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean`);
- `NumberField.RingOfIntegers`;
- `IsGalois` (`FieldTheory/Galois/Basic.lean`);
- `ConvexOn`;
- `IsLocalization.mem_map_algebraMap_iff` (named in Part X).

All of these exist.

**Name check.** No roadmap on main, no open pull request and no board package uses the name PressureLawsAndTaggedPacketsPartV. The board folder holds only the filed text.

## Findings

### Overlap and ownership (no merge, not a duplicate)

**Parts VI and X are complementary, not overlapping.**
- Part VI's Owned-elsewhere list names §3, §4 and §8(b) here for its definitions.
- Part X's list names §§3–9 here. Part X proves DigitSupply, Layouts and the gate step (its §§9–11).
- Their own statements are laws of a stage (Part VI) and tests at stations (Part X), which this part does not state.
- The exception is the basic facts in G2 (below).

**Parts III and IV are suppliers.**
- Part III §7 states the prism statement and §10 states layer structures and Local. Part III names "Part V §9(b)" only as their consumer.
- Part IV §1(a)–(f) gives the consequences of the flow laws. Its Notation defines additive tests, tests bounded by d and shifted tests. The filing's §2(a) defines these again, so G5 moves them to citations.

**Other families cite this part.**
- SimultaneousArithmeticRealization II "states budgets, products and copies of decks (decks are those of PressureLawsAndTaggedPacketsPartV §§1–2)".
- SimultaneousArithmeticRealization IV and RestrictionSpacesOfStations I cite "PL-V §§1–2" for the decks.
- InterpolationAtRetainedPlaces IV cites §2(e).
- SimultaneousFeasibilityOfPrices I, III, IV, SimultaneousArithmeticRealization V and GlobalAndLocalRegisters III cite statements (i) and (ii) of the addition for comparison. That is why the labels are kept (G3, G11).

**Some words name other objects elsewhere** (R7).
- HyperfiniteLengthCategories I has "stages" and "germs at bounded support": the index stages of its bounded ultrapower, another object.
- ActivationOfProjectedProducts IV says that its cabins are not those of §7 here.
- RestrictionToSynchronizedIntervals II has "the deck of an environment".
- Part IV §2's stations are reels, and Part II §1's steps are steps of a scene. The filing itself says both.

**Nonstandard extensions are a different object.** NonstandardExtensionsAndTransfer (#41519) is a target: ultrapowers of many-sorted structures, Łoś's theorem and saturation. The germ stage uses Mathlib's germs along one ultrafilter only, with transfer for equations, one disjunction and the choice lemma, and no saturation. Nothing is planned twice.

### The supply cycle (G1, G2)

The filing says "three claims of §§6–7 marked T2 rest on lemmas of theirs that are located and not stated". Reading the sibling filings and the library shows the dependence is wider. It also reaches §5. In each case a later part states the needed fact as its own.

**§5's route needs Part VI §1(a) and §1(d).**
- Part VI #40971 §1(a) states equal cuts of equivalent normals, commuting cuts of compatible normals, the split law and horizontal cuts commuting with cell projections. §1(d) states the tilt facts.
- Its route says "(RC/Spectrum/Action.lean:137; the route of Part V §5 uses this fact)".
- In the library, `Sharp/Gate/Microscope.lean` imports `Sharp/Gate/Rates.lean` (OAI26lib, Microscope.lean extraction line 9).

**§6(a) needs Part VI, Part X and Part XI.**
- The still functions are closed under products by `Hue.closed` (OAI26lib, `Sharp/Test/Frozen.lean`, extraction line 19). Its proof applies `Form.mul.post … double`, Part VI §5(b)–(e). Part VI §5's Classification says "(e) is the product law of the still functions in Part V §6(a) (TS/Frozen.lean:15)".
- `Frozen.lean` imports `Sharp.Test.Decoder` (extraction line 7), a file of Part X §4.
- The trivial-hue criterion rests on two lemmas:
  - Part X #40992 §1(c), "x lies on P iff P(e_(F,U)x) for every frame F and positive cell U" (`Sharp/Test/Slots.lean`, which imports `Gate.Rates`, extraction line 7);
  - Part XI #40995 §2(d), Separation, whose route says "the route of Part V §6(a) takes the same lemma".

**§6(c) needs Part X.** Part X §8 uses "The step is an upgrade (Part V §6(c))", which rests on the trivial-hue criterion.

**§7 needs Part VI.**
- `frozen_split` (`Frozen.lean`, extraction line 79) is the separation of slopes, Part VI §4(d) (`Gate/Boxes.lean`).
- The barrier route uses `GT/Rates.lean:331`, the marker law of Part VI §3(e).
- `Sharp/Gate/Game.lean` imports `Sharp/Gate/Boxes.lean` (extraction line 7). This is for the definition of Slope only; §4(c)'s rules use no lemma of Boxes.

**§9(b) is Part X's by the filing itself.** The filing says its status and route are Part X's.

**The library splits the gate step the same way.**
- `gates` (OAI26lib, `Sharp/Gates.lean`, extraction lines 19–25) only composes `transmission` with `Console.supply`.
- `ConsoleSupply` is a `def` (`Sharp/Test/Transmission.lean`, extraction line 17), and `transmission` takes it as a hypothesis (extraction lines 23–28).

This is the split G1(c) adopts. Part V keeps the composition as a T1 theorem. Transmission and the console supply are named statements that Part X proves.

**Why ownership moves (G1(a), (b)).**
- *§5 is a headline here, and Parts VI–X cite it.* So the few facts it needs move into §3 (G2). Their routes are short, from Part I 1.3 and the tripods datum.
- *M1–M7 need the forms and doubles, the markers and slopes of Part VI §§3–5, and Part X's slots.* Moving those into this part would absorb most of Part VI's Layer 1. So the claims move to Part X instead. Part X restates the folder (`Sharp/Test`) that holds `Frozen.lean`, owns the slots criterion and already uses every moved claim (its §§4(d), 7(a)–(c), 8 and 11(b)).
- *Every filed id that other parts cite still names something here*, because every definition stays.
- *The claims that stay (list R in G1) have routes from §§1–5 and Parts I–IV.* I checked the Angular debit against Part I 2.4: `flankFee((t, 1)) = (1 + t/√(t² + 1))/2 = fee(t)`, and `rangeLog f ≤ log#β`. The frozen clause of a composite step transports the station.

### Citations of filed ids by other targets (for G3)

- **Part VI:** §§3, 3(a)–(e), 4, 4(a)–(c), 8(b); also §§5 and 6(a), in remarks.
- **Part VII:** §§3, 3(a), 4, 4(a), 4(c), 5, 8(b)–(c).
- **Part VIII:** §§3, 3(a), 3(c)–(d), 4, 4(b), 8(b).
- **Part IX:** §§3, 4, 4(c), 8(c), 9.
- **Part X:** §§3(b), 3(d)–(e), 5(c), 6, 6(a)–(c), 7(d)–(e), 8(b)–(c), 9(a)–(b).
- **Part XI:** §§1, 1(c), 2, 2(b)–(e), 6(a).
- **Part XII:** §9.
- **Part III:** §9, 9(b).
- **Other families:**
  - SimultaneousArithmeticRealization II and IV: §§1–2.
  - RestrictionSpacesOfStations I: §§1–2.
  - InterpolationAtRetainedPlaces IV: §2(e).
  - SimultaneousFeasibilityOfPrices I, III and IV, SimultaneousArithmeticRealization V and GlobalAndLocalRegisters III: §2, through the addition's (i) and (ii).

### Part I's ids (G4)

I read the README at #7656 head 4300cfd. The filed §§ map to its ids as in G4's table. For example:
- signal models are 1.3;
- the ghost ring and `signal(f)` are 1.4;
- worlds are 1.5;
- reads and tests are 1.6; flows are 1.7; flow laws are 1.8;
- setups are 1.9; batches are 1.10;
- WAPI and the tag rule are 2.1;
- Probing, Grading, Angular and Sensors/Laws are 2.2–2.5;
- Upgrade and SeedGate are 2.9; designs and Engines are 2.10;
- the class Destruction is 2.11, and its proof is 5.8.

Part I 1.3 defines normed signal models over `ℂ_p` only, so the algebraic actions of §3(b) are this part's own (G6). The filing's "§5" for P is RankAndOrderOfVanishing §4.1, at #7620 head 8f1df4a ("4.1 The prime count with one constant on `[1, ∞)`").

### Generality

- **G7, the deck Ruzsa inequality for a joint deck p on A × B.** I checked the general form.
  - The triangular law with `z′ = map(p, (u, v) ↦ (u, φ(u) + v))` gives `ent(x) + ent(map(p, φ∘pr₁ + pr₂)) ≤ ent(map(x, inl) + z′)`.
  - The shear `(s, t) ↦ (s, t − φ(s))` sends the joint label `(X + U, φ(U) + V)` to `(X + U, V − φ(X))`, because `φ(X + U) = φ(X) + φ(U)`.
  - Subadditivity gives `ent(x + map(p, pr₁)) + ent(map(p, pr₂) + flip(map(x, φ)))`.
  - With `p = prod(z, b)` this is the filed (e).
  - The library's step is the private lemma `ent_shear` (OAI26lib, `Flow/Rank.lean`, extraction line 296). `ruzsa_map` and `ruzsa` are at extraction lines 313 and 345.
  - The manuscript's form is at OAI26RHE line 11059–11061, p. 216: "(A, B) independent of C", `e(A + B) + e(C) ≤ e(A + C) + e(B − C)`. It is the case `φ = id` of statement (i) of A1, with X = C, Z = A and W = B.
- **G8, GateStepAll.** `transmission` concludes engines for every number field F, with no Galois hypothesis (`Sharp/Test/Transmission.lean`, extraction lines 25–28). `gates` restricts to Galois F (`Sharp/Gates.lean`, extraction line 25). `GateStep` is at `Sharp/Flowering.lean`, extraction lines 47–51.
- **G9, tripods on any set of axes.** ArithmeticTensorProductFormulaPartX's triage (G3, F3) defines the datum on any J. §§3–5 use only the clauses for two distinct axes.
- **G10, definitions without choice.** The library defines `row (i) := (parts p i.1).some` (`Sharp/Gate/Microscope.lean`, extraction line 281). The gate rejects such choices in definitions (`.choose` and `.some`), so the design must restate them.
- **The console supply under the filed hypotheses.** It is stated under Angular and Grading, as filed. The library's `ConsoleSupply` takes `[Laws P]`. The filed form is the stronger statement, so Transmission's hypothesis is the Laws form (G1(c)).

### Checks of the mathematics

**The addition A1 (G11).**
- *(i), chain of inequalities.* For X independent of P = (P₁, P₂):
  `H(X·P₁, P₂) = H(P₂) + H(X·P₁ | P₂) ≥ H(P₂) + H(X·P₁ | P₁, P₂) = H(P₂) + H(X)`.
  The last step holds because under `μ[· | P = b]` the label `X·P₁` is X translated by `b₁`, with the law of X.
- *(i), relabelling.* Take `P = (Z, W·φ(Z))`. The map `(u, v) ↦ (u, v·φ(u)⁻¹)` sends `(X·Z, W·φ(Z))` to `(X·Z, W·φ(Z)·φ(Z)⁻¹·φ(X)⁻¹) = (X·Z, W·φ(X)⁻¹)`.
- *(i), special cases.* Subadditivity gives (i). The triangle form is (i) with `φ = id` and Y, Z⁻¹, X in the places of X, Z, W.
- *(ii), reduction.* Put `V = Y·X` and `S = B·φ(V)`. Write `H(S) = H(S | X) + H(X) − H(X | S)` and `H(V) = H(V | X) + H(X) − H(X | V)`. Since `H(S | X) = H(B·φ(Y))` and `H(V | X) = H(Y)` by independence of (B, Y) from X, the claim is equivalent to `H(X | V) ≤ H(X | S)`.
- *(ii), conclusion.* `H(X | S) ≥ H(X | S, B, V) = H(X | B, V) = H(X | V)`, because S is a function of (B, V) and B is independent of (X, V).
- *The Checks in ℤ/2.*
  - (i) with X = Z a fair bit and W = 0: the left side is 2 log 2 and the right side is `H(0) + H(−X) = log 2`.
  - (ii) with B = Y and X, Y independent fair bits: the left side is `H(X) + H(Y) = 2 log 2` and the right side is `H(0) + H(Y + X) = log 2`.

**The defect bounds of §2(f).**
- (e) with z = x and w = flip x gives `ent(x) + ent(x + flip x) ≤ ent(x + x) + ent(flip x + flip x) = 2 ent(x + x)`, hence `ent(x + flip x) ≤ ent(x) + 2δ`.
- The excess: subadditivity on the coordinates `x + x` and `x + flip x` of `prod(x, x) + map(x, Δ)` gives at most `(ent x + δ) + (ent x + 2δ) = 2 ent x + 3δ`. Here `ent(prod(x, x)) = 2 ent x`.

**The budget rules of §4(c).**
- `e^(−a) + e^(−(c+1)) ≤ 2e^(−(c+1)) ≤ e^(−c)` for `c + 1 ≤ a`, since `2 ≤ e`.
- `n·e^(−a) ≤ e^(−b)` exactly when `n ≤ e^(a−b)`.
- `Σ_i e^(−a−c_i) ≤ e^(−a)` when `Σ_i e^(−c_i) ≤ 1`.
- `Win(c, Π)` for `c ≥ 0` and Π always true: `Step(s, s, 0)` and monotonicity.

**The germ stage of §5.**
- J is nonempty (the pair (∅, 1)) and directed, so `atTop` is proper and `Ultrafilter.of atTop` exists.
- The choice lemma is the library's `Microscope.all` (extraction lines 30–39).

### Sources

- **OAI26RHE.** Fetched through the sources service with `--licence-class author-page --authors OpenAI`. The URL names openai. The sha256 is `295c550c…` (988 pages), the same as Parts I and II.
  - Printed pages equal positions: the running head at OAI26RHE line 12503 reads 245 on page marker 245.
  - Witnesses:
    - 3.4.26.1: line 10987 (p. 214).
    - Definition 3.92: line 11024 (p. 215).
    - The aligned-entropy inequality: lines 11057–11061 (p. 216).
    - §3.6: line 12384 (p. 242).
    - 3.6.3: line 12469 (p. 244).
    - Definitions 3.113: line 12471; 3.114: line 12482 (both p. 244); 3.115: line 12521 (p. 245).
    - 3.6.4: line 12571; Definition 3.117: line 12577; Lemma 3.118: line 12584 (all p. 246).
    - 3.6.5: line 12771; Lemma 3.121: line 12780 (both p. 250).
    - Lemma 3.122: line 12806 (p. 251).
    - Definition 3.123: line 12881 (p. 252).
    - Definition 3.124: line 12932 (p. 253).
    - 3.6.6: line 13042; 3.6.7: line 13048 (both p. 255).
    - 3.6.8: line 13123 (p. 257).
    - Lemma 3.130: line 13464 (p. 264).
    - 3.6.14: line 14181 (p. 278).
    - 3.6.15: line 14304 (p. 280).
    - 3.6.16: line 14374 (p. 282).
  - These agree with the filed numbers, and with Part I's locators (3.6.1–3.6.8 on pp. 242–257; Lemmas 3.118, 3.121, 3.122 on pp. 246, 250, 251; Lemma 3.130 on p. 264).
  - The filing cites `build/main.tex` lines. G12 drops them.
- **OAI26lib.** Keyed by `Sharp/Gates.lean`, certified, author-page.
  - Sixteen other modules were fetched into scratch manifests at the same commit: Flowering, Test/Frozen, Realize/Console, Gate/Microscope, Flow/Deck, Flow/Rank, Flow/DPI, Gate/Form, Gate/Boxes, Test/Slots, Gate/Planes, Tripods, Test/Transmission, Gate/Stage, Realize/Barrier and Gate/Game.
  - All were fetched and read where cited above. Library line = extraction line − 4.
- The first fetch attempt without `--licence-class` was refused ("raw.githubusercontent.com is in no licence class"). Its automatic `[[missing]]` entry was deleted before the successful fetch, so there is no `needs-references.toml`.

## Why the verdict

**Why `part-ii`.**
- The target is the fifth of twelve filed parts of the family whose Part I is the open roadmap PressureLawsAndTaggedPackets (#7656).
- It continues Part I's direction. It states the premises and the gate step that conclude Part I's class `Engines(P, C)` (2.10), and it builds on Part I's flows (1.7–1.8), worlds (1.5), setups (1.9) and pressure laws (2.2–2.5).
- Part II's triage uses the same convention.

**Why not a duplicate or a merge.**
- Nothing in the tree, in the libraries or on the board owns decks of a flow, stages, watches, games, the germ stage, radios, consoles, Digits, layouts or GateStep.
- The open targets that share words own other objects or cite this part.
- The only shared statements are the basic facts of G2, which Part VI's filing also lists. G2 assigns them here, because §5, a headline of this part, needs them.

**What binds the design.** The binding decisions are G1 (the cycle repair), G2–G5 (ids and ownership) and G6–G11 (generality, choice-free definitions and the addition A1).

## Notes for the worker and for maintainers

- **The decisions of G1 and G2 change the filed plans of Parts VI, X and XI**, which are not yet triaged:
  - Part VI §1(a) and §1(d) become citations of §3(f) here;
  - Part X receives M1–M7 and cites §3(f) in its §1(c);
  - Part XI's remark on §6(a) is stale.

  Please pass the brief to those triage jobs (R2).
- **Sequencing (R1).** This design waits for Parts III and IV to be designed and for ArithmeticTensorProductFormulaPartX to be in the merge order. The latter is recommended after ArithmeticTensorProductFormulaPartIX.
- **Untrusted text.** No suspicious instruction was found in the issue texts, the READMEs or the fetched files.
