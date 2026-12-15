# Review of SolitaryWavesAndBlowUp (pull request #6303 at 98088af)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 158 changed lines since `c5d46a6`. Accepted: no finding. The folder is unchanged since the previous review, which had no finding either; I recomputed every statement and every Check of the new §6.4 (stability of a set, its Lipschitz form, its form with comparison solutions, invariance, symmetries), and checked the identifications with §§6.1–6.3, §9.3 and LyapunovStabilityOfODEs §1.2, the one for §6.2 against Ohta's §2. The library names the change cites are at the pins with the stated lines, and no layer or item of the README on `main` is lost. There are three small corrections (one about untouched text) and two format notes, none blocking; they are the previous review's, which this head leaves as they were. Nothing is left for a human to decide.

## C01 — The last sentence of the statement on symmetries in §6.4 is a fact about the equation of §6.2, which §6.4 cannot list as a need because §6.2 now needs §6.4

In the symmetries item of §6.4 (README line 1436), "In §6.2 the group is that of the `T(s)`, which are isometries of `X` and map solutions to solutions" asks whoever proves the general §6.4 for a property of Ohta's abstract equation, while §6.2 waits for §6.4; neither *Needs:* line shows this. The fact is true: the `T(s)` are unitary on `X` (Ohta, arXiv:1010.1511, §2, p. 3), and by Ohta's (2.4), p. 4, `d/dt T(s)u = T(s)J𝓔′(u) = J𝓔′(T(s)u)`, so `T(s)u` is a solution whenever `u` is.

Moving the sentence into the new sentence of §6.2 (line 1274) would leave §6.4 general and put the fact with its setting, for example: "Since the `T(s)` are isometries of `X` and map solutions to solutions (Ohta, (2.4), p. 4), the statement on symmetries of §6.4 makes this the stability of §6.4 of the orbit …".

## C02 — The description says that the theorems the definitions rely on are listed under the open points, but those of §6.4 are not listed

The description says "theorems that a definition needs in order to be well defined or to identify two sets are stated as targets, listed under the open points", and its first open point names targets in four other roadmaps. §6.4 also asks for three statements to be proved: the implications between its three forms of stability, the invariance of a stable set, and the statement on symmetries, on which the new sentence of §6.2 rests. Text that would be right, added to that item: "SolitaryWavesAndBlowUp §6.4 (the implications between the three forms of stability, the invariance of a stable set, and the reduction of the stability of an orbit to data near one of its points, which §6.2 uses)".

## C03 — Untouched text: the contracts with Mathlib and Tau Ceti name revisions that are no longer the pins, and three Tau Ceti names in them do not exist at the pin

`## Exact supplier contracts`, "From Mathlib" opens with "At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`" (README line 2471), and "From Tau Ceti" names `2fd255d` (line 2518). The manifest pins `9a422c5` and `f98bd9c`, which the new items for §6.4 name correctly, so each block now names two revisions. At `f98bd9c` three names of the Tau Ceti contracts are declared nowhere:
- `ODE.exists_contDiffAt_localFlow` (lines 835 and 2565); the pin has `ODE.exists_contDiffOn_localFlow` in `Analysis/ODE/LocalFlow.lean`;
- `TauCeti.W1p.isCompactOperator_valueL_restrictL` (lines 149 and 2528); the pin has `TauCeti.W1p.isCompactOperator_value_restrictL` in `Analysis/Sobolev/W1p/LocalCompactness.lean`;
- `TauCeti.isCompact_closure_toWeakSpace` (line 2531); the pin has `TauCeti.isCompact_closure_toWeakSpace_of_isBounded` in `Analysis/Normed/Module/DoubleDual.lean`.

The three replacements are candidates by name: I did not compare their statements with the uses. A separate pull request would update both headers and the three names.

## N01 — `IsLyapunovStableSet` (README line 1392) is in code font but is declared in neither `Suggested.lean`, Tau Ceti nor Mathlib, so a reader who searches for it finds nothing. Write it in prose as a proposed name, or drop the parenthesis.

