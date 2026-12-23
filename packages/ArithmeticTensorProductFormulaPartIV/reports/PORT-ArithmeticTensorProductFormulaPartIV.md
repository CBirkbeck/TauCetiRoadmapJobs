# PORT-ArithmeticTensorProductFormulaPartIV

- **Branch:** `roadmap/arithmetic-tensor-product-formula-part-iv`
- **Head commit:** `20ddbb386`, "ArithmeticTensorProductFormulaPartIV: roadmap (README, Suggested.lean, metadata)". It sits on `373038fdb`, the worker's supplier additions.
- **Files:** `TauCetiRoadmap/ArithmeticTensorProductFormulaPartIV/README.md`, `Suggested.lean` and `metadata.toml`. Nothing outside the folder was changed by this commit.

## Checks

**Build.** `lake build TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV.Suggested`:

    Build completed successfully (1490 jobs).

There are **2 warnings**, both `declaration uses 'sorry'`: line 72 (`HasBalance.cut`) and line 119 (`runLayers_mirrorLayers_sorts`). There is no other message.

**Gate:**

    gate ArithmeticTensorProductFormulaPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

**Dependency check:**

    depcheck: 84 roadmaps, 336 edges, 0 problem(s)

There is no UPWARD, CYCLE or moved line.

**Section check:**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
    sections: 0 finding(s) against b7ac6c7e4d6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Elaborated signatures.** I appended `#check @TauCetiRoadmap.ArithmeticTensorProductFormulaPartIV.<name>` for all nine declarations to a temporary copy of the file and built it once. Then I restored the file byte for byte (checked with `cmp`) and rebuilt it.

- `Close : ℕ → ℚ → ℚ → Prop`.
- `HasBalance` takes `{I} [Fintype I]` and then L, H, m, f, lo, hi.
- `HasBalance.cut` takes the certificate, `z + m ≤ L * (b + 1)` and `z + L * m ≤ H * (b + 1)`. It concludes `Close z (∑ i, f i) (∑ i with lo i ≤ b ∧ hi i ≤ b, f i)`.
- `runLayers_mirrorLayers_sorts` takes `[LinearOrder β] (κ : R → β) (h) (x)` and concludes the permutation clause and the monotone clause.

Each type matches its README statement: 2.1(a), 2.2(b), 2.2(i), 4.1(a) and 4.1(i). The file has no `variable`, so no binder was lost. Nothing changed.

## Draft pull request body

ArithmeticTensorProductFormulaPartIV serves three results that the OpenAI collection's formal assemblies reach from named inputs:

- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

The chain to them runs through ArithmeticTensorProductFormulaPartIII, whose arithmetic statements are derived from a flat (a dual-test price over ℚ on ℝ^k whose wire pseudometric is the Euclidean distance) and enter the proof of order ≤ rank. Flats in every dimension come from an induction on k, assembled in ArithmeticTensorProductFormulaPartIX.

This part is the specification layer of that induction. It defines:

- scales and the order in which their parameters grow;
- closeness of rationals and balance certificates, which control the two tails of an exact sum;
- gate counts of maps between encoded types, sign sums, permutation calls and tagged functions;
- the mirror bitonic network in layers, with the family's bounds for stable sorting and batched lookup;
- paid functions, which bound exact prices from above;
- at each scale, the workers, plans, prepared networks and fast functions behind the predicates Feedback, Speed and Trip;
- the four classes of the induction. Parts V, VII, VIII and IX prove them, and the parts between cite the statements given here.

It proves four headline theorems:

- the cut of a balance certificate;
- the mirror network sorts records compared through any key into a linear order;
- exact deployment: at every scale one taggable worker realises every task through a plan;
- the stamp class, which gives sound forms for every request against dual-test prices.

The last two are the deployment and stamp inputs of the feedback class. The supplier commit adds two general sections to roadmaps on main:

