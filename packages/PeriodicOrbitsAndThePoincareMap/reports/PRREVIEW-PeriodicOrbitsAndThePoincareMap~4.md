# Review of PeriodicOrbitsAndThePoincareMap (pull request #3907 at 8bf1ada)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (the dictionary between solutions of `x′ = f(x)` in `U` and the flow of `fieldOn U f` is now four targets of 2.1, and the Conventions sentence on periodic points now assumes `T ≠ 0`), and every statement survived the degenerate-case, numerical and elaboration checks again. There are three format notes and no small correction, none blocking. One thing is left for the human reviewers: Teschl's text could not be read in this round, so its locators and the wording comparison rest on the previous review's reading.

## N01 — The *Needs* line of 3.2 omits three declarations its route uses and lists 2.3 for a fact that needs no theorem

Steps (b) and (c) of the route of 3.2 use `contMDiffAt_iff_contMDiffOn_nhds`, `TauCeti.contMDiffAt_flowOf_flowHittingTime` (with `T := 0`) and `TauCeti.contMDiffOn_flowOf`; none is on the *Needs* line of 3.2 (lines 438–442), and the first is also missing from the Mathlib supplier contracts. All three exist at the pins. The same line gives "2.3 for `v p ≠ 0`", but `v p ≠ 0` follows from `ℓ (v p) ≠ 0` by linearity of `ℓ`, so 3.2 does not depend on 2.3. Add the three names and drop the 2.3 entry.

## N02 — "decides" in the description of 3.5 holds only for a nonzero integral

The module docstring of `Suggested.lean` (line 21) says the sign of the integral of the divergence "decides its stability", and the scope paragraph on PoincareBendixson (line 684) says 3.5 "decides the stability of such a cycle". When the integral is `0` the theorem says nothing, as the harmonic-oscillator Check of 3.5 states. "A nonzero integral of the divergence decides" would agree with the theorem.

## N03 — The four dictionary statements of 2.1 are stated in Lean for every real normed space, in the README for finite-dimensional `E`

In `Suggested.lean` the section that holds `fieldOn` and the 2.1 theorems carries no `FiniteDimensional` (lines 78–125), while the README's Conventions fix `E` finite-dimensional. The wider statements are true: the route uses only `TauCeti.isMIntegralCurveOn_flowOf`, `IsMIntegralCurveOn.subset_maximalIntegralCurveInterval` and `IsMIntegralCurveOn.eqOn_maximalIntegralCurve`, none of which assumes completeness at the pin. One clause in 2.1 saying that these four hold without finite dimension would make the two files agree. (The `T = 0` Check of 2.1 cites `TauCeti.mem_flowDomain_zero` and `TauCeti.flowOf_zero`, which do assume `CompleteSpace E`; in the wider setting the solution `η` itself gives the membership.)

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, periodic point | `T = 0`, `x′ = x²`, `p = 1` | interval `(−∞, 1)`, orbit `(0, ∞)`; the sentence now assumes `C¹` and `T ≠ 0` | true as restated | none |
| 1.1 stability on a set | rotation by `π/2`; `P` with junk values away from `p` | rotation: iterates stay on the circle, no convergence; small `W` confines iterates to where `P` is the return map | separates stable from asymptotic | none |
| 1.2 attracting fixed point | adapted-norm algebra; `x/2 + x²` from `0.1`; `x + x³` from `0.01`; `E = 0` | `|Lx|_* = θ(|x|_* − ‖x‖ + 2‖L^N x‖) ≤ θ|x|_*`; `1.33776e−19` after 60 steps; exceeds `1` at step 5007 | true; Checks true | none |
| 2.1 `contMDiff_fieldOn_iff` | `n = 0`; `U = ∅`; `|x|` on `(0, ∞)` | both sides are continuity of `f` on `U`; vacuous; both hold | true | none |
| 2.1 integral-curve equivalence | `J = {t₀}`; `J` not open; `U = ∅` | derivative within a point: `0 = o(0)` on both sides; chart of `U` is the inclusion, so no openness is used; no `γ` | true for every `J` | none |
| 2.1 solution is the flow; periodic solution | `J = (−1,1) ∪ (2,3)`, `f = 0`; `T = 0`; constant solution; incomplete `E` | flow through `0` is `0` at `5/2`, `η(5/2) = 1`; reduces to time `0`; every period; witness is `η` itself | true; interval hypothesis needed | N03 |
| 2.2 definitions | `T = 0`; `T = 2T₀` | `L = id`, `D` = projection on `ker ℓ` along `v p`; `P` = second iterate of first return | intended objects | none |
| 2.3 charpoly identity | `dim 1`; `T = 0`; example at `2π`, `4π`; harmonic oscillator | `X − 1 = (X−1)·1`; `(X−1)^(k+1)`; RK4 `L = diag(3.4873423562e−6, 1)`, `diag(1.2161556709e−11, 1)`; `D(v p) = v p − v p = 0` | true | none |
| 2.4 Liouville | example; `T = 0`; reversed field | `div f = 2 − 4r² = −2`, `e^(−4π) = 3.4873423562e−6 = det L`; `1 = 1`; RK4 `det = 286751.313 = e^(4π)` | true | none |
| 3.1 orbital stability | `K = ∅`; equilibrium; orbit equal to a circle `M` | `𝓝ˢ ∅ = ⊥`, trivially stable; Lyapunov stability; `K` open, stable | intended object | none |
| 3.2 stability iff | `T = 0`; harmonic oscillator; `T = 2T₀`; `S` arbitrary away from `p` | `T = 0`: `P = id` on `Σ`, right side always true, left can fail; oscillator both true; only `V ∩ Σ` near `p` enters | true with `0 < T` | N01 |
| 3.3 asymptotic iff | example; harmonic oscillator | `R(x) = (1 + (x⁻² − 1)e^(−4π))^(−1/2) → 1`, both sides true; oscillator both false | true | none |
| 3.4 Andronov–Witt | equilibrium; reversed field; `T = 2T₀`; circle | saddle-node equilibrium: conclusion fails, so `v p ≠ 0` is needed; `q = X − e^(4π)`; roots squared; `q = 1` | true | none |
| 3.5 planar criterion | example; reversed; harmonic oscillator | `I = −4π`, `μ = e^I < 1`; `I = 4π`, `‖P y − p‖ ≥ ((μ+1)/2)‖y − p‖`; `I = 0`, neither conclusion | true | N02 |
| 4.1 persistence | `r′ = r(1 + a − r²)`; `(1 + a)J`; `J + a·1`; `x′ = x² + a`; `n = ∞` | radius `√(1+a)`, period `2π`; charpoly `(X−1)²`; no periodic orbit for `a ≠ 0`; equilibrium vanishes for `a > 0`, so `f 0 p ≠ 0` is needed | true | none |

