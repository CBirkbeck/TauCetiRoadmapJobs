# Review of LinearFlowsOnToriAndSmallDivisors (pull request #9848 at 60ac988)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed or re-derived (degenerate cases `d = 0, 1`, `w = 0`, negative `τ`, junk values of division by a zero divisor), every number in the Checks was recomputed and agrees, and `Suggested.lean` elaborates with 27 `sorry` warnings and nothing else. There are two small corrections and two format notes, none blocking. None of the six cited books could be read legally here, so no locator was checked against its text; that, and the relation to the author's own Lean project, are left to the human reviewers.

## C01 — The family theorem of 7.1 is stated for any open interval in the README and for a bounded one in Lean

An implementer who proves `exists_contDiffOn_family_solution` and `exists_contDiffOn_solution_of_deriv_ne_zero` as written has not proved the README's targets for `I = ℝ` or a half-line: both signatures take `{a b : ℝ}` and work on `Ioo a b` (`Suggested.lean`, lines 313 and 326), while 7.1 says "a parameter `x` in an open interval `I`" (README line 545).

The unbounded case does follow, because the solution with mean zero that is continuous in all variables is unique (each `λₙ` has isolated zeros under the hypothesis, so each coefficient is fixed on a dense set), and the solutions on an exhaustion by bounded intervals therefore agree. Either say in 7.1 that `I` is bounded and that the general case follows by this uniqueness, or state the two theorems on an open `Set.OrdConnected` set (or with `a b : EReal`).

## C02 — Several targets carry no locator and the README does not say that they are derived here