- the calculus of P-closeness (sums, shifts, Gaussian coefficients, transitivity, far terms), as ArithmeticTensorPrices §3.6. Closeness of rationals is its rational case.
- balanced splits by multiplicative weights, as RegretMinimizationAndEquilibria §2.3. The rounded and capped split of 9.2 is compared with it.

## Roadmaps this one depends on that are still pull requests

- BooleanCircuitsAndBitArithmetic: needed by §§3.1, 3.3, 4.1, 4.2, 6.4 (its Check), 9.3, 9.4 and 10.4.
- ArithmeticTensorProductFormula: needed by §§5.1 and 5.2 (and the Conventions).
- ArithmeticTensorProductFormulaPartIII: needed by §8.1.
- ArithmeticTensorPricesPartII: needed by §§10.1 and 10.4.

The section check reads all four at their open heads; see above. Each of the four is earlier in the merge order: 550, 524, 527 and 522, against 552 for this roadmap.

ArithmeticTensorPrices, ComparisonSortingAndSelection and RegretMinimizationAndEquilibria are on main.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already met the Lean form, and it is carried byte for byte. It has:

- one module docstring, which names 9.4 and 10.3/10.4 as not statable at the pins and says why: no Boolean circuits or derivations in Mathlib or Tau Ceti, and no dual-test prices;
- the headline statements 2.2(i) and 4.1(i), with the seven simple definitions they need;
- four Mathlib imports, `module` / `public import` as on main;
- no `set_option`, no sorry'd data and no example.

Exact deployment and the stamp class are not statable at the pins. I confirmed this:

- grep finds no Boolean-circuit or derivation development at the pinned Tau Ceti (which has `TauCeti.ComparatorNetwork` and algebraic circuits) or Mathlib;
- no dual-test price is defined in either library;
- there is no whole-word `bitonic` or `Batcher` in either library.

## Supplier replacements and duplication removals

No target was removed. The duplication sweep, by object, covered roadmaps on main, the open roadmap pull requests (`roadmaps grep`) and the board packages of the family. It searched for:

- balance certificates, permutation calls, tagged functions, sign sums, paid functions, taggable workers, unlanings, prepared networks, fast functions;
- the return rail, forward fill, batched lookup, the mirror form, balanced splits, z-closeness;
- wire templates, mark allowances, sound forms, and the feedback, speed, deployment and stamp classes;
- scales of a dimension and exact deployment.

Results:

- The only family objects found elsewhere are those the README already cites:
  - BooleanCircuitsAndBitArithmetic: circuits, codes, bitonic networks, stable sorting, batched lookup.
  - ArithmeticTensorPrices: P-closeness and its calculus.
  - RegretMinimizationAndEquilibria §2.3.
  - ArithmeticTensorProductFormulaPartVI: its markets §3.1, compared in Scope. Its Scope names this roadmap as the owner of scales, Feedback, the classes, deployment, markets, requests and quotes.
- NoPatchRuleByDiagonalizationPartV §1.1 is the directed bitonic list on Booleans/linear orders. 4.1 is the mirror form on records under any relation. Both cite BooleanCircuitsAndBitArithmetic §8.4 for the sorting theorem, and Scope compares them.
- Other hits are other objects:
  - "feedback class" in LinearSystemsAndControl;
  - "sign sum" in TypeCotype, RandomSums and RepresentationTheory (Rademacher sums);
  - "paid at" in BinomialToBlackScholes and RiemannHypothesisForDirichletLFunctions;
  - "large scales" in ShortGRH, HyperbolicDynamicsAndThermodynamicFormalism and RiemannHypothesisForDirichletLFunctions.

**Contract correction.** RegretMinimizationAndEquilibria §1.2 (Hedge) had a contract entry, but no section here uses it. It is a leftover of the part (a) that the last fix moved to ArithmeticTensorProductFormulaPartVI.

- I deleted the entry under "From TauCetiRoadmap.RegretMinimizationAndEquilibria".
- In Scope's list, the entry now reads: "balanced splits by multiplicative weights: RegretMinimizationAndEquilibria §2.3". A sentence says that roadmap also states Hedge (its §1.2) and, in the section ArithmeticTensorProductFormulaPartVI adds, multiplicative weights against best responses, and that no section here uses them. The filed citation of RME §1.2 therefore stays, as a citation.

