# Review of PeriodicAveragingForODEs (pull request #3395 at adf2a3b)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: PA2.1 plans, and claims ownership of, the packaging of a globally Lipschitz field's solutions as a `Flow ℝ E`, which the pinned Tau Ceti already has as `TauCeti.flowOfLipschitz`. The averaging mathematics itself held up under recomputation: the corrector bounds, the residual `4 ε P L M`, the Grönwall comparison and the closed constant of PA3.3, the rescalings of PA4.2, the substitution of PA4.3 and the four worked examples all came out as stated. There are six small corrections and two format notes, none blocking. Two points are left for the human reviewers: the README has no source locator at all, and the one textbook it cites could not be read.

## R01 (P2) — PA2.1 plans and owns a `Flow ℝ E` for globally Lipschitz fields that the pinned Tau Ceti already provides

An implementer following PA2.1 would build a second copy of an existing library object, and the README hands that copy to another roadmap. In PA2.1 (README lines 82–88): "Package the autonomous result as the native `Flow ℝ E` … construct its compatibility layer from the existing Tau Ceti solution … The generic compatibility layer is owned here and consumed by PO1." The supplier contract repeats it (lines 236–238), and the section "From Tau Ceti autonomous ODEs" lists only `TauCeti/Analysis/ODE/GlobalSolution.lean`.

At the pin, `TauCeti/Dynamics/Flow/OfLipschitz.lean` line 59 defines `TauCeti.flowOfLipschitz (v : E → E) {K : ℝ≥0} (hv : LipschitzWith K v) : Flow ℝ E` on a real Banach space, built from `ODE.globalSolution`, with `TauCeti.hasDerivAt_flowOfLipschitz` (line 96), `TauCeti.eq_flowOfLipschitz` (line 106), `TauCeti.flowOfLipschitz_congr` (line 72) and `TauCeti.lipschitzWith_flowOfLipschitz` (line 171, the `exp (K |t|)` dependence on initial data). The joint continuity PA2.1 asks to prove is `ODE.continuous_globalSolution` (`TauCeti/Analysis/ODE/GlobalSolution.lean` line 304). I elaborated `#check` on these against the pins. The open roadmap PlanarOrientationDynamics (its PO1.2 and its Tau Ceti supplier contract) already cites "PA2.1's compatibility" for this flow, so the object would have two owners.

The smallest change: in PA2.1 replace the four sentences from "Package the autonomous result" to "consumed by PO1" by a statement that the averaged flow is `TauCeti.flowOfLipschitz` of the averaged field, and list that file and those declarations under "From Tau Ceti autonomous ODEs"; drop the compatibility-layer sentence of lines 236–238 and remove the flow from the first sentence of "Scope and ownership" if it was meant to be covered there. What PA2.1 still owns is the averaged field, its bound, its derivative formula and its Lipschitz constant.

## C01 — PA2.2 does not say how it differs from Tau Ceti's existing time-dependent flow

The contract says only that PA2.2 "has different hypotheses and is owned here" (line 257), so a reader cannot tell what exists. `TauCeti.timeDependentFlow` (`TauCeti/Dynamics/Flow/TimeDependent.lean` line 78) already gives global solutions of `x' = v(t,x)` with their derivative, integral equation, composition law, joint continuity and uniqueness (`TauCeti.eq_timeDependentFlow`, line 184), under the hypothesis that `(t,x) ↦ (1, v t x)` is globally Lipschitz, hence Lipschitz in time as well. PA2.2 assumes only continuity in time, so the target is not a duplicate and stays. Naming the declaration and the one-clause difference in PA2.2 and in the Tau Ceti contract would settle it, and would tell an implementer that a field Lipschitz in time is already covered.

## C02 — Two statements of `Suggested.lean` close with one library term and ask an implementer for nothing

