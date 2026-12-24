Triage (claude) of REPORT-LocalLimitTheorems~1 at 3ae0c80
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the last Check of §3.2 (Layer 3) of
`TauCetiRoadmap/LocalLimitTheorems/README.md`: "for Bernoulli summands no power of `|φ|` is
integrable, `charFunDensity` of the law of `Zₙ` is the zero function, and the error at `x = 0` is
`n_σ²(0) > 0` for every `n`." No restriction on the parameter is made in that Check. The roadmap
does not use "Bernoulli" to mean `0 < p < 1` tacitly: the Check of §1.1 writes "with parameter
`p ∈ (0, 1)`" when it needs it, §2.1 states `0 < p < 1` as a hypothesis, and the last Check of §2.1
treats `p = 0` and `p = 1` as Bernoulli cases in which "the variance is `0`, so the normal density
is the zero function". The pinned Tau Ceti name the roadmap cites,
`iIndepFun.hasLaw_sum_bernoulli`, likewise takes `p` in the closed unit interval. So the Check, as
written, covers `p ∈ {0, 1}`. The text is unchanged between the commit the reporter read and main
(the README has one commit in its history).

**The Check at `p ∈ {0, 1}`, worked by hand.** The summands are almost surely constant, so
`σ² = Var[X 0; P] = 0`. By the roadmap's own Conventions ("Normal densities": "For `v = 0` it is the
zero function") `n_σ²` is the zero function; in pinned Mathlib this is `gaussianPDFReal_zero_var`
(`gaussianPDFReal m 0 = 0`), which I read in
`Mathlib/Probability/Distributions/Gaussian/Real.lean`, where `gaussianPDFReal μ v x` is
`(√(2πv))⁻¹ · exp(−(x − μ)²/(2v))`. Hence `n_σ²(0) = 0`, not `> 0`. The law of `Zₙ` is the point
mass at `0` (for `n ≥ 1`, `Sₙ = n m` almost surely; `Z₀ = 0`), its characteristic function is the
constant `1`, which is not integrable, so `charFunDensity` is the zero function (the Conventions,
"Densities by inversion", and the docstring of `charFunDensity` in pinned Tau Ceti,
`TauCeti/Analysis/Bochner/CharFun/Inversion.lean`). The error at `x = 0` is `|0 − 0| = 0` for every
`n`, and the uniform convergence conclusion of §3.2 holds trivially. The third clause of the Check
is false there.

**The Check at `0 < p < 1`, worked by hand.** `|φ(t)|² = 1 − 2p(1 − p)(1 − cos t)` is continuous,
`2π`-periodic and equal to `1` on `2πℤ`, so no power `|φ|^ν` is integrable (this holds for
`p ∈ {0, 1}` too, where `|φ| = 1`). The characteristic function of `Zₙ` has modulus
`|φ(t/√n)|ⁿ`, periodic and not almost everywhere zero for `n ≥ 1`, and constant `1` for `n = 0`;
it is not integrable and `charFunDensity` vanishes. `σ² = p(1 − p) > 0`, so
`n_σ²(0) = (2πp(1 − p))^(−1/2) > 0`, and the error at `0` is that constant for every `n`. So the
Check is right exactly for `0 < p < 1`; its first two clauses are right for every `p ∈ [0, 1]`.

**What the Check is for.** At `p ∈ {0, 1}` the smoothing hypothesis is still not dispensable: the
first conclusion of §3.2 (the law of `Zₙ` is `volume.withDensity` of its `charFunDensity`) fails for
every `p`, since the law is a probability measure and `withDensity` of the zero function is the
zero measure. Only the second conclusion (uniform convergence) survives in the degenerate case.

**Taken from the reporter (read as data, not relied on for the verdict).** In the merged commit
linked by the job, `not_localLimit_density_bernoulli` is stated with hypotheses `0 < p` and `p < 1`
and concludes the negation of the uniform convergence statement with
`gaussianPDFReal 0 (Var[X 0; P]).toNNReal`; `charFunDensity_bernoulli` (inversion density of every
`Zₙ` is `0`) and `not_integrable_norm_charFun_bernoulliMeasure_pow` are stated for every `p` in the
unit interval. These agree with the hand computation above. The names are newer than the pin and
are not in the pinned Tau Ceti.

`Suggested.lean` has no Bernoulli statement in Layer 3 and is not affected; the statement
`localLimit_density` of §3.2 itself is not in question.

## Correction

One item changes: the fourth Check of §3.2 (Layer 3) in
`TauCetiRoadmap/LocalLimitTheorems/README.md`. Nothing in `Suggested.lean`, in the statement or
route of §3.2, or in any other layer changes.

The Check should say: the smoothing hypothesis is needed. For Bernoulli summands with any
parameter `p ∈ [0, 1]`, no power of `|φ|` is integrable and `charFunDensity` of the law of `Zₙ` is
the zero function for every `n`, so the first conclusion fails (the law of `Zₙ` is a probability
measure, not the zero measure). For `0 < p < 1` the second conclusion fails as well:
`σ² = p(1 − p) > 0` and the error at `x = 0` is `n_σ²(0) = (2πp(1 − p))^(−1/2) > 0` for every `n`.
For `p ∈ {0, 1}` the variance is `0`, `n_σ²` is the zero function by the Conventions, and the error
is `0`, so only the first conclusion fails there.

A shorter acceptable form restricts the existing sentence to `0 < p < 1` (as the Check of §1.1
already does) and keeps the rest of its wording.
