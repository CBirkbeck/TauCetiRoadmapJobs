# Repair report: FIX-DESIGN-PlacedFormatsAndFrequencyMeasuresPartII~2

Review settled: `REV-DESIGN-PlacedFormatsAndFrequencyMeasuresPartII` (four findings F01–F04, all P2; small corrections C01–C04; format notes N01–N02). Files changed: `packages/PlacedFormatsAndFrequencyMeasuresPartII/design/README.md` and `packages/PlacedFormatsAndFrequencyMeasuresPartII/design/plan.json`. `sources.toml` is unchanged: no source was added or dropped. The design has no `Suggested.lean`, so there was nothing to elaborate and no `#check` pass to run.

## F01 (P2) — applied

Verified at the head of ArithmeticTensorProductFormulaPartII: §4.6(c) says that for m at fraction t between a and b, d(m, z)² ≤ (1 − t)·d(a, z)² + t·d(b, z)² − t(1 − t)·d(a, b)². The right side is D_t of 6.15(b), so the inequality is a lower bound on D_t. Changed in the Comparison of 6.15: "bounds D_t in the opposite direction for the pair distance of a price" → "sharpens D_t ≥ 0 to D_t ≥ d(m, z)² for the pair distance d of a price and a point m at fraction t between x and y". The citation now names clause (c). The contract entry for that roadmap now states the inequality of §4.6(c) in place of the bare name. "Opposite direction" appears nowhere else in the README.

## F02 (P2) — applied

I confirmed the shared runs against the extractions: OAI26RHE lines 5707–5713 (Definition 3.1), 9542–9546 (§3.4.9.1) and 9587–9589 (after Definition 3.63), and OAI26AHP lines 580–582 (Definition 3.10). I rewrote the Placement, Boxes and Values bullets and the last sentence of Projections in my own words. To repair the pattern, I also reworded the first clause of Projections, which shared "open half-spaces whose … avoid the origin" with OAI26RHE line 9549. The facts are unchanged. An n-gram comparison of every bullet of 7.18 against the passages it reports now finds no run longer than 4 words. The longest are standard phrases such as "a common linear subspace" and "exponential of mean one". Before the change the runs were 8, 10, 8 and 11 words.

## F03 (P2) — applied

Verified: ArithmeticTensorProductFormulaPartX §3.1(i), at the head of its open pull request, proves the claim for the star on any set ρ: lines through distinct directions are isometric embeddings of ℝ, and when ρ has at least two elements any two points lie on one. As a metric space that star is the wedge of copies of [0, ∞) indexed by ρ.
- I deleted the clause on lines of a wedge of half-lines from the planned ContinuumRandomTrees §1.6 in the contract, and from the `detail` of the `metric-wedge` gap.
- The filed clause stays carried as a citation: 1.1(b) ends with a *Cited* sentence giving it for every such wedge, with clause (i) of that section as the reference, and the plan's 1.1 statement records it.
- The planned section keeps the metric wedge, the isometric summands and "a wedge of real trees is a real tree".

## F04 (P2) — applied

Recomputed: at a t-intermediate point, with c = d(x, y), D_t = (1 − t)t²c² + t(1 − t)²c² − t(1 − t)c² = t(1 − t)c²(t + 1 − t − 1) = 0 for every real t. Stewart's identity then gives z = (1 − t)·x + t·y. Changed in 6.15(b): "so for 0 ≤ t ≤ 1 a t-intermediate point z equals" → "so a t-intermediate point z equals", which is the filed wording. The Check "t outside [0, 1]" (t = 2, z = 2) stays true. Its last sentence now says that only the converse (D_t = 0 gives a t-intermediate point) needs 0 ≤ t ≤ 1, and that the other clauses hold for every t. The plan's 6.15 statement already had the unrestricted clause.

## C03 (small correction) — disputed

The review's own condition ("once the first part can be cited there") does not hold yet. PlacedFormatsAndFrequencyMeasures is still only a board package: it is not on main and no open pull request adds it. `roadmaps resolve` reports "no roadmap PlacedFormatsAndFrequencyMeasures on main or in an open pull request". I ran the section check on a scratch copy of the README with `PlacedFormatsAndFrequencyMeasures §2.6`, `§§3.7, 3.8, 3.9 and 4.12` and `§§1.2, 1.3, 2.5, 2.6, 3.8, 3.9, 3.10 and 3.11` written on the needs lines of 6.15, 6.16 and 6.17. It gave 13 `UNRESOLVED: … PlacedFormatsAndFrequencyMeasures §x.y: no roadmap has that name` lines, which block. So the needs lines keep naming the first part without ids, and the Dependencies paragraph of Layer 6 keeps the signed ids the review checked. They should be written on the needs lines once the first part is on main or in an open pull request.

## Small corrections and notes applied

