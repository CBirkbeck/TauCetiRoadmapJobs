# Review of FloatingPointArithmetic (pull request #3233 at b3e21bd)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. Priest's bound is now stated in radix 2 only, in the README and in `Suggested.lean`, and it held in every radix-2 test I ran (exhaustive for three terms at `p = 5`, searches up to 128 terms at `p = 10`, seven tie rules); both new negative controls recompute as written. There is one small correction and no format note, none blocking; three questions for the author remain, and the three points for the human reviewers are unchanged.

## C01 — Priest's example gives `3` for Kahan's algorithm only under some tie rules

The Check of 6.3 on Priest's example (line 512) says "Kahan's algorithm returns `3`" without a tie rule, while the paragraph before the Checks says the statements take any tie rule, so a reader who recomputes the example with ties away from zero finds another value. For `p = 6, 10, 24`, on the terms in the stated order, I get `3` with ties to even and ties upward, `0` with ties away from zero, and `2` (the exact sum) with ties toward zero, downward and to odd; Priest's algorithm returns `2` under all six. Adding "with ties to even" to the Kahan half of the sentence makes it true as written.

## Questions for the author

- 6.3 cites Priest's algorithm twice with different locators: "Priest's doubly compensated summation [M, Algorithm 5.8, p. 180]" in the algorithms bullet (line 465) and "the Fast2Sum steps of the algorithm [M, Algorithm 5.9, p. 181]" in the new sentence (line 482). Are these two forms of the same algorithm in [M], or is one number a slip? I could not read [M].
- Kahan's bound is still stated for every radix with an absolute constant, while the step `e = RN(RN(s - t) + y)` is a Fast2Sum, which loses a quantity of order `u |t|` in radix above 3 (the mechanism of the new negative control). Does Knuth's analysis behind [H, (4.8)] survive that loss with the constant `2`? I have no counterexample, and I could read neither Higham nor Knuth.
- Layer 5 says [H, Lemma 3.3, p. 74] omits the condition `max(k, j) u ≤ 1/2`. That is a claim about the 1996 edition which I could not check.

## Previous findings

- R01 — repaired: "In radix 2, with correct rounding to nearest, terms in `numbers` sorted by decreasing magnitude, `n ≤ 2 ^ (p - 3)` and no overflow, `|sₙ - S| ≤ 2u |S|`"; the Lean theorem takes `hβ : F.radix = 2`; the tie-rule paragraph, the route and both Checks are restricted, and the decimal example is the negative control.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 6.3 `abs_priestSum_sub_sum_le` with `hβ : F.radix = 2`, exhaustive | `(2, 5)`, all sorted triples with significands `1 … 31`, three exponents, all signs; 7 tie rules (even, away, zero, down, up, odd, arbitrary) | 174,720 triples per rule; largest error/(`2u \|S\|`) `0.4848` under each rule; `S = 0` always returns `0` | holds |
| same, search with hill climbing | `(p, n ≤)` = `(5, 4)`, `(6, 8)`, `(7, 16)`, `(8, 32)`, `(10, 128)`; 40,000 sums per format and rule, 7 rules, subnormal range included | largest ratios `0.4848`, `0.4923`, `0.4961`, `0.4981`, `0.4995` | holds; agrees with the Check's `0.51` and `0.496` |
| same, boundary of `n ≤ 2 ^ (p - 3)` | `p = 2`: `2^(-1) = 1/2 < 1`; `p = 3`: `n = 1`; `p = 4`: `n = 2` | vacuous; `priestSum rnd x₀ [] = x₀`, error `0`; one step returns `RN(t + v)` with `t + v = S`, error at most `u \|S\|` | no junk case |
| 6.3 negative control, decimal `p = 4` | `9998, 9998, -9939, -8417`, 7 tie rules | `t = 20000`, `v = 9998 - 10000 = -2`; result `1642`, `S = 1640`, `2u\|S\| = 1.64`; 0 ties met | Check true |
| 6.3 negative control, radix 4 `p = 4` | `-255, -255, 255, 196`, 6 tie rules | even, away, down: `-60`; zero, up, odd: `-59`; `S = -59`, `2u\|S\| = 59/64` | Check true (ties to even, as stated) |
| 6.3 "fails in every radix `β ≥ 4`" | search, radices 3 to 16, `p = 4, 5`, `n ≤ min(β^(p-3), 12)` | a violation in each radix 4 to 16 (radix 5 only at `p = 5`; ratios from `1293` to nonzero results at `S = 0`); radix 3: `0.485`, `0.491` | consistent for radices 4–16; radix 3 open, as the README says |
| 6.3 Priest's example | `p = 6, 10, 24`, six tie rules | Priest: `2` always; Kahan: `3` (even, up), `0` (away), `2` (zero, down, odd) | Priest half true; Kahan half needs the tie rule: C01 |

