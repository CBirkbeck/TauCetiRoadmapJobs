# Review of FiniteVolumeSchemesAndHyperbolicSystems (pull request #3254 at 1d83ba8)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings. The Lean statement of the `√Δx` rate for monotone
schemes omits the local Lipschitz hypothesis on the flux that the README attaches to it, and is false
without it; and the proof route of the `√(Tδ)` viscous rate uses properties that the supplier states
only for its own mild solution, while the theorem is about an arbitrary bounded classical solution.
There are two small corrections and two format notes, none blocking. No cited source could be read
legally, so every source locator is unverified; that and a declared prior formalization are left
to the human reviewers.

## R01 (P2) — The Lean statement of the `√Δx` rate drops the hypothesis that `F` is locally Lipschitz, and is false without it

An implementer who proves `exists_lintegral_schemeApprox_sub_le_sqrt` as written is asked for a
false statement. The README (6.3, line 485) states the rate "under the hypotheses of 4.4 with `F`
`L`-Lipschitz on `[m, M]^{p+q+1}`", and 4.4 has `F` locally Lipschitz on the whole space;
`tendsto_schemeApprox` carries `hF : LocallyLipschitz F`. The rate theorem in `Suggested.lean`
(line 549) has only `LipschitzOnWith L F` on the box, so `F`, and with it `f = F(u, …, u)`, is
unconstrained outside `[m, M]`. Then the hypothesis "`u` is the entropy solution" no longer
determines `u`.

An instance: `p = q = 0`, `m = 0`, `M = 1`, `μ = 1/2`, `F(a) = a` on `[0, 1]` (the update is
`½v_j + ½v_{j−1}`, monotone there, `L = 1`), `u₀ = 0`. Let `u₁(x) = 3/2 + arctan(x)/(4π)`, with
values in `(1, 2)`, let `A ⊆ ℝ` meet every interval in a non-measurable set, and put `F = f = 1`
on `u₁(A)` and `0` elsewhere outside `[0, 1]`. For `u(t, x) = u₁(x)` the inner integrand of
`IsEntropySolution` at a time `t` contains `1_A · ∂ₓφ(t, ·)`, so it is not measurable unless
`∂ₓφ(t, ·) = 0`, and then `φ(t, ·) = 0 = ∂ₜφ(t, ·)` because `φ ≥ 0` has compact support. Every
inner Bochner integral is therefore `0`, the inequality reads `0 ≤ ∫ |u₀ − k| φ(0, ·)`, and `u`
satisfies `hu` for every `T`; it is constant in time, so `hcont` holds. The scheme stays `0` and
`∫⁻ |0 − u₁| = ∞`, which no `C √Δx` bounds.

The smallest change is to add `(hFl : LocallyLipschitz F)` to the Lean signature, as in
`tendsto_schemeApprox`; with it `f` is locally Lipschitz and the supplier's uniqueness theorem
(HamiltonJacobiAndConservationLaws §6.2) pins `u`.

## R02 (P2) — The route of the viscous rate uses properties of the supplier's mild solution, but the theorem is about an arbitrary bounded classical solution

The route of `lintegral_viscous_sub_le` (6.3, line 476) cannot be carried out from the inputs it
names. It uses "the decay of variation `essVar (uδ t) ≤ essVar u₀`" and the entropy dissipation
of `uδ`, and the supplier contract lists "§6.3: the `L¹` contraction and entropy identity of the
viscous approximation". HamiltonJacobiAndConservationLaws §6.3 states these (translation
estimate, entropy identity, `C¹` regularity in time) for one function: the unique bounded
measurable solution `u^ε` of its mild equation with datum `u₀`. The theorem here takes any bounded
function that is continuous on `(0, ∞) × ℝ`, has `C²` slices, satisfies the equation pointwise and
has `L¹` initial trace `u₀`. That such a function is the supplier's `u^δ` is a uniqueness theorem
(Duhamel's formula for bounded classical solutions with the given trace, or an `L¹` contraction
between classical solutions); no layer here, no supplier section and no pinned declaration states
it.

The smallest change is one more bullet in 6.3: a bounded classical solution in this class with
`L¹` trace `u₀` is the mild solution of HamiltonJacobiAndConservationLaws §6.3 with datum `u₀`,
with its route, cited in the route of the rate. The statement itself need not change.

## C01 — The description calls HamiltonJacobiAndConservationLaws and SymmetricHyperbolicSystems open pull requests; both are on main