- C01: added `LowRankRandomizedAndTensorApproximation §3.1` to the needs line of 2.3 and to its sentence in the Dependencies of Layer 2. It is on main, and its §3.1 is "Gaussian widths". Also added `roadmap:LowRankRandomizedAndTensorApproximation §3.1` to the prerequisites of 2.3 in the plan.
- C02: the planned Laplace-law section is now cited by layer and subject throughout: the Conventions, 2.3(g), the Dependencies of Layer 2, Scope and ownership and the contract heading. The contract says it takes the next free id of StandardDistributions Layer 11. On main that layer ends at §11.5 and nothing there names 11.6; an open revision adds a §11.6 of its own. In the plan, the supplier sections now read `§3.1` and `Layer 11`, and the gap detail and the 2.3 statement follow. ContinuumRandomTrees §1.6 is still cited by id: Layer 1 there ends at §1.5, and no open revision adds a §1.6.
- C04: the planned ContinuumRandomTrees §1.6 now says that closed half-lines and ℝ are real trees, and that bounded nonempty closed intervals are real trees by a Check of ContinuumRandomTrees §1.1 (verified on main). Its route has one added sentence covering this. Scope and ownership gains a sentence: ArithmeticTensorProductFormulaPartX §3.1 identifies its star with a wedge of rays it takes from CATZeroSpaces, with completeness and CAT(0). As a metric space that wedge is the metric wedge of copies of ([0, ∞), 0), and this roadmap uses only the distance, the lines and the real-tree property. I did not cite that CATZeroSpaces section by number, because only the open revision that comes with ArithmeticTensorProductFormulaPartX defines it; main has §§6.1–6.3.
- N01: deleted "It is a board design with no pull request yet" from the Conventions. The rest of the sentence is unchanged.
- N02: the 5.13 Check now says "the prime p" and "the bound function of (b) equal to log p at x and at y", so p is no longer used for the function as well.

## Checks run

