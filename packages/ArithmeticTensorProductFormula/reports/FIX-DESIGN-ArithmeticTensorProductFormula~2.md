# Repair of REV-DESIGN-ArithmeticTensorProductFormula (round 2)

One review, with six findings (F01–F06), one small correction (C01) and no format notes. I checked every item against OAI26lib at commit 25d68c0 and against the roadmap's own definitions. All of them hold, and all were applied. The empty-family pattern behind F02, F03 and F05 was also repaired in 6.2, 7.1(a), 7.3(j) and the 8.1 wire formula. Files changed: `packages/ArithmeticTensorProductFormula/design/README.md` and `design/plan.json`. `sources.toml` is unchanged: no new source is cited.

## F01 (P1) — applied

2.2 gluing, old: every choice of classes, trivial at all but finitely many sites, is realised. New: if X is nonempty, every family (x_a) in X is glued by some x. The bijection with the product of classes is claimed for nonempty X only. The empty layout gives the zero placed tensor without legs. Two Checks added.

## Evidence for F01, and the other places repaired

OAI26lib Transcendence/Tensor/Layout.lean, structure `Layout`, field `glue : ∀ (_ : X) (f : S → X), ∃ x, ∀ s, rel s x (f s)` (extraction line 43). Gluing applies only once an element of X is given. The module docstring (extraction lines 25–29) limits the product description to nonempty X and allows empty formats on the empty site set. For X = ∅ every relation is full, the support is empty, and the empty product has 1 element against 0. Under the old gluing, S = ∅ required a point of ∅ for the empty choice.

The old clause "trivial at all but finitely many sites" also failed for infinite S. With X = {0, 1}, S = ℕ and equality at every site, no admissible choice exists, so gluing held vacuously, but the support ℕ is infinite and X is not the product. The library's form refuses this example: the alternating family is glued by no x. The new Check "Gluing bounds the support" records it. For nonempty X the bijection follows from separation (injective) and gluing (surjective: pick x_a in each chosen class and anything elsewhere). This gives 2^(size of support) ≤ |X|, hence the bound log₂|X|.

The dictionary paragraph now says that pairs with X nonempty are placed tensors, through the bijection. For X = ∅ the only tensor is 0, and it goes to the zero placed tensor with no legs. SpectralPointsOfPlacedTensors §1.3 allows any finite type of legs, so the empty one gives a scalar. This matches the expansion of 3.2: for X = ∅ the expansion is 0 on the dense layout of the empty family. Prices agree, since both sides are −∞ by law (1) of 2.3 and by ArithmeticTensorPrices §8.3. Other uses checked: 3.1 ("the layouts are the views of finite sets that separate and glue") and the 5.4 tiling Check read correctly with the new gluing. The 2.2 Check on {00, 01, 10} still refutes gluing: the family (10 at a, 01 at b) needs 11. `plan.json` target 2.2: statement and `Layout.toPlacedTensor` API text updated; tests "empty layout" and "gluing bounds the support" added.

## F02 (P2) — applied

7.4(m): "a countable family" → "a nonempty countable family … Then v > 0, and the supremum … is w·ln v. For I = ∅ … the supremum is −∞." 10.4: "For countable I" → "For nonempty countable I", plus "For I = ∅ … −∞ by 10.3(1)". The route step and an empty-family Check were updated and added.

## Evidence for F02, and the other places repaired

OAI26lib HeckeWeil/Prism/Ghz.lean, `ghz_hasSum [Nonempty I] (hw : 0 < width u)` (extraction line 42). The proof gets `hv : 0 < v` from a chosen index (lines 47–49). For I = ∅: v = 0, the only finite subfamily is empty, and soft_w(∅) = −∞ (Conventions, and ArithmeticTensorPrices §8.1, "The empty family has value −∞"). w·ln 0 is undefined, and Mathlib gives 0. The 7.4 route now says why v > 0 (v ≥ e^(c_i/w) for any i) and that the empty subfamily gives −∞. Same pattern: the 10.3 Check "The sum bound is attained" now takes I nonempty and finite. `plan.json`: targets 7.4 (statement, API text, test "empty family") and 10.4 (statement, test "no words").

## F03 (P2) — applied

8.1(2) second bullet: "For nonempty I, …" → "For J > 0, nonempty I, …". The wire bullet also gained "R nonempty", and its R-empty value is stated (0, the real value of −∞). The wire Check now has J > 0 and d ≥ 1. A Check shows that J > 0 is needed.

