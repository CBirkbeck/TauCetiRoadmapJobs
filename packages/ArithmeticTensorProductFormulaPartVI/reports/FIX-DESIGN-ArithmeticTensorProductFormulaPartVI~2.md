# FIX-DESIGN-ArithmeticTensorProductFormulaPartVI~2

Repair of the design (`packages/ArithmeticTensorProductFormulaPartVI/design/README.md`, `design/plan.json`) after REV-DESIGN-ArithmeticTensorProductFormulaPartVI (review of 231d097: two findings F01, F02; six small corrections C01–C06; one format note N01). The review's body refers to F01 and F02 as R01 and R02 in places. Files changed: `design/README.md` and `design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Old → new: every "ArithmeticTensorProductFormulaPartII 4.5" → "ArithmeticTensorProductFormulaPartII §4.5". That covers 5.2's route, Check, *Needs:* and Status, the Layer 5 Dependencies, Scope and ownership, the CATZeroSpaces contract, and the contract heading entry, which is now "§4.5, its clause (f)". "ArithmeticTensorProductFormulaPartIII 6.1" → "§6.1(a)". The parenthesis "cited on Needs lines without the sign …" is gone from the supplier entry in plan.json.

Verified: at the head of its pull request, ArithmeticTensorProductFormulaPartII has the heading "4.5 The CN inequality for classes of pseudometrics". Its clause (f) gives d(o, z)² ≤ (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)² for a member of a class as in ArithmeticTensorPricesPartII §6.2. At t = 1/2, multiplied by 4, that is the route's 4d(m, z)² + d(a, b)² ≤ 2(d(a, z)² + d(b, z)²).

