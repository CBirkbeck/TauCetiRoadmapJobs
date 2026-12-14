# Review of RadonTransform (pull request #6098 at 1b603e4)

**Verdict:** accepted

**Summary.** Accepted: every statement, constant and Check recomputed by hand came out as written (the slice theorem, `R^# R`, the Riesz-potential and filtered-backprojection inversions, the odd and even local formulas, Plancherel, the radial and explicit transforms, the X-ray and Funk statements), all supplier sections exist and state what is used, and `Suggested.lean` elaborates with `sorry` as the only warning. There are five small corrections and one format note, none blocking. None of the four cited books could be read from a legal copy, so no page or theorem locator was checked against its text; that, and the relation to the prior formalization the README names, are left to the human reviewers.

## C01 — The Laplacian rule of 1.3 is stated for Schwartz data only, so the one consumer the README names cannot use it

SemilinearWaveEquations §10.1 needs `R(Δf) = ∂_ρ² R(f)` for `f ∈ C_c²(E)`, and *Downstream consumers* (line 717) says 1.3 "does not contain it, and §10.1 keeps it". The result is two statements of one rule at incomparable generality, in two roadmaps. A witness that separates them: `f(x) = (1 − |x|²)_+³` is `C²` with compact support and is not smooth (its third radial derivative jumps by `48` at `|x| = 1`), so it is covered by §10.1 and not by 1.3; the Gaussian is covered by 1.3 and not by §10.1.

The route of 1.3 (differentiation under the integral sign along `θ`, tangential derivatives integrating to zero) uses only two continuous derivatives with integrable bounds on the slices. Stating the first-derivative and Laplacian rules of 1.3 for `f ∈ C²` whose derivatives of order `≤ 2` are `O((1 + |x|)^{−N})` for some `N > n − 1` would contain both cases; the Schwartz statement in `Suggested.lean` can stay as it is, as the special case.

## C02 — The route for Funk's theorem in 7.2 uses the symmetry of `F`, which is neither a target nor in the *Needs* line

The route (line 692) says "the components of `F f` are `f_m` times those of `f`". The eigenvalue statement gives `F Y = f_m Y` for harmonic `Y`; to pass to a general continuous `f` one needs `∫_{S^{n−1}} (F f) Y = ∫_{S^{n−1}} f (F Y)`, and no target, supplier section or pinned declaration cited in 7.2 provides it. With it the argument closes without any orthogonality: `0 = ∫ (F f) Y = f_m ∫ f Y` for even `m`, `∫ f Y = 0` for odd `m` by evenness of `f`, and the density of harmonic restrictions gives `f = 0`.

Add one prose target to 7.2: for continuous `f, g` on the sphere, `∫ (F f) g = ∫ f (F g)` (both sides are the integral of `f(x) g(y)` over orthonormal pairs `(x, y)` for the rotation-invariant measure).

## C03 — In the route of 4.3 the dominating function for the tail is not integrable

The route (line 440) bounds the odd-difference integrand by "`2 sup|g|/t` beyond" `t = 1` to get continuity in `p` by dominated convergence; `∫_1^∞ dt/t` diverges, so this bound dominates nothing. For Schwartz `g` and `p` in a bounded set, `|g(p ∓ t)| ≤ C (1 + t)^{−2}`, so the integrand is at most `2C (1 + t)^{−2}/t` on `t ≥ 1`, which is integrable. Replace the tail bound by this one.

## C04 — The module docstring does not say which prose headlines lack a carrier, and two of them have none missing

The docstring of `Suggested.lean` (line 10) says the file "is not an exhaustive acceptance test" and that the remaining headlines are in prose, without naming any or giving a reason. Only the Weyl form of 6.1 and the Abel identifications at `n = 2` need carriers that are not at the pins (the quadratic Weyl integral and the Abel transform of FractionalIntegralsAndAbelIntegralEquations §§6.1, 7.1). The even-dimensional radial inversion of 6.2 and the planar coincidence `P f (θ, p θ′) = R f (θ′, p)` of 7.1, both in the Summary, use only `radonTransform`, `xrayTransform`, `deriv` and integrals: I wrote both against the file's definitions and they elaborate.

Name in the docstring the prose headlines that need a sibling's definition; for the two above, either state them or say in the docstring that they are left in prose by choice.

## C05 — The description lists an open roadmap under "On main"

