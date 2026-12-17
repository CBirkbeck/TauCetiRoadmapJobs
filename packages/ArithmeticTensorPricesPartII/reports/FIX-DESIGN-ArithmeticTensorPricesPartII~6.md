# FIX-DESIGN-ArithmeticTensorPricesPartII~6

This round repairs the findings of REV-DESIGN-ArithmeticTensorPricesPartII~5: one finding, three small corrections and one format note. Two files changed: `packages/ArithmeticTensorPricesPartII/design/README.md` and `packages/ArithmeticTensorPricesPartII/design/plan.json`. `sources.toml` is unchanged, because the ATG entry already records Lemma 5.2 (p. 12) for 5.1. There is no supplier addition and no new source.

The review's tables and summary also call the finding "R01". It is the same item as F01.

## F01 (P2) — applied

3.3 step 1: "close samples … for the finitely many relevant tensors" → closeness at T alone, t = max(wD, 1)·[K:ℚ]; wire split off by additivity and P_e(E_ab(q)) = ‖a − b‖·ln q. Step 3: "keeps the lifts in the range where the sample is close" → a lift of 0 costs ≤ 0 since #X·q² ≤ p^D.

Evidence that the finding holds. The definition lets q range over every integer with #X·q² ≤ p^D, so for D = 2 the wires grow with p. ArithmeticTensorPrices 12.3 concerns one tensor and says nothing about which places are lost. The library does what the repair does:
- **Closeness at one tensor.** `eventually_close` (OAI26lib, ABC/Cost/UpperRecovery.lean; worker extraction lines 52–55) takes one tensor T.
- **The exponent.** `eventually_recovers` (lines 112–119) takes t = `max (w * D) 1 * finrank ℚ K`.
- **Entries in the prime.** `log_av_le` (lines 83–98) bounds an entry of the prime by −w·ln(p^D) when w·D·e ≤ t.
- **Comparing lifts.** In ABC/Cost/UpperLift.lean, `val_sub_nonpos` (lines 145–159) says a lift of 0 costs ≤ 0, `val_nonneg` (lines 138–142) gives a unit entry and value ≥ 0, and `val_lift_le` (lines 164–174) applies the sum bound with two summands.
- **The wire.** `exists_recovers` (lines 211–236) splits the wire off with `val_tmul` and `price_val_wire` (line 233).

Further changes made with the repair:
- **T = 0.** Step 1 handles this case: the product formula at the scalar 1 with s = {v} gives a sample at every place, (mid) and (reduce) use it, and (recover) is trivial. The library does the same in `eventually_close`, line 57.
- **Needs.** The needs line of 3.3, the Layer 3 Dependencies and the plan prerequisites gain ArithmeticTensorPrices 8.3 and 9.1, which the route now uses. The supplier contract already lists 8.1–8.5 and 9.1–9.3.
- **New Check** "Wires growing with p", with plan test `growing_wires`.

Pattern: 12.3 is cited nowhere else in the README. No other route chooses samples that must be close at a family of tensors depending on p.

## C01 (small correction) — applied

4.2. The locator "Beal/Gauss/Lift.lean, Core.lean and ConstantTensors.lean" becomes "Beal/Gauss/Lift.lean (Good, Extending) and Extend.lean (exists_extending)". The route detail "theorems of Lift.lean and Core.lean" becomes "theorems of Extend.lean". The plan entry for 4.2 changed with them.

Evidence: Lift.lean holds `Good` and `Extending` (worker extraction lines 28–59) and three one-line lemmas. Extend.lean holds the private `poly_upper`, `poly_lower`, `fraction_upper` and `extending`, and the public `exists_extending` with `[CharZero A]` (lines 62–207). Core.lean holds only `Arch`, `Dominates` and the structure `Core` (lines 26–55). ConstantTensors.lean uses `exists_extending` for 4.3 (lines 18–23).

Pattern: the route detail of 4.3 also named Core.lean among the modules whose theorems carry its steps. Core.lean has no theorem. The text now reads "theorems of MeanFormula.lean, which ConstantTensors.lean combines into the statement of Core.lean", in the README and in the plan. MeanFormula.lean holds `core_of_prices` (line 235) and the private steps (lines 54–217). The locator of 4.3 (Core, exists_core, core_of_prices) was right and is unchanged.

## C02 (small correction) — applied

