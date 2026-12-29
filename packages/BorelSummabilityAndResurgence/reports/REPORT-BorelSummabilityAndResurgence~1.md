Triage (claude) of REPORT-BorelSummabilityAndResurgence~1 at c622521
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/BorelSummabilityAndResurgence/README.md`, Layer 4,
§4.5 "Late terms", prose target "Late terms from a simple pole" (the anchor is unchanged on main):
if the minor of `a` is `c/(ξ − ω) + h(ξ)` with `h` holomorphic on `|ξ| < |ω| + η` for some `η > 0`,
then for every `η′ < η`, `aₙ = −c (n − 1)! ω^(−n) + O((n − 1)! (|ω| + η′)^(−n))`. The quantifier
"for every `η′ < η`" has no lower bound, so it includes `η′ ≤ −|ω|`, where the comparison radius
`|ω| + η′` is zero or negative. The target is prose only; `Suggested.lean` has no statement for it.

**Checked by hand: the statement as written fails.**

- Radius zero (the reporter's example, recomputed). Take `ω = c = 1`, `η = 1`, `h = exp`, which is
  entire, and `η′ = −1 < η`. With the roadmap's convention `aₙ₊₁ = n! · minor a n` and
  `1/(ξ − 1) = −∑ ξⁿ`, `exp ξ = ∑ ξⁿ/n!`, the minor coefficients are `−1 + 1/n!`, so
  `aₙ₊₁ = −n! + 1`. The main term `−c n! ω^(−(n+1))` is `−n!`, so the remainder is the constant `1`.
  The bound `(n − 1)! · 0^(−n)` is undefined, and is `0` under Lean's convention `0⁻¹ = 0`; a
  constant `1` is not `O(0)`. The statement is false there.
- Negative radius (my own example). `O` only sees `| |ω| + η′ |`, which can exceed the radius of
  holomorphy. Take `ω = c = 1`, `η = 1`, `h(ξ) = 1/(ξ − 2)`, holomorphic on `|ξ| < 2`, and
  `η′ = −11`. The coefficients of `h` are `−2^(−(n+1))`, so the remainder is `−n!/2^(n+1)` in
  `aₙ₊₁`, while the asserted bound is `O(n! · 10^(−(n+1)))`. The ratio `5^(n+1)` is unbounded, so
  the statement is false there as well.

**Checked by hand: the intended statement holds exactly when `|ω| + η′ > 0`.** For
`0 < |ω| + η′ < |ω| + η` choose `ρ` strictly between them. Cauchy's estimate on `|ξ| = ρ` gives
`|hₙ| ≤ M ρ^(−n)` for the Taylor coefficients of `h`, and
`aₙ = −c (n − 1)! ω^(−n) + (n − 1)! hₙ₋₁`, with `hₙ₋₁ = O(ρ^(−(n−1))) = O((|ω| + η′)^(−n))`. So the
only defect is the missing lower bound on `η′`. The route given in the README (Cauchy estimate for
`h`) is right.

**Secondary imprecision, same item.** `ω ≠ 0` is used (`ω^(−n)`, and `c/(ξ − ω)` must have a power
series at `0`) but not stated. It is implicit in "simple pole" and in the hypothesis that the minor,
a power series at `0`, equals `c/(ξ − ω) + h`.

**Taken from the reporter, as data.** The description of TauCeti pull request 72705 says its
theorem `DifferentiableOn.isBigO_lateTerms_remainder` assumes `η′ < η` and `0 < |ω| + η′`, and
drops `η > 0` and `ω ≠ 0`. I read the description only, not the merged Lean file; the verdict rests
on the computations above, not on that declaration.

The error is one of precision, not of substance: the intended range `0 < η′ < η` is clear from the
proof route. It is confirmed because the literal quantifier admits false instances.

## Correction

Layer 4, §4.5 of `TauCetiRoadmap/BorelSummabilityAndResurgence/README.md`, prose target "Late terms
from a simple pole": restate the item with the range of `η′` bounded below and `ω ≠ 0` explicit.

- **Late terms from a simple pole** (prose target): let `ω ≠ 0`. If the minor is
  `c/(ξ − ω) + h(ξ)` near `0`, with `h` holomorphic on `|ξ| < |ω| + η` for some `η > 0`, then for
  every `η′` with `−|ω| < η′ < η` (in particular every `0 < η′ < η`),
  `aₙ = −c (n − 1)! ω^(−n) + O((n − 1)! (|ω| + η′)^(−n))`.

The parenthetical justification (Cauchy estimate for `h`, `aₙ₊₁ = n! minor a n`, coefficients
`−c ω^(−n−1)` of `c/(ξ − ω)`), the *Needs* line and the "Late terms" check under **Checks** stay as
they are. Nothing changes in `Suggested.lean`, which has no statement for this target, or in any
other layer.