Under "**Suppliers by section** — On main:" the description has the bullet "TemperedDistributionsHomogeneousAndPrincipalValue (#5880) §2.3 is a neighbour, not a supplier". That roadmap is not on main; it is an open pull request, like the three under "Open PRs". Move the bullet there (it stays a neighbour, not a dependency).

## N01 — The *Prior formalization* section of the README narrates a procedure

"depends only on the three standard axioms by `#print axioms` against the existing build, not rebuilt" (line 859) describes how something was checked on a given day. The pull-request description already carries this; in the README the list of what the earlier development proves and what it leaves open is enough.

## Questions for the author

- Rubin's book is cited as "2nd ed., Encyclopedia of Mathematics and its Applications 191, Cambridge University Press, 2027". The publisher's listing I found gives a second edition with a November 2026 date; I could not confirm the volume number or the year printed in the book, nor that the page numbers used throughout (pp. 123–154, 279–284) are those of the second edition and not of the 2015 first edition (volume 160). Which edition were the pages read from?
- The negative control of 6.1 says the last sentence of Rubin's Lemma 4.17 is false when its condition fails for some `a` only. The counterexample itself is right (`f₀(r) = |r − 1|^{−1}` on `(0, 2)` in `ℝ³` has transform `0` at `p = 3`). I could not read the lemma, so I could not confirm that it is worded as the README reads it. If it is, the README's *References* or a note there is the place to record it, with the exact sentence located.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 slicing, evenness | `n = 1`; unit ball `ℝ³`, `p = 1/2`; disc in `ℝ²`; `(1+|x|²)^{−1/2}` on `ℝ³` | `R f(±1,p) = f(±p)`; `3π/4`; `∫ 2√(1−p²) = π`; `2π∫ r(1+r²)^{−1/2} = ∞` | holds | none |
| 1.2 translation | Gaussian, `t = e₁`, `θ = e₁`, `p = 0, 1`; `θ = 0` | both sides `e^{−π}`; at `p = 1` true side `e^{−4π}`, wrong sign gives `1`; `θ = 0` both `∫ f` | holds | none |
| 1.3 Laplacian, moments | Gaussian, general `n`; `k = 0, 2`; `θ₁³ p e^{−πp²}` | `R(Δf) = (4π²p² − 2π)e^{−πp²} = ∂_p² e^{−πp²}`; moments `1`, `1/(2π)`; control moment `θ₁³/(2π)`, not linear | holds | C01 (generality) |
| 2.1 slice theorem | unit disc, `σ = 0.3`; Gaussian; angular kernel | `J₁(0.6π)/0.3 ≈ 1.938`; `e^{−πσ²}` both sides; `2π J₁(0.3)/0.3 ≈ 3.106` | holds | none |
| 2.2 injectivity | `n = 1`, `U = {1}`; zero space; bump off the cone; junk slices | `R f(1,p) = f(p)`; sphere empty so hypothesis vacuous, `Nontrivial` needed; `𝓕f(σθ) = 0` on `U`; junk `0` only on a null set of `p` | holds | none |
| 3.1 duality | `g = 1`; `g = e^{−πp²}`, `ℝ³`, `|x| = 1/2`; `g = 0` | `R^# 1 = 4π`; `2π·2 erf(√π/2) ≈ 9.926`; probability measure gives `0.7899` | holds | none |
| 3.2 `R^# R` | Gaussian `ℝ³`, `|x| = 1/2`; `n = 2`; `n = 1` | `2π·erf(√π/2)/(1/2) ≈ 9.926` (matches 3.1); `|S⁰| = 2`; at `n = 1` constant is `0` and `R^# R f = 2f`, so `n ≥ 2` needed | holds | none |
| 3.2 potentials | `n = 3`, `γ = 1, 2` | `A(3,2) = π`, `A(3,1) = 1/π`; `I² f = 1.5798/(4π) ≈ 0.12572`; `I¹ f = 3.8303/(2π²) ≈ 0.19404` | holds | none |
| 4.1 Riesz form, filtered backprojection | polar computation general `n`; `n = 1`; `Λ¹ e^{−πp²}(0)` | `∫_S∫(2π|σ|)^{n−1−γ}𝓕f(σθ)e^{…} = 2(2π)^{n−1}I^γ f`; `n = 1`: `2 I^γ f` both sides; `2`, and `1/π` without `2π` | holds | none |
| 4.2 odd dimension | `n = 1, 3, 5` | symbol `(2πiσ)^{n−1} = (−1)^{(n−1)/2}(2πσ)^{n−1}`; `n = 1`: `f = ½·2f`; Helgason constant `2π`, `12π² ≈ 118.435` | holds | none |
| 4.3 even dimension | `n = 2`, general even `n` | `(−i sign σ)(2πiσ)^{n−1} = (−1)^{(n−2)/2}(2π|σ|)^{n−1}`; `n = 2`: `(1/(4π))·(1/π) = 1/(4π²)` | holds | C03 (route bound) |
| 5.1 Plancherel | Gaussian `ℝ²`; `n = 1` | left `∫e^{−2π|x|²} = 1/2`; right `½(2π)^{1−n}(2π)^{n−1}·2∫|𝓕f|²`; `n = 1`: `½(‖f‖² + ‖f‖²)` | holds | none |
| 6.1 radial, divergence | `n = 2, 3, 4`; `p = 0`; `|r−1|^{−1}1_{(0,2)}` | weight `(r²−p²)^{(n−3)/2} r`; `|S⁰| = 2`; `n = 4`: `π^{3/2}e^{−0.36} ≈ 3.885`; control transform `0` at `p = 3` | holds | none |
| 6.2 radial inversion, support | `n = 3, 5`; even `n`; `n = 2` junk slices | `−D I^m = I^{m−1}`, `−D I¹ = id`; even constant `(√π/2)π^{(n−1)/2} = π^{n/2}/2`; junk only on a null set of `p` | holds | none |
| 6.3 explicit transforms | Gaussian `a = 1+i`, `n = 3`, `p = 0.7`; Beta integrals; Poisson `n = 2`; Hermite `l = 1, k = 2` | `0.3962 − 1.3020 i`; `λ_α` from `½B((n−1)/2, α/2)`; `1.3450`; generating function gives the formula, value `−0.42484` | holds | none |
| 7.1 X-ray | Gaussian `ℝ³`, `|x| = 1/2`; `n = 1`; plane | `2π e^{−π/4}·2.674 ≈ 7.660`; half constant `3.830`; `n = 1` both `2∫f`; plane `θ′^⊥ = ℝθ` | holds | none |
| 7.2 Funk | `m = 0`; `n = 3, m = 2`; `n = 4, m = 2`; `n = 2`; `C_2^{(1)}(0)` | `1`; `−1/2`, value `−0.24636`; `−1/3`; `(−1)^{m/2}`; `−1 ≠ −1/3`; `π`-exponent in the route sums to `−1/2` | holds | C02 (route input) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | FourierTransformPositivityInversionAndClassicalPairs §3.3 | yes, at its open head | yes | entire extension for integrable compactly supported `f` on `ℝⁿ` |
| 3.2 | RieszPotentialTheory §1.2 | yes, on main | yes | same constant `A(n, α)`, `0 < α < n`, Schwartz `φ` |
| 4.3 | HilbertTransformOnTheLine §1.1 | yes, at its open head | yes | definitions identical to the local copies; Schwartz case with the odd-difference integral |
| 4.3 | HilbertTransformOnTheLine §1.4 | yes, at its open head | yes | `L²` bridge and symbol `−i sign ξ` |
| 4.3 | HilbertTransformAndLittlewoodPaleyTheory §2.2 | yes, on main | yes | principal value on inverse transforms of `L¹` |
| 6.1 | FractionalIntegralsAndAbelIntegralEquations §6.1 | yes, at its open head | yes | `I^α_{−,2}` with the factor `2/Γ(α)`; gives `|S^{n−2}|` at `α = (n−1)/2` |
| 6.1 | FractionalIntegralsAndAbelIntegralEquations §7.1 | yes, at its open head | yes | `A f = √π I^{1/2}_{−,2} f` |
| 6.2 | FractionalIntegralsAndAbelIntegralEquations §6.1 | yes, at its open head | yes | semigroup law as a prose target, under absolute convergence |
| 6.2 | FractionalIntegralsAndAbelIntegralEquations §7.2 | yes, at its open head | yes | hypothesis `r f(r)` integrable is integrability of `f₀(|·|)` at `n = 2` |
| 7.2 | GeometryOfNumbersAndQuadraticArithmetic §4.3 | yes, on main | yes | Hecke's identity with phase `e^{−2πi⟨x,ξ⟩}`, any dimension |

