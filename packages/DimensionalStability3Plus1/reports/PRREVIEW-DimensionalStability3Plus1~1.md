# Review of DimensionalStability3Plus1 (pull request #3910 at 7dcb5a0)

**Verdict:** needs changes

**Summary.** Changes are needed: nine findings. The scalar computations of Layers 1, 3 and 4 are correct (recomputed below), but the step from them to dynamics and to operators is not planned soundly: the stability step cites a linearization theorem that cannot apply to a centre and that the named supplier does not state, the all-state quantum step has no statement and is false for `d ≥ 5` as worded, the Hardy contract drops a hypothesis and names a supplier that excludes the several-variable inequality, and Layer 2 contains two false values and feeds no later layer. The folder has no `Suggested.lean`, the pull request edits the repository's top-level README, and no target carries a source locator. There are two small corrections and two format notes; the scope question (whether the subject is research mathematics) is left to the human reviewers.

## R01 (P1) — The folder has no `Suggested.lean`, so the roadmap has no acceptance test and nothing was built

The folder contains only `README.md` and `metadata.toml`. The README nevertheless writes `radialForce`, `dilationEnergy`, `AllCircularOrbitsStable`, `BddBelowAllCouplings` and `spacetime_four_of_stability` in code font, which a reader takes as declared names; the last two predicates are not even defined in prose (4.1, line 40, is their only occurrence), so the headline of Layer 4 cannot be read exactly.

Every scalar statement of 1.2, 1.3, 3.2, 3.3 and 4.1 is statable against the pinned Mathlib (real powers, `deriv`, `BddBelow`, `Filter.Tendsto`). Add `TauCetiRoadmap/DimensionalStability3Plus1/Suggested.lean` with a single `import Mathlib`, the namespace `TauCetiRoadmap.DimensionalStability3Plus1`, real-bodied definitions of the two functions and the two predicates, and the headline theorems with `sorry`; define the two predicates in the README where they are first used. See R08 for which statements deserve to be the headlines.

## R02 (P1) — The pull request edits the repository's top-level `README.md`

The diff against main adds a line for this roadmap to the roadmap list in the top-level `README.md` (one insertion, after the entry for Differential geometry, Part II). That list is regenerated after a merge and is not edited by a roadmap pull request; the edit also conflicts with every other pull request that touches the list. Remove the change so that the pull request touches only `TauCetiRoadmap/DimensionalStability3Plus1/`.

## R03 (P1) — The stability step cites a linearization theorem that LyapunovStabilityOfODEs does not state and that cannot hold here

Item 1.4 and the contract "Linearized stability theorem: negative derivative of the effective 1D radial potential/force at an equilibrium implies Lyapunov stability" (line 52) rest the passage from `G'(r₀) < 0` to stability on linearization. The radial system `r' = v`, `v' = G(r)` has linearization `[[0, 1], [G'(r₀), 0]]` at `(r₀, 0)`, with eigenvalues `±i√(−G'(r₀))`: real part `0`. LyapunovStabilityOfODEs 5.2 (`isExponentiallyStable_of_re_neg`) requires every eigenvalue to have negative real part, 5.3 requires one with positive real part, and its scope excludes centres; no section of it states the cited theorem. An implementer following the contract is stuck.

The true route is the energy function: `V(r, v) = v²/2 + U(r) − U(r₀)` with `U' = −G` is positive definite near `(r₀, 0)` when `G'(r₀) < 0` and constant along the flow, so LyapunovStabilityOfODEs 3.1 (`isLyapunovStable_of_lyapunov`) applies. That statement already has an owner on main: SymplecticGeometry, IntegrableSystems §4.2 (planar central forces) proves that a nondegenerate minimum of the effective potential gives a Lyapunov-stable equilibrium `(r₀, 0)` of the reduced Hamiltonian; the open roadmap BertrandsTheoremAndTheKeplerProblem 1.2 states the instability at a maximum and points to the same §4.2 for the minimum. Replace the contract by a citation of IntegrableSystems §4.2 (or of LyapunovStabilityOfODEs 3.1 with the energy function named), state 1.4 with its hypotheses and conclusion (which ODE on which space, which equilibrium, Lyapunov and not asymptotic stability), and say what is claimed for `d = 4` and `d ≥ 5` (see R08).

