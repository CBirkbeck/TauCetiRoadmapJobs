# Review of SolitaryWavesAndBlowUp (pull request #6303 at ca3a4ca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 158 changed lines since `c5d46a6`. Accepted: no finding. I recomputed every statement and every Check of the new §6.4 (stability of a set, its Lipschitz form, its form with comparison solutions, invariance, symmetries). The identifications with §§6.1–6.3, §9.3 and LyapunovStabilityOfODEs §1.2 hold, and I checked the one for §6.2 against Ohta's definition and his (2.4). The Mathlib and Tau Ceti names the change cites are at the pins with the stated lines, and no layer or item of the README on `main` is lost. There are three small corrections (one about untouched text) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The last sentence of the statement on symmetries in §6.4 is a fact about the equation of §6.2, and §6.4 cannot list §6.2 as a need, because §6.2 now needs §6.4

In the symmetries item of §6.4 (README line 1436), "In §6.2 the group is that of the `T(s)`, which are isometries of `X` and map solutions to solutions" asks whoever proves §6.4 to prove a property of Ohta's abstract equation, while §6.2 waits for §6.4. The *Needs:* lines hide this loop. The fact itself is true: the `T(s)` are unitary on `X` (Ohta, arXiv:1010.1511, §2, p. 3), and Ohta's (2.4), `𝓔′(T(s)u) = T̃(s)𝓔′(u)` (p. 4), makes `T(s)u` a solution whenever `u` is one.

Moving the sentence into the new sentence of §6.2 (line 1274) would leave §6.4 general and put each fact with its setting. For example: "Since the `T(s)` are isometries of `X` and map solutions to solutions (Ohta, (2.4), p. 4), the statement on symmetries of §6.4 makes this the stability of §6.4 of the orbit …".

## C02 — The description says that the theorems the definitions rely on are listed under the open points, but those of §6.4 are not listed

The description says "theorems that a definition needs in order to be well defined or to identify two sets are stated as targets, listed under the open points". Its first open point names targets in four other roadmaps. §6.4 also asks for three statements to be proved: the implications between its three forms of stability, the invariance of a stable set, and the statement on symmetries, on which the new sentence of §6.2 rests. Text that would be right, added to that item: "SolitaryWavesAndBlowUp §6.4 (the implications between the three forms of stability, the invariance of a stable set, and the reduction of the stability of an orbit to data near one of its points, which §6.2 uses)".

## C03 — Untouched text: the contracts with Mathlib and Tau Ceti name revisions that are no longer the pins, and three Tau Ceti names in them do not exist at the pin

`## Exact supplier contracts`, "From Mathlib" opens with "At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`" (line 2471), and "From Tau Ceti" names `2fd255d` (line 2518). The manifest pins `9a422c5` and `f98bd9c`. The new items for §6.4 name these correctly, so each block now names two revisions. At `f98bd9c` three names of the Tau Ceti contracts do not exist:
- `ODE.exists_contDiffAt_localFlow` (lines 835 and 2565);
- `TauCeti.W1p.isCompactOperator_valueL_restrictL` (lines 149 and 2528);
- `TauCeti.isCompact_closure_toWeakSpace` (line 2531).

The pin has `ODE.exists_contDiffOn_localFlow` (`Analysis/ODE/LocalFlow.lean`), `TauCeti.W1p.isCompactOperator_value_restrictL` (`Analysis/Sobolev/W1p/LocalCompactness.lean`) and `TauCeti.isCompact_closure_toWeakSpace_of_isBounded` (`Analysis/Normed/Module/DoubleDual.lean`). These are candidates only: I did not compare their statements with the uses. A separate pull request would update both headers and the three names.

## N01 — `IsLyapunovStableSet` (README line 1392) is written in code font but is not declared in `Suggested.lean`, Tau Ceti or Mathlib, so a reader who searches for it finds nothing. Write it in prose as a proposed name, or drop the parenthesis.

