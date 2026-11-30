# Review of ParabolicAndSpectralGalerkinMethods (pull request #3259 at 8cdb9db)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the nonsmooth-data layer takes the exact solution operator `E(t)` of the heat equation on a bounded domain from PDE §6.3, which builds the Gaussian convolution semigroup on `ℝⁿ` and not the Dirichlet semigroup, so the spectral bounds and the smooth-data estimate that the route of 3.2 uses have no owner. Every stated theorem I recomputed (all seven layers, with the constants `k²/8`, `k²/4`, `8`, `2/(2m − 1)` and the Padé values) came out true, and `Suggested.lean` elaborates with `sorry` as its only warning. There are five small corrections and two format notes, none blocking. Four of the five books could not be read legally, so most printed locators and the three claimed defects of Shen–Tang–Wang are unverified; that and one licence point are left to the human reviewers.

## R01 (P2) — PDE §6.3 does not supply the heat semigroup of a bounded domain, so the inputs of the route of 3.2 are unowned

The route of 3.2 (README lines 303–308) uses "the spectral bounds of Thomée, Lemma 3.2", the smooth-data estimate of Thomée's Theorem 3.1, and closes with "The heat semigroup `E(t)` and the Dirichlet eigenbasis are those of PDE §6.3 and §4.4"; the `*Needs:*` line (312), the scope paragraph (645) and the contract "§6.3: the heat semigroup, the exact solution operator `E(t)` of 3.2" (688) repeat it. An implementer who opens PDE §6.3 finds something else: it constructs `S(t)f = Γ(t) * f` from the Gaussian kernel as a contraction semigroup on `Lᵖ(ℝⁿ)` and on `BUC(ℝⁿ)`, identifies its generator, and of bounded domains asks only for a "comparison with the variational Dirichlet realization of §6.2 … as the domain exhausts `ℝⁿ`" (PDE README, §6.3, lines 2604–2640). For bounded `Ω` that operator is not the solution operator of the Dirichlet problem (`S(t)1 = 1` on `ℝⁿ`, while `E(t)v → 0`). Nothing in PDE §4.4, §6.2 or §6.3 states the expansion `E(t)v = ∑ e^{-λ_j t} ⟨v, φ_j⟩ φ_j` or the bounds `‖E(t)v‖_{H^s} ≤ C t^{-s/2} ‖v‖` that the first-order estimate needs, and the smooth-data estimate for `uh(0) = P_h v` is not 2.2 (which assumes a solution differentiable at `t = 0` in `H¹₀` with `H^r` lifts). So three inputs of the route are a citation and nothing else.

The statement `exists_nonsmooth_error_le` itself needs no change: it speaks of a strong solution on `(0, ∞)` with `u(t) → v`, which is unique by the energy inequality. The smallest repair is in 3.2 and its bookkeeping: take `E(t)v` to be the weak solution of PDE §6.2 with `f = 0` and `u₀ = v`; add as items of 3.2, with hypotheses, (a) its expansion in the eigenbasis of PDE §4.4 with the smoothing bounds used, and (b) the smooth-data estimate `‖uh(t) − u(t)‖ ≤ C h² |v|_{H²}` for `uh(0) = P_h v`, `v ∈ H² ∩ H¹₀`; and replace §6.3 by §6.2 in the `*Needs:*` line, the scope paragraph, the PDE contract and the description's supplier list.

## C01 — The negative control of 3.1 misquotes its own value

In the Check of 3.1 (line 294), "the left side `(e³ − 1)² = 364.4`": `e³ − 1 = 19.0855` and its square is `364.26`. The comparison with `16` is unaffected. Write `364.3`.

## C02 — The Ern–Guermond citations of 1.2, 1.3 and 2.2 point at different inequalities, and the pages are not those of the open text

Theorem 66.9, (66.15) bounds the error by `‖η(t)‖ + α^{-1/2} ‖e^{-(t-·)/ρ} ∂ₜη‖_{L²(J_t; V')} + e^{-t/ρ} ‖η(0)‖` (EG3 line 6195): an `L²`-in-time norm with a decay weight, where 1.2 has `∫₀ᵗ ‖ι(Rdu − u')‖`; "in the `V'` norm" covers only one of the three differences. Theorem 67.9, (67.15) likewise has `√ρ τ ‖e^{…} ∂ₜₜu‖_{L²}` and assumes `τ ≤ ρ/2` (EG3 lines 6647–6652), not `k ∫ ‖u₂‖`. Neither implies the stated bound nor follows from it. "Compare Ern–Guermond III, Theorem 66.9 (an `L²`-in-time variant with decay)" would be accurate, and similarly for 67.9 and Corollary 66.13.

In the version on HAL (hal-03226051) these results are on its pages 117–119 and 128, not 141–142 and 153; if the page numbers are those of the Springer volume, say which version is cited.

