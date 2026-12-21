# Repair of REV-DESIGN-ArithmeticTensorProductFormulaPartIII (round 2)

The review raised four findings (F01–F04, all P2), with no small corrections and no format notes. I checked each one against the roadmap's own definitions, against ArithmeticTensorProductFormula §2.1 (board design), and against the filed text. All four are right, and all four were applied. The F02 pattern, an equality of operator norms where only an upper bound is true, was also repaired in the 1.2 Check and in the 3.3 route. Files changed: `packages/ArithmeticTensorProductFormulaPartIII/design/README.md` and `packages/ArithmeticTensorProductFormulaPartIII/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Proposed ConvexAnalysisAndDuality §3.9, route. Old: "At z = u, f(u) − f(u − x_i) ≥ g(u) − g(u − x_i) = g(x_i)…". New: each tilt keeps the slope premise with the same b (evaluate at z + n·y; the n·φ(y) cancel; take the finite sum of the limits). So Σ_i g(x_i) ≤ b at z = u, and f(u) = g(u) = Σ_i g(x_i) ≤ b. A sharpness Check was added. The plan's `gaps` detail for tilt-lemma was updated to match.

## Evidence for F01

The old step runs the wrong way. From g ≤ f and g(u) = f(u) we get f(u − x_i) ≥ g(u − x_i), and so f(u) − f(u − x_i) ≤ g(u) − g(u − x_i). The review's instance, recomputed: f is the Euclidean norm on ℝ², x_i = e_i, u = (1, 1). The tilt along u is g(z) = (z_1 + z_2)/√2. Then f(u) − f(u − e_1) = 0.414214 and g(e_1) = 0.707107, so the old inequality is false.

The repaired step is proved as follows. φ_y(z) and φ_y(z − x_i) are finite limits of decreasing sequences. Their difference is the limit of φ(z + n·y) − φ(z + n·y − x_i), since the n·φ(y) terms cancel. A finite sum of limits is the limit of the sums, and each partial sum is ≤ b by the premise at z + n·y. The other properties the route uses were each checked from the definition:
- φ_y ≤ φ (the term n = 0);
- φ_y(z + y) = φ_y(z) + φ(y) (shift the index; the infimum of a decreasing sequence is unchanged);
- additivity along w is preserved, with φ_y(w) = φ(w);
- g(0) = 0, from ℕ-homogeneity at n = 0.

These need no group structure beyond an abelian group, so the statement keeps its generality.

The new Check uses the same instance. The premise holds with b = √2: by the gradient inequality of the convex norm, |z| − |z − e| ≤ ⟨e, z⟩/|z| for z ≠ 0, and the sum is −2 at z = 0. A numerical sweep of 2·10⁵ points gave a largest value of 1.4142124 ≤ √2. The conclusion is f(u) = √2 ≤ √2, so the lemma is sharp there. The integer Checks (f = |·| on ℤ) were recomputed: the largest sums are 2 and 0, and the conclusions are 2 ≤ 2 and 0 ≤ 0.

The other uses were searched for "tilt" in the README and plan.json. 13.2(i) applies only the statement of the lemma, not its route, and is unchanged. The statement of §3.9, its "Relation to §3.1" bullet and its Needs are unchanged. The route now has the mechanism of OAI26lib HeckeWeil/T/Parity/Tilt.lean, `Sublinear.tilt_slope` and `Sublinear.slope` (OAI26lib extraction lines 90–112, as the review cites them).

## F02 (P2) — applied

14.1 route, step 3, inherited cost. Old: "ι(A) ⊗ 1 has the operator norm of ι(A)". New: "ι(A) ⊗ 1 has operator norm at most that of ι(A) (equal to it when Z is nonempty, and 0 when Z is empty)". This is the filed wording ("operator norm at most that of ι(A)", filed §14 Route), with the two cases added.

## Evidence for F02, and the other places repaired

ArithmeticTensorProductFormula §2.1 (board design) defines ‖A‖_op to be 0 when the domain is empty. Its §2.2 allows the empty layout. Definition 1.2(b) quantifies over every finite Z, so Z = ∅ is allowed.

For A = [1], ‖A‖_op = 1 but ‖A ⊗ id_∅‖_op = 0, so the equality fails. For nonempty Z, A ⊗ 1 acts column-block by column-block, so ‖(A ⊗ 1)x‖ ≤ ‖A‖·‖x‖ in both the ℓ² and the max norm, with equality at a vector supported on one block. Computed values:
- ℓ²: ‖[[1, 1]]‖ = ‖[[1, 1]] ⊗ I₂‖ = 1.414214;
- ℓ²: ‖[[1, 2], [3, 4]]‖ = ‖[[1, 2], [3, 4]] ⊗ I₂‖ = 5.464986.

