Triage (claude) of REPORT-TopologicalDataAnalysis~2 at e335bcb
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/TopologicalDataAnalysis/Suggested.lean` line 788
(Layer 8, section `Statistics`) declares
`def tent (p : ℝ × ℝ) (t : ℝ) : ℝ := max 0 (min (t - p.1) (p.2 - t))` in the namespace
`TauCetiRoadmap.TopologicalDataAnalysis`, and `landscape` (line 792) is built from it. The anchor
is still present at main (`e335bcb`), unchanged from the commit the reporter read.
`TauCetiRoadmap/TopologicalDataAnalysis/README.md` § 8.2 gives the same definition under the
backticked Lean name `tent`, and the **Checks** list of Layer 8 has three bullets headed `tent`.
The module docstring of `Suggested.lean` fixes where these names are to land: "The implementation
namespace of the README is `TauCeti`; the prototypes live in this roadmap's namespace." So the
roadmap asserts that target 8.2 produces a declaration `TauCeti.tent : ℝ × ℝ → ℝ → ℝ`.

**What I checked myself.**

- The pinned Tau Ceti (`lake-manifest.json`, rev `f98bd9c3c208`) already has `TauCeti.tent`:
  `TauCeti/Topology/UnitInterval/Basic.lean` line 83, inside `namespace TauCeti` (line 74),
  `def tent (t : Icc (0 : R) 1) : Icc (0 : R) 1 := ⟨min (2 * t) (2 - 2 * t), …⟩` for an ordered
  ring `R`, with `coe_tent`, `tent_zero`, `tent_one` and a continuity lemma, and it is used by
  `TauCeti/Topology/Homotopy/Trans.lean`. This is a different object (a self-map of the unit
  interval, one argument, generic `R`) from the roadmap's two-argument real function of a bar;
  neither is an instance of the other's signature, so the roadmap's `tent` cannot be declared
  under the root name `TauCeti.tent`. The collision exists at the pin, not only after it.
- `Suggested.lean` itself elaborates the name without clash only because its prototype lives in
  `TauCetiRoadmap.TopologicalDataAnalysis` and it neither opens `TauCeti` nor imports
  `TauCeti.Topology.UnitInterval.Basic` directly. So the acceptance file is statable; what is
  wrong is the name it and § 8.2 prescribe for the implementation namespace.
- The mathematics of the definition is not in question: `max 0 (min (t - b) (d - t))` is the
  standard tent of a bar, and the README's own checks (`tent (0, 2) 1 = 1`, value `0` at `0` and
  `3`, `0` on reversed pairs) hold by direct evaluation.
- The library declaration at the merge commit `925a4c3ac8a4` (read as data, newer than the pin):
  `TauCeti/Analysis/SpecialFunctions/BarTent.lean` line 48,
  `def barTent (p : ℝ × ℝ) (t : ℝ) : ℝ := max 0 (min (t - p.1) (p.2 - t))` in `namespace TauCeti`,
  body identical to the anchor; `TauCeti.landscape` there is the pinned body with `barTent` in
  place of `tent`.

**What I take from the reporter.** Only that the worker met the clash and chose the name
`barTent`. One detail of the account does not hold: § 8.3 of the README does not use the Lean
name `tent` (it speaks of `λ_k` only). The README occurrences of the name are in § 8.2 (the
definition bullet) and in the Layer 8 **Checks** list (three `tent` bullets, and the `landscape`
bullet's "zero tent" in prose).

**Why confirmed.** The roadmap names, for the implementation namespace it declares, a Lean name
that a pinned Tau Ceti declaration of another meaning already occupies. That is a wrong name in
the roadmap (kind `stale-name`), not a convention the roadmap may choose: no implementation can
honour it. The statement is right in substance; only the name needs correcting.

## Correction

Rename the tent function of a bar from `tent` to `barTent`, the name under which it now exists
in Tau Ceti (`TauCeti.barTent`), keeping the definition and every statement unchanged.

- `TauCetiRoadmap/TopologicalDataAnalysis/README.md`, Layer 8, § 8.2, first bullet: the tent
  function of a bar `(b, d)` is `barTent (b, d) t = max(0, min(t - b, d - t))`, and
  `landscape D k t` is the `k`-th largest value of `barTent` over the bars of `D`. A short remark
  that the bare name `tent` is Tau Ceti's tent map of the unit interval
  (`TauCeti.tent`, `t ↦ min (2 t) (2 - 2 t)`) explains the choice.
- Same file, Layer 8, **Checks**: the three bullets headed `tent` are headed `barTent` and their
  evaluations read `barTent (0, 2) 1 = 1`, `barTent (0, 2) 0 = 0`, `barTent (0, 2) 3 = 0`,
  `barTent (2, 0) t = 0`; the `1`-Lipschitz bullet likewise. Prose uses of the word "tent"
  (§ 8.2 route, the `landscape` and `Diagram.ofMultiset` bullets) need no change.
- `TauCetiRoadmap/TopologicalDataAnalysis/Suggested.lean`, Layer 8, section `Statistics`: the
  prototype is `def barTent (p : ℝ × ℝ) (t : ℝ) : ℝ := max 0 (min (t - p.1) (p.2 - t))` and
  `landscape` maps `fun p => barTent p t`. No headline theorem changes, since none mentions the
  tent by name. (Once the Tau Ceti pin is past `925a4c3ac8a4` the file may instead import
  `TauCeti.barTent` and `TauCeti.landscape`; that is pin maintenance and optional.)

No completed item is deleted and no other layer is affected: the name occurs nowhere else in the
roadmap's two files.