**Ownership against board packages: ArithmeticTensorProductFormulaPartVIII.** Its accepted design (packages/ArithmeticTensorProductFormulaPartVIII/design/README.md, Layer 0, §§0.1–0.6, 0.8, 0.9) restates objects of this roadmap:

- scales and largeness;
- closeness of rationals;
- balance certificates;
- encodings, gate counts, sign sums and calls;
- paid functions;
- workers, partitions and the return rail;
- fast forms, Speed and the statement of the speed class;
- markets, quotes, forms and the stamp class.

Its Scope says it owns them as "the first part of the family in the merge order whose statements use them". Each section names this roadmap as the "planned home". Its design report (DESIGN-…PartVIII, item 1 and the paragraph after its table) says that if Part IV's design is accepted first, the intake can re-point those sections to Part IV.

The merge order lists PartVIII at 551 and this roadmap at 552. I keep this roadmap as the owner, for four reasons:

- both filings make Part IV the specification of the induction;
- PartVIII itself names Part IV as the home;
- this roadmap needs nothing of PartVIII (depcheck: 0 problems), so placing it before PartVIII creates no cycle;
- this roadmap states what PartVIII leaves to it: the cost rules 3.3, the sorting bounds of 4.2, Trip, deployment and the proof of the stamp class.

Re-pointing Layers 1–3, 5–7 and 10 here to a design that is not on main or in a pull request would be a re-plan. The section check would also refuse it. See "Unresolved" for what the maintainer has to decide.

## Changes made at the port (README)

All are pure edits of the accepted text. No id, layer or Lean name changed.

1. **Summary** (line 3), rewritten so that its first two sentences give the end goal and the chain:
   - first sentence: the three results and their roadmaps;
   - second sentence: modular prices as a hypothesis; ArithmeticTensorProductFormulaPartIII's arithmetic statements from a flat entering order ≤ rank; flats on ℝ^k from the induction assembled in ArithmeticTensorProductFormulaPartIX; this roadmap stating its objects and four classes, proved in Parts V, VII, VIII and IX.

   No claim was added: each clause is in the package's Summary, its 8.1 status line or its Scope.
2. **Fourth headline** (line 11). It now lists every clause of soundness: total, balance, locality, widths and mark, price, gates. The old wording put a colon before three of the seven clauses, as if they were the definition.
3. **Neighbours paragraph** (line 13), reduced to the five supplier roadmaps, one clause each, plus one sentence on ArithmeticTensorProductFormulaPartVII as the consumer of the deployment and stamp classes. The RegretMinimizationAndEquilibria comparison stays in Conventions, 9.2 and Scope.
4. **Conventions, statuses** (line 23):
   - "which comes after this roadmap in the build order" is deleted. It is false for ArithmeticTensorProductFormulaPartVIII, which the merge order lists before this roadmap.
   - "the parts between" becomes "the other parts of the family".
   - The numbering sentence now says that PartV and PartIX are cited in the numbering of their filed statements, and PartVI, PartVII and PartVIII by the sections of their own texts.
5. **2.1 needs line** (review C03): "ArithmeticTensorPrices Layer 3" becomes "ArithmeticTensorPrices §§3.1 and 3.6". The unit §3.6 is now in the supplier on this branch, and the section check resolves it: 0 findings.
6. **8.1 status and the PartVIII consumer entry.** "ArithmeticTensorProductFormulaPartVIII §14(c)" becomes "§14.2(c)". This follows the text to the id PartVIII's accepted design gives it; its Conventions, "Clause labels", say: "their '§14(c)' is 14.2(c) here". 14.2(c) is the speed class there.
7. **Scope list and the RME contract:** as described above.

Review remarks:

- **C01** (the shared id RegretMinimizationAndEquilibria §2.3): settled by the last fix, which reduced the unit to balanced splits. Only the id 2.3 is still shared (see Unresolved).
- **C02** was already applied in the package: 9.2 needs only `Real.log`.
- **C04** is moot: the unit no longer has a part (a′).
- **N01:** the 6.4 Dependencies sentence already says its Check needs BooleanCircuitsAndBitArithmetic §5.3. The offset code reaches 6.4 through 6.1 and 3.1. No edit.
- **N02** concerns ArithmeticTensorPrices' reference entry, which is outside this folder (see Unresolved).

## Unresolved

- **Shared id RegretMinimizationAndEquilibria §2.3.** This branch adds "Balanced splits by multiplicative weights" as §2.3. The open roadmap pull request for ArithmeticTensorProductFormulaPartVI adds "Multiplicative weights against best responses" under the same id. The second to merge renumbers its addition and its citations. This README cites §2.3 in:
  - the Conventions ("Two general sections");
  - 9.2;
  - Scope;
  - the RME contract.

  PartVI's section is cited by title only, so it cannot be misdirected.
- **ArithmeticTensorProductFormulaPartVIII restates objects of this roadmap.** See above. The maintainer should decide whether to:
  - move this roadmap before PartVIII in the merge order (it needs nothing of PartVIII), and
  - have PartVIII's Layer 0 cite this roadmap's sections (1.1, 1.2, 2.1, 2.2, 3.1, 3.2, 5.1, 6.1, 7.1–7.3, 8.1 and 10.1–10.3) instead of restating them.

  Until then, two texts on the board state the same objects. The port edits no other roadmap's folder.
- **Review N02** (outside the folder). The new ArithmeticTensorPrices §3.6 cites OAI26lib HeckeWeil/Flats/Near.lean. The OAI26lib entry in that roadmap's References lists other folders only. The fix is a sentence appended at the end of that entry, naming the folder lean/OAI/NumberTheory/HeckeWeil/Flats. The supplier-addition rule allows it; the port does not edit other folders.
- **Citation leads** that stay. `roadmaps resolve` lists five:
  - ArithmeticTensorPrices §3.6 is this branch's addition, and the resolver reads main.
  - ArithmeticTensorProductFormulaPartV §8 and PartIX §2 are filed ids of parts with no text.
  - PartVII §11.1 and PartVIII §14.2 are ids of accepted board designs.

  All of them stand in status lines, Conventions, Downstream consumers and Scope, never on a needs line.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Statement preamble (scope, statuses, owned elsewhere, notation) | Summary, Conventions, Scope and ownership | reworded. The status convention no longer says the proving parts come after this one in the build order: for Part VIII it is false at the merge order. The filed "Owned elsewhere" citation "RME §§1.2, 2.2" is carried as Scope's sentence on Hedge (§1.2). §2.2 was named only as the place after which the addition goes, and the addition is §2.3. |
