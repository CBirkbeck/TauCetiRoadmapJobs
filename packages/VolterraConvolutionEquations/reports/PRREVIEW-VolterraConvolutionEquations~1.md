# Review of VolterraConvolutionEquations (pull request #10056 at c891e3a)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, proof route and Check was recomputed (resolvents, transforms, residues, limits) and agrees with the text; the Lean file elaborates with `sorry` as the only warning, and none of its 27 theorems closes with one tactic. There is one small correction (the module action of `Suggested.lean` has no instance at the pin for the README's own example of operators acting on a Banach space) and one format note, neither blocking. Left to a human: the two books that carry most locators ([GLS], [Pr]) could not be read, so their theorem numbers, pages and wording are unchecked.

## C01 — The hypotheses `[Module A E] [IsBoundedSMul A E] [IsScalarTower ℂ A E]` are not met by instance search in the case "`A` the bounded operators on `E`" that the Conventions name

An implementer who applies a statement with values in `E` to `A = V →L[ℂ] V` acting on a Banach space `V` is stopped by a missing instance. I elaborated `IsVolterraResolvent.tendsto_solution` with `k r : ℝ → V →L[ℂ] V`, `f x : ℝ → V` and `[CompleteSpace V]`: elaboration fails with "failed to synthesize `IsBoundedSMul (V →L[ℂ] V) V`", and `IsScalarTower ℂ (V →L[ℂ] V) V` is not found either; only `Module (V →L[ℂ] V) V` (`ContinuousLinearMap.applyModule`) exists at the pin. With `E = A` both are found, and the statements with values in `A` alone (the criterion of §2.3, the expansion of §3.2) elaborate for operators. The same holds for the solution formula and the bounds of §1.2, the expansions of §3.3 and the solution formula of §4.1. The file already avoids the problem in the characterization of §2.4, which writes `k (t - s) (x s)`.

Both instances are provable in a line or two each, so no statement changes. It would be enough to say, in the Conventions (line 44) or in the module docstring, that for operators acting on `E` these two instances are to be supplied (or proved in the library first).

## N01 — The `*Needs:*` line of §3.2 omits §1.1