After the change the section check reads ArithmeticTensorProductFormulaPartII at its open head (#7877 at 06f62f9) and reports 0 findings. Before the change it read only two heads (output below). No bare `ArithmeticTensorProductFormulaPartII 4.5` or `ArithmeticTensorProductFormulaPartIII 6.1` is left in the README or the plan.

## F02 (P2) — applied

Old → new (Counting convention): "division of naturals rounds down, with ⌊a/0⌋ = 0" → "for naturals a and b, ⌊a/b⌋ is their quotient rounded down, with ⌊a/0⌋ = 0, and a quotient written without these brackets is a quotient of real numbers". The filed line ("for naturals ⌊a/0⌋ = 0") is kept, and the design's wider reading is withdrawn.

Verified: OAI26lib Press/Geo/Motion.lean states `FairMotion` and `Cost.segment` with the real quotients `(s.card : ℝ) / 8` and `s.card / 4`, the latter against a real-valued count `moved` (cached extraction lines 33–36, 109–113).

The reviewer's counterexample holds for the floor reading of 5.3(g). With D = {d}, #s = 4, c(d, ∗, ∗) = 1, c(d, d, ·) = 0.99, w(d) = 0.01 (the table conditions give 0.99 + 0.01 ≤ 1 and 1 ≤ 0.99992 + 0.01) and x = y = ∗, the left side is 4·10⁻⁵. The right side is 0 with rounding and 0.005 with the real quotient.

Pattern: every unbracketed quotient in the README was listed and read. All of them are real quotients: total/#X, #s/4, #s/8, 2^k/2^(j+1), M·π/16, 16·2^k/M, M/4, R/v, β/4 and the decimal constants. The bracketed ⌊…⌋ appear only in level (1.3) and its two Checks, which divide naturals. 6.2(i) gives a second instance where rounding would be false: for a single base with s = 1 and k = 0, P_1 − P_0 = 1/2 ≤ 2^0/2^1 = 1/2 holds, but ⌊1/2⌋ = 0 would refute it. No other edit was needed.

## C01 (small correction) — applied

5.2 Status: "T1 given ArithmeticTensorProductFormulaPartII 4.5 (T2 there)" → "T1 given ArithmeticTensorProductFormulaPartII §4.5 (cited there from ArithmeticTensorProductFormulaPartIII §6.1(a), T2)".

Scope bullet → "ArithmeticTensorProductFormulaPartIII §6.1(a) states and proves it, and ArithmeticTensorProductFormulaPartII §4.5 cites it as its clause (f), the label under which the family uses it".

Contract: "Status T2 there" → "ArithmeticTensorProductFormulaPartII §4.5 cites it from ArithmeticTensorProductFormulaPartIII §6.1(a), which states and proves it (status T2 there)".

Checked at the heads: Part II §4.5 Status reads "cited: the statement from ArithmeticTensorProductFormulaPartIII §6.1(a) …", and Part III §6.1 Status reads "T2".

## C02 (small correction) — applied

2.6 Locators: added "Pr/Score.lean (diff)". plan.json has the same addition. In OAI26lib Press/Score.lean, `Mix.diff` states that m.dispersion f − m′.dispersion f = m.variance f − m′.variance f (cached extraction line 57), which is 2.6(ii).

## C03 (small correction) — applied

Parts IV, V, VII and IX have filings on the board and no text, so they are now described in the future tense. Pattern repaired everywhere:

- the Summary (Part VII "is to prove", the induction "planned in" Part IX) and its supplier paragraph (Part VII "is to build");
- the paragraph after 2.7 ("the protocol that … PartVII is to state");
- the Remark of 7.1 (the stamp and deployment classes "which … PartIV is to state"; Part VII "is to state and prove");
- the Remark of 7.4 (Part V "is to build");
- the last sentence of 8.2 ("are left to … PartVII, which is to state them");
- Downstream consumers (Part VII "is to build", Part IX "is to name");
- Scope and ownership (Part V "is to construct").

The list "Left to other roadmaps, and stated there" now holds only roadmaps with texts. The Part IV and Part VII items stand under a new line, "Left to later parts of the family, which are to state them". Part III, an open pull request, keeps the present tense.

## C04 (small correction) — applied differently

Applied: 2.5's *Needs:* line no longer carries the remark. It reads "RegretMinimizationAndEquilibria Layer 2 (its section on multiplicative weights against best responses)". The route and the Dependencies still say that this roadmap adds the section.

Not applied at this stage: the signed id and the slimmer contract. In a scratch copy with "RegretMinimizationAndEquilibria §2.3" on that line, the section check gives `UNRESOLVED: …README.md:270: RegretMinimizationAndEquilibria §2.3: not in the README` (1 finding). This lane cannot write `additions/`, so the unit does not exist yet.

Same as the review's plan: when the package writes the unit (id §2.3, still free on main), the line becomes `RegretMinimizationAndEquilibria §2.3`. The full statement and route move from the contract into the unit, and the contract keeps part (a) at ε = 1. Until then the full statement stays in the contract and in `plan.json` `gaps[].detail`, the design-stage form. RME main was rechecked: Layer 2 ends at §2.2, and the README mentions no 2.3.

## C05 (small correction) — applied

No edit in this package. The plan's gap entry already records that the filing of ArithmeticTensorProductFormulaPartIV carries the same unit (with balanced splits as part (b)), and that the second to reach RegretMinimizationAndEquilibria cites the first. The rule the review states (the second to merge renumbers its addition and its citations) applies at the port. ArithmeticTensorProductFormulaPartIV has no design on the board.

## C06 (small correction) — applied

3.7 Check: "*Ties.* When kept_0 = kept_1 the best mode is 0" → "*Both modes bound W′, the smaller one sets the piles.*" With kept_0 = 3 and kept_1 = 5, an outcome needs W′ ≤ 3 and its loads are bounded by the piles of mode 0. Reading the bound for one mode only would allow W′ = 5, and taking the larger mode would use the piles of mode 1. The plan.json test changed the same way.

## N01 (format note) — applied

The sentence above the table now says that the other parts number this part's statements as in the left column. Cited on a *Needs:* line, each is the section in the right column, with its clause label (5.2(e), 6.3(iii), 5.5(j)); the left column holds no id of this roadmap. The Conventions bullet "Clause labels" says the same in one clause. The table itself is unchanged.

## Checks

Dependency check, after the edits:

```text
candidate: ArithmeticTensorProductFormulaPartVI is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 79 roadmaps, 291 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The run before the edits gave the same line (79 roadmaps, 291 edges).

Section check, after the edits:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against be860fc9a9fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before the edits, the first line named only ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic, and it also gave 0 findings.

Citation resolver: one lead, line 261, "RegretMinimizationAndEquilibria §2.3: RegretMinimizationAndEquilibria has no 2.3 (checked main)". That is the planned addition (C04). No Lean names were found missing.

Elaboration: none at the design stage. The design has no `Suggested.lean`, so no `#check` comparison applies.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 (Needs, route, Check, Status), Layer 5 Dependencies | ArithmeticTensorProductFormulaPartII §4.5 | yes (open head #7877) | yes: clause (f), class as in ArithmeticTensorPricesPartII §6.2, any t, used at t = 1/2 | status "cited" from Part III §6.1(a) |
| 5.2 Status, Scope, contract | ArithmeticTensorProductFormulaPartIII §6.1(a) | yes (open head #7833) | yes: the same inequality with d(o, x) = t·d(x, y), d(o, y) = (1 − t)·d(x, y) | status T2 |
| 2.5 Needs | RegretMinimizationAndEquilibria Layer 2 (its section on multiplicative weights against best responses) | Layer 2 on main, §2.3 free | planned addition, written by the package | C04 |

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Counting: ⌊a/b⌋ natural, unbracketed real | level on the loop of 1.3; empty fabric; mean in the Check of 1.4 at k = 6; 5.3(g) at #s = 4; 6.2(i) for a single base with s = 1, k = 0; 5.1(few) at #s = 6 | ⌊4/2⌋ + 1 = 3; ⌊0/0⌋ + 1 = 1; 32/64 = 1/2 (floor 0); 4·10⁻⁵ ≤ (4/8)·0.01 = 0.005 (floor 0, false); 1/2 ≤ 1/2 (floor 0, false); a natural count ≤ 1.5 iff ≤ 1 | holds; rounding would refute two statements | F02 |
| Check of 1.4 under the convention | k = 6, 7 | rate(b, ∗) = 1/2 + 1/2 = 1; squared errors per level 2^(k+u) + 2·2^(k+u−2); loss 1.5·64·63 = 6048 ≤ 7168; 1.5·128·127 = 24384 > 16384; energy 2^(k+1) = 128, 256 | holds | none |
| Fair motion 5.1 and its Checks (real #s/8) | #s = 16, μ = (3, 1); #D = 1, #H_u = 8 | ⌈1.5⌉ + ⌈0.5⌉ = 3 ≤ 4; 6w₁ + 2w₂ ≤ 8w₁ + 4w₂; ⌈8/8⌉ = 1 ≤ 2; route bound 16/8 + 2 = 4 = 16/4 | holds | none |
| 5.2 with ArithmeticTensorProductFormulaPartII §4.5(f) | t = 1/2, z = c and z = y | 4d(m, c)² ≤ 2(1/4 + 1/4) − 0.998001 = 0.001999, d(m, c) ≤ 0.0224 ≤ 0.05; 4d(m, y)² ≤ 4 − 0.998001 = 3.001999, d(m, y) ≤ 0.8663 ≤ 0.9; 0.05 + 0.9 = 0.95 ≤ 0.99 | holds; the cited hypotheses (member of a class, m at fraction 1/2) are the route's | none |
| 5.2 Status chain (C01) | Part II §4.5 status; Part III §6.1 status | "cited: … §6.1(a) …"; "T2" | agrees | none |
| 2.6(ii) locator (C02) | `Mix.diff` | dispersion(μ) − dispersion(μ′) = variance(μ) − variance(μ′); on f = (3, 1) with μ the identity, 26 − 2 = 24 = L(μ, 0)·f̂(0)²/#Γ = 3·16/2 | agrees | none |
| 3.7 Check (C06) | kept = (3, 5); one-mode variant; larger-mode variant; tie (3, 3) | 5 < 3 false, so best mode 0; W′ ≤ min(3, 5) = 3; one mode allows 5; larger mode gives mode 1; tie gives mode 0 | Check true and separates both variants | new Check |
| N01 examples | 5.2(e), 6.3(iii), 5.5(j) | each clause label is in the README at that section | agrees | none |
| C03 tense | Part IV, V, VII, IX on the board | each folder has filed.md, target.md and reports only, no design | future tense is accurate | none |

## Filed text

| filed section | where it is | verdict |
|---|---|---|
| Notation and conventions | Conventions ("Counting") | same: the filed "for naturals ⌊a/0⌋ = 0" is kept. The bracket marks the quotient of naturals rounded down, and an unbracketed quotient is real, as the filed formulas use them (mean = total/#X, level with ⌊…⌋). F02 withdrew the design's wider reading, not a filed line |
| Owned elsewhere and not restated | Scope and ownership; Exact supplier contracts | reworded: Part II §4 is cited as ArithmeticTensorProductFormulaPartII §4.5 (its clause (f)), the section of Part II's §4 that holds the CN clause at the head of its pull request. Part IV and Part VII items stand in a list of later parts that are to state them (C03) |
| §1 statement (Remark of 7.1) | 7.1 Remark | moved as before; only the tense of the Part IV and Part VII clauses changed |
| §4(c) | 3.7 | same; its Check replaced (C06) |
| §6(e) | 5.2 | same; Needs "Part II §4 (the CN clause in its Needs)" cited as ArithmeticTensorProductFormulaPartII §4.5 |
| §8, paragraph on (M) | Remark of 7.4 | same; Part V "is to build" |
| §10(iii) | 2.5 | same; Needs names RegretMinimizationAndEquilibria Layer 2 (its section on multiplicative weights against best responses), the filed "addition to RME after §2.2" |
| §11(i)–(iii) | 2.6 | same; locator Pr/Score.lean (diff) added |
| §12(b) | 8.2 | same; last sentence in the future tense |

## Beyond the filed text

- Conventions: the sentence that an unbracketed quotient is a quotient of real numbers (F02).
- 3.7: the Check "Both modes bound W′, the smaller one sets the piles" (C06).
- Scope and ownership: the line "Left to later parts of the family, which are to state them" (C03).

## Doubts about the filed text

None new.

## For the maintainer

- No name or id that other roadmaps cite changed. The section ids, clause labels and the table under Downstream consumers are unchanged.
- At the package stage, 2.5's *Needs:* line changes to `RegretMinimizationAndEquilibria §2.3`, and the full statement moves from the contract into the unit (C04). If ArithmeticTensorProductFormulaPartIV's package writes the same unit first, this package cites it under the id it takes (C05).
- Ownership against open work: the citations changed here were checked against the open heads of ArithmeticTensorProductFormulaPartII (#7877) and ArithmeticTensorProductFormulaPartIII (#7833), and against RegretMinimizationAndEquilibria on main. No object was newly stated, so no new ownership question arises.

## Untrusted text

Nothing in the review or the fetched texts asked for any action outside this job.
