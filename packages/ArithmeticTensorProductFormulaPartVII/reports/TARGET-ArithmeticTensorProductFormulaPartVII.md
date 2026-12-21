# Report: TARGET-ArithmeticTensorProductFormulaPartVII

**Verdict:** `part-ii`. Name ArithmeticTensorProductFormulaPartVII, base ArithmeticTensorProductFormula. Written: `packages/ArithmeticTensorProductFormulaPartVII/target.md` and `packages/ArithmeticTensorProductFormulaPartVII/sources.toml` (3 sources, `sources check`: 0 problems). No needs-references file: every cited text was read legally.

## What I read

- The whole filed text, `packages/ArithmeticTensorProductFormulaPartVII/filed.md` (§§1–12, Why, Known sources, Licence).
- The issue's comments: only operator hold/release notes and the claim. No correction rows.
- The issue bodies of the sibling targets, read-only with `gh issue view`: Parts IV (#40862), V (#40863), VI (#40867), VIII (#40870), IX (#40875) and X (#40876).
- 64 further open targets on the board whose filings have no board file: InterpolationAtRetainedPlaces I–V, EllipticCurveEnvironments, ObstructionToMixing I–III, SimultaneousNearMinimizers, GlobalAndLocalRegisters I–V, RestrictionSpacesOfStations I–VI, SamplingFromExpandingNets I–II, HyperfiniteLengthCategories I–VI, SimultaneousArithmeticRealization I–V, DivisorClassesOnSurfacesOverFiniteFields II–III, SimultaneousFeasibilityOfPrices I–IV, ActivationOfProjectedProducts I–V, MetricPoincareInequalities, ControlledPermutationNetworks, NonstandardExtensionsAndTransfer, ValuationsOfOrderedFields, PressureLawsAndTaggedPackets II–XII, NoPatchRuleByDiagonalization III, VIII, IX, X.
- The board's triage and design files of the family: Part I's target.md and accepted design README ("Downstream consumers", "Scope and ownership"), Part II's and Part III's target.md.
- The BooleanCircuitsAndBitArithmetic package README on branch `chris-x23/PKG-BooleanCircuitsAndBitArithmetic` (2.2, 4.4).
- ArithmeticTensorPricesPartII's board README (8.4).
- DecisionTreeComplexity on main (1.1, Scope).
- DecisionTreeComplexityPartII at its head (#3330, Scope).
- Tau Ceti's `TauCeti/Combinatorics/DecisionTree/Basic.lean`.

## Searches

**The rest of the board.** The eight DICTIONARY targets (#41462–#41469) and the designs whose triage files are on the board were compared through their statements in the brief and a grep of `packages/*/target.md` and `packages/*/filed.md` for "query tree", "validator", "prepared network", "Flats/Press", "branching program" and "the press". Only this filing matches the first five; "the press" in other triage files names other objects.

**Patterns across the open targets' bodies** ("query tree", "decision tree", "processor", "dictionar", "validator", "Advance(", "draft", "tape", "scratch", "prepared network", "feedback", "Flats/Press", "HeckeWeil/Flats", "branching program", "the press"):
- "query tree" and "validator" occur in no other target.
- "Flats/Press" and "prepared network" occur only in Parts IV and VI (and IX for prepared networks).
- "Advance(" occurs only in ObstructionToMixing (#41706–#41708; an exchange relation on baskets) and HyperfiniteLengthCategoriesPartIII.
- "the press" in GlobalAndLocalRegisters, SimultaneousFeasibilityOfPricesPartIV and PressureLawsAndTaggedPackets names other objects of other folders (EllipticRank and others). I read the contexts.
- Part VIII's "Advance" is As/Advance.lean (savings of a stage of levels), unrelated.

**`roadmaps grep -i --readme-only`** on main and all open heads (mega-PRs #4629, #7284, #3027, #5447 and #2772 filtered out):
- "query tree", "interactive proof", "prepared network": no match.
- "branching program": only AlgebraicCircuitsAndValiantsClasses (algebraic branching programs).
- "verifier": only NEXPNotSubsetPPoly (#5466).
- "feedback class": only LinearSystemsAndControl (the feedback classification of pairs, unrelated).
- "decision tree": DecisionTreeComplexity (owner, Boolean trees), DecisionTreeComplexityPartII (degree and sensitivity), ComparisonSortingAndSelection (comparison trees, another query type), and passing mentions in CommunicationComplexity, BooleanFunctionAnalysis, GroupTestingAndDisjunctMatrices and FreeGroupsAndLimitGroups.
- signed-digit patterns: nothing beyond BooleanCircuitsAndBitArithmetic 4.4, which is a board package that the grep does not read.
- "ArithmeticTensorProductFormulaPartVII" (`--fixed`): no match, so the name is free. It is also absent from main, Completed and the merge order.

**Pinned libraries.**
- Mathlib has no decision tree (grep of `DecisionTree` and `decisionTree`).
- Tau Ceti has `TauCeti.DecisionTree n`: a Bool leaf or a node on `Fin n`, with eval, depth, queriedVars and queryList. It has no value type, no cost per input, no grafting, no subtree count and no run. This confirms that the filed addition (F11) is new.

## Findings that shape the brief

1. **The Part VI boundary is clean, except for one statement.**
   - The two filings divide the press the same way (Part VI's Scope: "the press continues in Part VII …"; this filing's "Owned elsewhere": Part VI §§2–4, 8, 10, 11).
   - Part VI §1 states the conclusion of this part's §11(ii) ((M), stamp class and deployment class give Feedback at all large scales of every dimension), with "Status: statement; route: Part VII §§9–11", and proves only its step (1).
   - One theorem needs one owner. Since the route is here, the brief gives the theorem to this part and lets Part VI keep (M) as a definition, without a route or a Needs edge to Part VII. Not a merge.
2. **The citations of Part IX would make a cycle.** Part IX's filing cites "Part VII §11(i)" as the route of (F). This filing's §11 Needs line lists Part IX §2 for the Remark "What each form gives" and the law-class line, while saying the routes use nothing of Part IX. The brief keeps those passages as prose (R3).
3. **The general form G1.**
   - Pr/Tune.lean (armed) uses the failure of a flat to get a strategy: OAI26lib (Press/Tune.lean) line 66, the call `Technique.exists_strategy (by omega) fail r`, at file line 62.
   - Pr/Iteration.lean (compressed) then derives Compressed(c) from Armed(c) scale by scale: OAI26lib (Press/Iteration.lean) lines 154–157. Its `rintro c _ ⟨_, s, _, h⟩ g` uses only the armed data.
   - Pr/Finale.lean (feedback) is per scale: OAI26lib (Press/Finale.lean) line 131, `theorem feedback {c : Scale} (h : Compressed c) (d : c.Deploy) : c.Feedback`.
   - So "Armed(c) ⇒ Compressed(c)" and "Armed(c) ∧ Deploy(c) ⇒ Feedback(c)" hold at every scale with no hypothesis on flats. The brief makes them the final target F9, beside the filed class forms.
4. **k ≥ 1 is unused.** OAI26lib (Press/Result.lean) lines 15–18: the instance binds the bound as `_`. The class is FeedbackAPI.lean, OAI26lib line 18 (`feedback (k : ℕ) (hk : 1 ≤ k) (fail : ¬ Euc.Flat (k + 1))`).
5. **The suppliers' numbering.**
   - BooleanCircuitsAndBitArithmetic renumbered "§4(d)" to 4.4. The filed "with m − 1 in place of its m" checks against 4.4(ii): strings of length m + 1 represent |z| ≤ 2^(m+1) − 1, so m digits give |z| ≤ 2^m − 1, as §5(iii) needs.
   - ArithmeticTensorPricesPartII 8.4(a), (c) exist as cited.
   - Parts IV, V and VI have no designs yet: R1, and the design must wait for them.
6. **No by-hand error found in the spot checks.**
   - §1(iv): aim − 2E = 64rE − 2E ≥ 32rE − n = qual(n), as r ≥ 1.
   - §5(iii), above.
   - §10(ii) quota: n·rent < T²/p⁴ with p = 2^(M·S) far above r^1000 = 2^(1000·R) since S ≥ g·dS ≥ g²·R (Part IV §1(a)), and r^1000·(r^−1500 + r^−1100) ≤ 1.

## Locators checked (witnesses)

**OAI26lib, at openai/math commit 25d68c071b48** (repository head on 2026-12-21). Extraction line = file line + 4. 99 filed line locators in 32 files were read, every one matching its filed declaration.
- Press/Stage.lean lines 38, 60, 100, 119, 123: Stage, Draft, Sound, Advance, Run.
- Press/Run.lean lines 74, 125, 130: append_sound, Advance.run, Run.trans.
- Wire/Bus.lean line 34: class Ready.
- Press/Tape.lean lines 91, 107: fiber, join.
- Press/Keys.lean lines 34, 42, 45, 61: Reserved, exists_dict, and, dedicate.
- Press/Tree.lean lines 45–51: eval_bind.
- Press/Check.lean lines 32, 83: Claims, scan_check.
- Press/Validator.lean lines 48, 54: Need, build.
- Press/Stock.lean lines 74, 82, 86, 101, 119: Valid, value, stage, far, place.
- Press/Auction.lean lines 32, 81, 113, 121, 185: risk, Wins, total, balance, cut. risk is W + (N + 1)·(2·W), as filed.
- Press/Layer.lean lines 40, 54, 77, 111, 128, 159: staff, gates, correct, draft, sound, layer.
- Press/Step.lean lines 35, 54–55: step, fits, seller.
- Press/Protocol.lean lines 24, 27, 44, 140, 151, 160, 251: cap = p^2040, goal = aim + (aim + limit), Protocol, mixed, net_eq, valid, near.
- Press/Index.lean lines 90, 144, 163: stage, draft, advance.
- Press/Order.lean line 56: tasks.
- Press/Compressed.lean lines 22, 28: target = E/r^4000, Compressed.
- Press/Technique.lean lines 63, 67, 82: ratio 1/4 at the last phase, next index, exists_strategy with the flat failure.
- Press/Tune.lean lines 8–9, 47, 52, 58, 63, 65–66, 72: the order of the parameters, Fits, Tuned, Armed, armed, rates, strategy, taxes.
- Press/Iteration.lean lines 39, 73, 82, 102, 136, 152, 154: At, first, advance, cycle, finish, compressed, mono.
- Press/Finale.lean lines 55, 116, 131: order_gates, tasks, feedback.
- Press/FeedbackAPI.lean lines 17–18; Press/Result.lean lines 15–18.
- Press/Sale.lean lines 152, 160, 177: quote, Panel, Good.
- Press/Offer.lean lines 168, 173: Honest, seller.
- Press/Start.lean lines 32, 123: origin, start.
- Press/Seed.lean line 157: eval.
- Press/Format.lean lines 66, 151: Turn, progress_next.
- Press/Geo/Strategy.lean lines 74, 78, 152: batch_exists with the flat failure, MeshAPI.mesh, the Technique instance.
- Stamp.lean lines 38, 40: the API instance, Laws.hwAssembled.
- Deploy/Result.lean line 83: deployAPI.
- Euc/Mesh.lean line 33: class MeshAPI.
- Euc/MeshProof.lean line 45: its instance.

**ATG** (*Arithmetic tensor geometry*, the same commit; printed page = PDF position, checked against the running heads):
- line 1740: §9.1 (p. 35); line 1754: its parameters V = 2^h, T, H = h^K, P = V/h^A; line 1821: sorting of memory records (p. 36);
- line 1831: §9.2 (p. 37); line 1837: Lemma 9.2, "Substitution at a prescribed exponent";
- line 1892: §10.1 (p. 38); line 1930: Lemma 10.1, "Compression to prescribed precision" (p. 39);
- line 2403: §10.6, "Dividing the computation into bounded tasks" (p. 47);
- line 2520: §10.7, "Matching and sorting the records" (p. 50);
- line 2578: Lemma 11.1, "One compression step" (p. 51);
- line 3567: §15.3 (p. 71); line 3609: display (15.2) (p. 72); line 3647: §15.4 (p. 72).

**OAI26** (*Euclidean geometry in the asymptotic spectrum of tensors*, the same commit): line 2918, Theorem 13.1, "Iterated compression" (p. 63); line 3177, Lemma 13.3, "Compressor descriptors", which uses a nondeterministic RAM procedure (pp. 68–69).

**Manifest keys.** I reused the keys the tree already gives these works: ATG in ArithmeticTensorPrices and ArithmeticTensorPricesPartII; OAI26 in ArithmeticTensorPricesPartII, NoPatchRuleByDiagonalization, PlanarPricesInPositiveCharacteristic and SpectralPointsOfPlacedTensors; OAI26lib in the whole family. The version notes are short (142–173 characters).

## Why `part-ii` and not something else

- **Not a merge.** No open target or design plans the same objects: see target.md, "No merge", and the searches above. The only overlap is one statement shared with Part VI, settled as ownership.
- **Not a duplicate.** Nothing on main, at an open head, on the board or in the pinned libraries owns protocols of this kind, query trees with values in a set, validators, stocks, the layer theorem, the iteration or the instance of the feedback class.
- **`part-ii`, not `design`.** The target continues the family, whose first part has an accepted design and owns the vocabulary that reaches this part through Parts IV–VI. Part I's design hands "the press" and "the four classes … and their instances" to the later parts. Parts II and III were triaged the same way, with base Part I.

## Suspicious text

None. The filed text, the issue comments and the sibling bodies contain no instruction aimed at the worker.

## Left to the design

Everything in target.md's Risks, chiefly:
- R1: start only after Parts IV–VI have accepted designs, and re-map their numbering;
- R2/R3: ownership of §11(ii) against Part VI §1, and the prose-only citations of Part IX;
- R4: a light Lean acceptance test.
