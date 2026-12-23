Triage (claude) of REPORT-SpecialFunctionsEiLiErfIncompleteGamma~1 at c8e6d01
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/SpecialFunctionsEiLiErfIncompleteGamma/Suggested.lean`
(namespace `Real`, lines 155–161) gives roadmap-local copies of two definitions the README pins as
new Tau Ceti targets:

- `expIntegralEi x = γ + Real.log |x| − Re Ein(−x)`;
- `principalLogIntegral x = expIntegralEi (Real.log x)`,

and the headline `logIntegral_eq_principalLogIntegral_sub` (8.2, for `x > 1`):
`TauCeti.Real.logIntegral x = principalLogIntegral x − principalLogIntegral 2`.
`TauCetiRoadmap/SpecialFunctionsEiLiErfIncompleteGamma/README.md` plans the same definition as
`TauCeti.Real.principalLogIntegral` in its Conventions (the naming bullet "Functions defined only
on `ℝ` live in `TauCeti.Real`" and the "Real functions" code block) and in § 8.2, with its API:
derivative `1/ln x` on `(0, 1) ∪ (1, ∞)`, the limit `0` at `0+`, 6.2.8 as the principal value with
the exclusion `(1 − ε, 1 + ε)`, and the offset identity. The README's "What this roadmap does not
own" lists, among "the real functions Tau Ceti already has", only the offset
`TauCeti.Real.logIntegral`; its supply list names only `LogIntegral/Basic.lean`. The file and the
README are unchanged in these places between the commit the reporter read (`d5679ba88256`) and
main.

**What I checked in the pinned Tau Ceti** (the pin of `lake-manifest.json`, not only the linked
pull request). The unoffset logarithmic integral is already there:

- `TauCeti/Analysis/SpecialFunctions/LogIntegral/Unoffset.lean`:
  `TauCeti.Real.li x = γ + log (log x) + ∑' n, (log x)^(n+1) / ((n+1)·(n+1)!)` (`li_def`), with
  `hasDerivAt_li` and `deriv_li` (`li′ = (log x)⁻¹` for `0 < x`, `x ≠ 1`), `tendsto_li_nhdsGT_zero`
  (`li → 0` at `0+`), and `logIntegral_eq_li_sub_li_two {x} (hx : 1 < x) : logIntegral x = li x − li 2`;
- `TauCeti/Analysis/SpecialFunctions/LogIntegral/PrincipalValue.lean`:
  `tendsto_integral_inv_log_principalValue` (for `1 < x`,
  `∫₀^{1−ε} dt/log t + ∫_{1+ε}^x dt/log t → li x` as `ε → 0+`), which is the README's 6.2.8 with
  the exclusion symmetric in `t`, and `li_exp`
  (`li (exp y) = γ + log |y| + ∫₀^y (e^u − 1)/u du` for every real `y`).

So the definition and every `li` statement of § 8.2 (derivative, limit at `0+`, principal value,
offset identity) exist at the roadmap's own pin under `li` names; the roadmap was already stale
against its pin, independently of the later pull request.

**The two functions are equal on all of `ℝ`** (my own computation). From the roadmap's
`Ein(z) = ∫₀¹ (1 − e^{−zs})/s ds`, expanding the exponential and integrating termwise gives
`Ein(z) = ∑_{n ≥ 1} (−1)^{n+1} zⁿ/(n·n!)` (DLMF 6.6.4), hence for real `y`,
`Ein(−y) = −∑_{n ≥ 1} yⁿ/(n·n!)`, which is real, and

`expIntegralEi y = γ + Real.log |y| + ∑_{n ≥ 1} yⁿ/(n·n!)` for every real `y`.

With `y = Real.log x` and Mathlib's `Real.log (Real.log x) = Real.log |Real.log x|`
(`Real.log_abs`), the right side is `li x` after reindexing `n ↦ n + 1`. Both sides are the same
function of `y = Real.log x` alone, so the junk values agree too: at `x = 1` and `x = 0`
(`y = 0`) both are `γ`, and for `x < 0` both use `Real.log x = Real.log |x|`. Hence
`principalLogIntegral = TauCeti.Real.li` as functions `ℝ → ℝ`, and
`logIntegral_eq_principalLogIntegral_sub` is, statement for statement, the pinned
`TauCeti.Real.logIntegral_eq_li_sub_li_two`.