`hasDerivAt_centeredPrimitive` is the fundamental theorem of calculus minus a constant: on a copy of the file it closes with `exact ((hc.sub continuous_const).integral_hasStrictDerivAt 0 t).hasDerivAt.sub_const _`. `remove_fast_forcing` is the chain rule: after `intro t` it closes with `exact ((htheta t).sub ((hG _).scomp t (((hasDerivAt_id t).const_mul ω).const_add α))).congr_deriv (by simp)`; it also mentions none of the roadmap's objects (no period, no mean, no centered primitive). If they are kept as sanity checks, mark them so. For PA4.3 the statement that carries content is the reconstruction bound for `theta` against `z + G(α+ωt)`, which is statable with the definitions already in the file.

## C03 — Several hypotheses in `Suggested.lean` are not needed

`hP : 0 < P` in `hasDerivAt_centeredPrimitive` is unused: the one-term proof above goes through without it. `hM : 0 ≤ M` in `exists_global_timeDependent` and `averaging_bound` follows from `hb` at `t = 0`, `x = 0`. In `exists_global_timeDependent` the bound `hb` and `[FiniteDimensional ℝ E]` are not needed for the conclusion stated there (existence only): continuity with a uniform Lipschitz constant gives global solutions on a Banach space, the bound being used only for the displacement estimate of PA2.2, which the Lean statement does not include. Either drop them or add the conclusions that use them (uniqueness and `‖x t − x s‖ ≤ M |t − s|`).

## C04 — PA4.3 uses ε = 1/ω without assuming ω > 0 and does not say which averaged equation z solves

In PA4.3 (lines 159–170) the substitution is exact for every real ω, but "PA3.3 applies with ε=1/ω" needs ω > 0, which the item never states. The comparison curve z is also left implicit: it is the solution of the average of the transformed field `τ ↦ F(τ, · + G(τ))`, not of the average of F, started at `theta(0) − G(α)`. One clause for each would make the reconstruction bound a statement.

## C05 — No result carries a source locator

The only general reference, Sanders–Verhulst–Murdock, is cited as background for the whole roadmap, and the two physics papers are motivation, so a reader cannot check any statement against the literature. The explicit constants are the README's own; I recomputed them (table below) and they are correct, so nothing here is unsupported, but the periodic averaging theorem PA3.3 and the corrector construction PA3.1–PA3.2 are textbook results and would normally carry a theorem number and page. I could not open the textbook, so I name no locator.

## C06 — The Mathlib ODE contract lists declarations that are not in the pinned Mathlib

Lines 234–250 name `LipschitzWith.flow`, `hasDerivAt_flow`, `flow_eq_of_hasDerivAt`, `dist_flow_le`, `IsPicardLindelof.exists_eq_isIntegralCurveOn`, `IsIntegralCurveOn.eqOn_Icc_right`/`eqOn_Icc_left`/`eqOn_Icc`, `exists_maximal_integralCurveOn` and `IsMaximalIntegralCurveOn`. None occurs in the pinned Mathlib or Tau Ceti; they come from three open Mathlib pull requests that the README links. Under a heading "Exact supplier contracts" a reader takes them for available suppliers, and the paragraphs will be out of date whichever way those proposals go. Since the README already says nothing waits for them, the three paragraphs can go, keeping the one fact that matters: PA2.2 states its solutions with the `IsIntegralCurve` and `IsIntegralCurveOn` predicates of `Mathlib/Analysis/ODE/Basic.lean` (lines 44 and 54), which do exist.

## N01 — `Suggested.lean` is not in the house form

It opens with `module` and five `public import Mathlib.<submodule>` lines where the single line `import Mathlib` is expected, followed by the `TauCeti.*` modules used; its namespace is `PeriodicAveraging` rather than `TauCetiRoadmap.PeriodicAveragingForODEs`; only two of fourteen declarations have a docstring; and the module docstring describes the file as illustrative interfaces rather than as the headline theorems stated against the pins.

## N02 — The README and the Lean file use different names, and the layers carry no dependency lines