Downstream use: Andronov–Witt for a `C¹` field on a manifold (README headline, 3.4), 6 clauses: `C¹` field → Tau Ceti section convention; periodic point → `TauCeti.flowDomain`, `TauCeti.flowOf`; `v p ≠ 0` → hypothesis; monodromy → 2.2; factorisation and roots → Mathlib `LinearMap.charpoly`, `Polynomial.aroots`; conclusion → 3.1.
Downstream use: stability of a planar limit cycle given as a periodic solution `η` of `x′ = f(x)` (README scope paragraph on PoincareBendixson and the van der Pol cycle), 5 clauses: planar `C¹` field → `fieldOn U f`, 2.1; `η` gives a periodic point → `flowOf_fieldOn_eq_self_of_periodic` (2.1); `f (η 0) ≠ 0` → hypothesis; integral along `η` equals the integral along the flow → `flowOf_fieldOn_eq_of_isIntegralCurveOn` (2.1); conclusion → 3.1. A scratch statement with hypotheses `IsIntegralCurve η (fun _ ↦ f)`, `Function.Periodic η T`, `0 < T`, `f (η 0) ≠ 0` and a negative integral elaborates and is closed by these two targets and 3.5, with no further hypothesis.
Downstream use: hyperbolicity of a periodic orbit through its return map (HyperbolicDynamicsAndThermodynamicFormalism 7.2), 3 clauses: return map and its derivative → 2.2; action on the quotient by the field line → `ker ℓ` in 2.3; eigenvalues are the multipliers other than one copy of `1` → 2.3. A scratch application of `charpoly_monodromy_eq` to `fieldOn U f` elaborates.