**From the reporter, read as data.** The commit `473db58` of Tau Ceti (the linked pull request
shows as closed; the job gives that commit as its merge) contains
`TauCeti/Analysis/SpecialFunctions/ExpIntegral/Ei.lean`, where `TauCeti.Real.expIntegralEi` has
the body pinned by the roadmap verbatim and
`li_eq_expIntegralEi_log (x : ℝ) : li x = expIntegralEi (Real.log x)` is stated for every real
`x` with no hypothesis. I read both statements there; they match the computation above. I did not
elaborate that file.

**Why this is an error and not a choice.** A roadmap builds on what Tau Ceti has and imports it by
name; it does not plan it again. The README applies that rule to the offset `logIntegral` but
misses the unoffset `li` in the same folder, and plans a second definition of the same function.
The mathematics of the roadmap's statements is right; only the planned name and ownership are
wrong. No other roadmap on main uses `principalLogIntegral`; the open pull requests that carry
this roadmap's folder carry the same text.

## Correction

The roadmap should use Tau Ceti's `TauCeti.Real.li` for DLMF's `li` and not plan
`principalLogIntegral`. Items changed:

- **`Suggested.lean`, definitions for Layers 7–10.** Drop the local `Real.principalLogIntegral`;
  import `TauCeti.Analysis.SpecialFunctions.LogIntegral.Unoffset` and use `TauCeti.Real.li`.
- **`Suggested.lean`, headline 8.2 "The two logarithmic integrals".** The offset identity is the
  pinned `TauCeti.Real.logIntegral_eq_li_sub_li_two` and is no longer a target. The 8.2 headline
  that remains to prove is the link between the roadmap's `Ei` and the existing `li`, for every
  real `x` with no hypothesis: `TauCeti.Real.li x = Real.expIntegralEi (Real.log x)` (DLMF 6.2.8;
  Tau Ceti now has it as `TauCeti.Real.li_eq_expIntegralEi_log`).
- **README, Conventions.** In the naming bullet, the functions defined only on `ℝ` that the
  roadmap adds are `expIntegralEi`, `voigtU`, `voigtV`, `voigtH`; DLMF's `li` is Tau Ceti's
  `TauCeti.Real.li`. In the "Real functions" block, remove the `principalLogIntegral` line and
  say instead that `li` is the existing `TauCeti.Real.li`, related to `Ei` by the theorem
  `li x = expIntegralEi (Real.log x)`.
- **README, Layer 8, § 8.2.** "`li` is `TauCeti.Real.li`". The item keeps its content, restated:
  the target is `li x = Ei(ln x)` for all real `x`; the derivative of `li`, its limit at `0+`,
  6.2.8 as the principal value with the exclusion `(1 − ε, 1 + ε)`, and
  `logIntegral x = li x − li 2` are cited from Tau Ceti (`hasDerivAt_li`,
  `tendsto_li_nhdsGT_zero`, `tendsto_integral_inv_log_principalValue`,
  `logIntegral_eq_li_sub_li_two`) rather than planned. The parenthetical about the exclusion
  symmetric in `ln t` stays as background. In the Checks, `li(e) = Ei(1)` and the enclosure of
  `li(2)` are read with `TauCeti.Real.li`. The *Needs* line adds
  `LogIntegral/Unoffset.lean` and `LogIntegral/PrincipalValue.lean`.
- **README, "What this roadmap does not own" and the supply list.** Add the unoffset
  `TauCeti.Real.li` with its API (`LogIntegral/Unoffset.lean`, `LogIntegral/PrincipalValue.lean`,
  `LogIntegral/Bounds.lean`) next to the offset `TauCeti.Real.logIntegral`.

Any later item of the README that writes `li` in prose (for instance the zero and enclosures of
8.5) needs no change beyond reading `li` as `TauCeti.Real.li`.
