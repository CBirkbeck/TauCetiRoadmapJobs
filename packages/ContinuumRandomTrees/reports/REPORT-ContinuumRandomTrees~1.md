Triage (claude) of REPORT-ContinuumRandomTrees~1 at 97810f3
Verdict: confirmed

## Evidence

What the roadmap asserts. In `TauCetiRoadmap/ContinuumRandomTrees/Suggested.lean` (section `Bridge`,
the "4.2: the Brownian transition density" block) the pin is

    def heatKernel (t x y : ℝ) : ℝ := gaussianPDFReal x t.toNNReal y

that is, the Gaussian density of mean `x` and variance `t` at `y`. It is used twice more in the
file: in the density of `IsBrownianBridge.map_stopAt_eq_withDensity` (4.2) and in
`killedHeatKernel` (4.3). `TauCetiRoadmap/ContinuumRandomTrees/README.md` names it in 4.2 ("Define
`heatKernel t x y = p_t(x, y)`"), in 4.3 ("With 4.2's `heatKernel t x y = p_t(x, y)`") and in the
*Needs* line of 4.3 ("4.2 (`heatKernel`)"). The roadmap files are unchanged between the commit the
reporter read (`4b96b38816b9`) and main (`97810f3`): only `PROGRESS.md`, `STATUS.md` and
`metadata.toml` differ.

What I checked in the pinned Tau Ceti (the pin of `lake-manifest.json`, not only the linked pull
request).

- `TauCeti/Analysis/PDE/HeatKernel/Basic.lean`, in `namespace TauCeti`, declares
  `def heatKernel (t : ℝ) (x : E) : ℝ := (4 * π * t) ^ (-(Module.finrank ℝ E : ℝ) / 2) * exp (-‖x‖ ^ 2 / (4 * t))`
  for a real inner product space `E`, with `heatKernel_real_apply : heatKernel t x = (4 * π * t) ^ (-(1 : ℝ) / 2) * exp (-x ^ 2 / (4 * t))`
  on the line. So `TauCeti.heatKernel` is already in the pinned library, with two arguments and
  variance `2t`.
- Mathlib's `gaussianPDFReal μ v x = (√(2 * π * v))⁻¹ * rexp (-(x - μ) ^ 2 / (2 * v))`
  (`Mathlib/Probability/Distributions/Gaussian/Real.lean`). By hand, for `t > 0`: the roadmap's
  `heatKernel t x y = (2πt)^(−1/2) exp(−(y − x)²/(2t))`, while `TauCeti.heatKernel t (y − x) = (4πt)^(−1/2) exp(−(y − x)²/(4t))`.
  They differ (at `t = 1`, `x = y = 0`: `1/√(2π)` against `1/√(4π)`); the roadmap's function is
  `TauCeti.heatKernel (t/2) (y − x)`. The two are different objects of different arity under one name.
- The pinned library already uses the existing name in probability with exactly this rescaling:
  `TauCeti/Probability/Distributions/Gaussian/HeatKernel.lean` proves
  `multivariateGaussianPDFReal m (v • 1) y = heatKernel (v / 2) (y - m)` inside
  `namespace TauCeti.Probability`. A second `heatKernel` in a sub-namespace such as
  `TauCeti.Probability` would therefore not only be a homonym with another normalization: it would
  shadow the name those files resolve.

What the report gets right and where it is imprecise. `Suggested.lean` itself elaborates, because
its `heatKernel` lives in `TauCetiRoadmap.ContinuumRandomTrees` and the file does not import the
PDE module; so "cannot be added as written" is true of the library namespace `TauCeti` (a duplicate
declaration `TauCeti.heatKernel` with a different type), not of every namespace. In substance the
report stands: the pinned name is already owned in pinned Tau Ceti by a different function, and
the pin cannot be realized under its name in the namespace where the library puts these
declarations. This is a naming defect of the pin, not a mathematical error: the definition's value
and the statements of 4.2 and 4.3 are right.

From the reporter (read as data in the merged commit linked in the job):
`TauCeti/Probability/BrownianMotion/Excursion.lean` declares, in `namespace TauCeti`,
`killedHeatKernel t x y := gaussianPDFReal x t.toNNReal y - gaussianPDFReal x t.toNNReal (-y)`,
which is the roadmap's 4.3 definition with 4.2's pin unfolded, and declares no `heatKernel`. That
agrees with the account. No other roadmap on main cites this roadmap's `heatKernel`; the other
uses of the name on main refer to the PDE kernel.

## Correction

Rename the 4.2 pin; keep its definition, its convention and every statement.

- `TauCetiRoadmap/ContinuumRandomTrees/Suggested.lean`, layer 4.2: the transition density is
  declared under a name not taken in pinned Tau Ceti, for instance
  `def brownianTransitionDensity (t x y : ℝ) : ℝ := gaussianPDFReal x t.toNNReal y`
  (Mathlib's Gaussian density of mean `x` and variance `t`, used at `t > 0`), and the density in
  `IsBrownianBridge.map_stopAt_eq_withDensity` becomes
  `fun f ↦ ENNReal.ofReal (brownianTransitionDensity (1 - (a : ℝ)) (f a) 0 / brownianTransitionDensity 1 0 0)`.
- `TauCetiRoadmap/ContinuumRandomTrees/Suggested.lean`, layer 4.3:
  `killedHeatKernel t x y = brownianTransitionDensity t x y - brownianTransitionDensity t x (-y)`;
  the name `killedHeatKernel` stays (it is free in pinned Tau Ceti and is the name already merged).
- `TauCetiRoadmap/ContinuumRandomTrees/README.md`, 4.2 ("The bridge before time `a`"), 4.3 (first
  sentence) and the *Needs* line of 4.3: the same new name in place of `heatKernel`. It is worth one
  clause in 4.2 that for `t > 0` this is the pinned `TauCeti.heatKernel (t/2) (y − x)`
  (`TauCeti/Analysis/PDE/HeatKernel/Basic.lean`, variance `2t`), so that the two normalizations are
  not confused and the PDE kernel's lemmas can be transported.

The alternative of stating 4.2 and 4.3 directly with `gaussianPDFReal x t.toNNReal`, with no named
transition density, is also sound; the rename keeps the README's `p_t(x, y)` vocabulary and changes
fewer statements.
