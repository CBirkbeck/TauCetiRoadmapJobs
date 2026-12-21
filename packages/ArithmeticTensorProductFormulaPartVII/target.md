Verdict: part-ii
Name: ArithmeticTensorProductFormulaPartVII
Base: ArithmeticTensorProductFormula
Owner: none

# Arithmetic tensor product formula, Part VII: the second half of the press (protocols, one layer, the iteration, the last pass, the instance of the feedback class)

Filed as board issue #40869. The whole filed text is `packages/ArithmeticTensorProductFormulaPartVII/filed.md`; the design reads it whole (the brief truncates it in §3). It is the seventh entry of a family of ten that restates the formal library OAI26lib behind the tensor chapter of the machine-written manuscripts of the openai/math repository (Sources).

| Part | Roadmap | State on the board (2026-12-21) |
| --- | --- | --- |
| I | ArithmeticTensorProductFormula | target #40657, triaged `design`; design accepted (`packages/ArithmeticTensorProductFormula/design/README.md`); package in review on branch `chris-x23/PKG-ArithmeticTensorProductFormula`; merge order directly after ArithmeticTensorPricesPartII |
| II | ArithmeticTensorProductFormulaPartII | target #40700, triaged `part-ii`; design accepted, package in review; in the merge order |
| III | ArithmeticTensorProductFormulaPartIII | target #40701, triaged `part-ii`; design submitted (#41590) |
| IV | ArithmeticTensorProductFormulaPartIV | target #40862, claimed, no triage file yet |
| V | ArithmeticTensorProductFormulaPartV | target #40863, claimed, no triage file yet |
| VI | ArithmeticTensorProductFormulaPartVI | target #40867, claimed, no triage file yet |
| VII | this roadmap | target #40869 |
| VIII–X | ArithmeticTensorProductFormulaPartVIII, …PartIX, …PartX | targets #40870, #40875, #40876, available |

