# Review of PeriodicOrbitsAndThePoincareMap (pull request #3907 at 9989a94)

**Verdict:** needs changes

**Summary.** Changes are needed, for two points of moderate size; every stated theorem survived the degenerate-case and numerical checks. First, the roadmap never states the dictionary between solutions of `x′ = f(x)` inside `U` and integral curves of `fieldOn U f`, although its own routes for 2.4 and 4.1 use it and no consumer can apply 2.4, 3.5 or 4.1 to a periodic solution without it. Second, one sentence of the Conventions is false for `T = 0`, a case the same paragraph admits. There are one small correction and two format notes, none blocking; two facts are left for the human reviewers.

## R01 (P2) — The passage between solutions of `x′ = f(x)` in `U` and the flow of `fieldOn U f` is used but is not a target

Statements 2.4, 3.5 and 4.1 are about `flowOf (fieldOn U f)`, a flow on the manifold `U`. The neighbours the README names as users (the van der Pol cycle of LienardSystemsAndTheVanDerPolOscillator, the planar cycles of PoincareBendixson, LyapunovStabilityOfODEs) hold a periodic solution as a curve `η : ℝ → E` with `IsIntegralCurve η (fun _ ↦ f)`. To apply 3.5 they must produce `(T, p) ∈ flowDomain (fieldOn U f)` and `flowOf (fieldOn U f) T p = p` from `η`, and nothing in the README, Mathlib or Tau Ceti at the pins gives that. The README itself needs both directions: the Conventions say of `fieldOn U f` "Its flow takes values in `U`; coerced to `E` it solves `x′ = f(x)`" and attribute this to 2.1 (line 61), but 2.1 states only the regularity equivalence; the route of 2.4 (line 247) cites "2.1 and `hasDerivAt_comp_flowOf`" for the same step; and the suspension step of 4.1 (lines 492–495) turns a solution in `E × Λ` into an integral curve of `fieldOn Ũ F` in order to apply `IsMIntegralCurveOn.subset_maximalIntegralCurveInterval`, with no provider for that conversion.

How I know: Mathlib's comparison of manifold and vector-space integral curves is for the model space itself, not for an open subset as a manifold; I found no declaration at the pins relating `IsMIntegralCurveOn` on a `TopologicalSpace.Opens E` to `HasDerivAt` in `E`, nor the derivative of the inclusion of an open subset. In a scratch file against the built module the following elaborates, and the consumer form of 3.5 (hypotheses `IsIntegralCurve η (fun _ ↦ f)`, `Function.Periodic η T`, `f (η 0) ≠ 0`, negative integral of the trace along `η`) can be written but reaches 3.5 only through it:

```lean
theorem bridge (U : TopologicalSpace.Opens E) {f : E → E} {γ : ℝ → U} {J : Set ℝ} (hJ : IsOpen J) :
    IsMIntegralCurveOn γ (fieldOn U f) J ↔
      ∀ t ∈ J, HasDerivAt (fun s ↦ (γ s : E)) (f (γ t)) t := by
  sorry
```

The smallest change: add this equivalence to 2.1 as a second statement (for `f` arbitrary, `J` open), with its two consequences for `f` of class `C¹` on `U`: the flow of `fieldOn U f`, coerced to `E`, solves `x′ = f(x)` on the maximal interval; and a solution `η` of `x′ = f(x)` on an open interval `J ∋ 0` with values in `U` has `J` inside the maximal interval through `η 0` and equals the flow there (so a `T`-periodic `η` gives a periodic point with period `T`). Then cite it in the Conventions sentence and list it in the *Needs* of 2.4 and 4.1. Whether it also goes into `Suggested.lean` is the author's choice; it is statable as above.

## R02 (P2) — The Conventions assert that a periodic point has maximal interval `ℝ` and a compact orbit, which fails for `T = 0`

