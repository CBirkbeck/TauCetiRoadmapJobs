# Review of FloatingPointArithmetic (pull request #3233 at f2328c0)

**Verdict:** needs changes

**Summary.** Changes are needed for one statement: Priest's bound `|sₙ - S| ≤ 2u |S|` is false in radix 4 and above, with a four-term decimal counterexample in which no tie occurs, so the new paragraph and Check that extend it to every radix and tie rule cannot stand. All eight points of the previous review are repaired, and the repaired statements of Fast2Sum and 2Sum held in every exhaustive test I ran (six radices, eight tie rules, underflow included). There are no small corrections and no format notes; two questions for the author remain, and the three points for the human reviewers are unchanged.

## R01 (P1) — Priest's bound `2u |S|` fails in every radix above 3; the new tie-rule paragraph and Check claim it for radices 4 and 10

`abs_priestSum_sub_sum_le` is stated for any format, and the paragraph added to 6.3 (lines 487–490) says "The three statements here take any tie rule", supported by the new Check sentence (line 498) "Priest's error stays below `0.51 · 2u |S|`" in `(4, 4)` and `(10, 4)`. An implementer cannot prove the theorem: it is false whenever Fast2Sum is, that is for `β ≥ 4`. The statement itself is unchanged since the previous head, where its radix generality was left as a question; the new paragraph answers that question the wrong way.

Decimal, `p = 4` (so `u = 1/2000` and `n = 4 ≤ β ^ (p - 3) = 10`), terms `9998, 9998, -9939, -8417`, sorted by decreasing magnitude, `S = 1640`. Step 1: `t = RN(19996) = 20000`, `RN(t - s) = RN(10002) = 10000`, so the recovered error is `9998 - 10000 = -2` where the true one is `-4`; the state is `(20000, -2)`. Step 2: `y = -9941`, `t = RN(10059) = 10060`, `v = -1`, state `(10060, -1)`. Step 3: `y = -8418`, `t = 1642`, state `(1642, 0)`. The result is `1642`, the error `2 > 2u |S| = 1.64`. None of the rounded quantities is a midpoint, so this refutes the statement under every tie rule. In radix 4 with `p = 4` and ties to even (or away), the terms `-255, -255, 255, 196` give `-60` for `S = -59`, error `1 > 59/64` (`n = 4 = β ^ (p - 3)`). Random sorted sums with significands near `β ^ p` and `β ^ (p - 1)` give violations in radices 4, 5, 7, 10, 16 (ratios to `2u |S|` up to several thousand, and nonzero results for `S = 0`); the same search in radices 2 and 3, six tie rules, 150,000 sums per format in `(2, 5)`, `(2, 6)`, `(2, 8)`, `(3, 4)`, `(3, 5)`, `(3, 6)`, never exceeds `0.50 · 2u |S|`.

Smallest change: give `abs_priestSum_sub_sum_le` and its README bullet a radix hypothesis, as Fast2Sum has. Radix 2 is the classical setting of Priest's theorem (I could not read [M, Theorem 5.6] to confirm its wording); `F.radix ≤ 3` is consistent with my searches, but I know no proof for radix 3. Then restrict the sentence "The three statements here take any tie rule" and the route paragraph "to which the analyses apply" accordingly, drop `(4, 4)` and `(10, 4)` from the Priest half of the Check at line 498 and `(10, 4)` from the Check at lines 508–510, and add the decimal example above as the negative control for the radix hypothesis.

## Questions for the author

- Kahan's bound is still stated for every radix with an absolute constant, while the step `e = RN(RN(s - t) + y)` is a Fast2Sum, which loses a quantity of order `u |t|` in radix above 3 (in the example of R01, `-2` out of `-4`). Does Knuth's analysis behind [H, (4.8)] survive that loss with the constant `2`? I have no counterexample: a hill-climbing search with `n = 6` reaches `1.60`, `1.67`, `1.65` times `u ∑ |xᵢ|` in decimal with `p = 4, 5, 6` and `1.72` in `(4, 5)`; the previous review's search reached `1.99` in radix 16. I could read neither Higham nor Knuth.
- Layer 5 says [H, Lemma 3.3, p. 74] omits the condition `max(k, j) u ≤ 1/2`. That is a claim about the 1996 edition which I could not check.