A reader is told that this pull request waits for another. The description lists "Suppliers, open
PRs: #2801 HamiltonJacobiAndConservationLaws", carries "**Depends on** (suppliers still open;
they merge first): #2801", says the copied definitions "equal its head 8fe03a5a", and names #2246
SymmetricHyperbolicSystems as a boundary. Both roadmaps are on main, with §§5.1, 5.4, 6.1–6.4 as
cited, and the two copied definitions agree with main's `Suggested.lean` (lines 248 and 289
there). The text that would be right: both listed under "Suppliers, on main", the dependency
block empty, and "the copies equal the definitions on main".

## C02 — In the consistency control of Layer 2 the parenthesis attaches the Rankine–Hugoniot speed of `2f` to the wrong number

In the Checks of 2.2 (line 197), "the limit shock moves with speed `1`, not `1/2` (the
Rankine–Hugoniot speed of `2f`)" reads as if `1/2` were the speed for `2f`. For Burgers' flux and
data `1, 0`, the speed for `2f = u²` is `(1 − 0)/(1 − 0) = 1` and `1/2` is the speed for `f`.
Moving the parenthesis after "speed `1`" settles it.

## N01 — Kružkov's paper is in the references and cited nowhere

[Kr] appears only in `## References` (line 891). Cite it where it is used (the doubling of
variables in 6.2, say) or drop the entry.

## N02 — The *Needs* line of 8.4 could name the flow theorem its route uses

The route of the wave curves needs integral curves of `r_k` that are `C¹` jointly in `(ε, a)`;
`ODE_solution_unique` gives uniqueness only. The pinned Tau Ceti has the local flow with that
regularity, `exists_contDiffAt_localFlow` (`TauCeti/Analysis/ODE/InitialCondition.lean`, line
217); naming it would tell an implementer the input exists.

## Questions for the author

- 9.4, the uniqueness clause: the theorems of this type assume a trajectory that is continuous in
  `L¹`, and `exists_smallVariation_conservation_semigroup` assumes only a weak solution with
  `u t ∈ D` for `t > 0`. Is the continuity meant to come from 9.1, with `D` chosen inside the
  functions of uniformly bounded pointwise variation? If so, 9.1 belongs on the *Needs* line of
  9.4. I could not compare with [HR, Theorem 7.20]: the text was not readable.
- 6.3: the README says the last display of [HR, Example 3.16] gives `2√(Tδ)` where the minimum
  of `2ε + 2Tδ/ε` is `4√(Tδ)`. The arithmetic here is right (`ε = √(Tδ)` gives `2√(Tδ) +
  2√(Tδ)`); I could not confirm what the source prints.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 grid variation, reconstruction, cell averages, projection error | indicator of `[0,1/2)`, `Δx=1`; ramp on `[0,1]`, `Δx=1/N`; indicator of `{0}` | averages `1/2,0`; `gridTV 1 < 2`; error `1/2 ≤ 2`; `N·Δx²/4 = 1/(4N) ≤ 2/N`; `essVar 0`, `eVariationOn 2` | true | none |
