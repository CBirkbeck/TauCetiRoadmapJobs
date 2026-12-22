# FIX-RT-ArithmeticTensorProductFormulaPartIV~2

Red-team round 2. Pass a (RT-ArithmeticTensorProductFormulaPartIV~2a) accepted with no finding, one small correction (C01) and two format notes (N01, N02). Pass b (RT-ArithmeticTensorProductFormulaPartIV~2b) raised one finding (F01, P2), two small corrections (C01, C02) and one format note (N01). Pass b's text calls its finding "S01" in places; it is the item numbered F01. I checked every item against the README, the two units, the supplier texts (RegretMinimizationAndEquilibria and ArithmeticTensorPrices on main; ArithmeticTensorProductFormulaPartVI at its open head 29c6cc16) and the pinned libraries. All are applied. a/N02 and b/C01 need no edit of their own (see below).

## RT-ArithmeticTensorProductFormulaPartIV~2b/F01 (P2) — applied

Verified at ArithmeticTensorProductFormulaPartVI's head 29c6cc16. Unit `rme-mw-balanced-splits`: (a), (a′), (b) → (b) alone, titled "Balanced splits by multiplicative weights", needing only Mathlib `Real.log`. Its Lean keeps `splitPotential` and `balancedSplit_le`. In the README (Summary, Conventions, 9.2, Scope, contract), §2.3 now means balanced splits, and Part VI's section is cited by title. Details below.

## The balanced-splits repair in detail

ArithmeticTensorProductFormulaPartVI's open head adds `### 2.3 Multiplicative weights against best responses` to RegretMinimizationAndEquilibria Layer 2. That section has the multiplicative bound of Hedge for every payoff sequence in [0, R], and the rows against best responses for every N with R·log|κ| ≤ ε²·v·N. Its file appends `TauCetiRoadmap.RegretMinimizationAndEquilibria.hedge_sum_le_mul_add` with a payoff sequence `u`, while our unit declared the same name with `M` and `row`. Part VI is earlier in the merge order, and its 2.5 cites its own section.

Changes, old → new:
- `additions/rme-mw-balanced-splits.md`: the unit (a), (a′), (b) → (b) alone, titled "Balanced splits by multiplicative weights". The statement is unchanged, with one added sentence on the weight that each pair (S, b) carries. The paragraph "(a) is not a corollary of 1.2" and the two Checks on (a) are removed. Needs "1.2; Mathlib `Real.exp`, …" → "Mathlib `Real.log`".
- `additions/rme-mw-balanced-splits.lean`: keeps `splitPotential` and `balancedSplit_le`; `hedge_sum_le_mul_add` and `exists_rows_mean_le` are removed.
- `additions.json`: the record's title changes to match. In `design/plan.json`, the gap entry's title, detail and needs are narrowed to (b).
- README: Summary, Conventions ("Two general sections"), 9.2 ("§2.3(b)" → "§2.3"), Scope (the paragraph on the two sections, the list "Stated by other roadmaps", the Part VI paragraph) and the contract of §2.3. All now describe §2.3 as balanced splits, and name multiplicative weights against best responses as the section Part VI adds to that layer and applies to its short deck. That section is cited by title, not by id, because its id 2.3 collides with this unit's id until one of the two is renumbered.

## Small corrections and format notes

- **a/C01** (7.4 Check): "So a witness of Trip saves E/r^500 against the direct payment of the rail." → "So the payment of a witness of Trip is below the direct payment 2k·n of the rail by E/r^500 − 2k·(E − n) ≥ E/r^500 − 2k·E/r^900 > 0, and below the full price 2k·E of 7.3 by E/r^500." I used "≥" where the review wrote "more than": the bound is attained when n = E − E/r^900.
- **a/N01** (needs for §1.1): §1.1 is added to the needs lines of 6.2 (it uses e_cmd and C_pl), 6.4 (10·r·E), 7.3 (r⁵·E, E·s^400, E/r^100) and 9.1 (m_in, n_key, n_st, C_t, quota, e_cmd), and to their Dependencies sentences. For 7.4, "7.4 needs 2.1, 5.1 and 7.2, and its Check needs 1.1" → "7.4 needs 1.1, 2.1, 5.1 and 7.2". For the pattern I checked the other sections. 6.1, 6.3, 7.1 and 9.4 already list 1.1. 7.2 uses only Tip_k and a partition (through 7.1). 8.1 reaches scales through 1.2. 9.2, 9.3 and Layer 10 use no value of a scale. No cycle: 1.1 needs nothing.
- **a/N02** (Part VI cites "part (a)"): no separate edit. After F01, Part VI's text cites its own section and this unit has no (a) or (a′), so no citation of a part remains to correct. Only the shared id remains, which is b/C01.
- **b/C01** (shared id 2.3): no edit. The unit must carry 2.3, the next free id of Layer 2 on main (the worker refuses another). If Part VI reaches main first, the worker ports this unit under the next free id and moves this roadmap's citations of §2.3 (Conventions, 9.2, Scope, contract) with it. The Part VI section is cited by title, so that move cannot misdirect it.
- **b/C02** (9.4 Check "Every k"): → "Deploy holds at every scale, so Large_k(Deploy) holds for every k by the definition of 1.2, each of its four eventualities being of a statement true for all values; at k = 0 it would hold for any property, as no scale has dimension 0." The other uses of 1.2(i) (8.1, its meeting paragraph and its Check) derive Large_k from Large_k of other properties, which is the law's form, so they stay.
- **b/N01** (letter z in unit 3.6): `additions/ap-closeness-calculus.md` now says "x, y and u complex numbers", and (d) reads "y is Q-close to u … x is R-close to u", as in 2.1(v). The route and the Checks use no z. The README's contract states (d) without letters.