| §1 Scales and largeness | 1.1, 1.2 | same |
| §2 Two errors; balance certificates | 2.1, 2.2 | same. 2.2(i) is stated in Lean as `HasBalance.cut`. The 2.1 needs line now names ArithmeticTensorPrices §§3.1 and 3.6. |
| §2 Needs: the addition to AP §3.1 (calculus of P-closeness) | ArithmeticTensorPrices §3.6, applied on this branch; cited on 2.1's needs line, route and Dependencies, in Conventions, Scope and contracts | moved (as designed). Its (4) is written with u for z, as in 2.1(v). |
| §3 Circuits, sign sums and permutation calls | 3.1, 3.2, 3.3 | same. The status T2 of 3.3 is kept, with routes beside it. |
| §4 Sorting and batched lookup | 4.1, 4.2 | same. 4.1(i) is stated in Lean as `runLayers_mirrorLayers_sorts`. |
| §4 Needs: the clause on cyclic rotations (addition to ComparisonSortingAndSelection) | 4.1 | cited: BooleanCircuitsAndBitArithmetic §8.3, where the text of that addition now stands. It states the clause for every linear order, as filed. |
| §5 Certificates of an upper price | 5.1, 5.2 | same. 5.2's route is ArithmeticTensorProductFormulaPartV §8(b), as filed. |
| §6 The objects at a scale; feedback | 6.1–6.4 | same (needs lines name §1.1) |
| §7 Fast functions; speed and trips | 7.1–7.4 | same |
| §8 The four classes | 8.1 | reworded: routes follow the parts' texts. "Part VII §11(i)" is ArithmeticTensorProductFormulaPartVII §11.1. "Outlined in Part VI §1" is ArithmeticTensorProductFormulaPartVI §7.1, by Part VI's own table; at its open head §7.1 is "The mesh hypothesis", whose Remark is that outline. "Part VIII §14(c)" is ArithmeticTensorProductFormulaPartVIII §14.2(c), by Part VIII's Clause-labels convention (changed at this port). Part V §10 and Part IX §1 keep the filed ids. |
| §9 Tasks and their deployment | 9.1–9.4 | same |
| §9 Needs: the addition to RME after §2.2, part (b) balanced splits | RegretMinimizationAndEquilibria §2.3, applied on this branch; compared in 9.2 | moved |
| §9 Needs: the addition to RME, part (a) multiplicative weights against best responses | Scope | cited: the section on multiplicative weights against best responses that ArithmeticTensorProductFormulaPartVI adds at the end of RegretMinimizationAndEquilibria Layer 2. It states the filed bound for every payoff sequence in [0, R], of which the filed rows M(i_t, ·) are a case, and the rows for every N with R·ln|J| ≤ ε²·v·N (the filed corollary for N ≥ 1). |
| §10 Stamps | 10.1–10.4 | same |
| End goal (Why it matters) | Summary, first two sentences | reworded (this port): the three results with their roadmaps, then the chain through ArithmeticTensorProductFormulaPartIII and ArithmeticTensorProductFormulaPartIX |

## Beyond the filed text

- The Lean statements of 2.2(i) and 4.1(i), with their definitions, and the Conventions bullet on the Lean file.
- The comparison of Part VI's markets with those of 10.1 (Scope).
- The added clauses of the fourth headline in the Summary. All are clauses of 10.3(e) as filed.
- In the RegretMinimizationAndEquilibria unit, the sentence describing the weight of each pair (S, b).
- Everything else beyond the filed text is the accepted design's and package's, listed in their reports.

## Doubts about the filed text

None that change a statement.

**Plain slip, recorded and not acted on.** The filed route of §1(ii) chooses "M ≥ max(k, 2g)". The README's route uses M ≥ max(k, g), which suffices: q = H/p^20 needs S ≥ 2M, and that already follows from S ≥ g³·M. Statement (ii) is unchanged.

I did not open the library files behind the T2 steps. The status stays as filed.

## Adversarial pass

