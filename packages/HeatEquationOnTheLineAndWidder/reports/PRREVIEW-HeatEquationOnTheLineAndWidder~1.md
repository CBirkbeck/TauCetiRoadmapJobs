# Review of HeatEquationOnTheLineAndWidder (pull request #3341 at fe87db0)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the four layers was recomputed (the Gaussian maximum of 1.1, the barrier of 2.1, the complex-Gaussian Check of 2.2, the Gevrey bound of 2.3, the steps of the routes of 3.1 and 3.2, the Appell identity, the heat-polynomial identities, the change of variables of 4.3) and agrees with the README and with `Suggested.lean`, which elaborates with `sorry` as its only warning. There are one small correction and three format notes, none blocking. For the humans: the primary papers of Widder and Tychonoff could not be read, and the paragraph on outside Lean developments was not checked against those repositories.

## C01 — The weight `exp(c|x|)` is not in the class of PDE §6.9; its smooth equivalent is

In the scope section (README line 512) the sentence on the PDE roadmap says its weighted classes "admit `exp(c|x|)` and exclude `exp(x²)`". PDE §6.9 asks for a smooth weight `w` with bounded Hölder derivatives of `log w` of orders `1` to `k + 2`; `c|x|` is not differentiable at `0`, so `exp(c|x|)` itself is not admitted. The weight `exp(c√(1 + x²))` is, and it gives the same class of functions. Writing "which admit `exp(c√(1 + x²))`, that is growth `exp(c|x|)`, and exclude `exp(x²)`" makes the sentence exact.

## N01 — Three Checks say "checked by computer algebra" instead of stating what holds

The last Check of 4.1, the last of 4.2 and the last of 4.3 report how the identity was tested. A Check reads better as the identity itself (for 4.1: `t²(v_t − v_xx)/K = (u_t − u_xx)(−1/t, x/t)` for every `C²` function `u`; for 4.3 the value `exp(xy/2 + ty²/4)`), without the account of the test.

## N02 — Four library names are written without their namespace

`mgf_gaussianReal` and `gaussianPDFReal` are `ProbabilityTheory.mgf_gaussianReal` and `ProbabilityTheory.gaussianPDFReal`; `Measure.withDensity` and `Measure.map` are in `MeasureTheory` (the *Needs:* lines of 3.2, 4.2, 4.3 and the Mathlib contracts).

## N03 — The locator for 3.2 does not say that the source normalises the equation differently

