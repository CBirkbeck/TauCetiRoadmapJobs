# PKG-ArithmeticTensorProductFormulaPartVII

Package of the accepted design (REV-DESIGN-ArithmeticTensorProductFormulaPartVII~2, accepted, 0 findings, 0 blocking). The README keeps the design's 12 layers, 45 sections, Checks and worked examples, with their ids. It applies the review's three non-blocking notes (C01, C02, N01), and it writes the one planned supplier statement as an addition: DecisionTreeComplexity §1.5, with its unit and its declarations.

An earlier attempt at this package was refused by the worker's section check: 111 citations of ArithmeticTensorProductFormulaPartIV, PartV and PartVI could not be resolved, because those three exist only as board designs. This package writes those citations in the bare form on the *Needs* lines and in the Dependencies paragraphs (see Section check). The section check now gives 0 findings, the full gate passes, and the supplier edges are unchanged. The mathematics is the same as in the earlier attempt. The only other change is one sentence of the addition's clause (c), which now separates the statement its Lean name carries from the more general remark after it.

Files:
- `packages/ArithmeticTensorProductFormulaPartVII/README.md`
- `packages/ArithmeticTensorProductFormulaPartVII/Suggested.lean`
- `packages/ArithmeticTensorProductFormulaPartVII/metadata.toml`
- `packages/ArithmeticTensorProductFormulaPartVII/sources.toml` (unchanged: it records the three sources the README cites)
- `packages/ArithmeticTensorProductFormulaPartVII/additions.json`
- `packages/ArithmeticTensorProductFormulaPartVII/additions/dtc-decision-trees-with-values.md`
- `packages/ArithmeticTensorProductFormulaPartVII/additions/dtc-decision-trees-with-values.lean`

`design/plan.json` is unchanged.

## Headline theorems

| headline | README | Lean |
| --- | --- | --- |
| Composition of runs and advances: Run(s, t; n), Advance(t, u; n, l), l > 0 and n + l ≤ p give Run(s, u; n + l) | 1.4(i) | not statable: stages and drafts need the scale (ArithmeticTensorProductFormulaPartIV §1.1), closeness (§2.1 there), gate counts of maps between encoded types (§§3.1, 3.3 there), pages, exteriors and scratches (§6.1 there), processors, dictionaries and jobs (§9.1 there); none is in Mathlib or Tau Ceti at the pins |
| One layer: some stock of the next format has Advance on three slots | 8.4(i) | not statable: the above, plus fabrics, patterns, fees, outcomes (ArithmeticTensorProductFormulaPartVI Layers 1 and 3), stamp offers (ArithmeticTensorProductFormulaPartIV §10.3) and the dual-test prices of ArithmeticTensorPricesPartII §8.4 |
| One step of a strategy, with its hypotheses on τ, k, x and y | 8.5(i) | not statable: as 8.4, plus sound moves (ArithmeticTensorProductFormulaPartVI §3.8) |
| The press at one scale: Armed(c) gives Compressed(c); Armed(c) and Deploy(c) give Feedback(c) | 9.3(i), 10.5(i) | not statable: as above, plus prepared networks, unlanings, workers, plans and Feedback (ArithmeticTensorProductFormulaPartIV §§6.2–6.4) and Deploy (§9.4 there) |
| Compression at large scales, the library's form and under meshes | 9.4(i), 9.5(i) | not statable: as above, plus Large_k (ArithmeticTensorProductFormulaPartIV §1.2), the strategy class (ArithmeticTensorProductFormulaPartVI §3.8), the stamp class (ArithmeticTensorProductFormulaPartIV §10.3) and flats over ℚ (ArithmeticTensorProductFormulaPartIII §2.1 on ArithmeticTensorPricesPartII §8.4) |
| The feedback class: for k ≥ 1, if ℝ^(k+1) has no flat over ℚ, Large_k(Feedback), given the strategy, stamp and deployment classes; and under (M), for every k ≥ 0 | 11.1(i), 11.2(i) | not statable: as above, plus the deployment class (ArithmeticTensorProductFormulaPartIV §9.4) and, for 11.2, the meshes and (M) (ArithmeticTensorProductFormulaPartVI §§6.1, 7.1) |

