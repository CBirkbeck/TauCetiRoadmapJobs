# Review of FiniteVolumeSchemesAndHyperbolicSystems (pull request #3254 at df5b3b7)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 133 lines changed since 1d83ba8 finds both
earlier findings repaired and no new one. The `√Δx` rate now carries the local Lipschitz hypothesis
on the numerical flux in Lean, and the viscous rate now rests on a stated identification of bounded
classical solutions with the supplier's mild solution, whose route I checked step by step. There is
one format note, not blocking. No cited source could be read legally, so every source locator,
including the two new ones into Holden–Risebro, is unverified; that and the declared prior
formalization are left to the human reviewers.

## N01 — The sentence on why the rate needs a locally Lipschitz flux describes the formal encoding, not the mathematics

In 6.3 (`README.md` line 513) "the entropy inequalities of a function with values outside `[m, M]`
can degenerate to non-measurable integrands, and the statement without it is false" is true of the
Lean statement, where an integral of a non-measurable integrand is `0`; on paper the inequality is
simply not defined. Would "the entropy inequalities then need not be meaningful for a function with
values outside `[m, M]`, and no longer determine `u`" serve?

## Previous findings

- R01 — repaired: `exists_lintegral_schemeApprox_sub_le_sqrt` now has `(hFl : LocallyLipschitz F)`
  (`Suggested.lean` line 553), and 6.3 says "under the hypotheses of 4.4 (in particular `F` locally
  Lipschitz)".
- R02 — repaired: 6.3 opens with "Classical solutions are the viscous approximation", with a
  Duhamel route into HamiltonJacobiAndConservationLaws §6.3; the rate's route cites it; Lean adds
  joint continuity of `∂ₓuδ`, `∂ₓ²uδ`.
- C01 — repaired: the description lists both roadmaps under "Suppliers, on main" and says "No
  supplier is an open pull request, so nothing has to merge first."
- C02 — repaired: "shock moves with speed `1` (the Rankine–Hugoniot speed of `2f`), not `1/2`."
- N01 — repaired: 6.2 cites "Kružkov's uniqueness proof [Kr]".
- N02 — repaired: 8.4 names `ODE.exists_contDiffAt_localFlow` in its route, its *Needs* line and
  the Tau Ceti contracts; the file imports and pins it.
- Question on 9.4 — answered: `D` now has variation at most `C` (README and a new Lean conjunct),
  the route says 9.1 gives `L¹`-Lipschitz trajectories, and 9.1 is on the *Needs* line.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.3 classical solutions are the mild solution (new) | `f = 0`; `u₀ = 0`, `f(0) ≠ 0`; the limit `τ → 0⁺`; unbounded Tychonoff solution | `uδ = Γ_{δt} ⋆ u₀`, the supplier's Check; `∂ₓΓ ⋆ const = 0`, so `uδ = 0`; `‖Γ_s‖_∞ = (4πs)^{−1/2}`, `∫|∂ₓΓ_s| = (πs)^{−1/2}`, tail `≤ τ sup|f(u)| (πδ(t−τ))^{−1/2} → 0`; excluded by boundedness | true; route sound | none |
| 6.3 viscous rate (route and signature changed) | `f = 0`, indicator of `[0,1]`, `δ = 10⁻², 10⁻³, 10⁻⁴`; `ε = √(Tδ)`, `T = 1`, `δ = 10⁻²`; `essVar u₀ = ⊤`, `0`; flux cut off outside `[−M, M]` | `0.2257, 0.0714, 0.0226 ≤ 0.8, 0.253, 0.08`; `2ε + 2Tδ/ε = 0.4 = 4√(Tδ)`; right side `⊤`; `u₀ = 0` a.e. and both sides `0`; for `k` outside the range the entropy inequality is the weak form, free of `f(k)` | true | none |
| 6.3 monotone rate (hypothesis added) | the earlier counterexample (`F` an indicator of a non-measurable set off `[0,1]`); upwind `μ = 1/2` | that `F` is not locally Lipschitz, so excluded; with `hFl`, `f = F(u,…,u)` is locally Lipschitz and bounded entropy solutions are unique (supplier §6.2; boundedness is in `IsEntropySolution`) | true | none |
| 9.4 semigroup with the variation bound on `D` (conjunct added) | first conjunct against the new one; linear system; `m = 1`, `C = 1`; uniqueness class | needs `C ≥ δ`, free since `C` is existential; translation preserves variation, so `S t D ⊆ D`; `δ ≤ 1` suffices; 9.1 gives `C L |t − s|` once `D` has values where `f` is Lipschitz | true | none |
| 8.4 wave curves (route names the flow) | `n = 0` in `ODE.exists_contDiffAt_localFlow` | needs `r_k ∈ C¹` near `a`, which 8.2 has; gives `Φ` `C¹` at `(a, 0)` jointly, `Φ x 0 = x`, the equation near `(a, 0)` | supplies the route's input | none |
| 2.2 negative control (wording) | Burgers, data `1, 0`, flux `2f = u²` | Rankine–Hugoniot speed `(1 − 0)/(1 − 0) = 1`; for `f`, `1/2` | true | none |