These rows recompute this port's changes and the headlines. They also include representative rows from each layer, so that the port does not rest only on earlier rounds. The computations were made in a scratch Python transcription of the Lean definitions and the rules.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 free values determine the rest | derived inequalities; exponent of P/q/T | 2^23 = 8388608 ≥ 23⁵ = 6436343; dH − 20·dp = 10S² − 20MS ≥ 0 iff S ≥ 2M, true as S ≥ dS ≥ g³M; exponent h + 10020·dp − 4S − 10S² − S⁴ > 0 as h ≥ g·S⁴ | true | none |
| 1.2 (ii) and the order Check | k = 0; Q = [R0 ≥ M²] with a bound B | no scale of dimension 0, so Large_0(false); for M > max(B, g, k), R0 = g·M ≥ B and g·M < M² | true; (ii) needs k ≥ 1 | none |
| 2.1 (ii), (v), Checks (`Close`) | 3 copies of 1/4 at z = 2; 0, 1/2, 1 at z = 1; 2^z + 2^(−z) at z = 3 | `Close 2 (1/4) 0` true, `Close 2 (3/4) 0` false, `Close 0 (3/4) 0` true; `Close 1 0 (1/2)` and `Close 1 (1/2) 1` true, `Close 1 0 1` false, `Close 0 0 1` true; `Close 3 (8 + 1/8) 0` true | Checks agree; strictness in (v) needed | needs line → §§3.1 and 3.6 |
| 2.1(a) against ArithmeticTensorPrices §3.1 | rational x, y | x − y = 2^z·g + e with g Gaussian: real parts give d = Re g, \|Re e\| ≤ 2^(−z) | the third bullet gives equivalence | none |
| 2.2(i) cut (headline) | t(l) = [l > b] at c = −(z + m); t(l, u) = [l ≤ b < u] at c = z + L·m; L = 0; H = 0; f = 1, lo = 5, L = 1 | admissible as L·l ≥ L(b + 1) ≥ z + m and H·u ≥ z + L·m for l, u > b; low tail ≤ 2^(−z), middle part ∈ 2^z·ℤ; L = 0 forces z = m = 0; m ≥ 5, b = 4, z = 0: `Close 0 1 0` true, `Close 1 1 0` false | true | none |
| 2.2(vii) and the Check on weights | f = (1, −1), lo = (0, 1), L = 1 | Σ_l 2^l·\|F_l\| = 3 so least mass 2; at mass 0 the cut at b = 0, z = 1 would give 0 ≈_1 1, false | the wrong model (bound on \|Σ f\| alone) is excluded | none |
| 2.2 Remark (tables) | certificate → table; table → certificate | \|F_l\| ≤ 2^(m − L·l) = 2^(−(L·l − m)); F_(l,u) ∈ 2^(H·u − L·m)·ℤ; back: Σ_l 2^(L·l)·\|F_l\| ≤ \|R\|·2^m ≤ 2^(m + ⌈log₂\|R\|⌉) | both directions hold | none |
| 3.2 Checks | n = w = 1; constants 2, 1/2 | 4 triples, 2 valid = 1!·2^1; 2 = Σ over one guess of +1 | true | none |
| 3.3 Checks (6), (7) | signs (0, −1), (−1, −1); x = 3, y = 5, n = 3 | flags 0 ⇒ code (0, 0); (1, 1)·(1, 1) ⇒ (1, 0) = +1; borrow 1, truncated 0, mod 8 = 6 | true | none |
| 4.1(i) mirror network (headline) | Lean definitions transcribed: all 0–1 inputs h ≤ 4; 300 keyed records with ties for each h = 1…6; empty relation at h = 3; 1010 at h = 2 | layer counts 0, 1, 3, 6, 10, 15, 21 = h(h + 1)/2 ≤ h² (h ≥ 1; h = 0 gives 0); all sorted; 0 failures of the permutation or monotone clause; empty relation gives 7, …, 0, a permutation; trace 1010 → 0101 → 0011 → 0011 | true | none |
| 4.1 layerStep consistency | a layer (b, m) with bit b of m equal to 1 | i and i ⊕ m have opposite bit b, and both positions decide on r(x_low, x_high), so the step is a permutation; masks of `mirrorLayers h` are 2^j and 2^(j+1) − 1 < 2^h, each with its bit set | the permutation clause holds for any relation | none |
| 4.2 Checks | keys (1, 0, 1); fill; lookup | σ = (1, 0, 2), data (b, a, c); (1, 2, 0) monotone, not stable; fill (–, a, a, b, b); lookup (y, x, y) | true | none |
| 4.2(ii) count | §9.2 of BooleanCircuitsAndBitArithmetic at the head | (k + 1) + 2w + 4h + 2 + 4(1 + w + h + w_β) = k + 7 + 6w + 8h + 4w_β ≤ 8(1 + h + k + w + w_β); S = h(h + 1)2^h/4 ≤ n(1 + h)²/2 | below C_sort | none |
| 5.1 Checks; 5.2 ceiling | negative cost through each rule; \|Y\| = 3, 4 | (mul) a + b < 0 forces a factor 0, (place) r·a < 0 iff a < 0; 2·ln 2 = 1.3863 against ln 3 = 1.0986; 2·ln 2 = ln 4 | true | none |
| 6.3, 6.4 Checks | H/q; a network with flags [j ≥ 10rE]; zero rows | H/q = 2^(20·dp); every j < 10rE has all flags 0, so coeff = 0 and g ∈ 2^(10rE)·ℤ; pin is an injection of a nonempty set into rows × slices, so n ≥ 1 and the empty product of the zero-row case cannot occur | true | none |
| 7.3 Check | w ≡ 1, a = b = 0, ℓ ≡ 1, d = 0 | f(y) = 2^0·Π 1 = 1 = Π_t w; d = 0 paid by (zero); a return rail on 2^E letters costs 2k·E (7.2) | true | none |
| 7.4 Check | n = E and n = E − E/r^900 | 2k·n − (2k·E − E/r^500) = E/r^500 − 2k(E − n) ≥ (E/r^900)(r^400 − 2k) > 0 | true | none |
| 8.1 meeting; status ids | k ≥ 2 with (F_k) and not (F_(k+1)); k = 0; PartVIII 14.2(c) | Large_k of F, S, F ⇒ (S ⇒ T), not T give Large_k(false), contradicted by 1.2(ii); Large_0(false) holds; PartVIII 14.2(c) is "for k ≥ 2, if (F_(k+1)) fails, Speed holds at all large scales of dimension k, given the box class", the speed class | true; the id follows the text | §14(c) → §14.2(c) |
| 9.2 rule, bound and Checks | h = 2, one σ, one column, three jobs; 2000 random runs with h ∈ {2, 3, 4} under 2·\|Σ\|·(\|C\| + n) < 2^(10h); logarithm bounds | totals (4, 4), (6, 6), (9, 7), x = (0, 0, 1), final weights 3 and 4; fresh cell 1 → 2 either way, 4 → 7 or 3; 0 violations of 2h·wins ≤ (h + 2)·visits + 10h³; h²·ln(1 + 1/h) = 1.622, 2.589, 3.570 against h − 2 = 0, 1, 2, and h²·ln(1 − 1/h) = −2.773, −3.649, −4.603 against −4, −5, −6 | true | none |
| 9.3 Checks | ι = {0, 1}, d = (5, 7), a = (1), v = 5 and 7 | v = 5: records (1, 7) and (1, 5) share an address, so every valid call fails; v = 7: the order (0, 1, 2) is forced, so dst = id | true | none |
| 9.4 step 4 at a scale | 2·m_in, T·n_pg + 1, C_t | each ≤ 2^(2h), so 2·\|Σ\|·(\|C\| + C_t) ≤ 2^(4h+1) < 2^(10h) | the hypothesis of 9.2 holds | none |
| 10.3 Check (stamp class headline) | D empty, μ = 0; code length for \|A\| ≤ 5, w, b < 40 | ticket 1 = ask; mass 0 with one term 1; bits ≤ (\|A\| + 3)(1 + w + b) in all 8000 cases; 2 gates per bit ≤ hw(w, b, B) for B ≥ 2\|A\| + 6 | sound | Summary lists all clauses |
| 10.4 Check | paid wires a–b (1), b–c (2) | d_p(a, c) ≤ w_p(a, c) ≤ d_p(b, a) + d_p(b, c) ≤ 3 by ArithmeticTensorPricesPartII §8.4(a) | true | none |
| Summary, second sentence | the parts named | 8.1 status: (F) PartVII, (S) PartVIII, (D) PartIX, (B) PartV; Scope: the induction is PartIX's | every clause is in the package | rewritten |
| Hedge contract | every use of RME §1.2 in the README | none outside Scope and the contract | the contract entry was unused | entry deleted, Scope sentence reworded |
| ArithmeticTensorPrices §3.6 and RME §2.3 (the supplier commit) | the Checks there | 3/4 not 2-close, 0-close; Φ_1 = 2, 2; after c_1 = 0, Φ_2 = 2.5 (c_2 = 0) or 1.5 (c_2 = 1) | as stated there | none |

