Triage (claude) of REPORT-SpecialFunctionsParabolicCylinder~1 at 5a09918
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/SpecialFunctionsParabolicCylinder/README.md`, Conventions,
bullets "Names and argument order" and "Auxiliary names" (lines 75 and 79–82 on main, unchanged
since the commit the reporter read), pin the fully qualified library names
`TauCeti.Real.parabolicCylinderW (a x : ℝ) : ℝ`, `TauCeti.Real.parabolicCylinderWZero (a : ℝ) : ℝ`,
`TauCeti.Real.parabolicCylinderWDerivZero (a : ℝ) : ℝ` and `TauCeti.Real.gammaHalfPhase (a : ℝ) : ℝ`.
The module docstring of `TauCetiRoadmap/SpecialFunctionsParabolicCylinder/Suggested.lean`
(lines 15–17) repeats it: "`parabolicCylinderW`, its two initial-value factors and `gammaHalfPhase`
live in `TauCeti.Real`". The definitions in `Suggested.lean` (lines 513–529) are roadmap-local
copies in `TauCetiRoadmap.SpecialFunctionsParabolicCylinder`, so the Lean file itself fixes no
library namespace; only the prose does.

What I checked myself.

- The merged Tau Ceti file `TauCeti/Analysis/SpecialFunctions/ParabolicCylinder/RealSolutions.lean`
  at commit `3c82cc86d80f` (the merge of TauCeti pull request 57515, newer than the roadmap's pin
  `f98bd9c3c208`, read as data). The three definitions sit inside `namespace Real` at the root, with
  `open TauCeti` inside it and no enclosing `namespace TauCeti`; so the library names are
  `Real.parabolicCylinderWZero`, `Real.parabolicCylinderWDerivZero`, `Real.parabolicCylinderW`.
  No declaration `TauCeti.Real.parabolicCylinderW*` exists there.
- The bodies agree with the roadmap's pins term by term: `WZero a = 2 ^ (-3/4 : ℝ) *
  Real.sqrt ‖Γ(1/4 + I·a/2) / Γ(3/4 + I·a/2)‖`, `WDerivZero a = -(2 ^ (-1/4 : ℝ)) *
  Real.sqrt ‖Γ(3/4 + I·a/2) / Γ(1/4 + I·a/2)‖`, and `W a x` the real part of
  `WZero a · u₁(−ia, e^{iπ/4}x) + WDerivZero a · e^{−iπ/4} u₂(−ia, e^{iπ/4}x)` with the pinned
  `TauCeti.parabolicCylinderEven`/`Odd`. The statements of `Real.deriv_deriv_parabolicCylinderW`
  and `Real.parabolicCylinderW_mul_deriv_neg_sub` are literally those of targets 9.1 and 9.2 in
  `Suggested.lean` (lines 532–538). The defect is the namespace only; no mathematics changes.
- The fourth name is stale already at the pin: pinned Tau Ceti
  `TauCeti/Analysis/SpecialFunctions/Gamma/CriticalLine/Phase.lean` defines `gammaHalfPhase (a : ℝ) : ℝ`
  inside root `namespace Real` (lines 57–127, no `namespace TauCeti`), i.e. `Real.gammaHalfPhase`,
  with the body `∫ t in 0..a, (Complex.digamma (1/2 + t * I)).re` that `Suggested.lean` line 528
  copies. `TauCeti.Real.gammaHalfPhase` names nothing. The reporter did not list this one.
- The other `TauCeti.Real` names of the README are correct and must stay: pinned
  `TauCeti/Analysis/SpecialFunctions/Erf/Basic.lean` defines `erf` and `erfc` under
  `namespace TauCeti` / `namespace Real`, and the file on Tau Ceti's default branch still does;
  so `TauCeti.Real.erf` and `TauCeti.Real.erfc` (README lines 534, 587, 592, 1057, 1066, 1362;
  `Suggested.lean` line 291) are live names.
- The naming rubric the reporter cites (TauCetiReview `rubrics/naming.md` at `a447615b8797`, read
  as data) does say that a declaration whose first explicit argument has an existing Lean or
  Mathlib type belongs in that type's namespace and that a file opening `namespace TauCeti` then
  `namespace Foo` for such a type is to be flagged.

Why this is not a convention the roadmap may keep. A namespace is in general the roadmap's choice,
but here the Conventions section pins fully qualified names for declarations that the library has
now landed (three of them) or already had at the pin (`gammaHalfPhase`) under other names. A
consumer who follows the README finds nothing under `TauCeti.Real.parabolicCylinderW*` or
`TauCeti.Real.gammaHalfPhase`. That is a stale name in the sense of the report kind.

Taken from the reporter only: that the naming review on the Tau Ceti pull request required root
`Real`. I did not read that review thread; the verdict does not rest on it.

## Correction

Conventions of `TauCetiRoadmap/SpecialFunctionsParabolicCylinder/README.md` (no layer statement
changes; Layer 9 targets 9.1–9.3 and later already use the unqualified names):

- "Names and argument order": the real solutions of the oscillatory equation are
  `Real.parabolicCylinderW (a x : ℝ) : ℝ` (root `Real` namespace, since the first explicit argument
  is a real number), while `parabolicCylinderU`, `parabolicCylinderV`, `parabolicCylinderD` stay in
  `TauCeti`.
- "Auxiliary names": the real initial-value factors are `Real.parabolicCylinderWZero (a : ℝ) : ℝ`
  and `Real.parabolicCylinderWDerivZero (a : ℝ) : ℝ`, and the continuous phase `φ₂(a)` is
  `Real.gammaHalfPhase (a : ℝ) : ℝ` (already in Tau Ceti at the pin, to be cited as existing rather
  than as a definition this roadmap introduces). The rest of the bullet is unchanged.

Module docstring of `TauCetiRoadmap/SpecialFunctionsParabolicCylinder/Suggested.lean` (lines 15–17):
say that `parabolicCylinderW`, its two initial-value factors and `gammaHalfPhase` live in the root
`Real` namespace, not in `TauCeti.Real`. The Lean declarations of the file need no change.

Leave `TauCeti.Real.erf` and `TauCeti.Real.erfc` as they are throughout.