## N02 — §6.4 gives no source for its three notions. Its first notion generalises Ohta's definition of a stable bound state (arXiv:1010.1511, §2, p. 4), which §6.2 already cites; no section of this roadmap uses the form with comparison solutions, so that form would gain from a pointer to the work that uses it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.4 stability (definition) | `X₀ = ℝ × {0}` vs `ℝ²`; `𝕋 = ℝ` vs `[0, ∞)`; evolution with no solution on `𝕋` | values of Checks 1 and 3 below; with no solution on `𝕋` clause 1 fails for every `x`, so no set is stable | existence clause and `X₀` both bite | none |
| §6.4 Lipschitz ⇒ stable | `δ′ = min(δ, ε/(2C))`; `dist₀(x, 𝒜) = 0` | `dist ≤ C·dist₀ < Cδ′ ≤ ε/2 < ε`; at `dist₀ = 0`, `dist ≤ 0 < ε` | true; needs no symmetry or triangle inequality | none |
| §6.4 comparison in `𝒜` ⇒ Lipschitz; `ℬ ⊆ ℬ′` | `U(t) ∈ 𝒜`, `t ∈ I ⊆ 𝕋` | `dist(u(t), 𝒜) ≤ dist(u(t), U(t)) ≤ C dist₀(x, 𝒜)`; values in `ℬ` lie in `ℬ′` | true | none |
| §6.4 `𝒜 ⊆ ℬ ⊆ cl 𝒜`, pseudometric | infimum chain | `infDist(y, 𝒜) = infDist(y, cl 𝒜) ≤ infDist(y, ℬ) ≤ dist(y, U(t)) ≤ C dist₀` | Lipschitz stable | none |
| §6.4 invariance | `a ∈ 𝒜 ⊆ X₀` | `dist₀(a, 𝒜) ≤ dist₀(a, a) = 0 < δ` for every `ε`; so a solution on `𝕋` exists and `dist(u(t), 𝒜) < ε` for all `ε`, i.e. `0`; closure via `𝒜 ≠ ∅` | true | none |
| §6.4 symmetries | both directions; `dist₀` not symmetric | ⇒: `dist₀(x, 𝒜) ≤ dist₀(x, φ)`. ⇐: `dist₀(g⁻¹x, φ) = dist₀(x, gφ) < δ`, `g⁻¹x ∈ X₀`, `g∘v` starts at `x`, `dist(u(t), 𝒜) = dist(g⁻¹u(t), 𝒜)` | iff holds | C01 (placement only) |
| Check 1, `e^{−t}x` on `ℝ` | `t ≥ 0`; `t → −∞` | `|e^{−t}x| ≤ |x|`, so `C = 1`; `|e^{−t}x| → ∞` for `x ≠ 0` | true | none |
| Check 2, twist and rotation | `|u(0)| = r + η`, `0 < |η| < r`; point `z₀ ≠ 0` | twist: `dist(u(t), 𝒜) = |η|`; angle gap `ηt + const`, `sup |u − U| = (r + η) + r = 2r + η > C|η|` for small `η`; rotation: `|u − U| = ||x| − r|`; `z₀` moves with speed `|z₀|` resp. `1` | true | none |
| Check 3, `(e^{−t}a, e^{t}b)` | `(0, b)`, `b ≠ 0`; `(a, 0)` | `|e^{t}b| → ∞`; `|e^{−t}a| ≤ |a|`, `C = 1` | true | none |
| Check 4, `e^{t}x`, `ℬ = ℝ` | `x ≠ 0` | `|e^{t}x| → ∞`, so `{0}` unstable; `U = e^{t}x` gives `|u − U| = 0 ≤ C|x|` | true | none |
| Check 5, `TauCeti.IsLyapunovStable` | body at the pin | Lean: `dist x x₀ < δ → (forwardSolutions f x).Nonempty ∧ ∀ γ, ∀ t ≥ 0, dist (γ t) x₀ < ε`; §6.4 with `𝒜 = {x₀}`: same two clauses, `dist(x, {x₀}) = dist x x₀` | equal clause by clause | none |
| §6.4 identification with §6.1, §6.3 | NonlinearSchrodingerEquations §8.1 (`μ = −1`, `α < 4/d`: `T_max = ∞`) | §6.1: "global and `dist(u(t), 𝒪_ω) < ε`" = clauses 1–2; §6.3 second item + global existence = Lipschitz form with the same `C, δ` | true | none |
| §6.2 new sentence | Ohta §2: Definition p. 4, unitarity p. 3, (2.4) p. 4 | Ohta: `‖u₀ − φ‖_X < δ` ⇒ global and `inf_s ‖u(t) − T(s)φ‖_X < ε`; this is the right side of the symmetries statement; `T(s)` preserve `X`, the norm and solutions | true | C01 |
| §9.3 new sentence; headline `exists_energyDistSq_orbit_lt_of_lt_mul_sq` | SemilinearWaveEquations §2.1; `p = α + 1 < 1 + 4/d < p*` | every solution agrees with the maximal one on its interval, so a solution on `[0, ∞)` exists iff `T_max = ∞`; §9.3's definition is §6.4's two clauses for the orbit | true | none |
| LyapunovStabilityOfODEs §1.2 as one point | its §1.2 on main | defined with the existence clause, forward solutions on `[0, ∞)`, `dist x x₀ < δ`; = §6.4 with `𝒜 = {x₀}`, `X₀ = X = E` | true | none |
| Contract lines added | Mathlib `9a422c5`, Tau Ceti `f98bd9c` | `Metric.infDist` line 466, `infDist_closure` 568, `mem_closure_iff_infDist_zero` 578 (needs `s.Nonempty`), in `namespace Metric` under `PseudoMetricSpace`; `forwardSolutions` 52, `IsLyapunovStable` 110 | all as stated | none |
| Record, merge base vs head | layer by layer | 10 layers at both, same ids and titles; one heading added (§6.4), none removed; the 13 deleted lines are rewrapped or extended sentences with their content kept | nothing removed | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.2 | NonlinearSchrodingerEquations §5.1–§5.2 | main: "Subcritical powers", "Unconditional uniqueness" | yes | unchanged citation on a rewrapped line |
| §6.2 | VariationalMethods §1.1 | main: "Energies, admissible sets and scalar restriction" | yes (reflexivity of Hilbert spaces is stated there) | unchanged |
| §6.4 (prose) | LyapunovStabilityOfODEs §1.2 | main: "Lyapunov stability" | yes: definition with the existence clause | identification, not a need |
| §6.4 (prose) | NonlinearSchrodingerEquations §8.1 | main: "Energy bounds" | yes: `T_max = ∞` for `μ = −1`, `α < 4/d` | identification, not a need |
| §9.3 | SemilinearWaveEquations §1.1 | main: "Energy-class solutions" | yes | unchanged |
| §9.3 | SemilinearWaveEquations §2.1 | main: "Subcritical powers" | yes: maximal solution, unconditional uniqueness, blow-up alternative | used by the added sentence |
| §9.3 | SemilinearWaveEquations §3.1 | main: "Conservation of energy" | yes | unchanged |
| Scope | LyapunovStabilityOfODEs §1.2 | main | yes | — |