## Checks

- **Suggested.lean** (`lake env lean` from the content checkout, 4.4 s): two warnings "declaration uses `sorry`", at lines 72 and 119 (`HasBalance.cut`, `runLayers_mirrorLayers_sorts`), and no error. The file did not change in this round.
- **Signatures.** I elaborated the supplied `#check @name` file for all nine declarations; its body is byte-identical to `Suggested.lean`, and it gave no error. The types are those of `signatures.md`, and nothing changed.
- **The RegretMinimizationAndEquilibria unit.** I appended it to the supplier's `Suggested.lean` twice:
  - on main's copy: exit 0, 0 errors, 30 `sorry` warnings;
  - on the copy at ArithmeticTensorProductFormulaPartVI's head, which already has that pull request's two theorems: exit 0, 0 errors, 32 `sorry` warnings. So the name clash is gone.

  `#check @` gives `splitPotential : Finset (Finset ℕ) → ℝ → (ℕ → Bool) → ℕ → ℝ`, and `balancedSplit_le` with the hypotheses 𝒮 nonempty, S ⊆ Icc 1 n, 0 < ε < 1 and the minimising condition, as the unit states them.
- **Worker checks.** `additions.package_problems`: []. `board.file_problems` on every deliverable: no problem. `lanes.design.validate_plan` on the edited plan: [].
- **Dependency check:**

      depcheck: 84 roadmaps, 336 edges, 0 problem(s)

- **Section check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
      sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No gate failure was listed for this round.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Unit 2.3, Φ_n ≤ 2·#𝒮 | 𝒮 = {{1, 2}}, ε = 1/2; 𝒮 = {{1, 2, 3}}, ε = 1/2; n = 0 | Φ_1 = 1.5 + 0.5 = 2 for both colours; after c_1 = 0: 0.75 + 0.75 = 1.5 against 2.25 + 0.25 = 2.5, sum 4 = 2·Φ_1; for {1, 2, 3}, c = (0, 1, ·): both colours of 3 give 1.125 + 0.375 = 1.5 (a tie, which the hypothesis allows); n = 0 forces 𝒮 = {∅}, Φ_0 = 2 | holds | statement unchanged |