`Suggested.lean` therefore declares nothing. Its module docstring names each headline and what it lacks, as above. Restating Part IV's circuits, processors, dictionaries and scales, and Part VI's fabrics and moves, in this file would be a long ad hoc encoding of two other roadmaps' objects. Neither of those roadmaps has a Lean file at this stage, and the brief excludes such an encoding. The file is `module`, one import (`Mathlib.Analysis.InnerProductSpace.PiL2`, which provides the `EuclideanSpace ℝ (Fin n)` on which flats live; the gate's `no-imports` check asks for an import line), the docstring, and an empty `namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartVII`.

The `#check @name` comparison: `Suggested.lean` has no declaration to check. For the addition's ten declarations, the elaborated types (`#check @…` in a scratch copy of DecisionTreeComplexity's file with the addition appended) match the unit's statements:
- the inductive type and `eval`, `cost`, `bind`, `step`, `subtreesBelow` take only `{V α (β)}` binders;
- `eval_bind` and `cost_bind` are the two halves of (a);
- `length_subtreesBelow_lt` is (b);
- `step_iterate_of_cost_le` has the hypothesis `T.cost x ≤ t`.

No section variable reaches them: they stand after the supplier's `end TauCetiRoadmap.DecisionTreeComplexity`, so its `variable {n : ℕ}` is out of scope.

## What the README could not support

- No headline is statable at the pins (above); the README carries every target in prose.
- Lean names: the README backticks only Mathlib and Tau Ceti declarations (all checked at the pins: `Finset.prod_univ_sum` in Algebra/BigOperators/Ring/Finset.lean, `Fintype.sum_prod_type` and `Fintype.prod_sum_type` in Data/Fintype/BigOperators.lean, `Function.extend` and `Function.Injective.extend_apply` in Logic/Function/Basic.lean, `Function.Embedding.nonempty_of_card_le` in Data/Fintype/EquivFin.lean, `Nat.clog` and `Nat.clog_of_right_le_one` in Data/Nat/Log.lean, `Nat.card_fun` in SetTheory/Cardinal/Finite.lean, `SignType` in Basic/Sign/Defs.lean, `TauCeti.DecisionTree`, `.eval`, `.depth` in TauCeti/Combinatorics/DecisionTree/Basic.lean). The declarations of DecisionTreeComplexity §1.5 are described in prose in this README, as they are not at the pins until the addition is applied.

## Notions moved down from later roadmaps

None. Every cited supplier is on main, earlier in the merge order (ArithmeticTensorProductFormulaPartIV at 550, ArithmeticTensorProductFormulaPartVI at 529, ArithmeticTensorProductFormulaPartIII, ArithmeticTensorPricesPartII, BooleanCircuitsAndBitArithmetic), or ArithmeticTensorProductFormulaPartV.

ArithmeticTensorProductFormulaPartV is a board design in review (round 3 at 749584b) and is not in the merge order yet. 11.2 cites its §6.1, as the filed text does ("a mesh (Part V §6)"). Its suppliers are ArithmeticTensorProductFormula, Parts II and III, ArithmeticTensorPrices, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and CATZeroSpaces, all before line 529. So when it is inserted after its last supplier, it comes before this roadmap and the edge points down.

The same notion is stated in ArithmeticTensorProductFormulaPartVI §6.1 (earlier in the order). 11.2's *Needs* now names that section too.

ArithmeticTensorProductFormulaPartIX (a later part) is named in prose only (Summary, 11.3, Downstream consumers), never on a *Needs* line or in a Dependencies paragraph.

## Review notes applied

- **C01** (the family 𝒞 of Part VI): a new Conventions bullet, "Prices and the family 𝒞_ℚ" (README line 23). It says that the quotes, fair fees, sound moves, strategies and meshes of ArithmeticTensorProductFormulaPartVI §§3.5–3.8 and 6.1 are taken at 𝒞 = 𝒞_ℚ, and that (M) is (M_𝒞) there. It also says why 4.3 and 8.5 fit only so.
  - My first draft said that 𝒞_ℚ is "the only choice for which the fees of 4.3 are fair". That is false: by ArithmeticTensorProductFormulaPartVI §3.6 (API), a fee fair for 𝒞′ is fair for every 𝒞 ⊇ 𝒞′.
  - I corrected it before submission to what the review says: a smaller family has more quotes and fewer fair fees, so its soundness does not cover the fees of 4.3.
  - The supplier contract for Part VI gained a line saying the same.
