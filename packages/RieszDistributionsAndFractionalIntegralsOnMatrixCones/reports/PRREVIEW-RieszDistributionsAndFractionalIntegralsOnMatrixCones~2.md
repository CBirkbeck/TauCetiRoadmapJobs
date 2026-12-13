# Review of RieszDistributionsAndFractionalIntegralsOnMatrixCones (pull request #5620 at 3f2480a)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 121 lines changed since 3fdc0a0; the three small corrections and the format note of the previous review are all repaired, and the repairs were recomputed (the convergence step of 1.2 and 2.2 through the congruence, the two Checks of 4.1 at `m = 0` and `m = 1`, the Wishart comparison at `m = 3`, `n = 4`, the Capelli identity at `K = 2`) and their citations opened. There are no small corrections and no format notes. For a human: Faraut–Korányi, the source cited most, could still not be read, so its locators and the comparison with its table of contents remain untested.

## Previous findings

- C01 — repaired: "StandardDistributions §6.4 (mean) and §6.5 (determinant moments)", and "the Gaussian Gram law of StandardDistributions §6.4, whose exact rank and support are Tau Ceti's …" (lines 493–496, 560–564, 604–612, 684–686); the description says the same.
- C02 — repaired: the four script names are gone; the Checks now read "(symbolic differentiation)", "(adaptive quadrature)" or give the value alone (lines 140, 224, 457, 506).
- C03 — repaired: "`X = X₀`, `m ≥ 1`: `I^a f(X₀) = 0` … (At `m = 0` the cone is a point and `I^a f = f`, as in 3.2.)" and "Negative control, `m ≥ 1`" (lines 417–420).
- N01 — repaired: "by the convergence criterion of §3.1 of that roadmap at `S = I` and the congruence `X ↦ L X Lᴴ` of its §2.2 with `S⁻¹ = L Lᴴ`" (lines 166–167, 248–249); §2.2 added to both *Needs:* lines (184, 251).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 route, absolute convergence of the transform of `Δ^(a − h)` at `S` (changed) | general `S`, `S⁻¹ = L Lᴴ`, `X = L Y Lᴴ`; `m = 1` | `tr(S X) = tr Y`; `dX = Δ(S)^(−h) dY`; `Δ(X) = Δ(S)⁻¹ Δ(Y)`; total `Δ(S)^(−a)` times the `S = I` integral, finite iff `a > θ(m−1)`. `m=1`: `Γ(a) s^(−a)`, `a > 0` | holds | none |
| 2.2 `Damped (rieszDensity a) S` (changed route) | complex `a`, `Re a > r`; `a + 1` | modulus is `Δ^(Re a − h)/|Γ_m(a)|`; same substitution; criterion of the supplier's §3.1 with constant `s = Re a` gives `Re a > θ(j−1)` for all `j` | holds | none |
| 4.1 Check `I^a f(X₀) = 0` (changed) | `m = 0`; `m = 1`, `f` supported in `[x₀, ∞)` | `m=0`: `I^a f = f`, any value, excluded by the new `m ≥ 1`. `m=1`: `Γ(a)⁻¹ ∫_(x₀)^(x₀) = 0` | Check true | none |
| 4.1 negative control (changed) | `m = 0`; `m = 1`, `a = 1.5` | `m=0`: `∫_Ω R_a = 1`, excluded. `m=1`: `∫₀^∞ x^(0.5)/Γ(1.5) dx = ∞` | Check true | none |
| 5.2 Check against the Wishart law (changed) | `m = 3`, `n = 4`, `S = I/2` | mean `n S₁₁ = 2`, moment `k = 1` is `a = 2`; determinant `2³ · 2⁻³ · Γ₃(3)/Γ₃(2) = 2 · 1.5 · 1 = 3`, moment `k = 3` is `3` | agrees | none |
| 1.2 remark, Capelli identity in Tau Ceti (changed) | `K = 2`, `f = det x`; general `K` on `det^s` | Tau Ceti's statement: `((E₀₀+1)E₁₁ − E₁₀E₀₁) f = 2f`, and `det(x) det(∂) f = 2f`; shifts `K−1−k` give `s(s+1)⋯(s+K−1)` | consistent | none |
| 5.1 remark, rank and support of the real Gram law (changed) | the two Tau Ceti declarations and the supplier's §6.4 | §6.4 states rank `≤ min ν (rank S)`; `ae_rank_eq_wishartGramMeasure` and `support_wishartGramMeasure_of_posDef` give equality and support, as the remark now says | as stated | none |