## Previous findings

- R01 — repaired: "exceeds `γ_{k+j} = γ_1` and is within `γ_{k+2j} = γ_2 = 2u/(1 - 2u)` (at `u = 1/10`: `1/8`, `1/9`, `1/4`)"; recomputed, all three values agree.
- R02 — repaired: `fastTwoSum_add` takes `he : b = 0 ∨ F.exponent b ≤ F.exponent a`; the Conventions now treat `b = 0` and `a = 0`. Exhaustively, `|b| ≤ |a|` implies the hypothesis and no admitted pair fails.
- C01 — repaired: `twoSum_add` has only the no-overflow hypothesis, "with or without underflow", with a route through Hauser's lemma; 0 failures in six radices including all underflow pairs.
- C02 — repaired: "largest ratios to `u ∑ |xᵢ|`: `1.27`, `1.38`, `1.09`, `0.96`".
- C03 — repaired: the backward-error bullet cites [H, p. 90] only; 3.1 reads "R, (2.3), p. 302, in the inverse form `x = ∘ x (1 + ε) + η` and for binary64".
- C04 — repaired: "sums exactly (exhaustive)".
- N01 — repaired: ConditioningAndPerturbation is cited by name in both places; the dated search is gone.
- N02 — repaired: "Negative control (`β ≤ 3` is needed), with ties to even"; with ties downward `s = 1.9`, `t = 0.05`, exact, as the note said.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.2 `fastTwoSum_add`, hypothesis `b = 0 ∨ exponent b ≤ exponent a` | all pairs of `(2,3)`, `(3,3)`, `(2,4)`, `(3,2)` with `emin = -2, -3, 1, 0`; 7 tie rules | 1269, 15463, 5217, 2419, 1253 admitted pairs, 0 failures; 14–124 pairs with `a = 0`, `b ≠ 0` admitted by the junk value, all exact | holds |
| 4.2 `|b| ≤ |a|` implies the hypothesis | same formats | 1071, 12469, 4327, 2077 pairs with `|b| ≤ |a|`; 0 outside the hypothesis; `exponent 0 = 0 > -2 = exponent (1/4)` | holds; `Int.log_mono_right` needs `0 < r₁` |
| 4.2 `twoSum_add` without the underflow hypothesis | all pairs of `(3,3)`, `(4,2)`, `(5,2)`, `(6,2)`, `(7,2)`, `(10,2)`; 8 tie rules, 3 of them arbitrary | 24589, 10105, 27481, 60961, 66949, 533161 pairs; 13596 … 100512 with a subnormal input or intermediate; 0 failures | holds |
| 4.2 negative control, ties to even | decimal `p = 2`: `0.98 + 0.97`; radix 4 `p = 2`: `15/64 + 15/64` | `s = 2.0`, `t = -0.03`, sum `1.97`; `s = 32/64`, `t = -1/64`, sum `31/64`; ties down: `1.9 + 0.05` exact | Check true |
| Layer 5 Check, index `k + 2j` | `u = 1/10` | `u/(1-2u) = 1/8`, `γ_1 = 1/9`, `γ_2 = 1/4` | Check true |
| 3.1 locator R (2.3); 3.2 locator R (2.4) | R lines 593–598 | (2.3) is exact `= fl(·)(1 + ε) + δ`, binary64; (2.4) is exact `= fl(·)(1 + ε)`, the second model | as the README now says |
| 4.2 locators R Theorem 3.2, Algorithm 3.3, Theorem 3.4 | R lines 708–720, printed p. 305 | Theorem 3.4 assumes `|a| ≥ |b|`; Algorithm 3.3 is `y = fl(fl(a - x) + b)` | agree |
| 6.3 Kahan negative control | `x = (1,1)`, `(1,1,1)`, `(1,1,0)`; all `2^8`, `2^12` sign patterns | listed factors give `2 + 5.000u`; worst first-order coefficients `2.5`, `8/3 = 2.667`, `3.000` | Check true |
| 6.3 Kahan, six tie rules | 40,000 sums per format and rule, radices 2–16 | max error/(`u ∑ \|xᵢ\|`) `1.23`; hill-climb `1.72` | consistent with `2u`; see question |
| 6.3 cascaded, 2Sum steps by `twoSum_add` | 60,000 sums per format, radices 2, 3, 4, 5, 7, 10, 16, six tie rules | max ratio to `u\|S\| + γ_{n-1}² ∑ \|xᵢ\|`: `0.969` … `0.999` | holds |
| 6.3 `abs_priestSum_sub_sum_le` | decimal `p = 4`: `9998, 9998, -9939, -8417`; radix 4 `p = 4`: `-255, -255, 255, 196` | result `1642` vs `S = 1640`, bound `1.64`; result `-60` vs `-59`, bound `0.92`; radices 2, 3: max `0.497` | false for `β ≥ 4`: R01 |