- Earlier findings: R01 repaired (2.1 now states `isMIntegralCurveOn_fieldOn_iff`, `isIntegralCurveOn_flowOf_fieldOn`, `flowOf_fieldOn_eq_of_isIntegralCurveOn`, `flowOf_fieldOn_eq_self_of_periodic`, cited in the Conventions and in the *Needs* of 2.4 and 4.1); R02 repaired ("If moreover `v` is `C¹` and `T ≠ 0`, the maximal interval through `p` is all of `ℝ` and the orbit is compact (3.2, step (a))"); C01 repaired ("§10.2, p. 284", "§12.1, p. 315"); N01 repaired ("recomputed numerically and symbolically"); N02 repaired (the example carries Teschl's locators).
- Source locators checked against the text this round: 0 (see Not verifiable); the previous review read 19 at the earlier head, and the two it corrected now read as it asked.
- Library declarations opened at the pins: 63 names checked by `#check` in a scratch file (37 Mathlib, 26 Tau Ceti), all present; `TauCeti/Geometry/Manifold/Flow/Basic.lean` and `TauCeti/Geometry/Manifold/IntegralCurve/Maximal.lean` read for which lemmas assume `CompleteSpace E`; the instances `IsManifold 𝓘(ℝ, E) 1 U`, `BoundarylessManifold 𝓘(ℝ, E) U` and `T2Space U` for an open subset `U` synthesize.
- Cross-roadmap citations resolved: FlowMatching 1.2 (`IsFlowOn.det_fderiv`, hypotheses as the contract states), IterativeMethodsForLinearSystems 1.2 (`tendsto_pow_atTop_nhds_zero_iff_spectralRadius_map_lt_one`), HyperbolicDynamicsAndThermodynamicFormalism 7.2, and the scope sentences of LyapunovStabilityOfODEs, PoincareBendixson, SpecialFunctionsMathieu, HartmanGrobmanTheorem and LienardSystemsAndTheVanDerPolOscillator; all as described.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder is changed.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (13 theorems); the one-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) closes none of the 13.
- Signature pass: the 22 elaborated types were compared with the README; `monodromy` and `sectionForm` do not carry the finite-dimension, Hausdorff and manifold binders, which their bodies do not use; the 2.1 statements are wider than the README (N03); nothing else differs.
- Pull request text: title and description agree with the head (13 theorems, 9 definitions, one Tau Ceti import, the 2.1 dictionary, `0 < T` in 3.2–3.5). Automatic checks: all passed at this head; none set aside.

Overlap check: read the scope of LienardSystemsAndTheVanDerPolOscillator, HartmanGrobmanTheorem, LyapunovStabilityOfODEs and PoincareBendixson, and searched HamiltonianSystems, SingularPerturbationOfODEs and every other roadmap by object (Poincaré map, orbital stability, Floquet multipliers, attracting fixed point, Liouville's formula); nothing shared. HartmanGrobmanTheorem 1.2 owns the dichotomy of a hyperbolic linear map, not the nonlinear statement 1.2 here; FlowMatching 1.2 owns Liouville's formula for Lipschitz fields and is cited; the roadmap IncompressibleFlows (not on main) plans a differential form of Liouville's formula for time-dependent fields and is not a permitted supplier.

Source independence: 0 passages compared this round, since Teschl's text and table of contents could not be read; the previous review compared 14 passages with that one source and found none shared; largest share Teschl, all of the README's source locators; contents not compared this round (the previous review found Layers 2 and 3 cut across Teschl's §12.1 and §12.2, an order forced by 3.4 needing 2.3 and 3.5 needing 2.4).

Research link: Layers 2–3 are the Floquet-multiplier stability theory of periodic orbits (Andronov–Witt; Teschl 2012, §12.1–12.2); 2.3 is the identity behind the hyperbolic periodic orbits of HyperbolicDynamicsAndThermodynamicFormalism 7.2; Immler and Traut (2019) formalized the Poincaré map in Isabelle/HOL. Rests on the README.

## Not verifiable

- Every source locator of the seeded sample (1.1, 1.2, 2.1–2.4, 3.1–3.5, 4.1) is into Teschl's book: the sources service refused the author's preliminary version at the URL the README gives (it could not establish the page as the author's own) and the publisher's page is closed; no other copy was sought. The locators are those the previous review read against the text.
- Immler and Traut, J. Automated Reasoning 62 (2019): the text was not read.
- The credits to public Lean repositories (powerlib-personal, FormalCommons/symplectic-geometry, google-deepmind/formal-papers, LeanPool/lean-pool, lean-CKMA, atlas-lean: files, declarations, commits): the repositories were not opened.

## Source issues

- none

## For the human reviewers

- Not tested: Teschl (GSM 140), the source of every locator, could not be read in this round; wording and arrangement were not compared against it now. The previous review read it and found both independent.
- Scope: all source locators go to one graduate textbook (Teschl, §6.4, §10.2, §12.1–12.2); the only other reference is the Isabelle formalization paper of Immler and Traut.
- Licence: the README's "Prior formalization" paragraph credits six public Lean repositories as read and not used; they were not opened here. The credited declaration names differ from those of `Suggested.lean`.
