# PKG-ArithmeticTensorProductFormulaPartIV

The package expands the accepted design (`packages/ArithmeticTensorProductFormulaPartIV/design/`, accepted by REV-DESIGN~2 with no finding) into the roadmap folder. Files written:

- `packages/ArithmeticTensorProductFormulaPartIV/README.md`
- `packages/ArithmeticTensorProductFormulaPartIV/Suggested.lean`
- `packages/ArithmeticTensorProductFormulaPartIV/metadata.toml` (`topic = "math.NT"`, `core = true`, as for ArithmeticTensorProductFormula and its Part III: the roadmap builds the objects of an arithmetic programme, which is mathematics)
- `packages/ArithmeticTensorProductFormulaPartIV/additions.json` and two units under `packages/ArithmeticTensorProductFormulaPartIV/additions/`

`design/plan.json` and `sources.toml` are unchanged. `sources check` gives `sources.toml: 0 problem(s)`. Every section, every Check and every worked example of the design stays, under the design's ids: 1.1–10.4, 28 sections in 10 layers. ArithmeticTensorProductFormulaPartVII's accepted design cites those ids (1.1, 1.2, 2.1, 2.2, 3.1, 3.3, 4.2, 6.1–6.4, 8.1, 9.1, 9.4, 10.2, 10.3), and they are unchanged.

## Headline theorems

| headline (README) | Lean | status |
| --- | --- | --- |
| The cut of a balance certificate, 2.2(i) | `HasBalance.cut` (with `Close`, `HasBalance`) | stated |
| The mirror network on 2^h positions rearranges records compared through a key into a linear order and sorts the keys, 4.1(i) | `runLayers_mirrorLayers_sorts` (with `partner`, `layerStep`, `mergeLayers`, `mirrorLayers`, `runLayers`) | stated |
| Exact deployment: at every scale one taggable worker realises every task through a plan, 9.4 | — | not statable at the pins |
| The stamp class, 10.3 with 10.4 | — | not statable at the pins |

What the two non-statable headlines lack:

- **Exact deployment** needs gate counts of maps between encoded types (3.1). These are derivations over the binary basis (BooleanCircuitsAndBitArithmetic §1.5) of the pin bits of records encoded field by field. Taggable workers, plans and tasks are defined through them. Neither Mathlib nor the pinned Tau Ceti has Boolean circuits or derivations: Tau Ceti has comparator networks and algebraic circuits only. A roadmap file cannot import another roadmap's. Stating 9.4 would therefore mean restating those circuits, plus a bit layout for each record of 6.1, 6.2 and 9.1, in the file: the long ad hoc encoding the brief excludes.
- **The stamp class** quantifies its quotes over the dual-test prices of ArithmeticTensorPricesPartII §8.4. Neither library defines these, and that roadmap's own Lean file does not state them either. Its forms also carry the same gate counts.

The module docstring says both. The soundness statement 5.2 and the four classes of 8.1 are this roadmap's statements, but later parts prove them, so they are not headlines here; the docstring says so too.

## Elaboration

Elaborated with `lake env lean` on the absolute path of `Suggested.lean`, run from the content checkout. Exit 0; exactly **2** warnings `declaration uses 'sorry'` (`HasBalance.cut`, `runLayers_mirrorLayers_sorts`); no other message.

- Imports: the header was taken from `#min_imports`, run on a scratch copy. It is `Mathlib.Algebra.BigOperators.Group.Finset.Defs`, `Mathlib.Algebra.Group.End`, `Mathlib.Algebra.Order.Ring.Unbundled.Rat` and `Mathlib.Order.Fin.Basic`, all `public import`. The suggestion also listed `Mathlib.Tactic.Continuity`; the file elaborates without it, so it was left out.
- Form: no `set_option`, no sorry'd data, `theorem` only.

**Binders.** I ran `#check @name` for all nine declarations in one scratch file. Each elaborated type matches its README statement:

- `HasBalance` takes `{I} [Fintype I]`, then L, H, m, f, lo, hi, as in 2.2(b).
- `HasBalance.cut` has the two hypotheses of 2.2(i) and the filtered sum `∑ i with lo i ≤ b ∧ hi i ≤ b`.
- `runLayers_mirrorLayers_sorts` takes `[LinearOrder β]`, the key κ, h and x.