**Why `part-ii`.** The target continues the family in the direction Part I fixed and plans nothing that an earlier part plans.
- Part I's accepted design assigns "the press and the speed theorem" and "the four classes of the induction and their instances" to Parts III–X (its "Scope and ownership"), and says that Parts III, VI and VII use its vocabulary through Parts IV and V.
- The filing splits the press between two parts. Part VI (#40867) holds its geometric half: fabrics, potentials, shapes, stencils, moves, soundness, strategies, strategies from meshes and mixers. This part holds the rest: protocols and their composition, query trees, processors and validators, stocks and the seed, one layer, the iteration, the last pass, and the instance of the feedback class that Part IV §8(F) states.
- The base is Part I, as for Parts II and III (the board's convention: a later part names the family's first part as its base).

**No merge.** I compared the target by object with every open target and design on the board (details in the report).
- *Part VI (#40867).* Adjacent, not overlapping. The two filings draw the same boundary: Part VI's Scope says the press "continues in Part VII" with the layers, the iteration, the last pass and the instance. This filing lists Part VI §§2–4, 8, 10, 11 under "Owned elsewhere and not restated". The objects are disjoint: Part VI has frames, fabrics, potentials, packets, stencils, moves, the engine, shrink, refresh, strategies and mixers; this part has tapes, slots, stages, drafts, query trees, validators, formats, stocks, tiles, panels, exchanges, digits, the auction, the turn, the survey, the three reports, the iteration and the indexed stage. They share one *statement*, settled below under Scope: Part VI §1 states the conclusion that this part's §11(ii) proves. That is a question of which part owns the theorem, not two designs of one theory.
- *Part IV (#40862).* Part IV is this part's specification layer. It defines processors, dictionaries, jobs, tasks, Deploy, stamps, Offers and Feedback, and states the feedback class. This part uses all of these and defines none of them. Part IV §8(F) names "Part VII §11(i)" as the route of the class.
- *Parts V, VIII, IX, X.* Part V has classes of pseudometrics, meshes and the barrier. Part VIII has the speed theorem: its "Advance" (As/Advance.lean, savings of a stage of levels) is an unrelated object of another folder. Part IX has the diagonal step and the induction, and consumes §11(i). Part X has modular prices. None of them plans a protocol, a query tree or a layer of the press.
- *Other families with similar words.* ObstructionToMixing (its "Advance" of baskets, its stock and ready bricks), SimultaneousFeasibilityOfPricesPartIV ("the press stamp"), GlobalAndLocalRegistersPartIII ("prices in the residue: the press"), NoPatchRuleByDiagonalization Parts IV, V and IX (processors on a cube, kits, looms) and PressureLawsAndTaggedPackets Parts V and X (stages, stations, desks) restate other folders of the collection (EllipticRank, Transcendence/Tensor/Diagonal and others). They have different definitions, and none states protocols with soundness clauses, query trees, validators or the feedback property.
- *LocalCertificationOfGraphProperties (#42042).* Labels verified by local verifiers on graphs, a different object. It shares no supplier section with this part.

**Not planned elsewhere.** `roadmaps grep` on main and at every open roadmap head finds no "query tree", "prepared network", "interactive proof" or "feedback class" in this sense. "Branching program" appears only for algebraic branching programs (AlgebraicCircuitsAndValiantsClasses). "Verifier" appears only for NEXP verifiers (#5466). Decision trees are owned by DecisionTreeComplexity 1.1 (on main): Boolean outputs on `Fin n`, matching Tau Ceti's `TauCeti.DecisionTree n`. Neither has trees with values in an arbitrary set, a cost per input, grafting or a step-by-step run. That is why the filing carries an addition to DecisionTreeComplexity 1.1 (Generality G4). The pinned Mathlib has no decision trees.

## Scope

This roadmap owns, as the collection's Lean development has them (filed numbering, Layers 1–4):
- **Layer 1, protocols and jobs (§§1–3).**
  - Tapes reading a finite set, their fibres and their joins.
  - Slots of dictionary keys and properties reserved in slots, with conjunction and dedicated keys.
  - Stages, drafts, the audit and pay of a draft, the eleven clauses of soundness, Advance and Run, with Advance ⇒ Run and composition (§1).
  - Query trees on inboxes, reading in a time bound, processors from trees, scans, reports, marks, claims and validators (§2).
  - Formats, gates, rows, cables and eval; lines, letters and socket data; headers, stocks, files, Valid, the value and the stage of a stock; the far-exponent bound and the seed (§3).
- **Layer 2, one layer (§§4–8).**
  - Tiles, tickets, sheets, panels and honest sellers from offers (§4).
  - Packed rows, exchanges, cells, raw rows, piles and signed-digit gates (§5).
  - The auction and the cut (§6).
  - The turn, the protocol of a turn, the survey, the vote among mixers and the design (§7).
  - The three reports, the box and cell files, the cashier and builder jobs, legality, the one-layer theorem and one step of a strategy (§8).
- **Layer 3, the iteration, the last pass and the instance (§§9–11).**
  - Rates, complexity, Tuned, Armed, Reached and Compressed, the order of the choices, and the iteration (§9).
  - Index data, the indexed stage, the payload tape, the evaluation jobs, tasks from a run, and feedback at one scale (§10).
  - The instance of the feedback class in the Lean's form and in the form under meshes, with the paragraph saying what each form gives (§11).
- **Layer 4, the manuscripts (§12).** What ATG and EU state, with the numbered differences of this part. The differences of shrink, refresh and the mixer are Part VI §12.
- **One addition to a roadmap on main** (Generality G4): decision trees over an arbitrary set of {0,1}-valued variables with values in an arbitrary set, their cost on an input, grafting, the count of subtrees at bounded depth, and the step-by-step run of a tree through a coded pool. It belongs to DecisionTreeComplexity Layer 1 (§1.1, decision trees).

**Owned elsewhere and not restated** (as filed):
- Part IV §§1–4, 6, 8–10: scales and Large_k; ≈_z; Bal; encodings and Gates with the cost rules; sorting and batched lookup; pages, exteriors, scratches, workers, plans, prepared networks, unlanings and Feedback; the four classes; processors, dictionaries, jobs, tasks, Deploy and the deployment class; stamp markets, requests, quotes, keys, forms, Offers and the stamp class.
- Part VI §§1–4, 8, 10, 11: the hypothesis (M) of §1; frames, fabrics, potentials, markets, shapes, layouts, patterns, stencils, moves, quotes, fees, kept widths, the best mode, piles, outcomes, soundness, strategies and the strategy class; strategies from meshes; the deck; banks and repacking.
- Part V §§1, 2, 6: classes that exclude a cube, the equivalence with the failure of a flat, and meshes.
- ArithmeticTensorPricesPartII 8.4: dual-test prices, their laws, compactness and insertion.
- BooleanCircuitsAndBitArithmetic 4.4: signed digits (filed as "BCBA §4(d)").
- DecisionTreeComplexity 1.1.
- From Mathlib: finite sums and products, `Function.extend`, `Classical.choice`, `Nat.clog`, `SignType`.

**The press theorem has one owner: this part (§11(ii), with the per-scale form of G1).**
- Part VI's filing states, as its §1, the same conclusion as §11(ii): under (M), the stamp class and the deployment class, Feedback at all large scales of every dimension. Its own status line reads "statement; route: Part VII §§9–11"; of the route's steps it proves only the first (strategies from meshes, its §8(iv)).
- In one tree a theorem is stated once, in the roadmap that proves it, so the theorem is this part's §11(ii).
- This part cites Part VI §1 for the *hypothesis* (M) only, and Part VI §8(iv) for the strategies. Both point in the supply direction (VI before VII).
- Part VI's design should keep its §1 as the definition of (M), and if it wishes of the proposition "the press under meshes", with a forward pointer in prose to this part. It should not carry its own route or a Needs edge to Part VII. This part's design should follow whichever of these Part VI's accepted design does, and in either case state §11(ii) as the theorem.

**Citations of a consumer are prose, never Needs.** Part IX consumes §11(i): its §2 takes the feedback class with route "Part VII §11(i)". The filed §11 cites Part IX §2(a), §2(c) and its account of the class (L) in two places:
- the paragraph "What each form gives";
- the line on the law class.

Its filed Needs line lists "Part IX §2" for those two passages only, and says the routes use nothing of Part IX. An edge from this part to Part IX would close a cycle (VII → IX → VII). So the design keeps those passages as a Remark with forward pointers in prose. It drops Part IX from the Needs line and the Dependencies paragraph, and records this as a correction in its table of filed text. The comparisons of §12 cite Part VI §12, a supplier, which is fine.

**Numbering.** Consumers cite this part by its filed numbers:
- Part IV §8(F) cites §11(i);
- Part VI cites §§1, 8–12 (route of its §1, differences in §12);
- Part IX cites §11 and §11(i).

The design may renumber into Layer.section ids, as Part I's design did. If it does, it keeps a table from the filed ids (§1–§12 and their clauses) to its own.

## Numbering of the suppliers (as filed → where the design finds it)

| Filed citation | Where it is now |
| --- | --- |
| DTC §1.1 | DecisionTreeComplexity 1.1 (on main), and Tau Ceti `TauCeti.DecisionTree`, `TauCeti.DecisionTree.eval`, `TauCeti.DecisionTree.depth` |
| BCBA §4(d), §4(d)(ii) | BooleanCircuitsAndBitArithmetic 4.4, 4.4(ii) (package on branch `chris-x23/PKG-BooleanCircuitsAndBitArithmetic`): the signed-digit strings of length m + 1 represent exactly the z with \|z\| ≤ 2^(m+1) − 1. The filed "with m − 1 in place of its m" reads correctly against 4.4(ii) |
| AP2 §8.4(a), (c) | ArithmeticTensorPricesPartII 8.4(a) (laws), 8.4(c) (compactness, insertion), unchanged (open pull request #6991; board package) |
| Part IV §§1–4, 6, 8–10; Part V §§1, 2, 6; Part VI §§1–4, 8, 10–12 | Filed numbering of targets #40862, #40863, #40867. None has a design yet, so the design re-checks every citation against their accepted designs (Risks R1) |

## Generality decisions (binding on the design)

**G1. The press at one scale, with no hypothesis on flats, strategies or stamps.** The Lean uses the failure of a flat at one place only: to obtain a strategy from the strategy class, which gives Armed at all large scales (Press/Tune.lean, armed). Every later step is per scale.
- In Press/Iteration.lean (compressed), the argument passed to the monotonicity of Large_k derives Compressed(c) from Armed(c) at each scale c.
- Press/Finale.lean (feedback) derives Feedback(c) from Compressed(c) and Deploy(c) at one scale.

So the general statement is: **for every scale c, Armed(c) implies Compressed(c), and Armed(c) with Deploy(c) implies Feedback(c), with the worker of Deploy(c) and the unlaning υ₀ of §3(ii).** Part IV §9 states Deploy at every scale (T2 there), so every armed scale has Feedback.
- The design states this as a final target (F9). It derives the filed class forms §9(i)–(ii) and §11(i)–(ii) from it and from Part IV §1(i) (Large_k is monotone and closed under conjunction).
- The filed forms stay final targets as filed.

**G2. The form under meshes is an implication whose hypothesis is not shown satisfiable.** (M) is supplied in the tree only where a flat fails (Part V §6(e) through Part V §§1(vi), 2(e)), and Part IX §2(c) states flats in every dimension. Hence:
- (i) is vacuous given Part IX §2(c);
- (ii) is not shown here to have a true hypothesis.

The design states both as implications and claims neither unconditionally, keeping the filed paragraph "What each form gives" as a Remark (with the prose rule above). The hypothesis of §9(ii), "every map of rates has a strategy", is stronger than the proof uses. The per-scale form G1 needs only Armed(c), so no further weakening of (ii) is required.

**G3. Bounds on k.** §11(i) is stated for k ≥ 1, as the class of Part IV §8(F) is. The bound is unused in the Lean (Press/Result.lean ignores it). The form (ii) is for every k ≥ 0, where k = 0 is empty because no scale has dimension 0 (Part IV §1, Check). The design says this and adds nothing else at k = 0.

**G4. Decision trees in the generality of a library.** The query trees of §2 are decision trees over the set of variables (size index, bit index) of an inbox, with values in a set α.
- The general objects are the planned addition to DecisionTreeComplexity 1.1, as filed in the Needs of §2: trees over any set V of {0,1}-valued variables with values in any set α; the cost on an input; (a) grafting, with value and cost; (b) fewer than 2^n subtrees at depth below n; (c) running a tree through a coded pool Q with a successor map σ.
- §2(i)–(ii) are then instances of the addition, not a second tree theory.
- The design checks the boundary that the filing argues: DecisionTreeComplexity's scope leaves out "the size of decision trees", and (b), (c) concern the subtrees of one given tree and define no measure of a function. It also says that `TauCeti.DecisionTree n` is the case V = Fin n, α = Bool.
- The comparison trees of ComparisonSortingAndSelection (on main) are trees with another kind of query. Neither supplies the other, and the design may say so in a Remark.

**G5. The protocol calculus for all stages.** Advance ⇒ Run and composition (§1(iii)–(iv)) hold for every three stages at every scale, not only for the stages of stocks. The design states them at that generality, as the filing does.

## Final targets

Locators: OAI26lib files under lean/OAI/NumberTheory/HeckeWeil/Flats, abbreviated Pr = Flats/Press, cited by file and declaration name (unbackticked, as the family does). All were checked at commit 25d68c07 (report).

- **F1 (§1(iii)–(iv), protocols).** For stages s, t, u at a scale c:
  - Advance(s, t; 0, n) with n > 0 gives Run(s, t; n).
  - Run(s, t; n), Advance(t, u; n, l), l > 0 and n + l ≤ p give Run(s, u; n + l).

  With §1(i) (each value of a tape has exactly 2^(vol − fee) scratches) and §1(ii) (reservations in adjacent slot ranges combine; a reserved property is met by some dictionary; dedicated keys). Pr/Run.lean (append_sound, Advance.run, Run.trans); Pr/Stage.lean (Stage, Draft, Sound, Advance, Run); Pr/Tape.lean (fiber, join); Pr/Keys.lean (Reserved, exists_dict, and, dedicate). Status T1 given Part IV §3(c).
- **F2 (§2(ii)–(iv), processors from trees, scans, validators).** As filed:
  - a tree with values in {−1, 0, 1} that stays in a pool of at most 2^(p^4096) trees is run by a processor wherever its time is at most 8·m·q;
  - the scan theorem for a commutative monoid coded by C, under (1 + #I·2^ℓ)·#C ≤ 2^(p^4096);
  - the validator theorem, with "meets the lap test" reserved in one slot.

  Pr/Tree.lean, Pr/Scan.lean, Pr/Check.lean (Claims, scan_check), Pr/Validator.lean (Need, build). Status (ii)–(iii) T1, (iv) T2.
- **F3 (§3(ii), the seed).** For every prepared network g, every direction set D (#D ≤ M) into which the six prepared directions inject, every weight with a, b ≤ M and every limit ≥ E·s^500, some stock of the initial format has Advance(origin, its stage at (weight, limit); 0, 1). With §3(i) (exponents of absolute value ≥ aim + limit give values ≈_aim 0). Pr/Start.lean (origin, start); Pr/Stock.lean (Valid, value, stage, far). Status (i) T1, (ii) T2.
- **F4 (§8(iii)–(iv), one layer and one step).**
  - (One layer.) For a turn, a protocol and a stock s of the format, with n + 3 ≤ p, some stock s′ of the next format has Advance(stage of s at (before, limit), stage of s′ at (after, next); n, 3).
  - (One step.) A sound move that fits the stamp offers, with the filed bounds (10⁶ ≤ τ ≤ M, 2^k ≤ τ, τ^100·progress ≤ p, k ≤ n, n′ + 3 ≤ p, target ≤ x ≤ E·p, ρ·x + x/r⁶ ≤ y), gives a format f′ and a stock s′ with Advance(stage of s at (a, x), stage of s′ at (b, y); n′, 3).

  With the intermediate §§4(ii), 5(iii)–(iv), 6, 7(i)–(ii) and 8(i)–(ii) as filed. Pr/Layer.lean (correct, draft, sound, layer); Pr/Step.lean (step); Pr/Auction.lean (risk, Wins, total, balance, cut); Pr/Offer.lean (Honest, seller). Status (iii) T2, (iv) T1 given (iii).
- **F5 (§9(iii) and Compressed, the iteration).** If Tuned(c, τ), then the four statements first, advance, cycle and finish of the filing hold, ending in Reached(steps, 0, target); hence Compressed(c). Pr/Iteration.lean (At, first, advance, cycle, finish, compressed); Pr/Tune.lean (Fits, Tuned, Armed, armed); Pr/Compressed.lean. Status T1 given §§1, 3(ii), 8(iv).
- **F6 (§9(i)–(ii) as filed).**
  - (i) Given the strategy class and the stamp class, for every k with no (k + 1)-flat, Armed and Compressed hold at all large scales of dimension k.
  - (ii) If every map of rates has a strategy (in particular under (M), by Part VI §8(iv)) and the stamp class holds, Armed and Compressed hold at all large scales of every dimension.

  Pr/Tune.lean (armed); Pr/Iteration.lean (compressed); form (ii) is not a Lean declaration.
- **F7 (§10(iii), feedback at one scale).** Compressed(c) and Deploy(c) give Feedback(c) (Part IV §6(e)), with the worker of Deploy(c) and the unlaning υ₀. Before it:
  - §10(i): indexing is one Advance at slot n;
  - §10(ii): a run to the indexed stage gives tasks t with g(υ₀, x) ≈_(10·r·E) t(x).

  Pr/Finale.lean (tasks, feedback); Pr/Index.lean (stage, draft, advance); Pr/Order.lean (tasks). Status (i), (ii) T2; (iii) T1 given (i), (ii).
- **F8 (§11(i), the Lean's form; the instance of Part IV §8(F)).** Given the strategy class (Part VI §4(f)), the stamp class (Part IV §10(f)) and the deployment class (Part IV §9(d)): for every k ≥ 1 such that no dual-test price over ℚ on ℝ^(k+1) has the Euclidean distance as wire pseudometric, Feedback holds at all large scales of dimension k. Pr/FeedbackAPI.lean (FeedbackAPI); Pr/Result.lean (its instance). Status: route T1 given §§9, 10 and the classes; the whole T2.
- **F9 (G1, the press at one scale; added as the general form).** For every scale c (Part IV §1(a)):
  - Armed(c) ⇒ Compressed(c);
  - Armed(c) ∧ Deploy(c) ⇒ Feedback(c);
  - hence, with Part IV §9, Armed(c) ⇒ Feedback(c).

  F6 and F8 follow from it and Part IV §1(i); so does F10 with Part VI §8(iv). Locator: the per-scale argument of Pr/Iteration.lean (compressed) and Pr/Finale.lean (feedback). Status as F5 and F7.
- **F10 (§11(ii), the form under meshes).** Assume (M) of Part VI §1: for every r ≥ 1 there is a mesh (Part V §6, for the wire pseudometrics of dual-test prices over ℚ) with at least max(2, d)^r points, d its number of directions. Assume the stamp class and the deployment class. Then for every k ≥ 0, Feedback holds at all large scales of dimension k. Not a Lean declaration; written from the Lean's proofs; status as F8, with G2's caveat stated beside it.
- **F11 (the addition to DecisionTreeComplexity 1.1).** For trees over a set V of {0,1}-valued variables with values in a set α, as filed in the Needs of §2:
  - (a) grafting trees at the leaves composes values and adds costs, so finite families of trees combine with summed cost;
  - (b) fewer than 2^n subtrees lie at depth below n;
  - (c) the t-th step of the run of x is the subtree at depth min(t, cost(x)) on the path of x, and a coded pool with a successor map runs a tree whose path stays in the pool.

  The trees of DecisionTreeComplexity 1.1 are the case α = {0,1}, V the n variables, with depth ≥ the largest cost. Route: induction on T, on n and on t. Status T1 (Pr/Tree.lean read in full).

## Suppliers

All earlier in the merge order than this part must be:
- **ArithmeticTensorProductFormulaPartIV** (#40862, claimed). The specification layer:
  - §1 (scales, Large_k and its rules (i)–(ii));
  - §2(a) (≈_z with (i)–(vi)) and §2(b) (Bal with (i)–(v));
  - §3(a), (c) (encodings, Gates, the cost rules);
  - §4(iv) (batched lookup);
  - §6(a)–(e) (pages, exteriors, scratches, workers, plans, prepared networks, unlanings, Feedback);
  - §8(F) (the feedback class);
  - §9(a)–(d) (processors, dictionaries, jobs, tasks, Deploy and its statement at every scale);
  - §10(a)–(f) (stamp markets, quotes, keys, forms, Offers, the stamp class).
- **ArithmeticTensorProductFormulaPartV** (#40863, claimed): §§1(vi), 2(e) (a class excludes the n-cube exactly when ℝ^n has no flat over ℚ) and §6 (meshes, 6(e)). Cited by §11 for (M), and in the Remark of G2.
- **ArithmeticTensorProductFormulaPartVI** (#40867, claimed):
  - §1 (the hypothesis (M));
  - §2 (frames, fabrics, the potential, good fabrics);
  - §3 (shapes, layouts, markets, stencils);
  - §4 (quotes, fair fees, the best mode, outcomes, sound moves, strategies, the strategy class);
  - §8(iv) (strategies from meshes);
  - §10(iii) (the short deck);
  - §11 (mixers, banks, repacking, its (iv) and (v));
  - §12 (the differences of shrink, refresh and the mixer, for §12 here).
- **ArithmeticTensorPricesPartII** (open pull request #6991; merge order before Part I): 8.4(a), (c), the laws, insertion and compactness of dual-test prices, used by the press through Part VI.
- **BooleanCircuitsAndBitArithmetic** (package; in the merge order): 4.4(ii), signed digits, for §5(iii).
- **DecisionTreeComplexity** (on main): 1.1, with the planned addition F11.
- **ArithmeticTensorProductFormula** (Part I, base): its vocabulary reaches this part only through Parts IV–VI; no direct citation is expected.
- **Mathlib**: `Finset.sum`, `Finset.prod`, `Function.extend`, `Classical.choice`, `Nat.clog`, `SignType`.

## Consumers

- **ArithmeticTensorProductFormulaPartIX** (#40875): §2 (the induction on the dimension) takes the feedback class (F) with route §11(i) here, and through it §§1–3 there (flats over ℚ in every dimension, the arithmetic statements without hypothesis).
- **ArithmeticTensorProductFormulaPartIV** §8(F) names §11(i) as the route of the class (a forward pointer, prose there).
- **ArithmeticTensorProductFormulaPartVI** §1 states the conclusion proved here as F10 (see Scope).
- Through Part IX and Part III, the end goals the filing names: the board packages ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness (named inputs there).
- The addition F11 serves any roadmap with query algorithms on bits; BooleanCircuitsAndBitArithmetic 2.2 already uses DecisionTreeComplexity 1.1's trees.

## Sources

All three are recorded and certified in `packages/ArithmeticTensorProductFormulaPartVII/sources.toml` (licence class `author-page`, the authors' own repository openai/math at commit 25d68c07, Apache-2.0). No text is missing, so there is no request.
- **OAI26lib**: the collection's Lean development, folder lean/OAI/NumberTheory/HeckeWeil/Flats/Press, with Flats/Wire/Bus.lean (Ready), Flats/Stamp.lean, Flats/Deploy/Result.lean, Flats/Euc/Mesh.lean, Flats/Euc/MeshProof.lean, Press/Geo/Strategy.lean, and the law class files named in §11. Every Source line of the filing; 99 filed line locators in 32 files were checked at this commit, all matching. The README cites file and declaration name, not line.
- **ATG**: OpenAI, *Arithmetic tensor geometry*, December 11, 2026 edition. Cited in §12:
  - §9.1 (pp. 35–36: the parameters V = 2^h, T, H, P, and the verification of a run by sorting);
  - §9.2 and Lemma 9.2 (p. 37, "Substitution at a prescribed exponent");
  - §10.1 (p. 38) and Lemma 10.1 (p. 39, "Compression to prescribed precision");
  - §10.6 (p. 47, "Dividing the computation into bounded tasks");
  - §10.7 (p. 50, "Matching and sorting the records");
  - Lemma 11.1 (p. 51, "One compression step");
  - §15.3 (p. 71, "Compressing the accelerated contraction") with display (15.2) (p. 72);
  - §15.4 (p. 72, "Executing a plan on the original factors").

  Printed page numbers equal the PDF positions.
- **OAI26**: OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, November 24, 2026 edition. Theorem 13.1 (p. 63, "Iterated compression") and Lemma 13.3 (pp. 68–69, "Compressor descriptors"), for §12. The key OAI26 is the one the tree already uses for this work.

Both manuscripts are machine-written and not peer reviewed. The repository's README calls them raw research data. Nothing in this part rests on them: they are cited only for the comparisons of §12.

## Risks

- **R1. The suppliers do not exist yet as designs.**
  - Parts IV, V and VI are claimed targets without triage files. This part cites them in nearly every section, and its definitions are built on theirs (scales, Gates, processors, jobs, tasks, Offers, Feedback, fabrics, strategies, mixers).
  - The gates refuse a citation of a roadmap that is in neither the merge order nor an open pull request. So the design of this part should start only after the designs of Parts IV, V and VI are accepted and in the merge order.
  - Those designs may renumber, as Part I's did. The design then rewrites every filed citation through a table, like the one above for BooleanCircuitsAndBitArithmetic.
- **R2. One theorem in two filings.** Part VI §1 and §11(ii) here state the same conclusion (Scope). If Part VI's design keeps a route or a Needs edge for it, the tree states it twice, or gets a cycle. This brief puts the theorem here; the worker should flag the same to Part VI's design.
- **R3. A cycle through Part IX.** The filed §11 Needs line lists Part IX §2 for a Remark. Kept as a Needs or Dependencies edge, it closes VII → IX → VII. The design keeps it in prose and records the correction.
- **R4. The Lean acceptance test.**
  - The headline statements (F8–F10) need the vocabulary of Parts IV and VI. None of it is in the pinned Mathlib or Tau Ceti, and restating it here would duplicate those parts.
  - The design chooses headline theorems whose definitions are light, as Part I's design did. Candidates:
    - the addition F11 on a general tree type, against `TauCeti.DecisionTree`;
    - the fibre count of tapes (§1(i));
    - reservation in slots with dictionaries as maps on keys (§1(ii));
    - the scan theorem in an abstract form (§2(iii));
    - the signed-digit expansion of rows (§5(iii)), from BooleanCircuitsAndBitArithmetic 4.4.
  - The design explains in its README why the class forms are not in the Lean file. It defines no data by sorry.
- **R5. Statuses and sources.** The library is machine-written, unrefereed and was not built; most routes below §§1–2 are T2 (outlines of the Lean's steps). The forms (ii) of §§9 and 11 are not Lean declarations. Line locators are tied to commit 25d68c07, so the README cites file and declaration name.
- **R6. The addition to a roadmap on main.**
  - F11 extends DecisionTreeComplexity 1.1 and must respect its scope note on the size of trees (G4).
  - At the design stage the addition is a planned `gaps` entry. Reviews have asked design repairs for the addition files, which a design repair cannot write; that question is for a maintainer.
  - On Needs lines, the form "DecisionTreeComplexity Layer 1 (decision trees with values in any set, the section this roadmap adds at the end of that layer)" has passed the section gate at both stages, where an exact new id is unresolved.
- **R7. Arithmetic by hand on a tower of constants.** Several routes rest on inequalities between the scale's numbers, for example:
  - aim − 2E ≥ qual(n) in §1(iv);
  - 100·τ·steps ≤ dp in §9;
  - n·rent + T²/r^1500 + T²/r^1100 ≤ T²/r^1000 in §10(ii);
  - (low) and (high) in §8(iv).

  Each follows from Part IV §1(a), and spot checks found no error. The design writes each with the relations of Part IV §1(a) it uses, since a wrong exponent would break a T1 claim.
- **R8. Length.** The filed text is about 60,000 characters of dense definitions. The README restates them in its own words (the filed wording is the filer's own and may be kept), quotes no line of the library and no passage of the manuscripts, and keeps the Source locators as file and declaration names.