| Unit 2.3, count bound | ε = 0.1, 0.5, 0.9 in f(ε) = (1/2 + ε)·ln(1 + ε) + (1/2 − ε)·ln(1 − ε); ln((1 + ε)/(1 − ε)) ≥ 2ε at ε = 1/2; 𝒮 = {{1}}, ε = 0.9 | f = 0.0151, 0.405, 1.820, all ≥ 0; f′ = ln((1 + ε)/(1 − ε)) + ε/(1 − ε²), since (1/2 + ε)/(1 + ε) − (1/2 − ε)/(1 − ε) = ε/(1 − ε²); ln 3 = 1.099 ≥ 1; count 1 ≤ 1.4 + ln 2/1.8 = 1.785; {1, 2}: 1 ≤ 2 + ln 2 = 2.693 | holds | none |
| Unit 2.3, new sentence on the weights | pair (S, b), element i ∈ S | factor 1 + ε·(2[c_i = b] − 1) is 1 + ε if c_i = b and 1 − ε otherwise; elements outside S contribute 1 | true | added |
| Unit 2.3, Lean against README | elaborated types | hc: Φ_j(c) ≤ Φ_j(update c j (!c j)) for j ∈ Icc 1 n ⇔ "Φ_j does not decrease when c_j alone is changed"; Φ_n over S.filter (· ≤ n) = S as S ⊆ Icc 1 n | same | docstrings say 2.3 |
| Unit 2.3, needs | the route | uses Φ_0, the sum of the two choices, ln and the derivative of f; nothing of 1.2 | Mathlib `Real.log` | 1.2 dropped |
| Part VI's section against the filed (a) | instance u_t = M(row t) | Part VI: Σ_(t<T) u t a ≤ (1 + ε)·Σ ⟨p t, u t⟩ + (R/ε)·log n, plays of `hedge (ε/R)`; the filed (a) is the case u_t = M(row t); rows: R·log #κ ≤ ε²·v·N ⇔ N ≥ R·ln|J|/(ε²·v) as ε²v > 0; total ≤ (1 + 2ε)·v·N ⇔ mean ≤ (1 + 2ε)·v for N ≥ 1 | equal or more general | cited by title |
| 9.2, comparison | ε = 1/h, h = 2, w = 4 | the rule without rounding, +1 and cap: 4·(1 ± 1/2) = 6, 2; 9.2's rule: 7, 3 | the comparison holds | "§2.3(b)" → "§2.3" |
| 7.4 Check | n = E; n = E − E/r^900 | 2k·n − (2k·E − E/r^500) = E/r^500 − 2k·(E − n); at n = E: E/r^500; at the other end: (E/r^900)·(r^400 − 2k) > 0, as 2k ≤ 2M < r^400; against 2k·E: exactly E/r^500 | the new sentence is exact | sentence replaced |
| 9.4 Check | k = 0, k = 1 | Deploy at every scale: innermost "every scale with these values has Deploy" is true for all M, R0, R, dS, so each eventuality holds (`Filter.Eventually.of_forall`); k = 0: no scale, true for any Q | holds without 1.2(i) | sentence replaced |
| Needs §1.1 in 6.2, 6.4, 7.3, 9.1 | the values read | e_cmd = r³·E, C_pl = E/J^6; 10·r·E; r⁵·E, E·s^400, E/r^100; p^128, p^512, p^4096, E/J^9, T² − T²/r^1100 | each section reads 1.1 | needs and Dependencies |
| Unit 3.6(d), letter u | x = 0, y = 1/2, u = 1, P = Q = 1, R = 0 | 0 is 1-close to 1/2, 1/2 is 1-close to 1, so 0 is 0-close to 1 (g = −1, e = 0), while R = 1 = min(P, Q) fails (the Check of 3.6) | statement unchanged | letter only |

## For the maintainer

- **RegretMinimizationAndEquilibria §2.3.** This package now adds only balanced splits by multiplicative weights (`splitPotential`, `balancedSplit_le`) there. ArithmeticTensorProductFormulaPartVI adds multiplicative weights against best responses (`hedge_sum_le_mul_add`, `exists_rows_sum_le_of_bestResponse`) under the same id. The statements and Lean names no longer overlap, and the supplier file with both additions elaborates. Only the id 2.3 is shared: the second to reach main renumbers its addition and its citations.
- **Overlap lead.** `overlaps.md` reads this README's "RegretMinimizationAndEquilibria §2.3" as Part VI's section ("that pull request must merge first"). After this round, every such citation means this package's own unit. Part VI's section is named by title only, in Scope, and no needs line names RegretMinimizationAndEquilibria.
- **Names.** No id of this roadmap and no name in its `Suggested.lean` changed. The supplier unit loses `hedge_sum_le_mul_add` and `exists_rows_mean_le`; no other roadmap cites the latter, and Part VI declares its own `hedge_sum_le_mul_add`.
- **Ownership.** I searched for balanced splits and set balancing on main and at the open heads (`roadmaps grep`). ChernoffBoundsForBoundedSums §6.1 (main) is a different statement: random signs with the bound √(4n·log r), with probability at most 2/r. The deterministic colouring that minimises a multiplicative potential is stated by no other roadmap. Part VI's section states neither.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| End goal and additions (Why it matters) | Summary | reworded: the RegretMinimizationAndEquilibria clause names balanced splits (b/F01); the end goal is unchanged |
| §6 The objects at a scale; feedback | 6.2, 6.4 needs and Dependencies | reworded: §1.1 added (a/N01) |
| §7 Fast functions; speed and trips | 7.3 needs, 7.4 Dependencies and Check | reworded: §1.1 (a/N01); last sentence of the Check (a/C01) |
| §9 Tasks and deployment; Needs "RME §§1.2, 2.2, with the addition to RME after §2.2" | 9.1 needs; 9.2 comparison; 9.4 Check; Conventions, Scope, contract; unit `rme-mw-balanced-splits` | (b): same, carried as the unit RegretMinimizationAndEquilibria §2.3; (a) and its corollary: cited: RegretMinimizationAndEquilibria Layer 2, the section on multiplicative weights against best responses that ArithmeticTensorProductFormulaPartVI adds (b/F01). It states the filed bound for every payoff sequence in [0, R], of which the filed rows M(i_t, ·) are a case, and the rows for every N with R·ln|J| ≤ ε²·v·N, which for N ≥ 1 is the filed corollary. 9.1 needs §1.1 (a/N01); 9.4's Check is reworded (b/C02). |

## Beyond the filed text

- In the unit for RegretMinimizationAndEquilibria, the sentence describing the weight that each pair (S, b) carries.

## Doubts about the filed text

None.

## Untrusted text

Nothing in the reviews, the sibling texts or the supplier files asked for anything outside this job.