## R04 (P2) — Item 3.4 is not a statement, and as worded it is false for `d ≥ 5` and for `d = 4`, `k > 1`

Item 3.4 (line 36) asks to "upgrade the dilation-orbit bound to the full quadratic form of `−Δ − k|x|^(−(d−2))` on `H¹(ℝ^d)` for `d ≥ 3`". Read as a lower bound for `d ≥ 3` it is false: for `d = 4` the form `∫|∇u|² − k∫|u|²/|x|²` is bounded below exactly when `k ≤ (d−2)²/4 = 1` (sharp Hardy constant), and for `d ≥ 5` it is unbounded below for every `k > 0` (apply the dilation of 3.2 to one test function: `λ²T − kλ^(d−2)W → −∞`). Only `d = 3` has a bound for every `k`, namely `−k²/4` (the Coulomb ground state `e^(−kr/2)` has `T = k²/4`, `W = k/2`, and the scalar bound of 3.2 gives `−(kW)²/(4T) = −k²/4`, attained).

State the three cases as targets with their hypotheses: the form domain (for `d = 4` and `d ≥ 5` the potential is not form-bounded, so say `C_c^∞(ℝ^d ∖ {0})` or the natural form domain), the bound `≥ −k²/4 ‖u‖²` for `d = 3` and every `k > 0`, boundedness below iff `k ≤ 1` for `d = 4`, and unboundedness for `d ≥ 5`. Also state the identity that ties the scalars of 3.1 to states, `T = ‖∇u‖²`, `W = ∫|u|²|x|^(−(d−2))`, and `E(u_λ) = λ²T − kλ^(d−2)W` for `u_λ(x) = λ^(d/2)u(λx)`; at present no target says what `T` and `W` are. For `d = 3` on `ℝ³`, QuantumFoundations §9.5 already proves that `1/|r|` is infinitesimally `−Δ`-bounded, which gives the lower bound; cite it for that case.

## R05 (P2) — The Hardy contract omits the boundary hypothesis and asks HardyHilbertAndCarlemanInequalities for an inequality it excludes

The contract (line 58) states `∫₀^∞|u'|² ≥ ¼∫₀^∞|u/r|²` with no hypothesis on `u`. For `u(r) = e^(−r)` the left side is `1/2` and the right side is infinite. The supplier's statement (2.3, `hardy_deriv_le`) assumes `F` absolutely continuous on compact subintervals of `(0, ∞)` with `F(x) → 0` as `x → 0⁺`; carry that hypothesis.

The contract then adds "and its `d`-dimensional radial counterpart". HardyHilbertAndCarlemanInequalities lists Hardy inequalities in several variables under what lies beyond it and is not to be implemented there, so nobody on main owns what 3.4 needs for `d = 4` (constant `(d−2)²/4` on non-radial functions). The open roadmap HardyAndRellichInequalitiesInSeveralVariables 1.1 states it (`p = 2`, `s = 0`: `∫|u|²/|x|² ≤ (2/(n−2))²∫|∇u|²`, with best constant in 1.3). Cite that section for the several-variable inequality, or state exactly the radial reduction this roadmap will prove from the half-line inequality and for which functions.

## R06 (P2) — Layer 2 gives two wrong values: the self-perimeters are 6 and 8, and `2n sin(π/n)` is the perimeter of the `n`-gon

Item 2.1 (line 24) says the hexagonal and square unit circles "have self-perimeters `π_hex = 3` and `π_sq = 4`". The unit circle of the sup norm has four sides, each of sup-norm length 2: self-perimeter 8. The unit circle of the norm whose ball is a regular hexagon has six sides, each of length 1 in that norm: self-perimeter 6. The numbers 3 and 4 are half the self-perimeter. Write "half self-perimeters 3 and 4" or "self-perimeters 6 and 8".

Item 2.2 (line 25) calls `2n sin(π/n)` the perimeter of the inscribed `2n`-gon. At `n = 2` the inscribed square has perimeter `4√2 ≈ 5.657`, the formula gives `4`; at `n = 3` the inscribed hexagon has perimeter `6`, the formula gives `3√3 ≈ 5.196`. The formula is the perimeter of the regular `n`-gon inscribed in the unit circle (the `2n`-gon has `4n sin(π/(2n))`). Correct the polygon or the formula, and say from which `n` the statement is meant (`n = 1` gives `0`).

