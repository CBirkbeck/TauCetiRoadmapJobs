# Review of ParabolicAndSpectralGalerkinMethods (pull request #3259 at fe2bce1)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: 3.2 now takes the exact solution operator from the weak solution of PDE §6.2, and states as its own items the eigenfunction expansion with its smoothing bounds and the smooth-data estimate, both of which I recomputed. There is one small correction and no format note. Four of the five books still cannot be read legally, so their printed locators and the defects attributed to Shen–Tang–Wang are left to the human reviewers, with one licence point.

## C01 — The Ern–Guermond comparison in 1.3 uses a symbol `ρ` that the README does not define and uses elsewhere for the Ritz defect

In the backward Euler item of 1.3 (line 200), "an `L²`-in-time variant with decay, for `k ≤ ρ/2`": in Ern–Guermond `ρ` is the time scale `2 ι²/α` built from the embedding constant of `V` in `L` and the coercivity constant (EG3 lines 6188–6191, 6646–6648), while in 1.2, 3.1 and 3.2 of this README `ρ` is `Ru − u`. A reader takes the condition as one on the Ritz defect. Writing "for `k` at most half of their time scale `2 ι²/α`" would say what is meant.

## Previous findings

- R01 — repaired: "`E(t)v` is the weak solution of PDE §6.2 with `f = 0` and `u₀ = v`", with the expansion, smoothing bounds and smooth-data estimate as items of 3.2; `*Needs:*`, scope and contract now cite §6.2.
- C01 — repaired: "the left side `(e³ - 1)² = 364.3`" (`19.0855² = 364.26`).
- C02 — repaired: "compare Ern–Guermond III, Theorem 66.9, (66.15), p. 141, a variant with the defect in an `L²`-in-time `V'` norm with a decay weight"; References name the Springer pagination. The repair introduced C01 above.
- C03 — repaired: "the termwise inequality `|k|^{2l} ≤ N^{2(l-m)} |k|^{2m}` for `|k| > N`, which needs no supplier"; §5.3 is said to own the estimate for its own band.
- C04 — repaired: "a proved sanity check of the bundled form, not a target"; the docstrings and the description count it so.
- C05 — repaired: "for `2 ≤ s ≤ r` and `g ∈ H^{s-2}(Ω)` the solution `w ∈ H¹₀(Ω)` of `-Δw = g` lies in `H^s(Ω)` with `|w|_{H^s} ≤ C ‖g‖_{H^{s-2}}`".
- N01 — repaired: `ContinuousLinearMap.gelfandDual` is gone from the Mathlib contract and from the `#check` lines.
- N02 — repaired: `S : Type u` in both theorems, and 4.3 says "(in any one universe)".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 exact solution operator, expansion | `(0, π)`, `v = sin x`; `v = 1`, `t = 0.1`, `1` | `e^{-t} sin x`; norm² `(8/π) ∑_{k odd} e^{-2k²t}/k²`: `2.1323` and `0.3446`, norms `1.4603`, `0.5871` | true; Check values agree | none |
| 3.2 smoothing bounds | termwise, `x = λt`; `q = 1, s = 0, l = 0` | `x^{q-s+2l} e^{-2x}` bounded; `sup (x e^{-2x})^{1/2} = (2e)^{-1/2} = 0.4289` | true | none |
| 3.2 negative control (Gaussian semigroup) | constant `1` on `(0, π)` | `S(t)1 = 1`, norm `√π = 1.7725`; `E(t)1 → 0` | true | none |
| 3.2 smooth data | route through 3.1; `t = 0` | `T_h(P_h v − v) = 0`; `‖ρ‖ ≤ C h² ‖Δu‖`, `s‖ρ'‖ ≤ C h² s · s^{-1} |v|_2`; bracket `≤ C h⁴ |v|_2²`; `t = 0`: `‖P_h v − v‖ ≤ C h² |v|_{H²}` | true | none |
| 3.2 two forms of `ρ` | `u_t = Δu`, `T_h(−Δ) = R` | `−(T_h − T)u_t = Ru − u` | consistent | none |
| 3.2 `exists_nonsmooth_error_le` (statement untouched; route changed) | strong solution on `(0, ∞)`, `u(t) → v` | `‖u(T)‖² + 2∫_ε^T ‖∇u‖² = ‖u(ε)‖² → ‖v‖²`, so `u` is the weak solution of §6.2 | route owned | none |
| 3.2 higher order | hypothesis (ii) from the two assumptions | `‖(T_h − T)g‖ = ‖Rw − w‖ ≤ C h^s |w|_{H^s} ≤ C h^s ‖g‖_{s-2}`; the definition of approximation order has every `1 ≤ s ≤ r` | true | none |
| 3.1 negative control | `T = −1`, `ρ = 1`, `t = 3` | `e³ − 1 = 19.0855`, square `364.26`; right side `16` | true | none |
| 4.3 `exists_dg_error_sq_le`, `exists_dg_nodal_superconvergence` | `A = 0`; elaborated type | both sides `0` (the step integrates `f` exactly at the node); binder is `S : Type u` | true; README and Lean agree | none |
| 5.2 Sobolev norms, termwise | `k = 3, N = 2, l = 1, m = 2`; `k = N + 1` | `9 ≤ 2^{-2} · 81 = 20.25`; ratio `((N+1)/N)^{2(l-m)} ≤ 1` | true | none |
| 2.1 `dirichletForm_apply` | proved in the file | closes by `unfold` and `TauCeti.PDE.energyFormH1L0_apply`; now labelled a sanity check | consistent | none |
| 1.2, 1.3, 2.2 Ern–Guermond comparisons | text at the locators | (66.15): `L²(J_t; V')` with weight; (66.16), (66.18), (67.15): weighted `L²`-in-time, `τ ≤ ρ/2` | described correctly | C01 |

