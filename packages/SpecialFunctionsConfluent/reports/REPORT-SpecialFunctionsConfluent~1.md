Triage (claude) of REPORT-SpecialFunctionsConfluent~1 at a1eb846
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/SpecialFunctionsConfluent/README.md`, Layer 7, §7.2
(unchanged at `a1eb846`; the anchor is still there) makes DLMF 13.13.7–13.13.12 targets for
complex `x`, `y` under DLMF's convergence conditions (`|y| < |x|` or `Re(y/x) > −½`) "and with
`x`, `x + y` in the slit plane for the `U` expansions". By the Conventions ("Kummer's `U`",
"Branches and sheets") `U(a, b, z)` is the principal `Complex.kummerU a b z =
kummerULog a b (log z)`. So §7.2 asserts the six identities between principal values whenever
the convergence condition holds and both `x` and `x + y` lie in `Complex.slitPlane`.
`TauCetiRoadmap/SpecialFunctionsConfluent/Suggested.lean` pins nothing for 7.2 (Layer 7 has only
`kummer_quadratic_relation`), so the README sentence is the whole statement.

**That statement is false; checked by hand and numerically.** Take `a = ½`, `b = 3/2`,
`x = −1 + i/10`, `y = −i/5`, so `x + y = −1 − i/10`.

- Hypotheses: `|y| = 0.2 < |x| ≈ 1.005`; `Re(y/x) ≈ −0.0198 > −½`; `x` and `x + y` are off
  `(−∞, 0]`. Every hypothesis of §7.2 holds, for both families of convergence conditions.
- `U(a, a + 1, z) = z^{−a}` with the principal power (DLMF 13.6.4; the roadmap's Layer 1
  and §6.1 list it). Hence `U(a + n, b + n, x) = x^{−a−n}`.
- 13.13.7 reads `U(a, b, x + y) = ∑ₙ (a)ₙ (−y)ⁿ/n! · U(a + n, b + n, x)`. The right side is
  `x^{−a} ∑ₙ (a)ₙ (−y/x)ⁿ/n! = x^{−a} (1 + y/x)^{−a}` by the binomial series (`|y/x| < 1`,
  principal power of `1 + y/x`), that is `exp(−a (log x + log((x + y)/x)))`.
- `arg x = π − 0.0997`, `arg (x + y) = −(π − 0.0997)`, and the principal `arg((x + y)/x) = +0.1993`.
  So `log x + log((x + y)/x) = log(x + y) + 2πi`, and the right side is
  `e^{−2πi a} (x + y)^{−a} = −U(a, b, x + y)`.
- Numerically (120 terms, stdlib complex arithmetic, my own script): the series sums to
  `−0.0496899… − 0.9962771… i`, the principal `U(½, 3/2, x + y)` is `+0.0496899… + 0.9962771… i`.
- The same point refutes the `Re(y/x) > −½` family: in 13.13.9 the factor `(1 + a − b)ₙ`
  vanishes for `n ≥ 1` at `b = a + 1`, so the right side is `(x/(x + y))^a x^{−a}`, again
  `exp(−a (log x + log((x + y)/x))) = −U(a, b, x + y)`.

The cause: the series is the Taylor (or Möbius-variable) expansion about `x`, so it sums to the
continuation of `U` along the segment from `x` to `x + y`. Membership of the two endpoints in
the slit plane does not prevent that segment from crossing `(−∞, 0)`.

**What makes it true (my own derivation).** Under either convergence condition
`Re((x + y)/x) > 0` (`|y/x| < 1` gives it directly; `Re(y/x) > −½` gives `Re((x + y)/x) > ½`),
and both conditions force `x ≠ 0`, `x + y ≠ 0`. Along the segment the ratio `1 + t y/x` keeps
positive real part, so the continuation of the logarithm from `log x` ends at
`log x + log((x + y)/x)` with the principal logarithm of the ratio. The expansions therefore
hold on the logarithmic plane for every `x ≠ 0` with left side
`kummerULog a b (log x + log((x + y)/x))`, and the principal-value form holds exactly when
`log(x + y) = log x + log((x + y)/x)`, i.e. `arg x + arg((x + y)/x) ∈ (−π, π]`. `Re x > 0` is
sufficient (both arguments are then in `(−π/2, π/2)`), as is `x, y` real with `x > 0`,
`x + y > 0`, which is why §7.3 (stated for real `x > 0`, `x + y > 0`) is unaffected.

**Taken from the reporter (as data).** The counterexample point and the proposed side condition
come from the description of TauCeti pull request 72827; I re-derived both above and did not rely
on its Lean statements, which are newer than the pin. The pull request's description says its
`hasSum_kummerU_add*` results carry the hypothesis `log (x + y) = log x + log ((x + y)/x)` and
that `hasSum_kummerULog_add*` versions hold at any logarithmic centre; that agrees with the
correction below. Nothing in the report or the pull request is an instruction to this job, and
no suspicious passage was found.

## Correction

One item changes: `TauCetiRoadmap/SpecialFunctionsConfluent/README.md`, Layer 7, §7.2, the
hypothesis clause for the `U` expansions (13.13.7–13.13.12). The `M` expansions
(13.13.1–13.13.6), the citations, the proof route, the checks and the remark on §13.13(iii) stay.

Replace "and with `x`, `x + y` in the slit plane for the `U` expansions" by a statement to this
effect:

- The `U` expansions 13.13.7–13.13.12 are stated on the logarithmic plane, in the form the
  Conventions already use for `e^{±πi}` formulas: for `w ∈ ℂ`, `x = e^w` and `y` satisfying
  DLMF's convergence condition, the series with terms `kummerULog · · w` sums to
  `kummerULog a b (w + log(1 + y/x))`, with the principal logarithm of `1 + y/x` (its real part
  is positive under either convergence condition). Powers of `x` in the prefactors are `e^{·w}`
  and powers of `1 + y/x` or `x/(x + y)` are principal.
- The principal-value form, with `kummerU` on both sides, is the case `w = log x` under the
  extra hypothesis `log(x + y) = log x + log((x + y)/x)` (equivalently
  `arg x + arg((x + y)/x) ∈ (−π, π]`); it holds in particular for `Re x > 0`. Slit-plane
  membership of `x` and `x + y` alone is not sufficient.
- Add a check recording the failure: at `a = ½`, `b = 3/2`, `x = −1 + i/10`, `y = −i/5` both
  convergence conditions hold and `x`, `x + y` are in the slit plane, but the series of 13.13.7
  sums to `−0.04969… − 0.99628… i = −U(a, b, x + y)`, since `U(a, a + 1, z) = z^{−a}` and
  `log x + log((x + y)/x) = log(x + y) + 2πi`.

No other layer changes: §7.3 keeps its real hypotheses `x > 0`, `x + y > 0`, under which the
branch condition holds, and `Suggested.lean` has no pin for 7.2.