The route needs only the upper bound, since t·ln is monotone and charge(0) = −∞. Fairness's inherited bound (9.1) applied to A ⊗ 1, which costs at most a for H because (A ⊗ 1_N) ⊗ 1_N′ = A ⊗ 1_(N×N′), gives a cost of at most a + t·ln‖ι(A) ⊗ 1‖_op ≤ a + t·ln‖ι(A)‖_op.

I searched the README for "operator norm", "⊗ 1" and "_op". Two other places had the same pattern:
- 1.2 Check "Local matrices cost nothing". Old: "the cold tariff gives ‖A ⊗ 1‖_op = 1". New: "≤ 1 (it is 1 when Z is nonempty, and 0 when Z is empty…)". The conclusion that A costs at most 0 stands, since charge(r) = ln r ≤ 0 for r ≤ 1 and charge(0) = −∞. The plan.json test was changed to match.
- 3.3 route, "A crude bound". Old: the eraser has "operator norm 1 with the flag off … and m^(|s|/2) with it on". New: "at most 1 … and at most m^(|s|/2)". The equality fails for an empty layout L (norm 0). It also fails with the flag on and a nonarchimedean absolute value, which Part I §2.1 allows: with the 2-adic value on ℚ, the covector (1, 1) has ℓ² operator norm 1 < √2 (computed over integer vectors). With |·| over ℝ and m = 2, |s| = 2, the norm is exactly 2 = m^(|s|/2). Law (4) needs only the bound, so the crude bound and Crude(s, W(s) + (|s| + 1)·c_C) stand.

The other operator-norm claims are on nonempty domains, and they are true:
- 1.4: the reading covector has x₀ ∈ X; the permutation matrix has T ≠ 0; the column matrix T has domain pt;
- 3.3 "The rate": the domain is pt or the expansion layout, with 2^|s| elements;
- 1.4 Check: conj(T)/‖T‖ on X = {1, 2}.

## F03 (P2) — applied

4.1 Checks, non-example. Old: "a_v = −1 at every v in s gives Σ n_v·a_v = −1 < 0". New: "gives Σ_(v∈s) n_v·a_v = −Σ_(v∈s) n_v ≤ −1 < 0, since the weights of the infinite places alone sum to 1 (for K = ℚ and s = {∞, 2} the sum is −2)". The plan.json test was changed to match.

## Evidence for F03

n_v = [K_v : ℚ_p]/[K : ℚ] (1.1 Checks: the complex place of ℚ(i) has weight 1). The infinite weights sum to 1, every weight is positive, and s contains the infinite places, so Σ_(v∈s) n_v ≥ 1. Computed:
- ℚ, s = {∞}: −1;
- ℚ, s = {∞, 2}: −2;
- ℚ(√2), s the two real places: −(1/2 + 1/2) = −1;
- ℚ(i), s = {ℂ, 1 + i}: −2.

The failure of the predicate is unchanged: Q ≡ −∞ allows Z = T^⊗n, with error 0 ≤ e^(−n). The weighted sums elsewhere in the README were also checked:
- the 1.3 Check: (1 + i), sum 0;
- the 11.2 Check: (1 + i)/3, terms −0.752039, −0.346574 and +1.098612, sum 0;
- 4.3, 11.1–11.3 and 13.2(iv): none claims a sum of weights over s.

## F04 (P2) — applied

14.1 Checks, continuity bound. Old: "for T = (3, 4) and T′ = (3, 0) it reads 1 ≤ 4". New: "… it reads 2 ≤ 4". The plan.json test "continuity bound" was changed to match.

## Evidence for F04