The Conventions define `p` as periodic with period `T` when `(T, p) ∈ flowDomain v` and `flowOf v T p = p`, continue "then the maximal interval through `p` is all of `ℝ` (2.3's route) and the *orbit* is … a compact set" (lines 55–57), and then say `T` "may be `0` or negative". With `T = 0` every point is periodic in this sense. For `f(x) = x²` on `E = ℝ` and `p = 1` the solution is `1/(1 − t)`, the maximal interval is `(−∞, 1)` and the orbit is `(0, ∞)`, not compact. Statements 2.3 and 2.4 are stated for every `T`, so a reader takes the sentence to apply there. The pointer is also off: the argument that the interval is `ℝ` is step (a) of 3.2, which uses `T ≠ 0`; the route of 2.3 does not contain it.

The smallest change: "if moreover `T ≠ 0`, the maximal interval through `p` is all of `ℝ` (3.2, step (a)) and the orbit is compact".

## C01 — Two locators into Teschl name the wrong section or page

In 1.1 (line 96) and in the References (line 736) the definitions of stability for maps are placed in "§10.1, p. 284"; page 284 of the author's version is in §10.2, *Fixed and periodic points* (its running head, and Theorem 10.1 on p. 283 is in the same section). In 3.1 (line 293) the definition of a stable orbit is cited as "§12.1, p. 316"; it is on p. 315, the first page of Chapter 12, and p. 316 has Lemma 12.1. Read "§10.2, p. 284" and "§12.1, p. 315".

## N01 — "machine-checked" for a numerical integration

The heading of the Checks of 2.3 (line 208) says "machine-checked by numerical integration and symbolic computation". In a formalization project that phrase reads as formally verified; "recomputed numerically and symbolically" says what was done. The values themselves are right (see below).

## N02 — The running example is Teschl's and has a locator

The field `r′ = r(1 − r²)`, `θ′ = 1` with monodromy `diag(e^(−4π), 1)` and divergence `−2` on the circle is the example after Theorem 12.4 (p. 318) and after Lemma 12.6 (p. 319) of Teschl. The README's computations go further (the Poincaré map, `T = 4π`, the reversed field), but a locator at its first use in 2.3 would tell the reader where the two base values can be compared.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 stability on a set | rotation by `π/2`; `P` with junk off a neighbourhood | rotation: stable, iterates do not converge; small `W` forces iterates into the genuine domain | definition separates stable from asymptotic | C01 (locator) |
| 1.2 attracting fixed point | adapted-norm algebra; `x/2 + x²` from `0.1`; `x + x³` from `0.01`; `E = 0` | `|Lx|_* = θ(|x|_* − ‖x‖ + 2‖L^N x‖) ≤ θ|x|_*`; `1.3378e−19` after 60 steps; exceeds 1 at step 5007 | true; Checks true | none |
| 2.1 `fieldOn` regularity | `n = 0`; `U = ∅`; `|x|` on `(0, ∞)` | both sides: continuity of `f` on `U`; vacuous; both hold | true | R01 adds the missing companion |
| 2.2 definitions | `T = 0`; `T = 2T₀` | `L = id`, `D` = projection on `ker ℓ` along `v p`; `P` = second iterate | intended objects | none |
| 2.3 charpoly identity | `dim 1`; `T = 0`; example at `T = 2π`, `4π`; harmonic oscillator | `X − 1 = (X − 1)·1`; `(X−1)^(k+1)`; RK4: `L = diag(3.48734235621e−6, 1)`, `diag(1.2161556709e−11, 1)`; `dR/dx(1) = e^(−4π)`; `(X − 1)²` | true; `D(v p) = v p − v p = 0` | none |
| 2.4 Liouville | example; `T = 0`; `T = −2π`; reversal substitution | `div f = 2 − 4r² = −2`, `e^(−4π) = 3.4873423562e−6 = det L`; `1 = 1`; integral `+4π`, `L₁₁ = e^(4π)` | true | R01 (*Needs*) |
| 3.1 orbital stability | `K = ∅`; equilibrium; 1-dimensional circle | `𝓝ˢ ∅ = ⊥`, trivially stable; reduces to Lyapunov stability; `K` open, stable | intended object | C01 (locator) |
| 3.2 stability iff | `T = 0`; harmonic oscillator; 1-dimensional circle; `S` wild away from `p` | `T = 0`: `P = id` on `Σ`, right side always true, left can fail; oscillator: both true; circle: `Σ = {p}` locally, both true | true with `0 < T`; route steps (a)–(d) checked | none |
| 3.3 asymptotic iff | example; harmonic oscillator | `R(x) = (1 + (x⁻² − 1)e^(−4π))^(−1/2) → 1`: both true; oscillator: both false | true | none |
| 3.4 Andronov–Witt | equilibrium with `L` having eigenvalue 1; reversed field; `T = 2T₀`; circle | equilibrium `x′ = x²` direction: hypothesis on `q` can hold, conclusion fails, so `v p ≠ 0` is needed; reversed: RK4 `L₁₁ = 286751.3 = e^(4π)`; roots squared; `q = 1` | true | none |
| 3.5 planar criterion | example; reversed; harmonic oscillator; equilibrium saddle | `I = −4π`, stable; `I = 4π`, `‖P y − p‖ ≥ ((μ+1)/2)‖y − p‖`; `I = 0`, neither; saddle with trace `< 0` unstable, so `f p ≠ 0` is needed | true | R01 (consumer form) |
| 4.1 persistence | `r′ = r(1 + a − r²)`; `(1 + a)J`; `J + a·1`; `n = ∞` | radius `√(1 + a)`, period `2π`; charpoly `(X − 1)²`, hypothesis fails, conclusion holds; no periodic orbit for `a ≠ 0`; `C^∞` at a point is not `C^∞` nearby, route handles it | true; hypothesis not droppable | R01 (*Needs*) |
| Conventions, periodic point | `T = 0`, `x′ = x²`, `p = 1` | maximal interval `(−∞, 1)`, orbit `(0, ∞)` | sentence false for `T = 0` | R02 |

