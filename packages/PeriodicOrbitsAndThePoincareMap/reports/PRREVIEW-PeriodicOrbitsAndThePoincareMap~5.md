# Review of PeriodicOrbitsAndThePoincareMap (pull request #3907 at 9560739)

**Verdict:** accepted

**Summary.** Accepted: no finding. The move of the Poincaré map, its derivative and the multiplier identity to Tau Ceti's declarations is sound: every cited declaration exists at the pins with the hypotheses the README states, the routes of 1.2, 2.4, 3.4, 3.5 and 4.1 go through against them, and all source locators were read against Teschl's text. There are one small correction and four format notes, none blocking (three of the format notes were already raised on the previous head). Nothing mathematical is left for a human to decide; the usual scope and licence facts are listed at the end.

## C01 — 4.1 assumes the parameter space `Λ` finite-dimensional, but neither its route nor the continuation theorem it rests on uses that

An implementer or a consumer with a Banach space of parameters (a space of perturbing fields, say) would read 4.1 as not covering them. In the statement of 4.1 (line 550) and in `exists_contDiff_periodicOrbit` (`Suggested.lean`, line 249), `Λ` carries `FiniteDimensional ℝ Λ`. The route uses `Λ` only as the model of the parameter manifold `Λ₀` in `TauCeti.exists_contMDiffAt_closedOrbit_continuation`, which asks for a complete model space of the parameters (`TauCeti/Geometry/Manifold/Flow/Parametric.lean`, `[CompleteSpace F]`), in `TauCeti.Manifold.contMDiffAt_tangentBundle_opens_iff`, which has no dimension hypothesis, and in continuity arguments. The README's own description of the continuation theorem ("indexed by a manifold modelled on a Banach space") says as much. The statement would be at its natural generality with `[CompleteSpace Λ]` in place of `[FiniteDimensional ℝ Λ]`; if the finite-dimensional form is kept on purpose, a clause saying so would do.

## N01 — The *Needs* line of 3.2 still omits two declarations its route uses

Steps (b) and (c) of the route of 3.2 use `contMDiffAt_iff_contMDiffOn_nhds` (line 379) and `TauCeti.contMDiffOn_flowOf` (line 394); neither is on the *Needs* line of 3.2 (lines 350–354). Both are in the supplier contracts and exist at the pins. The entry for 2.3 that the previous review asked to drop is gone.

## N02 — "decides" in the description of 3.5 holds only for a nonzero integral

The module docstring of `Suggested.lean` (line 20) and the scope paragraph on PoincareBendixson (README line 691) say the sign of the integrated divergence "decides" the stability of the cycle; for integral `0` the theorem says nothing, as the harmonic-oscillator Check of 3.5 states. "A nonzero integral … decides" would agree with the theorem. (Raised on the previous head; unchanged.)

## N03 — The 2.1 statements are stated in Lean for every real normed space, in the README for finite-dimensional `E`

The section of `Suggested.lean` holding `fieldOn` and the five theorems of 2.1 (lines 79–126) has no `FiniteDimensional`, while the Conventions fix `E` finite-dimensional. The wider statements are true (the cited `TauCeti.isMIntegralCurveOn_flowOf`, `IsMIntegralCurveOn.subset_maximalIntegralCurveInterval` and `IsMIntegralCurveOn.eqOn_maximalIntegralCurve` assume no completeness at the pin). One clause in 2.1 saying that these hold without finite dimension would make the two files agree. (Raised on the previous head; unchanged.)

## N04 — One Tau Ceti name is written without its namespace