## C03 — 5.2 attributes to FastAndNonequispacedFourierTransforms §5.3 an inequality that section does not state

Line 426–429 says the bound `‖∂^l (P_N u − u)‖ ≤ N^{l-m} |u|_m` "is FastAndNonequispacedFourierTransforms §5.3". That section states `‖u − P(N)u‖ₗ + ‖u − I(N)u‖ₗ ≤ C Nˡ⁻ᵐ |u|ₘ` for `1 ≤ m`, with an unspecified `C`, in norms with weights `1 + |k|^{2l}`, and for the truncation to the band `−N ≤ k < N` (its negative control has `P(N) e^{iNx} = 0`), whereas `P_N` here keeps `|k| ≤ N` and the constant is `1`. A reader sent there for the estimate that 5.3 then uses ("the termwise truncation bound") finds another operator. Say that §5.3 owns the estimate for its band, and that what is used here is the termwise inequality `|k|^{2l} ≤ N^{2(l-m)} |k|^{2m}` for `|k| > N`, which needs no supplier.

## C04 — `dirichletForm_apply` restates the definition and is called a headline

`dirichletForm_apply` (Suggested.lean line 275) is `unfold` followed by the library's `energyFormH1L0_apply`, so as a target it asks an implementer for nothing; the module docstring and the description nevertheless count it among the headlines ("headlines that close by unfolding"). Calling it a sanity check that the bundled form is the energy form of `−Δ`, as the docstring already does for `hasDerivAt_dgPoly`, and counting 38 headlines, would match what the file tests. No sorried statement closes with `rfl`, `simp`, `infer_instance` or `exact?`.

## C05 — The "Higher order" item of 3.2 names a hypothesis that is defined nowhere

"Under elliptic regularity of order `r − 2` and approximation order `r`" (line 309): the only regularity hypothesis the roadmap defines is `HasAdjointH2Regularity`, which is the case `r = 2`. What the rate `h^r t^{-r/2}` needs is, for `2 ≤ s ≤ r`, that the solution of `−Δw = g`, `w ∈ H¹₀`, with `g ∈ H^{s-2}` lies in `H^s` with `|w|_{H^s} ≤ C ‖g‖_{H^{s-2}}`. State it in the item.

## N01 — `ContinuousLinearMap.gelfandDual` is listed under "From Mathlib" with the tag "(Tau Ceti)"; it is Tau Ceti's (`TauCeti/Analysis/InnerProductSpace/GelfandTriple.lean`) and no statement or route of this roadmap uses it. Move it or drop it, with its `#check`.

## N02 — In `exists_dg_error_sq_le` and `exists_dg_nodal_superconvergence` the space is `S : Type`, while 4.3 says "every finite dimensional `S`"; a universe variable, or a word in the README, would make the two agree.

## Questions for the author