## Evidence for F03, and the other places repaired

OAI26lib HeckeWeil/T/FeeAPI.lean, `fee_concat … {J : ℝ} (hJ : 0 < J)` (extraction lines 41–48). `fee_wire` also has `hJ : 0 < J` (line 51). The review's instance, recomputed: at the cold tariff with one row and one summand g = wire_0 + 1, φ = 0 and s₀ = s₁ = ∅, fee(g) = 1. This uses the single-entry rule 4.1(b) and the shift rule 8.1(1); the one-summand concatenation has the same single column, so its fee is also 1. At J = 0 the right side is 0 under x/0 = 0 and ln 1 = 0. At J = 1 it is ln e = 1, with equality.

The same construction is the real logarithm of an empty sum. In the wire formula with R = ∅ the fee is the real value 0 of −∞, while (J + c_C)·ln 0 is undefined, so R nonempty was added. `plan.json` target 8.1: statement, hypothesis "J > 0 in (2)", the wire test, and the new test "J > 0 needed".

## F04 (P2) — applied

9.3(a): "σ_0(s, ·) is antitone" → "σ_0(s, ·) is antitone on (0, ∞) …; the assigned value σ_0(s, 0) = 0 lies outside that domain". The preface "The statements hold for all q, s, τ and r" gained "within the domains they name". A Check was added: antitone only on (0, ∞).

## Evidence for F04

OAI26lib HeckeWeil/Prism/KernelAPI.lean, `scaled_anti (s) : AntitoneOn (scaled 0 s) (Set.Ioi 0)` (extraction line 20). Computed: σ_0(1, 0) = β(0) = 0 and σ_0(1, 1) = β(1) = 0.3170836, so antitonicity at 0 < 1 fails. σ_0(s, ·) is even, since β and β* are, so it is antitone on no interval around 0. On (0, ∞): β(1) = 0.317084 > β(2) = 0.018914. At s = 0: β*(1) = 0.318310 > β*(2) = 0.019894. σ_0(s, 0) = 0 for every s: s⁴·β(0) = 0, and β*(0) = 0. The other clauses of (a) already carry their domains, or hold for every r: 0 ≤ σ_q ≤ β* at r = 0 reads 0 ≤ 0 ≤ 0. `plan.json` target 9.3: statement, and test "antitone domain".

## F05 (P2) — applied

5.3 Checks: the identity-wire identity now needs nonempty R. The one-row hub price 0 and the R-empty value (hub price −∞ by 4.1(a), volume 0 by convention) are stated. "≠ 0 at an archimedean tariff" → "nonzero when |R| ≥ 2: at λ = 1 and two rows (ln 2)/2 ≈ 0.346574. With one row it is 0."

## Evidence for F05, and the other places repaired

For R = ∅, wire_a is the empty matrix, so T = 0 and the hub price is −∞ (4.1(a)). The real value of (√(J² + r²‖a‖²) + c_C)·ln 0 is undefined. With one row, c_C·ln 1 = 0. The two-row values were recomputed: (√10001 − 100)·ln 2 = 0.0034656 and (ln 2)/2 = 0.3465736. The OAI26lib `vol_wire` (HeckeWeil/T/VolAPI.lean, extraction line 45) gives v = 0 for every R, and the README keeps that.

The same pattern (a real logarithm of an empty count, where the library relies on ln 0 = 0) was repaired at four more places. The roadmap's own "Junk values" convention says such a statement carries the honest hypothesis.
- 7.1(a) first bullet: "For g full" → "For g full and R nonempty". OAI26lib `vol_limit` and `vol_le_hub` (VolAPI.lean lines 32–38) have no nonemptiness and use `Real.log (Nat.card R)`. The R-empty value v = 0 is the third bullet. The remarks in the Conventions and in 5.3 now say "full generators with nonempty rows".
- 7.3(j): "For g full" → "For g full and R nonempty", with "T ≠ 0, so ‖T‖_C > 0; for R empty, v(collapse g) = 0 by 7.1(a)". Source: `collapse_le` (VolAPI.lean lines 128–131).
- 6.2(3): "k summands" → "k ≥ 1 summands". 6.2(4), second and fourth bullets: "I is nonempty". A sentence says that for k = 0 or I empty the coefficients vanish, and the comparison holds at cost c by the corollary "g ← h (c) whenever T_g = 0" of (2). Source: GetsAPI.lean `of_step`, `fork`, `of_sum` (lines 102–131), with `Real.log k` and `Real.log (Nat.card I)` and no nonemptiness.
- 8.1 wire formula (under F03).