## R07 (P2) — Layer 2 supplies nothing to Layers 1, 3 and 4, and the "Gołąb extremal bounds" the summary announces are not stated

The summary says the roadmap develops "a unified, constructive path from normed-plane geometry (Gołąb 1932) … to the combined classical-and-quantum stability lock", that Layer 2 "establishes the Gołąb extremal bounds", and the scope claims ownership of a "Gołąb–inner-product bridge". No target states such a bridge: the statements of 1.1–1.3, 3.1–3.3 and 4.1 use real numbers only and nothing from Layer 2, and no item cites Layer 2. Gołąb's theorem itself (the self-perimeter of the unit circle of a normed plane lies in `[6, 8]`, with the extremal cases) is not a target; 2.1 only names the two extremal examples. MeanWidthAndCauchyFormulas on main records the theorem as not treated, so it has no owner.

What Layer 2 does state asks an implementer for little: the failure of the parallelogram law for one norm is a two-vector computation; `2n sin(π/n) < 2π` is Mathlib's `Real.sin_lt` at `π/n`; the bound `−‖H‖‖ψ‖² ≤ Re⟨ψ, Hψ⟩` is `re_inner_le_norm` with `ContinuousLinearMap.le_opNorm`; "maximal three spatial axes" for the Pauli triple is not a statement (maximal among what: pairwise anticommuting Hermitian involutions in `M₂(ℂ)`?).

Either state the theorem that connects the layers (what about a norm on `ℝ^d` is assumed, and which statement of Layers 1, 3 or 4 is proved from it), or remove the claims of a path and a bridge from the summary and the scope and present Layer 2 as what it is. If Gołąb's theorem is meant to be owned here, state it as a target with hypotheses and a locator.

## R08 (P2) — The headline of Layer 4 is a statement about free real numbers and mentions neither an orbit nor an operator

As far as it can be read (R01), 4.1 says: for `d ≥ 3`, (`G'(r₀) < 0` at every zero of the scalar function `G`) and (for all `k > 0` the scalar function `λ ↦ λ²T − kλ^(d−2)W` is bounded below on `(0, ∞)`) hold iff `d = 3`. Each conjunct alone is already equivalent to `d = 3` among `d ≥ 3` (the first is `d < 4` by 1.3; the second is 3.3), so the conjunction adds nothing, and the theorem is elementary algebra on its hypotheses: it does not involve the central-force equation or the Schrödinger form that the title and summary are about. "Stability" in `AllCircularOrbitsStable` would then name a sign condition on a derivative, not stability. It is also not said whether `T, W` are fixed or universally quantified.

State the lock on the roadmap's objects: for `d ≥ 3`, (every circular orbit equilibrium of the radial equation is Lyapunov stable, for all `k > 0`, `r₀ > 0`) and (the form of R04 is bounded below for all `k > 0`) iff `d = 3`. This is true and needs more than the scalar facts: for `d = 4`, `G(r) = (L² − k)/r³` vanishes identically on a circular orbit, so `r'' = 0` and the perturbation `(r₀, ε)` drifts linearly (unstable although `G' = 0`); for `d ≥ 5`, `G'(r₀) > 0` gives an eigenvalue `+√G'(r₀)` and LyapunovStabilityOfODEs 5.3 applies. Keep the scalar classification as the lemmas of Layers 1 and 3.

## R09 (P2) — No target carries a source locator

The four references are listed at the end, and no item of any layer cites a theorem, section, equation or page of them, so no statement can be checked against a source and a reader cannot tell which reference supports which claim (for instance which of Ehrenfest, Tangherlini and Landau–Lifshitz is meant to support the `d`-dimensional classification of 3.2, or where Gołąb's values of 2.1 are). Add, at each target, the reference with its section, equation or printed page.

## C01 — `dilationEnergy` uses a natural-number exponent `d - 2`, which is `0` for `d = 0, 1`

In 3.1 (line 30) `d : ℕ`, so `lam ^ (d - 2)` is `lam⁰ = 1` at `d = 1`, where the scaling law gives `λ^(−1)`. Nothing stated for `d ≥ 3` is affected, but the definition is given for every `d`. Use an integer exponent as `radialForce` does, or restrict the definition to `d ≥ 2` in the sentence.

## C02 — The description does not mention the change outside the folder or the absent Lean file, and its formulas are damaged

The description says the pull request "Adds a roadmap" and does not say that it also edits the top-level `README.md` (R02) or that the folder has no `Suggested.lean` (R01). Two formulas lost their text: "in  = 3$ spatial dimensions ( + 1 = 4$ spacetime dimensions)" and "the classical  + 1$ Minkowski setting". Suggested text: "in d = 3 spatial dimensions (d + 1 = 4 spacetime dimensions)" and "the classical 3 + 1 Minkowski setting"; after the repairs, name the suppliers actually cited.

## N01 — Mathematics is written in LaTeX with `$…$` throughout

The house style is Unicode, with formulas in code spans (`G'(r₀) = (d − 4) k r₀^(−d)`), since `$…$` does not render where the README is read.