- 5.2 and the description say that Shen–Tang–Wang's Theorem 2.2 prints `1/(2m − 1)` where `2/(2m − 1)` is needed. This holds if their `|u|_m²` is `∑ |k|^{2m} |û_k|²` with no factor `2π`. If their seminorm is `‖∂^m u‖_{L²(0,2π)}`, it carries `2π`, the true constant is `1/(π(2m − 1))` and the printed one is correct. Which normalisation does (2.49) use? I could not read the book; the stated theorem `norm_sub_truncation_sq_le` is true either way.
- The same for the three "constant independent of `m`" claims (Theorems 3.38, 3.44, 4.1): the lower bounds for `c` in the Checks of 6.2, 6.3, 7.1 and 7.2 are right for the factor `√((N − m + 1)!/N!) (N + m)^{(1-m)/2}` as the README quotes it (I recomputed them), but I could not confirm that the source says "independent of `m`" rather than fixing `m`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Ritz, pivot projections | `ℝ²`, `S = span e₁`, `a = diag(1,2) + e₂₁`; `a = 0` | Ritz of `e₂`: `c = a(e₂,e₁) = 1`, so `e₁`; pivot: `0`; `a = 0`: every `r ∈ S` | true | none |
| 1.2 `semidiscrete_error_le` (sampled) | scalar `a = λuv`; `a = 0`; derivation with `θ = uh − Ru` | `R` continuous on finite-dim `S`, so `(Ru)' = Rdu`; `d/dt‖ιθ‖ ≤ ‖ιρ'‖`; `a = 0`: lhs `|uh0 − u0|`, rhs `0` | true; positivity needed | none |
| 1.2 decay | `a = 2uv`, `f = 0`, `λ = 2, 3` | error `e^{-2t}|uh0 − u0|`, equality at `λ = 2`; `e^{-3} = 0.0498 < e^{-2} = 0.1353` | true | none |
| 1.3 θ-scheme (sampled) | `u' + u = 0`, `k = 0.1`; `λ = 10`; Peano kernels | BE `1.1^{-10} − e^{-1} = 0.017664`, bound `0.0632`; CN `3.06e-4`, bound `0.00237`; stiff `2.85e-5` vs `0.375`; `max K = k²/8`, `k/4` | true | none |
| 2.1 `exists_ritz_error_le` (sampled) | `sin πx`, P1, `n = 8`; unbounded `Ω`; `Ω = ∅` | `‖w''‖/√120 = 0.637`, `/√12 = 2.015`; `0.637·8 = 5.08`; Céa and duality use seminorms only | true, `C' = C + C²·Creg` | none |
| 2.2 semidiscrete, BE, CN (sampled) | `e^{-π²t} sin πx`, `t = 0.1`; `uh(0) = 0` | sine component `0.431 h²`, rest `0.097 h²`, norm `0.442 h²`; `e^{-π²/10}/√2 = 0.2635` | true | none |
| 3.1 error equation | derivation; `T = −1`, `ρ = 1`, `t = 3` | constants `4`, `8`, `2`, all `≤ 8`; boundary term `t⟨ρ,e⟩ → 0`; `(e³−1)² = 364.26 > 16` | true | C01 |
| 3.2 nonsmooth data (sampled) | `v = 1`, `t = 0.1`; `S h = ⊥` | `‖u‖² = (8/π²)e^{-1.974} = 0.1126`, norm `0.3356`; uniqueness of `u` by `d/dt‖u‖² ≤ 0` | true | R01, C05 |
| 4.1 scalar step (sampled) | `q = 1, 2, 3, 4`; `z = −1`, `−3/2`; `q = 0` | `1/(1+z)`; `(3−z)/(3+2z+z²/2)`; at `z = −3/2` both give `4`; Padé errors `1/2, 1/72, 1/7200, 1/1411200` | true | none |
| 4.2 operator step (sampled) | eigenvector reduction with `p = τ^l`; `q = 1`; `q = 0` | bracket `⟨x,ψ⟩·[∫(P'+zP)τ^l + [l=0](P(0)−1)] = 0`; `(I + kA)U = U₀ + k∫g` | true | none |
| 4.3 DG errors | `A = 0`; scalar `e^{-λt}`; `u = t²`, `z → ∞` | `A = 0`: both sides `0`; one step `z⁸/5184 ≤ C z⁷`; `u = t²`: error `k²/6`, rhs `4C k⁴ z³` | consistent | N02 |
| 5.1 Bernstein (sampled) | `e^{iNx}`; `N = 0`; `m = 0`; `e^{2ix}`, `N = 1` | equality; `0 ≤ 0`; `0⁰ = 1`; `8π > 2π` | true | none |
| 5.2 truncation (sampled) | `m = 1, N = 1`; `m = 3/4, N = 2`; `N = 0` | `π²/3 − 2 = 1.2899`, ratio `1.1357 ≤ √2`; `2.5176`, ratio `1.5867 ≤ 1.6818`; `0^{1-2m} = 0` | true | C03; question |
| 5.3 interpolation (sampled) | node identity; `N = 0` | `e^{iNx_j} = e^{-iNx_j}`, `ũ_N = ũ_{-N}`: the two halves give one term; `2N = 0` nodes excluded | true | none |
| 6.1 Jacobi (sampled) | `(0,0,2)`; `(0,1,1)`; swapped; `n = 0`; leading coefficient | `(3X²−1)/2`; `X − 1/3`; `∫(x+1/3)(1+x) = 4/3`; `(n+α+β+1)_n > 0` for `α,β > −1` | true | none |
| 6.2 weighted projection (sampled) | `u = L_{N+1}`, `m = N+1`; fixed `m`; `N = 0` | `c² ≥ (N+1)!(2N+1)^{N+1}/(2N+2)!`: `0.866`, `1.021`; fixed-`m` ratio `≤ m^{m-l} N^{-2(m-l)}` | true with `C = m^m` | none |
| 6.3 `H¹₀` projection (sampled) | `N = 0, 1, 2` with `1 − x²`; `(1−x²)L_N'` | `8/3 > 0` at `m = 3 > N+1`; `c² ≥ N!(2N+1)^N/(2N)!`: `1.2247`, `1.4434` | true | none |
| 7.1 LGL interpolation (sampled) | `n = 0`; `m = 1`; `(1−x²)L_N'` | nodes `±1`; `u − u*` in `H¹₀`; `(1 + √(N/(N+1)))·1.2247 = 2.0908`, `2.6219` | true | question |
| 7.2 Legendre–Galerkin (sampled) | `N = 2`, `α = −5/2`; `N = 5` control | `8/3 + 16α/15 = 0`; `2.3078·√1.0171 = 2.327` | true | none |