`Manifold.contMDiffAt_tangentBundle_opens_iff` (4.1 *Needs*, line 568; route, line 588; supplier contracts, line 867) is declared as `TauCeti.Manifold.contMDiffAt_tangentBundle_opens_iff`. Every other Tau Ceti declaration in the `TauCeti` namespace is written with the prefix.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 stability on a set (Teschl §10.2, p. 284) | rotation by `π/2`; junk values of `P` away from `p` | rotation: iterates stay on circles, no convergence; small `W` keeps iterates where `P` is the return map; text read at its p. 284 | separates stable from asymptotic; locator right | none |
| 1.2 attracting fixed point (Thm 10.1, p. 283) | `x/2 + x²` from `0.1`; `x + x³` from `0.01`; `E = 0`; adapted norm | `1.33776·10⁻¹⁹` after 60 steps; exceeds `1` at step 5007; `|Lx|_* = θ(|x|_* − ‖x‖ + θ^(−N)‖L^N x‖) ≤ θ|x|_*`; source: `C¹`, concludes "attracting" | true; Checks true; source assumes more, as the README says | none |
| 2.1 fields on an open set | `n = 0`; `U = ∅`; `J = {t₀}`; `J = (−1,1) ∪ (2,3)`, `f = 0` | both sides continuity of `f` on `U`; vacuous; derivative within a point imposes nothing; flow `0` at `5/2` against `η(5/2) = 1` | true; interval hypothesis needed | N03 |
| 2.2 monodromy (Lemma 12.1, p. 316; Thm 12.4, p. 317) | example at `2π`, `4π`; `T = 0`; harmonic oscillator | `R_T′(1) = e^(−2T)`: `diag(3.4873·10⁻⁶, 1)`, `diag(1.2162·10⁻¹¹, 1)`; identity; `(X − 1)²`; Teschl's example p. 318 gives the same matrix | intended object; locators right | none |
| 2.4 Liouville ((12.11), p. 318) | example; `T = 0`; `T = −2π`; `T < 0` substitution | `div f = −2`, `e^(−4π) = 3.4873423562·10⁻⁶ = det`; `1 = 1`; `e^(4π) = 286751.31`; `−∫₀^(−T) h(−s) ds = ∫₀^T h` | true for every `T` | none |
| 3.1 orbital stability (§12.1, p. 315) | `K = M` a circle; equilibrium | `𝓝ˢ univ = ⊤`, stable and attracting; reduces to Lyapunov stability with existence for `t ≥ 0` | intended object; locator right | none |
| 3.2 stability iff (Lemma 12.2, p. 317) | `T = 0`; harmonic oscillator; `T = 2T₀`; dimension 1 | `T = 0`: `P = id` on `Σ`, right side always true; oscillator both true; `P₁²` stable iff `P₁` stable; `Σ = {p}` near `p`, both true | true with `0 < T`; source proof omits the converse, as stated | N01 |
| 3.3 asymptotic iff (Lemma 12.2, p. 317) | example; harmonic oscillator | `R(1.2) = 1.00000053279` by formula and by RK4; both sides true; oscillator both false | true | none |
| 3.4 Andronov–Witt (Cor. 12.3 with Thm 12.4, p. 317) | example; reversed field; `x′ = x², y′ = −y` at `0`; circle; `T = 2T₀` | `q = X − e^(−4π)`; `q = X − e^(4π)`; equilibrium with charpoly `(X−1)(X−e^(−T))`, unstable, so `v p ≠ 0` needed; `q = 1`; roots squared | true | none |
| 3.5 planar criterion (Lemma 12.6, p. 319) | example; reversed; oscillator; saddle equilibrium | `I = −4π`, `μ = e^I < 1`; `I = 4π`, `‖Py − p‖ ≥ ((μ+1)/2)‖y − p‖`; `I = 0` neither; `I = T·tr < 0` yet unstable | true; source states both parts | N02 |
| 4.1 persistence (Lemma 12.7, p. 319) | `r′ = r(1+a−r²)`, `a = −0.3, 0.2`; `(1+a)J`; `J + a`; `T = 0` in dimension 1; `n = ∞` | return error `4·10⁻¹⁵`, `1·10⁻¹⁴`; charpoly `(X−1)²`; no periodic orbit for `a ≠ 0`; `X − 1` passes the hypothesis but `T′ > 0` fails, so `0 < T` needed | true; source assumes hyperbolic, as stated | C01 |
| Determinant remark in Scope (Cor. 12.5, p. 318) | evaluate at `0` | `(−1)^d det L = −(−1)^(d−1) det N` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, on 2.4 | FlowMatching 1.2 | yes, on main | yes: Liouville's formula for `IsFlowOn`, same hypotheses as the contract | not on a *Needs* line; the declaration consumed is Tau Ceti's `TauCeti.IsFlowOn.det_fderiv` |
| Scope, on 1.2 | IterativeMethodsForLinearSystems 1.2 | yes, on main | yes: `G^k → 0` iff the complex spectral radius is below one, for real `G` | consumed as Tau Ceti's `Matrix.isTopologicallyNilpotent_iff_spectralRadius_map_lt_one` |
| Scope, neighbours | HyperbolicDynamicsAndThermodynamicFormalism 7.2 | yes, on main | yes: the API item on hyperbolic periodic orbits reads as described | not a supplier |