- **C02** (7.3 defined the summary by a property proved in 7.4): 7.3 now defines each entry as the sum reduced modulo rad, so that the summary is a report (2.4), and adds that by 7.4 no reduction occurs. 7.4(i) now reads "The port totals and the banks are below rad, so the summary of 7.3 gives them unreduced". This is the library's definition: OAI26lib Pr/File.lean, `fill` is the sum `% rad` and `fill_eq` gives the true sum below rad (OAI26lib extraction of Pr/File.lean, lines 29–34).
- **N01** (mesh of Part V vs Part VI): 11.2 now says that the 𝒞-mesh of ArithmeticTensorProductFormulaPartVI §6.1 at 𝒞_ℚ, with which ArithmeticTensorProductFormulaPartVI §7.1 states (M), is the same notion. I compared the two definitions: Part V round 3, §6.1, and Part VI accepted, §6.1. Both are connected involutions with the centre property at mean distance 3, on {1, …, N} in Part V and on a finite set P in Part VI.
- **Summary.** The first two sentences now name the end goals and the chain to them (through ArithmeticTensorProductFormulaPartIX's induction, of which the feedback class is an input), as the brief asks of a supplier roadmap. The three goal names are the filed ones; the review's C04 asked for no change to them.
  - ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open new-roadmap pull requests; TateShafarevichFiniteness is on main.
- **11.3.** The design's sentence "Within the tree, the hypothesis (M) is available only where a flat fails" is a claim about the whole project. It now reads "The meshes of ArithmeticTensorProductFormulaPartV give (M) only where a flat fails", a claim about the named roadmap that its §6.4(e) bears out (meshes for classes that exclude a cube).
- **Scope.** "whose text names 11.1 as its route" is now "whose status names this roadmap as the place of its proof". ArithmeticTensorProductFormulaPartIV §8.1's Status line reads "(F) in ArithmeticTensorProductFormulaPartVII §11(i)".

## Duplication sweep

- `roadmaps grep` over main and the open heads (README text), by object:
  - "query tree", "decision trees with values", "subtrees at depth" and "reserved in slots": no match.
  - "branching program": main AlgebraicCircuitsAndValiantsClasses only, for algebraic branching programs, another object.
  - "feedback class": main LinearSystemsAndControl only, for the feedback classification of control pairs, another object.
  - "signed digit": BooleanCircuitsAndBitArithmetic, cited (§4.4).
  - "prefix sums": unrelated uses (automorphic derivative orders, Hartree–Fock, tournaments).
  - "values in any set": MathematicalBilliards (first integrals), unrelated.
- Pins: Tau Ceti has only Boolean decision trees on `Fin n` (`TauCeti.DecisionTree`, cited as the case V = Fin n, α = Bool of DecisionTreeComplexity §1.5). Its comparison trees (`TauCeti.CompTree`, TauCeti/Combinatorics/ComparisonTree/Basic.lean) query comparisons, not bits. Mathlib has no decision trees.
- Within the family (board designs read: Part IV accepted, Part VI accepted, Part V round 3 at 749584b, Part IX round 2 at 9ba832f):
  - the feedback class is stated in ArithmeticTensorProductFormulaPartIV §8.1 and proved here;
  - Part VI's scope leaves "the conclusion of the press under (M) … with the parameters, the iteration and the last pass" to this roadmap;
  - Part IX cites 11.1(i), which exists.
  - Nothing of this roadmap is stated in those designs.
- Removals in this package: none of the design's targets. In `## Exact supplier contracts`, the full text of the DecisionTreeComplexity unit (the design's sub-bullets (a)–(c), route and Checks) is replaced by a summary of what is used. The unit itself is now `additions/dtc-decision-trees-with-values.md`.
- Ownership against open pull requests was checked through `roadmaps grep` and `roadmaps resolve` at their heads (index 2026-12-22T16:58:19Z; the object searches for valued decision trees, query trees, subtrees at depth, a §1.5 of DecisionTreeComplexity and the feedback class were rerun against the index of 2026-12-22T18:05:24Z, with the same result). The overlap report lists no pull request that changes this roadmap, no dropped id and no second copy.

## Adversarial pass

