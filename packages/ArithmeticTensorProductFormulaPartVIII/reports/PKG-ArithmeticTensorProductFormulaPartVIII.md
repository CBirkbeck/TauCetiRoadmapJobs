# PKG-ArithmeticTensorProductFormulaPartVIII

The package expands the design accepted at REV-DESIGN~2 (0 findings), with that review's three small corrections and two format notes applied. The deliverables:

- `packages/ArithmeticTensorProductFormulaPartVIII/README.md`: 15 layers and 38 sections, as in the design.
- `Suggested.lean`: states no theorem; the docstring names the four headlines and what each lacks.
- `metadata.toml`: `math.CO`, core.
- `sources.toml`.
- `additions.json`: 12 records, one for each `gaps` entry of the plan. Nine are this roadmap's own sections 0.1–0.9. Three are supplier units, under `additions/`, each with its declarations: ExpanderGraphsPartII §2.1 and §3.3, and ChernoffBoundsForBoundedSums §5.3.

The plan is unchanged.

## Headline theorems

| headline | README | Lean |
| --- | --- | --- |
| Colour pairing: for finite I and encoded C with finitely many pins, a colour-matching permutation whose action on payloads of every encoded α with finitely many pins costs 2^(10^6)·(1 + #C)^8·(1 + #I)·(1 + width C + width α + ⌈log₂ #I⌉) gates | 4.1, 6.3(d) | not statable at the pins. It needs circuits over B₂ on encoded sets (BooleanCircuitsAndBitArithmetic §§1.1 and 1.5, and the encodings of its §§7.2–7.3 and of 0.4). Neither pinned library has a Boolean circuit with a gate count; I searched for `BoolCircuit`, `BooleanCircuit` and `gateCount`. |
| Exact radix reduction: validity of a call of arity 2^(Dd) and width w as a signed guess-and-check sum of products of validities of ⌊2^20·D·2^(Dd)/2^d⌋ calls of arity 2^d and width 4w | 7.1, 7.5(e) | not statable: it needs the same circuits and the guess spaces of the Conventions |
| Speed at a scale: Φ(D_M) ≤ r0 and Boxed(c) give Speed(c) | 14.1(a) | not statable. It needs views of finite sets on ℝ^k (ArithmeticTensorProductFormula §3.1, an open pull request), on which Paid (0.5) is built. It also needs the circuits above, for fast forms and taggable workers, and catalyst boxes (8.2). |
| The speed class, in every positive dimension | 14.2(c), (e) | not statable. Besides the above, its hypothesis "not (F_(k+1))" needs dual-test prices over ℚ (ArithmeticTensorPricesPartII §8.4) and flats (ArithmeticTensorProductFormulaPartIII §2.1); the pinned Tau Ceti has no tensor or dual-test price (searched). The stamp and orientation classes are stated on the same prices. |

The carriers above are owned by other roadmaps, and their modules cannot be imported. Restating them here would mean a long encoding of BooleanCircuitsAndBitArithmetic's circuit library and of ArithmeticTensorProductFormula's views, which the brief excludes. The family's Part VII package is in the same position and also states nothing.

The file is `module`, one import (`Mathlib.Analysis.InnerProductSpace.PiL2`, needed for ℝ^k once the headlines can be stated), the docstring, and an empty namespace. With no declaration in it, the `#check @name` comparison applies only to the supplier declarations (below).

## Elaboration

- `Suggested.lean`: `lake env lean` from the content checkout prints nothing and exits 0. That is 0 `sorry` warnings and no other message.
- Supplier declarations. Each unit's `.lean` was appended after the final `end` of a scratch copy of the supplier's `Suggested.lean` at main d6212b7. The worker's own `additions.write_package` was then run on a scratch clone of content, and the two supplier files it wrote were elaborated.
  - `TauCetiRoadmap/ExpanderGraphsPartII/Suggested.lean`: 12 `sorry` warnings (8 on main, plus 4 new: `card_nonuniqueCore_le`, `iterate_nonuniqueCore_eq_empty`, `injOn_of_peel`, `unbalanced_bipartite_expanders_exist`). No error, no other message.
  - `TauCetiRoadmap/ChernoffBoundsForBoundedSums/Suggested.lean`: 14 `sorry` warnings (12 on main, plus 2 new: `mgf_sum_sub_le_sampleWithoutReplacement`, `exists_perm_forall_mul_sum_sub_le`). No error, no other message.
- `#check @name` for the 9 new declarations, in the same scratch copies. Each elaborated type was compared with its unit, and every binder the unit states is present: the expansion, size, positivity and 2r/3 hypotheses; `Nonempty κ`, `MeasurableSpace κ`, `MeasurableSingletonClass κ` and the embedding `ι ↪ κ`; `Nonempty I` and `#K ≤ e^v`. One change came out of this comparison: the hypothesis `0 < A` of `card_nonuniqueCore_le` was dropped, since the inequality holds for every real A, and the unit's definition of expansion now takes any real A.
- One-tactic probe. Each of the six new theorems fails under `simp`, `aesop` and `norm_num` alone.
- Library names opened at the pins with `#check`:
  - `Filter.atTop`, `Filter.Eventually`;
  - `Nat.clog`, `Nat.le_pow_clog`, `Nat.card`, `Nat.choose_le_pow_div`;
  - `SignType`, `EuclideanSpace`, `Equiv.Perm`;
  - `Real.exp`, `Real.one_sub_le_exp_neg`;
  - `Tuple.sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort`;
  - `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `ProbabilityTheory.iIndepFun.mgf_sum`, `ProbabilityTheory.iIndepFun_pi`;
  - `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`, `TauCeti.Probability.sampleWithoutReplacement`, `TauCeti.Probability.sampleWithReplacement_eq_samplePopulation_uniformOn`, `TauCeti.Probability.pi_empiricalMeasureOfFintype_eq_map_uniformOn`;
  - `Finset.all_card_le_biUnion_card_iff_exists_injective`.

  The check file elaborates with no error. The object file of `TauCeti.Probability.Exchangeability.PermutedPopulation` was missing and was built first with `lake build` of that module.

## Review notes applied (REV-DESIGN~2)

- **C01.** The Summary's fourth headline is now "The speed class, in every positive dimension", stated for k ≥ 1, with the clause "the speed class itself is the case k ≥ 2".
- **C02.** Check-only needs:
  - 0.6: "§0.5 (for the Check only)";
  - 8.2: "§2.1 (for the first Check only)";
  - 14.2: "ArithmeticTensorPricesPartII §8.4 (for the Check and the remark after the statement only)".

  Each comes with a matching sentence in its Dependencies paragraph, own ids in a sentence of their own.
- **C03.** The Summary's colour pairing now quantifies "for every encoded payload set α with finitely many pins".
- **N01.** "ArithmeticTensorProductFormula §3.1, §2.2, §3.2" now carry the section sign in the Conventions and in 0.5.
- **N02.** "parts of the family filed with this one" now reads "the other parts planned for the family".

## Other corrections, and what changed from the design

- **Summary.**
  - The first two sentences now name the end goal (the three results, with their roadmaps) and the chain to it: ArithmeticTensorProductFormulaPartIX (flats in every dimension), then ArithmeticTensorProductFormulaPartIII (arithmetic statements from a flat).
  - Speed at a scale defines D_M inline. It now quantifies "for every partition and every taggable worker": the design's "paid … on the socket view of every partition" could be read as one remainder for all partitions, while 14.1(a) chooses the fast form and the remainder for each partition.
- **Downstream consumers.**
  - ArithmeticTensorProductFormulaPartVI is removed from the consumers of Layer 0. It stands before this roadmap in the merge order (line 530 against 551), and its accepted design states that it uses no circuit. It defines its own markets (its §3.1) and none of the objects of Layer 0.
  - The bullet on EG2/CB readers is removed: it named consumers of those roadmaps, not of this one.
  - The bullet on the later parts now says they "work with" Layer 0 rather than "are planned to use" it.
- **Supplier units.** The three units move out of `## Exact supplier contracts` into `additions/`. The contracts list what this roadmap assumes of ExpanderGraphsPartII §§2.1 and 3.3 and of ChernoffBoundsForBoundedSums §5.3.
  - Routes, Status lines and Dependencies cite them as `<Supplier> §<id>`.
  - Needs lines keep the title form "ExpanderGraphsPartII Layer 2 (its section on unique neighbours and peeling, which this roadmap adds)". The package lane's section check applies no addition, so the id form would be UNRESOLVED there.
  - The Scope moves them to "Left to other roadmaps".
- **5.1(b).** The route now says how the fan is a multigraph of ExpanderGraphsPartII §2.1: after enumerations of I and J, its expansion 13 up to size sparse(I) is the fan condition, and next(a) = S′.
- **Conventions.** A bullet "Formal statements" says why `Suggested.lean` states nothing. The clause-label bullet names the two clauses beyond the family's numbering, 7.2(b⁺) and 14.2(e).
- **Scope.** Hoeffding's lemma is no longer cited under "Already in the library": it enters only inside ChernoffBoundsForBoundedSums §5.3.
- **`sources.toml`.** "10.1" is dropped from the `cited_for` of OAI26lib, since 10.1 has no library locator. Nothing else changed: no unit cites a source.
- **ExpanderGraphsPartII §2.1, clause (1)** is stated more generally than in the design. The double count |N(S)| + |N(S′)| ≤ r·#S needs no expansion, and is stated for every S. The consequence is A·#S′ ≤ (r − A)·#S, which equals the filed form #S′ ≤ ((r − A)/A)·#S for A > 0. Clause (2) now says A > 0 explicitly (with A ≥ 2r/3). At r = 0 and A = 0 the expansion is empty and S′ = S never shrinks.
- **ChernoffBoundsForBoundedSums §5.3** follows the supplier's form: a `**Target**` line with Lean names, "(Proved here.)", `**Route.**`, `*Needs:*` and `**Checks.**`.
  - The needs line cites 5.1 and the Tau Ceti declarations of the route directly, where the design wrote "5.1; 5.2". The route of (1) uses 5.2 only for the independence with replacement, which is `pi_empiricalMeasureOfFintype_eq_map_uniformOn`.
  - A third Check (some permutation, not every one) gives the 7.2 witness in the supplier's terms.

## Supplier additions

Each placement was checked with the worker's `additions.package_problems` (empty list) and applied with `additions.write_package` on a scratch clone of content main d6212b7. Each id is the next free one, and neither supplier README mentions 2.1, 3.3 or 5.3 anywhere. No board package and no open pull request adds to these two roadmaps or changes them (`roadmaps overlaps` for each: none).

| slug | supplier, layer | id | declarations |
| --- | --- | --- | --- |
| unique-neighbours-and-peeling | ExpanderGraphsPartII, Layer 2: Vertex Expansion Theory (a layer with no unit; placed after its opening bullets) | 2.1 | `leftNeighbours`, `IsLeftExpander`, `nonuniqueCore`, `card_nonuniqueCore_le`, `iterate_nonuniqueCore_eq_empty`, `injOn_of_peel` |
| unbalanced-random-bipartite-expanders | ExpanderGraphsPartII, Layer 3: Random regular graphs are good expanders (after 3.2) | 3.3 | `unbalanced_bipartite_expanders_exist` (self-contained: it restates expansion inline, so it elaborates without 2.1's file) |
| sub-gaussian-sampling-without-replacement | ChernoffBoundsForBoundedSums, Layer 5: sampling without replacement (after 5.2) | 5.3 | `mgf_sum_sub_le_sampleWithoutReplacement`, `exists_perm_forall_mul_sum_sub_le` |

All declarations are fully qualified, since the worker appends them after the file's final `end`. They use no `open` and need no new import. The nine own-section records carry this roadmap's name, Layer 0 and ids 0.1–0.9, with the headings' titles.

The worker's section check (`check_sections.py --base d6212b7`), run on the scratch clone with the units applied and the open heads written in, gives the same result for each roadmap: "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors".
- **ExpanderGraphsPartII** passes, so the needs line "Layers 1 and 2" of 2.1 makes no self-cycle.
- **ChernoffBoundsForBoundedSums** passes.
- **This roadmap** passes.

ChernoffBoundsForBoundedSums is complete in Tau Ceti (its STATUS.md marks every layer done), but it is an active roadmap under `TauCetiRoadmap/`, not under `Completed/`, so the addition goes to it.

## Duplication sweep and ownership

**Removals.** No statement of the design was deleted for duplication; the edits above remove text, not statements. I checked by object:
- **Pinned libraries.** Neither Mathlib nor Tau Ceti has permutation calls, guess-and-check sums, Boolean circuits, views on ℝ^k, paid certificates, scales, balance certificates, dual-test prices, unique-neighbour peeling, unbalanced random bipartite expanders, or a sub-Gaussian bound without replacement.
  - Tau Ceti `PopulationSampling` (Basic, Discrepancy, Finite, …) has the laws and total-variation bounds, not this bound.
  - Hall's theorem (`Finset.all_card_le_biUnion_card_iff_exists_injective`) gives a saturating matching under expansion A ≥ 1. ExpanderGraphsPartII §2.1 states something different: the peeling rounds, their number, and the injectivity of the peeled choice, which 5.2 uses with an explicit circuit.
- **Main and the open pull requests.** I searched with `roadmaps grep` for "unique neighbour", "lossless", "unbalanced … expander", "left-regular bipartite" and "without replacement" together with Hoeffding, Gaussian or permutation. The only hit is a remark in ExpanderWalksAndCodes, at its head of #3017, on what spectral bounds cannot certify; it states nothing.
- **Citations.** Every cited supplier section resolves at main d6212b7 or at the heads the section check names: BooleanCircuitsAndBitArithmetic 9cb6560, ArithmeticTensorProductFormula f8019b2, ArithmeticTensorPricesPartII 571f6d5, ArithmeticTensorProductFormulaPartIII 23a8442. These are the same heads REV-DESIGN~2 read; I reopened §§1.1, 1.5, 9.1 and 9.2 of BooleanCircuitsAndBitArithmetic and the headings of the others.

**Board packages.** Ownership was checked against the open pull requests and the board packages.
- **ArithmeticTensorProductFormulaPartIV** has an accepted design (b66f2a152) and an accepted package (REV-PKG on this board). It states scales and largeness (1.1–1.2), closeness and balance (2.1–2.2), encodings, sign sums, calls and Tagged (3.1–3.2), paid functions (5.1), pages and taggable workers (6.1), fast functions and the socket and rail views (7.1–7.2), the four classes (8.1) and stamps (10.1–10.3). Those are the objects of this roadmap's Layer 0, with the same definitions (spot-checked: 1.1 against 0.1, 2.1 against 0.2). Part IV lists this roadmap as a consumer.
  - In the merge order Part IV stands after this roadmap (552 against 551), and it is not among the roadmaps this one may consume. So under the brief's rule on later suppliers the notions stay here (moved down), as the accepted design has them.
  - Two owners of one object remain. This is the maintainers' decision, named in their section below. Nothing in this package can settle it.
- **ArithmeticTensorProductFormulaPartVI** (accepted design, before this roadmap) defines markets with positive costs and directed connectivity (its §3.1). 0.9's markets allow marked wires of cost 0 and ask undirected connectivity through the positive-cost wires. These are different objects, so nothing was cited and nothing deleted.

## Notions moved down

Layer 0 (0.1–0.9) states the objects whose filed citations name ArithmeticTensorProductFormulaPartIV (Notation, §§1–3, 5–7, 8(S), 10) and ArithmeticTensorProductFormulaPartV (§§1(b), 1(vi), 2(e), 7(b), 7(iii)). Part IV is later in the merge order, and Part V is not in it. The relation of 0.2 is cited from ArithmeticTensorPrices §3.1, and flats from ArithmeticTensorProductFormulaPartIII §2.1. This is unchanged from the design: records `specification-*` in `additions.json`.

## What the README could not support

Nothing of the design was dropped. The Lean headlines are not statable (above). Statements of status T2 rest on the library's routes, cited as text at commit 25d68c0.

## Adversarial pass

The table covers the statements written or changed in this package. "#X" is the number of elements of X. The rows of the design's statements carried unchanged are in REV-DESIGN~2, with computed values.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, colour pairing (C03) | α the naturals by binary digits (infinitely many pins); C = {0, 1}, #I = 3, α a bit | infinite pins: width α = 0 by 0.4, and 4.1(ii) asserts nothing; finite case: c_pair = 2^(10^6)·3^8·4·(1 + 1 + 1 + 2) = 2^(10^6)·131 220 | the Summary now carries the hypothesis of 4.1(ii) | C03 |
| Summary, radix reduction | D = d = 2^(10^9), w = 2^(10^9)·D·d = 2^(3·10^9) | w^(10^6) = 2^(3·10^15) ≤ 2^d = 2^(2^(10^9)); calls ⌊2^20·D·2^(Dd)/2^d⌋ = N_D(n, b) at n = 2^(Dd), b = 2^d | agrees with 7.1 | none |
| Summary, speed at a scale | k = 1, M = 10^18: D = 2^(10^22 − 1); two partitions π, π′ | 14.1(a) gives (f, d) for each π; the socket views of π and π′ see a chunk at different poles, so one remainder for both is not what is proved | quantifier order corrected | reworded |
| Summary, the speed class (C01) | k = 1; k = 2 | k = 1: hypothesis false by (F_2), statement empty; k = 2: the class of 0.8 | heading and clause match 0.8 and 14.2(e) | C01 |
| 0.6, 8.2, 14.2 Check-only needs (C02) | the three Checks | 0.6: ret on A = {0, 1} paid at 2·⌈log₂ 2⌉ = 2 by (wires) of 0.5; 8.2: 2.1(e) at distance 2M′ per bit, k axes, 2M′·k·capacity; 14.2: (F_2) from ArithmeticTensorPricesPartII §8.4(d) | each cited section is earlier (0.5 < 0.6; 2.1 < 8.2; ArithmeticTensorPricesPartII before this roadmap), so there is no cycle; section check 0 | C02 |
| 5.1(b) as ExpanderGraphsPartII §2.1 | fan f : I × [16] → J; one vertex i with edges at y1 (twice) and y2 (14 times) | private edge (i, ℓ) means E(i, ℓ) receives one edge of a × [16], i.e. a unique neighbour; so next(a) = S′. (r − A)/A = 3/13, 2·(3/13) = 6/13 ≤ 1. For a = {i}: y1 receives 2, y2 receives 14, no unique neighbour, so i ∈ next(a), and the fan condition 2 ≥ 13 fails as it must | agrees | reworded |
| ExpanderGraphsPartII §2.1 (1), double count | r = 2, S = {i}, both edges at y; r = 3, edges y1, y1, y2; S = {0, 1}, r = 2, all four edges on {y0, y1}; r = 1 | 1 + 1 = 2 ≤ 2 (equality); N = {y1, y2}, S′ = ∅, 2 + 0 ≤ 3; 2 + 2 = 4 ≤ 4; N = {y}, S′ = ∅, 1 ≤ 1 | holds with no expansion hypothesis | stated for every S |
| ExpanderGraphsPartII §2.1 (1), A·#S′ ≤ (r − A)·#S | r = 2, A = 1, S = {i} as above; A = −1; A > r | 1·1 ≤ 1·1; −#S′ ≤ 3·#S; expansion forces S = ∅ when #S ≤ K, 0 ≤ 0 | holds for every real A | `0 < A` dropped from Lean |
| ExpanderGraphsPartII §2.1 (2), termination | r = 3, A = 2, #S = 1 and 2; r = 2, A = 1 (A < 2r/3); r = 0, A = 0 | one vertex with 2 distinct images among 3 edges has a unique neighbour: S′ = ∅ after 1 = ⌊log₂ 1⌋ + 1 round; #S = 2: #S_1 ≤ 1, #S_2 ≤ 1/2, so 0 after 2 rounds; A = r/2: the stall of the second Check; A = 0: S′ = S forever | A > 0 and A ≥ 2r/3 both needed | A > 0 written out |
| ExpanderGraphsPartII §2.1 (2), injectivity | S = {0, 1}, r = 3, edges 0: y0, y1, y1 and 1: y2, y1, y1 | y1 receives 4, y0 and y2 one each; both vertices peel in round 0, with picks y0 and y2, distinct; picks towards y1 would collide, and the hypothesis "count = 1" excludes them | holds | none |
| ExpanderGraphsPartII §3.3 | n = K = 1, m = 16, r = 4, A = 2; the general term; A = r − 2 at m = n | 4e³ = 80.34 ≤ 256/3 = 85.33; union bound 0.314, true 2^(−12); bracket e^(1+A)·A^(r−A)·n·s^(r−A−1)/m^(r−A); AK < m from (AK)^(r−A) ≤ A^(r−A)·n·K^(r−A−1); hypothesis gives K ≤ n/(3e^(r−1)(r − 2)²), e.g. r = 10: n/(3·8103·64) = n/1 555 776 against n/(e³·10^4) = n/200 855 | holds; differs from 3.1 | none |
| ChernoffBoundsForBoundedSums §5.3 (1) | population (1, 0), one draw, t = 1 and 2; ι of the size of κ; ι empty | cosh(1/2) = 1.1276 ≤ e^(1/8) = 1.1331; cosh 1 = 1.5431 ≤ e^(1/2) = 1.6487; constant sum, 1 ≤ e^(...); empty sample, mgf of 0 is 1 ≤ e^0 = 1 | holds, with equality at the empty sample | none |
| ChernoffBoundsForBoundedSums §5.3 (2) | I = {0, 1}, x = indicator of {0}, z = {0}, v = 0, t = 1, a = 0, b = 1; K empty; t = 0 with K nonempty | identity 1/2 > 1/4, transposition −1/2 ≤ 1/4; K empty: every σ; t = 0: 0 ≤ v, and #K ≥ 1 ≤ e^v forces v ≥ 0 | holds; some σ, not every σ | third Check added |
| ChernoffBoundsForBoundedSums §5.3 route (1) | centred coordinate y − μ with y in [a, b] | Hoeffding's lemma: proxy ((b − a)/2)², so E exp(t(y − μ)) ≤ exp(t²(b − a)²/8); the product of #ι factors gives exp(t²·#ι·(b − a)²/8) | agrees | needs line cites the Tau Ceti lemmas instead of 5.2 |
| Conventions, Formal statements | grep of the pins | no `BoolCircuit`, `BooleanCircuit` or `gateCount`; "dual test" occurs only in unrelated analysis files; no view structure on points | claim holds at the pins | added |
| Downstream consumers, Part VI removed | ORDER lines; Part VI design Summary and Scope | Part VI at 530 < 551; it states that it uses no circuit and leaves scales, stamps and the classes to Part IV | Part VI is no consumer | removed |

## Dependency check

```text
depcheck: 82 roadmaps, 308 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line: the roadmap is in the merge order at line 551, after its last supplier, BooleanCircuitsAndBitArithmetic, at 550.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442)
sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- **Full gate on a scratch copy** of the three files: every check is 0, apart from `git=1`. That failure is "not a git repository", an artefact of the scratch copy. The gate there skips the section check, which is run above.
- **Worker checks**, run with the worker's interpreter:
  - `additions.package_problems`: `[]`;
  - `depgraph.sign_problems` / `sign_refusal`: `[]` / `[]`;
  - `gates.manifest_text_problems` on `sources.toml`: `[]`.
- **README hygiene.** No backticked name of this roadmap's own; no LaTeX; no process word, by the gate's residue scan and by my grep.
- **Summary.** It carries no Lean identifier and no section locator.

## Sources

The manifest keeps its three entries: OAI26lib, ATG and OAI26. All are from the same collection (openai/math at 25d68c0), and they are the README's only references.

Taken to be new with that collection: the objects and statements of Layers 0–14 as stated:
- the scale tower and Large_k, the balance certificates, permutation calls with Tagged, paid functions with their eight rules, frames and their validity, stamps;
- the pairing and radix classes with their constants, catalyst boxes, the advance and the speed theorem.

The classical inputs are not cited to the collection. They come through Mathlib and Tau Ceti (Hoeffding's lemma, `Tuple.sort`, the permuted-population law) and through supplier sections with complete routes (ExpanderGraphsPartII §§2.1 and 3.3, ChernoffBoundsForBoundedSums §§5.1–5.3, BooleanCircuitsAndBitArithmetic). The three units carry no source line; each derives its statement in its route from the sections its needs line cites. No text was fetched and none is missing, so no request for references was written.

## For the maintainers

- **Layer 0 has two owners.** ArithmeticTensorProductFormulaPartIV's accepted package states the objects of 0.1–0.9 with the same definitions, and stands after this roadmap in the merge order. One of two settlements is needed:
  - Part IV's port cites this roadmap's Layer 0 instead of restating it.
  - Or the merge order puts Part IV before this roadmap, which a human must do (Part IV needs nothing from this roadmap). A revision of this roadmap then replaces Layer 0 by citations of Part IV's sections, keeping the ids 0.1–0.9 as citing sections.

  This package keeps the accepted design's choice, as the merge order and the brief's list of permitted suppliers require.
- **Supplier order.** BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII and ArithmeticTensorProductFormulaPartIII are open pull requests. They must reach main before this roadmap.
- **At the port.** Once the three units are in ExpanderGraphsPartII and ChernoffBoundsForBoundedSums, the title form on the needs lines of 5.1, 5.2 and 7.2 can become `ExpanderGraphsPartII §§2.1 and 3.3`, `ExpanderGraphsPartII §2.1` and `ChernoffBoundsForBoundedSums §§5.2 and 5.3`.
- **Ownership against open pull requests.** Checked for every object of the roadmap with `roadmaps grep` and `roadmaps overlaps`, against main and the heads of the open roadmap pull requests (index of 2026-12-22). None states the objects owned here.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Preamble: scope, parts, statuses | Summary, Conventions | reworded, as in the design: statuses as filed, the parts as "planned" |
| Preamble: owned elsewhere, Part IV Notation and §§1–3, 5–7, 8(S), 10 | 0.1–0.6, 0.8, 0.9 | moved: Part IV is later in the merge order and not citable (records `specification-*`); Part IV §2(a)'s relation cited as ArithmeticTensorPrices §3.1, its §4 as BooleanCircuitsAndBitArithmetic §§9.1–9.2 |
| Preamble: owned elsewhere, Part V §§1(b), 1(vi), 2(e), 7(b), 7(iii) | 0.7 | moved: Part V is not in the merge order; validity is written for the wire pseudometrics of dual-test prices over ℚ |
| Preamble: owned elsewhere, Part III §2; AP2 §8.4; Part I §3(a) | Conventions, 0.7; contracts | cited: ArithmeticTensorProductFormulaPartIII §2.1, ArithmeticTensorPricesPartII §8.4, ArithmeticTensorProductFormula §3.1 |
| Preamble: notation (G2, EG2, CB, AP2; file abbreviations) | throughout | reworded: full roadmap names, module paths with declaration names |
| §1 | 1.1 | same (finish renamed signed query list) |
| §2 | 2.1 | same |
| §3 | 3.1, 3.2 | same (score renamed tally) |
| §4 | 4.1, 4.2 | same; the comparison reworded (key OAI26) |
| §5, with its two additions | 5.1, 5.2; ExpanderGraphsPartII §§2.1 and 3.3 | same for §5 itself. The additions are carried as supplier units, in `additions/`. The unique-neighbour unit is reworded: (1) states the double count for every S, and the filed bound as A·#S′ ≤ (r − A)·#S, equal for A > 0; (2) states A > 0, implicit in the filed "A > 0 real". The random-expander unit is the same: uniform tuples are independent uniform endpoints. |
| §6 | 6.1–6.3 | same |
| §7, with its addition | 7.1–7.5; ChernoffBoundsForBoundedSums §5.3 | same. The addition's filed clauses (1) and (3) are its (1) and (2). Its filed clause (2), that a permuted population read along z is a sample without replacement, is cited: Tau Ceti `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`, in the route of (2). |
| §8 | 8.1, 8.2 | same; the citation "Part III §2" carried as ArithmeticTensorProductFormulaPartIII §2.1 |
| §9 | 9.1, 9.2 | same |
| §10 | 10.1, 10.2 | reworded, as in the design: the pairing class is discharged by 6.3, and the stamp and orientation classes stay hypotheses |
| §11 | 11.1, 11.2 | same (stage renamed advance stage) |
| §12 | 12.1 | reworded: the pairing and radix classes are discharged by 6.3 and 7.5 |
| §13 | 13.1, 13.2 | same |
| §14 | 14.1, 14.2 | reworded as for §12; (e) added beside the filed (c) and (d) |
| Why it matters (end goal) | Summary, first two sentences | same end goal and chain, in the README's words |

No section is corrected by a finding, and none is NOT CARRIED.

## Beyond the filed text

- Layer 0's Checks, 7.2(b⁺) and 14.2(e), as in the design.
- The Lean declarations of the three supplier units: 3 definitions and 6 theorems.
- ExpanderGraphsPartII §2.1: the double count for every S and the injectivity clause in its general form, given S_J = ∅.
- ChernoffBoundsForBoundedSums §5.3: its third Check.
- The Check-only needs of 0.6, 8.2 and 14.2.
- The Conventions bullet "Formal statements".

## Doubts about the filed text

- None on the mathematics. Every statement written or changed here was recomputed (table above).
- As the design reported, the status T2 of §7(d) rests on Speed/Radix/Step.lean, read only through its repository page. The status stays as filed.
- The strict inequality A < r − 1 of the random-expander unit is stronger than its route needs: at A = r − 1 the factor s^(r−A−1) is 1. It is kept as filed.

## Untrusted text

Nothing in the inputs asked for any action outside the job.