| 1.2 conservation, Lax–Friedrichs update | flux differences for summable `v`; `v=1_{0}`, `μ=1/2` nonconservative | differences bounded by `L·Σ` of stencil values, telescope to `F(0)−F(0)=0`; update `½(v₊+v₋)−(μ/2)(f₊−f₋)`; sum `1→1/2` | true | none |
| 2.1 Lax–Wendroff | upwind `f=u`, `μ=1`; flux `2·avg` | exact shift `v_{j−1}`; consistent with `2f`, speed `1` | true | C02 (wording) |
| 2.2 entropy version | initial term; non-conservative upwind, data `1,0` | `η(ū)→η(u₀)` in `L¹_loc` since `I` bounded, `η` continuous; jump stays at `0` | true | none |
| 3.1 three implications | `m>M`; constant data; `a=b` limits | vacuous; `S(v⊔w)−S(v⊓w)` sums to `Σ|v−w|`; `gridTV(Sv) ≥ |b−a| = gridTV v` | true | none |
| 3.2 Lax–Friedrichs monotone | Burgers `v=1`, `μ=0.9, 1.1` | `∂/∂v_{j+1} = ½(1−μv) = 0.05, −0.05` | true | none |
| 3.3 Harten | `A=B=1/4`, `u=1_{1,3}`; `A_{j−1}=B_j=1`, `u=(1,0,1)` | `v=¼,½,½,½,¼`, `gridTV 1 ≤ 4`; coefficient `1−A_j−B_j`; `v_j=2` | true | none |
| 3.4 Crandall–Majda | LF Burgers `μ=9/10`, `(1,0,−1)`, `k=1/2` | update `0`; `G₊=−49/72`, `G₋=1/4`; `1/2 ≤ 1/2+0.9·67/72 = 107/80` | true | none |
| 4.1 discrete estimates | LF Burgers on `[0,1]`, `μ=0.9`, variation `2` | sup-norm `L = ½+1/μ = 1.611`; `0.9·1.611·2·2 = 5.8`; proof uses box values only | true | none |
| 4.2 compactness | `T<0`; `V<0`; rational times and net | empty supremum `0`; Cauchy bound `2L|t−s|+ρ_k+ρ_j`; limit `L`-Lipschitz by Fatou | true | none |
| 4.3, 4.4 convergence | `k∉[m,M]`; `T≤0`; `t=0`; Lax–Wendroff data `−1,1` | inequality is the weak form; `φ(0,·)=0`; `u(0)=u₀` a.e. from continuity; all fluxes `1/2` | true | none |
| 5.1 Harten–Hyman–Lax | LF: `h=((1+ν)/2,0,(1−ν)/2)`; upwind `μ=1`; general stencil | mean `−ν`, `β=1−ν²`; `h=(1,0)`, `β=0`, `k=1`; `ΣF_ab(o_a+o_b+1)=ΣF_ab(2o_a+1)`; defect sign `−Δx²/2` | true | none |
| 5.2 Godunov | upwind `γ=(1,−1)`; `a=0`, `γ=(½,−½)`; Lax–Wendroff; step data | `Σk²γ=1`; `Σkγ=−1`, `Σk²γ=0`; moments `−ν, ν²`, `c₁<0`; increments `c_{j₀−j−1}` | true | none |
| 6.1 flux stability, front tracking | `f=u`, `g=u/4`, `t=1/2`; `K=0`, `essVar=⊤`; `f=|u|`, data `1,−1` and `−1,1` | distance `3/8+3/8=3/4 = ½·2·¾`; `⊤·0=0` is the contraction; speed `0`; fronts `−1, 1` through `0` | true | none |
| 6.2 Kuznetsov | boundary terms at `T` and `0`; `essVar v₀=⊤`; `ν=⊤`; `f` continuous only | each half `½` since `ε₀<T`; total `2ε·TV+ε₀L·TV+ν`; trivial; `ν<⊤` bounds `sup‖u(s)‖₁`; integrand `≥0` pointwise | true | none |
| 6.3 viscous rate | `f=0`, indicator of `[0,1]`, `δ=10⁻²,10⁻³,10⁻⁴` | `4√δ/√π = 0.2257, 0.0714, 0.0226 ≤ 0.8, 0.253, 0.08`; `min(2ε+2Tδ/ε)=4√(Tδ)` | statement plausible; route unsupported | R02 |
| 6.3 monotone rate | upwind `μ=1/2`, `Δx=0.08…0.00125`; `F` wild off `[0,1]` | ratios `1.1397, 1.1256, 1.1277, 1.1282` (recomputed); Lean: `u=u₁>1`, left `∞` | README true; Lean false | R01 |
| 7.1 Tadmor iff | `(a,b,b)`, `(a,a,b)`; Burgers `(0,1,2)` | `⟪wb−wa,g⟫=ψb−ψa`; defect `½(D(a,b)+D(b,c))`; `G=0, 1`; `7/6−1/6=1` | true | none |
| 7.2, 7.3 | `η=u²/2`; `η=−log u`; `exp`; central flux | `(a²+ab+b²)/6`; `ab/2`; `(eᵃ+eᵇ)/2 = 2.5806`; `1/4 ≠ 1/6` | true | none |
| 8.1–8.5 Riemann problem | `a=b`; `m=0`; shallow water `(1,0)→(2,−√3)`; trivial wave at any speed | weak form `∫φ(t,st)[f(a)−f(b)−s(a−b)]`; `[hv]=−√3`, `[flux]=3`; `−2.280<−1.732<−1`; uniqueness a.e. unaffected | true | N02 |
| 9.1 Lipschitz in time | `C≤0`; sup norm duality | `u=c(t)` constant a.e.; pairing `≤ L·` variation in sup norm | true | none |
| 9.3, 9.4 small variation | linear system; `m=1`; Burgers `0→1` | constant `m‖R‖‖R⁻¹‖`; Lax condition equals entropy for convex flux; `λ(1)=1>1/2` fails (B) | plausible; see question | none |