Eldredge–Saloff-Coste write the heat equation as `∂ₜ − ½Δ` with kernel `(2πt)^(−n/2) exp(−|x − y|²/(2t))` (their (1.1) and (1.3)). The route of 3.2 says "for `ℝⁿ` and `T = ∞`"; adding "and for `∂ₜ = ½Δ`" spares a reader the comparison.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `gaussWeierstrass_isHeatSolutionOn` | maximiser of `−(x−y)²/(4t) + cy²`; `ν = δ₀`; `ν = 0`; `dν = exp(ay²)dy` | max `cx²/(1−4ct)` at `y = x/(1−4ct)`; `0 ≤ 0`; integral `(1−4at)^(−1/2) exp(ax²/(1−4at))` | holds; README = Lean | none |
| 1.2 `heatCauchyPotential_isHeatSolutionOn` | `g = y`; `g = exp(ay²)`; outside-part estimate; `t ≤ 0` | `u = x`; exponent split `δ²/(32t) + (x−y)²/(8t)`; bound `exp(cx²/(1−8ct))`; potential is `g` at `t ≤ 0` | holds; agrees with AngenentExistence lines 17–37 | none |
| 2.1 `tychonoff_comparison` | barrier `ψ`; `T ≤ 0`; `a < 0`; negative control `tychonoffSolution` | `ψ_t = ψ_xx = (1/(2(T_b−t)) + x²/(4(T_b−t)²))ψ`; `ψ ≥ (4πT_b)^(−1/2) exp(bx²)`; vacuous for `T ≤ 0` | holds; library maximum principle has the pointwise hypotheses used | none |
| 2.2 `eq_heatCauchyPotential_of_growth` | `z = a(1+i)`; `a = 1/3`; `u = x² + 2t` | exponent `a(1−8at)/((1−4at)²+16a²t²) ≤ a`; `\|1−4zt\|² ≥ 1/2`; `(3−8t)/(32t²−24t+9)`; `x²+2s+2τ` | holds; step bound sharp | none |
| 2.3 `tychonoff_nonuniqueness` | circle `ζ = t(1+w/2)`; maximum over `t`; `x = 0`; `t ≤ 0` | `Re ζ⁻² ≥ 2/(9t²)`; max `(9k/(4e))^(k/2)`; terms `~ k^(−k/2)`; `0⁰ = 1` gives `φ(t)` | holds | none |
| 3.1 `eq_heatCauchyPotential_of_nonneg` | Steps A–D; `u = K_(t+1)`; Gaussian with `T = 1/(4a)` | `K_(t−r)(y) ≥ (4πt)^(−1/2) exp(−y²/(4(t−τ₀)))`; `(\|x\|+1)² ≤ 2x²+2`; integrable iff `c > a` | route closes; exponent exact | none |
| 3.2 `widder_representation` | `K_t`; `exp(x+t)`; `exp(exp(y²))dy`; tightness bound | `ν = δ₀`; `∫K_t(x−y)e^y dy = e^(x+t)`; junk integral `0` shows clause needed; tail `≤ C exp(−ηR²)` | holds; uniqueness needs the integrability clause, which is stated | none |
| 4.1 `appellTransform_isHeatSolutionOn` | general `u`; `u = 1`; `u = exp(bx+b²t)`; `S = ∅` | `v_t − v_xx = K t⁻²(u_t − u_xx)`; image `K_t(x)`; image `K_t(x−2b)` | holds | none |
| 4.2 `heatPolynomial_properties` | `n = 0, 2, 3, 4`; `t = 0`; `t = −1/2`; coefficient identity | `v₂ = x²+2t`, `v₄ = x⁴+12x²t+12t²`; `v₄(−1/2) = x⁴−6x²+3`; both coefficients `n!/((k−1)!(n−2k)!)` | holds; natural subtraction safe for `k ≤ n/2` | none |
| 4.3 `widder_ancient_representation` | `exp(x+t)`, `1`, `exp(t)cosh x`; change of variables | `α = δ₁, δ₀, (δ₁+δ₋₁)/2`; `K_s(ξ−y)/K_s(ξ) = exp(xy/2 + ty²/4)` | holds; agrees with LinZhang lines 63–70 | none |
| 4.4 `ancient_eq_const_of_bddAbove_slice` | `exp(x+t)`; shifted Tychonoff solution; `α = mδ₀` | first unbounded on slices; second `0` on slice `t₀`, nonconstant, so unbounded below; `u = m − B` | holds; both hypotheses needed | none |
| Scope sentence on PDE §6.9 (C01) | `w = exp(c\|x\|)`, `w = exp(c√(1+x²))` | first not differentiable at `0`; second has bounded derivatives of `log w` | wording inexact | C01 |

- Source locators checked against the text: 8, in 5 texts (AngenentExistence lines 17–37 and 129–206; AngenentTychonov lines 17–68; EldredgeSaloffCoste lines 44–65 and 1007–1010; LinZhang lines 53–72; Gungor lines 439–461 and 1734–1795).
- Library declarations located at the pins: 15 of Tau Ceti and 16 of Mathlib, each in the file the README names; the statements of the heat kernel, the Cauchy potential, the cylinder maximum principle, the Hermite generating function, `TauCeti.Measure.ext_of_mgf`, Prokhorov and `mgf_gaussianReal` were read.
- Neither library has any of the eleven targets: a search for Tychonoff, Widder, Appell and heat polynomials finds only the Bernstein–Widder theorem on completely monotone functions.
- Cross-roadmap citations resolved on main: 6 (PDE §§6.3, 6.5, 6.6, 6.7, 6.9; FinancialMathematics §4.2).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; the roadmap names no roadmap as a supplier.
- Elaboration of `TauCetiRoadmap/HeatEquationOnTheLineAndWidder/Suggested.lean`: eleven `sorry` warnings, nothing else. The file has no `variable` line, so every binder is in its own signature; the eleven types were compared with the README statements and agree.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) on a copy: none of the eleven theorems closes. Headline theorems 2.1, 2.2, 2.3, 3.1, 3.2, 4.3, 4.4 are all stated; none is declared not statable.
- The pull request's title and description agree with the head (a new roadmap, 11 theorems, 6 definitions, one Tau Ceti import, no supplier roadmap).