2.4. The locator "Price/Global.lean (Price.localProductFormula, ColdPrice.exists_pf) and Limit.lean, for (a)" becomes "Price/Descent.lean (Price.LocalProductFormula.global) and Limit.lean (price_limit, cold_limit), for (a) with geometric prices; Global.lean (Price.localProductFormula, ColdPrice.exists_pf) combines it with 9.2". The route detail now says "Descent.lean and Limit.lean". The plan entry changed with them.

Evidence:
- **Descent.lean.** `Price.LocalProductFormula.global` is at worker extraction line 310, under `[Field A] [CharZero A] [Algebra.IsAlgebraic ℚ A]` (line 133). These are the hypotheses of 2.4(a). The module docstring calls it the resulting existence theorem (lines 14–31).
- **Limit.lean.** It holds `price_limit` (line 192) and `cold_limit` (line 232).
- **Global.lean.** `Price.localProductFormula` derives the hypothesis from the height price, as 9.2 does. `ColdPrice.exists_pf` applies `.global` to it (lines 17–27).

The locator of 9.2 names Global.lean for the composite. That is correct and is unchanged.

## C03 (small correction) — applied

Conventions: "cited only as analogues, and no statement rests on them" → "no statement rests on them. ATG Lemma 5.2 states 5.1, whose route is written here and does not rest on it; every other citation of them is an analogue". References, [ATG]: Lemma 5.2 (p. 12) added before Theorem 8.1, with the same sentence.

Evidence: ATG line 587 has Lemma 5.2, and its page carries the printed running head 12. The manifest entry for ATG already has the locator "Theorem 8.1 (p. 27); Lemma 5.2 (p. 12)" and cited_for 5.1 and 7.2. The other ATG, ACT and OAI26 citations (7.2, 4.3, 9.1, 9.2, the Scope list) are analogues and are unchanged.

## N01 (format note) — applied

8.2, step 3: "Place the endpoints of 𝒱 at distinct sites of a finite set S; by (b)…" → "Let S be the finite set of the endpoints of 𝒱 in ℝ². If S has fewer than two points, … cost(𝒱) = 0, and the bound δ ≤ cost(𝒱) below already contradicts δ > 0. Otherwise, by (b), …".