The rows of the previous review for untouched statements stand as in that review, of `f2328c0`.

- Source locators checked against the text: 0 new (the diff adds locators into [M] and [H] only; see Not verifiable). The definition `priestStep` was compared with the seven-assignment form of the algorithm as I know it from the literature; it agrees.
- Library declarations opened at the pin: none new; the changed statement uses only this file's definitions.
- Cross-roadmap citations resolved: ConditioningAndPerturbation is on main, and its README excludes rounding (line 8 and line 528), as the two changed sentences say; it is not a supplier. No other roadmap, open or on main, mentions Priest's summation.
- Automatic checks: all passed on my own run. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`. Nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 36 `sorry` warnings and no error. `#check @abs_priestSum_sub_sum_le` on a copy: the elaborated type carries `F.radix = 2` and agrees with the README bullet.
- One-tactic probe on a copy (`simp_all` with `priestSum`, `priestStep`, `unitRoundoff` unfolded) for `abs_priestSum_sub_sum_le`: does not close.
- Pull request text: no sentence of the title or description is contradicted by this head ("Priest's in radix 2", 36 `sorry`, ConditioningAndPerturbation on main, Mathlib `1b1ccf4` and Tau Ceti `2fd255d` as in the manifest).
- Overlap check: read IntervalArithmeticAndVerifiedEnclosures (open); it cites FloatingPointArithmetic §§1.1, 1.2, 2.1 and 3.2 as owner of the format and rounding definitions and uses nothing of 6.3; nothing shared.

Source independence: changed passages only; 6 changed passages read, none comparable with a readable source (their locators go to M and H, which could not be read; R is not cited in them); largest share M (about 60 of 104 locators); the arrangement was not compared again (no layer added, removed or reordered).

Research link: Layers 4 and 6 state the error-free transformations and summation bounds of Ogita, Rump and Oishi (2005), Jeannerod and Rump (2013) and Rump (2010, §§2–3), the basis of verified numerical computation; rests on the README's references and on R §§2–3 as read.

## Not verifiable

- Every locator into [M] (Handbook of Floating-Point Arithmetic, 2nd ed.), including the new Algorithm 5.9, p. 181: paywalled, cited by locator only.
- Every locator into [H] (Higham, 1996 edition), including the new Algorithm 4.3, pp. 96–97, and p. 97: no legal copy found.
- The new sentence that both sources state Priest's bound in radix `β` for arithmetic with further properties they do not list: a claim about [M] and [H], not checked.
- The figures of the author's random experiments in the Checks of 6.3 (`1.65`, `0.51`, `0.496`): checked only for consistency with my own searches.

## Source issues

- none

## For the human reviewers

- **Not tested.** [M] holds about 60 of 104 locators and [H] about 35; neither text nor table of contents could be read, so wording and arrangement were compared only with [R]. The README's locators into [M] run in page order across Layers 1–6 (pp. 16–182).
- **Licence.** The README's section on prior formalization says the Lean statements share their model with the author's own repository lean-NASC (Apache-2.0, `NASC/FloatingPoint.lean`). I did not open that repository.
- **Scope.** The README's overview and the `Suggested.lean` docstring say consumers are meant to copy the definitions verbatim; the open roadmap IntervalArithmeticAndVerifiedEnclosures already does so. Whether later roadmaps restate or import them is a project decision.