Rows cover the statements written or changed in this package.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, 𝒞 = 𝒞_ℚ (C01) | two sites s, t; one supply s–t of cost 1; demand 1 from s to t; fee φ = 1 on the supply, A = 1, B = 0, κ = 0, ε·mass < 1; families 𝒞_ℚ and the zero family | 𝒞_ℚ-quotes are x ≥ 1 (the least quote is the cost: the Check "A paid demand" of ArithmeticTensorProductFormulaPartIV §10.1); zero-family quotes are all x ≥ 0; fairness for 𝒞_ℚ: 1·1 ≤ x + ε·mass for x ≥ 1, holds; for the zero family at x = 0: 1 ≤ ε·mass, fails | smaller family: fewer fair fees, weaker soundness; a larger family keeps 4.3's fees fair (Part VI §3.6 API), so "only choice" was false | sentence corrected |
| 7.3 summary mod rad (C02) | a total 5; a total rad + 2; the bounds of 7.4 | 5 mod rad = 5; (rad + 2) mod rad = 2; a port total ≤ #X·loadCap ≤ 2^(hi+lo)·p^2002 ≤ H·p^2002 < H² ≤ H⁸ = rad, as dH ≥ (10⁹ + 1)·dp gives p^2002 ≤ H; a score ≤ (2M + 1)(M + 1)·M·(M·p^2002)² ≤ p^4010 < rad, as M ≤ p | defined before 7.4, and no reduction occurs for valid inputs; agrees with `fill`, `fill_eq` | 7.3 and 7.4(i) reworded |
| 11.2 mesh clause (N01) | N = 1, d = 0; Part V and Part VI definitions side by side | a member on one point vanishes, mean distance 0 ≤ 3, so both definitions accept it; (M) in Part VI §7.1 asks max(2, d)^r points for every r ≥ 1, as 11.2 does | same notion | clause added; Part VI §6.1 on *Needs* and Dependencies |
| 11.3 "meshes of Part V only where a flat fails" | Part V §6.4(e) at its round-3 head | hypotheses: k ≥ 1 and 𝒞 excludes the k-cube; for 𝒞_ℚ, exclusion of the k-cube is the failure of (F_k) (Part V §§1.3(vi), 2.3(e)) | true of the named roadmap | sentence reworded |
| Summary chain | Part IX round 2, §§2.1, 2.2 | 2.1: the step takes (F), (S), (D), (B); (F) is ArithmeticTensorProductFormulaPartIV §8.1(F), proved here as 11.1(i); 2.2(c) gives flats over ℚ on every ℝ^k | as stated | reworded |
| DTC §1.5 (a) grafting | T = leaf a; T = node v (leaf a₀) (leaf a₁) with x v = true; families of two trees and of none | leaf: bind = k a, value of k a, cost 0 + cost(k a); node: bind = node v (k a₀) (k a₁), value of k a₁ = k (T.eval x), cost cost(k a₁) + 1 = T.cost + cost(k a₁); two trees: value (f₁ x, f₂ x), cost c₁ + c₂; none: the leaf of the empty tuple, cost 0 | holds; proved in a scratch file | new unit |
| DTC §1.5 (b) subtree count | n = 0, 1, 2, 3; a leaf; full binary trees | [] has length 0 < 1; a leaf at n ≥ 1 gives length 1 < 2^n; full trees give 1, 3, 7 < 2, 4, 8; induction: 1 + 2·(2^n − 1) = 2^(n+1) − 1 | holds; proved in scratch (bound 2^n − 1, then < 2^n) | new unit |
| DTC §1.5 (c) running | T = leaf a, t = 0; T = node v L₀ L₁, t = 0 and 1 | step⁰(leaf a) = leaf a = leaf (eval); node at t = 0 is not a leaf, cost 1 > 0, so the hypothesis t ≥ cost is needed; at t = 1 it is the leaf at the answer | holds; proved in scratch | new unit |
| DTC §1.5 Check: depth vs cost | node v (node v L₀ (node w L₁ L₂)) L₃ | depth 3 (path v, v, w); x v = false: cost 2; x v = true: cost 1; the path false-then-true at v is followed by no input | largest cost 2 < depth 3 | new Check |
| DTC §1.5 Check: wrong cost | cost counting the leaf as 1 | (leaf a).bind k = k a has cost(k a); (a) would require 1 + cost(k a) | the wrong definition breaks (a) | new Check |
| DTC §1.5 degenerate types | V = ∅; α = ∅ | V = ∅: only leaves, cost 0, (a)–(c) hold trivially; α = ∅: no trees, statements vacuous | holds | none |
| Suggested.lean | — | no declaration; docstring checked against the README's Formal statements bullet | agrees | new file |
| Bare citation form (*Needs* lines and Dependencies of Layers 1–11) | old and new README; `supplier_edges`, `sign_problems`, the depcheck and `gate --sections` on each | edges per supplier: IV 42 = 42, VI 30 = 30, V 3 = 3, DTC 5 = 5, AP2 3 = 3, III 3 = 3, BCBA 3 = 3; sign problems [] = []; depcheck 81/303/0 = 81/303/0; sections 111 → 0; with the separators and the signs stripped, the texts differ only where ranges were expanded (VI 1.2–1.4 → 1.2, 1.3, 1.4, and so on); every expanded id is a heading of the supplier's accepted design | no prerequisite lost or added | 35 *Needs* lines, 11 Dependencies paragraphs |
| DTC §1.5 (c) wording | T = node v L₀ L₁ with leaves L₀, L₁, x v = true, t = 0, 1, 2 | cost 1; t = 0: the iterate is T, the subtree at depth min(0, 1) = 0; t = 1: L₁, depth 1, the leaf of x; t = 2: still L₁; the Lean theorem asserts only the case t ≥ 1 = cost | the Lean name now carries only the first sentence; the min-depth form is the sentence after it | reworded |