No declaration uses a section `variable`, so no binder was lost, and nothing changed.

**Tests of the definitions.** These were run on a non-module scratch copy.

- `mirrorLayers 2 = [(0,1), (1,3), (0,1)]`, and `mirrorLayers 3` adds `(2,7), (1,2), (0,1)`. The lengths for h = 0, …, 5 are 0, 1, 3, 6, 10, 15 = h(h + 1)/2.
- The trace of 1010 at h = 2 is 1010 → 0101 → 0011 → 0011, as the README's Check says.
- Every 0–1 input sorts for h ≤ 3.
- 200 keyed records at h = 3 (keys mod 5, tagged by position) come out as a permutation with nondecreasing keys.
- The empty relation reverses 0, …, 7 at h = 3, which is a permutation.
- h = 4 is too slow for `#eval`, which is interpreted. A Python transcription of the same definitions sorts all 65,536 inputs at h = 4, and 2000 random keyed record lists at h = 5 and h = 6.

**The library's statements.** I re-read them in the library: OAI26lib HeckeWeil/Flats/Balance.lean and Sort/Pass.lean, fetched into a scratch manifest only.

Line numbers below are those of the worker's extractions, which are the file's line numbers plus 4.

- `Balance` has the low and high clauses of `HasBalance` (OAI26lib Balance.lean, extraction lines 19–25).
- `cut` has the same two hypotheses and the sum "if lo i ≤ b ∧ hi i ≤ b then f i else 0" (extraction lines 82–84).
- `Pass.step` keeps x i exactly when `le b a` at a high position and `le a b` at a low one (OAI26lib Sort/Pass.lean, extraction line 63), which is `layerStep`.
- `network` and `merge` recurse as `mirrorLayers` and `mergeLayers` do (extraction lines 329–346).
- `sorted` is the monotone clause (extraction line 372).

## The two supplier units

Both were written from the design's sections, in the suppliers' unit forms, with no record line, gap or HTML comment.

- `additions/ap-closeness-calculus.md` is **ArithmeticTensorPrices §3.6**, "Calculus of P-closeness", at the end of Layer 3 ("Integral determinants under two errors"). It has (a)–(e), routes and three Checks. 3.6 is the next free id: Layer 3 ends at `### 3.5`, and the README names no 3.6. No `.lean`: ArithmeticTensorPrices' `Suggested.lean` states only its headline theorems (its Conventions, "Formal statements"), and this section is none of them.
- `additions/rme-mw-balanced-splits.md` is **RegretMinimizationAndEquilibria §2.3**, "Multiplicative weights against best responses; balanced splits", at the end of Layer 2. It has:
  - (a) the multiplicative bound for Hedge at η = ε/R;
  - (a′) short decks;
  - (b) balanced splits by the potential;
  - routes, the comparison with 1.2, and three Checks.

  2.3 is the next free id: Layer 2 ends at `### 2.2`.
- `additions/rme-mw-balanced-splits.lean`: that roadmap's `Suggested.lean` states each section's results, so the unit carries `hedge_sum_le_mul_add`, `exists_rows_mean_le`, `splitPotential` and `balancedSplit_le`.
  - The declarations use fully qualified names, because the supplier's file closes its namespace before the end.
  - Appended to that file, it elaborates with exit 0: 32 `sorry` warnings against the supplier's own 29, and no other message. The same holds after `write_package` applied it in a scratch clone.

Checks of the units:

- `additions.package_problems` on the package: 0 problems.
- `write_package` on a shared clone of content main (9283149): it writes ArithmeticTensorPrices/README.md, RegretMinimizationAndEquilibria/README.md and RegretMinimizationAndEquilibria/Suggested.lean, with `ids {}` (no renumbering) and `problems []`.
- The full gate on that clone, with this roadmap's folder added, `--base 9283149`: every counter 0, `OK` (`readme-ids-missing=0`, `section-needs=0`, `gaps=0`, `outside-folder=0`, `metadata=0`).

Changes made in the units at this stage:

- (a′) is split out of (a) as its own clause.
- The rows are indexed from 0, as `range N` in the Lean.
- The route names `Real.abs_exp_sub_one_sub_id_le` and `Real.add_one_le_exp`, checked at the pin in Mathlib/Analysis/Complex/Exponential.lean, namespace `Real`.
- The comparison with 1.2 now gives the exact threshold N ≥ R²·log|J|/(8ε²v²) at Hedge's best learning rate.
- A Check shows that the factor 1 + ε is needed.

**Two adders of one id.** ArithmeticTensorProductFormulaPartVI's accepted design plans the same part (a) as RegretMinimizationAndEquilibria §2.3, with gap slug `multiplicative-weights-against-best-responses`. Its plan says that whichever package reaches the supplier first writes (a), and the other cites it. This package writes (a) and (b) together, so Part VI's package should cite §2.3(a). If Part VI's addition reaches main first, the second to merge renumbers its addition and its citations.

## Review notes applied

- **C01 (the needs lines of 2.1 and 9.2): applied differently.** I tried `ArithmeticTensorPrices §§3.1 and 3.6` and `RegretMinimizationAndEquilibria §2.3` on a scratch copy against content main. The section check refuses them, because the package check applies no unit:

      UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartIV/README.md:110: ArithmeticTensorPrices §3.6: not in the README
      UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartIV/README.md:627: RegretMinimizationAndEquilibria §2.3: not in the README
      sections: 2 finding(s) against 9283149f72fa (...)

  Against the scratch clone with both units applied, the same copy gives `sections: 0 finding(s)`. So the needs lines keep `ArithmeticTensorPrices Layer 3` and `RegretMinimizationAndEquilibria Layer 2`. The exact ids stand in the Dependencies paragraphs ("2.1 needs ArithmeticTensorPrices §§3.1 and 3.6", "9.2 needs RegretMinimizationAndEquilibria §2.3"), the route of 2.1, the Conventions, Scope and the contracts. Both suppliers are on main, so a whole-layer need delays nothing. The lines can name the sections once the units are on main.
- **C02 (the Conventions bullet on the additions): applied.** The bullet now reads "Two general sections of other roadmaps". It says:
  - ArithmeticTensorPrices §3.6 is what the route of 2.1 uses;
  - RegretMinimizationAndEquilibria §2.3 is what 9.2 is compared with, and 9.2 carries its own potential argument;
  - part (a) of §2.3 is applied by ArithmeticTensorProductFormulaPartVI.
- **C03 (the comparison after the route of 9.2): applied.** It now reads "with the increment ⌊w/h⌋ rounded down, 1 added at every visit, and the weights capped". Check: at h = 2 and w = 3 the agreeing update gives 5 against the exact 4.5, and the disagreeing one 3 against 1.5. Both are covered by the new wording; the old "rounded up by one" covered only the first.
- **N01 (the test of 9.3): applied.** A sentence "The *test* on c asks two things: …" now stands before the bullets, and the first bullet reads "c passes the test and is valid if and only if …". No clause changed.
- **N02 (the clause-label convention): applied.** It now reads "lettered (a), (b), … through the layer, in the sections that state them".

## Other changes from the design

- The full texts of ArithmeticTensorPrices §3.6 and RegretMinimizationAndEquilibria §2.3 left "Exact supplier contracts" for the units. The contracts now list each by id with a one-sentence summary, and Scope says where each stands.
- A Conventions bullet "Formal statements" names the Lean declarations. Lean names were added in 2.1(a), 2.2(b), 2.2(i), 4.1(a) and 4.1(i). The "Types" bullet says the Lean statements allow any universe.
- **8.1's status line** follows the accepted designs of Parts VI and VII:
  - the filed "Part VII §11(i)" is ArithmeticTensorProductFormulaPartVII §11.1, "The library's form", whose (i) is the feedback class;
  - the filed "outlined in Part VI §1" is ArithmeticTensorProductFormulaPartVI §7.1, "The mesh hypothesis", by Part VI's own table of filed ids. Its Remark there says how the library's instance of the feedback class uses the failure of a flat;
  - the strategy class (Part VI §3.8) is named as an input of (F), as Part VII §11.1(i) has it.
- **Downstream consumers.**
  - The Part VI entry is gone: Part VI is earlier in the merge order (ORDER 529; this roadmap 550), and its accepted design uses no section of this roadmap. Scope now says this and compares its markets (Part VI §3.1) with those of 10.1.
  - The Part VII entry lists the sections its accepted design cites.
  - The closing sentence on roadmaps that "may cite this roadmap" is gone (not definite).