A reader cannot tell which targets are taken from the literature and which are the roadmap's own consequences of it. No source is given for the weighted integral over a period and the two criteria after it (2.2; the D'haeseleer citation there is for the name of the condition), the criterion of 2.3, the number-field target of 3.3, the target of 5.2, the three targets of 7.1 (the D'haeseleer citation at line 561 is for the remark on irrational `ι(x)` only) and the counterexample of 7.2. The transversal family theorem is one of the main theorems of the Summary.

I checked each of these by its proof route and found them correct (rows below), so nothing stated is in doubt. The smallest change is one sentence in each of these sections: a locator where a source states the result (for the two-dimensional target of 7.1, the source of the condition of 2.2, if it states sufficiency), and otherwise a plain statement that the target is proved by the route given and is not quoted from a source.

## N01 — The docstrings of the 27 theorems give only a section number

`/-- §1.1 -/` and the like (`Suggested.lean`, lines 68 to 337) do not state the mathematics. One sentence each, as the definitions already have, would let the file be read without the README.

## N02 — Library names are written without their namespace

For example `mFourierCoeff_eq_smul_of_hasDerivAt`, `tendsto_inv_smul_intervalIntegral`, `denseRange_coe_add_mul_iff`, `linearFormExponent`, `centeredPrimitive` and `linearTorusFlow` are `TauCeti.UnitAddTorus.…`, `TauCeti.AddCircle.…` or `TauCeti.…` at the pin. The README names the file for each in the supplier contracts, which is enough to find them; the full names there would make the search exact.

## Questions for the author

- Does D'haeseleer et al., §4.10, state the condition (4.10.4) as sufficient as well as necessary for a single-valued solution on a family of surfaces with `ι' ≠ 0`, or only as necessary? I could not read the book (paywalled), so I could not tell whether the two-dimensional target of 7.1 has a locator there.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 finite criterion, invariant functions | `w=(1,1)`, `g=sin 2π(2θ−ζ)`; `w=0`; `d=0` | `n·w=1`, `∂_w(−cos/(2π))=sin`; `w=0`: all `n` resonant, forces `c=0`; `d=0`: `divisor=0`, `c 0=0` | true | none |
| 1.2 uniform averages | `w=(1,1)`, `θ=0.2, ζ=0.7, T=50.3`; `e_n` bound | average `−1.0030093`, `Pf=−1`; `|avg e_n| ≤ 2/(2πT|n·w|) = 1/(πT|n·w|)` | true | none |
| 2.1 bounded integrals (both targets) | circle flow, `g=cos 2πz`; `g=1`; identity flow on `[0,1]` | integrals `(sin 2π(z+t)−sin 2πz)/(2π)`, `≤ 1/π`; `u(φ_h x)−u(x)=∫₀ʰ g`; lsc `u` has continuity points on a Baire space | true | none |
| 2.2 weighted integral, periodic criteria | `h=1`; `w=(1,1)`, `T=1` and `T=2`, point `(0.13,0.41)` | `h=1`: `T/2 = 0 + (T/2)·1`; `W' = h − mean`, mean of `W` is `(T/2)·mean`; value `−0.0935489` for both `T` | true | none |
| 2.3 square integrable solutions | `w=0`; `d=1,w=1`; junk `x/0=0` at resonant `n` | quotient coefficient `f̂(n)(e^{2πit n·w}−1)/t`, limit `2πi(n·w)f̂(n)`; Lean sum has term `0` where `divisor=0` | true | none |
| 3.1 exponent: lower bound, linear form | `(√2,1)`; `d=1,w=1,τ=−1`; `d=0`; Liouville `Σ10^{−j!}` | `|m√2+k| ≥ (√2−1)/‖n‖`, equality at `(1,−1)`; `d=1`: `|n| ≥ |n|¹`; empty `θ`: exponent `0 ≠ ⊤`; divisor `≈ m^{−j}` | true | none |
| 3.2 measure and category | `d=0,1`; `τ<d−1` | slab measure `≤ CR^{d−1}c‖n‖^{−τ−1}`, summable iff `τ+1>d`; `c‖n_j‖^{−τ} < ‖n_j‖^{−j}/j` forces `c<1/j` | true | none |
| 3.3 algebraic vectors | `(1,∛2,∛4)` to 150; `(1,√2,√3)` to 60; `D=1`; `d=0,1` | minima `0.15804` at `(−1,−3,3)` and `0.31784` at `(0,−1,1)`; norm `≥1`, other `D−1` conjugates `≤ C‖n‖` | true | none |
| 4.1 differentiable data (both targets), Sobolev bound | `d=0`; `d=1,w=1,τ=−1`; golden mean modes `(610,−987)`, `(8,−13)` | `Σ‖n‖^{2K}|ĝ|² ≤ d(2π)^{−2K}M²`; `Σ‖n‖^{2(k+τ−K)}<∞` iff `K>k+τ+d/2`; ratios `217.087`, `2.856` | true | none |
| 4.2 analytic data | `d=0`; `τ<0` (excluded: `d=1,τ=−1` would give `δ^{1/2}`); `d=1,τ=1` sum | `Σ|Ĝ|²e^{4πρ|n|₁} ≤ 2ᵈM²`; `δ³Σn²e^{−4πδ|n|}`: `0.0020145` (0.05), `0.0020157` (0.01), limit `0.0020157` | true | none |
| 4.3 characterization | `d=0`; `d=1,w=0`; `w=(1,1)` | `d=0`: both sides hold; `w=0`: left false (`0 ≥ c`), right false for `e_1`; resonance `n`: `e_n` unsolvable | true | none |
| 5.1 obstruction | choice of `n_j`; single term | `|ĝ(±n_j)|<‖n_j‖^{−j}`, `Σ_j‖n_j‖^{N−j}<∞`; `|f̂(n_j)|=1/(2π)` against Riemann–Lebesgue; one term's integral `≤ 2/π` | true | none |
| 5.2 size of the obstruction | combination `Σ a_k G_k`, `a_k≠0` | coefficient `a_k(n_j·w)` on an infinite subsequence gives `|f̂(n_j)|=|a_k|/(2π)` | true | none |
| 6.1 translations (suspension, smooth solutions) | `d=0`; `α=1/2`; `n=0` row of `(1,α)`; `x=1/2` | `|k| ≥ c|k|^{−τ}` forces `τ ≥ −1`; `2 sin πy ≥ 4y` on `[0,1/2]`, equal at `1/2`; `−g/2` solves `cos 2πz` | true | none |
| 6.2 variable speed | golden mean, `1/u=1+cos(2π(x₁−x₂))/2`, RK4 to `t=5`; `d=1` | `κ=1`; `x(t)−x(0)−tw=(−0.04794,−0.02963)`; `Φ` defect `≈10⁻¹⁴`; `det(I+w∇hᵀ)=1+∂_w h=κ/u>0` | true | none |
| 7.1 division, transversal families, two dimensions | `j=0`; scaling `λ→sλ`; `ι(x)=x`; `w=(x,x²,1)` | `h=A/B`, `|B|≥β`, terms `QΛᵐ/β^{m+1} ≤ QΛʲ/β^{j+1}` as `Λ≥β`; `d=2`: `|mι'|≥β₀`, `m=0` gives `|k|≥1`, so `τ=0`; `(x−1)²`, `2x−2` | true | C01 |
| 7.2 critical point | `x≠0`, mode `(1,0)`; `g=x²cos 2πθ`; `ι=x³` | divisor `x²`, coefficient `(x/2)/(2πi x²)=1/(4πi x)`, unbounded; `x²` data: `sin(2πθ)/(2π)`; `x³`: `1/x²` | true | none |
| Lean definitions `IsDiophantine`, `IsDiophantineMod`, `IsFlowSolution` | `c ≤ 0`; `n=0` excluded; `‖n‖ ≥ 1` | `rpow` on base `≥1`; sup norm on `d → ℤ` agrees with the norm of `ℤ × (ι → ℤ)` in `linearFormExponent` | as intended | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none) | no `*Needs:*` item cites another roadmap | n/a | n/a | the roadmaps named in the Summary, the Scope and the prose were resolved on main: all sections exist |