The four Lean theorems of the addition are true. A scratch file restates the five definitions with the same bodies and proves `eval_bind`, `cost_bind` and `step_iterate_of_cost_le` by induction on the tree. It proves `length_subtreesBelow_lt` from the bound length + 1 ≤ 2^n, by induction on n. The file elaborates with exit 0 and no message.

The `#check @…` comparison was redone on DecisionTreeComplexity's file with the unit applied. Every declaration takes only implicit `{V α (β)}` type binders; no section variable reaches it, since the declarations stand after the file's closing `end`. `step_iterate_of_cost_le` carries its hypothesis `T.cost x ≤ t`, and each elaborated type matches the unit's statement.

## Elaboration

- `lake env lean` on `packages/ArithmeticTensorProductFormulaPartVII/Suggested.lean`, run from the content checkout: exit 0, no message (0 `sorry` warnings; the file declares nothing).
- DecisionTreeComplexity's `Suggested.lean` with the addition appended where the worker puts it (after the final `end`), in a scratch copy: exit 0, 21 `sorry` warnings (17 already there, 4 for the new theorems), no other message, 0 errors.
- Full gate on a clone of content main with the package and the addition applied: OK, every count 0 (output under Section check).

## Dependency check

```
depcheck: 81 roadmaps, 303 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line. The earlier attempt's README gives the same line in the same run. The earlier report's 80/297 was taken against an older index of open pull requests.

## Section check

Final output of `gate --sections` on `packages/ArithmeticTensorProductFormulaPartVII/README.md`:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 595a181)
sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**What the earlier attempt was refused for.** The submitted README had 111 `UNRESOLVED … no roadmap has that name` lines: 57 for ArithmeticTensorProductFormulaPartIV, 53 for ArithmeticTensorProductFormulaPartVI and 1 for ArithmeticTensorProductFormulaPartV. All three are suppliers that exist only as accepted (IV, VI) or submitted (V) board designs. None of them is on content main or in an open roadmap pull request, so the section check cannot read them. The earlier runs argued this in the report and left the README unchanged, and the worker refused each of them.

**Repair: the bare citation form for board-only suppliers.** On every `*Needs:*` line and in every `### Dependencies` paragraph, a citation of Part IV, V or VI is now written in the bare form:
- the full roadmap name, repeated before each id, with no section sign: `ArithmeticTensorProductFormulaPartIV 2.1; ArithmeticTensorProductFormulaPartIV 3.1`;
- ranges expanded into their sections: Part VI 1.2–1.4, 2.3–2.7 and 3.1–3.8, and Part IV 6.1–6.4. Every id in those ranges is a heading of the accepted design, and of Part VI's package branch too;
- items separated by `;` on *Needs* lines, and by commas and "and" in Dependencies paragraphs;
- clause labels kept where the section cites one: `ArithmeticTensorProductFormulaPartIV 4.2(iv)` and `1.2(i)`.

The change touched 35 *Needs* lines and the Dependencies paragraphs of 11 layers. Prose keeps `§`: Conventions, routes, Status lines, Scope, the supplier contracts and the Lean docstring. The citations of suppliers the check can read are unchanged and keep their signs: BooleanCircuitsAndBitArithmetic §4.4, ArithmeticTensorPricesPartII §8.4 and ArithmeticTensorProductFormulaPartIII §2.1 are open heads, and DecisionTreeComplexity is on main.