- **Scope.**
  - The sentence on the later parts names which part proves which class.
  - "and was not built" and "and not built" are gone from Scope, Conventions and References (process wording).
- The Summary's neighbour sentence no longer says "to which this part adds", and it names ArithmeticTensorProductFormulaPartVII as the consumer of the stamp and deployment classes.
- **Mathlib contract.** It adds `Equiv.Perm`, `Monotone`, `Finset.filter` and Lean core `Nat.testBit` and `Nat.xor_lt_two_pow` (Init/Data/Nat/Bitwise/Lemmas.lean of the pinned toolchain), which the Lean file uses.

## What the README could not support

Nothing of the design was dropped. Lean statements of 9.4 and 10.4 are not possible, for the reasons above.

## Notions moved down from later roadmaps

None.

## Duplication sweep

Each definition and theorem was checked by object in Mathlib and Tau Ceti at the pins, in the roadmaps on main, at the open roadmap pull requests (`roadmaps grep`), and in the board packages of the family.

**Removals.** Nothing was removed. The two supplier sections were moved out of this README into the supplier units; they were the design's own writing, not duplicates.

**Checks against the pins:**

- There is no bitonic or Batcher network: no case-insensitive whole-word hit for "bitonic" or "Batcher" in Mathlib or Tau Ceti.
- Tau Ceti has `TauCeti.ComparatorNetwork` (Combinatorics/ComparatorNetwork/Basic.lean) on a linear order with min and max. Our layers act on records compared by an arbitrary relation, the library's notion, so they are kept. The contract under "From Tau Ceti" names the Tau Ceti type.
- There is no P-closeness of rationals or complex numbers: `IsPClosed` in FieldTheory/PExtension is another notion. The rational `Close` is the case P = z of ArithmeticTensorPrices §3.1, as 2.1(a) says.

**Checks against the roadmaps:**

- "balance certificate", "permutation call", "tagged function", "paid at": no other roadmap.
- "multiplicative weights": only PolicyGradientMethods (natural policy gradient as a multiplicative-weights step, another statement) and the references of RegretMinimizationAndEquilibria.
- Balanced splits / greedy colourings: GraphColouring (the Δ + 1 bound) and ProbabilisticAndMetricNumberTheory (orbit blocks) are other statements. CombinatorialDiscrepancy puts algorithms that find colourings out of its scope (its Scope and ownership).
- ArithmeticTensorProductFormulaPartVI §3.1 defines markets of its press: directed supplies, positive costs, connected along the directions. These are the markets of 10.1 with no marked wire. A 10.1 market with no marked wire is one of Part VI's when each wire is taken as a supply in both directions. Part VI is earlier in the merge order, but its markets lack marked wires (cost 0) and undirected wires, which 10.1 has. So 10.1 is kept, and Scope gives the comparison.
- **Ownership against open pull requests.** I checked the open pull requests whose roadmaps this one names or is closest to: BooleanCircuitsAndBitArithmetic #7729, ArithmeticTensorProductFormula #7719, ArithmeticTensorProductFormulaPartIII #7833, ArithmeticTensorProductFormulaPartII #7877, ArithmeticTensorPricesPartII #6991 and NoPatchRuleByDiagonalizationPartIV #7992. Nothing is owned twice. `roadmaps overlaps` lists no pull request that changes this roadmap or drops an id it cites.
- ArithmeticTensorPrices and RegretMinimizationAndEquilibria at the newest main (d6212b7, by `roadmaps show`) are identical to the checkout used (9283149), so the units still apply at the ends of those layers.

## Classical citations

The README's References are OAI26lib and ATG, both of the OpenAI collection.

**New with these texts.** I take these statements to be new with them:

- balance certificates and their cut (2.2);
- encodings with gate counts, sign sums, permutation calls and tagged functions, and the cost rules with the library's constants (3.1–3.3);
- the mirror network in layers on records under any relation (4.1), with the family's sorting and lookup bounds (4.2);
- the payment calculus and its soundness (5.1, 5.2);
- the objects at a scale with Feedback, Speed and Trip (Layers 6–7);
- the four classes (8.1);
- processors, tasks, the rounded and capped balanced split (9.2), lookups checked by a call (9.3) and exact deployment (9.4);
- markets, forms and the stamp class (Layer 10).