The rows for the untouched statements stand as in the previous review, of `8cdb9db`.

- Source locators checked against the text: 6 (Ern–Guermond III Theorem 66.9 and (66.15), Remark 66.10, (66.16), Corollary 66.13 and (66.18), Theorem 67.9 and (67.15), at EG3 lines 6188–6211, 6246–6265, 6646–6653); all agree with the changed sentences.
- Cross-roadmap citations resolved on main: PDE §4.4 (orthonormal eigenbasis of `L²(Ω)` with positive eigenvalues, eigenpairs `(k², sin kx)` on `(0, π)`), PDE §6.2 (existence and uniqueness of the weak solution for `u₀ ∈ L²(Ω)` by Galerkin approximation in the eigenbasis of §4.4), PDE §6.3 (heading only, to confirm it is no longer consumed).
- Elaboration of `Suggested.lean` at the pins: no error, 37 `sorry` warnings, no other warning. The two restated theorems elaborate with `Type u`.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed; no change outside the folder.
- Title and description read against this head: the supplier list (PDE §4.1, §4.4, §6.2), the count of 38 headlines with 37 `sorry`, and the sanity-check wording agree with the files.
- No statement was added to or removed from `Suggested.lean`; the one-tactic probe of the previous review stands.

Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, FastAndNonequispacedFourierTransforms, PolynomialInterpolationAndBestApproximation; trigonometric interpolation and Fourier truncation are shared with FastAndNonequispacedFourierTransforms §§5.2–5.3, which owns the band `−N ≤ k < N` with integer orders, while this roadmap owns the symmetric truncation and interpolant with real orders; Céa, Aubin–Nitsche, Strang and `HasAdjointH2Regularity` are owned by GalerkinMethodsAndLagrangeFiniteElements and cited; the maximum-norm Bernstein inequality is owned by PolynomialInterpolationAndBestApproximation §4.1 and cited. The expansion of the Dirichlet solution operator and its smoothing bounds, new in 3.2, are stated by no section of PDE (§4.4, §6.2, §6.3 read), so this roadmap owns them.

Source independence: changed passages only; 4 passages compared with 1 source (EG3), none shared; largest share Thomée, 43 of 83 mentions of a source by name; its text and table of contents could not be read; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 1–4 are the standard a priori theory of Thomée (2006) and Ern–Guermond (2021) for parabolic Galerkin methods; Layers 5–7 the spectral approximation theory of Shen–Tang–Wang (2011) and Canuto et al. (2006); the README names reduced-order models, parallel-in-time and Radau IIA methods as users. Rests on the README.

## Not verifiable

- Thomée, every locator, including those the change adds (the representation on p. 39, Lemma 3.1 p. 38, Lemma 3.2 pp. 39–40, Theorem 3.1 p. 41, Lemma 3.4 p. 42, hypothesis (ii) p. 40): no legal copy found. The mathematics of the items that cite them was recomputed independently.
- Shen–Tang–Wang, every locator, the new statement that its seminorm (2.46), p. 34, carries no factor `2π`, and the defects the README attributes to it: paywalled. `norm_sub_truncation_sq_le` is true whichever normalisation the book uses.
- Canuto et al. and Bartels, every locator: paywalled.
- Ern–Guermond III, printed pages 141, 142, 153 of the Springer volume: the open text has other page numbers, as the References now say.

## Source issues

- none

## For the human reviewers

- **Not tested.** Thomée (2006), the source with the largest share of locators, and Shen–Tang–Wang (2011) could not be read: wording and arrangement were not compared with either.
- **Licence.** README "Prior formalization" says `IsDGHeatStep` has the same definition as in `NASC/TimeDependentGalerkin.lean` of github.com/bjbraams/lean-NASC (the pull request author's repository); its licence was not read.
- **Source errata.** README Conventions and 5.2, and the description, assert four defects in Shen–Tang–Wang (the constant of Theorem 2.2; `m`-independence in Theorems 3.38, 3.44, 4.1); none could be checked against the book.