## N02 — The Provenance section is process text

It records a toolchain version, a count of `sorry` and an axiom list for an external repository. A reference to a prior formalization can stay as one line naming the repository; the roadmap's targets should not depend on it.

## Questions for the author

- Landau–Lifshitz §35 treats, as far as I recall, the potential `−β/r²` in three dimensions; is it cited for the `d = 4` critical case by analogy, and where is the `d`-dimensional quantum classification taken from? I could not read the book.
- Ehrenfest's volume 20 of the Amsterdam Proceedings is usually dated 1918 (communicated 1917); which year does the printed issue carry? I could not read it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 circular orbit exists, `L² = k r₀^(4−d)` | `d=3,k=1,r₀=2`; `d=4` | `G(2)=2/8−1/4=0`; `d=4`: `L²=k`, `G≡0` | true | none |
| 1.2 `G'(r₀) = (d−4)k r₀^(−d)` | general; `d=3,k=1,r₀=1`; `d=4`; `d=5` | `−3L²/r₀⁴+(d−1)k r₀^(−d)` with `L²=k r₀^(4−d)`: `−1`, `0`, `+k r₀^(−5)` | true | none |
| 1.3 `G'(r₀)<0 ↔ d<4` (`k,r₀>0`) | `d=0..5` | signs `−,−,−,−,0,+` | true | none |
| 1.4 stability from `G'<0` | linearization at `(r₀,0)` | eigenvalues `±i√(−G')`, real part `0`; supplier 5.2 needs `<0` | contract wrong | R03 |
| 2.1 self-perimeters | sup norm; hexagonal norm | `4×2=8`; `6×1=6`; README says `4`, `3` | false as worded | R06 |
| 2.2 `2n sin(π/n)` for the `2n`-gon | `n=2`, `n=3`, `n=1` | square `5.657` vs `4`; hexagon `6` vs `5.196`; `n=1`: `0` | false as worded | R06 |
| 2.3 operator bound | `H=−1`, `ψ` unit | `−1 ≤ −1`, equality; one-line from `re_inner_le_norm` | true, trivial | R07 |
| 3.1 `dilationEnergy` | `d=1`, `d=2`, `d=3` | exponent `d−2` in ℕ: `0,0,1`; scaling law wants `−1,0,1` | junk at `d≤1` | C01 |
| 3.2 `d=3` bound | minimum at `λ=kW/(2T)` | value `−(kW)²/(4T)`; hydrogen `T=k²/4,W=k/2`: `−k²/4` | true | none |
| 3.2 `d=4` iff `kW≤T` | `kW=T`, `kW=2T` | `λ²(T−kW)`: `0`; `−λ²T→−∞` | true | none |
| 3.2 `d≥5` | `d=5` | `λ²T−kλ³W→−∞` (`k,W>0`) | true | none |
| 3.3 all couplings iff `d=3` (`d≥3`) | `d=3,4,5` | bounded; fails at `k=2T/W`; fails all `k` | true | none |
| 3.4 all-state bound | `d=3,4,5` | `−k²/4`; iff `k≤(d−2)²/4=1`; unbounded | no statement; false if read for `d≥3` | R04 |
| Hardy contract | `u=e^(−r)` | LHS `1/2`, RHS `∞` | hypothesis missing | R05 |
| 4.1 lock | each conjunct alone, `d≥3` | `d<4 ⇒ d=3`; 3.3 `⇒ d=3` | true, scalar only, conjunct redundant | R08 |
| 4.2 Check | `d=4`, `d=5` | `G'=0` and `kW>T` fails; `G'>0` and `−∞` | true | none |
| 4.1 on carriers (proposed) | `d=4` radial ODE | `G≡0`, `r''=0`, `(r₀,ε)` drifts: unstable | true statement available | R08 |