Downstream use: Andronov–Witt for a `C¹` field (README headline, 3.4), 6 clauses: `C¹` field → Tau Ceti section convention; periodic point → `TauCeti.flowDomain`, `TauCeti.flowOf`; `v p ≠ 0` → hypothesis; monodromy → 2.2; factorisation and roots → Mathlib `LinearMap.charpoly`, `Polynomial.aroots`; conclusion → 3.1. A probe application to `fieldOn U f` through `contMDiff_fieldOn_iff` elaborates with no further hypothesis.
Downstream use: stability of a planar limit cycle given as a periodic solution `η` (scope paragraph on PoincareBendixson and the van der Pol cycle), 5 clauses: planar `C¹` field → `fieldOn`, 2.1; `η` gives a periodic point → `flowOf_fieldOn_eq_self_of_periodic`; `f (η 0) ≠ 0` → hypothesis; integral along `η` equals the integral along the flow → `flowOf_fieldOn_eq_of_isIntegralCurveOn`; conclusion → 3.1. A ten-line probe proof from these two targets and 3.5 elaborates.
Downstream use: hyperbolicity of a periodic orbit through its return map (HyperbolicDynamicsAndThermodynamicFormalism 7.2), 3 clauses: return map and derivative → `TauCeti.flowTransition`, `TauCeti.returnDerivative`; action transverse to the field → `TauCeti.normalReturnDerivative`; eigenvalues are the multipliers other than one copy of `1` → `TauCeti.charpoly_mfderiv_flowOf_eq_X_sub_one_mul`.

- Format notes of the previous review: N01 partly repaired (the 2.3 entry is gone; two names still missing, N01 above); N02 not repaired ("decides its stability" stands); N03 not repaired (no clause in 2.1). It had no finding and no small correction.
- Source locators checked against the text: 14 (Teschl §6.4 and Lemma 6.9, pp. 196–197; Thm 10.1, p. 283; §10.2, p. 284; §12.1, p. 315; Lemma 12.1, p. 316; Lemma 12.2, Cor. 12.3, Thm 12.4, p. 317; example, Cor. 12.5, (12.11), p. 318; Lemma 12.6, example, Lemma 12.7, p. 319; Thms 12.8–12.10), all right.
- Library declarations opened at the pins: 24 Mathlib and 18 Tau Ceti names by `#check`; 19 further Tau Ceti declarations read in source with their hypotheses (`Flow/ReturnDerivative.lean`, `Flow/Monodromy.lean`, `Flow/Parametric.lean`, `Tangent/Restriction.lean`, `Dynamics/Flow/OfLipschitz.lean`, `Interval.lean`, `Volume.lean`, `Variational.lean`, `Analysis/Matrix/SpectralPower.lean`); all present and as the contracts describe. No pinned declaration states any of the 12 targets (searched by object: stability of fixed points of maps, orbital stability, Liouville for maximal flows, integral curves on open subsets).
- Cross-roadmap citations resolved: FlowMatching 1.2, IterativeMethodsForLinearSystems 1.2, HyperbolicDynamicsAndThermodynamicFormalism 7.2 and the scope sentences of LyapunovStabilityOfODEs, PoincareBendixson, SpecialFunctionsMathieu, PeriodicAveragingForODEs (main), HartmanGrobmanTheorem and LienardSystemsAndTheVanDerPolOscillator (open heads); all as described.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder is changed.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (12 theorems, 6 definitions with bodies, no `set_option`). The one-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `tauto`, unfold-then-`simp`) closes none of the 12.
- Signature pass: the 18 elaborated types were compared with the README. `monodromy` does not carry the finite-dimension, Hausdorff and manifold binders, which its body does not use; the 2.1 statements are wider than the README (N03); `Λ` is narrower than the route needs (C01); nothing else differs.
- Pull request text: title and description agree with the head (new roadmap, 12 theorems, 6 definitions, one Tau Ceti import, no section 2.3, the three Tau Ceti declarations cited in place of the former 2.3). Credits to public Lean repositories: the 10 credited files were fetched at the commits the README gives and every credited declaration name is in its file; the statement of `andronov_witt_of_multipliers` reads as described. Automatic checks: all passed; none set aside.