`plan.json`: target 5.3 (both tests) and targets 6.2, 7.1 and 7.3 (statements).

## F06 (P2) — applied

11.7 route: "pairs a_i under a top pair c" → "… c is one of the a_i, and every a_i other than c has intercept strictly below that of c. Then max_i a_i − c vanishes near 0, so the integral is finite by 9.3(d)". A Check gives the three examples; §9.3 joins Needs and Dependencies.

## Evidence for F06

OAI26lib HeckeWeil/Prism/Root/Scalar.lean, structure `TopTap` with `mem : ∃ i, a i = c` and `below : ∀ i, Below (a i) c` (extraction lines 70–72). Its docstring says ties must have identical placement. `TopTap.near` (lines 86–94) splits `below` into equality or a strict intercept inequality and derives that `env a − c` vanishes near 0. `scalar_eq` (lines 125–126) assumes `TopTap`.

Recomputed, with c = (0, 0) and ‖e‖ = 1:
- The pairs c and (e, −1) give the integrand (⟨e, x⟩ − 1)⁺, with integral ln Z_0(1) = 0.4586751 (9.5(f)).
- The pairs c and (e, 0) give ⟨e, x⟩⁺, whose integral is infinite (9.5 Checks: β(r)·r³ ~ 1/(πr)).
- The single pair (e, −1) gives ⟨e, x⟩ − 1, which is −1 at 0. Near 0, B_0 has density about 1/(π r⁴) in dimension 3, so ∫ 4/r² dr diverges.

The new route sentence uses the integrability of PL functions that vanish near 0 (9.3(d)), so §9.3 joins the Needs line of 11.7 and its Dependencies. `plan.json` target 11.7 gained the prerequisite `target:9.3` and the test "top pairs". Its statement is unchanged: the review notes, rightly, that the root-extraction target itself needs no change.

## C01 (small correction) — applied

3.3, old: ‖x‖_(C,s) = ‖(e^(s(i)/λ)·|x_i|)_i‖_C, the norm of K-vectors applied to a real vector. New: the explicit real formulas (Σ_i e^(2s(i)/λ)·|x_i|²)^(1/2) when the flag is on, and max_i e^(s(i)/λ)·|x_i| otherwise, with value 0 on empty X.

## Evidence for C01

The new formula agrees with OAI26lib `Tariff.Fs` (HeckeWeil/T/Generator.lean lines 65–66) and `Tariff.magnitude` (HeckeWeil/T/Defs.lean lines 81–82). For consistency, the empty value 0 was also added to ‖x‖_C in 2.1. `plan.json`: targets 2.1 and 3.3, statements and API texts. The nonarchimedean Check of 3.3 still holds: charge(max e^(s/λ)·|T_x|) = max(s(x) + λ·ln|T_x|), which is 3 at the cold tariff with s = (0, 3) and T = (1, 1).

## Checks

Dependency check (`gate --candidate … --only ArithmeticTensorProductFormula`):

```text
candidate: ArithmeticTensorProductFormula is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 62 roadmaps, 222 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections …`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The worker's design validator (`validate_plan`) returns no problems. Its summary reads: 13 layers, 49 targets, 93 tests (86 before; 7 tests added), 0 gaps.