The README writes `Q`, `U`, `Uα`, `f̄` where the Lean file has `primitive`, `centeredPrimitive`, `corrector`, `averagedField`, and no Lean name except `mean` appears in the README, so a prose statement cannot be matched to its formal one. "PO1" (line 88) is an abbreviation of another roadmap's layer that the README never expands. The items have no `*Needs:*` lines.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| PA1.1 mean API | `P>0`; `P≤0`; constant c; rescaling `h(c·)`, period `P/c` | `P>0`: `P⁻¹∫₀ᴾh` (proved in file). `P≤0`: empty set, mean 0. Constant: c. Rescaled mean equal. | sound |
| PA1.2 primitive, solvability | `h=sin`, `P=2π`; `h≡1`; bound | sin: `Q=1−cos τ`, periodic. `h≡1`: `Q=0`. `‖Q‖≤min(τ,P−τ)·2M≤PM≤2PM`; mean-zero `≤PM`. | sound |
| `primitive_periodic` | general | `Q(t+P)−Q(t)=∫ₜ^{t+P}h − P·mean = 0` | sound |
| PA1.3 symmetry, `centeredPrimitive_antiperiodic` | `h=sin`, `P=2π`; general | General: `Q(t+P/2)+Q(t)=c`, mean of Q is `c/2`, centered flips sign. sin: `c=2`, mean 1, centered `−cos`; `1−cos` not antiperiodic. | sound |
| PA2.1 averaged field, `averagedField_lipschitz` | f independent of τ; `P≤0` | `f̄=f`; `‖f̄‖≤M`; `‖f̄x−f̄y‖≤L‖x−y‖` by linearity on continuous integrands. `P≤0`: `f̄=0`, still Lipschitz. | sound; duplication R01 |
| PA2.2 time-dependent solutions | `f(t,x)=sin t`; `L=0` | `x=x₀+1−cos t`, global, `|x(t)−x(s)|≤|t−s|`. Uniform Lipschitz gives a uniform Picard step. | sound; C01, C03 |
| PA3.1 corrector | f independent of τ; `f=sin τ` | `U=0`. `Uα=cos α−cos(α+τ)`, `|Uα|≤2≤2PM=4π`. General: mean-zero integrand of norm `≤2M` gives `≤2PM`; derivative `≤2PL`. | sound |
| PA3.2 corrected trajectory | general; `f=sin τ` | `y'=f(α+t/ε,z)+εDₓU·f̄(z)`; residual `≤L·2εPM+ε·2PL·M=4εPLM`. sin: `y=x₀+ε(cos α−cos(α+t/ε))`, exact, residual 0. | sound |
| PA3.3, `averaging_bound` (headline) | `L>0`; `L=0`; `f=sin τ` | `L>0`: `2εPM+4εPM(e^{Lt}−1)≤ε(2PM+4PLMH e^{LH})` since `e^x−1≤xe^x`. `L=0`: Grönwall term 0. sin: error `≤2ε≤4πε`. | sound |
| PA4.1 residual perturbations | `r=0, δ₀=0`; `L=0` | Reduces to PA3.3. `L=0`: `δ₀+(4εPLM+r)t = δ₀+rt`. Mismatch enters as `δ₀e^{Lt}`. | sound |
| PA4.2 time scaling | `a<0`; `a=0`; weak field | `X(s)=x(s/|a|)`: `X'=sign(a)f(s/ε,X)`, `ε=|a|/ω`, same M, L. `a=0`: constant. `x'=εf(t,x)`: `X(s)=x(s/ε)`. | sound |
| PA4.3, `remove_fast_forcing` | general; drift d; `ω≤0` | `(θ−G(α+ω·))'=F+ωg−ωg=F`. Transformed field P-periodic, bounds M, L. Drift: `M+‖d‖`. `ω≤0`: `ε=1/ω` invalid. | sound; C02, C04 |
| `hasDerivAt_centeredPrimitive` | one-term probe without `hP` | closes with `integral_hasStrictDerivAt` and `sub_const` | sound; C02, C03 |
| `exists_global_timeDependent` | as PA2.2 | existence holds without `hb`, `hM`, finite dimension | sound; C03 |
| Layer 5, example 3 | `f=sin τ` on ℝ | `x=x₀+ε(cos α−cos(α+t/ε))`, `x'=sin(α+t/ε)`; `z=x₀`; `x'−z'` of size 1 | sound |
| Layer 5, example 4 | `θ=φ+G` | `a cos2θ+b sin2θ = cos2φ(a cos2G+b sin2G)+sin2φ(b cos2G−a sin2G)`; `|∂θF|≤2(|a|+|b|)` | sound |