The rows for the untouched statements stand as in the previous review, of `1d83ba8`.

- Source locators checked against the text: 0 (none readable; the changed passages add [HR, Theorem 7.10, p. 345] and [HR, (7.94), p. 344]).
- Library declarations opened at the pin: `ODE.exists_contDiffAt_localFlow` (`TauCeti/Analysis/ODE/InitialCondition.lean`, line 217, inside `namespace ODE`); the copied `IsEntropySolution` (`Suggested.lean` line 70) includes essential boundedness of `u`.
- Cross-roadmap citations resolved on main: HamiltonJacobiAndConservationLaws §6.2 (maximum principle, translation estimate and its variation corollary) and §6.3 (unique bounded measurable mild solution with `Γ_s = TauCeti.heatKernel s`, `∫‖∇Γ_s‖ ≤ C s^{−1/2}`, regularity, maximum principle, entropy identity, translation estimate for every `t > 0`, equicontinuity in time); the three README links added in the overview resolve on main.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: 43 `sorry` warnings and nothing else; no `set_option`, no sorry'd data; no file changed outside the folder.
- Elaborated types of the three changed theorems compared with the README: they agree; `IsWeakConservationLaw` and `riemannData` still lose the unused `[CompleteSpace E]`, as before.
- Pull request text read against this head: title and description agree with it (suppliers on main, the `ODE` import, 43 `sorry`, six proved Checks, pins 1b1ccf4 and 2fd255d).

Overlap check: read LaxEquivalenceAndFiniteDifferenceSchemes, CompressibleEulerEquationsPartII, EigenvalueApproximationAndAdaptiveFiniteElements, HamiltonJacobiAndConservationLaws, CompressibleEulerEquations, SymmetricHyperbolicSystems in the previous review; the change adds no object, and the one new statement (classical solutions of the viscous equation are the mild solution) cites its owner HamiltonJacobiAndConservationLaws §6.3; nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources, none of the cited texts being legally readable; largest share HR, 32 of 65 locators; contents not compared with HR (not readable), and the diff adds, removes or reorders no layer.

Research link: Layers 3–6 state the monotone-scheme theory of Crandall–Majda (1980) and Kuznetsov's estimates as in Holden–Risebro (2015); Layer 7 is Tadmor (2003); Layer 9 is the standard Riemann semigroup of Bressan (2000). The README's "Downstream consumers" names high-order, entropy-stable and Godunov-type schemes. Rests on the README.

## Not verifiable

- Every locator into [HR], [GR], [LV], [Ta], [HV], [Br], [CM] and [Kr], including the sampled 6.3 and the new [HR, Theorem 7.10, p. 345] and [HR, (7.94), p. 344]: no legal copy; the Springer DOI of [HR] resolves only to a paywalled page, and no cached text restates its numbering.
- The README's remark that the last display of [HR, Example 3.16] has `2√(Tδ)` for `4√(Tδ)`: the source was not read; the arithmetic `2ε + 2Tδ/ε = 4√(Tδ)` at `ε = √(Tδ)` is right.
- The contents of the author's prior formalization (lean-NASC): the repository was not opened.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share, Holden–Risebro (HR, about half of the locators), and every other cited text could not be read; wording, arrangement and all locators are unchecked against them.
- Licence: `README.md` "Prior formalization" names the author's repository lean-NASC (Apache-2.0 by the README), from which three declaration names of `Suggested.lean` come; the repository was not opened.
- Scope: the subject is textbook numerical analysis of conservation laws with refereed sources (Crandall–Majda 1980, Tadmor 2003, Bressan 2000); nothing to flag beyond the unread texts.