Dependency check:

    candidate: PlacedFormatsAndFrequencyMeasuresPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartX (the intake inserts it when its design is accepted)
    depcheck: 160 roadmaps, 1126 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); ArithmeticTensorProductFormula (#7719 at ad5954d); ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
    sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks:
- `validate_plan` gives `[]`. `design_summary` gives "7 layers, 18 targets, 47 tests, 2 gaps (2 for suppliers)".
- `scan_process_residue`, `scan_tex_residue` and `scan_latex` each give `[]`.
- `roadmaps resolve` lists only ContinuumRandomTrees §1.6 (the planned addition) and PlacedFormatsAndFrequencyMeasures §1.2 (the first part, a board package). The lead "StandardDistributions §11.7" is gone.

Supplier citations changed in this round:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorProductFormulaPartX §3.1 | yes, at its pull request head | yes: clause (i) for the star on any ρ with at least two elements | the new *Cited* sentence of 1.1(b) |
| 2.3 | LowRankRandomizedAndTensorApproximation §3.1 | yes, on main | yes: the Gaussian width | added to the needs line (C01) |
| 2.3 | StandardDistributions Layer 11 | yes, on main (ends at §11.5) | planned section, at the next free id | cited by layer and subject (C02) |
| 6.15 | ArithmeticTensorProductFormulaPartII §4.6 | yes, at its pull request head | yes: clause (c), the CN inequality for prices | comparison only (F01) |

## Adversarial pass on the changed statements

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 6.15(b) unrestricted clause | general t; t = 2 with x = y = z = 0; t = −1 with x = y = z = 3; t = 1/4, x = 0, y = 2 | D_t = t(1 − t)c²·0 = 0; (1 − 2)·0 + 2·0 = 0 = z; 2·3 − 3 = 3 = z; intermediate z = 1/2 = (3/4)·0 + (1/4)·2 | true for every t (outside [0, 1] only x = y = z occurs) | F04 |
| 6.15 Check "t outside [0, 1]" | t = 2, x = 0, y = 1, z = 2 | D_2 = −4 + 2 + 2 = 0; (1 − 2)·0 + 2·1 = 2 = z; d(y, z) = 1 ≠ −1 | converse needs [0, 1]; forward clauses hold | wording |
| 6.15 Comparison | line a = 0, b = 2, t = 1/4, m = 1/2, z = 1 and z = 0; tripod with legs of length 1, t = 1/2, m the vertex | D = 1/4 ≥ 1/4 twice (Stewart equality); D = 4/2 + 4/2 − 4/4 = 3 ≥ d(m, z)² = 1 | lower bound, strict in the tripod | F01 |
| 1.1(b) *Cited* sentence | ρ = {0, 1}; ρ = {0}; ρ = ℕ with (3, 2), (5, 1) | the star is ℝ, line_(0,1) onto; no line with i ≠ j (half-line has no copy of ℝ), excluded by "at least two"; line_(3,5)(2) = (3, 2), line_(3,5)(−1) = (5, 1), distance 3 = \|2 − (−1)\| | true | F03 |
| planned ContinuumRandomTrees §1.6, half-lines and ℝ | [0, ∞) with 1, 3; ℝ with −1, 2 | the only isometric segment is [1, 3], and an injective path is monotone, so its range is [1, 3]; the same holds for [−1, 2] | real trees | C04 |
| planned §1.6, wedge of three half-lines | T | a wedge of real trees is a real tree, so T is one; matches 1.1(a) | true | none |
| Scope sentence on the wedge of rays | ArithmeticTensorProductFormulaPartX §3.1 route; CATZeroSpaces §6.4 at the same head | "the star on ρ is the wedge of rays indexed by ρ"; "complete real tree … and CAT(0)" | accurate | C04 |
| 7.18 Placement | OAI26RHE Definition 3.1 | dimension ≥ 1 = finite positive; all but finitely many tripod coordinates at the origin = finitely many nonzero; ℓ² = squared distances add; two legs in finitely many tripods = apartment; at most two legs per tripod gives a common apartment | same content | F02 |
| 7.18 Boxes | OAI26AHP Definition 3.10 and the integral basis of O_K (its §4 paragraph on intervals and boxes) | nonempty tuple = finitely many, at least one; algebraic integers in a basis box = integers of the field with coordinates in a box | same content | F02 |
| 7.18 Values | OAI26RHE §3.4.9.1 | nonarchimedean Banach = complete ultrametric; power-multiplicative norm extending \|·\| on ℂ_p; contractive for the sup norm = does not increase the sup norm | same content | F02 |
| 7.18 Projections | OAI26RHE Definition 3.63 and the paragraph after it | cells: whole apartment and finite intersections of open half-spaces bounded away from 0; words ending with a projection to a noncentral cell = a cell not containing the origin | same content | F02 |
| 5.13 Check (N02) | ℚ_p, p odd, atoms valued p with bound log p | x + y: λ = min(log p, log p) = log p, ‖2p‖ = 1/p = e^(−log p); x·y: λ = 2 log p, ‖p²‖ = p⁻² | unchanged values | wording |
| 2.3 needs (C01) | 2.3(d) text | names LowRankRandomizedAndTensorApproximation §3.1; the needs line now lists it | consistent | C01 |

## Filed text

| Filed section | In the roadmap | Status |
|---|---|---|
| §1 general result (metric wedge) | planned ContinuumRandomTrees §1.6; 1.1(b) | moved: the metric wedge, isometric summands and wedge of real trees, as before. The filed clause on lines of a wedge of at least two copies of ([0, ∞), 0) is now cited: ArithmeticTensorProductFormulaPartX §3.1(i), in 1.1(b) (F03). That section states it for its star on ρ, which is that wedge indexed by ρ; the statements agree. |
| §3(d) | 2.3(d) | cited: ArithmeticTensorProductFormula §1.1, as before; the filed needs citation of LowRankRandomizedAndTensorApproximation §3.1 is now on the needs line (C01) |
| §3 general result (SL(m, S)) | planned section at the end of StandardDistributions Layer 11 | moved, statement unchanged; cited by layer and subject, the id being the next free one of that layer (C02) |
| §15(b) | 6.15(b) | same: the narrowing to 0 ≤ t ≤ 1 of the last clause is gone (F04) |
| §18 | 7.18 | reworded: Placement, Boxes, Values and Projections in new words, the same facts and locators (F02) |

## Beyond the filed text

- The sentence that closed half-lines and ℝ are real trees, in the planned ContinuumRandomTrees §1.6, with one route sentence.
- The Scope and ownership sentence relating the wedge of rays of ArithmeticTensorProductFormulaPartX §3.1 to the metric wedge.
- The inequality of ArithmeticTensorProductFormulaPartII §4.6(c), stated in the contract entry and used in the Comparison of 6.15. The comparison is the design's own, not the filed text's.

## Doubts about the filed text

None new.

## For the maintainer

- No name that another roadmap cites changed: section ids, clause letters and plan target ids are all as before.
- The planned Laplace-law section no longer carries an id in this README. The package gives it the next free id of StandardDistributions Layer 11 on main when it writes the unit. That is §11.6 on main today, or §11.7 if the revision of StandardDistributions that comes with ArithmeticTensorProductFormulaPartII merges first.
- The author's questions in the review:
  - The factor of ν_t in OAI26RHE Definition 3.57 is 2/t. The density given in that definition fixes it (OAI26RHE lines 9177–9183). It is (1/t²)·Σ_(n≥1) n·e^(−n\|r\|/t). The projection of (t/n)·U has density (n/(2t))·e^(−n\|r\|/t), so the factor c must satisfy c/(2t) = 1/t², which gives c = 2/t.
  - I added no refereed source for 4.8: I opened none, and nothing changed there.
- Ownership against open work, for what this round touched: I read ArithmeticTensorProductFormulaPartX §3.1 and the CATZeroSpaces §6.4 its pull request adds, ArithmeticTensorProductFormulaPartII §4.6, and the StandardDistributions revision at the head of the pull request that adds ArithmeticTensorProductFormulaPartII.
  - That revision's §§3.11 and 11.6 state the one-dimensional Laplace law as a Gaussian variance mixture and Gaussian scale mixtures. Neither states SL(m, S).
  - The list of new directories on the library's main branch given to this job shows nothing on wedges, real trees or Laplace laws.