## Supplier citations checked at the heads

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | ArithmeticTensorPrices §§3.1, 3.6 | main, and this branch for §3.6 | yes | third bullet of 3.1; (a)–(e) of 3.6 |
| 3.1 | BooleanCircuitsAndBitArithmetic §§1.5, 4.3, 7.2, 7.3 | open head | yes | derivations on any set of situations; offset code; validity tests; option code |
| 3.3 | BooleanCircuitsAndBitArithmetic §§1.1, 1.2, 1.4, 1.5, 5.1–5.3, 6.1, 6.2, 7.2, 7.3 | open head | yes | 5n − 3, 5n − 3, 4n − 3; ab + (b − 1)(5a − 3); 8n² + 5n − 1 |
| 4.1 | BooleanCircuitsAndBitArithmetic §§8.3, 8.4; ComparisonSortingAndSelection §§4.1, 4.2 | open head; main | yes | 8.3 sorts every bitonic input over every linear order; 8.4 has the mirror form and both forms sort |
| 4.2 | BooleanCircuitsAndBitArithmetic §§1.2, 7.3, 8.4, 9.2, 9.3, 10.1 | open head | yes | S·(k + 2w_k + 4h + 2 + 4(L + w_d)); S·(8L + 4w_d − 3); Z₁ + Z₂ + 3w(M + Q) |
| 5.1, 5.2 | ArithmeticTensorProductFormula §§2.2, 2.3, 3.1 | open head | yes | layouts; exact prices and the wire ‖a − b‖·ln q; views with push-forward and pull-back |
| 6.4 (Check) | BooleanCircuitsAndBitArithmetic §5.3 | open head | yes | comparison count |
| 8.1 | ArithmeticTensorProductFormulaPartIII §2.1 | open head | yes | flats, (F_E), (F_d) |
| 9.3, 9.4 | BooleanCircuitsAndBitArithmetic §10.4 | open head | yes | its bullet "Without the tag" |
| 10.1, 10.4 | ArithmeticTensorPricesPartII §8.4 | open head | yes | (a) d_p(g_i, g_j) ≤ w_p(g) ≤ Σ_i d_p(a, g_i); (b) separation |
| 10.4 | ArithmeticTensorPrices §1.3; BooleanCircuitsAndBitArithmetic §4.4 | main; open head | yes | (a) sup-norm transference; (i) signed digits |

