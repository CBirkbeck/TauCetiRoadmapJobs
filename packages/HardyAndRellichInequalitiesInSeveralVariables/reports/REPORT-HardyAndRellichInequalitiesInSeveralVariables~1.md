Triage (claude) of REPORT-HardyAndRellichInequalitiesInSeveralVariables~1 at bd89d79
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/HardyAndRellichInequalitiesInSeveralVariables/README.md`
§ 1.1 names its target `hardy_le`, and its Conventions ("Namespace") say that implementations live
in the `TauCeti` namespace while `Suggested.lean` states the prototypes in
`TauCetiRoadmap.HardyAndRellichInequalitiesInSeveralVariables`. "Scope and ownership" says the
roadmap is complete when every target is a theorem of the `TauCeti` namespace. So the roadmap asks
for a declaration `TauCeti.hardy_le` stating the several-variable inequality with power weights.
The prototype `hardy_le` of `TauCetiRoadmap/HardyAndRellichInequalitiesInSeveralVariables/Suggested.lean`
is in the roadmap's own namespace and collides with nothing; the mathematics of the statement is
not in question, and the report does not question it. The defect is the name only.

Checked myself.

- Tau Ceti main, `TauCeti/MeasureTheory/Integral/Hardy.lean`, in `namespace TauCeti`, public:
  `theorem hardy_le {p : ℝ} (hp : 1 < p) {f : ℝ → ℝ≥0∞} (hf : AEMeasurable f (volume.restrict (Ioi 0)))`
  with conclusion `∫⁻ x in Ioi 0, ((∫⁻ t in Ioc 0 x, f t) / ENNReal.ofReal x) ^ p ≤
  ENNReal.ofReal ((p / (p - 1)) ^ p) * ∫⁻ x in Ioi 0, f x ^ p`. This is the one-dimensional
  inequality of Hardy–Littlewood–Pólya, Theorem 327, proved as the case `ε = 0` of
  `TauCeti.hardy_rpow_weight_le`. It is a different theorem from target 1.1 (no dimension, no
  weight, no derivative, `p > 1` only), so `TauCeti.hardy_le` cannot be the name of target 1.1.
- The declaration is newer than the pin: the pinned Tau Ceti (`f98bd9c`, 7 December 2026) has
  `hardy_rpow_weight_le` in that file and `hardy_deriv_le` in
  `TauCeti/Analysis/Inequalities/Hardy/Integral.lean`, but no `TauCeti.hardy_le`; the file was
  extended on 9–10 December. The roadmap was therefore not wrong against its pin when written; the
  name became unusable afterwards. That is what `stale-name` covers.
- No roadmap on main names the one-dimensional theorem `hardy_le`:
  `HardyHilbertAndCarlemanInequalities` uses `sum_range_hardy_le`, `tsum_hardy_sharp`,
  `hardy_rpow_weight_le`, `hardy_deriv_le`. So the clash cannot be resolved by pointing at another
  roadmap's reserved name; the name is simply taken in the library.
- Tau Ceti main, `TauCeti/Analysis/Inequalities/Hardy/Euclidean.lean` (read at main, merged from
  the linked pull request): `theorem hardy_fderiv_rpow_weight_le {p s : ℝ} (hp : 1 ≤ p)
  (hu : ContDiff ℝ 1 u) (h : (p < finrank ℝ E + s ∧ HasCompactSupport u) ∨
  (finrank ℝ E + s < p ∧ u 0 = 0))` with the conclusion of the prototype, the integrals taken
  against an additive Haar measure `μ`. Its second alternative asks `u 0 = 0`, which follows from
  `(0 : E) ∉ tsupport u`, and `volume` on a finite-dimensional inner product space is an additive
  Haar measure, so it implies the pinned prototype. I read the statement; I did not elaborate the
  deduction of the prototype from it.
- The same clash exists for target 1.3, which the report does not mention: Tau Ceti main has a
  public `TauCeti.hardy_sharp` in `TauCeti/MeasureTheory/Integral/Hardy.lean` (the best constant
  of the one-dimensional inequality, `p > 1`, for measurable `f : ℝ → ℝ≥0∞`), while README § 1.3
  names its target `hardy_sharp`. A GitHub code search of Tau Ceti main finds no declaration named
  `hardy_lt`, `hardy_critical_unbounded`, `hardy_log_remainder`, `rellich_le`, `rellich_sharp` or
  `hardy_convex_le`; `groundState_identity` exists in `TauCeti/Analysis/Calculus/Hardy/GroundState.lean`
  (not read; presumably this roadmap's target 2.1).

Taken from the reporter: that the scratch check closing the pinned prototype from
`hardy_fderiv_rpow_weight_le` succeeded (stated in the pull request, not committed).

## Correction

The name of target 1.1 changes; its statement does not.

- Layer 1, `TauCetiRoadmap/HardyAndRellichInequalitiesInSeveralVariables/README.md` § 1.1: the
  target is named `hardy_fderiv_rpow_weight_le` instead of `hardy_le`. The name `TauCeti.hardy_le`
  belongs to the one-dimensional inequality `∫₀^∞ ((∫₀ˣ f)/x)^p ≤ (p/(p − 1))^p ∫₀^∞ f^p` on Tau
  Ceti main. The item is completed in Tau Ceti as `TauCeti.hardy_fderiv_rpow_weight_le`
  (`TauCeti/Analysis/Inequalities/Hardy/Euclidean.lean`), stated for any additive Haar measure on a
  finite-dimensional real normed space and with `u 0 = 0` in the second case; the README's
  hypotheses (inner product space, `volume`, `u` vanishing near `0`) are the special case and may
  stay as written.
- Layer 1, `TauCetiRoadmap/HardyAndRellichInequalitiesInSeveralVariables/Suggested.lean`: the
  prototype `theorem hardy_le` is renamed `hardy_fderiv_rpow_weight_le`, with the same signature
  and docstring, so that the prototype and the README name agree.
- Layer 1, § 1.3 in both files (same defect, found in triage): `hardy_sharp` is also taken on Tau
  Ceti main by the one-dimensional best-constant theorem. Rename the target in the same pattern,
  for instance `hardy_fderiv_rpow_weight_sharp`; for uniformity § 1.2 `hardy_lt` may become
  `hardy_fderiv_rpow_weight_lt`, though that name is free today.
- Other mentions of `hardy_le` in this roadmap: none besides § 1.1 and the prototype; the later
  sections cite the target as "1.1", so nothing else changes. No other roadmap on main cites this
  roadmap's `hardy_le` by name.