The rows of the previous review for untouched statements stand as in that review, of `5ed7262`.

- Source locators checked against the text: 7, all into R (the changed citations): (2.3), (2.4), (2.5), Theorem 3.2, Algorithm 3.3, Theorem 3.4, (3.1). Pages agree.
- Library declarations opened at the pin: `Int.log_mono_right` (`Mathlib/Data/Int/Log.lean` line 151), `Int.log_zero_right` (line 139), `Int.log_of_right_le_zero` (line 109).
- Cross-roadmap citations resolved: ConditioningAndPerturbation (open, cited by name), IterativeMethodsForLinearSystems, EigenvalueIterations, OneStepMethodsForODEs (main). None is a supplier.
- Automatic checks: all passed. Dependency check output: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`. Nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 36 `sorry` warnings and no error; the two changed signatures were compared with the README (`he` and the absence of `hunder` agree with 4.2).
- One-tactic probe on a copy (`rfl`, `simp_all` with the definitions unfolded) for `fastTwoSum_add` and `twoSum_add`: neither closes.
- Pull request text: no sentence of the title or description is contradicted by this head (36 `sorry`, the four proved checks and the bridge, Mathlib as only supplier).
- Overlap check: read IntervalArithmeticAndVerifiedEnclosures (open); it declares local copies of the format and rounding definitions in its own namespace and names FloatingPointArithmetic §§1.1, 1.2, 2.1 as their owner; nothing shared.

Source independence: changed passages only; 7 passages compared with 1 source (R), none shared; largest share M (59 of 101 locators at the previous head; the change adds two and removes one); the arrangement was not compared again (no layer added, removed or reordered), and M and H could not be read.

Research link: Layers 4 and 6 state the error-free transformations and summation bounds of Ogita, Rump and Oishi (2005), Jeannerod and Rump (2013) and Rump (2010, §§2–3), the basis of verified numerical computation; rests on the README's references and on R §§2–3 as read.

## Not verifiable

- Every locator into [M] (Handbook of Floating-Point Arithmetic, 2nd ed.), including the new ones (p. 23; p. 181, footnote 9) and the radix in the statement of Theorem 5.6: paywalled, cited by locator only.
- Every locator into [H] (Higham, 1996 edition), including the new (4.9), p. 94: no legal copy found.
- The figures of the random experiments reported in the Checks of 6.3 (`1.65`, `0.51`) depend on the author's samples; I checked them only for consistency with my own searches.

## Source issues

- **Gap** in R at (3.1), p. 304: the source says the rounding error of a sum, difference or product of two floating-point numbers is a floating-point number, assuming only no overflow; it should be for the product also assume no underflow (in binary64, `2^(-600) · 2^(-600)` rounds to `0` with error `2^(-1200)`); affects nothing.

## For the human reviewers

- **Not tested.** [M] holds about 60 of 102 locators and [H] about 33; neither text nor table of contents could be read, so wording and arrangement were compared only with [R]. The README's locators into [M] run in page order across Layers 1–6 (pp. 16–182).
- **Licence.** The README (lines 592–605) says the Lean statements share their model with the author's own repository lean-NASC (Apache-2.0, `NASC/FloatingPoint.lean`). I did not open that repository.
- **Scope.** The README (lines 25–27) and the `Suggested.lean` docstring say consumers are meant to copy the definitions verbatim; the open roadmap IntervalArithmeticAndVerifiedEnclosures already does so. Whether later roadmaps restate or import them is a project decision.