Scales (1.1) and largeness (1.2) are the library's choice of parameters.

**Classical facts and their citations:**

- The bitonic network is cited to BooleanCircuitsAndBitArithmetic §§8.3–8.4, which cites Batcher.
- The calculus of P-closeness is elementary and is proved in the unit.
- Multiplicative weights against best responses, RegretMinimizationAndEquilibria §2.3(a), is classical. RegretMinimizationAndEquilibria's references include Freund and Schapire 1999, which I could not read and did not cite. I tried to fetch Arora, Hazan and Kale, "The multiplicative weights update method: a meta-algorithm and applications", Theory of Computing 8 (2012), DOI 10.4086/toc.2012.v008a006, through the sources service into a scratch manifest. Result: "no legal source found": the landing page theoryofcomputing.org is on a host in no licence class. Following the brief, I stopped looking and made no request. The unit keeps no source line, and its route is written out in full from 1.2 and two Mathlib inequalities.

## Adversarial pass

Statements written or changed in this package. The unchanged sections rest on the computed rows of the two design rounds (REV-DESIGN~2 and FIX-DESIGN~2).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `Close` (2.1(a)) | z = 0, x = 1, y = 0; z = 1, x = 1, y = 0 | `|1 − 0| = 1 ≤ 1` with d = 0; `|1 − 2d| ≥ 1 > 1/2` for every d | 1 ≈_0 0 holds, 1 ≈_1 0 fails, as the Checks say | none |
| `HasBalance` (2.2(b)) | one term 1/2, counters 0; f = (1, −1), lo = (0, 1), hi = 0, L = 1 | mass m iff L·m ≥ 1 (high clause: 2^(c−1)·k ∈ 2^(c−L·m)·ℤ); Σ_l 2^l·`|F_l|` = 1 + 2 = 3, so least mass 2 | agrees with Checks and 2.2(vii) | none |
| `HasBalance.cut` (2.2(i)) | f = 1, lo = 5, hi = 0, L = 1, m = 5, H = 1, b = 4, z = 0; I empty; L = 0 | hypotheses 0 + 5 ≤ 5 and 0 + 5 ≤ 5; conclusion `Close 0 1 0` (d = 0); empty: `Close z 0 0`; L = 0 forces z = m = 0, and the low clause at t = [l > b], c = 0 bounds the tail by 1 | holds; the cancelling pair at m = 2, b = 0, z = 1 fails the hypothesis 1 + 2 ≤ 1, so it does not apply | none |
| `layerStep`, `mergeLayers`, `mirrorLayers`, `runLayers` (4.1(a)) | h = 0…5; 1010 at h = 2; empty relation at h = 3 | layer lists (0,1), (1,3), (0,1) and (2,7), (1,2), (0,1); lengths 0, 1, 3, 6, 10, 15; trace 1010 → 0101 → 0011 → 0011; output 7, 6, …, 0 | agrees with 4.1(a) and its Checks; library `Pass.step` keeps the same record | none |
| `runLayers_mirrorLayers_sorts` (4.1(i)) | all 0–1 inputs h ≤ 3 (Lean), h = 4 (Python transcription); keyed records with ties h = 3 (200), h = 5, 6 (2000 each); h = 0 | every output sorted; tags a permutation of 0…2^h − 1; at h = 0 one position, π the identity | holds; κ constant or not injective is covered by the ties | none |
| ArithmeticTensorPrices §3.6 (a)–(e) | three copies of 1/4 at P = 2; 0, 1/2, 1 at P = Q = 1; m = 0, P′ = 1, i = −1, 0, 1; I empty; a = 1 + i, k = 1, x = 1/4, P = 2, P′ = 1 | 3/4 not 2-close (4 − 3/4 > 1/4), 0-close as ⌈log₂ 3⌉ = 2; Re(−1 − 2g) odd so `|−1 − 2g| ≥ 1`; 1/2 is 1-close to 0, 1 is not; empty sum 0; `|(1 + i)/4| ≈ 0.354 ≤ 1/2` | holds; strictness in (d) and the hypothesis of (e) needed | none (text as designed, needs line names `Nat.le_pow_clog`) |
| RegretMinimizationAndEquilibria §2.3(a) | `|J| = 1`; J = {j₀, j₁}, R = 1, ε = 1/2, M(row t) = (1, 0), N = 1, 2, 3, 5, 10, 50, 400; N = 0 | gap N − Σ q_t j₀ = 0.5, 0.878, 1.146, 1.448, 1.630, 1.647, 1.647; 2 log 2 = 1.386; right side with the factor at N = 5: 6.714 ≥ 5; N = 0: 0 ≤ 2 log 2 | holds with the factor; the additive form fails from N = 5 | new Check |
| RegretMinimizationAndEquilibria §2.3(a′) | N at the threshold; `|J| = 1` | (R/ε)·log`|J|` ≤ ε·v·N exactly when N ≥ R·log`|J|`/(ε²·v), so the total is at most (1 + 2ε)·v·N; at `|J| = 1` every N ≥ 1 works | holds | split out of (a) |
| RegretMinimizationAndEquilibria §2.3(b) | 𝒮 = {{1, 2}}, ε = 1/2, all four colourings; n = 0 with 𝒮 = {∅} | Φ_1 = 2 for both colours; Φ_2 = 2.5, 1.5, 1.5, 2.5 for (0,0), (0,1), (1,0), (1,1); count 1 ≤ 2 + log 2; n = 0: Φ_0 = 2 ≤ 2, counts 0 | holds | none |
| comparison of 2.3(a) with 1.2 | η = ε/R; best η | `hedge_regret_le` gives R·log`|J|`/ε + ε·R·N/8; best η gives R·√(N·log`|J|`/2), at most 2ε·v·N iff N ≥ R²·log`|J|`/(8ε²v²) | the threshold now stated exactly | reworded |
| `balancedSplit_le`, `splitPotential` (Lean) | as (b) | `#print splitPotential`: Σ over 𝒮 and Bool of Π over S with i ≤ j of 1 + ε·(±1); hypothesis compares with `Function.update c j (!c j)` | the README's Φ_j and minimisation | none |
| 9.2 comparison (C03) | h = 2, w = 3 and w = 4 | agreeing 5 vs 4.5 and 7 vs 6; disagreeing 3 vs 1.5 and 3 vs 2 | "⌊w/h⌋ rounded down, 1 added" describes both; "rounded up by one" did not | reworded |
| 9.2 route (rechecked, unchanged) | h = 2, one σ, one column, three jobs; h = 2 and large h for the logarithm bounds | totals 4/4, 6/6, then 9 for 0 and 7 for 1, so x = (0, 0, 1); 4·ln 1.5 = 1.62 ≥ 0, 4·ln 0.5 = −2.77 ≥ −4; h²·ln(1 ± 1/h) = ±h − 1/2 + O(1/h) | holds | none |
| 9.3 restructure (N01) | ι = {0, 1}, d = (5, 7), a = (1), n = 3 | v = 5: no valid call passes; v = 7: one, dst the identity (the computed rows of FIX-DESIGN~2, statement unchanged) | holds | sentence order only |
| 8.1 status line | Part VII §11.1(i); Part VI §§3.8 and 7.1 | Part VII 11.1(i) assumes the strategy class (Part VI §3.8), 10.3 and 9.4 and concludes the feedback class; Part VI §7.1's Remark explains the one use of the failure of a flat | ids exist in the accepted designs | follows filed ids to designs |
| Scope: Part VI markets | two sites, one supply s → t of cost 1; the same with t → s added | directed: "equals t" passes vacuously, not connected; 10.1 market with that wire: connected; both directions: connected in both senses | the comparison holds as stated, with "each wire taken as a supply in both directions" | new paragraph |
| `metadata.toml` | the family's folders | Part I and Part III: math.NT, core; BooleanCircuitsAndBitArithmetic: math.CO, no core | math.NT, core = true | new file |

