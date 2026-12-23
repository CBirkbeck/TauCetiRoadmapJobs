# FIX-PKG-ArithmeticTensorProductFormulaPartIX~2

This round answers the review REV-PKG-ArithmeticTensorProductFormulaPartIX of the package at c58be53. The review has one finding (F01), three small corrections (C01–C03), three format notes (N01–N03) and one question for the author.

Files changed: `packages/ArithmeticTensorProductFormulaPartIX/README.md` (8 lines) and `packages/ArithmeticTensorProductFormulaPartIX/sources.toml` (1 line). `Suggested.lean`, `metadata.toml`, `additions.json`, `additions/` and `design/plan.json` are unchanged.

## F01 (P2) — applied differently

Old: the `*Needs:*` line of 2.2 and the Dependencies of Layer 2 had five unsigned citations, `ArithmeticTensorProductFormulaPartV 6.4`, `7.3`, `10.1`, `ArithmeticTensorProductFormulaPartVII 11.1` and `ArithmeticTensorProductFormulaPartVIII 14.2`.

New: both lines read `ArithmeticTensorProductFormulaPartVII §11.1` and `ArithmeticTensorProductFormulaPartVIII §14.2`. The three Part V citations stay unsigned.

- **Parts VII and VIII (applied).** Both are now roadmap pull requests: Part VII is #8104 at bb06fbe and Part VIII is #8092 at 10aee75 (`roadmaps list`). With the signs restored, the section check reads both at those heads and resolves the citations: `sections: 0 finding(s)`, with Part VII and Part VIII in its list of heads. At those heads, Part VII `### 11.1 The library's form` (i) is the feedback class for k ≥ 1, given the strategy, stamp and deployment classes. Part VIII `### 14.2 The speed class` (c) is the speed class for k ≥ 2, given the box class. These are what 2.2's route (F) and (S) use.
- **Part V (kept unsigned).** Part V has no roadmap pull request, is not in the merge order, and is only a design on the board. With the signs, the section check on a scratch copy gives three blocking lines:
  - `UNRESOLVED: …README.md:219: ArithmeticTensorProductFormulaPartV §10.1: no roadmap has that name`
  - the same line for `§6.4`
  - the same line for `§7.3`

  The result is `sections: 3 finding(s)`. These lines block the package, so the signs cannot go there yet.
- **The reviewer's concern that unsigned ids are read as this roadmap's own does not hold here.** The content repository's own reader was run on a scratch clone of content main (5dff86a) with this README: `gen_goals.Closure(...).stated_edges`, through `scratch/tools/own_edges.py`. It gives 2.2 → {1.5, 2.1} only, with no edge to this roadmap's own 6.4, 7.3 or 10.1, and none appears among 2.2's held references.
- **The worker's dependency graph keeps the Part V edge.** `depgraph.supplier_edges` gives ArithmeticTensorProductFormulaPartV on lines 219, 260 and 813 before and after the change. It lists the same 11 suppliers on the same lines before and after, and `sign_problems` is `[]`.
- **Remaining gap in the section check.** The Part V edge is outside the section check until Part V has a pull request, in either spelling. The README cannot change that.

## C01 (small correction) — disputed

The unit keeps the id 8.6, and the five citations stay §8.6. No edit was made.