Overlap check: read LienardSystemsAndTheVanDerPolOscillator, HartmanGrobmanTheorem, LyapunovStabilityOfODEs, PoincareBendixson, HamiltonianSystems, DifferentialGeometry, and searched every roadmap by object (orbital stability, Andronov–Witt, Floquet multipliers, attracting fixed points, Poincaré return maps); nothing shared. The three nearest each list periodic-orbit stability, Floquet multipliers or the Poincaré map as not treated; FlowMatching 1.2 owns Liouville's formula for Lipschitz fields and IterativeMethodsForLinearSystems 1.2 the spectral radius criterion, both cited.

Source independence: 19 passages compared with 1 source (the 14 locators, and the routes of 1.2, 3.2, 3.5 and 4.1 and the Conventions on orbital stability beside Teschl's proofs and definitions), none shared; largest share Teschl, every source locator of the README (14 distinct); contents compared with Teschl: independent (Layer 1 is from §10.2, Layers 2, 3 and 4 each take part of §12.1–12.2, which the layers cut across; the order 2.4 before 3.5 and 1.2 before 3.4 is forced by their *Needs* lines).

Research link: Layers 2–3 are the Floquet-multiplier stability theory of periodic orbits (Andronov–Witt; Teschl 2012, §12.1–12.2), and 4.1 the continuation of nondegenerate closed orbits behind Kupka–Smale-type genericity; Immler and Traut (2019) formalized the Poincaré map in Isabelle/HOL. Rests on the README and on Teschl's text.

## Not verifiable

- Immler and Traut, J. Automated Reasoning 62 (2019): the text was not read; it is cited only as prior formalization.
- The negative statement that no Lean formalization of the planar criterion exists in the listed public collections: not checked beyond the pins and the roadmaps.

## Source issues

- **Misprint** in Teschl, *Ordinary Differential Equations and Dynamical Systems* (author's preliminary version) at Lemma 12.7, proof, p. 319: the source writes the parameter of the Poincaré map as `ε`; it should be `λ`, the parameter of the statement; affects nothing.
- **Gap** in Teschl, same version, at Lemma 12.2, proof, p. 317: the source calls the implication from stability of the orbit to stability of the fixed point trivial and builds no tube around the orbit; it should give the compactness argument the roadmap's 3.2 writes out; affects the proof.

## For the human reviewers

- Scope: every source locator goes to one graduate textbook (Teschl, GSM 140, §6.4, §10.2, §12.1–12.2); the only other reference is the Isabelle formalization paper of Immler and Traut.
- Licence: the README credits six public Lean repositories as read and not used; it states Apache-2.0 for three and no licence for lonaparte/powerlib-personal, lean-CKMA and atlas-lean. Declaration names and binders in `Suggested.lean` differ from the credited ones.
- Licence: Teschl's text was read from the author's own page (preliminary version, made available with the publisher's permission, as each page states).