- Source locators checked against the text: 0 of about 96 (no cited book readable from a legal copy).
- Library declarations opened at the pin: `TauCeti.orthogonalLineEquiv` (`TauCeti/Analysis/InnerProductSpace/LinearIsometry.lean`), `TauCeti.measurePreserving_orthogonalLineEquiv` and `TauCeti.lintegral_eq_lintegral_lintegral_line` (`TauCeti/MeasureTheory/Measure/Lebesgue/OrthogonalSlices.lean`), `SchwartzMap.rieszDeriv`, `SchwartzMap.integrable_rieszDeriv_symbol_smul_fourier`, `SchwartzMap.rieszDeriv_zero`, `MvPolynomial.harmonicSubmodule`, `ae_eq_zero_of_fourier_eq_zero`, `fourierInv_fourier_ae_eq`, the polar-coordinate and density files, Mathlib `integral_fun_norm_addHaar` (it needs `Nontrivial`, which `n ≥ 2` gives on `θ^⊥`). No Radon, X-ray or Funk transform exists in either library at the pins.
- Cross-roadmap citations resolved: 10 in *Needs* lines (table above), 6 more in the scope section (SemilinearWaveEquations §10.1, IntegralGeometryOfConvexBodies §4.3 with hyperplanes meeting the unit ball of measure `2`, SpecialFunctionsHigherSpheres §§2.2, 4.3, RiemannianManifoldsWithConvexBoundary, TemperedDistributionsHomogeneousAndPrincipalValue §2.3).
- Dependency check: `depcheck: 28 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates; 32 `sorry` warnings and nothing else. The elaborated types were compared with the README statements: the eight declarations that do not carry `[CompleteSpace F]` are definitions with junk values, and every theorem carries it.
- One-tactic probe (`rfl`, `simp` with the seven definitions unfolded, `infer_instance`): none of the 32 theorems closes.
- Downstream use: filtered backprojection `f = ½(2π)^{1−n} R^# Λ^{n−1} R f`, 5 clauses: Schwartz `f` → Mathlib `SchwartzMap`; nontrivial space → hypothesis; `R` → 1.1; `Λ` → 4.1; `R^#` with surface measure → 3.1.
- Downstream use: the ingredients of SemilinearWaveEquations §10.1, 2 clauses: radial formula for `C_c²` radial `f` → 6.1 (every profile); Laplacian rule for `C_c²` → SemilinearWaveEquations §10.1 itself (C01).

