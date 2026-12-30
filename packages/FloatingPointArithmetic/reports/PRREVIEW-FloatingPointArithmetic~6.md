# Review of FloatingPointArithmetic (pull request #10416 at 1ea7162)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `48c660c`. Accepted: the change replaces the first-order constant `2` of Kahan's bound in 6.3 by `3`, in the Summary, the target, its Checks and `exists_kahanSum_eq_sum_mul`, and every value in it recomputes in exact arithmetic: the stated twelve-bit instance does return `65568` under a consistent choice of ties (error `45`, against `2u ∑ |xᵢ| = 31.99` and `3u ∑ |xᵢ| = 47.99`), and the statement with `2` on `main` is false for every constant `C`. There are no findings and two small corrections, neither blocking; the humans are asked to note that the constant `3` rests on no refereed source.

## Previous findings

- The previous review (of an earlier pull request on this folder) had no finding, no small correction and no format note; nothing to repair. Its questions concern text this change does not touch.

## C01 — One instance at `p = 12` does not by itself contradict a bound `2u + C n u²` with `C` free; the family does

The new Check of 6.3 (README line 507) is headed "The constant `2` fails under correct rounding", and the target it tests quantifies an absolute `C` first. At `p = 12`, `n = 6` the error `45` is `2.813 u ∑ |xᵢ|`, which a bound `2u + C n u²` absorbs as soon as `C ≥ 556`; a reader who checks the Check against the target sees no contradiction.

The instance is one of a family that settles it: for `p` bits the terms `2^(p-1) + 1`, `2^p + 2`, `2^(p+1)`, `2^(p+2)`, `2^(p+3)`, `2^(p-1) - 16` give, for a suitable choice at each tie, the ratio of the error to `u ∑ |xᵢ|` equal to `2.81306`, `2.812535`, `2.8125022`, `2.81250003` at `p = 12, 16, 20, 26` (limit `45/16`), with `n = 6` fixed, so no `C` works. One clause saying that the same terms scaled with `p` keep the ratio near `45/16` would make the Check test the target as stated.

## C02 — The sentence that `2u` holds when every subtraction `s - t` is exact is neither a target nor sourced

In the Kahan target of 6.3 (README line 471), "That constant holds when every subtraction `s - t` is exact" states a second theorem in passing: it has no name, no hypotheses (which rounding, which `C`, the same `n u ≤ 1/2`?) and no locator, so an implementer cannot tell whether it is asked for. It is true to first order: with factors `1 + aᵢ`, `1 + bᵢ`, `1 + cᵢ` at `x + e`, `s + y`, `s - t`, the result is `∑ xᵢ (1 + aᵢ - cᵢ) + bₙ ∑ xᵢ + cₙ yₙ` up to second order, which gives `3u` in general and `2u` when all `cᵢ = 0` (maximising over the signs at `x = (1, 1, 1)`, `(1, 1, 0)`, `(1, -1, 1)`, `(1, 1, -1)` gives exactly `2`). Either state it as a named variant of the target with its hypotheses, or mark it as a remark with this one-line reason.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 6.3 Check, twelve-bit instance: terms and sums | `2049, 4098, 8192, 16384, 32768, 2032`, `p = 12` | all six are 12-bit numbers; `S = ∑\|xᵢ\| = 65523`; `2u∑ = 31.994`, `3u∑ = 47.990` | true |
| 6.3 Check: Kahan (`kahanSum` as in `Suggested.lean`) over all tie choices, one value per tied argument | same | reachable results `65520`, `65536`, `65568`; `65568` uses 12 distinct tied arguments, so one function `rnd` realises it; error `45` | true |
| same instance, six fixed tie rules | even, away, zero, down, odd; up | `65520` (error 3); `65536` (error 13) | "for a suitable choice at each tie" is needed and correct |
| `exists_kahanSum_eq_sum_mul` with `2` (as on `main`) | family above, `p = 12, 16, 20, 26`, `n = 6` | ratio to `u∑\|xᵢ\|`: `2.81306`, `2.812535`, `2.8125022`, `2.81250003` | false for every `C`; the change is a correction |
| `exists_kahanSum_eq_sum_mul` with `3` | all tie choices, 4000 random lists each, `n ≤ 7`, `(β, p) = (2,10), (2,14), (3,7), (10,4), (4,6)` | largest ratios `1.64`, `1.76`, `1.01`, `1.55`, `1.33`; first-order formula gives at most `3` | consistent |
| same, degenerate | `xs = []`, `[x]`, zero terms | `0 = 0`; `rnd(x) = x`, `μ = 0`; `μᵢ` free at `xᵢ = 0` | holds |
| "holds when every `s - t` is exact" | same random lists, traces with all `s - t` exact; standard model with `c = 0`, `n = 3` | largest ratios `1.53`, `1.55`, `0.98`, `0.98`, `1.13`; first-order maximum `2.000` | consistent (C02) |
| Negative control, `x = (1, 1)`, eight stated factors | `u = 10⁻⁹` | `(ŝ - 2)/u = 5.000000007` | true |
| Negative control, `n = 3` | all `2¹²` sign patterns | `(1,1,1)`: `2.6667 = 8/3`; `(1,1,0)`: `3.0000` | true |
| Summary, "`3u + O(nu²)`" against 6.3 and the Lean statement | read | `3` in both conjuncts of the Lean statement and its docstring; README the same | agree |
| "Other formalizations": the negative control of 6.3 refutes a standard-model bound with `2` (untouched, affected) | read against the changed Check | the control still gives `5/2 > 2` | still true |