The rows of the previous review for the untouched statements stand as in that review, of `3fdc0a0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes (open head) | yes | congruence multiplies `dX` by `|det C|^(2h)`, every invertible `C` |
| 1.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes | yes | integrability iff `Re sⱼ > θ(j−1)`; recurrence off `θ(j−1)` |
| 1.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3 | yes | yes | `Re a > θ(m−1)`, `S > 0` |
| 1.2 (remark) | IntegralWeylModulesOfGeneralLinearGroups §3.1 | yes (main) | yes | the Capelli identity is a step stated inside §3.1; not consumed |
| 2.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 | yes | yes | as in 1.2 |
| 2.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1 | yes | yes | criterion at `S = I` |
| 2.2 | GammaBetaAndLaplaceIntegralsOnMatrixCones §4.4 | yes | yes | unchanged |
| 5.1 (remark) | StandardDistributions §6.4 | yes (main) | yes | Gaussian Gram law `G(ν, S)` and its rank bound |
| 5.2 (Check) | StandardDistributions §6.4 | yes (main) | yes | mean `n S` |
| 5.2 (Check) | StandardDistributions §6.5 | yes (main) | yes | `E[(det W)^q] = 2^(p q) (det S)^q Γ_p(n/2 + q)/Γ_p(n/2)` |
| Downstream consumers | HypergeometricFunctionsOfMatrixArgument, GaussAndConfluentFunctionsOfMatrixArgument | yes (open heads) | yes | neither README names this roadmap; not consumed |
| Scope | ZonalPolynomialsOfMatrixArgument | yes (open head) | yes | not consumed |

- Source locators checked against the text: 0 new (the changed passages add or alter no source locator); the 8 of the previous review stand.
- Library declarations opened at the pin: 4 (`Matrix.quantumMinor_mulLeft_X_mul_transpose_pderiv_eq_mulLeft_det_comp_columnDet` in `TauCeti/Algebra/Lie/GeneralLinear/QuantumMinor/Capelli.lean`, on `MvPolynomial (Fin n × Fin n) K` over a commutative ring; `TauCeti.Probability.ae_rank_eq_wishartGramMeasure`, `TauCeti.Probability.support_wishartGramMeasure_of_posDef`, `TauCeti.Probability.integral_rpow_det_nonsingularWishartMeasure`).
- Cross-roadmap citations resolved: 12 (table above); none missing. The supplier's *Downstream consumers* entry lists §§2.2, 3.1, 3.2, 3.3, 3.5, 4.3, 4.4, as the description says.
- Dependency check: `depcheck: 34 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings and no error; the change to it is three docstring lines, so no signature changed.
- The pull request's text against this head: the title, the suppliers (§6.4, §6.5, the Capelli identity from Tau Ceti), the counts (24 `sorry`, 16 + 21 definitions of 61 declarations) and the pins (Lean 4.37.0-rc1, Mathlib 9a422c5, Tau Ceti f98bd9c) agree with the head. Nothing outside the folder differs from main.
- Duplication: the Capelli identity, formerly a contract from IntegralWeylModulesOfGeneralLinearGroups, is now cited from Tau Ceti by name and file and kept out of the targets.

Overlap check: read GammaBetaAndLaplaceIntegralsOnMatrixCones, ZonalPolynomialsOfMatrixArgument, HypergeometricFunctionsOfMatrixArgument, GaussAndConfluentFunctionsOfMatrixArgument, FractionalCalculusAndMittagLeffler, EuclideanJordanAlgebras; nothing shared (the first hands Riesz distributions, the determinant operator and the Riemann–Liouville and Kober integrals to this roadmap by name; the scalar case `m = 1` stays with FractionalCalculusAndMittagLeffler and Tau Ceti, and is used here only in Checks).

Source independence: changed passages only; 6 changed passages read (the routes of 1.2 and 2.2, the Checks of 4.1 and 5.2, the remark of 5.1, the Capelli contract), none takes wording from a source (they cite roadmap sections and library declarations); largest share Faraut–Korányi, about 22 of 39 locators; contents compared with Faraut–Korányi: not possible, its text and table of contents could not be read. No layer was added, removed or reordered.

Research link: The Riesz distributions and their positivity set (the Wallach set) are Faraut–Korányi 1994, Chapter VII, and Gindikin 1964 and 1975; README sources, with Gindikin read in the previous review. The README names Rösler 2020 (Riesz distributions in the Dunkl setting) as the continuing line and singular Wishart laws as a use.

## Not verifiable

- Faraut–Korányi 1994 (all locators in 1.1, 1.2, 2.1, 2.2, 3.2, 4.1, 4.2, 5.1, 5.2): no legal copy; the publisher's page refuses the request.
- Herz 1955, p. 487 (2.2, 4.2): JSTOR only.
- Mathai–Provost–Haubold 2022 (2.2, 2.3) and Mathai–Haubold 2008 (2.3): the publisher's DOI is treated as paywalled.
- Mathai 2014 (2.3): paywalled publisher.
- Mathai 2024 (2.3): the journal's host is in no licence class of the sources service.
- Gindikin 1964, the page numbers of the English translation (31, 33, 35, 36–37): verified in the Russian original only.

## Source issues

- none

## For the human reviewers

- **Not tested.** Faraut–Korányi 1994 carries about 22 of the README's 39 source locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
- **Licence.** The README's *Prior formalization* names lean-SFMAT and lean-DLMF (Apache 2.0, the pull request author's repositories) as stating some of these theorems; their declarations were not compared with `Suggested.lean`.
- **Licence.** Mathai 2024 is on the journal host rsmams.org, which the sources service could not classify.