## N02 — §6.4 cites no source for any of its three notions. It generalises Ohta's definition of a stable bound state (arXiv:1010.1511, §2, p. 4), which §6.2 already cites. No section of this roadmap uses the form with comparison solutions, so that form in particular would gain from a pointer to the work that uses it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.4 stability (definition) | `X₀ = ℝ × {0}` vs `ℝ²`; `𝕋 = ℝ` vs `[0, ∞)`; no solution on `𝕋` | Check 3 and Check 1 values below; with no solution on `𝕋`, clause 1 fails, so no set is stable | determines the object; existence clause bites | none |
| §6.4 Lipschitz ⇒ stable | `δ′ = min(δ, ε/(2C))`; `dist₀(x, 𝒜) = 0` | `dist ≤ C·dist₀ < ε/2 < ε`; at `dist₀ = 0`, `dist ≤ 0 < ε` | true without symmetry or triangle inequality | none |
| §6.4 comparison in `𝒜` ⇒ Lipschitz; `ℬ ⊆ ℬ′` | `U(t) ∈ 𝒜` | `dist(u(t), 𝒜) ≤ dist(u(t), U(t)) ≤ C dist₀(x, 𝒜)`; values in `ℬ` lie in `ℬ′` | true | none |
| §6.4 `𝒜 ⊆ ℬ ⊆ cl 𝒜`, pseudometric | infimum chain | `infDist(y, cl 𝒜) ≤ infDist(y, ℬ) ≤ infDist(y, 𝒜) = infDist(y, cl 𝒜)` (`Metric.infDist_closure`) | equal, so Lipschitz | none |
| §6.4 invariance | `a ∈ 𝒜 ⊆ X₀`; `dist` with `dist(a, a) ≠ 0` | `dist₀(a, 𝒜) ≤ dist₀(a, a) = 0 < δ`; `dist(u(t), 𝒜) < ε` for all `ε` gives `0`; closure needs `𝒜 ≠ ∅` (assumed) | true | none |
| §6.4 symmetries | both directions; `dist₀` not symmetric | ⇒: `dist₀(x, 𝒜) ≤ dist₀(x, φ)`; ⇐: `dist₀(g⁻¹x, φ) = dist₀(x, gφ) < δ`, `g ∘ v` starts at `x`, `g⁻¹𝒜 = 𝒜` | iff holds | C01 (placement) |
| Check 1, `e^{−t}x` on `ℝ` | `t ≥ 0`; `t → −∞` | `\|e^{−t}x\| ≤ \|x\|`, `C = 1`; `\|e^{−t}x\| → ∞` for `x ≠ 0` | true | none |
| Check 2, twist and rotation | `\|x\| = r + η`, `0 < \|η\| < r`; point `z₀ ≠ 0` | twist: `dist = \|η\|`, angle gap `ηt + const`, `sup\|u − U\| = 2r + η > C\|η\|`; rotation: `\|u − U\| = \|\|x\| − r\|`; `z₀` moves | true | none |
| Check 3, `(e^{−t}a, e^{t}b)` | `(0, b)`; `(a, 0)` | `\|e^{t}b\| → ∞`; `\|e^{−t}a\| ≤ \|a\|`, `C = 1` | true | none |
| Check 4, `e^{t}x`, `ℬ = ℝ` | `x ≠ 0`; `x = 0` | `\|e^{t}x\| → ∞`; `U = e^{t}x` gives `\|u − U\| = 0 ≤ C\|x\|` | unstable, yet comparison-stable in `ℬ` | none |
| Check 5, `TauCeti.IsLyapunovStable` | body at `Basic.lean`, Tau Ceti `f98bd9c` | both: `dist x x₀ < δ` ⇒ a forward solution exists and all stay within `ε` for `t ≥ 0`; `dist₀(x, {x₀}) = dist x x₀` | clause by clause equal | none |
| Identification, §6.1 and §6.3 | NLS §5.2 uniqueness; NLS §8.1 | §6.1 "global, `dist < ε`" = clauses 1–2; §6.3 bound plus `T_max = ∞` for `α < 4/d` = Lipschitz, constant `C` | true | none |
| §6.2 new sentence | Ohta §2, Definition p. 4; unitarity p. 3; (2.4) | Ohta: `‖u₀ − φ‖_X < δ` ⇒ global, `inf_s ‖u(t) − T(s)φ‖ < ε`; README same; `T(s)` preserve `X₀ = X`, `‖·‖_X`, solutions | true via symmetries | C01 |
| §9.3 new sentence; headline `exists_energyDistSq_orbit_lt_of_lt_mul_sq` | SemilinearWaveEquations §2.1 on main; Lean body | uniqueness and maximality give: solution on `[0, ∞)` iff `T_max = ∞`; Lean: a global solution exists, and every solution on `[0, T)` stays close | Lean matches §6.4's two clauses | none |
| LyapunovStabilityOfODEs §1.2 as one point | its §1.2 on main | `IsLyapunovStable` with existence clause, `X₀ = X = E`, `𝒜 = {x₀}`, forward solutions on `[0, ∞)` | true | none |
| Contract lines added | Mathlib `9a422c5`, Tau Ceti `f98bd9c` | `Metric.infDist` :466, `infDist_closure` :568, `mem_closure_iff_infDist_zero` :578, `namespace Metric`, `PseudoMetricSpace`; `forwardSolutions` :52, `IsLyapunovStable` :110 | all as stated | none |
| Record, merge base vs head | layer by layer | 10 layers, 10 kept with id and title; §§6.1–6.3, 9.3 statements kept; the 13 deleted lines are rewrapped with content kept | nothing removed | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.2 | NonlinearSchrodingerEquations §5.1–§5.2 | main, "Subcritical powers", "Unconditional uniqueness" | yes: maximal `H¹` solutions, conservation, uniqueness | unchanged citation, rewrapped line |
| §6.2 | VariationalMethods §1.1 | main, "Energies, admissible sets and scalar restriction" | yes: complete inner-product spaces are reflexive | unchanged |
| §9.3 | SemilinearWaveEquations §1.1 | main, "Energy-class solutions" | yes | unchanged |
| §9.3 | SemilinearWaveEquations §2.1 | main, "Subcritical powers" | yes: maximal solution, unconditional uniqueness, blow-up alternative | new use in the added sentence |
| §9.3 | SemilinearWaveEquations §3.1 | main, "Conservation of energy" | yes | unchanged |
| §6.4 (prose) | LyapunovStabilityOfODEs §1.2 | main, "Lyapunov stability" | yes | identification, not a need |
| §6.4 (prose) | NonlinearSchrodingerEquations §8.1 | main, "Energy bounds" | yes: `T_max = ∞` for `μ = −1`, `α < 4/d` | identification, not a need |
| Scope | LyapunovStabilityOfODEs §1.2 | main | yes; its scope excludes sets other than equilibria | — |