‖(3, 4)‖₂ = 5, ‖(3, 0)‖₂ = 3 and ‖(0, 4)‖₂ = 4, so |5 − 3| = 2 ≤ 4. The other Checks at T = (3, 4) were recomputed. 1.4 gives ln 4 = 1.386294 and ln 5 = 1.609438. soft_(1/2)(ln 3, ln 4) = (1/2)·ln(9 + 16) = ln 5. These agree with the text.

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.9 route, old termwise step | Euclidean ℝ², x_i = e_i, u = (1, 1) | f(u) − f(u − e_1) = 0.414214 vs g(e_1) = 0.707107 | false | replaced (F01) |
| §3.9 route, premise preserved by a tilt | the same, tilt along u | Σ_i (g(z) − g(z − e_i)) = 1.414214 for every z, ≤ b = 1.414214 | holds | new step |
| §3.9 tilt φ_u(z) as a limit | z = (0.3, −1.7) | n = 10, 10³, 10⁵: −0.914135, −0.989242, −0.989942 → (z_1 + z_2)/√2 = −0.989949, decreasing | holds | none |
| §3.9 statement, m = 0 | any G | premise 0 ≤ b; conclusion f(0) = 0 ≤ b | holds | none |
| §3.9 statement, torsion | G = ℤ/2 | f(2x) = 2f(x) = f(0) = 0, so f ≡ 0; premise b ≥ 0; conclusion 0 ≤ b | holds | none |
| §3.9 new sharpness Check | Euclidean ℝ², x_i = e_i | sup of premise ≈ 1.4142124 ≤ √2; value −2 at z = 0; f(u) = 1.414214 ≤ √2 | equality | Check added |
| §3.9 integer Checks | ℤ, f = abs | sup 2(abs(z) − abs(z − 1)) = 2 vs f(2) = 2; largest of the second sum = 0 vs f(0) = 0 | holds | none |
| 14.1 inherited cost | A = [1], Z = ∅ / Z = {1, 2} | ‖A ⊗ 1‖ = 0 ≤ 1 / 1 = 1 | "at most" true, equality false | F02 |
| 14.1 inherited cost, ℓ² | [[1, 1]] and [[1, 2], [3, 4]], Z = {1, 2} | 1.414214 = 1.414214; 5.464986 = 5.464986 | equal for nonempty Z | none |
| 14.1 inherited cost, ι(A) = 0 | A = 0 | cost bound a + t·ln 0 = −∞; P(0) = −∞ ≤ −∞ | holds | none |
| 1.2 Check, cold tariff | A ≠ 0 local, Z nonempty / empty | ‖A ⊗ 1‖ = 1, charge 0 / norm 0, charge −∞; −∞ ≤ −∞ + 0 | cost ≤ 0 both | "≤ 1" |
| 3.3 eraser norm | flag off, ultrametric; flag on ℝ, m = 2, abs(s) = 2; flag on 2-adic, m = 2 | ≤ 1; 2.000000 = 2; 1 < 1.414214 | equality false in general | "at most" |
| 3.3 eraser norm, X = ∅ | empty L | norm 0; both sides −∞ | holds with "at most" | "at most" |
| 4.1 non-example | ℚ, s = {∞} / {∞, 2}; ℚ(√2) real places; ℚ(i) | −1 / −2; −1; −2 | all < 0, "= −1" false | F03 |
| 14.1 continuity Check | (3, 4), (3, 0); T′ = T | abs(5 − 3) = 2 ≤ 4; 0 ≤ 0 | holds | F04 |

The changes touch no Lean name, so no `Suggested.lean` exists to update and none is due at the design stage. No new target was added, and no section number changed.

## Checks

There is no `Suggested.lean` at the design stage, so nothing was elaborated and no `#check @name` probe was run. The worker's plan validator (`design.validate_plan`) returned `[]`. The design summary reads "design of ArithmeticTensorProductFormulaPartIII: 16 layers, 35 targets, 77 tests, 7 gaps (7 for suppliers)", unchanged. The new Check belongs to a supplier addition, not to a target's tests.

Dependency check:

```text
candidate: ArithmeticTensorProductFormulaPartIII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 67 roadmaps, 243 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither check printed an UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. `roadmaps resolve` lists the same two leads as before the repair: PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9. Both are the planned supplier additions, so neither is a defect.

## For the maintainer

- No Lean names, section ids, supplier citations or gap slugs changed. Other roadmaps cite nothing that changed.
- The tilt-lemma addition (ConvexAnalysisAndDuality §3.9) is written at the package stage from the README contract and the plan's `gaps` detail. Both now carry the repaired route and the Euclidean sharpness Check, and the unit should be written from them.
- No target was added, so ownership against open pull requests stands as in the design round.

## Filed text

| filed section | roadmap location | status |
|---|---|---|
| §1 | 1.2 | same: (b) and (c) unchanged; only a Check's operator-norm value changed from "= 1" to "≤ 1" |
| §3 | 3.3 | same: statement unchanged; the route's eraser bound now reads "at most" |
| §4 | 4.1 | same: definition unchanged; the arithmetic of a Check was corrected |
| §13 | 13.2; ConvexAnalysisAndDuality §3.9 (planned addition) | reworded, as before: the filed tilt statement is unchanged; the route of the addition was corrected (F01) and still goes through iterated directional derivatives, as filed |
| §14 | 14.1 | same: the filed "operator norm at most that of ι(A)" was restored (F02); the theorem is unchanged |

## Beyond the filed text

- The tilt addition gains a Check: on ℝ² with the Euclidean norm and x_i = e_i, the lemma is sharp (b = √2), and the termwise comparison of f with its tilt fails.
- 1.2 and 14.1 now state when the operator norm of A ⊗ 1 is equal to that of A (nonempty Z) and when it is 0 (empty Z).

## Doubts about the filed text

None.