This design has no `Suggested.lean`, so there was no elaboration and no `#check @name` binder audit. No gate failures were listed for this round. No new construction was introduced, so there was no new ownership question; the only cross-roadmap citations in changed sections are re-checked below.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | yes, at the head of #6836 (811058e) | yes | placed tensors have any finite type of legs; the empty one gives the scalar used for the empty layout |
| 7.4 | ArithmeticTensorPrices §8.1 | yes, main | yes | soft maxima, the empty family has value −∞, which the new empty case uses |
| 7.4 | OnlineConvexOptimization §3.2 | yes, main | yes | the Gibbs clause is unchanged |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 gluing and bijection | X = ∅ on S = ∅; X a singleton; X = {0,1}, S = {a}, equality; dense {0,1}²; {00,01,10}; X = {0,1}, S = ℕ, equality | ∅: layout, product 1 vs 0 points, bijection not claimed; singleton: support empty, 1 = 1; {0,1} at a: 2 = 2, 1 ≤ log₂ 2; dense: 4 = 2·2; {00,01,10}: family (10, 01) needs 11, refused; ℕ: alternating family refused | new text consistent on every instance | F01 |
| 2.2 dictionary | X = ∅, T = 0 | price −∞ on both sides (law (1)); expansion 0 on the one-point dense layout | consistent | F01 |
| 2.1 ‖x‖_C, 3.3 scored norm | K = 𝔽₂ trivial, x = 1, s = 1, λ = 1; K = ℂ, x = (3,4), s = (0, ln 2), λ = 1; empty X; cold, s = (0,3), T = (1,1) | e = 2.718282; sqrt(9 + 4·16) = 8.544004; 0; charge = ln e³ = 3 = the 3.3 Check | real-valued, reduces to ‖·‖_C at s = 0 | C01 |
| 5.3 identity-wire Check | #R = 0, 1, 2; J = 100, r‖a‖ = 1; λ = 1 archimedean | #R = 0: hub −∞, v = 0; #R = 1: hub 0; #R = 2: 0.0034656; residual (ln 2)/2 = 0.3465736, 0 at one row | consistent | F05 |
| 6.2(3), (4) | k = 0, k = 1; I empty, I a singleton | k = 0: T_g = 0, cost c by (2); k = 1: c + u₀·0 = c; I a singleton: 2u₀·ln 1 = 0 | consistent | pattern |
| 7.1(a) first bullet | #R = 0; one-row wire | #R = 0 excluded (ln 0), v = 0 by the third bullet; wire: hub 0 − (J + c_C)·0 → 0 = v | consistent | pattern |
| 7.3(j) | #R = 0; wire on 2 rows, flag on and off | #R = 0: ‖T‖_C = 0 excluded, v = 0; on: λ·ln √2 − (λ/2)·ln 2 = 0; off: 0 − 0 = 0 | consistent | pattern |
| 7.4 countable | I = ∅; I = {0}, c = 0, w = 1; I = {1,2}, c = 0, w = 2; ℕ, c_i = −i, w = 1 | −∞ (w·ln 0 undefined); soft₁(0) = 0 = ln 1; soft₂(0,0) = 2 ln 2 = 1.386294; ln v = 0.4586751, partial sum to 9 gives 0.4586297 | consistent | F02 |
| 8.1 wire fee | #R = 0; #R = 2, φ = 0, J = 1, cold | #R = 0: fee 0, RHS undefined, excluded; ln 2 = 0.693147 = 1·ln(1 + 1) | consistent | F03 pattern |
| 8.1 concatenation | one summand wire_0 + 1, J = 0, 1, 1/2 | fee 1; J = 0: 1 ≤ 0 under x/0 = 0 (excluded); J = 1: 1 ≤ 1; J = 1/2: 1 ≤ (1/2)·ln e² = 1 | J > 0 needed and sufficient here | F03 |
| 9.3(a) antitone | s = 1 at r = 0, 1, 2; s = 0 at r = 1, 2; r = −1 | 0, 0.317084, 0.018914; 0.318310, 0.019894; σ_0(1, −1) = 0.317084 (even) | antitone on (0, ∞) only | F04 |
| 10.4 countable GHZ | I = ∅; I = {1,2}, s = 0, W(u) = 1; ℕ, s_i = −i | −∞ (10.3(1)); ln 2 = 0.693147; 0.458675 | consistent | F02 |
| 11.7 top pair | c = (0,0) with {c, (e,−1)}, {c, (e,0)}, {(e,−1)} | 0.4586751; ∞; −1 at 0, nonintegrable | conditions exactly those of `TopTap` | F06 |

## For the maintainer

- No section number, layer id or proposed Lean name changed. No supplier addition was written; the package has none.
- 11.7 now also needs 9.3. This is an edge inside this roadmap only.
- Later parts of the family that cite 2.2, 7.4, 8.1 or 10.4 should read the new hypotheses: gluing only for nonempty X; a nonempty family in the countable soft maximum and the countable GHZ value; J > 0 and nonempty rows in the fee formulas.
- The review's text contained no instruction aimed at this lane.