- Source locators checked against the text: Ohta (arXiv:1010.1511v2) §2, pp. 3–4: the setting, the Definition of stability and (2.4). I also read Drivas–Elgindi–Jeong (arXiv:2305.09582v3), which §6.4 does not cite: its Lyapunov stability in `L²` within a symmetry class (Lemma 3.9) is §6.4 with `X₀` a symmetry class. The change adds no source locator. None of the 15 seeded targets lies in the changed or affected text.
- Library declarations opened at the pins: Mathlib `9a422c5`: `Metric.infDist`, `Metric.infDist_closure` and `Metric.mem_closure_iff_infDist_zero` (`Topology/MetricSpace/HausdorffDistance.lean`). Tau Ceti `f98bd9c`: `TauCeti.forwardSolutions` and `TauCeti.IsLyapunovStable` (`Analysis/ODE/LyapunovStability/Basic.lean`). Also three untouched Tau Ceti names absent at the pin (C03).
- Cross-roadmap citations resolved: 8 on main (table above), and PoincareBendixson §2.8 at this head, which cites §6.4 for the stability of a set and agrees with it.
- Automatic checks: all passed on this head; nothing set aside. Dependency check: `depcheck: 24 roadmaps, 102 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 27 warnings, all `declaration uses 'sorry'`. The file is unchanged and the change adds no declaration, so neither the one-tactic probe nor the `#check` comparison has anything new to test.
- Previous review (of another pull request for this folder) had no findings. Its two corrections still stand in untouched text: the compactness clause of §10.2 is absent from `critical_sphereMinimax_of_even`, and the Conventions give `IsKleinGordonSolution` as the supplier's name. The downstream-use check belongs to a full review and was not repeated.
- Overlap check: read NonlinearSchrodingerEquations, CriticalDispersiveScattering, SemilinearWaveEquations, GeometricWaveEquations, FourierRestrictionSpacesAndKdV, LyapunovStabilityOfODEs, PoincareBendixson (at this head) and PeriodicOrbitsAndThePoincareMap (open). Nothing is shared:
  - LyapunovStabilityOfODEs owns only equilibria of `C¹` fields.
  - PoincareBendixson §2.8 owns equicontinuity at a point and cites §6.4 for sets.
  - PeriodicOrbitsAndThePoincareMap defines orbital stability by neighbourhoods for the flow of a vector field, which is another notion.
  - CriticalDispersiveScattering's "stability" is perturbation theory.
  - No roadmap on main or open states the stability of a set for a general evolution, so this roadmap, whose Layer 6 and §9.3 use it, is its owner.

Source independence: changed passages only. I compared 8 passages with 2 sources: the setting, stability, Lipschitz form, comparison form, statement on symmetries and identification paragraph of §6.4, and the new sentence of §6.2, with Ohta 2011, §2; and the definitions of §6.4 and its twist Check with Drivas–Elgindi–Jeong (arXiv:2305.09582v3, §§2–3, Lemma 3.9), which the description names as the origin. They share nothing beyond phrases the mathematics forces. The change adds no source locator, so no source has a share. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: §6.4 is the general form of the orbital stability that Layers 6 and 9 prove for Schrödinger ground states (Cazenave–Lions 1982, Weinstein 1986), abstract bound states (Grillakis–Shatah–Strauss 1987; Ohta 2011) and Klein–Gordon standing waves (Shatah 1983). This rests on the README's sources and on Ohta's §2, which I read.

## Not verifiable

- The 15 seeded targets (§§1.2, 1.4, 2.2, 2.4, 3.3, 3.4, 4.3, 5.1, 5.2, 7.1–7.3, 9.1, 9.4, 10.2): none lies in the changed or affected text, so their locators were not re-checked in this review of the change.

## Source issues

- none

## For the human reviewers

- none