The route of §3.2 (line 317, "Let `c = 0`") uses the exponential factor of §1.1, and the line 327 lists `§§2.1–2.3` only. The order of work is unaffected, since §2.3 needs §1.1.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 resolvent, existence, uniqueness | `k = a e^{−bt}`; `(πt)^{−1/2}`; `e^{−t}N`, `N² = 0` | `r̂ = k̂/(1−k̂) = a/(z+b−a)`; `1/(√z−1)` inverts to `(πt)^{−1/2} + e^t(1+erf√t)`; `k∗k = 0` | agree | none |
| 1.1 sign control | convention `r + k∗r = k` | `a/(z+a+b)`, so `a e^{−(a+b)t}` | Check true | none |
| 1.1 exponential factor (Lean, no hypothesis on `k`) | non-integrable integrand | `e^{a(t−s)}k(t−s)e^{as}r(s) = e^{at}k(t−s)r(s)`: integrable together, so junk values match | true | none |
| 1.1 small kernels | `k = θe^{−t}` | `r = θe^{(θ−1)t}`, `∫r = θ/(1−θ)`; `θ₀/(1−θ₀) ≤ θ/(1−θ)` for `θ₀ = ∫‖k‖ ≤ θ` | sharp, true | none |
| 1.2 solution formula, continuous data | `k = 2e^{−t}`, `f = e^{−t}` and `(1−2t)e^{−t}`; `t = 0` | `x = e^t`; `k∗x = 2te^{−t}` gives `x = e^{−t}`; both integrals `0` at `t = 0` | agree | none |
| 1.2 bound | `k = θe^{−t}`, `f = 1`; `θ = 1` | `x → 1/(1−θ)`; `x = 1+t` unbounded; `m ≤ M + θm` | sharp; control true | none |
| 2.1 line resolvent | `(λ/2)e^{−|t|}`, `λ = 3/4, 1`; `2e^{−t}1_{t>0}` | `r̂ = (3/4)/(ω²+1/4)`, `r = (3/4)e^{−|t|/2}`, `∫r = 3`; zero at `ω=0`; `r = −2e^t1_{t<0}`: `k + k∗r = 0` for `t>0`, `−2e^t` for `t<0` | agree | none |
| 2.1 route, local step | transform of `k_ε` | `χ̂((ω−ω₀)/ε)(k̂(iω) − k̂(iω₀))`; `1−k̂ = (1−k̂_εB)(1−k̂(iω₀))`; `‖k_ε‖₁ ≤ ∫‖k(s)‖‖χ(·−εs)−χ‖₁ds` | route sound | none |
| 2.2 continuation | `e^{−t}1_{t>0}`; `e^t1_{t<0}` | `1/(z+1)`; `1/(1−iω)`, pole at `1`; `ŵ = (1+iω)^{−2}`; shifted integral `≤ Be^{Xt}π/(1+X)` | true; control true | none |
| 2.3 criterion, transform of `r` | `ae^{−bt}`; `e^{−t}`; `2e^{−t}`; `10e^{−t}N/‖N‖`; `−w²te^{−gt}` | `(z+b−a)/(z+b)`; `z/(z+1)`, `r = 1`; zero at `1`; `(1−cN)^{−1} = 1+cN`, `r = k`; `r̂ = −w²/((z+g)²+w²)` | agree, closed half-plane needed | none |
| 2.3 nonnegative kernels | `∫k ≥ 1` | `k̂` real, continuous on `[0,∞)`, from `≥ 1` to `0` | true both ways | none |
| 2.4 limits, characterization | `e^{−t}/2`, `f=1`; `e^{−t}`, `f = 1/(1+t)`; `f = ∫_t^∞ e^{z₀(t−s)}k(s)v ds` | `x = 2 − e^{−t/2} → 2 = (1−1/2)^{−1}`; `x = 1/(1+t)+log(1+t)`; `‖f‖ ≤ ‖v‖∫_t^∞‖k‖`, `‖x‖ ≥ ‖v‖` | agree | none |
| 3.1 finiteness, residue | `4te^{−t}`, `c = −1/2`; diagonal on `ℓ²` | zeros `1, −3`; `k̂′(1) = −1`, residue `4/4 = 1`; spectrum `{2+1/(n+1)} ∪ {2}` avoids `1+iω` | agree | none |
| 3.2 expansion | `4te^{−t}`; `(2−t)e^{−t}`; `e^{−t}`, `c=0` | `1/(z−1) − 1/(z+3)`; `(z+1)²/z² = 1+2/z+1/z²`, `r = 2+t`; transform of `−S1_{t<0}` is `(ζ−z)^{−(j+1)}` | agree | none |
| 3.3 expansion of the solution | `2e^{−t}` with two `f`; `(2−t)e^{−t}`, `f = e^{−t}` | `b₁f̂(1) = 2·½`; `f̂ = (z−1)/(z+1)²`; residue `1+t`, and `f + r∗f = 1+t` directly; `C = 1+‖ρ‖₁` | agree | none |
| 3.4 real exponent, growth | `2e^{−t}`; `4te^{−t}`; `2δ₁` | `α = 1`, `∫te^{−αt}k = ½`, `1`; exponents `log 2 + 2πin`, `x = 2^{⌊t⌋}` | agree | none |
| 4.1 differential resolvent | `k = 0`; `a = 0`, `k = −e^{−t}` | `K = (1−t)e^{−t}`; `û = (z+1)/(z²+z+1)` inverts to the stated `u` | agree | none |
| 4.2 integrability | `a=0,k=−e^{−t}`; `a=−1,k=e^{−t}` | `1−K̂ = (z−a−k̂)/(z+1)`; `û = ½/z + ½/(z+2)`, `u → ½` | agree | none |
| Conventions: `â(iω) = 𝓕a(ω/2π)`; sign of [GLS] | Mathlib `𝓕` kernel `e^{−2πivw}` at `w = ω/2π` | `e^{−iωv}`; `x = f − r_G∗f` gives `r_G = −r` | true | none |
| C01: module action | `A = V →L[ℂ] V`, `E = V`; `E = A` | first: two instances not found; second: found | usable after two instances | C01 |