- Source locators checked against the text: 0. The changed passage cites [H, (4.8), (4.9)] and [M, (5.14)] only; see Not verifiable.
- Library declarations opened at the pin: the pinned Tau Ceti has `NumericalAnalysis/FloatingPoint/` with `Format`, `Horner`, `Rounding`, `Spacing`, `Sterbenz`, `SumTree` and no module on Kahan's summation, so nothing at the pin proves or contradicts the changed target.
- Cross-roadmap citations: 6.3 cites no other roadmap (the roadmap consumes only Mathlib), so no table of supplier citations is due. BackwardErrorAnalysisOfMatrixAlgorithms and IntervalArithmeticAndVerifiedEnclosures cite §§1.1–3.2, Layer 5 and §6.1 of this roadmap, never 6.3.
- Record: the README at the merge base and at the head have the same 6 layers and headings; no item removed; no declaration added, removed or renamed. Nothing changed outside the folder but the pull request's own fingerprint record.
- Fingerprints: 6.3 is recorded `strengthened` (its conclusion changes, `2` to `3`), which is right; the 22 other units are `editorial`, and their own text is unchanged (only the Summary's `2u` became `3u`).
- Automatic checks: all passed. Dependency check: `depcheck: 158 roadmaps, 1088 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 36 `sorry` warnings and no error; no `set_option`. The changed theorem is not closed by one tactic (it is false with `2` and needs the whole analysis with `3`).
- Pull request text: the title and each computed value of the description (`65523`, `65568`, `45`, `< 32`) agree with the head and with my computation; "The README and `Suggested.lean` are corrected" agrees with the diff.
- Filed text: none found.
- Overlap check: read BackwardErrorAnalysisOfMatrixAlgorithms, IntervalArithmeticAndVerifiedEnclosures; nothing shared (both cite this roadmap as owner; no other roadmap, open or on main, states Kahan's summation). The other open pull request that touches this folder merges cleanly with this one.
- Downstream use: not repeated (a review of a change; the changed statement `exists_kahanSum_eq_sum_mul` is in `Suggested.lean` with the README's hypotheses).

Source independence: changed passages only; 3 changed passages read (the target, the new Check, the reworded negative control), none comparable with a readable text (their locators go to H and M, which could not be read; their content is computed values and a constant); largest share M; the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 4 and 6 state the error-free transformations and summation bounds of Ogita, Rump and Oishi (2005) and Rump (2010, §§2–3), and Kahan's and Priest's compensated summation after Knuth and Higham (1996), the basis of verified numerical computation; rests on the README's references and on R.

Scope: mainstream mathematics — the change adds no target and corrects one; the roadmap's statements are those of Rump, Acta Numerica 19 (2010), pp. 287–449 (venue read on its first page), Higham (SIAM, 1996) and Muller et al. (Birkhäuser, 2018), the last two as the README gives them, not opened.

## Filed text

Filed text: none found.

## Not verifiable

- [H, (4.8), p. 93, and (4.9), p. 94] and [M, (5.14), p. 180], and the new sentence that both state the bound with `2u`: neither text could be read (M is paywalled and cited by locator only; no legal copy of H was at hand).
- The description's sentence that Tau Ceti proves both bounds and that no constant below `3` works: the pull request it links is not in the pinned Tau Ceti, which has no module on Kahan's summation. The review rests on its own computation instead.
- That `3u + C n u²` holds for every format and every list: checked to first order and on the random instances of the table, not proved here.

## Source issues

- none

## For the human reviewers

- **Scope.** The constant `3` of 6.3 and the twelve-bit counterexample come from no refereed source: the README says its sources state `2u`. They are supported by the computations of this review and by a Tau Ceti pull request not yet at the pin.
- **Not tested.** [H] and [M] carry the locators of the changed passage and most locators of the README; neither could be read, so the sentence "The sources state this with `2u`" and whether [H] or [M] restrict the tie rule there were not checked.
- **Licence.** The README's section on other formalizations says the Lean statements share their model with the repository lean-NASC; not opened, and untouched by this change.