- Source locators checked against the text: 0 of 62 (no cited source readable; see below).
- Library declarations opened at the pin: `TauCeti.totalVariationOn` (TotalVariation.lean:100), `TauCeti.lintegral_enorm_comp_add_sub_le_mul_totalVariationOn` (Translation.lean:333), `TauCeti.exists_subseq_tendsto_setLIntegral_enorm_sub_of_totalVariationOn_le` (Compactness.lean:187), `TauCeti.Real.ofReal_sum_abs_sub_le_totalVariationOn` (Real.lean:185), `exists_contDiffAt_localFlow` (ODE/InitialCondition.lean:217); the ten Mathlib names are pinned by the file's `#check` lines, which elaborate.
- Cross-roadmap citations resolved on main: HamiltonJacobiAndConservationLaws §§5.1, 5.4, 6.1, 6.2, 6.3, 6.4; GeometricMeasureTheory §3.3; SymmetricHyperbolicSystems Layers 2 and 4. The two copied definitions agree with main.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 43 `sorry` warnings and nothing else; no `set_option`, no sorry'd data.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `norm_num`) on a copy: none of the 43 targets closes.
- Elaborated types compared with the README: `IsWeakConservationLaw` and `riemannData` lose `[CompleteSpace E]` (unused in their bodies); `isWeakConservationLaw_singleJump_iff`, which needs it, keeps it. One mismatch of substance: R01.
- Headline theorems (Lax–Wendroff, convergence of monotone schemes, the two order barriers, Kuznetsov and the two rates, Tadmor's characterization, Lax's theorem, existence and the semigroup) are all stated; none is forced through a stand-in. Duplication by object in the pinned Tau Ceti and in the other roadmaps (Lax–Wendroff, Rankine–Hugoniot, Godunov, Kuznetsov, Harten, front tracking, Glimm, entropy stable, Riemann problem): no second owner.

Overlap check: read LaxEquivalenceAndFiniteDifferenceSchemes, CompressibleEulerEquations, EigenvalueApproximationAndAdaptiveFiniteElements, CompressibleEulerEquationsPartII, HamiltonJacobiAndConservationLaws, SymmetricHyperbolicSystems, GeometricMeasureTheory; nothing shared (the scalar Rankine–Hugoniot condition and convex Riemann problem stay with HamiltonJacobiAndConservationLaws §§5.1, 5.4, cited; Friedrichs' scheme for linear systems stays with SymmetricHyperbolicSystems Layer 4).

Source independence: 0 passages compared with 0 sources, none of the seven cited texts being legally readable; largest share HR, 30 of 62 locators; contents not compared with HR (its contents page was not readable). Against the README alone: Layers 1, 2, 5 and 7 draw on other sources, and the order within Layers 8 and 9 is forced by the *Needs* lines 8.2 → 8.3 → 8.4 → 8.5 → 9.2 → 9.3 → 9.4.

Research link: Layers 3–6 state the monotone-scheme theory of Crandall–Majda (1980) and Kuznetsov's estimates as in Holden–Risebro (2015); Layer 7 is Tadmor (2003); Layer 9 is the standard Riemann semigroup of Bressan (2000). The README's "Downstream consumers" names high-order, entropy-stable and Godunov-type schemes. Rests on the README.

## Not verifiable

- Every locator into [HR] (30), [GR] (7), [LV] (7), [Ta] (10), [HV] (2), [Br] (4) and [CM] (2), including all fifteen sampled targets: no legal copy. Springer titles resolve only to a paywalled page; the Cambridge, Oxford and AMS landing pages are on hosts the sources service does not classify; a guess at the author's page for [Ta] returned not found.
- The README's remark that the last display of [HR, Example 3.16] has `2√(Tδ)` for `4√(Tδ)`: the source was not read.
- The contents of the author's prior formalization (lean-NASC): the repository was not opened.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share, Holden–Risebro (HR, 30 of 62 locators), and every other cited text could not be read; wording, arrangement and all locators are unchecked against them.
- Licence: `README.md` "Prior formalization" (line 863) names the author's repository lean-NASC (Apache-2.0 by the README), from which three declaration names of `Suggested.lean` come; the repository was not opened.
- Scope: the subject is textbook numerical analysis of conservation laws with refereed sources (Crandall–Majda 1980, Tadmor 2003, Bressan 2000); nothing to flag beyond the unread texts.