- Downstream use: the criterion of §2.3 (`IsVolterraResolvent.integrableOn_iff`), 5 clauses: Banach algebra → Mathlib `NormedRing`, `NormedAlgebra ℂ`, `CompleteSpace`; weighted integrability and transform of `k` → `TauCeti.HasLaplace` on `Re z ≥ c`; resolvent → §1.1; weighted integrability of `r` → Mathlib `IntegrableOn`; invertibility → `IsUnit`. Scratch statement at `A = ℂ` and at `A = V →L[ℂ] V` elaborates.
- Downstream use: the expansion of the solution, §3.3 (`exists_norm_sub_sum_le`), 6 clauses: transform → `TauCeti.HasLaplace`; `Z`, poles and coefficients → the `=O[𝓝[≠] z]` hypothesis on `Ring.inverse (1 − K ζ)`; solution → §1.2; bound on `f` → hypothesis; constant before `f` → quantifier order `∃ C, ∀ f x M`; action of `A` on `E` → instances, see C01.
- Source locators checked against the text: 3 of [MV] (Lemma 3.6 and equation (3.4) on p. 28, the particular case on pp. 28–29, arXiv v5), all correct; 0 of [GLS] (32 citations) and 0 of [Pr] (8 citations), unreadable.
- Library declarations opened at the pin: 13 of Mathlib and 6 of Tau Ceti, every name of the supplier contracts; all exist under the stated names; `TauCeti.HasLaplace` (`Analysis/LaplaceTransform/Basic.lean`) is integrability of `e^{−st}f` on `(0, ∞)` together with the value, as the Conventions say.
- Duplication: Tau Ceti's Volterra files (`Analysis/Calculus/ContinuousMap/Volterra.lean`, `Analysis/Asymptotics/Volterra.lean`, `Analysis/Convolution/CausalExponential.lean`) hold no resolvent of a convolution kernel and no criterion; Mathlib has no Volterra equation. Cross-roadmap citations resolved: 8 roadmaps of the Scope section, all on main, with the sections named (SecondKindIntegralEquations §6.1, MarkovChainsAndRenewal §§6.2–6.3, FractionalCalculusAndMittagLeffler §5.2, LaplaceTransformConditionalConvergenceAndAbscissae §4.3, LinearSystemsAndControl §5.1, AsymptoticExpansions §10.1, StablePopulationTheory Scope).
- Overlap check: read LaplaceTransformConditionalConvergenceAndAbscissae, HalfPlaneZerosAndCauchyIntegrals, AbelianAndTauberianTheoremsForLaplaceIntegrals; nothing shared.
- Supplier citations of the sections: none; every `*Needs:*` line cites this roadmap's sections, Mathlib and Tau Ceti only.

  | section | cites | found | states what is used? | note |
  |---|---|---|---|---|
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: 27 `sorry` warnings, nothing else; elaborated types compared with the README statements (the three structures do not carry `[CompleteSpace A]`, which they do not use). One-tactic probe (`rfl`, `simp`, `infer_instance`): 0 of 27 theorems close.
- The pull request's text: read against the head; 27 theorems, 3 definitions, the pins and the named neighbour sections are as stated. No change outside the folder.

Source independence: 3 passages compared with 1 source ([MV]), none shared; largest share GLS, 32 of 43 citations; contents of GLS not readable; by the chapter numbers the README itself gives, Layers 1, 2, 3, 4 draw on Ch. 2 §3, Ch. 2 §§4–5, Ch. 7 §2, Ch. 3 §3, not in the source's order, and §§2.1–2.2, 3.4 and the routes of §§3.2, 4.1 are the roadmap's own.

Research link: The criterion and the expansions are the Laplace-transform theory of the linearized Vlasov–Poisson equation, whose Volterra equation Mouhot–Villani (2011, Lemma 3.6 and Remark 3.7) treat; the theory is that of Gripenberg–Londen–Staffans (1990) and Prüss (1993). Rests on [MV], which I read, and on the README.

Scope: mainstream mathematics — Gripenberg–Londen–Staffans, Cambridge University Press 1990 (DOI resolves to the publisher's page), and Prüss, Birkhäuser 1993 (Springer DOI prefix), carry the headline targets; Mouhot–Villani, Acta Math. 207 (2011) as the README gives it, arXiv v5 read. The author's own repository is cited as prior formalization only; no statement rests on it.

## Not verifiable

- [GLS], every locator (Chapter 2, Theorems 3.1, 3.5, 4.1, 4.3, 4.5, Lemmas 3.3, 3.4, 5.1, Exercise 14; Chapter 3, Theorems 3.1, 3.3, 3.5, Corollary 3.6; Chapter 7, Theorems 2.4, 2.5, (2.10)–(2.14)): the book is behind the publisher's paywall and no legal copy was found.
- [Pr], every locator ((0.41), (0.42), Theorems 0.6 and 0.7, pp. 15–19): paywalled.
- Of the twelve sampled sections, only the bound of §1.2 has a locator in a readable source; for the other eleven the statements were checked as mathematics, not against their sources.
- lean-plasma at `800389f`: not opened; the description of what it proves is unchecked.

## Source issues

- none

## For the human reviewers

- Not tested: [GLS] carries 32 of the 43 source citations and could not be read; neither its wording nor its table of contents was compared with the README.
- Licence: the README's section on prior formalization names the pull request author's own repository lean-plasma (Apache 2.0); I did not open it, so whether `Suggested.lean` adapts its statements is unchecked.
