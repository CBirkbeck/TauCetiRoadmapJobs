Triage (claude) of REPORT-SpecialFunctionsAppell~1 at e73445f
Verdict: rejected

## Evidence

**What the roadmap asserts.** In `TauCetiRoadmap/SpecialFunctionsAppell/Suggested.lean` the anchor
is the roadmap-local copy of the principal branch of the regularized Gauss function:
`regularizedGaussHypergeometric a b c z` is `h.choose a b c z` for a witness `h` of
`∃ G, IsEulerContinuation G` when `1 - z ∈ slitPlane`, and `0` otherwise. The pin
`hasSum_regularizedAppellF1Series_fibre` (1.5) says that for `(x, y) ∈ appellBidisc` the series
`∑ₙ (α)ₙ (β′)ₙ / n! yⁿ 𝐅(α + n, β; γ + n; x)`, with `𝐅` this function, has the sum
`regularizedAppellF1Series a b b' c x y`. The file between the anchor and the pin is unchanged
between the commit the reporter read and main (the diff of the roadmap folder touches only
`STATUS.md` and `metadata.toml`).

**The report does not claim the pin is false, and it is not.** The report's only ground is that
`regularizedGaussHypergeometric` is on neither Tau Ceti main nor Mathlib. That is the state of
supply, not a defect of the statement. Checked by hand:

- *The definition is well posed.* `IsEulerContinuation G` asks that `G` be entire in `b` and in
  `c` at every `(a, z)` of the cut plane and equal `eulerIntegral` where `0 < Re b < Re c`. Two
  such functions agree on the cut plane: fix `a`, `z` and `c` with `Re c > 0`; both are entire in
  `b` and agree on the open strip `0 < Re b < Re c`, so they agree for all `b`; then for fixed `b`
  both are entire in `c` and agree on `Re c > 0`, so everywhere. A witness exists: the regularized
  Gauss function is entire in `b` and `c` on the cut plane and equals Euler's integral with the
  factor `(Γ(b) Γ(c − b))⁻¹` and principal powers for `0 < Re b < Re c` (DLMF 15.6.1; for `z` in
  the cut plane and `t ∈ [0, 1]`, `1 − zt` is off `(−∞, 0]`). So the chosen `G` is the principal
  branch on the cut plane, whichever witness `Classical.choose` picks, and the values off the cut
  plane are masked by the `if`.
- *The pin is true and follows from what the reporter proved.* For `‖x‖ < 1`, `Re (1 − x) > 0`,
  so `1 − x ∈ slitPlane` and `𝐅(α + n, β; γ + n; x)` is the principal branch at a point of the
  open unit disk, where it is the sum of the regularized Gauss series, i.e. Mathlib's
  `Complex.regularizedGaussHGFun` (read in the pinned
  `Mathlib/Analysis/SpecialFunctions/RegularizedHypergeometric.lean`: the sum of
  `regularizedGaussHGFunSeries a b c` at `z`). Hence the pin is the reporter's
  `Complex.hasSum_regularizedAppellF1Series_fiber` (read in the diff of
  TauCetiProject/TauCeti#59640: the same series and sum with `regularizedGaussHGFun` in place of
  `𝐅`, hypothesis `(x, y) ∈ appellBidisc`, all parameters) rewritten termwise by the agreement on
  the disk. The report itself states this agreement.

**The agreement and the definition are planned, by name.** The roadmap's README says in 1.5 that
the expansion is stated "with the Gauss function of SpecialFunctionsHypergeometric, which on the
unit disk is its series", and its supplier contract imports from SpecialFunctionsHypergeometric
the conventions `Complex.regularizedGaussHypergeometric` / `Complex.gaussHypergeometric` and, from
its 1.2–1.4, "the agreement with Mathlib's series `Complex.regularizedGaussHGFun` on the unit
disk", named there as "the fibres of 1.5". `TauCetiRoadmap/SpecialFunctionsHypergeometric/Suggested.lean`
carries the same definitions with `exists_isEulerContinuation` and `IsEulerContinuation.eq` as
targets. I confirmed by grep that the pinned Tau Ceti (`f98bd9c`) has no
`regularizedGaussHypergeometric` or `IsEulerContinuation` yet (it has `eulerIntegral` under
`TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/`); the header of the Appell
`Suggested.lean` says the definitions are roadmap-local copies for exactly this reason.

**Why this is a choice the roadmap may make.** Stating 1.5 with the principal branch rather than
with Mathlib's series is the roadmap's convention: one Gauss function `𝐅` throughout, the same
symbol that appears in 1.3, 1.7 and in Layers 3–6 at arguments outside the unit disk (for example
`(x − y)/(1 − y)`, `x + y − xy`, `x/(1 − y)`), where Mathlib's series is not the function. The pin
is statable (the file elaborates with its local definition) and provable: it becomes a one-line
corollary of the merged theorem once the supplier's disk agreement lands. Nothing here is false,
missing a hypothesis or unprovable; the worker proved the series form first, which is the proof's
natural intermediate step, not a correction of the roadmap.

**Taken from the reporter (not re-run):** that the restated prototype is closed by
`Complex.hasSum_regularizedAppellF1Series_fiber` and that the pull request built; I read the
theorem's statement and proof in the diff but did not elaborate it.

**Note for whoever closes the issue (no roadmap change needed).** The pin
`hasSum_regularizedAppellF1Series_fibre` remains open in its pinned form until
SpecialFunctionsHypergeometric 1.2–1.4 supplies `Complex.regularizedGaussHypergeometric` and its
agreement with `Complex.regularizedGaussHGFun` on the unit disk; the same holds for the other
statements of the file that use `𝐅` on the disk (`regularizedAppellF1Series_zero`,
`hasSum_coupled_regularizedGaussHypergeometric`).