- Source locators checked against the text: Ohta (arXiv:1010.1511v2) §2, pp. 3–4: the setting, the Definition of stability, the unitarity of `T(s)` and (2.4) (Ohta lines 89–136). The change adds no source locator.
- Library declarations opened at the pins: 3 in Mathlib (`Topology/MetricSpace/HausdorffDistance.lean`) and 2 in Tau Ceti (`Analysis/ODE/LyapunovStability/Basic.lean`), all present; 3 untouched Tau Ceti names searched and absent (C03).
- Cross-roadmap citations resolved: 8 on main (table above), and PoincareBendixson §2.8 at this head, which cites §6.4 for the stability of a set and agrees with it (one fixed point, `𝕋 = [0, ∞)`, `X₀ = X`, `dist₀ = dist`).
- Previous review's remarks at this head (the folder has not changed since): its three small corrections and two format notes all stand, and are C01–C03, N01–N02 above. It had no finding.
- Automatic checks: all passed on this head; nothing set aside. Dependency check: `depcheck: 27 roadmaps, 115 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 27 warnings, all `declaration uses 'sorry'`, no error. The change does not touch the file, so the one-tactic probe and the `#check` comparison have nothing new to test; the downstream-use check belongs to a full review.
- Overlap check: read NonlinearSchrodingerEquations, CriticalDispersiveScattering, SemilinearWaveEquations, LyapunovStabilityOfODEs, PoincareBendixson (at this head) and PeriodicOrbitsAndThePoincareMap (open); nothing shared. LyapunovStabilityOfODEs owns equilibria of vector fields only; PoincareBendixson §2.8 owns stability of a point and cites §6.4 for sets; PeriodicOrbitsAndThePoincareMap's orbital stability is stated by neighbourhoods of a set on a manifold for the flow of a vector field; no roadmap on main or open states the stability of a set for a general evolution, so this roadmap is its owner.

Source independence: changed passages only; 7 passages (the setting, the three forms of stability, the statement on symmetries and the identification paragraph of §6.4, and the new sentence of §6.2) compared with 1 source, Ohta 2011 §2, none shared beyond what the mathematics forces; the change adds no source locator, so no source has a share; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §6.4 is the general form of the orbital stability that Layers 6 and 9 prove for Schrödinger ground states (Cazenave–Lions 1982, Weinstein 1986), abstract bound states (Grillakis–Shatah–Strauss 1987, Ohta 2011) and Klein–Gordon standing waves (Shatah 1983); it rests on the README's sources and on Ohta's §2, which I read.

## Not verifiable

- The seeded sample (§§1.4, 2.1, 2.3, 3.2, 4.2, 5.1, 5.5, 6.1, 7.1, 8.2, 8.3, 9.4, 10.1, 10.2, 10.4): none lies in text the change adds or alters, so their locators were not checked in this review of the change. §6.1 is named by the new §6.4; its statement was compared with §6.4, but its locators into Cazenave's book and Cazenave–Lions were not read (no legal copy was found by the first review of this roadmap).
- The paper the description names as the origin of §6.4 (Drivas–Elgindi–Jeong) is not cited by the README and was not read in this review.

## Source issues

- none

## For the human reviewers

- none