- Source locators checked against the text: 5 (Ern–Guermond III Theorem 66.9, (66.15), Remark 66.10, (66.16), Corollary 66.13, Theorem 67.9 at EG3 lines 6192–6264 and 6647–6653); theorem and equation numbers agree, the printed pages do not (C02).
- Library declarations opened at the pin: `TauCeti.PDE.existsUnique_galerkinSolution` (`TauCeti/Analysis/PDE/Parabolic/Galerkin.lean` line 96), `IsWeakSolutionDirichlet` (`TauCeti/Analysis/PDE/DirichletProblem.lean` line 189), `Wkp.lowerOrderL`, `firstOrder`, `iteratedGradient`, `value` (`TauCeti/Analysis/Sobolev/Wkp/Basic.lean` lines 175–236), `ContinuousLinearMap.gelfandDual`.
- Cross-roadmap citations resolved: PDE §4.1, §4.4, §6.2, §6.3 (R01); LaguerreJacobi §3.2, §3.3, §4.1–4.3; SpecialFunctionsOrthogonalPolynomialsGeneral §2.1, §2.2, §5.1, §5.3; PolynomialInterpolationAndBestApproximation Conventions and §4.1; SobolevPolynomialApproximation §1.3; GalerkinMethodsAndLagrangeFiniteElements Conventions, §1.3, §1.4, §5.2, §6.3 at its open head; FastAndNonequispacedFourierTransforms §5.2–5.3 at its open head (C03).
- Local copies compared with their owners: `E`, `toOrderL`, `seminorm`, `HasAdjointH2Regularity`, `IsOrthogonalityMeasure`, `pairing`, `monic`, `zeros`, `jacobi`, `jacobiMeasure` are verbatim.
- Elaboration of `Suggested.lean` at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): no error, 37 `sorry` warnings. One-tactic probe on a scratch copy: all 37 sorried statements fail `first | rfl | simp | infer_instance | exact?`.
- Elaborated signatures compared with the README: `dirichletForm`, `HasApproximationOrder` and `HasAdjointH2Regularity` do not carry `[NeZero d]`; none needs it.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. Library near-matches: none is a match.
- Not recomputed: the numerical tables of the Checks of 3.1 (random trials), 5.3, 6.1 (30-digit Gram–Schmidt), 7.1 and 7.2 (first bullets).

Overlap check: read GalerkinMethodsAndLagrangeFiniteElements, FastAndNonequispacedFourierTransforms, PolynomialInterpolationAndBestApproximation; trigonometric interpolation at `πj/N` is shared with FastAndNonequispacedFourierTransforms §5.2, which owns the interpolant on the band `−N ≤ k < N` and its integer-order errors, while this roadmap owns the symmetric interpolant with halved end coefficients and real orders `m > 1/2`; Céa, Aubin–Nitsche, Strang and `HasAdjointH2Regularity` are owned by GalerkinMethodsAndLagrangeFiniteElements and cited; the maximum-norm Bernstein inequality is owned by PolynomialInterpolationAndBestApproximation §4.1 and cited.

Source independence: 4 passages compared with 1 source (EG3), none shared; largest share Thomée, 42 of 81 source citations; its text and table of contents could not be read, so the arrangement was judged only from the README's own locators (Layers 1 and 2 both cite pp. 2–17, Layer 3 pp. 39–44, Layer 4 pp. 204–213; Layers 5–7 cite Shen–Tang–Wang and Canuto et al.): not a one-to-one run, but untested against the contents.

Research link: Layers 1–4 are the standard a priori theory of Thomée (2006) and Ern–Guermond (2021) for parabolic Galerkin methods; Layers 5–7 the spectral approximation theory of Shen–Tang–Wang (2011) and Canuto et al. (2006); the README names reduced-order models, parallel-in-time and Radau IIA methods as users. Rests on the README.

## Not verifiable

- Thomée, every locator (chapters 1, 3 and 12): no legal copy found; requested.
- Shen–Tang–Wang, every locator, and the three defects the README attributes to it (constant of Theorem 2.2; `m`-independence in Theorems 3.38, 3.44, 4.1): paywalled.
- Canuto et al., every locator: paywalled.
- Bartels, Theorem 3.10, p. 72: paywalled.
- Ern–Guermond III, printed pages 141, 142, 153: the open HAL text has other page numbers.

## Source issues

- none

## For the human reviewers

- **Not tested.** Thomée (2006), the source with the largest share of locators (42 of 81), and Shen–Tang–Wang (2011) could not be read: wording and arrangement were not compared with either.
- **Licence.** README "Prior formalization" (lines 731–739) says `IsDGHeatStep` has "the same definition" as in `NASC/TimeDependentGalerkin.lean` of github.com/bjbraams/lean-NASC (the pull request author's repository); its licence was not read.
- **Source errata.** README Conventions (lines 119–124) and the description assert four defects in Shen–Tang–Wang; none could be checked against the book.
