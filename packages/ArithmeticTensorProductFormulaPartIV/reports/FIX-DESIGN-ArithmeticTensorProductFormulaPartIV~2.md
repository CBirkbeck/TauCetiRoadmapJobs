# FIX-DESIGN-ArithmeticTensorProductFormulaPartIV~2

Repair of the design of ArithmeticTensorProductFormulaPartIV after the review REV-DESIGN-ArithmeticTensorProductFormulaPartIV. That review has two findings (F01, F02), four small corrections (C01–C04) and four format notes (N01–N04). Its "For the human reviewers" section is `none`. Files changed: `packages/ArithmeticTensorProductFormulaPartIV/design/README.md` and `packages/ArithmeticTensorProductFormulaPartIV/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Old (9.3, first bullet): the test was "(the records read off tgt … increase in (address, position), and records with equal addresses carry equal values)". New: "(src(i) is the code on w bits of the i-th record with its position i, for every i; and the records read off tgt … increase in (address, position), addresses compared by their codes read as numerals, and records with equal addresses carry equal values)". Also changed: the route ("By the first clause of the test …"), the Check "A wrong claim", a new Check "The clause on src is needed", and plan.json 9.3.

Evidence. OAI26lib, Deploy/LoadTag.lean defines `test u p` as the conjunction of `p.src = fun i => enc hw (u i, i)` and `increasing` of the decoded target records. `test_iff` uses that first conjunct (`Call.ext rfl h.1 …`) to identify a valid call with `call hw u σ`. `ordered` compares `serial` of the addresses, and Sort/Batch.lean defines `serial` as the code read as a numeral; that is the source of the added order clause and the added locator.

The review's counterexample was brute-forced over every valid call of arity 3, with source words drawn from the 12 record codes plus one non-code word, on ι = {0, 1}, d = (5, 7), a = (1):

| test | v = (5) | v = (7) |
| --- | --- | --- |
| without the clause on src | 756 valid calls pass | 804 valid calls pass |
| with the clause on src | 0 | 1 (dst the identity, tgt = src) |

So F01 is right, and so is the clause the review proposed. I recomputed the Check on the repaired statement. Its values, and those of the extra instances in the adversarial table, agree with "exactly one valid call passes, the sorting call, iff v = d ∘ a".

Pattern: no other statement describes a test on a call. BooleanCircuitsAndBitArithmetic §10.4 tests a permutation of the records themselves, so it has no source words to tie. 9.4 uses 9.3 by reference.

## F02 (P2) — applied

Old: `ArithmeticTensorProductFormulaPartIII 2.1` in five places: 8.1's first sentence, 8.1's *Needs:* line, the Layer 8 Dependencies, Scope and ownership, and the contract item under "From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII". New: `ArithmeticTensorProductFormulaPartIII §2.1` in all five.

The cited section exists at the head of the open pull request that adds ArithmeticTensorProductFormulaPartIII (`roadmaps show`): "2.1 Flats and their pull-backs" defines a flat over K₀ on a metric space, (F_E) and (F_d) = (F_E) for E = ℝ^d, as 8.1 uses them. After the edit, the section check reads ArithmeticTensorProductFormulaPartIII at that head (output below). plan.json already had `roadmap:ArithmeticTensorProductFormulaPartIII §2.1`.

## C01 (small correction) — applied differently

The correction asks for `ArithmeticTensorPrices §3.6` and `RegretMinimizationAndEquilibria §2.3` on the *Needs:* lines of 2.1 and 9.2. At the design stage these ids do not yet exist on main: the units are applied at the package stage. I tried exactly this form on a scratch copy of the README, and the section check refused it:

    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartIV/README.md:109: ArithmeticTensorPrices §3.6: not in the README
    UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartIV/README.md:622: RegretMinimizationAndEquilibria §2.3: not in the README
    sections: 2 finding(s) against be860fc9a9fe (...)

So the *Needs:* lines keep the layer form. The remark in parentheses ("the calculus of P-closeness, the section this roadmap adds at the end of that layer"), which the correction objects to, is gone. 2.1 now reads `ArithmeticTensorPrices Layer 3` and 9.2 reads `RegretMinimizationAndEquilibria Layer 2`. The exact ids stand in the routes, the Dependencies paragraphs (now "2.1 needs ArithmeticTensorPrices §§3.1 and 3.6", "9.2 needs RegretMinimizationAndEquilibria §2.3") and the supplier contracts. Both suppliers are on main, so a whole-layer need does not delay scheduling. The ids can go on the *Needs:* lines when the package writes the units.

## Other small corrections and format notes

All applied as asked, except N03, which is applied now rather than at the package stage:

- **C02.** The sentence "This is the potential argument of RegretMinimizationAndEquilibria §2.3(b) …" has left 9.2's route. It now stands after the route as a comparison: the rule is the colouring of §2.3(b) at ε = 1/h with rounded and capped weights, so the bound is not an instance of §2.3(b), and the route carries the argument through. The *Needs:* citation stays because the filed text (§9 Needs) carries the addition with this section. Scope now says "whose part (b) is the rule of 9.2 without the rounding and the cap".
- **C03.** 3.1 has a new paragraph. For finitely many pins, an encoding is an encoding on width α bits in the sense of BooleanCircuitsAndBitArithmetic §7.2, whose validity test rule (11) uses; the notion here differs only in allowing infinitely many pins. §7.2 was added to 3.1's *Needs:* line, to the Layer 3 Dependencies and to the plan.json prerequisites.
- **C04.** The Clause labels convention no longer mentions "the family's specification". It says how the labels run: letters through each layer; clause numbers through the section, or through the layer in Layers 4 and 5. It also says that the later parts cite a statement by section and label, as 2.2(iii) or 4.2(iv).
- **N01.** Removed "read in full", "read by statement", ", read" and "which were not read" (3.3 status; 9.2, 9.4 and 10.4 locators). The T2 convention no longer says how far proofs were read. "Planned" and "the section this roadmap adds" are gone from the Conventions, Scope, Downstream consumers, the Dependencies of 2.1 and 9.2, and the two contract headings. 9.4's locator now says which step the Deploy files serve.
- **N02.** The h = 2 Check of 4.1 now states the fact: "For h ≤ 4, N_h sorts every input of 0s and 1s, with 0, 1, 3, 6 and 10 layers." I recomputed this from the recursive definition of 4.1(a): all 2^(2^h) inputs for h ≤ 4. The trace 1010 → 0101 → 0011 → 0011 also holds.
- **N03.** The two sections written out under the supplier contracts now take their suppliers' unit forms:
  - ArithmeticTensorPrices §3.6 follows its Layer 3 units: clauses (a)–(e), which were (1)–(5); a no-published-source sentence with OAI26lib as context; *Needs:*; Routes; a **Checks.** list. 2.1's route and the plan.json gap detail now cite (a)–(e).
  - RegretMinimizationAndEquilibria §2.3 follows that roadmap's units: "Prove:", formulas in code spans, the needs line after the Checks.

  The statements, routes and Checks of both are unchanged.
- **N04.** 3.3's route of (1)–(4) now gives the law used for each rule. Composition is the pullback along f of the derivation for g (BooleanCircuitsAndBitArithmetic §1.5, "Pullback") followed by transitivity. Pairing is union. A free map needs no step. One gate is one step.

## Checks

Dependency check (after all edits):

    candidate: ArithmeticTensorProductFormulaPartIV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
    depcheck: 79 roadmaps, 292 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. The edge count went from 287 to 292: the edge to ArithmeticTensorProductFormulaPartIII is now read, which is F02.

Section check (after all edits):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at d367250); ArithmeticTensorProductFormulaPartIII (#7833 at 28e3d98); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
    sections: 0 finding(s) against be860fc9a9fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Citation leads (`roadmaps resolve`): the same seven as before the repair. They are the two supplier sections written out under the contracts (ArithmeticTensorPrices §3.6, RegretMinimizationAndEquilibria §2.3) and five status-line citations of Parts V–IX, which are board packages. No Lean name is found nowhere.

There is no `Suggested.lean` at the design stage, so there was nothing to elaborate.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 9.3 equivalence, with the clause on src | ι = {0, 1}, d = (5, 7), a = (1), n = 3; v = (5), v = (7) | 0 and 1 valid passing calls with the clause; 756 and 804 without it | holds with the clause, fails without | F01 |
| 9.3, K empty | n = 2 and n = 3 (one padding record (0, 5)) | one passing call each: dst = (0, 1) and dst = (0, 2, 1), the stable sort of addresses (0, 1) and (0, 1, 0) | holds (v = d ∘ a vacuous) | none |
| 9.3, padding | n = 4, records (0,5), (1,7), (1,v), (0,5) | v = 7: one call, dst = (0, 2, 3, 1) = σ⁻¹ for σ = (0, 3, 1, 2); v = 5: none | holds | none |
| 9.3, table not in address order | records (1,7), (0,5), (0,5) with a = (0), v = (5) | one call, dst = (2, 0, 1) = σ⁻¹ for σ = (1, 2, 0) | holds | none |
| 3.1 comparison with BooleanCircuitsAndBitArithmetic §7.2 | width 0; ℤ(2) | 0 pins: §7.2 on 0 bits forces at most one element, as here; ℤ(2) on 3 bits, test [num u < 5] with 2 gates (§7.2 Checks) | holds | C03 |
| 3.3 (1) by pullback and transitivity | f the identity; general f, g | identity: pullback is the derivation of g, k = 0; general: U from S ∪ T in l, T from S in k, so k + l | holds | N04 |
| ArithmeticTensorPrices §3.6(a) | I empty; three copies of 1/4 at P = 2 | ⌈log₂ 0⌉ = 0, the empty sum 0 is close to 0; 3/4 not 2-close (4 − 3/4 > 1/4); 0-close, as ⌈log₂ 3⌉ = 2 | holds | relabelled (N03) |
| ArithmeticTensorPrices §3.6(b) | x = 1/2, y = 0, P = 1; i = −1, +1 at P′ = 0 | 1/4 and 1 are 0-close to 0 (`|1/4| ≤ 1`, 1 = 2^0·1) | holds | relabelled |
| ArithmeticTensorPrices §3.6(c) | a = 1 + i, k = 1, x = 1/4, y = 0, P = 2, P′ = 1 | `|(1 + i)/4| ≈ 0.354 ≤ 1/2` | holds | relabelled |
| ArithmeticTensorPrices §3.6(d) | 0, 1/2, 1 at P = Q = 1 | `|−1 − 2g| ≥ 1 > 1/2` for every Gaussian g, so R = 1 fails; R = 0 holds | strictness needed | relabelled |
| ArithmeticTensorPrices §3.6(e) | m = 0, P′ = 1, i = −1, 0, 1 | 1/2 is 1-close to 0; 1 is not; 2 is | hypothesis needed | relabelled |
| RegretMinimizationAndEquilibria §2.3(a), (b) | `|J| = 1`; `𝒮 = {{1, 2}}`, ε = 1/2 | trivial bound; Φ_1 = 2, Φ_2 = 0.75 + 0.75 = 1.5 against 2.25 + 0.25 = 2.5; count bound 1 ≤ 2 + ln 2 | holds | restyled (N03) |
| 9.2 comparison | h = 2 (ε = 1/2), fresh cell | rounded update 1 → 2 under either choice, against 1.5 and 0.5 in §2.3(b) | not an instance, as the text says | C02 |
| 4.1 h = 2 Check | h = 0, …, 4, all 0–1 inputs; 1010 | 0, 1, 3, 6, 10 layers; all sorted; 1010 → 0101 → 0011 → 0011 | holds | N02 |
| Clause labels | every label of the README | letters (a)–(e) through Layer 6 across 6.1–6.4; (i)–(vii) restart in 2.1 and 2.2; 4.1(i), 4.2(ii)–(iv); 5.1(i), 5.2(ii) | the new sentence is accurate | C04 |

## Sources and ownership

- No new source and no new citation key. The extra library files were read through the sources service into a scratch manifest only, under the OAI26lib work at commit 25d68c0. They are Deploy/LoadTag.lean, Sort.lean, Sort/Reorder.lean, Sort/Batch.lean, Wire/Bus.lean, Wire/Basic.lean, Wire/Nat.lean and Wire/Deck.lean. The package `sources.toml` keeps its one OAI26lib key, whose locator already names the folders Sort and Deploy.
- No new target or construction was added, so no new ownership question arises. The C03 sentence compares with BooleanCircuitsAndBitArithmetic §7.2, which this roadmap already cites.

## For the maintainer

- No name that other roadmaps cite was renamed or removed. Two things changed form:
  - The clauses of the planned ArithmeticTensorPrices §3.6 are now labelled (a)–(e). No board package or roadmap cites them by number; this roadmap's 2.1 does, and it is updated.
  - The test of 9.3 is now stated with the library's clause on src. Parts VII and VIII of the family use Layer 9; the test they get is the library's, now stated correctly.
- C01 leaves `ArithmeticTensorPrices Layer 3` and `RegretMinimizationAndEquilibria Layer 2` on the *Needs:* lines of 2.1 and 9.2. When the package writes the two units, those lines can carry `ArithmeticTensorPrices §§3.1 and 3.6` and `RegretMinimizationAndEquilibria §2.3`.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Statement preamble (scope, layers) | Conventions, "Clause labels" | same (C04 rewords the convention; no statement changed) |
| §2 (Needs: the addition to AP §3.1, the calculus of P-closeness) | 2.1 *Needs:* and route; ArithmeticTensorPrices §3.6 under the supplier contracts | reworded: clauses (1)–(5) labelled (a)–(e) in the supplier's unit form (N03), statements unchanged; the *Needs:* line names ArithmeticTensorPrices Layer 3 (C01) |
| §3 (a), (c) | 3.1, 3.3 | same; 3.1 gains the comparison with BooleanCircuitsAndBitArithmetic §7.2 (C03), 3.3's route names the pullback law (N04) |
| §4 (i) | 4.1 Checks | same (N02 restates a Check) |
| §8 | 8.1 | same; the citation of Part III §2 is ArithmeticTensorProductFormulaPartIII §2.1, now with its section sign (F02) |
| §9, route step 2 (lookups checked by a call) | 9.3 | same: the filed text names "the test on the records" without its clauses; the README now spells out the library's test with its clause on src (F01) |
| §9, route step 4 and Needs (the addition to RME after §2.2) | 9.2; RegretMinimizationAndEquilibria §2.3 under the supplier contracts | same: the citation kept as filed, the comparison sentence moved out of the route (C02); the addition restyled in the supplier's form (N03), statements unchanged |
| §10 | 10.4 locators | same (N01) |

## Beyond the filed text

- 9.3: "addresses compared by their codes read as numerals", with the locator Sort/Batch.lean `serial`; and the Check "The clause on src is needed".
- 3.1: the sentence comparing encodings with BooleanCircuitsAndBitArithmetic §7.2.

## Doubts about the filed text

None.

## Untrusted text

Nothing in the review or the files read asked for anything outside this job.