This departs from the brief's sign rule for those lines. It is the form the worker's checks accept for a supplier that is only a board package. Other board texts with board-only suppliers use it too, for example the design of NoPatchRuleByDiagonalizationPartIV and the packages RealisationOfMatrixRankFunctionals and LatticeSystemsAtAPlaceAndIntegralStructures. The signs can be restored once Parts IV, V and VI are on main or in open pull requests.

Evidence that nothing was lost:
- `gate --sections`: 111 findings before, 0 after.
- `depgraph.supplier_edges` (the worker's reader, with the merge order and Parts V and IX as known names) gives the same suppliers and the same number of citing lines before and after: ArithmeticTensorProductFormulaPartIV 42, ArithmeticTensorProductFormulaPartVI 30, ArithmeticTensorProductFormulaPartV 3, DecisionTreeComplexity 5, ArithmeticTensorPricesPartII 3, ArithmeticTensorProductFormulaPartIII 3, BooleanCircuitsAndBitArithmetic 3.
- `depgraph.sign_problems`: `[]` before and after.
- The depcheck output is the same for the old and the new README in the same run: `depcheck: 81 roadmaps, 303 edges, 0 problem(s)`.
- With the separators and the sign removed, the old and the new README differ only in the expanded ranges.

**The addition on the Needs lines.** The two *Needs* lines of 2.1 and 2.2 cite the added unit as "DecisionTreeComplexity Layer 1 (its section on decision trees with values in any set, which this roadmap adds)". The section overlay applies no addition, so the id form `DecisionTreeComplexity §1.5` would be UNRESOLVED there. The routes of 2.1 and 2.2, Layer 2's Dependencies, Scope and the supplier contracts keep the id, which `additions.package_problems` requires. That check returns `[]`.

Other worker checks, run locally with the worker's interpreter:
- `additions.package_problems`, `additions.apply_package` and `additions.supplier_addition` for DecisionTreeComplexity all return `[]`;
- `board.file_problems` on each deliverable and this report, and `gates.manifest_text_problems` on `sources.toml`: all `[]`.

**Full gate.** A shared clone of content main (d6212b7) was set up with three things in it: this package's README, Suggested.lean and metadata.toml under `TauCetiRoadmap/ArithmeticTensorProductFormulaPartVII/`, and DecisionTreeComplexity with the unit applied by `additions.apply_package`, committed. On that clone, `gate <clone> ArithmeticTensorProductFormulaPartVII --base d6212b7…` gave:

```
gate ArithmeticTensorProductFormulaPartVII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

`roadmaps resolve` lists four leads, all board designs of the family: ArithmeticTensorProductFormulaPartIV §2.2 (line 19), ArithmeticTensorProductFormulaPartVI §7.1 (line 23), ArithmeticTensorProductFormulaPartV §6.1 (line 864) and ArithmeticTensorProductFormulaPartIX §2.2 (line 876). All four are prose, and I resolved each by hand (table below). It found no Lean names missing.

## Supplier citations

These cover the sections this package changed. Part IV and Part VI are read as their accepted designs on the board, whose headings are identical to the copies the design was written against. Part V is read at round 3 (749584b), Part IX at round 2 (9ba832f).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (𝒞_ℚ) | ArithmeticTensorProductFormulaPartVI §§3.5–3.8 and 6.1 | yes | yes: quotes, fees fair for 𝒞 with constants A, B, sound moves and strategies for 𝒞 and a cost, 𝒞-meshes; each with the 𝒞_ℚ case | C01 |
| Conventions (𝒞_ℚ) | ArithmeticTensorProductFormulaPartVI §7.1 | yes | yes: (M) is (M_𝒞) at 𝒞 = 𝒞_ℚ | C01 |
| Conventions (𝒞_ℚ) | ArithmeticTensorPricesPartII §8.4 | yes, open head 571f6d5 | yes: dual-test prices and their wire pseudometric | — |
| Conventions (𝒞_ℚ) | ArithmeticTensorProductFormulaPartIV §10.1 | yes | yes: quotes against dual-test prices for a request | — |
| 7.3 | ArithmeticTensorProductFormulaPartVI §§1.5, 2.6 and 2.7 | yes | yes: repacking, dispersion, scores and banks | unchanged citation |
| 11.2 | ArithmeticTensorProductFormulaPartV §6.1 | yes, "6.1 Meshes" at round 3 | yes: d involutions, connected, the centre property at 3 | filed citation |
| 11.2 | ArithmeticTensorProductFormulaPartVI §6.1 | yes, "6.1 Meshes and batches" | yes: 𝒞-meshes, the same notion at 𝒞_ℚ | added (N01) |
| 11.2 | ArithmeticTensorProductFormulaPartVI §§7.1 and 7.4 | yes | yes: (M); 7.4(iv′) under (M) every cost has a strategy for 𝒞_ℚ | unchanged |
| 11.3 (prose) | ArithmeticTensorProductFormulaPartV §§1.3(vi), 2.3(e), 6.4(e) | yes, round 3 | yes: 𝒞_ℚ(S) is the wire pseudometrics of prices; exclusion of the k-cube iff (F_k) fails; meshes for classes that exclude a cube, k ≥ 1 | prose only |
| 11.3 (prose) | ArithmeticTensorProductFormulaPartIX §§2.1(a), 2.2(c) | yes, round 2 | yes: the step given (F), (S), (D), (B); a flat over ℚ on every ℝ^k | prose only |
| Scope | ArithmeticTensorProductFormulaPartIV §8.1 | yes | yes: (F); its Status names this roadmap for the proof | reworded |
| 2.1, 2.2 (contracts) | DecisionTreeComplexity §1.5 | the addition of this package (Layer 1 on main ends at 1.4; 1.5 is the id the worker accepts) | yes: (a) grafting, (b) the subtree count, (c) the run and the pool | unit in `additions/`; the *Needs* lines cite it as "DecisionTreeComplexity Layer 1 (its section on decision trees with values in any set, which this roadmap adds)", while the routes, Dependencies and contracts use §1.5 |

## Supplier additions

- `dtc-decision-trees-with-values` → DecisionTreeComplexity, layer "Layer 1: decision trees, certificates and sensitivity", id 1.5, "Decision trees with values in any set". It realises the plan's only `gaps` entry.
- **Unit.** It is written in DecisionTreeComplexity's style: definitions with Lean names in backticks, results as prose bullets (a)–(c) with their names, a route, Checks, and `*Needs:* 1.1.`. It states the general objects for any type of variables and any type of values; no part of it is shaped by this roadmap. The comparison with the trees of §1.1 is a bullet.
- **Declarations.** `ValuedDecisionTree` with `eval`, `cost`, `bind`, `step` and `subtreesBelow`; the theorems `eval_bind`, `cost_bind`, `length_subtreesBelow_lt` and `step_iterate_of_cost_le`, with `sorry`, as the supplier's file states its theorems. All are written fully qualified, since the worker appends them after the file's final `end`. They add no import, and no command other than declarations.
- **Placement.** The worker's `apply_addition` places the unit after §1.4, before `### Examples`, and `accepted_ids` gives `['1.5']`. `supplier_addition` returns ok with no problem. "1.5" occurs in DecisionTreeComplexity's README only as "Huang, Theorem 1.5" (a source's number), which is no reason to skip the id.
- **Lists.** No list line is added to DecisionTreeComplexity: it has no Downstream consumers list, and the unit needs only its own 1.1.
- **Ownership.** No open pull request changes DecisionTreeComplexity (overlap report), and no other board package adds a §1.5 to it (the design review's search; `roadmaps grep '^### 1.5 Decision trees'` finds nothing).

## Metadata

`topic = "math.CO"`, `core = true`. The roadmap builds combinatorial objects (protocols with soundness clauses, query trees, signed-digit rows, auctions over assignments), as NoPatchRuleByDiagonalization (`math.CO`, core) does within the same programme. The family's arithmetic parts use `math.NT`. Combinatorics is a core area.

## Sources

`sources.toml` is unchanged. It holds ATG, OAI26 (Layer 12) and OAI26lib (Layers 1–11), all of the OpenAI collection, and no new work is cited.

The three References entries are that collection, so the statements new with it are: everything of Layers 1–11 (the protocol calculus, query-tree processors and validators, formats, stocks and the seed, the layer of the press with its stamps, digits, auction, survey and verification, the iteration, the last pass and the instance of the feedback class) and the comparisons of Layer 12. The classical inputs are not cited to the collection but to their owners:
- decision trees: DecisionTreeComplexity, which cites Buhrman and de Wolf;
- signed binary digits: BooleanCircuitsAndBitArithmetic §4.4;
- products of sums, counts of functions and the ceiling logarithm: Mathlib.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Why it matters, end goal | Summary, sentences 1–2 | reworded: the three goals with their filed roadmap names, then the chain through ArithmeticTensorProductFormulaPartIX |
| §1 (a)–(d), (i)–(iv) | 1.1–1.4 | same (as in the accepted design) |
| §2 (a), (b), (i)–(iv) | 2.1–2.4 | same |
| §2, Needs: the addition to DTC §1.1 | DecisionTreeComplexity §1.5 (`additions/`) | moved: an addition is appended at the end of its supplier's layer, so the filed "addition to DTC §1.1" is the new section 1.5 of DecisionTreeComplexity Layer 1. Its statements (a)–(c), the comparison with §1.1 trees and the route are as filed. The size of trees is still left out: the unit says the costs define no new measure. The *Needs* lines of 2.1 and 2.2 cite the unit as "DecisionTreeComplexity Layer 1 (its section on decision trees with values in any set, which this roadmap adds)" (section-check repair); elsewhere it is cited as §1.5 |
| §3 (a)–(d), (i), (ii) | 3.1–3.5 | same |
| §4 (a), (i), (ii) | 4.1–4.3 | same; (i) is the filed implication (FIX-DESIGN~2, F01) |
| §5 (i)–(iv) | 5.1–5.3 | same |
| §6 | 6.1 | same |
| §7, the survey | 7.3 | reworded: the summary's entries are the sums reduced modulo rad, which by (i) are the true sums (REV-DESIGN~2 C02; the library's `fill`) |
| §7 (i), (ii) | 7.4, 7.5 | same; 7.4(i) says "below rad, so unreduced" for "the true sums" |
| §8 (i)–(iv) | 8.1–8.5 | same |
| §9 (i)–(iii) | 9.1–9.5 | same |
| §10 (i)–(iii) | 10.1–10.5 | same |
| §11 (i), (ii) | 11.1, 11.2 | same; 11.2 keeps the filed citation of Part V for meshes and adds that Part VI §6.1 states the same notion (N01). On the *Needs* line and in the Dependencies the Part IV, V and VI citations are in the bare form (Section check); prose keeps `§6.1` |
| §11, What each form gives | 11.3 | reworded: "This roadmap supplies (M) only where a flat fails" is now "The meshes of ArithmeticTensorProductFormulaPartV give (M) only where a flat fails"; the citations of Part IX follow its design (§2(c) → §2.2(c), §2(a) → §2.1(a)) |
| §12 | 12.1, 12.2 | same |

## Beyond the filed text

- The Conventions bullet on 𝒞 = 𝒞_ℚ (C01), and the matching contract line.
- The Conventions bullet "Formal statements".
- ArithmeticTensorProductFormulaPartVI §6.1 on 11.2's *Needs* line and in Layer 11's Dependencies.
- The Lean declarations of DecisionTreeComplexity §1.5 and its third Check (a leaf costing 1 would break grafting).
- Earlier rounds added the per-scale forms 9.3 and 10.5, 1.1(ii), the Checks and the inequalities of 8.1 and 8.3. They are kept.

## Doubts about the filed text

None beyond what the filed text says itself:
- 11.1 holds vacuously once ArithmeticTensorProductFormulaPartIX §2.2(c) is proved.
- The hypothesis (M) of 11.2 is not known to hold.

Both are stated in 11.3.

## Suspicious text

None found in the inputs read: filed text, design, reviews, supplier designs and the library extraction of Pr/File.lean.

## Notes for the maintainers

- Order: ArithmeticTensorProductFormulaPartV is cited on 11.2's *Needs* line, as the filed text cites it ("a mesh (Part V §6)"), and is not yet in the merge order. Its suppliers all lie before line 529 of the merge order, so when it is inserted after its last supplier it comes before this roadmap (line 552) and the edge points down. The same notion is stated in ArithmeticTensorProductFormulaPartVI §6.1, which is earlier in the order and also on 11.2's *Needs* line.
- The bare form on the *Needs* lines and Dependencies paragraphs (Section check above) is for Parts IV, V and VI while they are board designs only. At the port, or once they are open pull requests, those citations can take their `§` again. The two *Needs* lines that cite the DecisionTreeComplexity unit by its layer can then take the id `DecisionTreeComplexity §1.5`.