- **Main does not take 8.8.** Layer 8 of ArithmeticTensorPrices on main ends at `### 8.5 Geometric prices`, and its README names no 8.6, 8.7 or 8.8. So the only id the worker accepts for the unit is 8.6.
- **Test.** On a scratch copy of the package renumbered to 8.8, `additions.package_problems` refuses it: "its unit carries the id 8.8, which the end of `Layer 8: Prices over a valued field` in ArithmeticTensorPrices on main does not take … number the unit 8.6, the id the worker gives it, and cite `ArithmeticTensorPrices §8.6`". On the package as it stands the same check gives `[]`.
- **The renumbering happens at the port.** The review's sentence is the brief's remark for two adders of one id: "the second to merge renumbers its addition and its citations". If ArithmeticTensorProductFormula (#7719, which adds §§8.6–8.7) merges first, the worker gives this unit 8.8 when it applies it at the port. It then makes the citations follow (`additions.rewrite_roadmap`). Nothing in the package can do that earlier.

## C02 (small correction) — applied differently

Old *Needs:* item of 5.3: `ArithmeticTensorPrices Layer 8`.

New: `ArithmeticTensorPrices Layer 8 (Hölder's inequality for soft maxima, the section this roadmap adds at the end of that layer)`.

- **The exact id cannot go on the *Needs:* line.** With `ArithmeticTensorPrices §8.6` there, the section check gives `UNRESOLVED: …README.md:480: ArithmeticTensorPrices §8.6: not in the README` (1 finding, blocking). The package section check (`sections.check_overlay`) reads main and applies no supplier addition.
- **The two lines now name the same section.** The *Needs:* line names the added unit in words. The Dependencies of Layer 5 keep `ArithmeticTensorPrices §§8.1 and 8.6`. The section check gives 0 findings.
- **Effect on scheduling.** The content reader gives 5.3 edges to ArithmeticTensorPrices 8.1–8.5 now, and to 8.1–8.6 once the unit is on main. This is a superset of what is used, with no missing edge and no cycle.

## C03 (small correction) — applied

`Matrix.kroneckerPi` is removed from "From Mathlib" and listed under "From Tau Ceti", with its file (TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean, `def kroneckerPi` in `namespace Matrix`) and its use: the Lean file's restatement of integral restrictions, `IsIntegralRestriction`. Mathlib at the pin has no `kroneckerPi` (grep of Mathlib: no match).

## N01 (format note) — applied

Old: "Sections and clauses this roadmap adds carry labels not otherwise used in their layer: 1.1–1.4, …"

New: "The sections and clauses that the other parts do not cite, 1.1–1.4, 2.1(a′), 2.3, 4.1, 4.3, 4.4(iii) and 5.1, carry labels not otherwise used in their layer."

This is checked with `roadmaps grep 'ArithmeticTensorProductFormulaPartIX'`. The other parts cite this roadmap as "§2", "Layers 1 and 2", "Layers 1–8", "11" and "14", and never by these labels.

## N02 (format note) — applied

The OAI26lib `locator` in `sources.toml` now covers every library file the README cites:

- **HeckeWeil/Flats.** It lists Stamp and the folders Diag, Euc, Press, Speed and Deploy, which cover Deploy/Result.lean, Press/FeedbackAPI.lean, Press/Technique.lean, Press/Geo/Strategy.lean, Euc/Frame.lean, Mesh.lean, MeshProof.lean, Orientation.lean, Speed/Box.lean, BoxSpec.lean and Radix.
- **Added files.** ExtendedRiemannHypothesis/Price/Tangent.lean and Residue.lean; BSD/RADCOM/Join/Part03.lean; BSD/RADCOM/C02/Sep/CrossUpper.lean.
- **Existence spot-checked.** Four of the added files were opened at commit 25d68c0 on raw.githubusercontent: CrossUpper.lean, Tangent.lean, Flats/Stamp.lean and Join/Part03.lean. Each is a Lean module with declarations.
- **Manifest check.** `sources.validate_manifest` on the edited manifest gives `[]`.

## N03 (format note) — applied

The Check "The norm hypothesis in (i) is needed" of 4.4 now refutes the statement, not only the construction.

- **Setting.** K = ℚ with the 3-adic norm, so O = ℤ_(3) and κ = 𝔽₃. C is a nonarchimedean tariff of scale λ > 0 whose absolute value is |·|₂.
- **Failure of clause (1).** Take T = 2 at one point, with the score 0. Then ‖T‖₃ = 1 and T̄ = 2 ≠ 0, so clause (1) asks 0 = P↓(2̄) ≤ P(2) = −λ·ln 2, which is false for every price P at C. So no lower reduction exists.
- **What was kept.** The old witness (|3|₂ = 1 although 3̄ = 0) stays as the second sentence. It is true, and it shows the construction failing.

The values are recomputed in the adversarial table below.

## Question for the author (E-flats over a general field)

GaussianModelsFromPlanarPrices defines E-flats over every field K on every real inner product space E. This is in its design on the board's main: `### 3.1 Flats`, "an E-flat over K is a tensor valuation over K on E whose pair distance is d(p, q) = ‖p − q‖". Its 3.1(a) says the E-flats over K are ln 2 times the price systems over K on E with the distance of E.

So the bullet's statement holds at the generality it states. It follows from:
- 2.3 (a dual-test price over any field K′ of characteristic 0 on E with wire pseudometric ‖a − b‖);
- the passage of PlanarPricesInPositiveCharacteristic §1.2 that ArithmeticTensorProductFormulaPartIII's Conventions ("The word flat") describe;
- GaussianModelsFromPlanarPrices 3.1(a).

The bullet now says where that roadmap defines E-flats over a general field ("in its section on flats"). It names no section id there, so the dependency graph gains no false supplier edge.

The statement is not a target here. GaussianModelsFromPlanarPrices is earlier in the merge order (line 538, against 556 for this roadmap), so it cannot consume this roadmap. The bullet is a remark on the relation between the two, and no consumer is recorded as relying on it.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.4 Check, norm hypothesis (N03) | (ℚ, \|·\|₃), C with \|·\|₂, λ > 0; T = 2 at one point, score 0 | ‖2‖₃ = 1; 2̄ = 2 ≠ 0 in 𝔽₃; scored price of a scalar c at one point with score 0 = sup_n (n·λ·ln\|c\|)/n = λ·ln\|c\| (box ∅ gives −∞, omitted); P(2) = λ·ln(1/2) = −0.693147·λ; P↓(2̄) = λ_cold·ln 1 = 0; 0 ≤ −0.693147·λ false | no lower reduction exists, so the hypothesis of (i) is needed | Check sharpened |
| same, control with the norm hypothesis | C with \|·\|₃, T = 2 | P(2) = λ·ln\|2\|₃ = 0; 0 ≤ 0 | holds, consistent with 4.4(i) | none |
| same, the Lean clause | `IsLowerReduction.scored_le` with T = 2 | `‖T x‖ = 1 ≤ 1`, `red ∘ T = 2 ≠ 0`, so the clause applies: 0 ≤ −λ·ln 2 | fails, as in the README | none |
| same, T = 3 | (ℚ, \|·\|₃), C with \|·\|₂ | 3̄ = 0 (excluded in Lean by `red ∘ T ≠ 0`, −∞ on the left in the README); \|3\|₂ = 1, P(3) = 0 | clause (1) holds for T = 3; the failure needs a unit such as 2 | none |
| 2.2 Needs, Part VII §11.1 | #8104 at bb06fbe | (i): k ≥ 1, ℝ^(k+1) with no flat over ℚ, given the strategy, stamp and deployment classes ⇒ Feedback at large scales of dimension k | covers (F), which ArithmeticTensorProductFormulaPartIV §8.1 asks for k ≥ 1 | signed |
| 2.2 Needs, Part VIII §14.2 | #8092 at 10aee75 | (c): k ≥ 2, (F_(k+1)) fails, given the box class ⇒ Speed at large scales | covers (S), asked for k ≥ 2 | signed |
| 2.2 Needs, Part V unsigned (content reader) | content main 5dff86a plus this README | stated edges of 2.2: {1.5, 2.1}; of own 7.3: {3.1, 4.4, 5.4, 7.2} | no false own edge; no cycle | none |
| 5.3 Needs, Layer 8 form | content reader at main; unit applied in a clone | edges 8.1–8.5 at main; 8.1–8.6 with the unit; section check 0 | the used section is covered | words added |
| Downstream bullet (E-flats) | E = ℝ⁰; E = ℝ²; K′ = ℚ | ℝ⁰: the only tensor valuation on one point is 0, with pair distance 0 = ‖0 − 0‖, so 0 is an E-flat (GMPP 2.2 Checks, Degenerate); ℝ²: the planar flats of GMPP; ℚ: 2.2(c) | consistent with 2.3 and GMPP 3.1(a) | words added |
| `Matrix.kroneckerPi` (C03) | pin | TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean line 87, `namespace Matrix`, entry (β, α) = ∏_s A s (β s) (α s); Mathlib: no declaration | Tau Ceti, as now listed | moved |

## Supplier citations changed in this round

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | ArithmeticTensorProductFormulaPartVII §11.1 | open head #8104 (bb06fbe) | yes | (i) the feedback class, k ≥ 1 |
| 2.2 | ArithmeticTensorProductFormulaPartVIII §14.2 | open head #8092 (10aee75) | yes | (c) the speed class, k ≥ 2, given the box class |
| 2.2 | ArithmeticTensorProductFormulaPartV 6.4, 7.3, 10.1 (unsigned, unchanged) | board design only | yes (per the review's table) | not a roadmap pull request; signing blocks the section check |
| 5.3 | ArithmeticTensorPrices Layer 8 (the added Hölder section) | main; unit `additions/holder-inequality-for-soft-maxima.md` | yes | §8.6 when applied |

## Checks

**Elaboration.** `lake env lean packages/ArithmeticTensorProductFormulaPartIX/Suggested.lean`, run from the content checkout, gives exit 0 and exactly ten warnings `declaration uses 'sorry'`, at lines 700, 810, 828, 854, 966, 973, 981, 1020, 1028 and 1034 (the ten theorems). The file is unchanged this round.

**Binder check.** The elaborated types of all 94 declarations (`scratch/signatures.md`, generated from the unchanged file) were compared with the README. The four flagged as having dropped `[Field A]` are `pad`, `groupAlong`, `placeAlong` and the top-level `mapCoeff` (not `Generator.mapCoeff`). They are reindexings of coordinate tensors and a coefficient map. They elaborate without a field and no README statement asks one of them. Nothing changed.

**Dependency check** (the brief's command):

```text
depcheck: 85 roadmaps, 344 edges, 0 problem(s)
```

The original README gives the same line in a run minutes apart. No UPWARD, CYCLE or moved line. An earlier run of the day gave 88/363 for the original text; the counts drift as the open-head index refreshes.

**Section check** (the brief's command):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartIV (#8033 at a9f7484); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartVI (#8020 at 29c6cc1); ArithmeticTensorProductFormulaPartVII (#8104 at bb06fbe); ArithmeticTensorProductFormulaPartVIII (#8092 at 10aee75); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against 5dff86aa465f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Supplier additions.** `additions.package_problems` gives `[]`. `additions.apply_package` gives no problems, and `supplier_addition(...).problems` for ArithmeticTensorPrices gives `[]`.

**Full gate.** This was run on a shared clone of content main with the package folder added and the unit applied to ArithmeticTensorPrices, using `gate <clone> ArithmeticTensorProductFormulaPartIX --base 5dff86a`:

```text
… tex=0 … dropped=0 readme-ids-missing=0 … depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

A first run reported `outside-folder=4`. These were `__pycache__` files that my own scratch script had written into the clone, not files of the package; with them removed the gate is OK.

**Manifest.** `sources.validate_manifest` gives `[]`.

## For the maintainer

- **Part V citations.** Part V is cited unsigned on the 2.2 *Needs:* line and in the Dependencies of Layer 2. Restore `ArithmeticTensorProductFormulaPartV §§6.4, 7.3 and 10.1` on both lines once Part V is a roadmap pull request. The route, the Status line and the contracts already sign them. The sequencing question (Part V is in no merge order, while 2.2(c) uses it) is the review's question for the human reviewers and is unchanged.
- **The Hölder unit.** The *Needs:* line of 5.3 cites the added unit by its layer and in words until the unit is on main. The port, or the first revision after it, can replace that with `ArithmeticTensorPrices §8.6`, or §8.8 if ArithmeticTensorProductFormula's #7719 merges first and the worker renumbers.
- **Names.** No name that other roadmaps cite changed. No section id changed.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §2 the induction; flats | 2.2 *Needs:* line and Layer 2 Dependencies | reworded (form only): the filed Part VII §11 and Part VIII §14 citations, carried at 11.1 and 14.2, now carry `§`; Part V §10 (with §§6, 7) stays at 10.1, 6.4, 7.3 unsigned; statements and statuses same |
| §4 reduction at a nonarchimedean tariff | 4.4 Checks | same statement; one Check sharpened (beyond the filed text) |
| §5 backings and the strip theorem | 5.3 *Needs:* line | same statement; the filed addition to AP (Hölder), carried as ArithmeticTensorPrices §8.6, is named in words on the *Needs:* line |

## Beyond the filed text

- The sharpened Check of 4.4: with T = 2, no lower reduction exists for a tariff whose absolute value is not the norm.
- In Downstream consumers: the clause saying where GaussianModelsFromPlanarPrices defines E-flats over a general field.
- In the supplier contracts: `Matrix.kroneckerPi` with its Tau Ceti file.

## Doubts about the filed text

None new.