Mathlib, Lean core and Tau Ceti names were checked at the pins, in `.lake/packages` of this worktree and the pinned toolchain:

- `Nat.clog`, `Nat.le_pow_clog` (Data/Nat/Log.lean);
- `Tuple.sort`, `Tuple.eq_sort_iff` (Data/Fin/Tuple/Sort.lean);
- `IsStable` (Order/Monotone/Defs.lean:116);
- `SignType` (Basic/Sign/Defs.lean);
- `Filter.Eventually.and`, `Filter.Eventually.mono` (Order/Filter/Basic.lean);
- `EuclideanSpace` (Analysis/InnerProductSpace/PiL2.lean:113);
- `GaussianInt` (NumberTheory/Zsqrtd/GaussianInt.lean);
- Lean core `Nat.xor_lt_two_pow` (Init/Data/Nat/Bitwise/Lemmas.lean:692);
- `TauCeti.ComparatorNetwork` (TauCeti/Combinatorics/ComparatorNetwork/Basic.lean:57).

## metadata.toml

`topic = "math.NT"` and `core = true`, as for ArithmeticTensorPrices on main. The roadmap builds the objects of a number-theoretic programme: closeness, certificates, circuits and sorting networks, and prices. That is core mathematics.

## Untrusted text

Nothing in the files, reviews, sibling roadmaps or design texts asked for anything outside this job.


Pull request: #8033 (roadmap/arithmetic-tensor-product-formula-part-iv at 20ddbb3)