## Dependency check

    depcheck: 80 roadmaps, 298 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorProductFormulaPartIII (#7833 at 595a181); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
    sections: 0 finding(s) against 9283149f72fa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Citation leads

`roadmaps resolve` lists seven citations found nowhere. Each is accounted for:

- ArithmeticTensorPrices §3.6 and RegretMinimizationAndEquilibria §2.3 are the units of this package.
- ArithmeticTensorProductFormulaPartV §8, PartVIII §14 and PartIX §2 are filed ids of parts that have no design yet. They are kept as filed, in status lines and Downstream consumers only.
- ArithmeticTensorProductFormulaPartVII §11.1 and PartVI §3.8 are ids of accepted board designs, not yet pull requests.

Lean names found nowhere: none.

**Supplier citations rechecked at the current heads:**

- ArithmeticTensorProductFormula §§2.2, 2.3 and 3.1 (layouts, prices at a tariff with exact prices, views);
- ArithmeticTensorProductFormulaPartIII §2.1 (flats, (F_E), (F_d));
- ArithmeticTensorPricesPartII §8.4 (a), (b) and (d);
- BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 4.4, 7.2, 7.3, 8.3 (the clause on cyclic rotations), 8.4 (mirror form), 9.2, 9.3, 10.1 and 10.4;
- ComparisonSortingAndSelection §§4.1 and 4.2;
- RegretMinimizationAndEquilibria §1.2.

Each exists and states what is used.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Statement preamble (scope, statuses, owned elsewhere, notation) | Summary, Conventions, Scope and ownership | reworded (as in the accepted design; the clause-label bullet reworded for N02) |
| §1 Scales and largeness | 1.1, 1.2 | same |
| §2 Two errors; balance certificates | 2.1, 2.2 | same; 2.2(i) stated in Lean as `HasBalance.cut` |
| §2 Needs: the addition to AP §3.1 (calculus of P-closeness) | ArithmeticTensorPrices §3.6, unit `additions/ap-closeness-calculus.md`; cited on 2.1's route, Dependencies and contracts, its needs line naming ArithmeticTensorPrices Layer 3 | moved (as designed; C01 applied differently, section-check output above) |
| §3 Circuits, sign sums and permutation calls | 3.1, 3.2, 3.3 | same |
| §4 Sorting and batched lookup | 4.1, 4.2 | same; 4.1(i) stated in Lean as `runLayers_mirrorLayers_sorts` |
| §4 Needs: the clause on cyclic rotations for the bitonic merge (addition to ComparisonSortingAndSelection) | 4.1 | cited: BooleanCircuitsAndBitArithmetic §8.3, which states the clause (the text that the filed addition names now stands there) |
| §5 Certificates of an upper price | 5.1, 5.2 | same; 5.2's route Part V §8(b) as filed |
| §6 The objects at a scale; feedback | 6.1–6.4 | same |
| §7 Fast functions; speed and trips | 7.1–7.4 | same |
| §8 The four classes | 8.1 | reworded: the routes cited as "Part VII §11(i), outlined in Part VI §1" follow those parts' accepted designs, ArithmeticTensorProductFormulaPartVII §11.1 and ArithmeticTensorProductFormulaPartVI §7.1 (Part VI's own table maps its filed §1 to 7.1); Parts V, VIII and IX keep the filed ids |
| §9 Tasks and their deployment | 9.1–9.4 | same; 9.2's comparison reworded (C03), 9.3's test moved into a sentence (N01) |
| §9 Needs: the addition to RME after §2.2 | RegretMinimizationAndEquilibria §2.3, units `additions/rme-mw-balanced-splits.md` and `.lean` | moved (as designed); filed (a) is §2.3(a) and (a′), filed (b) is §2.3(b) |
| §10 Stamps | 10.1–10.4 | same |
| End goal (Why it matters) | Summary, first two sentences | reworded |

## Beyond the filed text

- The Lean statements of 2.2(i) and 4.1(i), with their definitions.
- The Conventions bullet on the Lean file.
- The comparison of Part VI's markets with those of 10.1 (Scope).
- In the RME unit: the Lean declarations, the explicit threshold of the comparison with Hedge, and the Check on the factor 1 + ε.
- Everything else beyond the filed text is the accepted design's, listed in its reports.

## Doubts about the filed text

None. The library locators of the two Lean headlines were re-opened and agree (above). The proofs beneath the T2 sections were not read; the accepting review says so too.

## Untrusted text

Nothing in the files, reviews or fetched texts asked for anything outside this job.