Downstream use: Andronov–Witt for a `C¹` field on a manifold (README headline, 3.4), 6 clauses: `C¹` field → Tau Ceti section convention; periodic point → `flowDomain`, `flowOf`; `v p ≠ 0` → hypothesis; monodromy → 2.2; factorisation and roots → Mathlib `LinearMap.charpoly`, `Polynomial.aroots`; conclusion → 3.1.
Downstream use: stability of a planar limit cycle given as a periodic solution `η` of `x′ = f(x)` (README scope paragraph on PoincareBendixson and the van der Pol cycle), 5 clauses: planar `C¹` field → `fieldOn ⊤ f`, 2.1; `η` gives a periodic point of the flow → no provider (R01); `f (η 0) ≠ 0` → hypothesis; integral of the divergence along `η` → equals the integral along the flow only through R01; conclusion → 3.1.
Downstream use: hyperbolicity of a periodic orbit through its return map (HyperbolicDynamicsAndThermodynamicFormalism 7.2), 3 clauses: return map and its derivative → 2.2; action on the quotient by the field line → `ker ℓ` in 2.3 (`E = ℝ v p ⊕ ker ℓ`); eigenvalues are the multipliers other than one copy of `1` → 2.3.

- Source locators checked against the text: 19 (Teschl, author's version: Lemma 6.9; Theorem 10.1; Problem 3.48 reference; §10.2 definitions; §12.1 definition; Lemmas 12.1, 12.2, 12.6, 12.7; Corollaries 12.3, 12.5; Theorem 12.4; (12.8), (12.11); Theorems 12.8–12.10); 17 agree, 2 are C01.
- Library declarations opened at the pins: 50 names checked by `#check` in a scratch file (26 Mathlib, 24 Tau Ceti), all present; file locations of the supplier contracts confirmed; `TauCeti/Geometry/Manifold/Flow/HittingTime.lean` read in full against the contract.
- Cross-roadmap citations resolved: FlowMatching 1.2 (`IsFlowOn.det_fderiv`, hypotheses as the contract states), IterativeMethodsForLinearSystems 1.2, HyperbolicDynamicsAndThermodynamicFormalism 7.2, and the scope sentences of LyapunovStabilityOfODEs, PoincareBendixson, SpecialFunctionsMathieu, PeriodicAveragingForODEs, HartmanGrobmanTheorem and LienardSystemsAndTheVanDerPolOscillator; all as described.
- Duplication by object: no monodromy, Poincaré map, orbital stability, stability of fixed points of maps or Liouville formula for maximal flows in the pinned Tau Ceti or Mathlib; Tau Ceti's `Flow.periods`, `Flow.ClosedOrbit` and `periodicSolutions` concern global flows and time-periodic fields and are not restated here.
- Dependency check: `depcheck: 50 roadmaps, 238 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (9 theorems); one-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) closes none of the 9.
- Signature pass: the 18 elaborated types were compared with the README; `monodromy` and `sectionForm` do not carry the finite-dimension, Hausdorff and manifold binders, which their bodies do not use; nothing changed.
- Automatic checks: all passed at this head; none set aside.

Overlap check: read the scope of LienardSystemsAndTheVanDerPolOscillator, HartmanGrobmanTheorem, LyapunovStabilityOfODEs and PoincareBendixson, and searched HamiltonianSystems, RegularSturmLiouvilleProblems, PlanarOrientationDynamics, DifferentialGeometry and every other roadmap by object (Poincaré map, orbital stability, Floquet multipliers, monodromy of a flow, attracting fixed point, Liouville's formula); nothing shared. HartmanGrobmanTheorem 1.2 owns the dichotomy of an invertible hyperbolic linear map, which is not the nonlinear statement 1.2 here; FlowMatching 1.2 owns Liouville's formula for Lipschitz fields and is cited.

Source independence: 14 passages compared with 1 source (Teschl), none shared beyond statements the mathematics forces; largest share Teschl, 19 of 19 locators; contents compared with Teschl §10.2 and §12.1–12.2: independent (Layer 1 takes part of §10.2, Layers 2 and 3 cut across §12.1 and §12.2 with the multiplier identity placed before stability, an order forced by 3.4 needing 2.3 and 3.5 needing 2.4); the running example is the source's (N02).

Research link: Layers 2–3 are the Floquet-multiplier stability theory of periodic orbits (Andronov–Witt; Teschl 2012, §12.1–12.2); 2.3 is the identity behind the hyperbolic periodic orbits of HyperbolicDynamicsAndThermodynamicFormalism 7.2; Immler and Traut (2019) formalized the Poincaré map in Isabelle/HOL. Rests on the README and on Teschl's text.

## Not verifiable

- The credits to public Lean repositories (powerlib-personal, LeanPool/lean-pool, lean-CKMA, atlas-lean: files, declarations, commits): the repositories were not opened.
- Immler and Traut, J. Automated Reasoning 62 (2019): the text was not read; title, authors, volume, year and pages agree with Crossref.
- Page numbers of the printed AMS edition: the README cites the author's preliminary version, which is what was read; the errata list shows the print pages of Chapter 12 are two higher.

## Source issues

- **Misprint** in Teschl at §12.1, the line after (12.7), p. 316 of the author's version: the source says the monodromy matrix is the derivative of the flow over time `T − t₀` at `Φ(t₀, x₀)`; it should be over time `T`; affects nothing; corrected in print at the errata entry for page 318.
- **Misprint** in Teschl at the proof of Lemma 12.1, last display, p. 316: the source says the principal matrix solution has arguments `(t, x₀)`; it should be `(t, t₀)`; affects nothing.
- **Misprint** in Teschl at (12.1), p. 315: the source says the limit holds for points of a neighbourhood of the point `x₀`; it should be a neighbourhood of the orbit `γ(x₀)`; affects nothing.
- **Misprint** in Teschl at the proof of Lemma 12.7, p. 319: the source says the Poincaré map depends on `ε` and that its eigenvalues avoid the unit circle; it should be the parameter `λ` and the eigenvalues of its derivative; affects nothing.
- **Gap** in Teschl at the proof of Lemma 12.2, p. 317: the source says a neighbourhood of the orbit can be taken inside the flow-out over `[0, T]` of a neighbourhood of `x₀` in the section, and calls the converse trivial; it should show that flow-out is a neighbourhood of the orbit and prove the converse; affects the proof.

## For the human reviewers

- Scope: all 19 source locators go to one graduate textbook (Teschl, GSM 140, §10.2 and §12.1–12.2, read in the author's preliminary version); the only other reference is the Isabelle formalization paper of Immler and Traut.
- Licence: the README (Prior formalization, lines 622–659) credits four public Lean repositories as read and not used; they were not opened in this review, so `Suggested.lean` was not compared with them.