- Source locators checked against the text: 0 (the README has none; see Not verifiable).
- Library declarations opened at the pin: 24 (Mathlib `Average.lean` lines 334, 374, 402, 500, 511; `IntervalIntegral/Periodic.lean` lines 344, 360, 367; `FundThmCalculus.lean` line 656; `ParametricIntegral.lean` line 271; `ODE/ExistUnique.lean` lines 57, 341; `ODE/Gronwall.lean` lines 43, 162, 188; `ODE/Basic.lean` lines 44, 54; Tau Ceti `ODE/GlobalSolution.lean` lines 207, 219, 229, 247, 304; `Dynamics/Flow/OfLipschitz.lean` line 59; `Dynamics/Flow/TimeDependent.lean` line 78).
- Cross-roadmap citations resolved: AsymptoticExpansions (on main, named for vocabulary only, not a supplier); consumers PlanarOrientationDynamics and PlanarDeformingSwimmers read at their open heads.
- Dependency check output: `depcheck: 16 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates against the pins with `sorry` the only warning (seven declarations). `#check @name` types compared with the README for all fourteen declarations: the six definitions drop `[CompleteSpace E]`, which none of them needs; nothing else changed.
- One-tactic probes: two of seven sorried theorems close (C02); the integrand of `primitive` is `h s − mean P h` by `rfl`.
- Automatic checks: three failed, all about the import lines of `Suggested.lean`, all real, reported as N01.
- Pull request text read against the head: toolchain `v4.36.0-rc2`, seven admitted targets and "only this roadmap directory is changed" all agree with the head.

Overlap check: read PlanarOrientationDynamics, PlanarDeformingSwimmers, LyapunovStabilityOfODEs (scope only), OptimalControlAndHamiltonJacobi, LangevinAndHamiltonianMonteCarlo, OneStepMethodsForODEs; the flow of a globally Lipschitz field is owned by Tau Ceti (`TauCeti.flowOfLipschitz`), not by this roadmap or PlanarOrientationDynamics (R01); means, centered primitives, the corrector and the averaging bounds are owned here and cited by both planar roadmaps; nothing else shared. DiffusionODESamplerGuarantee was not read.

Source independence: 0 passages compared with 0 sources; the README has 0 locators, so no source has a share; contents not compared, because the text and table of contents of Sanders–Verhulst–Murdock (2007) could not be read.

Research link: First-order periodic averaging in the sense of Sanders, Verhulst and Murdock (2007); the README and the pull request description give as its use the fast-oscillation reductions of Gaffney, Dalwadi, Moreau, Ishimoto and Walker (2022) and Walker, Ishimoto, Gaffney, Moreau and Dalwadi (2022). Rests on the README; no source was read.

## Not verifiable

- Sanders, Verhulst and Murdock, *Averaging Methods in Nonlinear Dynamical Systems* (2007): the publisher's page is paywalled and no legal copy was found; no statement was compared with it.
- The two Physical Review Fluids papers: cited as motivation only, with no statement resting on them; not opened.
- The claim that the proposed `LipschitzWith.flow` "applies time before initial state" (line 236) and the other descriptions of the three open Mathlib proposals: not in the pinned Mathlib, not checked.
- The description's sentence that topic metadata validation passes on 809 roadmaps: not rerun.

## Source issues

- none

## For the human reviewers

- **Scope.** The README has no source locator; its one general reference is a textbook cited as background, and the other two are physics papers given as motivation. The explicit constants are the author's own and were recomputed in this review.
- **Not tested.** The text and contents of Sanders–Verhulst–Murdock (2007) could not be read, so wording and arrangement were not compared with it.
- **Licence.** The description states that the drafts were prepared with an AI assistant and reviewed by the author; `Suggested.lean` was not compared with any public formalisation of averaging.