- Downstream use: smooth solvability for Diophantine `w` (Summary; 4.1), 4 clauses: torus and smooth functions → Mathlib `UnitAddTorus`, Tau Ceti `mem_smoothFunctions`; Diophantine → 3.1 `IsDiophantine`; derivative along `w` → Conventions `IsFlowSolution`; mean → Mathlib integral.
- Downstream use: analytic estimate for the perturbation step (Downstream consumers; 4.2), 5 clauses: strip → `strip`; holomorphy → Mathlib `DifferentiableOn ℂ`; periodicity and mean → stated in the signature; Diophantine → 3.1; bound `C M δ^{−(τ+d/2)}` → 4.2 with `C` quantified before `w`.
- Downstream use: families across resonances (Summary; toroidal fields; 7.1), 5 clauses: smooth family → `ContDiffOn` on `Ioo a b ×ˢ univ`; transversality → hypothesis `hN`; vanishing coefficients → `mFourierCoeff`; solution → `IsFlowSolution`; closed-orbit integrals → Tau Ceti `linearTorusFlow`. Unbounded intervals: C01.
- Source locators checked against the text: 0 of 19 (no cited book is legally readable here). Library declarations opened at the pin: 16 (among them `Analysis/Fourier/Torus/Decay.lean` `mFourierCoeff_eq_smul_of_hasDerivAt`, `Analysis/Fourier/Kronecker.lean` `tendsto_inv_smul_intervalIntegral` and `AddCircle.denseRange_coe_add_mul_iff`, `Analysis/ODE/PeriodicAveraging/Primitive.lean` `centeredPrimitive` and `eq_centeredPrimitive_of_hasDerivAt`, `NumberTheory/DiophantineApproximation/LinearFormExponent.lean` `linearFormExponent`, `card_le_linearFormExponent`, `linearFormExponent_eq_top_iff`, `Dynamics/Flow/Deriv.lean` `Flow.hasDerivAt_apply_flow_iff`, Mathlib `intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'`).
- Cross-roadmap citations resolved on main: 9 (ClassicalErgodicTheory §§0.3, 3.1–3.4, 8.5; HyperbolicDynamicsAndThermodynamicFormalism §4.1; DiophantineApproximationAndTranscendence §§0.4–0.6; SubspaceTheorem §1.2; ProbabilisticAndMetricNumberTheory §§2.3–2.6; PeriodicAveragingForODEs Layer 1; NoncommutativeGeometry's condition `|1−λⁿ|⁻¹ ≤ C(1+|n|)ᵏ`, which is `IsDiophantineMod` for `d = 1`).
- Automatic checks: all passed. The dependency check printed `depcheck: 168 roadmaps, 1147 edges, 0 problem(s)`; the section check printed `sections: 0 finding(s)`. `lake env lean` on `Suggested.lean`: 27 `sorry` warnings, no other message beyond the `#check` output. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 27 closes. Elaborated types compared with the README statement by statement: three definitions (`toTorus`, `IsFlowSolution`, `strip`) drop `[Fintype d]`, which they do not use; the only difference of generality is C01.
- Duplication by object at the pins: no Diophantine vectors, no Gottschalk–Hedlund theorem, no solvability of `∂_w f = g` in Mathlib or Tau Ceti; Tau Ceti's `toTorus` in `Analysis/Fourier/Torus/Decay.lean` is private. On main and at the open heads no roadmap states these targets.

Overlap check: read CircleHomeomorphismsAndDenjoy, PeriodicAveragingForODEs, ClassicalErgodicTheory, NoncommutativeGeometry; nothing shared (PeriodicAveragingForODEs owns the mean and the centered primitive, which 2.2 cites; the weighted integral is not stated there; NoncommutativeGeometry states its Diophantine hypothesis inline and owns no definition of it).

Source independence: 0 passages compared with 0 sources, since the text of none of the six cited books could be read; largest share Broer–Takens, 5 of 19 locators; its table of contents could not be read (the publisher's page did not load), so the comparison of contents was not made. By the README's own locators the 19 citations are spread over six books and no layer cites one book alone.

Research link: Layer 4 is the linear step of the perturbation theory in Arnold 1988, §12, and Broer–Takens 2011, §5; Layer 2 is the Gottschalk–Hedlund theorem of Katok–Hasselblatt 1995, §2.9; the condition of 6.1 is used for the cohomology of the noncommutative torus (NoncommutativeGeometry on main). Rests on the README's citations, not on the texts.

Scope: mainstream mathematics — the headline targets are cited to Katok–Hasselblatt (Cambridge UP 1995), Katok–Niţică (Cambridge UP 2011), both DOIs resolved to the publisher's pages, and to Arnold (Springer 1988), Broer–Takens (Springer 2011), Siegel–Moser (Springer 1995), D'haeseleer et al. (Springer 1991), as the README gives them; the family theorem of 7.1 has no locator (C02).

## Filed text

Filed text: none found.

## Not verifiable

- Katok–Hasselblatt, Theorem 2.9.4 (p. 102), Proposition 2.9.5 (pp. 103–104), (2.9.7): Cambridge UP, no legal copy found.
- Katok–Niţică, p. 135: Cambridge UP, no legal copy found.
- Arnold, §12, Lemmas 3 and 4 (pp. 116–117); Broer–Takens, Definition 5.4, Lemma 5.5, Theorem 5.7, Exercises 5.12–5.15; Siegel–Moser, §36, pp. 259–261; D'haeseleer et al., (4.10.4), pp. 94–95: Springer, paywalled.
- The module list under "Prior formalization" (lean-plasma at `800389f`): the repository's front page confirms the owner and the Apache 2.0 licence; the five modules were not opened.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" names lean-plasma (Braams, Apache 2.0), a repository of the pull request's author, as proving special cases for `d = 2`. I did not compare `Suggested.lean` with its files.
- Not tested: no cited book could be read legally, so the wording and the arrangement were not compared with any source, Broer–Takens (5 of 19 locators) included.