Overlap check: read TemperedDistributionsHomogeneousAndPrincipalValue, FractionalIntegralsAndAbelIntegralEquations, ConjugateFunctionAndFiniteHilbertTransform, HilbertTransformOnTheLine, FourierTransformPositivityInversionAndClassicalPairs, SpecialFunctionsHigherSpheres; the radial transform at `n = 2` is the Abel transform, owner FractionalIntegralsAndAbelIntegralEquations §7.1 (this roadmap owns the radial formula for `n ≥ 2` and states the identification); the principal-value Hilbert transform, owner HilbertTransformOnTheLine §1.1 (local copies here); Funk–Hecke for continuous kernels, owner SpecialFunctionsHigherSpheres §4.3. A search of all open roadmap heads and main for the Radon, X-ray and Funk transforms, backprojection and the slice theorem found no other owner; SemilinearWaveEquations §10.1 keeps two special cases as ingredients (C01).

Source independence: 0 passages compared with 0 sources, since no cited text could be read; largest share Helgason, about 35 of 96 citations; contents not compared with Helgason (text and table of contents unreadable).

Research link: Layers 2–5 are the slice, inversion and Plancherel theorems of Helgason (1999) and Natterer (1986), the base of the Helgason–Ludwig range and support theorems listed as further work; 6.1 is the radial formula used in the blow-up argument of SemilinearWaveEquations §10.1. Rests on the README.

## Not verifiable

- Helgason, *The Radon Transform*, 2nd ed.: the author's page copy returns "not found"; no other legal copy was looked for. All Helgason locators unchecked.
- Natterer, *The Mathematics of Computerized Tomography*: the publisher's page refuses access. All Natterer locators unchecked.
- Rubin, *Introduction to Radon Transforms*: no open copy found. All Rubin locators unchecked, including the claim in 6.1 about Lemma 4.17.
- Deans, *The Radon Transform and Some of Its Applications*: no open copy found. The locators of 6.3 unchecked.

## Source issues

- none

## For the human reviewers

- **Not tested.** Helgason has the largest share of the citations (about 35 of 96) and its text could not be read; neither the wording nor the arrangement of the README was compared with it or with any other source.
- **Licence.** The README's *Prior formalization* section says lean-SFIT (commit `33d8c89`, `SFIT/Radon/`) proves many of these statements; whether `Suggested.lean` is adapted from it, and its licence, were not checked.