Evidence: SpectralPointsOfPlacedTensors 6.1 (open head) defines the cost of a wire system as Σ_w d(a_w, b_w)·log₂ q_w. That sum is 0 when every wire has equal endpoints, and also when 𝒱 is empty. The bound δ ≤ cost(𝒱) does not use (b), so it applies in this case.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 step 1 | ArithmeticTensorPrices 12.3 | open head | yes | one nonzero integral T; fewer than [K:ℚ]·t·arch(T)/ε places without a sample P with P(ιT) ≥ H(ιT) − ε; ε = 1/ln 2 bits is one nat |
| 3.3 step 1 | ArithmeticTensorPrices 12.1 | open head | yes | product formula for every nonzero integral T (here the scalar 1), every finite s and t > 0; a sample is a local price at the same width, P ≤ H on u-integral tensors, u(x) = \|x\|_v^t |
| 3.3 step 1 | ArithmeticTensorPrices 8.3 | open head | yes | F(T ⊗ U) = F(T) + F(U) for a flexible price |
| 3.3 step 1 | ArithmeticTensorPrices 9.2(b) | open head | yes | F(E_ab(q)) = W({a, b})·log₂ q for every local price at W; W = V₁, so ‖a − b‖·log₂ q |
| 3.3 step 3 | ArithmeticTensorPrices 9.1 | open head | yes | F(T) ≥ e_v(T) = log₂ max_x v(T_x); a lift with a v-unit entry and integral entries has value ≥ 0 |
| 3.3 step 3 | ArithmeticTensorPrices 9.2(a) | open head | yes | F(Σ_i T_i) ≤ max_i F(T_i) + W(S)·log₂ m, for summands of one format with legs in S |
| 3.3 step 3 | ArithmeticTensorPrices Conventions (number fields) | open head | yes | \|·\|_v extends the usual absolute value of ℚ_p, so \|π\|_v = p^(−1/e_v) |
| 8.2 step 3 | SpectralPointsOfPlacedTensors 6.1 | open head | yes | cost of a wire system Σ_w d(a_w, b_w)·log₂ q_w |

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.3 step 1, T = 0 | T = 0; samples from the scalar 1 | H_e(0) = −∞, so (recover) is trivial; at T = 1, Σ n_v·(P(1) − H(1)) + t·arch(1) = 0 + 0 ≥ 0 | a sample exists at every v | F01 |
| 3.3 step 1, exponent | K = ℚ(i), w = 2, D = 2; p = 2 (e = 2), p = 5 (e = 1) | t = 4·2 = 8; t/e = 4 = wD at 2, 8 ≥ 4 at 5 | t/e_v ≥ wD at every v, with equality possible | F01 |
| 3.3 step 1, exponent at w < 0 or D = 0 | w = −1; D = 0 | t = 1·[K:ℚ] > 0; V₁(S) ≤ w < 0 is impossible, so (recover) and (mid) are vacuous; D = 0: t/e ≥ 1 > 0 = wD | t > 0 always | F01 |
| 3.3 step 1, wire | ‖a − b‖ = 3, q = 4; q = 1 | P_e(E) = 3·ln 4 = 4.159 for every sample at every p; ‖a − b‖·ln 1 = 0 | exact, independent of p | F01 |
| 3.3 step 3, lift of 0 | K = ℚ, #X = 1, w = 2, D = 2, p = 101, q = 100; the same at t = 1 | 10⁴ ≤ 10201; −4·4.6151 + 2·9.2103 = −18.461 + 18.421 = −0.040; −4.615 + 18.421 = +13.806 | ≤ 0 at t = 4; fails at t = 1 | new Check |
| 3.3 step 3, D = 0 | #X = 1, q = 1 | one entry; bound −(t/e)·ln p + V₁(S)·ln 1 = −(t/e)·ln p < 0 | holds | none |
| 3.3 step 3, m = 2 | P_e(diff) = −0.040, P_e(U) = c₀ ≥ 0 | P_e(T ⊗ E) ≤ max(−0.040, c₀) + V₁(S)·ln 2 = c₀ + V₁(S)·ln 2 | with step 1: H_e(T) + ‖a − b‖·ln q ≤ c + V₁(S)·ln 2 + 1 | F01 |
| 3.3 step 3, unit entry | red(T) ≠ 0, q ≥ 1 | red(T) ⊗ E_ab(q) has entry red(T_x)·1 ≠ 0; the lift's entry is outside 𝔭_v, so \|·\|_v = 1 and u = 1 | P_e(U) ≥ log max u = 0 | F01 |
| 3.3 Check constants | w = 2, segment of length 2, q = 2 | 2·0.6931 + 1 = 2.386 | unchanged and consistent | none |
| 8.2 step 3, S of one point | all endpoints at one point; 𝒱 empty | cost = Σ_w 0·log₂ q_w = 0; empty sum 0; tensor of the empty system = 1, so F_1 ≠ ∅ and δ ≤ 0 | contradiction with δ > 0 | N01 |
| 8.2 step 3, two points | S = {a, b}, a ≠ b | (b) needs ≥ 2 points: holds | unchanged route | none |
| 4.2 locator | `exists_extending` | `[Field A] [CharZero A]`, B = FractionRing (MvPolynomial Vars A) | agrees with "A of characteristic 0" and B | C01 |
| 2.4(a) locator | `LocalProductFormula.global` | `[CharZero A] [Algebra.IsAlgebraic ℚ A]`; σ = IsAlgClosed.lift : A → ℂ | agrees with (a) | C02 |
| ATG locator | Lemma 5.2 | running head of the page: 12 | p. 12 | C03 |

## Checks run

Dependency check (after the last edit):

    candidate: ArithmeticTensorPricesPartII is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
    note: supplier ArithmeticTensorPrices of ArithmeticTensorPricesPartII is not in the merge order; it must be inserted before ArithmeticTensorPricesPartII
    depcheck: 40 roadmaps, 151 edges, 0 problem(s)

There is no UPWARD and no CYCLE line.

Other checks:

- **Citations.** `roadmaps resolve` on the README finds no missing cross-roadmap citation and no missing Lean name.
- **plan.json.** The plan validator returns `[]`. The plan summary is: 9 layers, 29 targets, 69 tests, 0 gaps; the one new test is `growing_wires`. plan.json keeps its format (indent 1, no final newline) and parses.
- **Forbidden text.** No changed file has a machine path, TeX delimiters, a gap or a source line number.
- **No Lean step.** This is a design: there is no `Suggested.lean`, so no elaboration and no `#check` comparison was run.

## For the maintainer

- **Statements.** No statement changed. Only the route of 3.3, its needs line, one Check, three locator or route-detail lines (2.4, 4.2, 4.3), the source description of ATG, and one case in 8.2 step 3 changed. No name that another roadmap cites has changed.
- **Ownership.** It is unchanged, because no new construction was added. Ownership was checked against the open roadmap pull requests through the `roadmaps` tools, as in earlier rounds, and nothing new was found.
- **Suspicious text.** None was found in the review.