- Source locators checked against the text: 0 (the README has none; no cited text could be read).
- Library declarations opened at the pin: `Real.sin_lt` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean), `re_inner_le_norm`, `parallelogram_law_with_norm` (Mathlib/Analysis/InnerProductSpace/Basic.lean); no Pauli-matrix or Gołąb declaration in pinned Mathlib or Tau Ceti; no central-force or `IsLyapunovStable` declaration in pinned Tau Ceti.
- Cross-roadmap citations resolved: 3 roadmaps on main (LyapunovStabilityOfODEs 3.1, 5.2, 5.3 and scope; HardyHilbertAndCarlemanInequalities 2.3, downstream consumers, beyond-this-roadmap list; QuantumFoundations §8.1, §9.5), plus SymplecticGeometry IntegrableSystems §4.2 and the open BertrandsTheoremAndTheKeplerProblem 1.2 and HardyAndRellichInequalitiesInSeveralVariables 1.1.
- Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: not run, there is no Lean file; the `#check` comparison of signatures was therefore not possible.
- Downstream use: the lock on carriers (title and summary), 4 clauses: radial ODE and its equilibrium → no target (R03, R08); Lyapunov stability → LyapunovStabilityOfODEs 1.2, proof via IntegrableSystems §4.2 (not cited, R03); Schrödinger form and its domain → no target (R04); lower bound for all `k` → QuantumFoundations §9.5 for `d = 3`, several-variable Hardy unowned as cited (R05).
- Downstream use: scalar lock 4.1, 3 clauses: `G` and its derivative → 1.1–1.3; dilation functional → 3.1–3.3; the two predicates → undefined (R01).
- Overlap check: read SphericalNonAbelianYangMillsGap, HardyAndRellichInequalitiesInSeveralVariables, NBodyProblemAndCentralConfigurations, RigidBodyAndTheEulerTop (the main and results lists are empty), and BertrandsTheoremAndTheKeplerProblem; stability of a circular orbit at a minimum of the effective potential: SymplecticGeometry IntegrableSystems §4.2 (main); instability at a maximum: BertrandsTheoremAndTheKeplerProblem 1.2; several-variable Hardy: HardyAndRellichInequalitiesInSeveralVariables 1.1; nothing else shared.

Source independence: 0 passages compared with 0 sources, since none of the four cited texts could be read; the README has no locators, so no source has a share and no table of contents was compared; the README's prose is short statements of formulas.

Research link: none found. The README calls the results classical (Ehrenfest 1917, Tangherlini 1963) and names no later research that uses its targets; the claimed new contribution is the arrangement itself. Rests on the README.

## Not verifiable

- Ehrenfest 1917: no legal copy found by citation; the Royal Netherlands Academy's digital library host is not a classified source.
- Tangherlini 1963: resolves only to a paywalled page.
- Gołąb 1932: no legal copy found.
- Landau–Lifshitz, Quantum Mechanics §35: no legal copy found.
- The external formalization named under Provenance was not opened; no statement of the review relies on it.

## Source issues

- none

## For the human reviewers

- **Scope.** The headline (4.1) is elementary calculus on real scalars; sources are two physics papers (1917, 1963) and a textbook; the description states the new contribution is the "unified path", which no cited refereed source states. No later theory using the targets is named.
- **Scope.** The conclusion "locking the spacetime dimension" (README line 3) is a physical interpretation, not a mathematical statement; the temporal axis is "taken by construction".
- **Licence.** The README's Provenance section points to an external repository of the author's as a prior formalization; its licence was not read, and with no `Suggested.lean` there is nothing to compare with it yet.
- **Not tested.** None of the four references could be read, so wording and arrangement were not compared with any source.