Overlap check: read NewtonianPotentialAndKelvinTransform, OrnsteinUhlenbeckSemigroup, PDE, ScoreBasedDiffusion, HamiltonJacobiAndConservationLaws; nothing shared (OrnsteinUhlenbeckSemigroup uses Mathlib's Hermite polynomials and owns Mehler's formula, not the heat polynomials; PDE Layer 6 stops at bounded and weighted classes that exclude `exp(x²)`).

Source independence: 10 passages compared with 5 texts, none shared beyond formulas; largest share AngenentExistence and AngenentTychonov, 4 of 10 locators; contents compared with these notes: independent (1.1, 2.2 and Layers 3–4 are not in them, and the order 1.2, 2.1, 2.2 is forced by the *Needs:* lines of 2.2).

Research link: Widder's representation of nonnegative solutions (Widder 1944) is the theorem that Eldredge and Saloff-Coste (arXiv 2012) extend to Dirichlet spaces, and his 1963 ancient-solution formula is the starting point of Lin and Zhang (arXiv 2017) on manifolds; this rests on the two texts read, not on the README.

## Not verifiable

- Widder 1944, Widder 1963 and Tychonoff 1935: the publisher's pages refused the request; they are cited for attribution, and the statements were checked against the recollections in EldredgeSaloffCoste and LinZhang and against the README's own routes.
- The scope section's account of outside Lean developments (atlas-lean, lemma, Lin's Mathlib fork, lean-pool, SpinGlass, Sun's PDE): the repositories were not opened, so the declaration names, commits and the statements of what each proves are unchecked.

## Source issues

- **Misprint** in AngenentExistence at the proof of the comparison theorem (AngenentExistence lines 170–171): the source says the barrier is bounded above by `b^(n/2) e^(b|x|^(n/2))`; it should be bounded below by `(b/π)^(n/2) e^(b|x|²)`; affects the proof.
- **Misprint** in AngenentExistence at the proof of the comparison theorem (AngenentExistence lines 173–174 and 183–185): the source subtracts an extra `εψ` from `v_t − Δv` and maximises `ψ`; it should be `u_t − Δu − ε`, and the maximum is that of `v`; affects the proof.
- **Misprint** in AngenentExistence at the proof of the existence theorem (AngenentExistence lines 88–116): the source has prefactors with exponent `+n/2` and takes `ε = 1 + 8at`; it should be exponent `−n/2` and `ε = 1 − 8at`, giving `a|x|²/(1 − 8at)`; affects the proof.
- **Error** in Gungor at Section 4.2, printed page 42 (Gungor lines 1768–1769): the source says `Hₙ(x) = uₙ(x, −1)`; it should be `Heₙ(x) = uₙ(x, −1/2)`, or `Hₙ(x) = uₙ(2x, −1)` for the physicists' polynomials; affects a stated result.

## For the human reviewers

- **Scope.** Layers 1 and 2 cite unpublished lecture notes on their author's page (AngenentExistence, AngenentTychonov) for four of ten locators; the other sources are three arXiv papers. The theorems themselves are from Trans. Amer. Math. Soc. 1944 and 1963.
- **Not tested.** Widder 1944, Widder 1963 and Tychonoff 1935 could not be read; the roadmap says it cites them for attribution only (README lines 631–635).
- **Licence.** README lines 520–569 describe six outside Lean repositories, one with a notice against use for training models (lines 521–523), and say nothing was taken; `Suggested.lean` was not compared with them.
